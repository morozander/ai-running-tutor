import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { toRunningNowField, toRunningNowInput, toRunningNowValues } from "@/features/onboarding/model/running-now"
import { type RunningNowValues, runningNowSchema } from "@/features/onboarding/schemas/running-now-schema"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export function useRunningNowForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveRunningNow] = onboardingApi.useSaveRunningNow()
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
