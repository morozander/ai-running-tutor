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

const ME_QUERY = 'query Me { me { id email } }';

describe('Authentication (e2e)', () => {
  let app: INestApplication;
  const sub = randomUUID();
  const email = `${sub}@example.com`;

  const queryMe = (authorization?: string) => {
    const req = request(app.getHttpServer()).post('/api/v1');
    if (authorization !== undefined) {
      req.set('Authorization', authorization);
    }
    return req.send({ query: ME_QUERY });
  };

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

    const em = app.get(MikroORM).em.fork();
    await em.persistAndFlush(User.create({ id: sub, email, firstName: 'Test' }));
  });

  afterAll(async () => {
    await app?.get(MikroORM).em.fork().nativeDelete(User, { id: sub }, { filters: false });
    await app?.close();
  });

  it('answers a guarded query for a valid id token', async () => {
    const response = await queryMe(`Bearer ${signIdToken({ sub, email })}`);

    expect(response.body.errors).toBeUndefined();
    expect(response.body.data.me).toEqual({ id: sub, email });
  });

  const expectRejection = (response: request.Response, code: string) => {
    expect(response.body.data).toBeFalsy();
    expect(response.body.errors[0].extensions).toMatchObject({
      code,
      category: 'UNAUTHENTICATED',
    });
  };

  it('rejects a request without a token as TOKEN_NOT_PROVIDED', async () => {
    expectRejection(await queryMe(), 'TOKEN_NOT_PROVIDED');
  });

  it('rejects an expired token as TOKEN_EXPIRED', async () => {
    const expired = signIdToken({ sub, email, exp: Math.floor(Date.now() / 1000) - 60 });

    expectRejection(await queryMe(`Bearer ${expired}`), 'TOKEN_EXPIRED');
  });

  it.each([
    ['a header that is not a Bearer token', () => `Basic ${signIdToken({ sub, email })}`],
    ['a string that is not a JWT', () => 'Bearer not-a-jwt'],
    [
      'a signature from another key',
      () => `Bearer ${signIdToken({ sub, email }, { foreignKey: true })}`,
    ],
    ['another audience', () => `Bearer ${signIdToken({ sub, email, aud: 'another-client' })}`],
    ['an access token', () => `Bearer ${signIdToken({ sub, email, token_use: 'access' })}`],
    [
      'another issuer',
      () => `Bearer ${signIdToken({ sub, email, iss: 'https://issuer.example.com/pool' })}`,
    ],
  ])('rejects %s as TOKEN_INVALID', async (_case, authorization) => {
    expectRejection(await queryMe(authorization()), 'TOKEN_INVALID');
  });
});
