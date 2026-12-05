import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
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
  const saveStep = useStepSave(form, onSaved)
  const [distanceUnit, volumeMeasure] = useWatch({ control: form.control, name: ["distanceUnit", "volumeMeasure"] })

  const onSubmit = async (values: RunningNowValues) => {
    await saveStep(async () => (await saveRunningNow({ variables: { input: toRunningNowInput(values) } })).data?.saveRunningNow, toRunningNowField)
  }

  return { form, onSubmit, distanceUnit, volumeMeasure }
}
