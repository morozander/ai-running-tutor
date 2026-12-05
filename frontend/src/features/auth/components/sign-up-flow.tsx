import { ConfirmForm } from "@/features/auth/components/confirm-form/confirm-form"
import { SignUpForm } from "@/features/auth/components/sign-up-form/sign-up-form"
import { usePendingAccount } from "@/features/auth/hooks/pending-account"

/** Sign-up and its confirm step share one route: the account waiting for a code decides which shows. */
export function SignUpFlow() {
  const { pendingAccount } = usePendingAccount()

  return pendingAccount ? <ConfirmForm account={pendingAccount} /> : <SignUpForm />
}
