import type { Control } from "react-hook-form"

import InputField from "@/components/form/components/input-field"
import { SelectField } from "@/features/onboarding/components/wizard-step/components/step-content/components/select-field"
import { YES_NO_OPTIONS } from "@/features/onboarding/model/extras"
import type { ExtrasValues } from "@/features/onboarding/schemas/extras-schema"

const MONITOR_NOTE = "We recommend a heart-rate monitor, so that your training can use heart-rate zones."

type HeartRateFieldsProps = {
  control: Control<ExtrasValues>
  hasMonitor: ExtrasValues["hasHeartRateMonitor"]
}

export function HeartRateFields({ control, hasMonitor }: HeartRateFieldsProps) {
  return (
    <fieldset className="space-y-3">
      <legend className="mb-2 font-medium text-sm">Heart rate</legend>
      <SelectField
        control={control}
        name="hasHeartRateMonitor"
        label="Heart-rate monitor"
        emptyLabel="No answer"
        options={YES_NO_OPTIONS}
        description={hasMonitor === "no" ? MONITOR_NOTE : undefined}
      />
      <InputField control={control} name="lactateThresholdHeartRate.bpm" label="Lactate-threshold heart rate (bpm)" placeholder="165" inputMode="numeric" />
      <InputField
        control={control}
        name="lactateThresholdHeartRate.measuredOn"
        label="Date you measured your lactate-threshold heart rate"
        placeholder="YYYY-MM-DD"
        type="date"
      />
      <InputField control={control} name="measuredMaxHeartRate.bpm" label="Measured maximum heart rate (bpm)" placeholder="185" inputMode="numeric" />
      <InputField
        control={control}
        name="measuredMaxHeartRate.measuredOn"
        label="Date you measured your maximum heart rate"
        placeholder="YYYY-MM-DD"
        type="date"
      />
    </fieldset>
  )
}
