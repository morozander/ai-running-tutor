import type { Weekday } from "@/graphql/generated/graphql"

const NAMES: Record<Weekday, string> = {
  MONDAY: "Monday",
  TUESDAY: "Tuesday",
  WEDNESDAY: "Wednesday",
  THURSDAY: "Thursday",
  FRIDAY: "Friday",
  SATURDAY: "Saturday",
  SUNDAY: "Sunday",
}

/** In week order. */
export const WEEKDAYS = Object.keys(NAMES) as [Weekday, ...Weekday[]]

export const weekdayName = (day: Weekday) => NAMES[day]
