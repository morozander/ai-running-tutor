import { cleanup, fireEvent, screen, waitFor } from "@testing-library/react"
import { Hub } from "aws-amplify/utils"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import renderApp from "@/tests/render-app"

// Only Amplify's auth module (Cognito) and the network are faked.
const amplify = vi.hoisted(() => ({
  confirmSignUp: vi.fn(),
  fetchAuthSession: vi.fn(),
  getCurrentUser: vi.fn(),
  resendSignUpCode: vi.fn(),
  signIn: vi.fn(),
  signInWithRedirect: vi.fn(),
  signOut: vi.fn(),
  signUp: vi.fn(),
}))
vi.mock("aws-amplify/auth", () => amplify)

const fetchMock = vi.fn<typeof fetch>()

const EMAIL = "runner@example.test"
const PASSWORD = "Passw0rdx"

const meReply = () =>
  Promise.resolve(new Response(JSON.stringify({ data: { me: { __typename: "User", id: "account-1" } } }), { headers: { "content-type": "application/json" } }))
const sentOperations = () => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)).operationName)

function signedIn() {
  amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })
}

function signedOut() {
  amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
}

const RAW_TEXT = /raw .* text from Cognito/

/** An error as Amplify throws it: told apart by name, worded for developers. */
function cognitoError(name: string) {
  const error = new Error(`raw ${name} text from Cognito`)
  error.name = name
  return error
}

async function completeSignIn() {
  signedIn()
  Hub.dispatch("auth", { event: "signedIn" })
  return { isSignedIn: true, nextStep: { signInStep: "DONE" } }
}

function type(label: string, value: string) {
  fireEvent.change(screen.getByLabelText(label), { target: { value } })
}

const press = (name: string) => fireEvent.click(screen.getByRole("button", { name }))

const heading = (name: string) => screen.findByRole("heading", { name })

async function submitSignIn(email = EMAIL, password = PASSWORD) {
  await heading("Sign In")
  type("Email", email)
  type("Password", password)
  press("Sign In")
}

async function submitSignUp(email = EMAIL, password = PASSWORD) {
  await heading("Sign Up")
  type("Email", email)
  type("Password", password)
  press("Sign Up")
}

async function submitCode(code: string) {
  await heading("Confirm your email")
  type("Confirmation code", code)
  press("Confirm")
}

beforeEach(() => {
  vi.resetAllMocks()
  vi.stubGlobal("fetch", fetchMock)
  fetchMock.mockImplementation(meReply)
  signedOut()
  amplify.fetchAuthSession.mockResolvedValue({ tokens: { idToken: { toString: () => "id-token" } } })
  amplify.signIn.mockImplementation(completeSignIn)
  amplify.signUp.mockResolvedValue({ isSignUpComplete: false, nextStep: { signUpStep: "CONFIRM_SIGN_UP" } })
  amplify.confirmSignUp.mockResolvedValue({ isSignUpComplete: true, nextStep: { signUpStep: "DONE" } })
  amplify.resendSignUpCode.mockResolvedValue({})
  amplify.signOut.mockImplementation(async () => {
    signedOut()
    Hub.dispatch("auth", { event: "signedOut" })
  })
})

afterEach(() => {
  toast.dismiss()
  cleanup()
  vi.unstubAllGlobals()
})

