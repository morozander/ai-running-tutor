import {
  confirmSignUp as amplifyConfirmSignUp,
  resendSignUpCode as amplifyResendSignUpCode,
  signIn as amplifySignIn,
  signOut as amplifySignOut,
  signUp as amplifySignUp,
  fetchAuthSession,
  getCurrentUser,
  signInWithRedirect,
} from "aws-amplify/auth"
import { Hub } from "aws-amplify/utils"
import { createContext, type ReactNode, useCallback, useEffect, useRef, useState } from "react"
import { toast } from "sonner"

import { isSessionDead } from "@/context/auth-provider/is-session-dead"
import { notifySessionEnded } from "@/context/auth-provider/session-ended"
import { env } from "@/shared/config/env"

type AuthUser = {
  userId: string
  username: string
}

type Credentials = {
  email: string
  password: string
}

type ConfirmSignUpInput = {
  code: string
  email: string
}

type AuthResult = {
  /** The account exists, but its email isn't confirmed yet. */
  isConfirmationRequired: boolean
}

type AuthContextValue = {
  user: AuthUser | undefined
  isLoading: boolean
  isAuthenticated: boolean
  signIn: (credentials: Credentials) => Promise<AuthResult>
  signUp: (credentials: Credentials) => Promise<AuthResult>
  confirmSignUp: (input: ConfirmSignUpInput) => Promise<void>
  resendSignUpCode: (email: string) => Promise<void>
  signOut: () => Promise<void>
  getAccessToken: () => Promise<string | undefined>
  signInWithGoogle: () => Promise<void>
}

const stub = (): never => {
  throw new Error("You forgot to wrap your component in <AuthProvider>.")
}

export const AuthContext = createContext<AuthContextValue>({
  user: undefined,
  isLoading: true,
  isAuthenticated: false,
  signIn: stub,
  signUp: stub,
  confirmSignUp: stub,
  resendSignUpCode: stub,
  signOut: stub,
  getAccessToken: stub,
  signInWithGoogle: stub,
})

function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<AuthUser>()
  const [isLoading, setIsLoading] = useState(true)
  const didInitialise = useRef(false)

  const checkUser = useCallback(async () => {
    try {
      const currentUser = await getCurrentUser()
      setUser({ username: currentUser.username, userId: currentUser.userId })
    } catch {
      setUser(undefined)
    } finally {
      setIsLoading(false)
    }
  }, [])

  useEffect(() => {
    if (didInitialise.current) {
      return
    }
    didInitialise.current = true
    checkUser()
  }, [checkUser])

  useEffect(() => {
    const unsubscribe = Hub.listen("auth", ({ payload }) => {
      switch (payload.event) {
        case "signedIn":
          checkUser()
          break
        case "signedOut":
          setUser(undefined)
          break
        case "tokenRefresh_failure":
          // Signing out ends in "signedOut", handled above.
          if (isSessionDead(payload.data?.error)) {
            notifySessionEnded()
            void amplifySignOut()
          }
          break
        case "signInWithRedirect_failure":
          // The callback page then moves on to sign-in; this says why.
          toast.error("Google sign-in failed. Try again.", { id: "google-sign-in" })
          break
      }
    })

    return unsubscribe
  }, [checkUser])

  const signIn = async ({ email, password }: Credentials): Promise<AuthResult> => {
    const authFlowType = env.VITE_AUTH_FLOW_TYPE
    const { isSignedIn, nextStep } = await amplifySignIn({ username: email, password, ...(authFlowType ? { options: { authFlowType } } : {}) })

    if (nextStep.signInStep === "CONFIRM_SIGN_UP") return { isConfirmationRequired: true }
    if (!isSignedIn) throw new Error(`Unsupported sign-in step: ${nextStep.signInStep}`)

    // The caller's submit stays pending until the app knows it's signed in.
    await checkUser()
    return { isConfirmationRequired: false }
  }

  const signInWithGoogle = async () => {
    await signInWithRedirect({ provider: "Google" })
  }

  const signUp = async ({ email, password }: Credentials): Promise<AuthResult> => {
    const { isSignUpComplete } = await amplifySignUp({ username: email, password, options: { userAttributes: { email } } })
    return { isConfirmationRequired: !isSignUpComplete }
  }

  const confirmSignUp = async ({ email, code }: ConfirmSignUpInput) => {
    await amplifyConfirmSignUp({ username: email, confirmationCode: code })
  }

  const resendSignUpCode = async (email: string) => {
    await amplifyResendSignUpCode({ username: email })
  }

  const signOut = async () => {
    await amplifySignOut()
    setUser(undefined)
  }

  const getAccessToken = async (): Promise<string | undefined> => {
    const session = await fetchAuthSession()
    return session.tokens?.accessToken?.toString()
  }

  return (
    <AuthContext.Provider
      value={{
        user,
        isLoading,
        isAuthenticated: !!user,
        signIn,
        signUp,
        confirmSignUp,
        resendSignUpCode,
        signOut,
        getAccessToken,
        signInWithGoogle,
      }}
    >
      {children}
    </AuthContext.Provider>
  )
}

export default AuthProvider
