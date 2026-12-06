import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import { Embedded, Entity, Enum, Index, OneToOne, Property } from '@mikro-orm/core';
import { User } from '@modules/domain/user/entities/user.entity';
import { Field, Int, ObjectType } from '@nestjs/graphql';
import { BaseEntity } from '@shared/database/base.entity';
import { AvailabilityDay } from './availability-day.entity';
import { addYears, isCalendarDate, toCalendarDate } from './calendar-date';
import { aimsAtRace, aimsAtTime, GoalTrack } from './goal-track';
import { type HeartRateAnswer, HeartRateMeasurement } from './heart-rate-measurement.entity';
import { InjuryHistory, type InjuryHistoryAnswer } from './injury-history.entity';
import {
  CurrentPain,
  DistanceUnit,
  MissingFact,
  ONBOARDING_STEP,
  OnboardingState,
  type OnboardingStep,
  Weekday,
} from './onboarding.enums';
import {
  FACTS_MISSING_REFUSAL,
  ONBOARDING_REFUSALS,
  OnboardingRefusedException,
} from './onboarding-refused.exception';
import { PastRace, type PastRaceAnswer } from './past-race.entity';
import { assertRaceTime, RaceDistance } from './race-distance';

const EARLIEST_DATE_OF_BIRTH = '1900-01-01';
const ADULT_AGE = 18;
const MAX_WEEKLY_DISTANCE_METRES = 300_000;
const MAX_WEEKLY_MINUTES = 1500;
const MAX_LONGEST_EASY_MINUTES = 300;
const MIN_DAY_MINUTES = 10;
const MAX_DAY_MINUTES = 300;
const MIN_COOPER_METRES = 1000;
const MAX_COOPER_METRES = 5000;
const MIN_COMFORT = 1;
const MAX_COMFORT = 5;
const WEEK = Object.values(Weekday);

type TrainingDay = { day: Weekday; minutes: number };

type RunningNow = {
  distanceUnit: DistanceUnit;
  weeklyMinutes?: number | null;
  longestEasyMinutes: number;
  weeklyDistanceMetres?: number | null;
};

/** The whole Optional extras step. What is left out is cleared. */
type Extras = {
  pastRace?: PastRaceAnswer | null;
  longRunDay?: Weekday | null;
  cooperResultMetres?: number | null;
  hasHeartRateMonitor?: boolean | null;
  measuredMaxHeartRate?: HeartRateAnswer | null;
  hasCrossTrainingAccess?: boolean | null;
  perceivedAerobicComfort?: number | null;
  lactateThresholdHeartRate?: HeartRateAnswer | null;
};

type RequiredFact = { fact: MissingFact; isMissing: (profile: RunnerProfile) => boolean };

/** True for a whole number from 0 to `max`. */
const isWithin = (value: number, max: number): boolean =>
  Number.isInteger(value) && value >= 0 && value <= max;

