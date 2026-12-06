import type { RaceDistance } from "@/graphql/generated/graphql"

type RaceDistanceRules = {
  label: string
  /** The fastest and slowest plausible time, in seconds. Both are accepted. */
  fastest: number
  slowest: number
}

// The server's limits, so a time one accepts is never refused by the other.
export const RACE_DISTANCES: Record<RaceDistance, RaceDistanceRules> = {
  FIVE_K: { label: "5K", fastest: 12 * 60, slowest: 90 * 60 },
  TEN_K: { label: "10K", fastest: 26 * 60, slowest: 3 * 3600 },
  HALF_MARATHON: { label: "Half marathon", fastest: 57 * 60, slowest: 6 * 3600 },
  MARATHON: { label: "Marathon", fastest: 2 * 3600, slowest: 8 * 3600 },
}

/** Shortest first. */
export const RACE_DISTANCE_ORDER: readonly RaceDistance[] = ["FIVE_K", "TEN_K", "HALF_MARATHON", "MARATHON"]

const RACE_TIME = /^(\d{1,2}):([0-5]\d):([0-5]\d)$/

/** The seconds in an h:mm:ss time, or null when `value` is not one. */
export function parseRaceTime(value: string): number | null {
  const match = RACE_TIME.exec(value.trim())
  if (!match) return null
  const [hours, minutes, seconds] = match.slice(1).map(Number)
  return hours * 3600 + minutes * 60 + seconds
}

/** `seconds` as h:mm:ss. */
export function formatRaceTime(seconds: number): string {
  const pad = (part: number) => String(part).padStart(2, "0")
  return `${Math.floor(seconds / 3600)}:${pad(Math.floor(seconds / 60) % 60)}:${pad(seconds % 60)}`
}

/** The rule `value` breaks as a time at `distance`, if any. `label` names the answer in it. */
export function getRaceTimeProblem(value: string, distance: RaceDistance, label: string): string | undefined {
  const seconds = parseRaceTime(value)
  if (seconds === null) return "Enter the time as h:mm:ss."
  const { fastest, slowest } = RACE_DISTANCES[distance]
  if (seconds < fastest || seconds > slowest) return `${label} must be from ${formatRaceTime(fastest)} to ${formatRaceTime(slowest)}.`
}
