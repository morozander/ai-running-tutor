import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { useIsShown } from "@/features/onboarding/hooks/use-is-shown"
import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import { toExtrasInput, toExtrasValues } from "@/features/onboarding/model/extras"
import { type ExtrasValues, extrasSchema } from "@/features/onboarding/schemas/extras-schema"
import type {
  FinishOnboardingMutation,
  FinishOnboardingMutationVariables,
  OnboardingFieldsFragment,
  SaveExtrasMutation,
  SaveExtrasMutationVariables,
} from "@/graphql/generated/graphql"
import { FINISH_ONBOARDING, SAVE_EXTRAS } from "@/graphql/mutations/onboarding"

export function useExtrasForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveExtras] = useMutation<SaveExtrasMutation, SaveExtrasMutationVariables>(SAVE_EXTRAS)
  const [finishOnboarding] = useMutation<FinishOnboardingMutation, FinishOnboardingMutationVariables>(FINISH_ONBOARDING)
  const form = useForm<ExtrasValues>({
    resolver: zodResolver(extrasSchema),
    defaultValues: toExtrasValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const hasHeartRateMonitor = useWatch({ control: form.control, name: "hasHeartRateMonitor" })
  const handleFailure = useSaveFailure(form)
  const isShown = useIsShown()

  /** The answers are saved first, since no step is accepted after Finish. */
  const onSubmit = async (values: ExtrasValues) => {
    try {
      await saveExtras({ variables: { input: toExtrasInput(values) } })
      // A runner who left the step meanwhile has not asked to finish from here.
      if (!isShown()) return
      const { data } = await finishOnboarding()
      if (data) onSaved(data.finishOnboarding)
    } catch (error) {
      handleFailure(error)
    }
  }

  return { form, hasHeartRateMonitor, onSubmit }
}
