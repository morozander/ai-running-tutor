import { cleanup, fireEvent, screen } from "@testing-library/react"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { graphqlResponse, meData, onboardingReply, profileReply } from "@/tests/onboarding-fixtures"
import renderApp from "@/tests/render-app"

// Only Amplify's auth module (Cognito) and the network are faked.
const amplify = vi.hoisted(() => ({
  fetchAuthSession: vi.fn(),
  getCurrentUser: vi.fn(),
  signOut: vi.fn(),
}))
vi.mock("aws-amplify/auth", () => amplify)

const fetchMock = vi.fn<typeof fetch>()

type Sent = { operationName: string; variables: Record<string, unknown> }

const sentRequests = (): Sent[] => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)))
const sentSaves = () => sentRequests().filter(({ operationName }) => operationName !== "Me")

type Reply = () => Promise<Response>

const AT_GOAL = onboardingReply("IN_PROGRESS", ["GOAL_TRACK"])

const withGoal = (goal: Partial<ReturnType<typeof profileReply>>) => ({ ...profileReply("1990-05-17"), ...goal })

const saved =
  (goal: Partial<ReturnType<typeof profileReply>>): Reply =>
  () =>
    graphqlResponse({ data: { saveGoal: onboardingReply("IN_PROGRESS", [], withGoal(goal)) } })

const refused =
  (field: string, message: string): Reply =>
  () =>
    graphqlResponse({ data: null, errors: [{ message, extensions: { code: "DOMAIN_VALIDATION_ERROR", field } }] })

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
const choose = (name: string) => fireEvent.click(screen.getByRole("radio", { name }))
const fill = (label: string, value: string) => fireEvent.change(screen.getByLabelText(label), { target: { value } })

/** `days` from today, on the runner's own calendar. */
function localDate(days: number) {
  const date = new Date()
  date.setDate(date.getDate() + days)
  return [date.getFullYear(), String(date.getMonth() + 1).padStart(2, "0"), String(date.getDate()).padStart(2, "0")].join("-")
}

async function openGoal(...saves: Reply[]) {
  serve(AT_GOAL, ...saves)
  const view = await renderApp("/onboarding")
  await heading("Goal")
  return view
}

const savedGoal = (input: object) => [expect.objectContaining({ operationName: "SaveGoal", variables: { input } })]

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

