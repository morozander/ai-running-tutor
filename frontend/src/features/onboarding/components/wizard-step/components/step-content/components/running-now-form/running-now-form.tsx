import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { RadioGroupField } from "@/features/onboarding/components/wizard-step/components/step-content/components/running-now-form/components/radio-group-field"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { useRunningNowForm } from "./use-running-now-form"

const UNITS = [
  { value: "KILOMETRES", label: "Kilometres" },
  { value: "MILES", label: "Miles" },
]
const MEASURES = [
  { value: "DISTANCE", label: "Distance" },
  { value: "TIME", label: "Time" },
]
const UNIT_NAME = { KILOMETRES: "km", MILES: "miles" }

type RunningNowFormProps = {
  onboarding: OnboardingFieldsFragment
  onSaved: (saved: OnboardingFieldsFragment) => void
}

export function RunningNowForm({ onboarding, onSaved }: RunningNowFormProps) {
  const { form, onSubmit, distanceUnit, volumeMeasure } = useRunningNowForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState
  const isTimed = volumeMeasure === "TIME"

  return (
    <Form {...form}>
      <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <RadioGroupField control={control} name="distanceUnit" legend="Distance unit" options={UNITS} />
        <RadioGroupField control={control} name="volumeMeasure" legend="Give your weekly running as" options={MEASURES} />
        <InputField
          control={control}
          name="weeklyVolume"
          label={isTimed ? "Weekly time (minutes)" : `Weekly distance (${UNIT_NAME[distanceUnit]})`}
          placeholder="0"
          inputMode={isTimed ? "numeric" : "decimal"}
          description="Zero if you do not run yet."
        />
        <InputField control={control} name="longestEasyMinutes" label="Longest continuous easy time (minutes)" placeholder="0" inputMode="numeric" />
        <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : "Continue"}
        </Button>
      </form>
    </Form>
  )
}
