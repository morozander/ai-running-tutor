import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const ONBOARDING_FIELDS =
  'state missingFacts profile { dateOfBirth injuryHistory { noPastInjuries injuries } currentPain }';
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;

const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { ${ONBOARDING_FIELDS} }
}`;
const SAVE_HEALTH = `mutation SaveHealth($input: HealthInput!) {
  saveHealth(input: $input) { ${ONBOARDING_FIELDS} }
}`;
const REPORT_PAIN_STOPPED = `mutation ReportPainStopped {
  reportPainStopped { ${ONBOARDING_FIELDS} }
}`;

const NO_INJURIES = { noPastInjuries: true, injuries: [] as string[] };
const injured = (...injuries: string[]) => ({ noPastInjuries: false, injuries });
const health = (overrides: object = {}) => ({ ...NO_INJURIES, currentPain: 'NONE', ...overrides });

type Account = { sub: string; email: string };

describe('Onboarding: Health and the stop message (e2e)', () => {
  let app: INestApplication;
  const createdSubs: string[] = [];

  const send = (account: Account, query: string, variables?: object) =>
    request(app.getHttpServer())
      .post('/api/v1')
      .set('Authorization', `Bearer ${signIdToken(account)}`)
      .send({ query, variables });

  const onboardingOf = async (account: Account) =>
    (await send(account, ME_QUERY)).body.data.me.onboarding;

  const newAccount = async (): Promise<Account> => {
    const sub = randomUUID();
    createdSubs.push(sub);
    const account = { sub, email: `${sub}@example.com` };
    await onboardingOf(account);
    return account;
  };

  const saveAboutYou = async (account: Account, dateOfBirth = '1990-05-17') =>
    (await send(account, SAVE_ABOUT_YOU, { input: { dateOfBirth } })).body;

  const saveHealth = async (account: Account, input: object) =>
    (await send(account, SAVE_HEALTH, { input })).body;

  const reportPainStopped = async (account: Account) =>
    (await send(account, REPORT_PAIN_STOPPED)).body;

  const storedProfiles = (account: Account) =>
    app.get(MikroORM).em.fork().find(RunnerProfile, { account: account.sub }, { filters: false });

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

  it('gives no injury history or current pain before Health is saved', async () => {
    const account = await newAccount();
    await saveAboutYou(account);

    const onboarding = await onboardingOf(account);

    expect(onboarding.profile).toMatchObject({ injuryHistory: null, currentPain: null });
    expect(onboarding.missingFacts).toEqual(
      expect.arrayContaining(['INJURY_HISTORY', 'CURRENT_PAIN']),
    );
  });

  it('saves "none" as an answer of its own, and drops both facts from the missing ones', async () => {
    const account = await newAccount();

    const body = await saveHealth(account, health());

    expect(body.errors).toBeUndefined();
    expect(body.data.saveHealth.state).toBe('IN_PROGRESS');
    expect(body.data.saveHealth.profile).toMatchObject({
      injuryHistory: NO_INJURIES,
      currentPain: 'NONE',
    });
    expect(body.data.saveHealth.missingFacts).not.toContain('INJURY_HISTORY');
    expect(body.data.saveHealth.missingFacts).not.toContain('CURRENT_PAIN');
    expect(await onboardingOf(account)).toEqual(body.data.saveHealth);
  });

  it('saves named injuries, trimmed, and replaces them when the step is saved again', async () => {
    const account = await newAccount();
    await saveHealth(account, health(injured('  left Achilles  ', 'shin splints')));

    expect((await onboardingOf(account)).profile.injuryHistory).toEqual(
      injured('left Achilles', 'shin splints'),
    );

    await saveHealth(account, health(injured('runner’s knee')));

    expect((await onboardingOf(account)).profile.injuryHistory).toEqual(injured('runner’s knee'));

    await saveHealth(account, health());

    expect((await onboardingOf(account)).profile.injuryHistory).toEqual(NO_INJURIES);
    expect(await storedProfiles(account)).toHaveLength(1);
  });

  it('accepts 10 injuries of 100 characters after trimming', async () => {
    const names = Array.from({ length: 10 }, () => ` ${'a'.repeat(100)} `);

    const body = await saveHealth(await newAccount(), health(injured(...names)));

    expect(body.errors).toBeUndefined();
    expect(body.data.saveHealth.profile.injuryHistory.injuries).toHaveLength(10);
  });

  it.each([
    ['neither "none" nor a name', injured(), 'Name at least one injury'],
    ['"none" beside a name', { noPastInjuries: true, injuries: ['plantar'] }, 'none'],
    ['an empty name', injured('plantar', ''), 'must not be empty'],
    ['a blank name', injured('   '), 'must not be empty'],
    ['a name over 100 characters', injured(`plantar${'a'.repeat(94)}`), 'at most 100'],
    [
      'more than 10 injuries',
      injured(...Array.from({ length: 11 }, () => 'plantar')),
      'At most 10',
    ],
  ])('refuses %s, naming the field and the rule', async (_case, history, rule) => {
    const account = await newAccount();

    const body = await saveHealth(account, health(history));

    expect(body.data).toBeFalsy();
    expect(body.errors[0].extensions).toMatchObject({
      code: 'DOMAIN_VALIDATION_ERROR',
      field: 'injuries',
    });
    expect(body.errors[0].message).toContain(rule);
    expect(JSON.stringify(body)).not.toContain('plantar');
    expect(await storedProfiles(account)).toEqual([]);
  });

  it.each([
    ['a pain level that is not offered', health({ ...injured('plantar'), currentPain: 'plantar' })],
    ['an injury name of the wrong type', health(injured({ name: 'plantar' } as never))],
    ['a field the step does not have', health({ ...injured('plantar'), restingHeartRate: 50 })],
    ['a missing current pain', injured('plantar')],
  ])('does not repeat injuries when the request has %s', async (_case, input) => {
    const body = await saveHealth(await newAccount(), input);

    expect(body.errors).toHaveLength(1);
    expect(JSON.stringify(body)).not.toContain('plantar');
  });

  it('lets a runner with a niggle carry on with other steps', async () => {
    const account = await newAccount();

    const body = await saveHealth(account, health({ currentPain: 'NIGGLE' }));

    expect(body.data.saveHealth.state).toBe('IN_PROGRESS');
    expect((await saveAboutYou(account)).errors).toBeUndefined();
  });

  it('holds a runner with sharp pain until they say it has stopped', async () => {
    const account = await newAccount();
    await saveAboutYou(account);

    const sharp = await saveHealth(account, health({ currentPain: 'SHARP' }));

    expect(sharp.data.saveHealth.state).toBe('SHARP_PAIN');
    expect((await onboardingOf(account)).state).toBe('SHARP_PAIN');

    const refused = await saveAboutYou(account, '1985-01-02');

    expect(refused.errors[0].extensions).toMatchObject({
      code: 'ONBOARDING_SHARP_PAIN',
      statusCode: 422,
    });
    expect((await onboardingOf(account)).profile.dateOfBirth).toBe('1990-05-17');

    const stopped = await reportPainStopped(account);

    expect(stopped.errors).toBeUndefined();
    expect(stopped.data.reportPainStopped).toMatchObject({
      state: 'IN_PROGRESS',
      profile: { currentPain: 'NONE', injuryHistory: NO_INJURIES },
    });
    expect((await saveAboutYou(account)).errors).toBeUndefined();
  });

  it('accepts the Health step while sharp pain holds', async () => {
    const account = await newAccount();
    await saveHealth(account, health({ currentPain: 'SHARP' }));

    const body = await saveHealth(account, health({ currentPain: 'NIGGLE' }));

    expect(body.errors).toBeUndefined();
    expect(body.data.saveHealth.state).toBe('IN_PROGRESS');
  });

  it('changes nothing when there is no sharp pain to stop', async () => {
    const account = await newAccount();
    await saveHealth(account, health({ currentPain: 'NIGGLE' }));

    const body = await reportPainStopped(account);

    expect(body.errors).toBeUndefined();
    expect(body.data.reportPainStopped.profile.currentPain).toBe('NIGGLE');
  });

  it('neither creates a profile nor invents an answer for a runner who gave none', async () => {
    const fresh = await newAccount();
    const started = await newAccount();
    await saveAboutYou(started);

    expect((await reportPainStopped(fresh)).data.reportPainStopped.state).toBe('NOT_STARTED');
    expect(
      (await reportPainStopped(started)).data.reportPainStopped.profile.currentPain,
    ).toBeNull();
    expect(await storedProfiles(fresh)).toEqual([]);
  });

  it('refuses Health and "pain has stopped" under 18', async () => {
    const account = await newAccount();
    await saveAboutYou(account, `${new Date().getUTCFullYear() - 10}-01-01`);

    for (const body of [await saveHealth(account, health()), await reportPainStopped(account)]) {
      expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_UNDER_18' });
    }
  });

  it("stops only the caller's own pain", async () => {
    const hurt = await newAccount();
    const other = await newAccount();
    await saveHealth(hurt, health({ currentPain: 'SHARP' }));

    await reportPainStopped(other);

    expect((await onboardingOf(hurt)).state).toBe('SHARP_PAIN');
  });

  it.each([
    [SAVE_HEALTH, { input: health() }],
    [REPORT_PAIN_STOPPED, {}],
  ])('refuses a request without a token', async (query, variables) => {
    const response = await request(app.getHttpServer()).post('/api/v1').send({ query, variables });

    expect(response.body.errors[0].extensions).toMatchObject({ code: 'TOKEN_NOT_PROVIDED' });
  });
});
