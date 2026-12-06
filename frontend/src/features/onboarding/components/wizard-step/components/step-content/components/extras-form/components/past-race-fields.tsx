import type { Control } from "react-hook-form"

import InputField from "@/components/form/components/input-field"
import { RaceDistanceField } from "@/features/onboarding/components/wizard-step/components/step-content/components/race-distance-field"
import type { ExtrasValues } from "@/features/onboarding/schemas/extras-schema"

export function PastRaceFields({ control }: { control: Control<ExtrasValues> }) {
  return (
    <fieldset className="space-y-3">
      <legend className="mb-2 font-medium text-sm">A race you have run</legend>
      <RaceDistanceField control={control} name="pastRace.distance" label="Past race distance" />
      <InputField control={control} name="pastRace.timeSeconds" label="Past race time (h:mm:ss)" placeholder="0:55:00" />
      <InputField control={control} name="pastRace.date" label="Past race date" placeholder="YYYY-MM-DD" type="date" />
    </fieldset>
  )
}
