import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import { toRunningNowField, toRunningNowInput, toRunningNowValues } from "@/features/onboarding/model/running-now"
import { type RunningNowValues, runningNowSchema } from "@/features/onboarding/schemas/running-now-schema"
import type { OnboardingFieldsFragment, SaveRunningNowMutation, SaveRunningNowMutationVariables } from "@/graphql/generated/graphql"
import { SAVE_RUNNING_NOW } from "@/graphql/mutations/onboarding"

export function useRunningNowForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveRunningNow] = useMutation<SaveRunningNowMutation, SaveRunningNowMutationVariables>(SAVE_RUNNING_NOW)
  const form = useForm<RunningNowValues>({
    resolver: zodResolver(runningNowSchema),
    defaultValues: toRunningNowValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const handleFailure = useSaveFailure(form)
  const [distanceUnit, volumeMeasure] = useWatch({ control: form.control, name: ["distanceUnit", "volumeMeasure"] })

  const onSubmit = async (values: RunningNowValues) => {
    try {
      const { data } = await saveRunningNow({ variables: { input: toRunningNowInput(values) } })
      if (data) onSaved(data.saveRunningNow)
    } catch (error) {
      handleFailure(error, toRunningNowField)
    }
  }

  return { form, onSubmit, distanceUnit, volumeMeasure }
}