/** In the order onboarding asks for them. */
const REQUIRED_FACTS: readonly RequiredFact[] = [
  { fact: MissingFact.DATE_OF_BIRTH, isMissing: (profile) => !profile.dateOfBirth },
  {
    fact: MissingFact.WEEKLY_VOLUME,
    isMissing: (profile) => profile.weeklyDistanceMetres == null && profile.weeklyMinutes == null,
  },
  {
    fact: MissingFact.LONGEST_EASY_TIME,
    isMissing: (profile) => profile.longestEasyMinutes == null,
  },
  { fact: MissingFact.AVAILABILITY, isMissing: (profile) => !profile.availability?.length },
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
// One live profile per account: a soft-deleted one does not hold the account's place.
@Index({
  name: 'runner_profiles_account_id_unique_active',
  expression: `create unique index "runner_profiles_account_id_unique_active" on "runner_profiles" ("account_id") where "deleted_at" is null`,
})
export class RunnerProfile extends BaseEntity {
  /** The owning account's id. */
  @OneToOne(() => User, { owner: true, mapToPk: true, deleteRule: 'cascade', unique: false })
  account!: string;

  @Field(() => String, { nullable: true, description: 'YYYY-MM-DD' })
  @Property({ type: 'date', nullable: true })
  dateOfBirth?: string;

  @Field(() => DistanceUnit, { nullable: true })
  @Enum({ items: () => DistanceUnit, nullable: true })
  distanceUnit?: DistanceUnit;

  @Field(() => Int, { nullable: true, description: 'Null when weekly running is given as time' })
  @Property({ type: 'integer', nullable: true })
  weeklyDistanceMetres?: number | null;

  @Field(() => Int, {
    nullable: true,
    description: 'Null when weekly running is given as distance',
  })
  @Property({ type: 'integer', nullable: true })
  weeklyMinutes?: number | null;

  @Field(() => Int, { nullable: true, description: 'The longest continuous easy running' })
  @Property({ type: 'integer', nullable: true })
  longestEasyMinutes?: number | null;

  @Field(() => [AvailabilityDay], { nullable: true, description: 'In week order' })
  @Embedded(() => AvailabilityDay, { array: true, nullable: true })
  availability?: AvailabilityDay[];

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

  @Field(() => PastRace, { nullable: true })
  @Embedded(() => PastRace, { nullable: true, object: true })
  pastRace?: PastRace | null;

  @Field(() => Int, { nullable: true, description: 'The distance covered in a Cooper test' })
  @Property({ type: 'integer', nullable: true })
  cooperResultMetres?: number | null;

  @Field(() => Weekday, { nullable: true, description: 'One of the available days' })
  @Enum({ items: () => Weekday, nullable: true })
  longRunDay?: Weekday | null;

  @Field(() => Boolean, { nullable: true })
  @Property({ type: 'boolean', nullable: true })
  hasCrossTrainingAccess?: boolean | null;

  @Field(() => Int, {
    nullable: true,
    description: 'How the usual easy run feels, from 1 (could chat all day) to 5',
  })
  @Property({ type: 'integer', nullable: true })
  perceivedAerobicComfort?: number | null;

  @Field(() => Boolean, { nullable: true })
  @Property({ type: 'boolean', nullable: true })
  hasHeartRateMonitor?: boolean | null;

  @Field(() => HeartRateMeasurement, { nullable: true })
  @Embedded(() => HeartRateMeasurement, { nullable: true, object: true })
  lactateThresholdHeartRate?: HeartRateMeasurement | null;

  @Field(() => HeartRateMeasurement, { nullable: true })
  @Embedded(() => HeartRateMeasurement, { nullable: true, object: true })
  measuredMaxHeartRate?: HeartRateMeasurement | null;

  /** When the runner pressed Finish. The onboarding state says what it means. */
  @Property({ type: 'datetime', nullable: true })
  finishedAt?: Date;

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
    if (this.finishedAt && this.missingFacts().length === 0) return OnboardingState.COMPLETE;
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
    this.assertAccepts(ONBOARDING_STEP.ABOUT_YOU, now);
    const dateOfBirth = input.dateOfBirth.trim();
    RunnerProfile.validateDateOfBirth(dateOfBirth, now);
    this.dateOfBirth = dateOfBirth;
  }

  saveRunningNow(input: RunningNow, now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.RUNNING_NOW, now);
    RunnerProfile.validateRunningNow(input);
    this.distanceUnit = input.distanceUnit;
    this.weeklyDistanceMetres = input.weeklyDistanceMetres ?? null;
    this.weeklyMinutes = input.weeklyMinutes ?? null;
    this.longestEasyMinutes = input.longestEasyMinutes;
  }

  saveAvailability(input: { days: readonly TrainingDay[] }, now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.AVAILABILITY, now);
    RunnerProfile.validateAvailability(input.days);
    this.availability = input.days
      .map(({ day, minutes }) => AvailabilityDay.of(day, minutes))
      .sort((a, b) => WEEK.indexOf(a.day) - WEEK.indexOf(b.day));
    if (this.longRunDay && !this.trainsOn(this.longRunDay)) this.longRunDay = null;
  }

  saveHealth(input: InjuryHistoryAnswer & { currentPain: CurrentPain }, now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.HEALTH, now);
    this.injuryHistory = InjuryHistory.from(input);
    this.currentPain = input.currentPain;
  }

  /**
   * Ends the sharp-pain state. Without sharp pain it changes nothing, so it is safe to
   * repeat and never answers for a runner who has not.
   */
  reportPainStopped(now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.PAIN_STOPPED, now);
    if (this.currentPain === CurrentPain.SHARP) this.currentPain = CurrentPain.NONE;
  }

  /** Replaces the goal. Answers the chosen track does not use are dropped unread. */
  saveGoal(
    input: {
      goalDate?: string | null;
      goalTrack: GoalTrack;
      raceDistance?: RaceDistance | null;
      targetTimeSeconds?: number | null;
    },
    now: Date,
  ): void {
    this.assertAccepts(ONBOARDING_STEP.GOAL, now);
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

  /** Replaces the extras. Every one of them is optional. */
  saveExtras(input: Extras, now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.EXTRAS, now);
    const cooperResultMetres = input.cooperResultMetres ?? null;
    const longRunDay = input.longRunDay ?? null;
    const perceivedAerobicComfort = input.perceivedAerobicComfort ?? null;

    if (cooperResultMetres !== null) RunnerProfile.validateCooperResult(cooperResultMetres);
    if (longRunDay !== null && !this.trainsOn(longRunDay)) {
      throw new DomainValidationException(
        'The long-run day must be one of the available days',
        'longRunDay',
      );
    }
    if (perceivedAerobicComfort !== null) RunnerProfile.validateComfort(perceivedAerobicComfort);
    const pastRace = input.pastRace ? PastRace.from(input.pastRace, now) : null;
    const lactateThresholdHeartRate = input.lactateThresholdHeartRate
      ? HeartRateMeasurement.from(input.lactateThresholdHeartRate, now, {
          field: 'lactateThresholdHeartRate',
          label: 'Lactate-threshold heart rate',
        })
      : null;
    const measuredMaxHeartRate = input.measuredMaxHeartRate
      ? HeartRateMeasurement.from(input.measuredMaxHeartRate, now, {
          field: 'measuredMaxHeartRate',
          label: 'Measured maximum heart rate',
        })
      : null;

    this.pastRace = pastRace;
    this.cooperResultMetres = cooperResultMetres;
    this.longRunDay = longRunDay;
    this.hasCrossTrainingAccess = input.hasCrossTrainingAccess ?? null;
    this.perceivedAerobicComfort = perceivedAerobicComfort;
    this.hasHeartRateMonitor = input.hasHeartRateMonitor ?? null;
    this.lactateThresholdHeartRate = lactateThresholdHeartRate;
    this.measuredMaxHeartRate = measuredMaxHeartRate;
  }

  /**
   * Completes onboarding. Refused while a required fact is missing. Pressing it again
   * changes nothing, so it is safe to repeat.
   */
  finish(now: Date): void {
    this.assertAccepts(ONBOARDING_STEP.FINISH, now);
    if (this.missingFacts().length > 0) {
      throw new OnboardingRefusedException(FACTS_MISSING_REFUSAL);
    }
    this.finishedAt ??= now;
  }

  private trainsOn(day: Weekday): boolean {
    return this.availability?.some((available) => available.day === day) ?? false;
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

  private static validateRunningNow(input: RunningNow): void {
    const { weeklyDistanceMetres, weeklyMinutes, longestEasyMinutes } = input;
    const isTimed = weeklyMinutes != null;
    if (isTimed === (weeklyDistanceMetres != null)) {
      throw new DomainValidationException(
        'Weekly running must be a distance or a time, not both',
        isTimed ? 'weeklyMinutes' : 'weeklyDistanceMetres',
      );
    }
    if (
      weeklyDistanceMetres != null &&
      !isWithin(weeklyDistanceMetres, MAX_WEEKLY_DISTANCE_METRES)
    ) {
      throw new DomainValidationException(
        `Weekly distance must be from 0 to ${MAX_WEEKLY_DISTANCE_METRES / 1000} km`,
        'weeklyDistanceMetres',
      );
    }
    if (isTimed && !isWithin(weeklyMinutes, MAX_WEEKLY_MINUTES)) {
      throw new DomainValidationException(
        `Weekly time must be from 0 to ${MAX_WEEKLY_MINUTES} minutes`,
        'weeklyMinutes',
      );
    }
    if (!isWithin(longestEasyMinutes, MAX_LONGEST_EASY_MINUTES)) {
      throw new DomainValidationException(
        `Longest easy time must be from 0 to ${MAX_LONGEST_EASY_MINUTES} minutes`,
        'longestEasyMinutes',
      );
    }
    if (isTimed && longestEasyMinutes > weeklyMinutes) {
      throw new DomainValidationException(
        'Longest easy time cannot be more than the weekly time',
        'longestEasyMinutes',
      );
    }
  }

  /** A refused time limit is named by its place in the input: `days.<index>.minutes`. */
  private static validateAvailability(days: readonly TrainingDay[]): void {
    if (days.length === 0) {
      throw new DomainValidationException('Availability needs at least one day', 'days');
    }
    if (new Set(days.map(({ day }) => day)).size !== days.length) {
      throw new DomainValidationException('Availability takes each day at most once', 'days');
    }
    const refused = days.findIndex(
      ({ minutes }) => minutes < MIN_DAY_MINUTES || !isWithin(minutes, MAX_DAY_MINUTES),
    );
    if (refused !== -1) {
      throw new DomainValidationException(
        `A day's time limit must be from ${MIN_DAY_MINUTES} to ${MAX_DAY_MINUTES} minutes`,
        `days.${refused}.minutes`,
      );
    }
  }

  private static validateCooperResult(metres: number): void {
    if (metres < MIN_COOPER_METRES || !isWithin(metres, MAX_COOPER_METRES)) {
      throw new DomainValidationException(
        `A Cooper result must be from ${MIN_COOPER_METRES} to ${MAX_COOPER_METRES} m`,
        'cooperResultMetres',
      );
    }
  }

  private static validateComfort(rating: number): void {
    if (rating < MIN_COMFORT || !isWithin(rating, MAX_COMFORT)) {
      throw new DomainValidationException(
        `Perceived aerobic comfort must be from ${MIN_COMFORT} to ${MAX_COMFORT}`,
        'perceivedAerobicComfort',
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
