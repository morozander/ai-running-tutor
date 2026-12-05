import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const ONBOARDING_FIELDS =
  'state missingFacts profile { goalTrack raceDistance targetTimeSeconds goalDate }';
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;
const SAVE_GOAL = `mutation SaveGoal($input: GoalInput!) {
  saveGoal(input: $input) { ${ONBOARDING_FIELDS} }
}`;
const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { state }
}`;

const GOAL_FACTS = ['GOAL_TRACK', 'RACE_DISTANCE', 'TARGET_TIME'];

const NO_GOAL_ANSWERS = { raceDistance: null, targetTimeSeconds: null, goalDate: null };

const daysFromToday = (days: number) =>
  new Date(Date.now() + days * 86_400_000).toISOString().slice(0, 10);

const seconds = (hours: number, minutes: number) => hours * 3600 + minutes * 60;

/** Each distance with its fastest and slowest accepted time. */
const BOUNDS: [string, number, number][] = [
  ['FIVE_K', seconds(0, 12), seconds(1, 30)],
  ['TEN_K', seconds(0, 26), seconds(3, 0)],
  ['HALF_MARATHON', seconds(0, 57), seconds(6, 0)],
  ['MARATHON', seconds(2, 0), seconds(8, 0)],
];

type Account = { sub: string; email: string };

describe('Onboarding: Goal (e2e)', () => {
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

  const saveGoal = async (account: Account, input: object) =>
    (await send(account, SAVE_GOAL, { input })).body;

  const missingGoalFacts = ({ missingFacts }: { missingFacts: string[] }) =>
    missingFacts.filter((fact) => GOAL_FACTS.includes(fact));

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

  it('saves a longevity goal, which asks for nothing more', async () => {
    const account = await newAccount();

    const body = await saveGoal(account, { goalTrack: 'LONGEVITY' });

    expect(body.errors).toBeUndefined();
    expect(body.data.saveGoal.profile).toEqual({ goalTrack: 'LONGEVITY', ...NO_GOAL_ANSWERS });
    expect(missingGoalFacts(body.data.saveGoal)).toEqual([]);
    expect(await onboarding(account)).toEqual(body.data.saveGoal);
  });

  it.each(
    BOUNDS,
  )('saves a finish-line goal at %s, with or without a race date', async (distance) => {
    const account = await newAccount();

    const undated = await saveGoal(account, { goalTrack: 'FINISH_LINE', raceDistance: distance });

    expect(undated.errors).toBeUndefined();
    expect(undated.data.saveGoal.profile).toEqual({
      ...NO_GOAL_ANSWERS,
      goalTrack: 'FINISH_LINE',
      raceDistance: distance,
    });
    expect(missingGoalFacts(undated.data.saveGoal)).toEqual([]);

    const goalDate = daysFromToday(60);
    await saveGoal(account, { goalTrack: 'FINISH_LINE', raceDistance: distance, goalDate });

    expect((await onboarding(account)).profile.goalDate).toBe(goalDate);
  });

  it('saves a performance goal with its distance, target time and date', async () => {
    const account = await newAccount();
    const input = {
      goalTrack: 'PERFORMANCE',
      raceDistance: 'TEN_K',
      targetTimeSeconds: 2999,
      goalDate: daysFromToday(2),
    };

    const body = await saveGoal(account, input);

    expect(body.errors).toBeUndefined();
    expect((await onboarding(account)).profile).toEqual(input);
    expect(missingGoalFacts(body.data.saveGoal)).toEqual([]);
  });

  it.each([
    ['finish-line', 'FINISH_LINE', {}, ['RACE_DISTANCE']],
    ['performance', 'PERFORMANCE', {}, ['RACE_DISTANCE', 'TARGET_TIME']],
    ['performance with a distance', 'PERFORMANCE', { raceDistance: 'FIVE_K' }, ['TARGET_TIME']],
  ])('reports what a %s goal still lacks', async (_case, goalTrack, answers, missing) => {
    const body = await saveGoal(await newAccount(), { goalTrack, ...answers });

    expect(body.errors).toBeUndefined();
    expect(missingGoalFacts(body.data.saveGoal)).toEqual(missing);
  });

  it.each([
    ['finish-line', { goalTrack: 'FINISH_LINE', raceDistance: 'MARATHON' }, 'MARATHON'],
    ['longevity', { goalTrack: 'LONGEVITY' }, null],
  ])('clears what a %s goal does not use', async (_case, input, raceDistance) => {
    const account = await newAccount();
    await saveGoal(account, {
      goalTrack: 'PERFORMANCE',
      raceDistance: 'TEN_K',
      targetTimeSeconds: 3000,
      goalDate: daysFromToday(30),
    });

    // An answer the new track does not use is dropped even when the request sends it.
    await saveGoal(account, { ...input, targetTimeSeconds: 1 });

    expect((await onboarding(account)).profile).toEqual({
      ...NO_GOAL_ANSWERS,
      goalTrack: input.goalTrack,
      raceDistance,
    });
  });

  it('ignores whatever a longevity goal is sent besides the track', async () => {
    const body = await saveGoal(await newAccount(), {
      goalTrack: 'LONGEVITY',
      raceDistance: 'FIVE_K',
      targetTimeSeconds: 1,
      goalDate: 'whenever',
    });

    expect(body.errors).toBeUndefined();
    expect(body.data.saveGoal.profile).toEqual({ goalTrack: 'LONGEVITY', ...NO_GOAL_ANSWERS });
  });

  it.each([
    ['today', daysFromToday(0), 'after today'],
    ['in the past', daysFromToday(-1), 'after today'],
    ['not a day that exists', '2999-02-29', 'as YYYY-MM-DD'],
    ['not a date', '17.05.2999', 'as YYYY-MM-DD'],
  ])('refuses a goal date %s, naming the field', async (_case, goalDate, rule) => {
    const account = await newAccount();

    const body = await saveGoal(account, {
      goalTrack: 'FINISH_LINE',
      raceDistance: 'FIVE_K',
      goalDate,
    });

    expect(body.errors[0].extensions).toMatchObject({
      code: 'DOMAIN_VALIDATION_ERROR',
      field: 'goalDate',
    });
    expect(body.errors[0].message).toContain(rule);
    expect((await onboarding(account)).state).toBe('NOT_STARTED');
  });

  it.each(BOUNDS)('accepts a %s target time at both ends', async (distance, fastest, slowest) => {
    const account = await newAccount();

    for (const targetTimeSeconds of [fastest, slowest]) {
      const body = await saveGoal(account, {
        goalTrack: 'PERFORMANCE',
        raceDistance: distance,
        targetTimeSeconds,
      });

      expect(body.errors).toBeUndefined();
      expect(body.data.saveGoal.profile.targetTimeSeconds).toBe(targetTimeSeconds);
    }
  });

  it.each(
    BOUNDS,
  )('refuses a %s target time past either end', async (distance, fastest, slowest) => {
    const account = await newAccount();
    await saveGoal(account, { goalTrack: 'LONGEVITY' });

    for (const targetTimeSeconds of [fastest - 1, slowest + 1]) {
      const body = await saveGoal(account, {
        goalTrack: 'PERFORMANCE',
        raceDistance: distance,
        targetTimeSeconds,
      });

      expect(body.errors[0].extensions).toMatchObject({
        code: 'DOMAIN_VALIDATION_ERROR',
        field: 'targetTimeSeconds',
      });
    }
    expect((await onboarding(account)).profile).toEqual({
      goalTrack: 'LONGEVITY',
      ...NO_GOAL_ANSWERS,
    });
  });

  it('states the bounds of the distance in the refusal', async () => {
    const body = await saveGoal(await newAccount(), {
      goalTrack: 'PERFORMANCE',
      raceDistance: 'HALF_MARATHON',
      targetTimeSeconds: 60,
    });

    expect(body.errors[0].message).toBe('Target time must be from 0:57:00 to 6:00:00');
  });

  it('refuses a target time that has no distance to judge it by', async () => {
    const body = await saveGoal(await newAccount(), {
      goalTrack: 'PERFORMANCE',
      targetTimeSeconds: 3000,
    });

    expect(body.errors[0].extensions).toMatchObject({
      code: 'DOMAIN_VALIDATION_ERROR',
      field: 'raceDistance',
    });
  });

  it('refuses the step while the runner is under 18', async () => {
    const account = await newAccount();
    await send(account, SAVE_ABOUT_YOU, { input: { dateOfBirth: daysFromToday(-3650) } });

    const body = await saveGoal(account, { goalTrack: 'LONGEVITY' });

    expect(body.errors[0].extensions).toMatchObject({ code: 'ONBOARDING_UNDER_18' });
    expect((await onboarding(account)).profile.goalTrack).toBeNull();
  });

  it("saves the caller's goal only", async () => {
    const first = await newAccount();
    const second = await newAccount();

    await saveGoal(first, { goalTrack: 'LONGEVITY' });

    expect((await onboarding(second)).profile).toBeNull();
  });
});
