import { cleanup, fireEvent, screen } from "@testing-library/react"
import { Hub } from "aws-amplify/utils"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { EVERY_REQUIRED_FACT, graphqlResponse, meData, onboardingReply } from "@/tests/onboarding-fixtures"
import renderApp from "@/tests/render-app"

// Only Amplify's auth module (Cognito) and the network are faked.
const amplify = vi.hoisted(() => ({
  confirmSignUp: vi.fn(),
  fetchAuthSession: vi.fn(),
  getCurrentUser: vi.fn(),
  signIn: vi.fn(),
  signInWithRedirect: vi.fn(),
  signOut: vi.fn(),
  signUp: vi.fn(),
}))
vi.mock("aws-amplify/auth", () => amplify)

const fetchMock = vi.fn<typeof fetch>()

const signedIn = () => amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })

beforeEach(() => {
  vi.resetAllMocks()
  vi.stubGlobal("fetch", fetchMock)
  amplify.fetchAuthSession.mockResolvedValue({ tokens: { idToken: { toString: () => "id-token" } } })
})

afterEach(() => {
  cleanup()
  toast.dismiss()
  vi.unstubAllGlobals()
})

describe("signing out from the header", () => {
  beforeEach(() => {
    signedIn()
    fetchMock.mockImplementation(() => graphqlResponse({ data: meData(onboardingReply("COMPLETE", [])) }))
  })

  it("shows the button busy until the sign-out is done", async () => {
    let finish = () => {}
    amplify.signOut.mockImplementation(
      () =>
        new Promise<void>(resolve => {
          finish = () => {
            amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
            Hub.dispatch("auth", { event: "signedOut" })
            resolve()
          }
        }),
    )
    await renderApp("/dashboard")
    fireEvent.click(await screen.findByRole("button", { name: "Log Out" }))

    const busy = await screen.findByRole("button", { name: "Signing out..." })
    expect(busy).toBeDisabled()
    expect(busy).toHaveAttribute("aria-busy", "true")

    finish()
    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
  })

  it("says so, and frees the button, when the sign-out fails", async () => {
    amplify.signOut.mockRejectedValue(new Error("network"))
    await renderApp("/dashboard")
    fireEvent.click(await screen.findByRole("button", { name: "Log Out" }))

    expect(await screen.findByText("We couldn't sign you out. Try again.")).toBeInTheDocument()
    expect(await screen.findByRole("button", { name: "Log Out" })).toBeEnabled()
  })
})

describe("a session that ends without the runner asking", () => {
  it("explains a token the API rejected", async () => {
    signedIn()
    amplify.signOut.mockImplementation(async () => {
      amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
      Hub.dispatch("auth", { event: "signedOut" })
    })
    fetchMock.mockImplementation(() => graphqlResponse({ data: null, errors: [{ message: "Rejected", extensions: { code: "TOKEN_INVALID" } }] }))

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
    expect(await screen.findByText("Your session has ended. Sign in again.")).toBeInTheDocument()
  })
})

describe("Google sign-in", () => {
  it("says so when the redirect comes back failed", async () => {
    amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
    await renderApp("/sign-in")
    await screen.findByRole("heading", { name: "Sign In" })

    Hub.dispatch("auth", { event: "signInWithRedirect_failure", data: { error: new Error("denied") } })

    expect(await screen.findByText("Google sign-in failed. Try again.")).toBeInTheDocument()
  })

  it("keeps the button busy while the redirect starts, and frees it when that fails", async () => {
    amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
    let fail = (_error: Error) => {}
    amplify.signInWithRedirect.mockImplementation(
      () =>
        new Promise<void>((_resolve, reject) => {
          fail = reject
        }),
    )
    await renderApp("/sign-in")
    fireEvent.click(await screen.findByRole("button", { name: "Continue with Google" }))

    const busy = await screen.findByRole("button", { name: "Redirecting..." })
    expect(busy).toBeDisabled()

    fail(new Error("denied"))
    expect(await screen.findByRole("button", { name: "Continue with Google" })).toBeEnabled()
    expect(await screen.findByText("Google sign-in failed. Try again.")).toBeInTheDocument()
  })
})

describe("saving an onboarding step", () => {
  it("shows the button busy while the request runs", async () => {
    signedIn()
    let answer = () => {}
    fetchMock.mockImplementation((_url, init) => {
      const { operationName } = JSON.parse(String(init?.body)) as { operationName: string }
      if (operationName === "Me") return graphqlResponse({ data: meData(onboardingReply("NOT_STARTED", EVERY_REQUIRED_FACT)) })
      return new Promise<Response>(resolve => {
        answer = () =>
          resolve(new Response(JSON.stringify({ data: null, errors: [{ message: "Refused" }] }), { headers: { "content-type": "application/json" } }))
      })
    })
    await renderApp("/dashboard")
    fireEvent.change(await screen.findByLabelText("Date of birth"), { target: { value: "1990-05-17" } })
    fireEvent.click(screen.getByRole("button", { name: "Continue" }))

    const busy = await screen.findByRole("button", { name: "Saving..." })
    expect(busy).toBeDisabled()
    expect(busy).toHaveAttribute("aria-busy", "true")

    answer()
    expect(await screen.findByRole("button", { name: "Continue" })).toBeEnabled()
  })
})
