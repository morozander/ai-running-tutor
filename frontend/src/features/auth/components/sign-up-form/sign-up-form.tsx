import InputField from "@/components/form/components/input-field"
import Form from "@/components/form/form"
import Button from "@/components/ui/button"
import { AuthCard } from "@/features/auth/components/auth-card"
import { AuthSwitch } from "@/features/auth/components/auth-switch"
import { GoogleSignIn } from "@/features/auth/components/google-sign-in"
import { PASSWORD_RULE } from "@/features/auth/schemas/password-schema"
import { ROUTES } from "@/shared/config/routes"

import { useSignUpForm } from "./use-sign-up-form"

export function SignUpForm() {
  const { form, onSubmit } = useSignUpForm()
  const { control, handleSubmit, formState } = form
  const { isSubmitting } = formState

  return (
    <AuthCard title="Sign Up">
      <GoogleSignIn />
      <Form {...form}>
        <form className="space-y-4" onSubmit={handleSubmit(onSubmit)} noValidate>
          <InputField control={control} name="email" label="Email" placeholder="you@example.com" type="email" autoComplete="email" />
          <InputField
            control={control}
            name="password"
            label="Password"
            placeholder="Create password"
            type="password"
            autoComplete="new-password"
            description={PASSWORD_RULE}
          />
          <Button className="w-full cursor-pointer" type="submit" isLoading={isSubmitting}>
            {isSubmitting ? "Creating account..." : "Sign Up"}
          </Button>
        </form>
      </Form>
      <AuthSwitch question="Already have an account?" linkLabel="Sign In" to={ROUTES.SIGN_IN} />
    </AuthCard>
  )
}
