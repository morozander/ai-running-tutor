import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"
import { toast } from "sonner"

import useAuth from "@/context/auth-provider/use-auth"
import { usePendingAccount } from "@/features/auth/hooks/pending-account"
import { useSignInNewAccount } from "@/features/auth/hooks/use-sign-in-new-account"
import { getAuthErrorMessage, getAuthErrorName } from "@/features/auth/model/auth-errors"
import { type SignUpValues, signUpSchema } from "@/features/auth/schemas/sign-up-schema"

const FIELD_ERRORS: Record<string, { field: keyof SignUpValues; message: string }> = {
  UsernameExistsException: { field: "email", message: "An account with this email already exists. Sign in instead." },
  InvalidPasswordException: { field: "password", message: "This password doesn't meet the rules." },
}

export function useSignUpForm() {
  const { signUp } = useAuth()
  const { setPendingAccount } = usePendingAccount()
  const signInNewAccount = useSignInNewAccount()
  const form = useForm<SignUpValues>({
    resolver: zodResolver(signUpSchema),
    defaultValues: { email: "", password: "" },
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const { setError } = form

  const onSubmit = async (values: SignUpValues) => {
    try {
      const { isConfirmationRequired } = await signUp(values)
      if (isConfirmationRequired) {
        setPendingAccount(values)
      } else {
        await signInNewAccount(values)
      }
    } catch (error) {
      const fieldError = FIELD_ERRORS[getAuthErrorName(error)]
      if (fieldError) {
        setError(fieldError.field, { message: fieldError.message }, { shouldFocus: true })
      } else {
        toast.error(getAuthErrorMessage(error, "We couldn't create your account. Try again."))
      }
    }
  }

  return { form, onSubmit }
}
