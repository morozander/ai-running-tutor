import { toast } from "sonner"

/**
 * Tells the runner why they were sent to sign-in when the session ended without their asking: the API
 * rejected the token, or the refresh token died. One id, so several rejected operations show one toast.
 */
export const notifySessionEnded = () => toast.error("Your session has ended. Sign in again.", { id: "session-ended" })
