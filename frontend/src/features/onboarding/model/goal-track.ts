import type { GoalTrack } from "@/graphql/generated/graphql"

/** The three things a runner can want, as the Goal step words them. */
export const GOAL_CHOICES: readonly { track: GoalTrack; label: string }[] = [
  { track: "FINISH_LINE", label: "Finish a race" },
  { track: "PERFORMANCE", label: "Run a target time" },
  { track: "LONGEVITY", label: "Keep a running habit" },
]

/** True for a track that aims at a race distance, and so may have a date. */
export const aimsAtRace = (track: GoalTrack | "") => track === "FINISH_LINE" || track === "PERFORMANCE"

/** True for a track that aims at a time. */
export const aimsAtTime = (track: GoalTrack | "") => track === "PERFORMANCE"
