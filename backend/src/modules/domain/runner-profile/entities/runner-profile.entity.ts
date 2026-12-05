import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import { Embedded, Entity, Enum, OneToOne, Property } from '@mikro-orm/core';
import { User } from '@modules/domain/user/entities/user.entity';
import { Field, Int, ObjectType } from '@nestjs/graphql';
import { BaseEntity } from '@shared/database/base.entity';
import { addYears, isCalendarDate, toCalendarDate } from './calendar-date';
import { aimsAtRace, aimsAtTime, GoalTrack } from './goal-track';
import { InjuryHistory, type InjuryHistoryAnswer } from './injury-history.entity';
import { CurrentPain, MissingFact, OnboardingState, OnboardingStep } from './onboarding.enums';
import { ONBOARDING_REFUSALS, OnboardingRefusedException } from './onboarding-refused.exception';
import { assertRaceTime, RaceDistance } from './race-distance';

const EARLIEST_DATE_OF_BIRTH = '1900-01-01';
const ADULT_AGE = 18;

type RequiredFact = { fact: MissingFact; isMissing: (profile: RunnerProfile) => boolean };

/** Nothing records these facts yet, so every profile lacks them. */
const notRecorded = (): boolean => true;

/** In the order onboarding asks for them. */
const REQUIRED_FACTS: readonly RequiredFact[] = [
  { fact: MissingFact.DATE_OF_BIRTH, isMissing: (profile) => !profile.dateOfBirth },

  { fact: MissingFact.WEEKLY_VOLUME, isMissing: notRecorded },

  { fact: MissingFact.LONGEST_EASY_TIME, isMissing: notRecorded },

  { fact: MissingFact.AVAILABILITY, isMissing: notRecorded },

  { fact: MissingFact.INJURY_HISTORY, isMissing: (profile) => !profile.injuryHistory },

  { fact: MissingFact.CURRENT_PAIN, isMissing: (profile) => !profile.currentPain },

  { fact: MissingFact.GOAL_TRACK, isMissing: (profile) => !profile.goalTrack },

  {
    fact: MissingFact.RACE_DISTANCE,
    isMissing: (profile) => aimsAtRace(profile.goalTrack) && !profile.raceDistance,
  },

  {
    fact: MissingFact.TARGET_TIME,
    isMissing: (profile) => aimsAtTime(profile.goalTrack) && !profile.targetTimeSeconds,
  },
];

/**
 * The facts a runner reported about themselves, their running, and their goal.
 * An account has at most one, created on the first step it saves.
 *
 * Each onboarding step is a method that checks the step is accepted, normalises and
 * validates its whole input, and only then assigns it. Messages name the field and
 * the rule, never the value: these are health facts.
 */
@ObjectType()
@Entity({ tableName: 'runner_profiles' })
export class RunnerProfile extends BaseEntity {
  /** The owning account's id. */
  @OneToOne(() => User, { owner: true, mapToPk: true, deleteRule: 'cascade' })
  account!: string;

  @Field(() => String, { nullable: true, description: 'YYYY-MM-DD' })
  @Property({ type: 'date', nullable: true })
  dateOfBirth?: string;

  @Field(() => InjuryHistory, { nullable: true, description: 'Null while not given' })
  @Embedded(() => InjuryHistory, { nullable: true, object: true })
  injuryHistory?: InjuryHistory;

  @Field(() => CurrentPain, { nullable: true })
  @Enum({ items: () => CurrentPain, nullable: true })
  currentPain?: CurrentPain;

  @Field(() => GoalTrack, { nullable: true })
  @Enum({ items: () => GoalTrack, nullable: true })
  goalTrack?: GoalTrack | null;

  @Field(() => RaceDistance, { nullable: true })
  @Enum({ items: () => RaceDistance, nullable: true })
  raceDistance?: RaceDistance | null;

  @Field(() => Int, { nullable: true })
  @Property({ type: 'integer', nullable: true })
  targetTimeSeconds?: number | null;

  @Field(() => String, { nullable: true, description: 'YYYY-MM-DD' })
  @Property({ type: 'date', nullable: true })
  goalDate?: string | null;

  static startFor(accountId: string): RunnerProfile {
    const profile = new RunnerProfile();
    profile.account = accountId;
    return profile;
  }

  /** The state and the missing facts of an account, whether or not it has a profile. */
  static onboardingOf(
    profile: RunnerProfile | null,
    now: Date,
  ): { state: OnboardingState; missingFacts: MissingFact[] } {
    return {
      state: profile ? profile.onboardingState(now) : OnboardingState.NOT_STARTED,
      missingFacts: (profile ?? new RunnerProfile()).missingFacts(),
    };
  }