describe("guarded and guest pages", () => {
  it("sends a signed-out visitor to sign-in and brings them back afterwards", async () => {
    const { router } = await renderApp("/form?step=2")
    expect(await heading("Sign In")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/sign-in")

    await submitSignIn()

    expect(await screen.findByTestId("form")).toBeInTheDocument()
    expect(router.state.location.pathname + router.state.location.search).toBe("/form?step=2")
  })

  it("lands on the dashboard when no page was asked for", async () => {
    const { router } = await renderApp("/sign-in")

    await submitSignIn()

    expect(await heading("Dashboard page")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
  })

  it("remembers the asked-for page while moving between sign-in and sign-up", async () => {
    await renderApp("/form")
    await heading("Sign In")
    fireEvent.click(screen.getByRole("link", { name: "Sign Up" }))
    await heading("Sign Up")
    fireEvent.click(screen.getByRole("link", { name: "Sign In" }))

    await submitSignIn()

    expect(await screen.findByTestId("form")).toBeInTheDocument()
  })

  it.each(["/sign-in", "/sign-up"])("sends a signed-in visitor of %s to the dashboard", async path => {
    signedIn()

    const { router } = await renderApp(path)

    expect(await heading("Dashboard page")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
  })

  it("has no /login route anymore", async () => {
    await renderApp("/login")

    expect(await screen.findByText(/unexpected|error|not found/i)).toBeInTheDocument()
    expect(screen.queryByRole("heading", { name: "Sign In" })).not.toBeInTheDocument()
  })
})

describe("creating an account", () => {
  it("asks for email and password only, with the fields marked for password managers", async () => {
    await renderApp("/sign-up")
    await heading("Sign Up")

    expect(screen.queryByLabelText(/username|confirm password/i)).not.toBeInTheDocument()
    expect(screen.getByLabelText("Email")).toHaveAttribute("autocomplete", "email")
    expect(screen.getByLabelText("Password")).toHaveAttribute("autocomplete", "new-password")
    expect(screen.getByLabelText("Password")).toHaveAccessibleDescription("At least 8 characters, with an uppercase letter, a lowercase letter and a number.")
  })

  it.each([
    ["Sh0rtab", "Use at least 8 characters."],
    ["lowercase1", "Add an uppercase letter."],
    ["UPPERCASE1", "Add a lowercase letter."],
    ["NoNumbers", "Add a number."],
  ])("rejects the password %s next to the field", async (password, message) => {
    await renderApp("/sign-up")

    await submitSignUp(EMAIL, password)

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(screen.getByLabelText("Password")).toBeInvalid()
    expect(amplify.signUp).not.toHaveBeenCalled()
  })

  it("holds field errors back until submit, then clears them while typing", async () => {
    await renderApp("/sign-up")
    await heading("Sign Up")
    type("Email", "not-an-email")
    expect(screen.queryByRole("alert")).not.toBeInTheDocument()

    press("Sign Up")
    expect(await screen.findByText("Enter a valid email address.")).toBeInTheDocument()

    type("Email", EMAIL)
    await waitFor(() => expect(screen.queryByText("Enter a valid email address.")).not.toBeInTheDocument())
  })

  it("accepts a password without a symbol, confirms the emailed code and signs the person in", async () => {
    await renderApp("/sign-up")

    await submitSignUp()
    await heading("Confirm your email")
    expect(screen.getByText(EMAIL)).toBeInTheDocument()
    expect(screen.queryByLabelText("Email")).not.toBeInTheDocument()
    expect(screen.getByLabelText("Confirmation code")).toHaveAttribute("autocomplete", "one-time-code")
    await submitCode("123456")

    expect(await heading("Dashboard page")).toBeInTheDocument()
    expect(amplify.signUp).toHaveBeenCalledWith({ username: EMAIL, password: PASSWORD, options: { userAttributes: { email: EMAIL } } })
    expect(amplify.confirmSignUp).toHaveBeenCalledWith({ username: EMAIL, confirmationCode: "123456" })
    expect(amplify.signIn).toHaveBeenCalledWith({ username: EMAIL, password: PASSWORD })
    await waitFor(() => expect(sentOperations()).toContain("Me"))
  })

  it("returns to the guarded page after sign-up", async () => {
    await renderApp("/form")
    await heading("Sign In")
    fireEvent.click(screen.getByRole("link", { name: "Sign Up" }))

    await submitSignUp()
    await submitCode("123456")

    expect(await screen.findByTestId("form")).toBeInTheDocument()
  })

  it("signs in straight away when the pool needs no confirmation", async () => {
    amplify.signUp.mockResolvedValue({ isSignUpComplete: true, nextStep: { signUpStep: "DONE" } })
    await renderApp("/sign-up")

    await submitSignUp()

    expect(await heading("Dashboard page")).toBeInTheDocument()
  })

  it("hints at sign-in when the email already has an account", async () => {
    amplify.signUp.mockRejectedValue(cognitoError("UsernameExistsException"))
    await renderApp("/sign-up")

    await submitSignUp()

    expect(await screen.findByRole("alert")).toHaveTextContent("An account with this email already exists. Sign in instead.")
    expect(screen.getByRole("link", { name: "Sign In" })).toBeInTheDocument()
    expect(screen.queryByText(RAW_TEXT)).not.toBeInTheDocument()
  })

  it("shows the password rule when the pool rejects the password", async () => {
    amplify.signUp.mockRejectedValue(cognitoError("InvalidPasswordException"))
    await renderApp("/sign-up")

    await submitSignUp()

    expect(await screen.findByRole("alert")).toHaveTextContent("This password doesn't meet the rules.")
  })

  it("shows its own words for any other failure", async () => {
    amplify.signUp.mockRejectedValue(cognitoError("InternalErrorException"))
    await renderApp("/sign-up")

    await submitSignUp()

    expect(await screen.findByText("We couldn't create your account. Try again.")).toBeInTheDocument()
    expect(screen.queryByText(RAW_TEXT)).not.toBeInTheDocument()
  })

  it("shows progress and ignores a second submit while the first is running", async () => {
    amplify.signUp.mockReturnValue(new Promise(() => {}))
    await renderApp("/sign-up")

    await submitSignUp()

    const button = await screen.findByRole("button", { name: "Creating account..." })
    expect(button).toBeDisabled()
    fireEvent.click(button)
    expect(amplify.signUp).toHaveBeenCalledTimes(1)
  })
})

describe("confirming the email", () => {
  async function reachConfirmStep() {
    const app = await renderApp("/sign-up")
    await submitSignUp()
    await heading("Confirm your email")
    return app
  }

  it.each([
    ["CodeMismatchException", "That code isn't right. Check it or request a new one."],
    ["ExpiredCodeException", "That code has expired. Request a new one."],
  ])("explains a %s next to the code", async (name, message) => {
    amplify.confirmSignUp.mockRejectedValue(cognitoError(name))
    await reachConfirmStep()

    await submitCode("000000")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(screen.getByLabelText("Confirmation code")).toBeInvalid()
    expect(amplify.signIn).not.toHaveBeenCalled()
  })

  it("asks for the code when it's left empty", async () => {
    await reachConfirmStep()

    press("Confirm")

    expect(await screen.findByRole("alert")).toHaveTextContent("Enter the code from your email.")
    expect(amplify.confirmSignUp).not.toHaveBeenCalled()
  })

  it("sends a new code on request", async () => {
    await reachConfirmStep()

    press("Send a new code")

    expect(await screen.findByText(`We sent a new code to ${EMAIL}.`)).toBeInTheDocument()
    expect(amplify.resendSignUpCode).toHaveBeenCalledWith({ username: EMAIL })
  })

  it("says so when a new code can't be sent", async () => {
    amplify.resendSignUpCode.mockRejectedValue(cognitoError("LimitExceededException"))
    await reachConfirmStep()

    press("Send a new code")

    expect(await screen.findByText("Too many attempts. Wait a few minutes and try again.")).toBeInTheDocument()
    expect(screen.queryByText(RAW_TEXT)).not.toBeInTheDocument()
  })

  it("can start over with a different email", async () => {
    await reachConfirmStep()

    press("Use a different email")

    expect(await heading("Sign Up")).toBeInTheDocument()
  })

  it("falls back to sign-in when the account is confirmed but signing in fails", async () => {
    amplify.signIn.mockRejectedValue(cognitoError("InternalErrorException"))
    const { router } = await reachConfirmStep()

    await submitCode("123456")

    expect(await screen.findByText("Your account is ready. Sign in to continue.")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/sign-in")
  })
})

describe("signing in with email", () => {
  it.each(["NotAuthorizedException", "UserNotFoundException", "InvalidPasswordException"])("shows the one bad-credentials message on %s", async name => {
    amplify.signIn.mockRejectedValue(cognitoError(name))
    await renderApp("/sign-in")

    await submitSignIn()

    expect(await screen.findByText("Email or password is wrong.")).toBeInTheDocument()
    expect(screen.queryByText(RAW_TEXT)).not.toBeInTheDocument()
  })

  it("takes an unconfirmed account to the confirm step, then signs in", async () => {
    amplify.signIn.mockResolvedValueOnce({ isSignedIn: false, nextStep: { signInStep: "CONFIRM_SIGN_UP" } })
    const { router } = await renderApp("/form")

    await submitSignIn()

    await heading("Confirm your email")
    expect(router.state.location.pathname).toBe("/sign-up")
    expect(screen.getByText(EMAIL)).toBeInTheDocument()
    press("Send a new code")
    await waitFor(() => expect(amplify.resendSignUpCode).toHaveBeenCalledWith({ username: EMAIL }))

    await submitCode("123456")

    expect(await screen.findByTestId("form")).toBeInTheDocument()
  })
})
