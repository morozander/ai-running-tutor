// Amplify throws errors told apart by `name`. Their messages are written for
// developers, so only the copy in this feature ever reaches the screen.
const TOO_MANY_ATTEMPTS = "Too many attempts. Wait a few minutes and try again."

const SHARED_MESSAGES: Record<string, string> = {
  NetworkError: "We couldn't reach the server. Check your connection and try again.",
  LimitExceededException: TOO_MANY_ATTEMPTS,
  TooManyRequestsException: TOO_MANY_ATTEMPTS,
  TooManyFailedAttemptsException: TOO_MANY_ATTEMPTS,
}

const OFFLINE_MESSAGE = "You appear to be offline. Check your connection and try again."

export function getAuthErrorName(error: unknown): string {
  return error instanceof Error ? error.name : ""
}

export function getAuthErrorMessage(error: unknown, fallback: string): string {
  if (!navigator.onLine) return OFFLINE_MESSAGE
  return SHARED_MESSAGES[getAuthErrorName(error)] ?? fallback
}
