import { zodResolver } from "@hookform/resolvers/zod"
import { useForm, useWatch } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { toAvailabilityField, toAvailabilityInput, toAvailabilityValues } from "@/features/onboarding/model/availability"
import { type AvailabilityValues, availabilitySchema } from "@/features/onboarding/schemas/availability-schema"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export function useAvailabilityForm({ profile }: OnboardingFieldsFragment, onSaved: (saved: OnboardingFieldsFragment) => void) {
  const [saveAvailability] = onboardingApi.useSaveAvailability()
  const form = useForm<AvailabilityValues>({
    resolver: zodResolver(availabilitySchema),
    defaultValues: toAvailabilityValues(profile),
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const saveStep = useStepSave(form, onSaved)
  const trainingDays = useWatch({ control: form.control, name: "trainingDays" })

  const onSubmit = async (values: AvailabilityValues) => {
    const input = toAvailabilityInput(values)
    await saveStep(async () => (await saveAvailability({ variables: { input } })).data?.saveAvailability, toAvailabilityField(input))
  }

  return { form, onSubmit, trainingDays }
}
