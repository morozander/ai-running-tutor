import { createContext, use } from "react"

/** An account waiting for its emailed code. The password stays in memory only, to sign in once confirmed. */
export type PendingAccount = {
  email: string
  password: string
}

type PendingAccountContextValue = {
  pendingAccount: PendingAccount | undefined
  setPendingAccount: (account: PendingAccount | undefined) => void
}

export const PendingAccountContext = createContext<PendingAccountContextValue | null>(null)

export function usePendingAccount(): PendingAccountContextValue {
  const context = use(PendingAccountContext)
  if (!context) throw new Error("usePendingAccount must be used within GuestLayout")
  return context
}
