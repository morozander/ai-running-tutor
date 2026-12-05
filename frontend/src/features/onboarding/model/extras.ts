import { formatRaceTime, parseRaceTime } from "@/features/onboarding/model/race"
import type { ExtrasValues } from "@/features/onboarding/schemas/extras-schema"
import type { ExtrasInput, HeartRateInput, OnboardingFieldsFragment, PastRaceInput } from "@/graphql/generated/graphql"

type Profile = NonNullable<OnboardingFieldsFragment["profile"]>

export const YES_NO_OPTIONS = [
  { value: "yes", label: "Yes" },
  { value: "no", label: "No" },
] as const

/** Perceived aerobic comfort, whose two ends have words. */
export const COMFORT_OPTIONS = [
  { value: "1", label: "1: could chat all day" },
  { value: "2", label: "2" },
  { value: "3", label: "3" },
  { value: "4", label: "4" },
  { value: "5", label: "5: only a few words at a time" },
] as const

const toYesNo = (answer: boolean | null | undefined) => (answer == null ? "" : answer ? "yes" : "no")
const fromYesNo = (value: ExtrasValues["hasHeartRateMonitor"]) => (value === "" ? null : value === "yes")

const toHeartRateValues = (saved: Profile["measuredMaxHeartRate"]) => ({ bpm: String(saved?.bpm ?? ""), measuredOn: saved?.measuredOn ?? "" })

/** The form as a runner left it: their saved extras, or blanks. */
export function toExtrasValues(profile: OnboardingFieldsFragment["profile"]): ExtrasValues {
  const race = profile?.pastRace

  return {
    pastRace: { distance: race?.distance ?? "", timeSeconds: race ? formatRaceTime(race.timeSeconds) : "", date: race?.date ?? "" },
    cooperResultMetres: String(profile?.cooperResultMetres ?? ""),
    longRunDay: profile?.longRunDay ?? "",
    hasCrossTrainingAccess: toYesNo(profile?.hasCrossTrainingAccess),
    perceivedAerobicComfort: String(profile?.perceivedAerobicComfort ?? "") as ExtrasValues["perceivedAerobicComfort"],
    hasHeartRateMonitor: toYesNo(profile?.hasHeartRateMonitor),
    lactateThresholdHeartRate: toHeartRateValues(profile?.lactateThresholdHeartRate),
    measuredMaxHeartRate: toHeartRateValues(profile?.measuredMaxHeartRate),
  }
}

function toPastRaceInput({ distance, timeSeconds, date }: ExtrasValues["pastRace"]): PastRaceInput | null {
  const seconds = parseRaceTime(timeSeconds)
  // The schema lets through a race that is blank or whole.
  if (!distance || seconds === null) return null
  return { distance, timeSeconds: seconds, date }
}

const toHeartRateInput = ({ bpm, measuredOn }: ExtrasValues["measuredMaxHeartRate"]): HeartRateInput | null =>
  bpm.trim() ? { bpm: Number(bpm), measuredOn } : null

/** Accepted form values as the step's input. A blank is sent as null, which clears it. */
export function toExtrasInput(values: ExtrasValues): ExtrasInput {
  return {
    pastRace: toPastRaceInput(values.pastRace),
    cooperResultMetres: values.cooperResultMetres.trim() ? Number(values.cooperResultMetres) : null,
    longRunDay: values.longRunDay || null,
    hasCrossTrainingAccess: fromYesNo(values.hasCrossTrainingAccess),
    perceivedAerobicComfort: values.perceivedAerobicComfort ? Number(values.perceivedAerobicComfort) : null,
    hasHeartRateMonitor: fromYesNo(values.hasHeartRateMonitor),
    lactateThresholdHeartRate: toHeartRateInput(values.lactateThresholdHeartRate),
    measuredMaxHeartRate: toHeartRateInput(values.measuredMaxHeartRate),
  }
}
