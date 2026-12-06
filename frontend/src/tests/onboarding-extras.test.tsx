import { cleanup, fireEvent, screen, waitFor, within } from "@testing-library/react"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { completedOnboarding, graphqlResponse, meData, onboardingReply, profileReply } from "@/tests/onboarding-fixtures"
import renderApp from "@/tests/render-app"

// Only Amplify's auth module (Cognito) and the network are faked.
const amplify = vi.hoisted(() => ({
  fetchAuthSession: vi.fn(),
  getCurrentUser: vi.fn(),
  signOut: vi.fn(),
}))
vi.mock("aws-amplify/auth", () => amplify)

const fetchMock = vi.fn<typeof fetch>()

type Sent = { variables: Record<string, unknown>; operationName: string }

const sentSaves = () => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)) as Sent).filter(({ operationName }) => operationName !== "Me")

type Facts = NonNullable<Parameters<typeof profileReply>[1]>

const REQUIRED: Facts = {
  availability: [
    { __typename: "AvailabilityDay", day: "TUESDAY", minutes: 45 },
    { __typename: "AvailabilityDay", day: "SUNDAY", minutes: 120 },
  ],
}

const atExtras = (facts: Facts = {}) => onboardingReply("IN_PROGRESS", [], profileReply("1990-05-17", { ...REQUIRED, ...facts }))
const AT_EXTRAS = atExtras()

const NO_EXTRAS = {
  pastRace: null,
  cooperResultMetres: null,
  longRunDay: null,
  hasCrossTrainingAccess: null,
  perceivedAerobicComfort: null,
  hasHeartRateMonitor: null,
  lactateThresholdHeartRate: null,
  measuredMaxHeartRate: null,
}

type Reply = () => Promise<Response>

const answered =
  (mutation: string, onboarding: object): Reply =>
  () =>
    graphqlResponse({ data: { [mutation]: onboarding } })

const refused =
  (extensions: object, message = "Refused"): Reply =>
  () =>
    graphqlResponse({ data: null, errors: [{ message, extensions }] })

const SAVED = answered("saveExtras", AT_EXTRAS)
const FINISHED = answered("finishOnboarding", completedOnboarding())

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
const home = () => heading("Your plan is being prepared")
const press = (name: string) => fireEvent.click(screen.getByRole("button", { name }))
const field = (label: string) => screen.getByLabelText(label)
const fill = (label: string, value: string) => fireEvent.change(field(label), { target: { value } })
const options = (label: string) =>
  within(field(label))
    .getAllByRole("option")
    .map(option => option.textContent)

const RACE_DISTANCE = "Past race distance"
const RACE_TIME = "Past race time (h:mm:ss)"
const RACE_DATE = "Past race date"
const COOPER = "Cooper test result (metres)"
const LONG_RUN = "Long-run day"
const CROSS_TRAINING = "Access to cross-training"
const COMFORT = "How your usual easy run feels"
const MONITOR = "Heart-rate monitor"
const THRESHOLD = "Lactate-threshold heart rate (bpm)"
const THRESHOLD_DATE = "Date you measured your lactate-threshold heart rate"
const MAXIMUM = "Measured maximum heart rate (bpm)"
const MAXIMUM_DATE = "Date you measured your maximum heart rate"
const MONITOR_NOTE = "We recommend a heart-rate monitor, so that your training can use heart-rate zones."

/** `days` from today, on the UTC calendar the server judges dates by. */
function utcDate(days: number) {
  const date = new Date()
  date.setUTCDate(date.getUTCDate() + days)
  return date.toISOString().slice(0, 10)
}

async function openExtras(...saves: Reply[]) {
  serve(AT_EXTRAS, ...saves)
  const view = await renderApp("/onboarding")
  await heading("Optional extras")
  return view
}

const sentInOrder = (input: object) => [
  expect.objectContaining({ operationName: "SaveExtras", variables: { input } }),
  expect.objectContaining({ operationName: "FinishOnboarding" }),
]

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

