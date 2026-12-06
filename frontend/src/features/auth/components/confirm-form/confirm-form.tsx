import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { AuthCard } from "@/features/auth/components/auth-card"
import { type PendingAccount, usePendingAccount } from "@/features/auth/hooks/pending-account"

import { useConfirmForm } from "./use-confirm-form"

type ConfirmFormProps = {
  account: PendingAccount
}

export function ConfirmForm({ account }: ConfirmFormProps) {
  const { setPendingAccount } = usePendingAccount()
  const { form, onSubmit, onResend, isResending } = useConfirmForm(account)
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <AuthCard title="Confirm your email">
      <p className="text-center text-muted-foreground text-sm">
        Enter the confirmation code emailed to <strong className="text-foreground">{account.email}</strong>
      </p>
      <Form {...form}>
        <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
          <InputField control={control} name="code" label="Confirmation code" placeholder="Enter code" autoComplete="one-time-code" inputMode="numeric" />
          <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
            {isSubmitting ? "Confirming..." : "Confirm"}
          </Button>
        </form>
      </Form>
      <div className="flex justify-center gap-2">
        <Button type="button" variant="link" className="cursor-pointer" onClick={onResend} isLoading={isResending} disabled={isSubmitting}>
          {isResending ? "Sending..." : "Send a new code"}
        </Button>
        <Button type="button" variant="link" className="cursor-pointer" onClick={() => setPendingAccount(undefined)} disabled={isSubmitting}>
          Use a different email
        </Button>
      </div>
    </AuthCard>
  )
}
