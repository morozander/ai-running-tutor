import type { DistanceUnit } from "@/graphql/generated/graphql"

const METRES_PER: Record<DistanceUnit, number> = { KILOMETRES: 1000, MILES: 1609.344 }
/** As many as bring a distance stored in whole metres back as it was typed. */
const DECIMALS: Record<DistanceUnit, number> = { KILOMETRES: 3, MILES: 2 }

export const toMetres = (distance: number, unit: DistanceUnit) => Math.round(distance * METRES_PER[unit])

export const fromMetres = (metres: number, unit: DistanceUnit) => Number((metres / METRES_PER[unit]).toFixed(DECIMALS[unit]))
