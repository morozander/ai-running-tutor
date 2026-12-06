import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { AuthCard } from "@/features/auth/components/auth-card"
import { AuthSwitch } from "@/features/auth/components/auth-switch"
import { GoogleSignIn } from "@/features/auth/components/google-sign-in"
import { ROUTES } from "@/shared/config/routes"

import { useSignInForm } from "./use-sign-in-form"

export function SignInForm() {
  const { form, onSubmit } = useSignInForm()
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <AuthCard title="Sign In">
      <GoogleSignIn />
      <Form {...form}>
        <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
          <InputField control={control} name="email" label="Email" placeholder="you@example.com" type="email" autoComplete="email" />
          <InputField control={control} name="password" label="Password" placeholder="Enter password" type="password" autoComplete="current-password" />
          <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
            {isSubmitting ? "Signing in..." : "Sign In"}
          </Button>
        </form>
      </Form>
      <AuthSwitch question="Don't have an account?" linkLabel="Sign Up" to={ROUTES.SIGN_UP} />
    </AuthCard>
  )
}
