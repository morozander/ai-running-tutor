import { cleanup, fireEvent, screen, waitFor } from "@testing-library/react"
import { Hub } from "aws-amplify/utils"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import type { MissingFact } from "@/graphql/generated/graphql"
import { completedOnboarding, EVERY_REQUIRED_FACT, graphqlResponse, healthReply, meData, onboardingReply, profileReply } from "@/tests/onboarding-fixtures"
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

type Sent = { variables: Record<string, unknown>; operationName: string }

const sentRequests = (): Sent[] => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)))
const sentSaves = () => sentRequests().filter(({ operationName }) => operationName !== "Me")

const AFTER_ABOUT_YOU = EVERY_REQUIRED_FACT.filter(fact => fact !== "DATE_OF_BIRTH")
const NEW_RUNNER = onboardingReply("NOT_STARTED", EVERY_REQUIRED_FACT)
const ABOUT_YOU_SAVED = onboardingReply("IN_PROGRESS", AFTER_ABOUT_YOU)
const MINOR = onboardingReply("UNDER_18", AFTER_ABOUT_YOU, profileReply("2015-03-04"))

type Reply = () => Promise<Response>

const saved =
  (onboarding: object): Reply =>
  () =>
    graphqlResponse({ data: { saveAboutYou: onboarding } })

const refused =
  (extensions: object, message = "Refused"): Reply =>
  () =>
    graphqlResponse({ data: null, errors: [{ message, extensions }] })

/** An API that says `onboarding` of the signed-in account, and answers each save in turn. */
function serve(onboarding: ReturnType<typeof onboardingReply>, ...saves: Reply[]) {
  fetchMock.mockImplementation((_url, init) => {
    const { operationName } = JSON.parse(String(init?.body)) as Sent
    if (operationName === "Me") return graphqlResponse({ data: meData(onboarding) })
    const next = saves.shift()
    if (!next) throw new Error(`Unexpected ${operationName}`)
    return next()
  })
}

const heading = (name: string) => screen.findByRole("heading", { name })
const press = (name: string) => fireEvent.click(screen.getByRole("button", { name }))
const dateOfBirthField = () => screen.getByLabelText("Date of birth")
const typeDateOfBirth = (value: string) => fireEvent.change(dateOfBirthField(), { target: { value } })

/** `days` from today, on the UTC calendar the server judges dates by. */
function utcDate(days: number) {
  const date = new Date()
  date.setUTCDate(date.getUTCDate() + days)
  return date.toISOString().slice(0, 10)
}

beforeEach(() => {
  vi.resetAllMocks()
  vi.stubGlobal("fetch", fetchMock)
  amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })
  amplify.fetchAuthSession.mockResolvedValue({ tokens: { idToken: { toString: () => "id-token" } } })
})

afterEach(() => {
  toast.dismiss()
  cleanup()
  vi.unstubAllGlobals()
})

