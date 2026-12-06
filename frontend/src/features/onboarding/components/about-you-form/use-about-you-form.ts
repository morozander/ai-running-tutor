import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"

import { onboardingApi } from "@/features/onboarding/api/onboarding"
import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { type AboutYouValues, aboutYouSchema } from "@/features/onboarding/schemas/about-you-schema"
import type { OnboardingFieldsFragment } from "@/graphql/generated/graphql"

export function useAboutYouForm({ profile }: OnboardingFieldsFragment, onSaved?: (saved: OnboardingFieldsFragment) => void) {
  const [saveAboutYou] = onboardingApi.useSaveAboutYou()
  const form = useForm<AboutYouValues>({
    resolver: zodResolver(aboutYouSchema),
    defaultValues: { dateOfBirth: profile?.dateOfBirth ?? "" },
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const saveStep = useStepSave(form, onSaved)

  const onSubmit = async (values: AboutYouValues) => {
    await saveStep(async () => (await saveAboutYou({ variables: { input: values } })).data?.saveAboutYou)
  }

  return { form, onSubmit }
}
