import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { toExtrasInput, toExtrasValues } from "@/features/onboarding/model/extras"
import { type ExtrasValues, extrasSchema } from "@/features/onboarding/schemas/extras-schema"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export function useExtrasForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveExtras] = onboardingApi.useSaveExtras()
  const [finishOnboarding] = onboardingApi.useFinishOnboarding()
  const form = useForm<ExtrasValues>({
    resolver: zodResolver(extrasSchema),
    defaultValues: toExtrasValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const hasHeartRateMonitor = useWatch({ control: form.control, name: "hasHeartRateMonitor" })
  const saveStep = useStepSave(form, onSaved)

  /** The answers are saved first, since no step is accepted after Finish. */
  const onSubmit = async (values: ExtrasValues) => {
    await saveStep(async isShown => {
      await saveExtras({ variables: { input: toExtrasInput(values) } })
      // A runner who left the step meanwhile has not asked to finish from here.
      if (!isShown()) return
      return (await finishOnboarding()).data?.finishOnboarding
    })
  }

  return { form, hasHeartRateMonitor, onSubmit }
}
