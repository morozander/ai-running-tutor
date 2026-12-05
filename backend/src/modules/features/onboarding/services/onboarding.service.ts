import { withoutStatementValues } from '@core/database/without-statement-values';
import { EntityNotFoundException } from '@core/exceptions/domain.exceptions';
import { UniqueConstraintViolationException } from '@mikro-orm/core';
import { EntityManager } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { RunnerProfileService } from '@modules/domain/runner-profile/services/runner-profile.service';
import { UserService } from '@modules/domain/user/services/user.service';
import { Injectable } from '@nestjs/common';
import { Span } from 'nestjs-otel';
import { Onboarding } from '../dto/onboarding.dto';

const ONE_PROFILE_PER_ACCOUNT = 'runner_profiles_account_id_unique';

/** The driver exception carries Postgres's constraint name; its class means SQLSTATE 23505. */
function isSecondProfile(error: unknown): boolean {
  if (!(error instanceof UniqueConstraintViolationException)) return false;
  const { constraint } = error as UniqueConstraintViolationException & { constraint?: string };
  return constraint === ONE_PROFILE_PER_ACCOUNT;
}

/** Applies one step to a profile. The profile's method for the step accepts or refuses it. */
export type ApplyStep = (profile: RunnerProfile, now: Date) => void;

/** The onboarding of the account that is asking. No method acts on any other account's. */
@Injectable()
export class OnboardingService {
  constructor(
    private readonly em: EntityManager,
    private readonly runnerProfileService: RunnerProfileService,
    private readonly userService: UserService,
  ) {}

  /**
   * The account's onboarding state, missing facts and profile
   */
  @Span('onboarding.read')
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
    const now = new Date();
    const existing = await this.runnerProfileService.findByAccountId(accountId);
    if (!existing) {
      return Onboarding.of(await this.createWith(accountId, apply, now), now);
    }

    apply(existing, now);
    await this.flush();
    return Onboarding.of(existing, now);
  }

  /**
   * Applies a change to the account's profile. Unlike a step, it never creates one.
   */
  @Span('onboarding.changeProfile')
  async changeProfile(accountId: string, apply: ApplyStep): Promise<Onboarding> {
    const now = new Date();
    const profile = await this.runnerProfileService.findByAccountId(accountId);
    if (profile) {
      apply(profile, now);
      await this.flush();
    }
    return Onboarding.of(profile, now);
  }

  /** Safe to race: whoever loses the insert saves its step on the winner's profile. */
  private async createWith(accountId: string, apply: ApplyStep, now: Date): Promise<RunnerProfile> {
    // The row `me` creates on first use (ADR 0001).
    if (!(await this.userService.existsById(accountId))) {
      throw new EntityNotFoundException('User', accountId);
    }

    const profile = RunnerProfile.startFor(accountId);
    apply(profile, now);

    try {
      await this.em.persistAndFlush(profile);
      return profile;
    } catch (error) {
      if (!isSecondProfile(error)) {
        throw withoutStatementValues(error);
      }
      // The failed insert is still queued in this unit of work.
      this.em.clear();
      const winner = await this.runnerProfileService.findByAccountId(accountId);
      if (!winner) {
        throw withoutStatementValues(error);
      }
      apply(winner, now);
      await this.flush();
      return winner;
    }
  }

  /** The statements carry health facts, so a failed one is reported without them. */
  private async flush(): Promise<void> {
    try {
      await this.em.flush();
    } catch (error) {
      throw withoutStatementValues(error);
    }
  }
}
