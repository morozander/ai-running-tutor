import { zodResolver } from "@hookform/resolvers/zod"
import { useTransition } from "react"
import { useForm } from "react-hook-form"
import { toast } from "sonner"

import useAuth from "@/context/auth-provider/use-auth"
import type { PendingAccount } from "@/features/auth/hooks/pending-account"
import { useSignInNewAccount } from "@/features/auth/hooks/use-sign-in-new-account"
import { getAuthErrorMessage, getAuthErrorName } from "@/features/auth/model/auth-errors"
import { type ConfirmValues, confirmSchema } from "@/features/auth/schemas/confirm-schema"

const CODE_ERRORS: Record<string, string> = {
  CodeMismatchException: "That code isn't right. Check it or request a new one.",
  ExpiredCodeException: "That code has expired. Request a new one.",
}

export function useConfirmForm(account: PendingAccount) {
  const { confirmSignUp, resendSignUpCode } = useAuth()
  const signInNewAccount = useSignInNewAccount()
  const [isResending, startResending] = useTransition()
  const form = useForm<ConfirmValues>({
    resolver: zodResolver(confirmSchema),
    defaultValues: { code: "" },
    mode: "onSubmit",
    reValidateMode: "onChange",
  })
  const { setError, resetField } = form

  const onSubmit = async ({ code }: ConfirmValues) => {
    try {
      await confirmSignUp({ email: account.email, code })
    } catch (error) {
      const codeError = CODE_ERRORS[getAuthErrorName(error)]
      if (codeError) {
        setError("code", { message: codeError }, { shouldFocus: true })
      } else {
        toast.error(getAuthErrorMessage(error, "We couldn't confirm your email. Try again, or sign in if you've already confirmed it."))
      }
      return
    }
    await signInNewAccount(account)
  }

  const onResend = () =>
    startResending(async () => {
      try {
        await resendSignUpCode(account.email)
        resetField("code")
        toast.success(`We sent a new code to ${account.email}.`)
      } catch (error) {
        toast.error(getAuthErrorMessage(error, "We couldn't send a new code. Try again."))
      }
    })

  return { form, onSubmit, onResend, isResending }
}
