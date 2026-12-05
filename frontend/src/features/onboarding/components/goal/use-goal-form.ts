import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import { aimsAtRace, aimsAtTime } from "@/features/onboarding/model/goal-track"
import { formatRaceTime, parseRaceTime } from "@/features/onboarding/model/race"
import { type GoalValues, goalSchema } from "@/features/onboarding/schemas/goal-schema"
import type { GoalInput, OnboardingFieldsFragment, SaveGoalMutation, SaveGoalMutationVariables } from "@/graphql/generated/graphql"
import { SAVE_GOAL } from "@/graphql/mutations/onboarding"

/** The answers the chosen track uses. The rest are sent empty, which clears them. */
function toGoalInput({ goalTrack, raceDistance, targetTimeSeconds, goalDate }: GoalValues): GoalInput | null {
  if (!goalTrack) return null
  const hasRace = aimsAtRace(goalTrack)

  return {
    goalTrack,
    raceDistance: hasRace ? raceDistance || null : null,
    targetTimeSeconds: aimsAtTime(goalTrack) ? parseRaceTime(targetTimeSeconds) : null,
    goalDate: hasRace ? goalDate || null : null,
  }
}

export function useGoalForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveGoal] = useMutation<SaveGoalMutation, SaveGoalMutationVariables>(SAVE_GOAL)
  const form = useForm<GoalValues>({
    resolver: zodResolver(goalSchema),
    defaultValues: {
      goalTrack: profile?.goalTrack ?? "",
      raceDistance: profile?.raceDistance ?? "",
      targetTimeSeconds: profile?.targetTimeSeconds ? formatRaceTime(profile.targetTimeSeconds) : "",
      goalDate: profile?.goalDate ?? "",
    },
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const goalTrack = useWatch({ control: form.control, name: "goalTrack" })
  const handleFailure = useSaveFailure(form)

  const onSubmit = async (values: GoalValues) => {
    const input = toGoalInput(values)
    // The schema holds back a goal with no track.
    if (!input) return

    try {
      const { data } = await saveGoal({ variables: { input } })
      if (data) onSaved(data.saveGoal)
    } catch (error) {
      handleFailure(error)
    }
  }

  return { form, goalTrack, onSubmit }
}
