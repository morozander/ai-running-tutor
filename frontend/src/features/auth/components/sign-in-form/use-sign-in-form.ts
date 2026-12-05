import { zodResolver } from "@hookform/resolvers/zod"
import { useForm } from "react-hook-form"
import { useLocation, useNavigate } from "react-router"
import { toast } from "sonner"

import useAuth from "@/context/auth-provider/use-auth"
import { usePendingAccount } from "@/features/auth/hooks/pending-account"
import { getAuthErrorMessage, getAuthErrorName } from "@/features/auth/model/auth-errors"
import { type SignInValues, signInSchema } from "@/features/auth/schemas/sign-in-schema"
import { ROUTES } from "@/shared/config/routes"

// One message for all of them, so sign-in never reveals which emails have accounts.
// Cognito answers a wrong password with NotAuthorized, cognito-local with InvalidPassword.
const BAD_CREDENTIALS = new Set(["NotAuthorizedException", "UserNotFoundException", "InvalidPasswordException"])

export function useSignInForm() {
  const { signIn } = useAuth()
  const { setPendingAccount } = usePendingAccount()
  const navigate = useNavigate()
  const { state } = useLocation()
  const form = useForm<SignInValues>({
    resolver: zodResolver(signInSchema),
    defaultValues: { email: "", password: "" },
    mode: "onSubmit",
    reValidateMode: "onChange",
  })

  const onSubmit = async (values: SignInValues) => {
    try {
      const { isConfirmationRequired } = await signIn(values)
      if (isConfirmationRequired) {
        setPendingAccount(values)
        navigate(ROUTES.SIGN_UP, { state })
      }
    } catch (error) {
      toast.error(
        BAD_CREDENTIALS.has(getAuthErrorName(error)) ? "Email or password is wrong." : getAuthErrorMessage(error, "We couldn't sign you in. Try again."),
      )
    }
  }

  return { form, onSubmit }
}