describe("the Optional extras step", () => {
  it("can be skipped: Finish lands on the home that says the plan is being prepared", async () => {
    const { router } = await openExtras(SAVED, FINISHED)

    press("Finish")

    expect(await home()).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
    expect(sentSaves()).toEqual(sentInOrder(NO_EXTRAS))
  })

  it("saves every extra, then finishes", async () => {
    await openExtras(SAVED, FINISHED)

    fill(RACE_DISTANCE, "TEN_K")
    fill(RACE_TIME, "0:52:00")
    fill(RACE_DATE, utcDate(-30))
    fill(COOPER, "2400")
    fill(LONG_RUN, "SUNDAY")
    fill(CROSS_TRAINING, "no")
    fill(COMFORT, "2")
    fill(MONITOR, "yes")
    fill(THRESHOLD, "168")
    fill(THRESHOLD_DATE, utcDate(0))
    fill(MAXIMUM, "191")
    fill(MAXIMUM_DATE, "2025-04-02")
    press("Finish")

    expect(await home()).toBeInTheDocument()
    expect(sentSaves()).toEqual(
      sentInOrder({
        pastRace: { distance: "TEN_K", timeSeconds: 3120, date: utcDate(-30) },
        cooperResultMetres: 2400,
        longRunDay: "SUNDAY",
        hasCrossTrainingAccess: false,
        perceivedAerobicComfort: 2,
        hasHeartRateMonitor: true,
        lactateThresholdHeartRate: { bpm: 168, measuredOn: utcDate(0) },
        measuredMaxHeartRate: { bpm: 191, measuredOn: "2025-04-02" },
      }),
    )
  })

  it("offers the available days only as the long-run day", async () => {
    await openExtras()

    expect(options(LONG_RUN)).toEqual(["No answer", "Tuesday", "Sunday"])
  })

  it("rates the easy run from 1 to 5", async () => {
    await openExtras()

    expect(options(COMFORT)).toEqual(["No answer", "1: could chat all day", "2", "3", "4", "5: only a few words at a time"])
  })

  it("recommends a heart-rate monitor to a runner who has none, and to nobody else", async () => {
    await openExtras()
    expect(screen.queryByText(MONITOR_NOTE)).not.toBeInTheDocument()

    fill(MONITOR, "no")
    expect(screen.getByText(MONITOR_NOTE)).toBeInTheDocument()

    fill(MONITOR, "yes")
    expect(screen.queryByText(MONITOR_NOTE)).not.toBeInTheDocument()
  })

  it("asks for neither biological sex nor resting heart rate", async () => {
    await openExtras()

    expect(screen.queryByLabelText(/sex|gender|resting/i)).not.toBeInTheDocument()
  })

  it("shows the saved extras to a runner who comes back, on this device or another", async () => {
    serve(
      atExtras({
        pastRace: { __typename: "PastRace", distance: "MARATHON", timeSeconds: 14_400, date: "2025-10-12" },
        cooperResultMetres: 2400,
        longRunDay: "SUNDAY",
        hasCrossTrainingAccess: true,
        perceivedAerobicComfort: 3,
        hasHeartRateMonitor: false,
        lactateThresholdHeartRate: { __typename: "HeartRateMeasurement", bpm: 168, measuredOn: "2025-05-01" },
        measuredMaxHeartRate: { __typename: "HeartRateMeasurement", bpm: 191, measuredOn: "2025-04-02" },
      }),
    )

    const { router } = await renderApp("/dashboard")

    await heading("Optional extras")
    expect(router.state.location.pathname).toBe("/onboarding/extras")
    expect(field(RACE_DISTANCE)).toHaveValue("MARATHON")
    expect(field(RACE_TIME)).toHaveValue("4:00:00")
    expect(field(RACE_DATE)).toHaveValue("2025-10-12")
    expect(field(COOPER)).toHaveValue("2400")
    expect(field(LONG_RUN)).toHaveValue("SUNDAY")
    expect(field(CROSS_TRAINING)).toHaveValue("yes")
    expect(field(COMFORT)).toHaveValue("3")
    expect(field(MONITOR)).toHaveValue("no")
    expect(field(THRESHOLD)).toHaveValue("168")
    expect(field(THRESHOLD_DATE)).toHaveValue("2025-05-01")
    expect(field(MAXIMUM)).toHaveValue("191")
    expect(field(MAXIMUM_DATE)).toHaveValue("2025-04-02")
  })

  it.each([
    ["a short Cooper result", COOPER, { [COOPER]: "999" }, "Cooper result must be from 1000 to 5000 m."],
    ["a long Cooper result", COOPER, { [COOPER]: "5001" }, "Cooper result must be from 1000 to 5000 m."],
    ["a low heart rate", THRESHOLD, { [THRESHOLD]: "99", [THRESHOLD_DATE]: utcDate(-1) }, "Heart rate must be from 100 to 230 bpm."],
    ["a high heart rate", MAXIMUM, { [MAXIMUM]: "231", [MAXIMUM_DATE]: utcDate(-1) }, "Heart rate must be from 100 to 230 bpm."],
    ["a heart rate with no date", THRESHOLD_DATE, { [THRESHOLD]: "168" }, "Enter the date you measured it."],
    ["a date with no heart rate", MAXIMUM, { [MAXIMUM_DATE]: utcDate(-1) }, "Enter the heart rate."],
    ["a measurement still to come", MAXIMUM_DATE, { [MAXIMUM]: "190", [MAXIMUM_DATE]: utcDate(1) }, "The date must be today or earlier."],
    ["a past race with no distance", RACE_DISTANCE, { [RACE_TIME]: "0:52:00", [RACE_DATE]: utcDate(-1) }, "Choose the race distance."],
    ["a past race with no time", RACE_TIME, { [RACE_DISTANCE]: "TEN_K", [RACE_DATE]: utcDate(-1) }, "Enter your finishing time."],
    ["a past race with no date", RACE_DATE, { [RACE_DISTANCE]: "TEN_K", [RACE_TIME]: "0:52:00" }, "Enter the date of the race."],
    [
      "a past race too fast",
      RACE_TIME,
      { [RACE_DISTANCE]: "TEN_K", [RACE_TIME]: "0:25:59", [RACE_DATE]: utcDate(-1) },
      "Past race time must be from 0:26:00 to 3:00:00.",
    ],
    [
      "a past race still to come",
      RACE_DATE,
      { [RACE_DISTANCE]: "TEN_K", [RACE_TIME]: "0:52:00", [RACE_DATE]: utcDate(1) },
      "Past race date must be today or earlier.",
    ],
  ])("holds back %s, with the rule beside the field", async (_case, at, answers, message) => {
    await openExtras()

    for (const [label, value] of Object.entries(answers)) fill(label, value as string)
    press("Finish")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(screen.getAllByRole("alert")).toHaveLength(1)
    expect(field(at)).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["cooperResultMetres", COOPER],
    ["longRunDay", LONG_RUN],
    ["pastRace.timeSeconds", RACE_TIME],
    ["pastRace.date", RACE_DATE],
    ["lactateThresholdHeartRate.bpm", THRESHOLD],
    ["lactateThresholdHeartRate.measuredOn", THRESHOLD_DATE],
    ["measuredMaxHeartRate.measuredOn", MAXIMUM_DATE],
  ])("shows what the server refused of %s beside its field, and does not finish", async (name, label) => {
    const { router } = await openExtras(refused({ code: "DOMAIN_VALIDATION_ERROR", field: name }, "The server's rule"))

    press("Finish")

    expect(await screen.findByRole("alert")).toHaveTextContent("The server's rule")
    expect(field(label)).toBeInvalid()
    expect(router.state.location.pathname).toBe("/onboarding/extras")
    expect(sentSaves()).toHaveLength(1)
  })

  it("goes to the step that needs an answer when Finish finds a fact missing", async () => {
    let onboarding = AT_EXTRAS
    fetchMock.mockImplementation((_url, init) => {
      const { operationName } = JSON.parse(String(init?.body)) as Sent
      if (operationName === "Me") return graphqlResponse({ data: meData(onboarding) })
      if (operationName === "SaveExtras") return SAVED()
      // Changed meanwhile on another device.
      onboarding = onboardingReply("IN_PROGRESS", ["TARGET_TIME"])
      return refused({ code: "ONBOARDING_FACTS_MISSING" })()
    })
    const { router } = await renderApp("/onboarding")
    await heading("Optional extras")

    press("Finish")

    expect(await heading("Goal")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/goal")
    expect(screen.getByText("Some required answers are still missing.")).toBeInTheDocument()
  })

  it("stays, with the answers, when Finish fails", async () => {
    const { router } = await openExtras(SAVED, refused({ code: "INTERNAL_SERVER_ERROR" }))

    fill(COOPER, "2400")
    press("Finish")

    expect(await screen.findByText("We couldn't save your answer. Try again.")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/extras")
    expect(field(COOPER)).toHaveValue("2400")
  })

  it("does not finish for a runner who went Back while the answers were being saved", async () => {
    let answer = () => {}
    const held: Reply = () =>
      new Promise(resolve => {
        answer = () => resolve(SAVED())
      })
    const { router } = await openExtras(held)

    press("Finish")
    await waitFor(() => expect(sentSaves()).toHaveLength(1))
    press("Back")
    await heading("Goal")
    answer()
    // Long enough for the save's answer to be read, and for anything it would set off.
    await new Promise(resolve => setTimeout(resolve, 50))

    expect(sentSaves()).toEqual([expect.objectContaining({ operationName: "SaveExtras" })])
    expect(router.state.location.pathname).toBe("/onboarding/goal")
    expect(screen.queryByText("We couldn't save your answer. Try again.")).not.toBeInTheDocument()
  })

  it("goes Back to the Goal step", async () => {
    const { router } = await openExtras()

    press("Back")

    expect(await heading("Goal")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/goal")
  })
})

describe("the home of a runner who finished", () => {
  it("says the plan is being prepared, on every client of the account", async () => {
    let onboarding = AT_EXTRAS
    fetchMock.mockImplementation((_url, init) => {
      const { operationName } = JSON.parse(String(init?.body)) as Sent
      if (operationName === "Me") return graphqlResponse({ data: meData(onboarding) })
      if (operationName === "SaveExtras") return SAVED()
      onboarding = completedOnboarding()
      return FINISHED()
    })
    await renderApp("/onboarding")
    await heading("Optional extras")
    press("Finish")
    await home()
    cleanup()

    // Another client starts with nothing cached.
    const { router } = await renderApp("/onboarding/extras")

    expect(await home()).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/dashboard")
    expect(screen.queryByRole("button", { name: "Finish" })).not.toBeInTheDocument()
  })
})
