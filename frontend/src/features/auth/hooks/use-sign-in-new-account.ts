import { useLocation, useNavigate } from "react-router"
import { toast } from "sonner"

import useAuth from "@/context/auth-provider/use-auth"
import { type PendingAccount, usePendingAccount } from "@/features/auth/hooks/pending-account"
import { ROUTES } from "@/shared/config/routes"

/** The last step of creating an account. It already exists by now, so a failure here only means "sign in yourself". */
export function useSignInNewAccount() {
  const { signIn } = useAuth()
  const { setPendingAccount } = usePendingAccount()
  const navigate = useNavigate()
  const { state } = useLocation()

  return async (account: PendingAccount) => {
    try {
      const { isConfirmationRequired } = await signIn(account)
      if (!isConfirmationRequired) return
    } catch {
      // Whatever went wrong, the sign-in page is the way forward.
    }
    setPendingAccount(undefined)
    navigate(ROUTES.SIGN_IN, { state })
    toast.success("Your account is ready. Sign in to continue.")
  }
}
