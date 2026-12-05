import { type ExecutionContext, Logger } from '@nestjs/common';
import type { Reflector } from '@nestjs/core';
import type { CognitoService } from '../../cognito/cognito.service';
import { AuthGuard } from '../auth.guard';

describe('AuthGuard', () => {
  const guard = new AuthGuard({} as CognitoService, {} as Reflector);

  const restContext = (authorization?: string) =>
    ({
      getType: () => 'http',
      switchToHttp: () => ({ getRequest: () => ({ headers: { authorization } }) }),
    }) as unknown as ExecutionContext;

  afterEach(() => jest.restoreAllMocks());

  it('logs a request that carries no token', async () => {
    const log = jest.spyOn(Logger.prototype, 'log').mockImplementation(() => {});

    await expect(guard.canActivate(restContext())).rejects.toThrow();

    expect(log).toHaveBeenCalledWith('Rejected a request without a token');
  });

  it('warns about an authorization header that is not a bearer token', async () => {
    const warn = jest.spyOn(Logger.prototype, 'warn').mockImplementation(() => {});

    await expect(guard.canActivate(restContext('Basic c2VjcmV0'))).rejects.toThrow();

    expect(warn).toHaveBeenCalledWith('Rejected a malformed authorization header');
  });
});
