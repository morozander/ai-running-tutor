import { z } from "zod"

import { toCalendarDate } from "@/features/onboarding/model/calendar-date"
import { isWholeNumberWithin } from "@/features/onboarding/model/numbers"
import { getRaceTimeProblem } from "@/features/onboarding/model/race"
import { WEEKDAYS } from "@/features/onboarding/model/weekdays"

// The server's limits, so an answer one accepts is never refused by the other.
const MIN_COOPER_METRES = 1000
const MAX_COOPER_METRES = 5000
const MIN_BPM = 100
const MAX_BPM = 230

const refuseWith = (context: z.RefinementCtx) => (path: string, message: string) => context.addIssue({ code: "custom", path: [path], message })

const isStillToCome = (date: string) => date > toCalendarDate(new Date())

/** Left blank altogether, or whole. */
const pastRaceSchema = z
  .object({
    distance: z.enum(["", "FIVE_K", "TEN_K", "HALF_MARATHON", "MARATHON"]),
    /** As h:mm:ss. */
    timeSeconds: z.string(),
    date: z.string(),
  })
  .superRefine(({ distance, timeSeconds, date }, context) => {
    if (!distance && !timeSeconds.trim() && !date) return
    const refuse = refuseWith(context)

    if (!distance) refuse("distance", "Choose the race distance.")
    if (!timeSeconds.trim()) refuse("timeSeconds", "Enter your finishing time.")
    else if (distance) {
      const problem = getRaceTimeProblem(timeSeconds, distance, "Past race time")
      if (problem) refuse("timeSeconds", problem)
    }
    if (!date) refuse("date", "Enter the date of the race.")
    else if (isStillToCome(date)) refuse("date", "Past race date must be today or earlier.")
  })

/** Left blank altogether, or a figure with the date it was measured. */
const heartRateSchema = z.object({ bpm: z.string(), measuredOn: z.string() }).superRefine(({ bpm, measuredOn }, context) => {
  if (!bpm.trim() && !measuredOn) return
  const refuse = refuseWith(context)

  if (!bpm.trim()) refuse("bpm", "Enter the heart rate.")
  else if (!isWholeNumberWithin(bpm, MIN_BPM, MAX_BPM)) refuse("bpm", `Heart rate must be from ${MIN_BPM} to ${MAX_BPM} bpm.`)
  if (!measuredOn) refuse("measuredOn", "Enter the date you measured it.")
  else if (isStillToCome(measuredOn)) refuse("measuredOn", "The date must be today or earlier.")
})

const yesNoSchema = z.enum(["", "yes", "no"])

/** The Optional extras step as typed, under the server's field names. A blank is no answer. */
export const extrasSchema = z.object({
  pastRace: pastRaceSchema,
  cooperResultMetres: z
    .string()
    .refine(
      value => !value.trim() || isWholeNumberWithin(value, MIN_COOPER_METRES, MAX_COOPER_METRES),
      `Cooper result must be from ${MIN_COOPER_METRES} to ${MAX_COOPER_METRES} m.`,
    ),
  longRunDay: z.enum(["", ...WEEKDAYS]),
  hasCrossTrainingAccess: yesNoSchema,
  perceivedAerobicComfort: z.enum(["", "1", "2", "3", "4", "5"]),
  hasHeartRateMonitor: yesNoSchema,
  lactateThresholdHeartRate: heartRateSchema,
  measuredMaxHeartRate: heartRateSchema,
})

export type ExtrasValues = z.infer<typeof extrasSchema>
