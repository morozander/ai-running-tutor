import { zodResolver } from "@hookform/resolvers/zod"
import { useFieldArray, useForm } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { toHealthInput, toHealthValues } from "@/features/onboarding/model/health"
import { type HealthValues, healthSchema } from "@/features/onboarding/schemas/health-schema"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export function useHealthForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveHealth] = onboardingApi.useSaveHealth()
  const form = useForm<HealthValues>({
    resolver: zodResolver(healthSchema),
    defaultValues: toHealthValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const injuryList = useFieldArray({ control: form.control, name: "injuries" })
  const saveStep = useStepSave(form, onSaved)

  /** The list follows the answer: one empty name to fill in, or nothing. */
  const onHistoryChosen = (history: string) => {
    if (history === "none") injuryList.replace([])
    else if (form.getValues("injuries").length === 0) injuryList.replace([{ name: "" }])
  }

  const onSubmit = async (values: HealthValues) => {
    await saveStep(async () => (await saveHealth({ variables: { input: toHealthInput(values) } })).data?.saveHealth)
  }

  return { form, injuryList, onHistoryChosen, onSubmit }
}
