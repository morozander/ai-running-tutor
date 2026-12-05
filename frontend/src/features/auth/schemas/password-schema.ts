import * as z from "zod"

// The user pool's policy (iaac cognito `password_policy`, mirrored by the mobile validator). No symbol required.
export const PASSWORD_RULE = "At least 8 characters, with an uppercase letter, a lowercase letter and a number."

export const passwordSchema = z
  .string()
  .min(8, "Use at least 8 characters.")
  .regex(/[A-Z]/, "Add an uppercase letter.")
  .regex(/[a-z]/, "Add a lowercase letter.")
  .regex(/[0-9]/, "Add a number.")
