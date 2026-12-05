import { z } from "zod"

import { toMetres } from "@/features/onboarding/model/distance"
import { isDecimalNumber, isWholeNumberWithin } from "@/features/onboarding/model/numbers"

// The server's limits, so an answer one accepts is never refused by the other.
const MAX_WEEKLY_DISTANCE_METRES = 300_000
const MAX_WEEKLY_MINUTES = 1500
const MAX_LONGEST_EASY_MINUTES = 300

const DISTANCE_RULE = {
  KILOMETRES: "Weekly distance must be from 0 to 300 km.",
  MILES: "Weekly distance must be from 0 to 186.41 miles (300 km).",
}

export const runningNowSchema = z
  .object({
    distanceUnit: z.enum(["KILOMETRES", "MILES"]),
    volumeMeasure: z.enum(["DISTANCE", "TIME"]),
    weeklyVolume: z.string(),
    longestEasyMinutes: z.string(),
  })
  .superRefine(({ distanceUnit, volumeMeasure, weeklyVolume, longestEasyMinutes }, context) => {
    const refuse = (field: "weeklyVolume" | "longestEasyMinutes", message: string) => context.addIssue({ code: "custom", path: [field], message })
    const isTimed = volumeMeasure === "TIME"

    const isVolumeAccepted = isTimed
      ? isWholeNumberWithin(weeklyVolume, 0, MAX_WEEKLY_MINUTES)
      : isDecimalNumber(weeklyVolume) && toMetres(Number(weeklyVolume), distanceUnit) <= MAX_WEEKLY_DISTANCE_METRES
    if (!weeklyVolume.trim()) refuse("weeklyVolume", "Enter your weekly running. Zero is fine.")
    else if (!isVolumeAccepted) {
      refuse("weeklyVolume", isTimed ? `Weekly time must be a whole number of minutes from 0 to ${MAX_WEEKLY_MINUTES}.` : DISTANCE_RULE[distanceUnit])
    }

    if (!longestEasyMinutes.trim()) refuse("longestEasyMinutes", "Enter your longest continuous easy time. Zero is fine.")
    else if (!isWholeNumberWithin(longestEasyMinutes, 0, MAX_LONGEST_EASY_MINUTES)) {
      refuse("longestEasyMinutes", `Longest easy time must be a whole number of minutes from 0 to ${MAX_LONGEST_EASY_MINUTES}.`)
    } else if (isTimed && isVolumeAccepted && Number(longestEasyMinutes) > Number(weeklyVolume)) {
      refuse("longestEasyMinutes", "Longest easy time cannot be more than your weekly time.")
    }
  })

export type RunningNowValues = z.infer<typeof runningNowSchema>
