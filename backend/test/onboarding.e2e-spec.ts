import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const ONBOARDING_FIELDS = 'state missingFacts profile { dateOfBirth }';
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;

const EVERY_REQUIRED_FACT = [
  'DATE_OF_BIRTH',
  'WEEKLY_VOLUME',
  'LONGEST_EASY_TIME',
  'AVAILABILITY',
  'INJURY_HISTORY',
  'CURRENT_PAIN',
  'GOAL_TRACK',
];
const AFTER_ABOUT_YOU = EVERY_REQUIRED_FACT.filter((fact) => fact !== 'DATE_OF_BIRTH');

const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { ${ONBOARDING_FIELDS} }
}`;

const today = () => new Date().toISOString().slice(0, 10);

const daysFromToday = (days: number) =>
  new Date(Date.now() + days * 86_400_000).toISOString().slice(0, 10);

/** A date of birth that is `years` old today. */
const yearsAgo = (years: number) => {
  const date = today();
  // 28 rather than 29 February: the year it lands in may have no 29th.
  return `${Number(date.slice(0, 4)) - years}${date.slice(4).replace('02-29', '02-28')}`;
};

type Account = { sub: string; email: string };

describe('Onboarding (e2e)', () => {
  let app: INestApplication;
  const createdSubs: string[] = [];

  const send = (account: Account, query: string, variables?: object) =>
    request(app.getHttpServer())
      .post('/api/v1')
      .set('Authorization', `Bearer ${signIdToken(account)}`)
      .send({ query, variables });

  const me = async (account: Account) => (await send(account, ME_QUERY)).body;

  /** An account that has signed in once, as both clients do before anything else. */
  const newAccount = async (): Promise<Account> => {
    const sub = randomUUID();
    createdSubs.push(sub);
    const account = { sub, email: `${sub}@example.com` };
    await me(account);
    return account;
  };

  const saveAboutYou = async (account: Account, dateOfBirth: string) =>
    (await send(account, SAVE_ABOUT_YOU, { input: { dateOfBirth } })).body;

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

  it('reports a new account as not started, with every required fact missing', async () => {
    const account = await newAccount();

    const body = await me(account);

    expect(body.errors).toBeUndefined();
    expect(body.data.me.onboarding).toEqual({
      state: 'NOT_STARTED',
      missingFacts: EVERY_REQUIRED_FACT,
      profile: null,
    });
  });

  it('creates no profile on sign-in', async () => {
    const account = await newAccount();
    await me(account);

    expect(await storedProfiles(account)).toEqual([]);
  });

  it('saves the date of birth, creating the profile, and drops it from the missing facts', async () => {
    const account = await newAccount();

    const body = await saveAboutYou(account, '1990-05-17');

    const expected = {
      state: 'IN_PROGRESS',
      missingFacts: AFTER_ABOUT_YOU,
      profile: { dateOfBirth: '1990-05-17' },
    };
    expect(body.errors).toBeUndefined();
    expect(body.data.saveAboutYou).toEqual(expected);
    // A second sign-in, as from another device, is told the same.
    expect((await me(account)).data.me.onboarding).toEqual(expected);
  });

  it('replaces the date of birth when the step is saved again', async () => {
    const account = await newAccount();
    await saveAboutYou(account, '1990-05-17');

    await saveAboutYou(account, '1985-01-02');

    expect((await me(account)).data.me.onboarding.profile).toEqual({ dateOfBirth: '1985-01-02' });
    expect(await storedProfiles(account)).toHaveLength(1);
  });

  it('starts a new profile for an account whose profile was soft-deleted', async () => {
    const account = await newAccount();
    await saveAboutYou(account, '1990-05-17');
    await app
      .get(MikroORM)
      .em.fork()
      .nativeUpdate(RunnerProfile, { account: account.sub }, { deletedAt: new Date() });

    const body = await saveAboutYou(account, '1985-01-02');

    expect(body.errors).toBeUndefined();
    expect((await me(account)).data.me.onboarding.profile).toEqual({ dateOfBirth: '1985-01-02' });
    expect(await storedProfiles(account)).toHaveLength(2);
  });

  it('makes one profile when first saves arrive together', async () => {
    const account = await newAccount();

    const bodies = await Promise.all(
      Array.from({ length: 6 }, () => saveAboutYou(account, '1990-05-17')),
    );

    expect(bodies.flatMap((body) => body.errors ?? [])).toEqual([]);
    expect(await storedProfiles(account)).toHaveLength(1);
  });

  it.each([
    '1900-01-01',
    today(),
  ])('accepts %s, an end of the date-of-birth range', async (date) => {
    const body = await saveAboutYou(await newAccount(), date);

    expect(body.errors).toBeUndefined();
    expect(body.data.saveAboutYou.profile).toEqual({ dateOfBirth: date });
  });

  it.each([
    ['before 1900', '1899-12-31', 'from 1900-01-01 up to today'],
    ['after today', daysFromToday(2), 'from 1900-01-01 up to today'],
    ['not a day that exists', '2001-02-29', 'as YYYY-MM-DD'],
    ['not a date', '17.05.1990', 'as YYYY-MM-DD'],
  ])('refuses a date of birth %s, naming the field and the rule', async (_case, value, rule) => {
    const account = await newAccount();

    const body = await saveAboutYou(account, value);

    expect(body.data).toBeFalsy();
    expect(body.errors[0].extensions).toMatchObject({
      code: 'DOMAIN_VALIDATION_ERROR',
      field: 'dateOfBirth',
    });
    expect(body.errors[0].message).toContain(rule);
    expect(JSON.stringify(body)).not.toContain(value);
    expect(await storedProfiles(account)).toEqual([]);
  });

  it('keeps the stored date of birth when a new one is refused', async () => {
    const account = await newAccount();
    await saveAboutYou(account, '1990-05-17');

    await saveAboutYou(account, '1899-12-31');

    expect((await me(account)).data.me.onboarding.profile).toEqual({ dateOfBirth: '1990-05-17' });
  });

  it.each([
    ['a value of the wrong type', { dateOfBirth: 19900517 }],
    ['a field the step does not have', { dateOfBirth: '1990-05-17', biologicalSex: 'x' }],
  ])('does not repeat the date of birth when the request has %s', async (_case, input) => {
    const body = (await send(await newAccount(), SAVE_ABOUT_YOU, { input })).body;

    expect(body.errors).toHaveLength(1);
    expect(JSON.stringify(body)).not.toMatch(/1990-?05-?17/);
  });

  it('holds a runner under 18 in the under-18 state until the date of birth is corrected', async () => {
    const account = await newAccount();

    const minor = await saveAboutYou(account, yearsAgo(17));

    expect(minor.data.saveAboutYou.state).toBe('UNDER_18');
    expect((await me(account)).data.me.onboarding.state).toBe('UNDER_18');

    const corrected = await saveAboutYou(account, yearsAgo(18));

    expect(corrected.data.saveAboutYou.state).toBe('IN_PROGRESS');
  });

  it('acts on the caller only, and one account never sees another profile', async () => {
    const first = await newAccount();
    const second = await newAccount();

    await saveAboutYou(first, '1990-05-17');

    expect((await me(second)).data.me.onboarding).toMatchObject({
      state: 'NOT_STARTED',
      profile: null,
    });
    await saveAboutYou(second, '1970-03-04');
    expect((await me(first)).data.me.onboarding.profile).toEqual({ dateOfBirth: '1990-05-17' });
  });

  it('refuses an input that names an account', async () => {
    const first = await newAccount();
    const second = await newAccount();

    const body = (
      await send(first, SAVE_ABOUT_YOU, {
        input: { dateOfBirth: '1990-05-17', accountId: second.sub },
      })
    ).body;

    expect(body.errors).toHaveLength(1);
    expect(await storedProfiles(second)).toEqual([]);
  });

  it("does not let an admin read another account's onboarding", async () => {
    const runner = await newAccount();
    await saveAboutYou(runner, '1990-05-17');
    const admin = { sub: randomUUID(), email: 'admin@example.com', 'cognito:groups': ['Admin'] };

    const body = (
      await send(
        admin,
        `query User($id: ID!) { user(id: $id) { id onboarding { ${ONBOARDING_FIELDS} } } }`,
        { id: runner.sub },
      )
    ).body;

    expect(body.errors[0].extensions).toMatchObject({ code: 'UNAUTHORIZED_OPERATION' });
    expect(JSON.stringify(body)).not.toContain('1990-05-17');
  });

  it('refuses a save without a token', async () => {
    const response = await request(app.getHttpServer())
      .post('/api/v1')
      .send({ query: SAVE_ABOUT_YOU, variables: { input: { dateOfBirth: '1990-05-17' } } });

    expect(response.body.errors[0].extensions).toMatchObject({ code: 'TOKEN_NOT_PROVIDED' });
  });

  it('asks about no biological sex or resting heart rate', async () => {
    const body = (
      await send(
        await newAccount(),
        '{ __schema { types { fields { name } inputFields { name } } } }',
      )
    ).body;

    expect(JSON.stringify(body.data)).not.toMatch(/"name":"[a-z]*(sex|gender|resting)[a-z]*"/i);
  });
});
