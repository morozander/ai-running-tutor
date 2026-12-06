import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { SelectField } from "@/features/onboarding/components/wizard-step/components/step-content/components/select-field"
import { COMFORT_OPTIONS, YES_NO_OPTIONS } from "@/features/onboarding/model/extras"
import { weekdayName } from "@/features/onboarding/model/weekdays"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { HeartRateFields } from "./components/heart-rate-fields"
import { PastRaceFields } from "./components/past-race-fields"
import { useExtrasForm } from "./use-extras-form"

type ExtrasFormProps = {
  onboarding: OnboardingFieldsFragment
  onSaved: (saved: OnboardingFieldsFragment) => void
}

export function ExtrasForm({ onboarding, onSaved }: ExtrasFormProps) {
  const { form, hasHeartRateMonitor, onSubmit } = useExtrasForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState
  const availableDays = (onboarding.profile?.availability ?? []).map(({ day }) => ({ value: day, label: weekdayName(day) }))

  return (
    <Form {...form}>
      <form className="space-y-6" onSubmit={handleSubmit(onSubmit)} noValidate>
        <p className="text-muted-foreground text-sm">Everything here is optional. Leave blank what you would rather skip.</p>
        <PastRaceFields control={control} />
        <InputField control={control} name="cooperResultMetres" label="Cooper test result (metres)" placeholder="2400" inputMode="numeric" />
        <SelectField control={control} name="longRunDay" label="Long-run day" emptyLabel="No answer" options={availableDays} />
        <SelectField control={control} name="hasCrossTrainingAccess" label="Access to cross-training" emptyLabel="No answer" options={YES_NO_OPTIONS} />
        <SelectField control={control} name="perceivedAerobicComfort" label="How your usual easy run feels" emptyLabel="No answer" options={COMFORT_OPTIONS} />
        <HeartRateFields control={control} hasMonitor={hasHeartRateMonitor} />
        <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : "Finish"}
        </Button>
      </form>
    </Form>
  )
}
