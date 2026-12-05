import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"

import { useStepSave } from "@/features/onboarding/hooks/use-step-save"
import { type AboutYouValues, aboutYouSchema } from "@/features/onboarding/schemas/about-you-schema"
import type { OnboardingFieldsFragment, SaveAboutYouMutation, SaveAboutYouMutationVariables } from "@/graphql/generated/graphql"
import { SAVE_ABOUT_YOU } from "@/graphql/mutations/onboarding"

export function useAboutYouForm({ profile }: OnboardingFieldsFragment, onSaved?: (saved: OnboardingFieldsFragment) => void) {
  const [saveAboutYou] = useMutation<SaveAboutYouMutation, SaveAboutYouMutationVariables>(SAVE_ABOUT_YOU)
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
