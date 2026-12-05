import { z } from "zod"

import { toCalendarDate } from "@/features/onboarding/model/calendar-date"
import { aimsAtRace, aimsAtTime } from "@/features/onboarding/model/goal-track"
import { getRaceTimeProblem } from "@/features/onboarding/model/race"

/**
 * The Goal step as typed, under the server's field names. Only the answers the chosen
 * track uses are checked, with the server's limits.
 */
export const goalSchema = z
  .object({
    goalTrack: z.enum(["", "FINISH_LINE", "PERFORMANCE", "LONGEVITY"]),
    raceDistance: z.enum(["", "FIVE_K", "TEN_K", "HALF_MARATHON", "MARATHON"]),
    /** As h:mm:ss. */
    targetTimeSeconds: z.string(),
    goalDate: z.string(),
  })
  .superRefine(({ goalTrack, raceDistance, targetTimeSeconds, goalDate }, context) => {
    const refuse = (field: string, message: string) => context.addIssue({ code: "custom", path: [field], message })

    if (!goalTrack) refuse("goalTrack", "Choose what you want.")
    if (!aimsAtRace(goalTrack)) return

    if (!raceDistance) refuse("raceDistance", "Choose a race distance.")
    if (aimsAtTime(goalTrack)) {
      if (!targetTimeSeconds.trim()) refuse("targetTimeSeconds", "Enter your target time.")
      else if (raceDistance) {
        const problem = getRaceTimeProblem(targetTimeSeconds, raceDistance, "Target time")
        if (problem) refuse("targetTimeSeconds", problem)
      }
    }
    if (goalDate && goalDate <= toCalendarDate(new Date())) refuse("goalDate", "Goal date must be after today.")
  })

export type GoalValues = z.infer<typeof goalSchema>
