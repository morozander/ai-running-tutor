import { ConfirmForm } from "@/features/auth/components/sign-up-flow/components/confirm-form/confirm-form"
import { SignUpForm } from "@/features/auth/components/sign-up-flow/components/sign-up-form/sign-up-form"
import { usePendingAccount } from "@/features/auth/hooks/pending-account"

export function SignUpFlow() {
  const { pendingAccount } = usePendingAccount()

  return pendingAccount ? <ConfirmForm account={pendingAccount} /> : <SignUpForm />
}
