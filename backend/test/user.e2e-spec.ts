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

  const queryUser = (token?: string, id: string = sub) => {
    const req = request(app.getHttpServer()).post('/api/v1');
    if (token) {
      req.set('Authorization', `Bearer ${token}`);
    }
    return req.send({ query: USER_QUERY, variables: { id } });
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
    expect(response.body.errors[0].extensions).toMatchObject({ code: 'FORBIDDEN' });
  });

  it('refuses a request without a token', async () => {
    const response = await queryUser();

    expect(response.body.data).toBeFalsy();
    expect(response.body.errors[0].extensions.code).toBe('TOKEN_NOT_PROVIDED');
  });

  it('reports an unknown id as ENTITY_NOT_FOUND', async () => {
    const response = await queryUser(adminToken(), randomUUID());

    expect(response.body.errors[0].extensions).toMatchObject({
      code: 'ENTITY_NOT_FOUND',
      statusCode: 404,
    });
  });

  it('answers an unexpected failure without its internal text', async () => {
    // Not a uuid, so the database itself rejects the read.
    const response = await queryUser(adminToken(), 'runner@example.com');

    expect(response.body.errors[0].message).toBe('Internal server error');
    expect(response.body.errors[0].extensions).toEqual({
      code: 'INTERNAL_SERVER_ERROR',
      statusCode: 500,
    });
    expect(JSON.stringify(response.body)).not.toContain('runner@example.com');
  });
});
