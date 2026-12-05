// The refresh failures Amplify itself treats as final: it drops the tokens, but
// says nothing about being signed out. Anything else (network, throttling, a
// service fault) leaves the session usable on a later try.
const DEAD_SESSION_ERRORS = [
  "NotAuthorizedException",
  "TokenRevokedException",
  "UserNotFoundException",
  "PasswordResetRequiredException",
  "UserNotConfirmedException",
  "RefreshTokenReuseException",
]

export const isSessionDead = (error: { name: string } | undefined) => DEAD_SESSION_ERRORS.some(name => error?.name.startsWith(name))
