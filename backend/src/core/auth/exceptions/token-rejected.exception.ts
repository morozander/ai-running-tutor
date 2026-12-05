import { UnauthorizedException } from '@nestjs/common';

const MESSAGES = {
  TOKEN_NOT_PROVIDED: 'No authorization header provided',
  TOKEN_EXPIRED: 'Token has expired',
  TOKEN_INVALID: 'Invalid token',
};

export type TokenRejectionCode = keyof typeof MESSAGES;

/**
 * Why a guard turned a caller away as unauthenticated. `code` reaches clients as
 * `extensions.code` (they refresh only on TOKEN_EXPIRED); `category` is the same
 * `UNAUTHENTICATED` for every cause.
 */
export class TokenRejectedException extends UnauthorizedException {
  constructor(code: TokenRejectionCode) {
    super({ statusCode: 401, message: MESSAGES[code], code, category: 'UNAUTHENTICATED' });
  }
}
