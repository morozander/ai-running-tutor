import { registerEnumType } from '@nestjs/graphql';

/** What the runner wants. */
export enum GoalTrack {
  /** Success is running a race distance continuously, with no required time. */
  FINISH_LINE = 'FINISH_LINE',
  /** Success is a named time at a race distance. */
  PERFORMANCE = 'PERFORMANCE',
  /** Success is a sustainable easy-running habit, with no target race. */
  LONGEVITY = 'LONGEVITY',
}

registerEnumType(GoalTrack, { name: 'GoalTrack', description: "The runner's current intent" });

/** True for a track that aims at a race distance, and so may have a date. */
export const aimsAtRace = (track?: GoalTrack | null): boolean =>
  track === GoalTrack.FINISH_LINE || track === GoalTrack.PERFORMANCE;

/** True for a track that aims at a time. */
export const aimsAtTime = (track?: GoalTrack | null): boolean => track === GoalTrack.PERFORMANCE;
