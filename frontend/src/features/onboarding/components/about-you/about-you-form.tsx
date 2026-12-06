import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { useAboutYouForm } from "./use-about-you-form"

type AboutYouFormProps = {
  onboarding: OnboardingFieldsFragment
  submitLabel: string
  onSaved?: (saved: OnboardingFieldsFragment) => void
}

export function AboutYouForm({ onboarding, submitLabel, onSaved }: AboutYouFormProps) {
  const { form, onSubmit } = useAboutYouForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <Form {...form}>
      <form className="flex flex-1 flex-col gap-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <InputField control={control} name="dateOfBirth" label="Date of birth" placeholder="YYYY-MM-DD" type="date" autoComplete="bday" />
        <Button className="mt-auto w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : submitLabel}
        </Button>
      </form>
    </Form>
  )
}
