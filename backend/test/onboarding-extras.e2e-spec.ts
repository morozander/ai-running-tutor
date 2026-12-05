import { randomUUID } from 'node:crypto';
import { LockMode, MikroORM } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const EXTRAS_FIELDS = `pastRace { distance timeSeconds date }
  cooperResultMetres longRunDay hasCrossTrainingAccess perceivedAerobicComfort hasHeartRateMonitor
  lactateThresholdHeartRate { bpm measuredOn } measuredMaxHeartRate { bpm measuredOn }`;
const ONBOARDING_FIELDS = `state missingFacts profile { ${EXTRAS_FIELDS} }`;
const ME_QUERY = `query Me { me { id onboarding { ${ONBOARDING_FIELDS} } } }`;
const SAVE_EXTRAS = `mutation SaveExtras($input: ExtrasInput!) {
  saveExtras(input: $input) { ${ONBOARDING_FIELDS} }
}`;
const SAVE_AVAILABILITY = `mutation SaveAvailability($input: AvailabilityInput!) {
  saveAvailability(input: $input) { ${ONBOARDING_FIELDS} }
}`;
const SAVE_ABOUT_YOU = `mutation SaveAboutYou($input: AboutYouInput!) {
  saveAboutYou(input: $input) { state }
}`;
const SAVE_HEALTH = `mutation SaveHealth($input: HealthInput!) {
  saveHealth(input: $input) { state }
}`;

const daysFromToday = (days: number) =>
  new Date(Date.now() + days * 86_400_000).toISOString().slice(0, 10);

const NO_EXTRAS = {
  pastRace: null,
  cooperResultMetres: null,
  longRunDay: null,
  hasCrossTrainingAccess: null,
  perceivedAerobicComfort: null,
  hasHeartRateMonitor: null,
  lactateThresholdHeartRate: null,
  measuredMaxHeartRate: null,
};

const EVERY_EXTRA = {
  pastRace: { distance: 'TEN_K', timeSeconds: 3120, date: daysFromToday(-200) },
  cooperResultMetres: 2400,
  longRunDay: 'SUNDAY',
  hasCrossTrainingAccess: false,
  perceivedAerobicComfort: 2,
  hasHeartRateMonitor: true,
  lactateThresholdHeartRate: { bpm: 168, measuredOn: daysFromToday(-30) },
  measuredMaxHeartRate: { bpm: 191, measuredOn: daysFromToday(0) },
};

const DAYS = [
  { day: 'TUESDAY', minutes: 45 },
  { day: 'SUNDAY', minutes: 120 },
];

const race = (facts: object) => ({
  pastRace: { distance: 'TEN_K', timeSeconds: 3000, date: daysFromToday(-1), ...facts },
});

const heartRate = (name: string, facts: object) => ({
  [name]: { bpm: 170, measuredOn: daysFromToday(-1), ...facts },
});

type Refused = [string, object, string];

const REFUSED_HEART_RATES = ['lactateThresholdHeartRate', 'measuredMaxHeartRate'].flatMap(
  (name): Refused[] => [
    [`a low ${name}`, heartRate(name, { bpm: 99 }), `${name}.bpm`],
    [`a high ${name}`, heartRate(name, { bpm: 231 }), `${name}.bpm`],
    [
      `a ${name} measured tomorrow`,
      heartRate(name, { measuredOn: daysFromToday(1) }),
      `${name}.measuredOn`,
    ],
    [
      `a ${name} measured on no date`,
      heartRate(name, { measuredOn: 'lately' }),
      `${name}.measuredOn`,
    ],
  ],
);

type Account = { sub: string; email: string };

