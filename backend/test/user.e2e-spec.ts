import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

const USER_QUERY = 'query User($id: ID!) { user(id: $id) { id email } }';

describe('The user query (e2e)', () => {
  let app: INestApplication;
  const sub = randomUUID();
  const email = `${sub}@example.com`;

  const queryUser = (token?: string) => {
    const req = request(app.getHttpServer()).post('/api/v1');
    if (token) {
      req.set('Authorization', `Bearer ${token}`);
    }
    return req.send({ query: USER_QUERY, variables: { id: sub } });
  };

  const adminToken = () =>
    signIdToken({ sub: randomUUID(), email: 'admin@example.com', 'cognito:groups': ['Admin'] });

  beforeAll(async () => {
    app = await startTestApp();
    await app
      .get(MikroORM)
      .em.fork()
      .persistAndFlush(User.create({ id: sub, email }));
  });

  afterAll(async () => {
    await app?.get(MikroORM).em.fork().nativeDelete(User, { id: sub }, { filters: false });
    await app?.close();
  });

  it('returns any user to an admin', async () => {
    const response = await queryUser(adminToken());

    expect(response.body.errors).toBeUndefined();
    expect(response.body.data.user).toEqual({ id: sub, email });
  });

  it('refuses an account that is not an admin', async () => {
    const response = await queryUser(signIdToken({ sub, email }));

    expect(response.body.data).toBeFalsy();
    expect(response.body.errors[0].message).toBe('Insufficient permissions');
  });

  it('refuses a request without a token', async () => {
    const response = await queryUser();

    expect(response.body.data).toBeFalsy();
    expect(response.body.errors[0].extensions.code).toBe('TOKEN_NOT_PROVIDED');
  });
});
