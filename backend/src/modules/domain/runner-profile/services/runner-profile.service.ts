import { EntityManager } from '@mikro-orm/postgresql';
import { Injectable } from '@nestjs/common';
import { RunnerProfile } from '../entities/runner-profile.entity';

/**
 * Runner profile domain service
 *
 * Read-only operations. Mutations belong to the onboarding feature module.
 */
@Injectable()
export class RunnerProfileService {
  constructor(private readonly em: EntityManager) {}

  /**
   * The profile of an account, or null while it has not saved anything
   */
  async findByAccountId(accountId: string): Promise<RunnerProfile | null> {
    return this.em.findOne(RunnerProfile, { account: accountId });
  }
}
