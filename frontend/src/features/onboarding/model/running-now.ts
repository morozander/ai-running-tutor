import { fromMetres, toMetres } from "@/features/onboarding/model/distance"
import type { RunningNowValues } from "@/features/onboarding/schemas/running-now-schema"
import type { OnboardingFieldsFragment, RunningNowInput } from "@/graphql/generated/graphql"

/** The form as a runner left it: their saved answers, or blanks. */
export function toRunningNowValues(profile: OnboardingFieldsFragment["profile"]): RunningNowValues {
  const distanceUnit = profile?.distanceUnit ?? "KILOMETRES"
  const { weeklyDistanceMetres, weeklyMinutes, longestEasyMinutes } = profile ?? {}
  const distance = weeklyDistanceMetres == null ? undefined : fromMetres(weeklyDistanceMetres, distanceUnit)

  return {
    distanceUnit,
    volumeMeasure: weeklyMinutes == null ? "DISTANCE" : "TIME",
    weeklyVolume: String(weeklyMinutes ?? distance ?? ""),
    longestEasyMinutes: String(longestEasyMinutes ?? ""),
  }
}

/** Accepted form values as the step's input: weekly running as a distance or a time, never both. */
export function toRunningNowInput({ distanceUnit, volumeMeasure, weeklyVolume, longestEasyMinutes }: RunningNowValues): RunningNowInput {
  const volume = volumeMeasure === "TIME" ? { weeklyMinutes: Number(weeklyVolume) } : { weeklyDistanceMetres: toMetres(Number(weeklyVolume), distanceUnit) }

  return { distanceUnit, ...volume, longestEasyMinutes: Number(longestEasyMinutes) }
}

/** The form asks for either measure of weekly running in one field. */
export const toRunningNowField = (serverField: string) =>
  serverField === "weeklyDistanceMetres" || serverField === "weeklyMinutes" ? "weeklyVolume" : serverField
