import { randomUUID } from 'node:crypto';
import { ID_TOKEN_VERIFIER, type IdTokenVerifier } from '@core/auth/cognito/id-token-verifier';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import { Test } from '@nestjs/testing';
import request from 'supertest';
import { migrateTestDatabase } from './support/database';
import {
  signIdToken,
  TEST_CLIENT_ID,
  TEST_REGION,
  TEST_USER_POOL_ID,
  testJwks,
} from './support/id-token';

const ME_QUERY = 'query Me { me { id email firstName lastName fullName lastLoginAt createdAt } }';

describe('The me query (e2e)', () => {
  let app: INestApplication;
  const createdSubs: string[] = [];

  const newAccount = () => {
    const sub = randomUUID();
    createdSubs.push(sub);
    return { sub, email: `${sub}@example.com` };
  };

  const queryMe = (claims: { sub: string; email: string }) =>
    request(app.getHttpServer())
      .post('/api/v1')
      .set('Authorization', `Bearer ${signIdToken(claims)}`)
      .send({ query: ME_QUERY });

  const storedRows = (sub: string) =>
    app.get(MikroORM).em.fork().find(User, { id: sub }, { filters: false });

  beforeAll(async () => {
    process.env.AWS_REGION = TEST_REGION;
    process.env.COGNITO_USER_POOL_ID = TEST_USER_POOL_ID;
    process.env.COGNITO_CLIENT_ID = TEST_CLIENT_ID;
    process.env.COGNITO_ISSUER = '';

    await migrateTestDatabase();

    const { AppModule } = await import('../src/app.module');
    const moduleFixture = await Test.createTestingModule({ imports: [AppModule] }).compile();
    app = moduleFixture.createNestApplication();
    await app.init();

    // Hand the verifier the public key, so no request leaves the test.
    app.get<IdTokenVerifier>(ID_TOKEN_VERIFIER).cacheJwks(testJwks);
  });

  afterAll(async () => {
    await app
      ?.get(MikroORM)
      .em.fork()
      .nativeDelete(User, { id: { $in: createdSubs } }, { filters: false });
    await app?.close();
  });

  it('creates the user on the first call, from the token alone', async () => {
    const { sub, email } = newAccount();

    const response = await queryMe({ sub, email: `  ${email.toUpperCase()} ` });

    expect(response.body.errors).toBeUndefined();
    expect(response.body.data.me).toMatchObject({
      id: sub,
      email,
      firstName: null,
      lastName: null,
      fullName: '',
      lastLoginAt: expect.any(String),
    });
    expect(await storedRows(sub)).toHaveLength(1);
  });

  it('returns the same row on the second call and records the new login time', async () => {
    const account = newAccount();

    const first = (await queryMe(account)).body.data.me;
    await new Promise((resolve) => setTimeout(resolve, 20));
    const second = (await queryMe(account)).body.data.me;

    expect(second.createdAt).toBe(first.createdAt);
    expect(Date.parse(second.lastLoginAt)).toBeGreaterThan(Date.parse(first.lastLoginAt));
    expect(await storedRows(account.sub)).toHaveLength(1);
  });

  it('makes one row when first calls arrive together', async () => {
    const account = newAccount();

    const responses = await Promise.all(Array.from({ length: 8 }, () => queryMe(account)));

    expect(responses.flatMap((response) => response.body.errors ?? [])).toEqual([]);
    expect(responses.map((response) => response.body.data.me.id)).toEqual(
      Array(8).fill(account.sub),
    );
    expect(await storedRows(account.sub)).toHaveLength(1);
  });
});
