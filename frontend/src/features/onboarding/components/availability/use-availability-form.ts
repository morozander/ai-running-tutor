import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
import { toAvailabilityField, toAvailabilityInput, toAvailabilityValues } from "@/features/onboarding/model/availability"
import { type AvailabilityValues, availabilitySchema } from "@/features/onboarding/schemas/availability-schema"
import type { OnboardingFieldsFragment, SaveAvailabilityMutation, SaveAvailabilityMutationVariables } from "@/graphql/generated/graphql"
import { SAVE_AVAILABILITY } from "@/graphql/mutations/onboarding"

export function useAvailabilityForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveAvailability] = useMutation<SaveAvailabilityMutation, SaveAvailabilityMutationVariables>(SAVE_AVAILABILITY)
  const form = useForm<AvailabilityValues>({
    resolver: zodResolver(availabilitySchema),
    defaultValues: toAvailabilityValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const handleFailure = useSaveFailure(form)
  const trainingDays = useWatch({ control: form.control, name: "trainingDays" })

  const onSubmit = async (values: AvailabilityValues) => {
    const input = toAvailabilityInput(values)
    try {
      const { data } = await saveAvailability({ variables: { input } })
      if (data) onSaved(data.saveAvailability)
    } catch (error) {
      handleFailure(error, toAvailabilityField(input))
    }
  }

  return { form, onSubmit, trainingDays }
}
