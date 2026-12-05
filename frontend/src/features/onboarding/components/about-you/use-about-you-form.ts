import { useMutation } from "@apollo/client/react"
import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"

import { useSaveFailure } from "@/features/onboarding/hooks/use-save-failure"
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
  const handleFailure = useSaveFailure(form)

  const onSubmit = async (values: AboutYouValues) => {
    try {
      const { data } = await saveAboutYou({ variables: { input: values } })
      if (data) onSaved?.(data.saveAboutYou)
    } catch (error) {
      handleFailure(error)
    }
  }

  return { form, onSubmit }
}
