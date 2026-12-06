import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { TrainingDaysField } from "./training-days-field"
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
      <form className="flex flex-1 flex-col gap-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <TrainingDaysField control={control} />
        <Button className="mt-auto w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : "Continue"}
        </Button>
      </form>
    </Form>
  )
}
