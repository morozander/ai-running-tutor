import type { Control, FieldPath, FieldValues } from "react-hook-form"

import { SelectField } from "@/features/onboarding/components/select-field"
import { RACE_DISTANCE_ORDER, RACE_DISTANCES } from "@/features/onboarding/model/race"

type RaceDistanceFieldProps<TValues extends FieldValues> = {
  control: Control<TValues>
  name: FieldPath<TValues>
  label: string
}

const OPTIONS = RACE_DISTANCE_ORDER.map(distance => ({ value: distance, label: RACE_DISTANCES[distance].label }))

export function RaceDistanceField<TValues extends FieldValues>(props: RaceDistanceFieldProps<TValues>) {
  return <SelectField {...props} emptyLabel="Choose a distance" options={OPTIONS} />
}
