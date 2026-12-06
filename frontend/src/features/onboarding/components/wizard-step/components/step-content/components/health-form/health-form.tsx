import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { type Choice, ChoiceField } from "@/features/onboarding/components/wizard-step/components/step-content/components/health-form/components/choice-field"
import { InjuryList } from "@/features/onboarding/components/wizard-step/components/step-content/components/health-form/components/injury-list"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { useHealthForm } from "./use-health-form"

const INJURY_HISTORY_CHOICES: readonly Choice[] = [
  { value: "none", label: "No past injuries" },
  { value: "named", label: "I have had an injury" },
]

const PAIN_CHOICES: readonly Choice[] = [
  { value: "NONE", label: "No pain" },
  { value: "NIGGLE", label: "A niggle" },
  { value: "SHARP", label: "Sharp pain" },
]

type HealthFormProps = {
  onboarding: OnboardingFieldsFragment
  submitLabel: string
  onSaved: (saved: OnboardingFieldsFragment) => void
}

export function HealthForm({ onboarding, submitLabel, onSaved }: HealthFormProps) {
  const { form, injuryList, onHistoryChosen, onSubmit } = useHealthForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <Form {...form}>
      <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <ChoiceField control={control} name="injuryHistory" legend="Past injuries" choices={INJURY_HISTORY_CHOICES} onChoose={onHistoryChosen}>
          <InjuryList control={control} list={injuryList} />
        </ChoiceField>
        <ChoiceField control={control} name="currentPain" legend="Pain now" choices={PAIN_CHOICES} />
        <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : submitLabel}
        </Button>
      </form>
    </Form>
  )
}
