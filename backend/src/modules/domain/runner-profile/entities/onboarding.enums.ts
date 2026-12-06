import { registerEnumType } from '@nestjs/graphql';

/** Where an account stands in onboarding. */
export enum OnboardingState {
  NOT_STARTED = 'NOT_STARTED',
  UNDER_18 = 'UNDER_18',
  SHARP_PAIN = 'SHARP_PAIN',
  IN_PROGRESS = 'IN_PROGRESS',
  COMPLETE = 'COMPLETE',
}

/** A fact the first plan cannot be built without, in the order onboarding asks for them. */
export enum MissingFact {
  DATE_OF_BIRTH = 'DATE_OF_BIRTH',
  WEEKLY_VOLUME = 'WEEKLY_VOLUME',
  LONGEST_EASY_TIME = 'LONGEST_EASY_TIME',
  AVAILABILITY = 'AVAILABILITY',
  INJURY_HISTORY = 'INJURY_HISTORY',
  CURRENT_PAIN = 'CURRENT_PAIN',
  GOAL_TRACK = 'GOAL_TRACK',
  /** Required only by the finish-line and performance tracks. */
  RACE_DISTANCE = 'RACE_DISTANCE',
  /** Required only by the performance track. */
  TARGET_TIME = 'TARGET_TIME',
}

/** The pain a runner reports having now. */
export enum CurrentPain {
  NONE = 'NONE',
  NIGGLE = 'NIGGLE',
  SHARP = 'SHARP',
}

/** One saving action of the onboarding wizard. Not part of the schema, so no `enum`. */
export const ONBOARDING_STEP = {
  ABOUT_YOU: 'ABOUT_YOU',
  RUNNING_NOW: 'RUNNING_NOW',
  AVAILABILITY: 'AVAILABILITY',
  HEALTH: 'HEALTH',
  GOAL: 'GOAL',
  EXTRAS: 'EXTRAS',
  FINISH: 'FINISH',
  /** "My pain has stopped", offered with the stop message. */
  PAIN_STOPPED: 'PAIN_STOPPED',
} as const;
export type OnboardingStep = (typeof ONBOARDING_STEP)[keyof typeof ONBOARDING_STEP];

/** The unit a runner reads distances in. Distances themselves are stored in metres. */
export enum DistanceUnit {
  KILOMETRES = 'KILOMETRES',
  MILES = 'MILES',
}

registerEnumType(DistanceUnit, {
  name: 'DistanceUnit',
  description: 'The unit a runner reads distances in',
});

/** In week order. */
export enum Weekday {
  MONDAY = 'MONDAY',
  TUESDAY = 'TUESDAY',
  WEDNESDAY = 'WEDNESDAY',
  THURSDAY = 'THURSDAY',
  FRIDAY = 'FRIDAY',
  SATURDAY = 'SATURDAY',
  SUNDAY = 'SUNDAY',
}

registerEnumType(Weekday, { name: 'Weekday', description: 'A day of the week' });

registerEnumType(OnboardingState, {
  name: 'OnboardingState',
  description: 'Where an account stands in onboarding',
});

registerEnumType(MissingFact, {
  name: 'MissingFact',
  description: 'A required fact the runner has not given yet',
});

registerEnumType(CurrentPain, {
  name: 'CurrentPain',
  description: 'The pain a runner reports having now',
});
