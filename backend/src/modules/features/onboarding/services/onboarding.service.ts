import { withoutStatementValues } from '@core/database/without-statement-values';
import { EntityNotFoundException } from '@core/exceptions/domain.exceptions';
import { LockMode } from '@mikro-orm/core';
import { EntityManager } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { RunnerProfileService } from '@modules/domain/runner-profile/services/runner-profile.service';
import { User } from '@modules/domain/user/entities/user.entity';
import { Injectable } from '@nestjs/common';
import { Span } from 'nestjs-otel';
import { Onboarding } from '../dto/onboarding.dto';

/** Applies one step to a profile. The profile's method for the step accepts or refuses it. */
export type ApplyStep = (profile: RunnerProfile, now: Date) => void;

/** The onboarding of the account that is asking. No method acts on any other account's. */
@Injectable()
export class OnboardingService {
  constructor(
    private readonly em: EntityManager,
    private readonly runnerProfileService: RunnerProfileService,
  ) {}

  /**
   * The account's onboarding state, missing facts and profile
   */
  async onboardingOf(accountId: string): Promise<Onboarding> {
    const profile = await this.runnerProfileService.findByAccountId(accountId);
    return Onboarding.of(profile, new Date());
  }

  /**
   * Saves one step on the account's profile, creating the profile on the first one.
   * Safe to repeat: a step replaces its own facts.
   */
  @Span('onboarding.saveStep')
  async saveStep(accountId: string, apply: ApplyStep): Promise<Onboarding> {
    return this.write(accountId, apply, { startsProfile: true });
  }

  /**
   * Applies a change to the account's profile. Unlike a step, it never creates one.
   */
  @Span('onboarding.changeProfile')
  async changeProfile(accountId: string, apply: ApplyStep): Promise<Onboarding> {
    return this.write(accountId, apply, { startsProfile: false });
  }

  /**
   * Writes to one account's profile take turns, so each is judged against what the one
   * before it left. The turn is a lock on the account's user row, which is there before
   * the profile is, so first saves take turns too.
   */
  private async write(
    accountId: string,
    apply: ApplyStep,
    { startsProfile }: { startsProfile: boolean },
  ): Promise<Onboarding> {
    const now = new Date();
    try {
      const written = await this.em.transactional(
        async (em) => {
          const account = await em.findOne(
            User,
            { id: accountId },
            { lockMode: LockMode.PESSIMISTIC_WRITE },
          );
          let profile = await this.runnerProfileService.findByAccountId(accountId);
          if (!profile && startsProfile) {
            // The row `me` creates on first use (ADR 0001).
            if (!account) throw new EntityNotFoundException('User', accountId);
            profile = RunnerProfile.startFor(accountId);
            em.persist(profile);
          }
          if (profile) apply(profile, now);
          return profile;
        },
        // Nothing read before the turn began stands in for what is stored now.
        { clear: true },
      );
      return Onboarding.of(written, now);
    } catch (error) {
      // The statements carry health facts, so a failed one is reported without them.
      throw withoutStatementValues(error);
    }
  }
}
