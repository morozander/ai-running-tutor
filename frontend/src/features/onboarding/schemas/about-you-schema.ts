import { z } from "zod"

import { toCalendarDate } from "@/features/onboarding/model/calendar-date"

// The server's limits, so an answer one accepts is never refused by the other.
const EARLIEST_DATE_OF_BIRTH = "1900-01-01"

export const aboutYouSchema = z.object({
  dateOfBirth: z
    .string()
    .min(1, "Enter your date of birth.")
    .refine(
      value => !value || (value >= EARLIEST_DATE_OF_BIRTH && value <= toCalendarDate(new Date())),
      `Date of birth must be from ${EARLIEST_DATE_OF_BIRTH} up to today.`,
    ),
})

export type AboutYouValues = z.infer<typeof aboutYouSchema>
