import { z } from "zod"

import { isWholeNumberWithin } from "@/features/onboarding/model/numbers"
import { WEEKDAYS } from "@/features/onboarding/model/weekdays"

// The server's limits, so an answer one accepts is never refused by the other.
const MIN_DAY_MINUTES = 10
const MAX_DAY_MINUTES = 300

export const availabilitySchema = z
  .object({
    trainingDays: z.array(z.enum(WEEKDAYS)).min(1, "Pick at least one day you can train."),
    /** What was typed for each day. Only the training days' count. */
    minutes: z.record(z.enum(WEEKDAYS), z.string()),
  })
  .superRefine(({ trainingDays, minutes }, context) => {
    for (const day of trainingDays) {
      if (isWholeNumberWithin(minutes[day], MIN_DAY_MINUTES, MAX_DAY_MINUTES)) continue
      context.addIssue({
        code: "custom",
        path: ["minutes", day],
        message: `Give a whole number of minutes from ${MIN_DAY_MINUTES} to ${MAX_DAY_MINUTES}.`,
      })
    }
  })

export type AvailabilityValues = z.infer<typeof availabilitySchema>
