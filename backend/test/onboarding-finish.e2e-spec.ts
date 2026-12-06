import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const ONBOARDING_FIELDS = `state missingFacts profile {
  dateOfBirth weeklyMinutes availability { day minutes } currentPain goalTrack cooperResultMetres
}`;
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;
const FINISH = `mutation Finish { finishOnboarding { ${ONBOARDING_FIELDS} } }`;
const PAIN_STOPPED = `mutation PainStopped { reportPainStopped { ${ONBOARDING_FIELDS} } }`;

const save = (step: string) =>
  `mutation Save($input: ${step}Input!) { save${step}(input: $input) { ${ONBOARDING_FIELDS} } }`;

const daysFromToday = (days: number) =>
  new Date(Date.now() + days * 86_400_000).toISOString().slice(0, 10);

/** An accepted answer to every step, the required ones first. */
const REQUIRED_STEPS: Record<string, object> = {
  AboutYou: { dateOfBirth: '1990-05-17' },
  RunningNow: { distanceUnit: 'KILOMETRES', weeklyMinutes: 90, longestEasyMinutes: 30 },
  Availability: { days: [{ day: 'SUNDAY', minutes: 60 }] },
  Health: { noPastInjuries: true, injuries: [], currentPain: 'NIGGLE' },
  Goal: { goalTrack: 'LONGEVITY' },
};

const EVERY_STEP: Record<string, object> = {
  ...REQUIRED_STEPS,
  Extras: { cooperResultMetres: 2000 },
};

type Account = { sub: string; email: string };

describe('Onboarding: Finish (e2e)', () => {
  let app: INestApplication;
  const createdSubs: string[] = [];

  const send = (account: Account, query: string, variables?: object) =>
    request(app.getHttpServer())
      .post('/api/v1')
      .set('Authorization', `Bearer ${signIdToken(account)}`)
      .send({ query, variables });

  const onboarding = async (account: Account) =>
    (await send(account, ME_QUERY)).body.data.me.onboarding;

  /** An account that has signed in once, as both clients do before anything else. */
  const newAccount = async (): Promise<Account> => {
    const sub = randomUUID();
    createdSubs.push(sub);
    const account = { sub, email: `${sub}@example.com` };
    await send(account, ME_QUERY);
    return account;
  };

  const saveStep = async (account: Account, step: string, input: object) =>
    (await send(account, save(step), { input })).body;

  const finish = async (account: Account) => (await send(account, FINISH)).body;

  /** An account that gave the answers of `steps`. */
  const accountWith = async (steps: Record<string, object> = REQUIRED_STEPS) => {
    const account = await newAccount();
    for (const [step, input] of Object.entries(steps)) {
      await saveStep(account, step, input);
    }
    return account;
  };

  const finishedAtOf = async ({ sub }: Account) => {
    const profile = await app
      .get(MikroORM)
      .em.fork()
      .findOneOrFail(RunnerProfile, { account: sub });
    return profile.finishedAt;
  };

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

  it('stays in progress with nothing missing until Finish is pressed', async () => {
    const account = await accountWith();

    expect(await onboarding(account)).toMatchObject({ state: 'IN_PROGRESS', missingFacts: [] });
  });

  it('completes onboarding, which a second client of the account then sees', async () => {
    const account = await accountWith();

    const body = await finish(account);

    expect(body.errors).toBeUndefined();
    expect(body.data.finishOnboarding).toMatchObject({ state: 'COMPLETE', missingFacts: [] });
    expect(await onboarding(account)).toEqual(body.data.finishOnboarding);
    expect(await finishedAtOf(account)).toBeInstanceOf(Date);
  });

  it('changes nothing when Finish is sent again', async () => {
    const account = await accountWith();
    await finish(account);
    const finishedAt = await finishedAtOf(account);

    const body = await finish(account);

    expect(body.errors).toBeUndefined();
    expect(body.data.finishOnboarding.state).toBe('COMPLETE');
    expect(await finishedAtOf(account)).toEqual(finishedAt);
  });

  it('is refused to a runner who has not started, and creates no profile', async () => {
    const account = await newAccount();

    const body = await finish(account);

    expect(body.errors[0].extensions).toMatchObject({
      code: 'ONBOARDING_FACTS_MISSING',
      statusCode: 422,
    });
    expect(await onboarding(account)).toMatchObject({ state: 'NOT_STARTED', profile: null });
  });

  it.each(Object.keys(REQUIRED_STEPS))('is refused without the %s step', async (left) => {
    const { [left]: _left, ...others } = REQUIRED_STEPS;
    const account = await accountWith(others);

    const body = await finish(account);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_FACTS_MISSING' });
    expect((await onboarding(account)).state).not.toBe('COMPLETE');
  });

  it('is refused while the goal track lacks what it needs', async () => {
    const account = await accountWith({
      ...REQUIRED_STEPS,
      Goal: { goalTrack: 'PERFORMANCE', raceDistance: 'FIVE_K' },
    });

    const body = await finish(account);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_FACTS_MISSING' });
  });

  it.each([
    ['under 18', 'AboutYou', { dateOfBirth: daysFromToday(-3650) }, 'ONBOARDING_UNDER_18'],
    [
      'in sharp pain',
      'Health',
      { noPastInjuries: true, injuries: [], currentPain: 'SHARP' },
      'ONBOARDING_SHARP_PAIN',
    ],
  ])('is refused while the runner is %s', async (_case, step, input, code) => {
    const account = await accountWith();
    await saveStep(account, step, input);

    const body = await finish(account);

    expect(body.errors[0].extensions).toMatchObject({ code });
    expect((await onboarding(account)).state).not.toBe('COMPLETE');
  });

  it.each(Object.entries(EVERY_STEP))('refuses the %s step afterwards', async (step, input) => {
    const account = await accountWith();
    await finish(account);
    const finished = await onboarding(account);

    const body = await saveStep(account, step, input);

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_COMPLETE' });
    expect(await onboarding(account)).toEqual(finished);
  });

  it('refuses "my pain has stopped" afterwards', async () => {
    const account = await accountWith();
    await finish(account);

    const body = (await send(account, PAIN_STOPPED)).body;

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_COMPLETE' });
  });

  it("finishes the caller's onboarding only", async () => {
    const first = await accountWith();
    const second = await accountWith();

    await finish(first);

    expect((await onboarding(second)).state).toBe('IN_PROGRESS');
  });
});
