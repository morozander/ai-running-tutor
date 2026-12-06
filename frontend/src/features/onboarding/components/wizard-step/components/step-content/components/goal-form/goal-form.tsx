import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { RaceDistanceField } from "@/features/onboarding/components/wizard-step/components/step-content/components/race-distance-field"
import { aimsAtRace, aimsAtTime } from "@/features/onboarding/model/goal-track"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

import { GoalTrackField } from "./components/goal-track-field"
import { useGoalForm } from "./use-goal-form"

type GoalFormProps = {
  onboarding: OnboardingFieldsFragment
  onSaved: (saved: OnboardingFieldsFragment) => void
}

export function GoalForm({ onboarding, onSaved }: GoalFormProps) {
  const { form, goalTrack, onSubmit } = useGoalForm(onboarding, onSaved)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <Form {...form}>
      <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
        <GoalTrackField control={control} />
        {aimsAtRace(goalTrack) && <RaceDistanceField control={control} name="raceDistance" label="Race distance" />}
        {aimsAtTime(goalTrack) && <InputField control={control} name="targetTimeSeconds" label="Target time (h:mm:ss)" placeholder="0:55:00" />}
        {aimsAtRace(goalTrack) && (
          <InputField
            control={control}
            name="goalDate"
            label={aimsAtTime(goalTrack) ? "Race or time-trial date (optional)" : "Race date (optional)"}
            placeholder="YYYY-MM-DD"
            type="date"
          />
        )}
        <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
          {isSubmitting ? "Saving..." : "Continue"}
        </Button>
      </form>
    </Form>
  )
}
