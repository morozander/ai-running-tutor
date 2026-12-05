import { WEEKDAYS } from "@/features/onboarding/model/weekdays"
import type { AvailabilityValues } from "@/features/onboarding/schemas/availability-schema"
import type { AvailabilityInput, OnboardingFieldsFragment, Weekday } from "@/graphql/generated/graphql"

/** The form as a runner left it: their saved days, or none. */
export function toAvailabilityValues(profile: OnboardingFieldsFragment["profile"]): AvailabilityValues {
  const saved = profile?.availability ?? []
  const minutesOn = (day: Weekday) => String(saved.find(entry => entry.day === day)?.minutes ?? "")

  return {
    trainingDays: saved.map(entry => entry.day),
    minutes: Object.fromEntries(WEEKDAYS.map(day => [day, minutesOn(day)])) as Record<Weekday, string>,
  }
}

/** Accepted form values as the step's input, in week order. */
export function toAvailabilityInput({ trainingDays, minutes }: AvailabilityValues): AvailabilityInput {
  return { days: WEEKDAYS.filter(day => trainingDays.includes(day)).map(day => ({ day, minutes: Number(minutes[day]) })) }
}

/** The server names a refused day by its place in `sent`; the form names it by the day. */
export const toAvailabilityField =
  ({ days }: AvailabilityInput) =>
  (serverField: string) => {
    if (serverField === "days") return "trainingDays"
    const [, place] = /^days\.(\d+)\.minutes$/.exec(serverField) ?? []
    const refused = place === undefined ? undefined : days[Number(place)]
    return refused ? `minutes.${refused.day}` : serverField
  }