describe('Onboarding: Optional extras (e2e)', () => {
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

  const saveExtras = async (account: Account, input: object) =>
    (await send(account, SAVE_EXTRAS, { input })).body;

  const saveAvailability = async (account: Account, days: object[]) =>
    (await send(account, SAVE_AVAILABILITY, { input: { days } })).body;

  /** An account with days a long run can be named from. */
  const trainingAccount = async () => {
    const account = await newAccount();
    await saveAvailability(account, DAYS);
    return account;
  };

  /** Resolves once `count` statements naming one of `ids` wait for a lock. */
  const untilWaiting = async (count: number, ids: string[]) => {
    const connection = app.get(MikroORM).em.fork().getConnection();
    for (let attempt = 0; attempt < 200; attempt += 1) {
      const [{ waiting }] = await connection.execute<{ waiting: number }[]>(
        `select count(*)::int as waiting from pg_stat_activity
         where datname = current_database() and wait_event_type = 'Lock'
         and query ~ ?`,
        [ids.join('|')],
      );
      if (waiting >= count) return;
      await new Promise((resolve) => setTimeout(resolve, 25));
    }
    throw new Error(`Never saw ${count} statements waiting`);
  };

  /**
   * Sends the saves while the account's profile is held locked, and lets go once all of
   * them wait, so that they are certain to overlap.
   */
  const overlapping = async (account: Account, ...saves: (() => Promise<unknown>)[]) => {
    let release = () => {};
    const released = new Promise<void>((resolve) => {
      release = resolve;
    });
    let held = (_profileId: string) => {};
    const holding = new Promise<string>((resolve) => {
      held = resolve;
    });
    const holder = app
      .get(MikroORM)
      .em.fork()
      .transactional(async (em) => {
        const { id } = await em.findOneOrFail(
          RunnerProfile,
          { account: account.sub },
          { lockMode: LockMode.PESSIMISTIC_WRITE },
        );
        held(id);
        await released;
      });
    const profileId = await holding;
    // Sent from out here: a request sent from inside would join the holder's transaction.
    const sent = Promise.all(saves.map((save) => save()));
    try {
      await untilWaiting(saves.length, [account.sub, profileId]);
    } finally {
      release();
      await holder;
    }
    return sent;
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

  it('saves every extra, which a second client of the account then sees', async () => {
    const account = await trainingAccount();

    const body = await saveExtras(account, EVERY_EXTRA);

    expect(body.errors).toBeUndefined();
    expect(body.data.saveExtras.profile).toEqual(EVERY_EXTRA);
    expect(await onboarding(account)).toEqual(body.data.saveExtras);
  });

  it('takes none of them, and requires none of them', async () => {
    const account = await newAccount();
    const { missingFacts } = await onboarding(account);

    const body = await saveExtras(account, {});

    expect(body.errors).toBeUndefined();
    expect(body.data.saveExtras.profile).toEqual(NO_EXTRAS);
    expect(body.data.saveExtras.missingFacts).toEqual(missingFacts);
  });

  it('replaces the whole step when saved again', async () => {
    const account = await trainingAccount();
    await saveExtras(account, EVERY_EXTRA);

    await saveExtras(account, { cooperResultMetres: 2500, pastRace: null });

    expect((await onboarding(account)).profile).toEqual({
      ...NO_EXTRAS,
      cooperResultMetres: 2500,
    });
  });

  it.each([
    ['a Cooper result at the near end', { cooperResultMetres: 1000 }],
    ['a Cooper result at the far end', { cooperResultMetres: 5000 }],
    ['the lowest comfort', { perceivedAerobicComfort: 1 }],
    ['the highest comfort', { perceivedAerobicComfort: 5 }],
    ['no heart-rate monitor', { hasHeartRateMonitor: false }],
    ['the lowest heart rate', heartRate('lactateThresholdHeartRate', { bpm: 100 })],
    ['the highest heart rate', heartRate('measuredMaxHeartRate', { bpm: 230 })],
    [
      'a past race of today at the fastest time',
      race({ timeSeconds: 1560, date: daysFromToday(0) }),
    ],
    ['a past race at the slowest time', race({ timeSeconds: 10_800, date: '2001-02-03' })],
  ])('accepts %s', async (_case, input) => {
    const body = await saveExtras(await newAccount(), input);

    expect(body.errors).toBeUndefined();
    expect(body.data.saveExtras.profile).toEqual({ ...NO_EXTRAS, ...input });
  });

  it.each<Refused>([
    ['a Cooper result too short', { cooperResultMetres: 999 }, 'cooperResultMetres'],
    ['a Cooper result too long', { cooperResultMetres: 5001 }, 'cooperResultMetres'],
    ['a comfort below 1', { perceivedAerobicComfort: 0 }, 'perceivedAerobicComfort'],
    ['a comfort above 5', { perceivedAerobicComfort: 6 }, 'perceivedAerobicComfort'],
    ['a long-run day not trained on', { longRunDay: 'MONDAY' }, 'longRunDay'],
    ['a past race too fast', race({ timeSeconds: 1559 }), 'pastRace.timeSeconds'],
    ['a past race too slow', race({ timeSeconds: 10_801 }), 'pastRace.timeSeconds'],
    ['a past race still to come', race({ date: daysFromToday(1) }), 'pastRace.date'],
    ['a past race on no real day', race({ date: '2001-02-29' }), 'pastRace.date'],
    ...REFUSED_HEART_RATES,
  ])('refuses %s, naming the field, and saves nothing', async (_case, input, field) => {
    const account = await trainingAccount();

    const body = await saveExtras(account, { hasCrossTrainingAccess: true, ...input });

    expect(body.errors[0].extensions).toMatchObject({ code: 'DOMAIN_VALIDATION_ERROR', field });
    expect((await onboarding(account)).profile).toEqual(NO_EXTRAS);
  });

  it('states the rule of a heart rate, never the figure', async () => {
    const body = await saveExtras(
      await newAccount(),
      heartRate('measuredMaxHeartRate', { bpm: 987 }),
    );

    expect(body.errors[0].message).toBe('Measured maximum heart rate must be from 100 to 230 bpm');
    expect(JSON.stringify(body)).not.toContain('987');
  });

  it('keeps a figure the API cannot read out of its answer', async () => {
    const body = await saveExtras(
      await newAccount(),
      heartRate('lactateThresholdHeartRate', { bpm: 168.987 }),
    );

    expect(body.errors).toHaveLength(1);
    expect(JSON.stringify(body)).not.toContain('168.987');
  });

  it.each(['pastRace', 'lactateThresholdHeartRate'])('takes %s only whole', async (name) => {
    const body = await saveExtras(await newAccount(), { [name]: {} });

    expect(body.errors).toBeDefined();
  });

  it('refuses a long-run day before any day is available', async () => {
    const body = await saveExtras(await newAccount(), { longRunDay: 'SUNDAY' });

    expect(body.errors[0].extensions).toMatchObject({ field: 'longRunDay' });
  });

  it('clears the long-run day when its day stops being available, and only then', async () => {
    const account = await trainingAccount();
    await saveExtras(account, { longRunDay: 'SUNDAY', cooperResultMetres: 2000 });

    await saveAvailability(account, [{ day: 'SUNDAY', minutes: 90 }]);

    expect((await onboarding(account)).profile.longRunDay).toBe('SUNDAY');

    const body = await saveAvailability(account, [{ day: 'TUESDAY', minutes: 45 }]);

    expect(body.data.saveAvailability.profile).toEqual({ ...NO_EXTRAS, cooperResultMetres: 2000 });
    expect((await onboarding(account)).profile.longRunDay).toBeNull();
  });

  it('never leaves the long-run day outside availability when saves overlap', async () => {
    const account = await trainingAccount();

    await overlapping(
      account,
      () => saveAvailability(account, [{ day: 'TUESDAY', minutes: 45 }]),
      () => saveExtras(account, { longRunDay: 'SUNDAY' }),
    );

    // Whichever went first, the other was judged against what it left.
    const { profile } = await onboarding(account);
    expect(profile.longRunDay).toBeNull();
  });

  it.each([
    ['under 18', SAVE_ABOUT_YOU, { dateOfBirth: daysFromToday(-3650) }, 'ONBOARDING_UNDER_18'],
    [
      'in sharp pain',
      SAVE_HEALTH,
      { noPastInjuries: true, injuries: [], currentPain: 'SHARP' },
      'ONBOARDING_SHARP_PAIN',
    ],
  ])('refuses the step while the runner is %s', async (_case, mutation, input, code) => {
    const account = await newAccount();
    await send(account, mutation, { input });

    const body = await saveExtras(account, { cooperResultMetres: 2000 });

    expect(body.errors[0].extensions).toMatchObject({ code });
    expect((await onboarding(account)).profile.cooperResultMetres).toBeNull();
  });

  it("saves the caller's extras only", async () => {
    const first = await newAccount();
    const second = await newAccount();

    await saveExtras(first, { cooperResultMetres: 2000 });

    expect((await onboarding(second)).profile).toBeNull();
  });

  it('asks nowhere for biological sex or resting heart rate', async () => {
    const response = await request(app.getHttpServer())
      .post('/api/v1')
      .send({ query: '{ __schema { types { name fields { name } inputFields { name } } } }' });

    type Named = { name: string };
    type SchemaType = Named & { fields: Named[] | null; inputFields: Named[] | null };
    const names: string[] = (response.body.data.__schema.types as SchemaType[])
      .filter(({ name }) => !name.startsWith('__'))
      .flatMap(({ name, fields, inputFields }) => [
        name,
        ...[...(fields ?? []), ...(inputFields ?? [])].map((member) => member.name),
      ]);

    expect(names).toContain('cooperResultMetres');
    expect(names.filter((name) => /sex|gender|resting/i.test(name))).toEqual([]);
  });
});
