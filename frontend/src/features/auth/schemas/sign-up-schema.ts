import * as z from "zod"

import { emailSchema } from "./email-schema"
import { passwordSchema } from "./password-schema"

export const signUpSchema = z.object({
  email: emailSchema,
  password: passwordSchema,
})

export type SignUpValues = z.infer<typeof signUpSchema>
