import { randomUUID } from 'node:crypto';
import { MikroORM } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import type { INestApplication } from '@nestjs/common';
import request from 'supertest';
import { startTestApp } from './support/app';
import { signIdToken } from './support/id-token';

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
    app = await startTestApp();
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

  const expectTakenAccount = (response: request.Response, email: string) => {
    expect(response.body.data).toBeFalsy();
    expect(response.body.errors[0].extensions).toMatchObject({
      code: 'ENTITY_ALREADY_EXISTS',
      statusCode: 409,
    });
    expect(JSON.stringify(response.body)).not.toContain(email);
  };

  it('reports an email held by another account as ENTITY_ALREADY_EXISTS, without it', async () => {
    const holder = newAccount();
    await queryMe(holder);

    const response = await queryMe({ sub: newAccount().sub, email: holder.email });

    expectTakenAccount(response, holder.email);
  });

  it('reports a soft-deleted account as ENTITY_ALREADY_EXISTS, without its email', async () => {
    const account = newAccount();
    const deleted = User.create({ id: account.sub, email: account.email });
    deleted.softDelete();
    await app.get(MikroORM).em.fork().persistAndFlush(deleted);

    const response = await queryMe(account);

    expectTakenAccount(response, account.email);
  });
});
