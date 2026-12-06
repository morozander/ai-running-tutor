import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { aimsAtRace, aimsAtTime } from "@/features/onboarding/model/goal-track"
import { formatRaceTime, parseRaceTime } from "@/features/onboarding/model/race"
import { type GoalValues, goalSchema } from "@/features/onboarding/schemas/goal-schema"
import type { GoalInput, OnboardingFieldsFragment } from "@/graphql/generated/graphql"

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
  const [saveGoal] = onboardingApi.useSaveGoal()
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
  const saveStep = useStepSave(form, onSaved)

  const onSubmit = async (values: GoalValues) => {
    const input = toGoalInput(values)
    // The schema holds back a goal with no track.
    if (!input) return

    await saveStep(async () => (await saveGoal({ variables: { input } })).data?.saveGoal)
  }

  return { form, goalTrack, onSubmit }
}
