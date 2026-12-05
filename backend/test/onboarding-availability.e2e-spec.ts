import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const ONBOARDING_FIELDS = 'state missingFacts profile { availability { day minutes } }';
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;

const SAVE_AVAILABILITY = `mutation SaveAvailability($input: AvailabilityInput!) {
  saveAvailability(input: $input) { ${ONBOARDING_FIELDS} }
}`;

const SAVE_HEALTH = `mutation SaveHealth($input: HealthInput!) {
  saveHealth(input: $input) { state }
}`;

const SHARP_PAIN = { noPastInjuries: true, injuries: [], currentPain: 'SHARP' };

const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { state }
}`;

const TUESDAY_AND_SUNDAY = [
  { day: 'TUESDAY', minutes: 45 },
  { day: 'SUNDAY', minutes: 120 },
];

type Account = { sub: string; email: string };

describe('Onboarding, availability (e2e)', () => {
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

  const save = async (account: Account, days: object[]) =>
    (await send(account, SAVE_AVAILABILITY, { input: { days } })).body;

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

  it('saves the training days with their limits, and drops availability from the missing facts', async () => {
    const account = await newAccount();

    const body = await save(account, TUESDAY_AND_SUNDAY);

    const expected = {
      state: 'IN_PROGRESS',
      missingFacts: [
        'DATE_OF_BIRTH',
        'WEEKLY_VOLUME',
        'LONGEST_EASY_TIME',
        'INJURY_HISTORY',
        'CURRENT_PAIN',
        'GOAL_TRACK',
      ],
      profile: { availability: TUESDAY_AND_SUNDAY },
    };
    expect(body.errors).toBeUndefined();
    expect(body.data.saveAvailability).toEqual(expected);
    expect(await onboarding(account)).toEqual(expected);
  });

  it('keeps the days in week order, whatever order they were sent in', async () => {
    const account = await newAccount();

    await save(account, [...TUESDAY_AND_SUNDAY].reverse());

    expect((await onboarding(account)).profile.availability).toEqual(TUESDAY_AND_SUNDAY);
  });

  it('replaces every day when the step is saved again', async () => {
    const account = await newAccount();
    await save(account, TUESDAY_AND_SUNDAY);

    await save(account, [{ day: 'FRIDAY', minutes: 30 }]);

    expect((await onboarding(account)).profile.availability).toEqual([
      { day: 'FRIDAY', minutes: 30 },
    ]);
  });

  it('accepts all seven days, at both ends of the time limit', async () => {
    const days = ['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY'].map(
      (day, index) => ({ day, minutes: index % 2 ? 300 : 10 }),
    );

    const body = await save(await newAccount(), days);

    expect(body.errors).toBeUndefined();
    expect(body.data.saveAvailability.profile.availability).toEqual(days);
  });

  it.each<[string, object[], string, string]>([
    ['no day', [], 'days', 'at least one day'],
    [
      'a day given twice',
      [
        { day: 'MONDAY', minutes: 30 },
        { day: 'MONDAY', minutes: 40 },
      ],
      'days',
      'at most once',
    ],
    ['too little time', [{ day: 'MONDAY', minutes: 9 }], 'days.0.minutes', 'from 10 to 300'],
    [
      'too much time',
      [
        { day: 'MONDAY', minutes: 30 },
        { day: 'FRIDAY', minutes: 301 },
      ],
      'days.1.minutes',
      'from 10 to 300',
    ],
  ])('refuses %s, naming the field and the rule', async (_case, days, field, rule) => {
    const account = await newAccount();
    await save(account, TUESDAY_AND_SUNDAY);

    const body = await save(account, days);

    expect(body.data).toBeFalsy();
    expect(body.errors[0].extensions).toMatchObject({ code: 'DOMAIN_VALIDATION_ERROR', field });
    expect(body.errors[0].message).toContain(rule);
    expect((await onboarding(account)).profile.availability).toEqual(TUESDAY_AND_SUNDAY);
  });

  it('is refused while the runner is under 18', async () => {
    const account = await newAccount();
    const dateOfBirth = `${new Date().getUTCFullYear() - 10}-01-01`;
    await send(account, SAVE_ABOUT_YOU, { input: { dateOfBirth } });

    const body = await save(account, TUESDAY_AND_SUNDAY);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_UNDER_18' });
    expect((await onboarding(account)).profile.availability).toBeNull();
  });

  it('is refused while the runner reports sharp pain', async () => {
    const account = await newAccount();
    await send(account, SAVE_HEALTH, { input: SHARP_PAIN });

    const body = await save(account, TUESDAY_AND_SUNDAY);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_SHARP_PAIN' });
    expect((await onboarding(account)).profile.availability).toBeNull();
  });

  it('refuses a save without a token', async () => {
    const response = await request(app.getHttpServer())
      .post('/api/v1')
      .send({ query: SAVE_AVAILABILITY, variables: { input: { days: TUESDAY_AND_SUNDAY } } });

    expect(response.body.errors[0].extensions).toMatchObject({ code: 'TOKEN_NOT_PROVIDED' });
  });
});
