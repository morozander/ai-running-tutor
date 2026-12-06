import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const PROFILE_FIELDS = 'distanceUnit weeklyDistanceMetres weeklyMinutes longestEasyMinutes';
const ONBOARDING_FIELDS = `state missingFacts profile { ${PROFILE_FIELDS} }`;
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;

const SAVE_RUNNING_NOW = `mutation SaveRunningNow($input: RunningNowInput!) {
  saveRunningNow(input: $input) { ${ONBOARDING_FIELDS} }
}`;

const SAVE_HEALTH = `mutation SaveHealth($input: HealthInput!) {
  saveHealth(input: $input) { state }
}`;

const SHARP_PAIN = { noPastInjuries: true, injuries: [], currentPain: 'SHARP' };

const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { state }
}`;

const THIRTY_KM = {
  distanceUnit: 'KILOMETRES',
  weeklyDistanceMetres: 30_000,
  longestEasyMinutes: 60,
};
const STORED_THIRTY_KM = { ...THIRTY_KM, weeklyMinutes: null };

type Account = { sub: string; email: string };

describe('Onboarding, your running now (e2e)', () => {
  let app: INestApplication;
  const createdSubs: string[] = [];

  const send = (account: Account, query: string, variables?: object) =>
    request(app.getHttpServer())
      .post('/api/v1')
      .set('Authorization', `Bearer ${signIdToken(account)}`)
      .send({ query, variables });

  const onboarding = async (account: Account) =>
    (await send(account, ME_QUERY)).body.data.me.onboarding;

  const newAccount = async (): Promise<Account> => {
    const sub = randomUUID();
    createdSubs.push(sub);
    const account = { sub, email: `${sub}@example.com` };
    await send(account, ME_QUERY);
    return account;
  };

  const save = async (account: Account, input: object) =>
    (await send(account, SAVE_RUNNING_NOW, { input })).body;

  beforeAll(async () => {
    app = await startTestApp();
  });

  afterAll(async () => {
    await app
      ?.get(MikroORM)
      .em.fork()
      .nativeDelete(User, { id: { $in: createdSubs } }, { filters: false });
    await app?.close();
  });

  it('saves a weekly distance and the longest easy time, and drops both from the missing facts', async () => {
    const account = await newAccount();

    const body = await save(account, THIRTY_KM);

    const expected = {
      state: 'IN_PROGRESS',
      missingFacts: [
        'DATE_OF_BIRTH',
        'AVAILABILITY',
        'INJURY_HISTORY',
        'CURRENT_PAIN',
        'GOAL_TRACK',
      ],
      profile: STORED_THIRTY_KM,
    };
    expect(body.errors).toBeUndefined();
    expect(body.data.saveRunningNow).toEqual(expected);
    expect(await onboarding(account)).toEqual(expected);
  });

  it('replaces every fact of the step when it is saved again', async () => {
    const account = await newAccount();
    await save(account, THIRTY_KM);

    await save(account, { distanceUnit: 'MILES', weeklyMinutes: 200, longestEasyMinutes: 45 });

    expect((await onboarding(account)).profile).toEqual({
      distanceUnit: 'MILES',
      weeklyDistanceMetres: null,
      weeklyMinutes: 200,
      longestEasyMinutes: 45,
    });

    await save(account, THIRTY_KM);

    expect((await onboarding(account)).profile).toEqual(STORED_THIRTY_KM);
  });

  it.each<[string, object]>([
    ['nothing run yet, as a distance', { weeklyDistanceMetres: 0, longestEasyMinutes: 0 }],
    ['nothing run yet, as time', { weeklyMinutes: 0, longestEasyMinutes: 0 }],
    ['the most distance', { weeklyDistanceMetres: 300_000, longestEasyMinutes: 300 }],
    ['the most time', { weeklyMinutes: 1500, longestEasyMinutes: 300 }],
    ['a longest easy time equal to the weekly time', { weeklyMinutes: 90, longestEasyMinutes: 90 }],
  ])('accepts %s', async (_case, facts) => {
    const body = await save(await newAccount(), { distanceUnit: 'KILOMETRES', ...facts });

    expect(body.errors).toBeUndefined();
    expect(body.data.saveRunningNow.profile).toMatchObject(facts);
    expect(body.data.saveRunningNow.missingFacts).not.toContain('WEEKLY_VOLUME');
    expect(body.data.saveRunningNow.missingFacts).not.toContain('LONGEST_EASY_TIME');
  });

  it.each<[string, object, string, string]>([
    ['no weekly volume', { longestEasyMinutes: 30 }, 'weeklyDistanceMetres', 'not both'],
    [
      'weekly volume both ways',
      { weeklyDistanceMetres: 1000, weeklyMinutes: 100, longestEasyMinutes: 30 },
      'weeklyMinutes',
      'not both',
    ],
    [
      'a negative distance',
      { weeklyDistanceMetres: -1, longestEasyMinutes: 0 },
      'weeklyDistanceMetres',
      'from 0 to 300 km',
    ],
    [
      'too much distance',
      { weeklyDistanceMetres: 300_001, longestEasyMinutes: 0 },
      'weeklyDistanceMetres',
      'from 0 to 300 km',
    ],
    [
      'a negative weekly time',
      { weeklyMinutes: -1, longestEasyMinutes: 0 },
      'weeklyMinutes',
      'from 0 to 1500',
    ],
    [
      'too much weekly time',
      { weeklyMinutes: 1501, longestEasyMinutes: 0 },
      'weeklyMinutes',
      'from 0 to 1500',
    ],
    [
      'a negative longest easy time',
      { weeklyMinutes: 100, longestEasyMinutes: -1 },
      'longestEasyMinutes',
      'from 0 to 300',
    ],
    [
      'too long an easy time',
      { weeklyMinutes: 1000, longestEasyMinutes: 301 },
      'longestEasyMinutes',
      'from 0 to 300',
    ],
    [
      'a longest easy time over the weekly time',
      { weeklyMinutes: 60, longestEasyMinutes: 61 },
      'longestEasyMinutes',
      'more than the weekly time',
    ],
  ])('refuses %s, naming the field and the rule', async (_case, facts, field, rule) => {
    const account = await newAccount();
    await save(account, THIRTY_KM);

    const body = await save(account, { distanceUnit: 'MILES', ...facts });

    expect(body.data).toBeFalsy();
    expect(body.errors[0].extensions).toMatchObject({ code: 'DOMAIN_VALIDATION_ERROR', field });
    expect(body.errors[0].message).toContain(rule);
    expect((await onboarding(account)).profile).toEqual(STORED_THIRTY_KM);
  });

  it('is refused while the runner is under 18', async () => {
    const account = await newAccount();
    const dateOfBirth = `${new Date().getUTCFullYear() - 10}-01-01`;
    await send(account, SAVE_ABOUT_YOU, { input: { dateOfBirth } });

    const body = await save(account, THIRTY_KM);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_UNDER_18' });
    expect((await onboarding(account)).profile.longestEasyMinutes).toBeNull();
  });

  it('is refused while the runner reports sharp pain', async () => {
    const account = await newAccount();
    await send(account, SAVE_HEALTH, { input: SHARP_PAIN });

    const body = await save(account, THIRTY_KM);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_SHARP_PAIN' });
    expect((await onboarding(account)).profile.longestEasyMinutes).toBeNull();
  });

  it('refuses a save without a token', async () => {
    const response = await request(app.getHttpServer())
      .post('/api/v1')
      .send({ query: SAVE_RUNNING_NOW, variables: { input: THIRTY_KM } });

    expect(response.body.errors[0].extensions).toMatchObject({ code: 'TOKEN_NOT_PROVIDED' });
  });
});
