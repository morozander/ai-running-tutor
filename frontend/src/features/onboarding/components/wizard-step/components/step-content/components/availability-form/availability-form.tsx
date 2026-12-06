import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { TrainingDaysField } from "./components/training-days-field"
import { useAvailabilityForm } from "./use-availability-form"

type AvailabilityFormProps = {
  onboarding: OnboardingFieldsFragment
  onSaved: (saved: OnboardingFieldsFragment) => void
}

export function AvailabilityForm({ onboarding, onSaved }: AvailabilityFormProps) {
  const { form, onSubmit } = useAvailabilityForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <Form {...form}>
      <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <TrainingDaysField control={control} />
        <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : "Continue"}
        </Button>
      </form>
    </Form>
  )
}
