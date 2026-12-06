import { cleanup, fireEvent, screen, waitFor } from "@testing-library/react"
import { Hub } from "aws-amplify/utils"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { meData } from "@/tests/onboarding-fixtures"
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

const session = (idToken: string) => ({
  tokens: { idToken: { toString: () => idToken }, accessToken: { toString: () => "access-token" } },
})

const reply = (body: object) => Promise.resolve(new Response(JSON.stringify(body), { headers: { "content-type": "application/json" } }))
const meReply = () => reply({ data: meData() })
const rejection = (code: string) => () => reply({ data: null, errors: [{ message: "Rejected", extensions: { code } }] })

const sentTokens = () => fetchMock.mock.calls.map(([, init]) => new Headers(init?.headers).get("authorization"))
const sentOperations = () => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)).operationName)

/** A failed refresh as Amplify reports it. */
function reportRefreshFailure(name: string) {
  const error = Object.assign(new Error(name), { name })
  Hub.dispatch("auth", { event: "tokenRefresh_failure", data: { error } })
  return error
}

/** The cached session is stale, and forcing a new one fails with `name`. */
function failForcedRefresh(name: string) {
  amplify.fetchAuthSession.mockImplementation(async (options?: { forceRefresh?: boolean }) => {
    if (options?.forceRefresh) throw reportRefreshFailure(name)
    return session("stale-token")
  })
}

function signedIn() {
  amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })
}

function signedOut() {
  amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
}

beforeEach(() => {
  vi.resetAllMocks()
  vi.stubGlobal("fetch", fetchMock)
  amplify.fetchAuthSession.mockResolvedValue(session("id-token"))
  amplify.signOut.mockImplementation(async () => {
    signedOut()
    Hub.dispatch("auth", { event: "signedOut" })
  })
})

afterEach(() => {
  cleanup()
  vi.unstubAllGlobals()
})

describe("the dashboard's guarded API call", () => {
  it("is sent with the id token and lets the account in", async () => {
    signedIn()
    fetchMock.mockImplementation(meReply)

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()
    expect(sentTokens()).toEqual(["Bearer id-token"])
  })

  it("refreshes the session and replays when the token expired", async () => {
    signedIn()
    amplify.fetchAuthSession.mockImplementation(async (options?: { forceRefresh?: boolean }) => {
      if (options?.forceRefresh) amplify.fetchAuthSession.mockResolvedValue(session("fresh-token"))
      return session(options?.forceRefresh ? "fresh-token" : "stale-token")
    })
    fetchMock.mockImplementationOnce(rejection("TOKEN_EXPIRED")).mockImplementation(meReply)

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()
    expect(sentTokens()).toEqual(["Bearer stale-token", "Bearer fresh-token"])
    expect(amplify.signOut).not.toHaveBeenCalled()
  })

  it.each(["TOKEN_INVALID", "TOKEN_NOT_PROVIDED"])("signs out without refreshing on %s", async code => {
    signedIn()
    fetchMock.mockImplementation(rejection(code))

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
    expect(fetchMock).toHaveBeenCalledTimes(1)
    expect(amplify.fetchAuthSession).not.toHaveBeenCalledWith({ forceRefresh: true })
  })

  it("signs out when the session can't be refreshed", async () => {
    signedIn()
    amplify.fetchAuthSession.mockImplementation(async (options?: { forceRefresh?: boolean }) => (options?.forceRefresh ? {} : session("stale-token")))
    fetchMock.mockImplementation(rejection("TOKEN_EXPIRED"))

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
    expect(fetchMock).toHaveBeenCalledTimes(1)
  })

  it.each([
    "NotAuthorizedException",
    "TokenRevokedException",
    "UserNotFoundException",
    "PasswordResetRequiredException",
    "UserNotConfirmedException",
    "RefreshTokenReuseException",
  ])("signs out when the refresh fails with %s", async name => {
    signedIn()
    failForcedRefresh(name)
    fetchMock.mockImplementation(rejection("TOKEN_EXPIRED"))

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
    expect(amplify.signOut).toHaveBeenCalled()
  })

  it("signs out when a refresh Amplify makes by itself finds the account gone", async () => {
    signedIn()
    fetchMock.mockImplementation(meReply)
    await renderApp("/dashboard")
    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()

    reportRefreshFailure("UserNotFoundException")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
  })

  it("signs out when the replay is rejected too", async () => {
    signedIn()
    fetchMock.mockImplementation(rejection("TOKEN_EXPIRED"))

    await renderApp("/dashboard")

    expect(await screen.findByRole("heading", { name: "Sign In" })).toBeInTheDocument()
    expect(fetchMock).toHaveBeenCalledTimes(2)
  })

  it.each([
    ["the API is unreachable", () => fetchMock.mockRejectedValue(new TypeError("Failed to fetch"))],
    ["the API fails for another reason", () => fetchMock.mockImplementation(rejection("INTERNAL_SERVER_ERROR"))],
    [
      "the refresh can't reach Cognito",
      () => {
        failForcedRefresh("NetworkError")
        fetchMock.mockImplementation(rejection("TOKEN_EXPIRED"))
      },
    ],
  ])("stays signed in when %s", async (_case, arrange) => {
    signedIn()
    arrange()

    await renderApp("/dashboard")

    expect(await screen.findByRole("alert")).toHaveTextContent("We couldn't load your account.")
    expect(fetchMock).toHaveBeenCalledTimes(1)
    expect(amplify.signOut).not.toHaveBeenCalled()
  })
})