describe("the onboarding gate", () => {
  it.each([
    "/dashboard",
    "/form?step=2",
    "/pdf",
    "/onboarding",
    "/onboarding/under-18",
    "/onboarding/stop",
  ])("sends a new runner from %s to the first step", async path => {
    serve(NEW_RUNNER)

    const { router } = await renderApp(path)

    expect(await heading("About you")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/about-you")
  })

  it.each(["/", "/blog", "/blog/first-post", "/403", "/404"])("sends a new runner from the public page %s to onboarding too", async path => {
    serve(NEW_RUNNER)

    const { router } = await renderApp(path)

    expect(await heading("About you")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/about-you")
  })

  it.each([
    ["/", "Home page"],
    ["/blog", "Blog page"],
    ["/blog/first-post", "Post page"],
    ["/403", "403"],
    ["/404", "404"],
  ])("leaves a runner who finished on the public page %s", async (path, title) => {
    serve(completedOnboarding())

    const { router } = await renderApp(path)

    expect(await heading(title)).toBeInTheDocument()
    expect(router.state.location.pathname).toBe(path)
  })

  it.each([
    ["/", "Home page"],
    ["/blog", "Blog page"],
    ["/blog/first-post", "Post page"],
    ["/403", "403"],
    ["/404", "404"],
  ])("shows %s to a signed-out visitor without asking who they are", async (path, title) => {
    amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))

    const { router } = await renderApp(path)

    expect(await heading(title)).toBeInTheDocument()
    expect(router.state.location.pathname).toBe(path)
    expect(fetchMock).not.toHaveBeenCalled()
  })

  it("takes a runner who has just signed in to onboarding", async () => {
    serve(NEW_RUNNER)
    amplify.getCurrentUser.mockRejectedValue(new Error("not signed in"))
    amplify.signIn.mockImplementation(async () => {
      amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })
      Hub.dispatch("auth", { event: "signedIn" })
      return { isSignedIn: true, nextStep: { signInStep: "DONE" } }
    })
    const { router } = await renderApp("/sign-in")

    fireEvent.change(await screen.findByLabelText("Email"), { target: { value: "runner@example.test" } })
    fireEvent.change(screen.getByLabelText("Password"), { target: { value: "Passw0rdx" } })
    press("Sign In")

    expect(await heading("About you")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/about-you")
  })

  it.each([
    "/onboarding",
    "/onboarding/about-you",
    "/onboarding/extras",
    "/onboarding/under-18",
    "/onboarding/stop",
  ])("sends a runner who finished from %s to the home", async path => {
    serve(completedOnboarding())

    const { router } = await renderApp(path)

    expect(await heading("Your plan is being prepared")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
  })

  it("leaves a runner who finished where they asked to be", async () => {
    serve(completedOnboarding())

    const { router } = await renderApp("/form")

    expect(await screen.findByTestId("form")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/form")
  })

  it("shows nothing guarded until it can ask, and asks again on request", async () => {
    fetchMock.mockRejectedValueOnce(new TypeError("Failed to fetch")).mockImplementation(() => graphqlResponse({ data: meData() }))

    await renderApp("/form")

    expect(await screen.findByRole("alert")).toHaveTextContent("We couldn't load your account.")
    expect(screen.queryByTestId("form")).not.toBeInTheDocument()

    press("Try again")

    expect(await screen.findByTestId("form")).toBeInTheDocument()
  })

  it.each([
    ["/", "Home page"],
    ["/blog", "Blog page"],
    ["/blog/first-post", "Post page"],
    ["/403", "403"],
    ["/404", "404"],
  ])("still shows the public page %s when it cannot ask who the runner is", async (path, title) => {
    fetchMock.mockRejectedValue(new TypeError("Failed to fetch"))

    const { router } = await renderApp(path)

    expect(await heading(title)).toBeInTheDocument()
    expect(router.state.location.pathname).toBe(path)
    expect(screen.queryByText("We couldn't load your account.")).not.toBeInTheDocument()
  })

  it("sends a runner with sharp pain to the stop message, not the wizard", async () => {
    serve(onboardingReply("SHARP_PAIN", ["GOAL_TRACK"]))

    const { router } = await renderApp("/onboarding/goal")

    expect(await heading("Stop running and see a clinician")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/stop")
    expect(screen.queryByText(/Step \d of 6/)).not.toBeInTheDocument()
  })
})

describe("the wizard", () => {
  it.each<[MissingFact[], string, string, string]>([
    [EVERY_REQUIRED_FACT, "/onboarding/about-you", "About you", "Step 1 of 6"],
    [["WEEKLY_VOLUME", "GOAL_TRACK"], "/onboarding/running-now", "Your running now", "Step 2 of 6"],
    [["LONGEST_EASY_TIME"], "/onboarding/running-now", "Your running now", "Step 2 of 6"],
    [["AVAILABILITY"], "/onboarding/availability", "Availability", "Step 3 of 6"],
    [["CURRENT_PAIN"], "/onboarding/health", "Health", "Step 4 of 6"],
    [["TARGET_TIME"], "/onboarding/goal", "Goal", "Step 5 of 6"],
    [[], "/onboarding/extras", "Optional extras", "Step 6 of 6"],
  ])("opens, with %j missing, at %s", async (missing, path, title, position) => {
    serve(onboardingReply("IN_PROGRESS", missing))

    const { router } = await renderApp("/onboarding")

    expect(await heading(title)).toBeInTheDocument()
    expect(router.state.location.pathname).toBe(path)
    expect(screen.getByText(position, { exact: false })).toBeInTheDocument()
  })

  it("says how many steps remain, and offers no Back on the first", async () => {
    serve(NEW_RUNNER)

    await renderApp("/onboarding")

    expect(await screen.findByText("Step 1 of 6, 5 to go")).toBeInTheDocument()
    expect(screen.queryByRole("button", { name: "Back" })).not.toBeInTheDocument()
  })

  it("does not skip past the first step that needs an answer", async () => {
    serve(ABOUT_YOU_SAVED)

    const { router } = await renderApp("/onboarding/goal")

    expect(await heading("Your running now")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/running-now")
  })

  const ANSWERED = onboardingReply(
    "IN_PROGRESS",
    [],
    profileReply("1990-05-17", {
      distanceUnit: "KILOMETRES",
      weeklyDistanceMetres: 30000,
      longestEasyMinutes: 60,
      availability: [{ __typename: "AvailabilityDay", day: "TUESDAY", minutes: 30 }],
      goalTrack: "LONGEVITY",
      ...healthReply("NONE"),
    }),
  )

  it.each([
    ["running-now", "SaveRunningNow", "saveRunningNow", "About you"],
    ["availability", "SaveAvailability", "saveAvailability", "Your running now"],
    ["health", "SaveHealth", "saveHealth", "Availability"],
    ["goal", "SaveGoal", "saveGoal", "Health"],
  ])("leaves a runner who went Back from %s during the save where they went", async (step, operation, field, previous) => {
    let answer = () => {}
    serve(
      ANSWERED,
      () =>
        new Promise(resolve => {
          answer = () => resolve(graphqlResponse({ data: { [field]: ANSWERED } }))
        }),
    )
    const { router } = await renderApp(`/onboarding/${step}`)

    fireEvent.click(await screen.findByRole("button", { name: "Continue" }))
    await waitFor(() => expect(sentSaves()).toEqual([expect.objectContaining({ operationName: operation })]))
    press("Back")
    await heading(previous)
    const wentTo = router.state.location.pathname
    answer()
    // Long enough for the save's answer to be read, and for anything it would set off.
    await new Promise(resolve => setTimeout(resolve, 50))

    expect(router.state.location.pathname).toBe(wentTo)
  })

  it("saves About you on Continue and moves on, and Back returns to the saved answer", async () => {
    serve(NEW_RUNNER, saved(ABOUT_YOU_SAVED))
    const { router } = await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth("1990-05-17")
    press("Continue")

    expect(await heading("Your running now")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/running-now")
    expect(sentSaves()).toEqual([expect.objectContaining({ operationName: "SaveAboutYou", variables: { input: { dateOfBirth: "1990-05-17" } } })])

    press("Back")

    expect(await heading("About you")).toBeInTheDocument()
    expect(dateOfBirthField()).toHaveValue("1990-05-17")
  })

  it.each([
    ["nothing", "", "Enter your date of birth."],
    ["a date before 1900", "1899-12-31", "Date of birth must be from 1900-01-01 up to today."],
    ["a date after today", utcDate(1), "Date of birth must be from 1900-01-01 up to today."],
  ])("holds back %s, with the rule beside the field", async (_case, value, message) => {
    serve(NEW_RUNNER)
    await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth(value)
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(dateOfBirthField()).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["1900-01-01", "1900-01-01"],
    ["today", utcDate(0)],
  ])("accepts %s as a date of birth", async (_case, value) => {
    serve(NEW_RUNNER, saved(ABOUT_YOU_SAVED))
    await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth(value)
    press("Continue")

    expect(await heading("Your running now")).toBeInTheDocument()
  })

  it("shows what the server refused beside the field it names", async () => {
    serve(NEW_RUNNER, refused({ code: "DOMAIN_VALIDATION_ERROR", field: "dateOfBirth" }, "Date of birth must be from 1900-01-01 up to today"))
    const { router } = await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth("1990-05-17")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Date of birth must be from 1900-01-01 up to today")
    expect(dateOfBirthField()).toBeInvalid()
    expect(router.state.location.pathname).toBe("/onboarding/about-you")
  })

  it("says so, and keeps the answer, when the save fails for another reason", async () => {
    serve(NEW_RUNNER, refused({ code: "INTERNAL_SERVER_ERROR" }, "raw server text"))
    await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth("1990-05-17")
    press("Continue")

    expect(await screen.findByText("We couldn't save your answer. Try again.")).toBeInTheDocument()
    expect(screen.queryByText("raw server text")).not.toBeInTheDocument()
    expect(dateOfBirthField()).toHaveValue("1990-05-17")
  })

  it("catches up when the server says onboarding is already complete", async () => {
    let onboarding = NEW_RUNNER
    fetchMock.mockImplementation((_url, init) => {
      const { operationName } = JSON.parse(String(init?.body)) as Sent
      if (operationName === "Me") return graphqlResponse({ data: meData(onboarding) })
      // Finished meanwhile on another device.
      onboarding = completedOnboarding()
      return refused({ code: "ONBOARDING_COMPLETE" })()
    })
    const { router } = await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth("1990-05-17")
    press("Continue")

    expect(await heading("Your plan is being prepared")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
    expect(screen.getByText("Onboarding is already complete.")).toBeInTheDocument()
  })
})

describe("a runner under 18", () => {
  async function expectUnder18Screen() {
    expect(await heading("No plan is offered under 18")).toBeInTheDocument()
    expect(screen.queryByText(/Step \d of 6/)).not.toBeInTheDocument()
    expect(screen.queryByRole("button", { name: "Back" })).not.toBeInTheDocument()
    expect(screen.queryByRole("button", { name: "Continue" })).not.toBeInTheDocument()
  }

  it("is told so as soon as the date of birth is saved", async () => {
    serve(NEW_RUNNER, saved(MINOR))
    const { router } = await renderApp("/onboarding")
    await heading("About you")

    typeDateOfBirth("2015-03-04")
    press("Continue")

    await expectUnder18Screen()
    expect(router.state.location.pathname).toBe("/onboarding/under-18")
  })

  it.each(["/dashboard", "/onboarding", "/onboarding/about-you", "/onboarding/running-now"])("is sent from %s to that screen", async path => {
    serve(MINOR)

    const { router } = await renderApp(path)

    await expectUnder18Screen()
    expect(router.state.location.pathname).toBe("/onboarding/under-18")
  })

  it("can correct the date of birth, and goes on with onboarding", async () => {
    serve(MINOR, saved(ABOUT_YOU_SAVED))
    const { router } = await renderApp("/onboarding")
    await expectUnder18Screen()
    expect(dateOfBirthField()).toHaveValue("2015-03-04")

    typeDateOfBirth("1990-05-17")
    press("Correct date of birth")

    expect(await heading("Your running now")).toBeInTheDocument()
    await waitFor(() => expect(router.state.location.pathname).toBe("/onboarding/running-now"))
  })
})
