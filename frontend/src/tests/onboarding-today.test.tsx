import { cleanup, fireEvent, screen, waitFor } from "@testing-library/react"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { EVERY_REQUIRED_FACT, graphqlResponse, meData, onboardingReply, profileReply } from "@/tests/onboarding-fixtures"
import renderApp from "@/tests/render-app"

// Only Amplify's auth module (Cognito), the network and the clock are faked.
const amplify = vi.hoisted(() => ({
  fetchAuthSession: vi.fn(),
  getCurrentUser: vi.fn(),
  signOut: vi.fn(),
}))
vi.mock("aws-amplify/auth", () => amplify)

const fetchMock = vi.fn<typeof fetch>()

type Sent = { operationName: string }

const sentSaves = () =>
  fetchMock.mock.calls.map(([, init]) => (JSON.parse(String(init?.body)) as Sent).operationName).filter(operationName => operationName !== "Me")

/** Tenth of March in UTC, and already the eleventh on the runner's calendar. */
const AHEAD_OF_UTC = { timeZone: "Pacific/Kiritimati", instant: "2026-03-10T23:30:00Z" }
/** Eleventh of March in UTC, and still the tenth on the runner's calendar. */
const BEHIND_UTC = { timeZone: "Pacific/Pago_Pago", instant: "2026-03-11T05:00:00Z" }

function setClock({ timeZone, instant }: typeof AHEAD_OF_UTC) {
  vi.stubEnv("TZ", timeZone)
  vi.useFakeTimers({ toFake: ["Date"] })
  vi.setSystemTime(new Date(instant))
}

const NEW_RUNNER = onboardingReply("NOT_STARTED", EVERY_REQUIRED_FACT)
const AT_GOAL = onboardingReply("IN_PROGRESS", ["GOAL_TRACK"])
const AT_EXTRAS = onboardingReply("IN_PROGRESS", [], profileReply("1990-05-17"))

async function open(onboarding: ReturnType<typeof onboardingReply>, title: string) {
  fetchMock.mockImplementation((_url, init) => {
    const { operationName } = JSON.parse(String(init?.body)) as Sent
    if (operationName === "Me") return graphqlResponse({ data: meData(onboarding) })
    // What is sent matters here, not what comes back.
    return graphqlResponse({ data: null, errors: [{ message: "Not answered", extensions: { code: "INTERNAL_SERVER_ERROR" } }] })
  })
  await renderApp("/onboarding")
  await screen.findByRole("heading", { name: title })
}

const press = (name: string) => fireEvent.click(screen.getByRole("button", { name }))
const choose = (name: string) => fireEvent.click(screen.getByRole("radio", { name }))
const fill = (label: string, value: string) => fireEvent.change(screen.getByLabelText(label), { target: { value } })

const refusedWith = async (message: string) => {
  expect(await screen.findByRole("alert")).toHaveTextContent(message)
  expect(sentSaves()).toEqual([])
}

const sent = (...operations: string[]) => waitFor(() => expect(sentSaves()).toEqual(operations))

beforeEach(() => {
  vi.resetAllMocks()
  vi.stubGlobal("fetch", fetchMock)
  amplify.getCurrentUser.mockResolvedValue({ userId: "account-1", username: "account-1" })
  amplify.fetchAuthSession.mockResolvedValue({ tokens: { idToken: { toString: () => "id-token" } } })
})

afterEach(() => {
  toast.dismiss()
  cleanup()
  vi.useRealTimers()
  vi.unstubAllEnvs()
  vi.unstubAllGlobals()
})

// The server judges every date against the UTC calendar, so the forms do too.
describe("today, for a runner away from UTC", () => {
  it("refuses a date of birth the server's calendar has not reached", async () => {
    setClock(AHEAD_OF_UTC)
    await open(NEW_RUNNER, "About you")

    fill("Date of birth", "2026-03-11")
    press("Continue")

    await refusedWith("Date of birth must be from 1900-01-01 up to today.")
  })

  it("accepts a date of birth that is today in UTC and tomorrow to the runner", async () => {
    setClock(BEHIND_UTC)
    await open(NEW_RUNNER, "About you")

    fill("Date of birth", "2026-03-11")
    press("Continue")

    await sent("SaveAboutYou")
  })

  it("accepts a goal date that is after today in UTC and today to the runner", async () => {
    setClock(AHEAD_OF_UTC)
    await open(AT_GOAL, "Goal")

    choose("Finish a race")
    fill("Race distance", "TEN_K")
    fill("Race date (optional)", "2026-03-11")
    press("Continue")

    await sent("SaveGoal")
  })

  it("refuses a goal date that is today in UTC and tomorrow to the runner", async () => {
    setClock(BEHIND_UTC)
    await open(AT_GOAL, "Goal")

    choose("Finish a race")
    fill("Race distance", "TEN_K")
    fill("Race date (optional)", "2026-03-11")
    press("Continue")

    await refusedWith("Goal date must be after today.")
  })

  it("refuses a measurement date the server's calendar has not reached", async () => {
    setClock(AHEAD_OF_UTC)
    await open(AT_EXTRAS, "Optional extras")

    fill("Measured maximum heart rate (bpm)", "190")
    fill("Date you measured your maximum heart rate", "2026-03-11")
    press("Finish")

    await refusedWith("The date must be today or earlier.")
  })

  it("accepts a past race run today in UTC, tomorrow to the runner", async () => {
    setClock(BEHIND_UTC)
    await open(AT_EXTRAS, "Optional extras")

    fill("Past race distance", "TEN_K")
    fill("Past race time (h:mm:ss)", "0:52:00")
    fill("Past race date", "2026-03-11")
    press("Finish")

    await sent("SaveExtras")
  })
})