describe("a signed-out visitor on the home page", () => {
  it("is not asked who they are, so nothing signs them out", async () => {
    signedOut()
    fetchMock.mockImplementation(rejection("TOKEN_NOT_PROVIDED"))

    await renderApp("/")

    expect(await screen.findByRole("heading", { name: "Home page" })).toBeInTheDocument()
    expect(fetchMock).not.toHaveBeenCalled()
    expect(amplify.signOut).not.toHaveBeenCalled()
  })
})

describe("signing in", () => {
  async function submitSignIn() {
    fireEvent.change(await screen.findByLabelText("Email"), { target: { value: "test@ai-running-tutor.local" } })
    fireEvent.change(screen.getByLabelText("Password"), { target: { value: "Test1234!" } })
    fireEvent.click(screen.getByRole("button", { name: "Sign In" }))
  }

  beforeEach(() => {
    signedOut()
    fetchMock.mockImplementation(meReply)
    amplify.signIn.mockImplementation(async () => {
      signedIn()
      Hub.dispatch("auth", { event: "signedIn" })
      return { isSignedIn: true, nextStep: { signInStep: "DONE" } }
    })
  })

  afterEach(() => {
    vi.unstubAllEnvs()
  })

  it("lands on the dashboard, leaving the flow type to Amplify (SRP)", async () => {
    await renderApp("/sign-in")
    await submitSignIn()

    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()
    expect(amplify.signIn).toHaveBeenCalledWith({ username: "test@ai-running-tutor.local", password: "Test1234!" })
  })

  it("asks the API who the account is after every sign-in, not once per page load", async () => {
    await renderApp("/sign-in")
    await submitSignIn()
    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()

    fireEvent.click(screen.getByRole("button", { name: "Log Out" }))
    await submitSignIn()

    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()
    await waitFor(() => expect(sentOperations()).toEqual(["Me", "Me"]))
  })

  it("forgets what the previous session was told once it signs out", async () => {
    await renderApp("/sign-in")
    await submitSignIn()
    expect(await screen.findByRole("heading", { name: "Your plan is being prepared" })).toBeInTheDocument()

    fireEvent.click(screen.getByRole("button", { name: "Log Out" }))
    // The next session's answer never arrives, so anything shown comes from the cache.
    fetchMock.mockImplementation(() => new Promise<Response>(() => {}))
    await submitSignIn()

    expect(await screen.findByRole("img", { name: "Loading" })).toBeInTheDocument()
    expect(screen.queryByText("id: account-1")).not.toBeInTheDocument()
  })

  it("asks the API who the account is even when sign-in lands on a page that doesn't need it", async () => {
    await renderApp("/blog")
    await screen.findByRole("button", { name: "Login" })
    expect(sentOperations()).toEqual([])

    signedIn()
    Hub.dispatch("auth", { event: "signedIn" })

    await waitFor(() => expect(sentOperations()).toEqual(["Me"]))
    expect(sentTokens()).toEqual(["Bearer id-token"])
  })

  it("uses the flow type from the env when one is set", async () => {
    vi.stubEnv("VITE_AUTH_FLOW_TYPE", "USER_PASSWORD_AUTH")
    vi.resetModules()
    const { default: renderConfiguredApp } = await import("@/tests/render-app")

    await renderConfiguredApp("/sign-in")
    await submitSignIn()

    await waitFor(() =>
      expect(amplify.signIn).toHaveBeenCalledWith({
        username: "test@ai-running-tutor.local",
        password: "Test1234!",
        options: { authFlowType: "USER_PASSWORD_AUTH" },
      }),
    )
  })
})