describe("the Goal step", () => {
  it("asks for nothing more of a running habit", async () => {
    const { router } = await openGoal(saved({ goalTrack: "LONGEVITY" }))

    choose("Keep a running habit")

    expect(screen.queryByLabelText("Race distance")).not.toBeInTheDocument()
    expect(screen.queryByLabelText("Target time (h:mm:ss)")).not.toBeInTheDocument()
    expect(screen.queryByLabelText(/date/i)).not.toBeInTheDocument()

    press("Continue")

    expect(await heading("Optional extras")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/extras")
    expect(sentSaves()).toEqual(savedGoal({ goalTrack: "LONGEVITY", raceDistance: null, targetTimeSeconds: null, goalDate: null }))
  })

  it("saves a race to finish, whose date is optional", async () => {
    await openGoal(saved({ goalTrack: "FINISH_LINE", raceDistance: "HALF_MARATHON" }))

    choose("Finish a race")
    expect(screen.queryByLabelText("Target time (h:mm:ss)")).not.toBeInTheDocument()
    expect(screen.getByLabelText("Race date (optional)")).toBeInTheDocument()
    fill("Race distance", "HALF_MARATHON")
    press("Continue")

    expect(await heading("Optional extras")).toBeInTheDocument()
    expect(sentSaves()).toEqual(savedGoal({ goalTrack: "FINISH_LINE", raceDistance: "HALF_MARATHON", targetTimeSeconds: null, goalDate: null }))
  })

  it("saves a target time in seconds with its date, and Back shows the saved goal", async () => {
    const goalDate = localDate(1)
    const goal = { goalTrack: "PERFORMANCE" as const, raceDistance: "MARATHON" as const, targetTimeSeconds: 12_605, goalDate }
    await openGoal(saved(goal))

    choose("Run a target time")
    fill("Race distance", "MARATHON")
    fill("Target time (h:mm:ss)", "3:30:05")
    fill("Race or time-trial date (optional)", goalDate)
    press("Continue")

    expect(await heading("Optional extras")).toBeInTheDocument()
    expect(sentSaves()).toEqual(savedGoal(goal))

    press("Back")

    expect(await heading("Goal")).toBeInTheDocument()
    expect(screen.getByRole("radio", { name: "Run a target time" })).toBeChecked()
    expect(screen.getByLabelText("Race distance")).toHaveValue("MARATHON")
    expect(screen.getByLabelText("Target time (h:mm:ss)")).toHaveValue("3:30:05")
    expect(screen.getByLabelText("Race or time-trial date (optional)")).toHaveValue(goalDate)
  })

  it("leaves out what a changed choice no longer uses", async () => {
    await openGoal(saved({ goalTrack: "LONGEVITY" }))

    choose("Run a target time")
    fill("Race distance", "FIVE_K")
    fill("Target time (h:mm:ss)", "0:00:01")
    fill("Race or time-trial date (optional)", localDate(-1))
    choose("Keep a running habit")
    press("Continue")

    expect(await heading("Optional extras")).toBeInTheDocument()
    expect(sentSaves()).toEqual(savedGoal({ goalTrack: "LONGEVITY", raceDistance: null, targetTimeSeconds: null, goalDate: null }))
  })

  it("holds back a goal with nothing chosen", async () => {
    await openGoal()

    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Choose what you want.")
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["Finish a race", ["Choose a race distance."]],
    ["Run a target time", ["Choose a race distance.", "Enter your target time."]],
  ])("holds back '%s' without what it needs", async (choice, messages) => {
    await openGoal()

    choose(choice)
    press("Continue")

    expect((await screen.findAllByRole("alert")).map(alert => alert.textContent)).toEqual(messages)
    expect(screen.getByLabelText("Race distance")).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["FIVE_K", "0:11:59", "Target time must be from 0:12:00 to 1:30:00."],
    ["FIVE_K", "1:30:01", "Target time must be from 0:12:00 to 1:30:00."],
    ["TEN_K", "0:25:59", "Target time must be from 0:26:00 to 3:00:00."],
    ["TEN_K", "3:00:01", "Target time must be from 0:26:00 to 3:00:00."],
    ["HALF_MARATHON", "0:56:59", "Target time must be from 0:57:00 to 6:00:00."],
    ["HALF_MARATHON", "6:00:01", "Target time must be from 0:57:00 to 6:00:00."],
    ["MARATHON", "1:59:59", "Target time must be from 2:00:00 to 8:00:00."],
    ["MARATHON", "8:00:01", "Target time must be from 2:00:00 to 8:00:00."],
    ["TEN_K", "45:00", "Enter the time as h:mm:ss."],
    ["TEN_K", "0:60:00", "Enter the time as h:mm:ss."],
  ])("holds back, at %s, a target time of %s", async (distance, time, message) => {
    await openGoal()

    choose("Run a target time")
    fill("Race distance", distance)
    fill("Target time (h:mm:ss)", time)
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(screen.getByLabelText("Target time (h:mm:ss)")).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["FIVE_K", "0:12:00", 720],
    ["FIVE_K", "1:30:00", 5400],
    ["TEN_K", "0:26:00", 1560],
    ["TEN_K", "3:00:00", 10_800],
    ["HALF_MARATHON", "0:57:00", 3420],
    ["HALF_MARATHON", "6:00:00", 21_600],
    ["MARATHON", "2:00:00", 7200],
    ["MARATHON", "8:00:00", 28_800],
  ])("accepts, at %s, a target time of %s", async (distance, time, seconds) => {
    await openGoal(saved({ goalTrack: "PERFORMANCE" }))

    choose("Run a target time")
    fill("Race distance", distance)
    fill("Target time (h:mm:ss)", time)
    press("Continue")

    expect(await heading("Optional extras")).toBeInTheDocument()
    expect(sentSaves()).toEqual(savedGoal({ goalTrack: "PERFORMANCE", raceDistance: distance, targetTimeSeconds: seconds, goalDate: null }))
  })

  it.each([
    ["today", localDate(0)],
    ["a day gone by", localDate(-1)],
  ])("holds back %s as a goal date", async (_case, date) => {
    await openGoal()

    choose("Finish a race")
    fill("Race distance", "FIVE_K")
    fill("Race date (optional)", date)
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Goal date must be after today.")
    expect(screen.getByLabelText("Race date (optional)")).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["raceDistance", "Race distance"],
    ["targetTimeSeconds", "Target time (h:mm:ss)"],
    ["goalDate", "Race or time-trial date (optional)"],
  ])("shows what the server refused of %s beside its field", async (field, label) => {
    const { router } = await openGoal(refused(field, "The server's rule"))

    choose("Run a target time")
    fill("Race distance", "FIVE_K")
    fill("Target time (h:mm:ss)", "0:25:00")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("The server's rule")
    expect(screen.getByLabelText(label)).toBeInvalid()
    expect(router.state.location.pathname).toBe("/onboarding/goal")
  })
})