  /** The required facts not given yet. */
  missingFacts(): MissingFact[] {
    return REQUIRED_FACTS.filter(({ isMissing }) => isMissing(this)).map(({ fact }) => fact);
  }

  /** The first state that applies, in order of precedence. */
  onboardingState(now: Date): OnboardingState {
    if (this.isUnder18(now)) return OnboardingState.UNDER_18;
    if (this.currentPain === CurrentPain.SHARP) return OnboardingState.SHARP_PAIN;
    return OnboardingState.IN_PROGRESS;
  }

  /** Refuses a step the current state holds back. Every step method starts with this. */
  assertAccepts(step: OnboardingStep, now: Date): void {
    const refusal = ONBOARDING_REFUSALS[this.onboardingState(now)];
    if (refusal && !refusal.accepts.includes(step)) {
      throw new OnboardingRefusedException(refusal);
    }
  }

  saveAboutYou(input: { dateOfBirth: string }, now: Date): void {
    this.assertAccepts(OnboardingStep.ABOUT_YOU, now);
    const dateOfBirth = input.dateOfBirth.trim();
    RunnerProfile.validateDateOfBirth(dateOfBirth, now);
    this.dateOfBirth = dateOfBirth;
  }

  saveHealth(input: InjuryHistoryAnswer & { currentPain: CurrentPain }, now: Date): void {
    this.assertAccepts(OnboardingStep.HEALTH, now);
    this.injuryHistory = InjuryHistory.from(input);
    this.currentPain = input.currentPain;
  }

  /**
   * Ends the sharp-pain state. Without sharp pain it changes nothing, so it is safe to
   * repeat and never answers for a runner who has not.
   */
  reportPainStopped(now: Date): void {
    this.assertAccepts(OnboardingStep.PAIN_STOPPED, now);
    if (this.currentPain === CurrentPain.SHARP) this.currentPain = CurrentPain.NONE;
  }

  /** Replaces the goal. Answers the chosen track does not use are dropped unread. */
  saveGoal(
    input: {
      goalTrack: GoalTrack;
      raceDistance?: RaceDistance | null;
      targetTimeSeconds?: number | null;
      goalDate?: string | null;
    },
    now: Date,
  ): void {
    this.assertAccepts(OnboardingStep.GOAL, now);
    const { goalTrack } = input;
    const raceDistance = aimsAtRace(goalTrack) ? (input.raceDistance ?? null) : null;
    const targetTimeSeconds = aimsAtTime(goalTrack) ? (input.targetTimeSeconds ?? null) : null;
    const goalDate = aimsAtRace(goalTrack) ? (input.goalDate?.trim() ?? null) : null;

    if (targetTimeSeconds !== null) {
      if (!raceDistance) {
        throw new DomainValidationException('A target time needs a race distance', 'raceDistance');
      }
      assertRaceTime(raceDistance, targetTimeSeconds, {
        field: 'targetTimeSeconds',
        label: 'Target time',
      });
    }
    if (goalDate !== null) RunnerProfile.validateGoalDate(goalDate, now);

    this.goalTrack = goalTrack;
    this.raceDistance = raceDistance;
    this.targetTimeSeconds = targetTimeSeconds;
    this.goalDate = goalDate;
  }

  private isUnder18(now: Date): boolean {
    if (!this.dateOfBirth) return false;
    return toCalendarDate(now) < addYears(this.dateOfBirth, ADULT_AGE);
  }

  private static validateDateOfBirth(value: string, now: Date): void {
    if (!isCalendarDate(value)) {
      throw new DomainValidationException(
        'Date of birth must be a date as YYYY-MM-DD',
        'dateOfBirth',
      );
    }
    if (value < EARLIEST_DATE_OF_BIRTH || value > toCalendarDate(now)) {
      throw new DomainValidationException(
        `Date of birth must be from ${EARLIEST_DATE_OF_BIRTH} up to today`,
        'dateOfBirth',
      );
    }
  }

  private static validateGoalDate(value: string, now: Date): void {
    if (!isCalendarDate(value)) {
      throw new DomainValidationException('Goal date must be a date as YYYY-MM-DD', 'goalDate');
    }
    if (value <= toCalendarDate(now)) {
      throw new DomainValidationException('Goal date must be after today', 'goalDate');
    }
  }
}
