import type { CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { EntityAlreadyExistsException } from '@core/exceptions/domain.exceptions';
import { UniqueConstraintViolationException } from '@mikro-orm/core';
import { EntityManager } from '@mikro-orm/postgresql';
import { User } from '@modules/domain/user/entities/user.entity';
import { UserService } from '@modules/domain/user/services/user.service';
import { Injectable, Logger } from '@nestjs/common';
import { Span } from 'nestjs-otel';

/** The constraints a first-use insert can lose to: the primary key and the unique email. */
const USER_UNIQUE_CONSTRAINTS = new Set(['users_pkey', 'users_email_unique']);

/** The driver exception carries Postgres's constraint name; its class means SQLSTATE 23505. */
function isTakenIdOrEmail(error: unknown): boolean {
  if (!(error instanceof UniqueConstraintViolationException)) return false;
  const { constraint } = error as UniqueConstraintViolationException & { constraint?: string };
  return constraint !== undefined && USER_UNIQUE_CONSTRAINTS.has(constraint);
}

@Injectable()
export class MeService {
  private readonly logger = new Logger(MeService.name);

  constructor(
    private readonly em: EntityManager,
    private readonly userService: UserService,
  ) {}

  /**
   * The user row of the signed-in account, created on first use (ADR 0001).
   * Records the login time.
   */
  @Span('me.signedInUser')
  async signedInUser(account: CurrentUserPayload): Promise<User> {
    const user =
      (await this.userService.findByIdOrNull(account.userId)) ?? (await this.create(account));

    user.recordLogin();
    await this.em.flush();
    return user;
  }

  /** Safe to race: whoever loses the insert gets the winner's row. */
  private async create({ userId, email }: CurrentUserPayload): Promise<User> {
    const user = User.create({ id: userId, email });

    try {
      await this.em.persistAndFlush(user);
    } catch (error) {
      if (!isTakenIdOrEmail(error)) {
        throw error;
      }
      // The failed insert is still queued in this unit of work.
      this.em.clear();
      const existing = await this.userService.findByIdOrNull(userId);
      if (!existing) {
        // Not our row: another account's, or a soft-deleted one, holds the id or email.
        this.logger.warn(`Cannot create user ${userId}: its id or email is already taken`);
        // Named by id: an email never goes into an error.
        throw new EntityAlreadyExistsException('User', userId);
      }
      return existing;
    }

    this.logger.log(`User ${userId} created on first use`);
    return user;
  }
}
