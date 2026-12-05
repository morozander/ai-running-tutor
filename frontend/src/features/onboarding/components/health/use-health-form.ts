import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useFieldArray, useForm } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import { toHealthInput, toHealthValues } from "@/features/onboarding/model/health"
import { type HealthValues, healthSchema } from "@/features/onboarding/schemas/health-schema"
import type { OnboardingFieldsFragment, SaveHealthMutation, SaveHealthMutationVariables } from "@/graphql/generated/graphql"
import { SAVE_HEALTH } from "@/graphql/mutations/onboarding"

export function useHealthForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveHealth] = useMutation<SaveHealthMutation, SaveHealthMutationVariables>(SAVE_HEALTH)
  const form = useForm<HealthValues>({
    resolver: zodResolver(healthSchema),
    defaultValues: toHealthValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const injuryList = useFieldArray({ control: form.control, name: "injuries" })
  const handleFailure = useSaveFailure(form)

  /** The list follows the answer: one empty name to fill in, or nothing. */
  const onHistoryChosen = (history: string) => {
    if (history === "none") injuryList.replace([])
    else if (form.getValues("injuries").length === 0) injuryList.replace([{ name: "" }])
  }

  const onSubmit = async (values: HealthValues) => {
    try {
      const { data } = await saveHealth({ variables: { input: toHealthInput(values) } })
      if (data) onSaved(data.saveHealth)
    } catch (error) {
      handleFailure(error)
    }
  }

  return { form, injuryList, onHistoryChosen, onSubmit }
}
