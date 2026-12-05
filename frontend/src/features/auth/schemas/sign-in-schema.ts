import * as z from "zod"

import { emailSchema } from "./email-schema"

// No password rules here: sign-in only needs something to check.
export const signInSchema = z.object({
  email: emailSchema,
  password: z.string().min(1, "Enter your password."),
})

export type SignInValues = z.infer<typeof signInSchema>
