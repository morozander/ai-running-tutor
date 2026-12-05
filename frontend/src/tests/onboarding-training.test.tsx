import { cleanup, fireEvent, screen } from "@testing-library/react"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import type { MissingFact } from "@/graphql/generated/graphql"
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

const sentSaves = () => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)) as Sent).filter(({ operationName }) => operationName !== "Me")

const BEFORE_RUNNING_NOW: MissingFact[] = ["WEEKLY_VOLUME", "LONGEST_EASY_TIME", "AVAILABILITY", "INJURY_HISTORY"]
const BEFORE_AVAILABILITY: MissingFact[] = ["AVAILABILITY", "INJURY_HISTORY"]

type Facts = NonNullable<Parameters<typeof profileReply>[1]>

const RUNNING_NOW: Facts = { distanceUnit: "KILOMETRES", weeklyDistanceMetres: 30000, longestEasyMinutes: 60 }

const afterRunningNow = (facts: Facts = {}) => onboardingReply("IN_PROGRESS", BEFORE_AVAILABILITY, profileReply("1990-05-17", { ...RUNNING_NOW, ...facts }))

const AFTER_AVAILABILITY = onboardingReply(
  "IN_PROGRESS",
  ["INJURY_HISTORY"],
  profileReply("1990-05-17", {
    ...RUNNING_NOW,
    availability: [
      { __typename: "AvailabilityDay", day: "TUESDAY", minutes: 45 },
      { __typename: "AvailabilityDay", day: "SUNDAY", minutes: 120 },
    ],
  }),
)

type Reply = () => Promise<Response>

const saved =
  (mutation: string, onboarding: object): Reply =>
  () =>
    graphqlResponse({ data: { [mutation]: onboarding } })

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
const field = (label: string) => screen.getByLabelText(label)
const type = (label: string, value: string) => fireEvent.change(field(label), { target: { value } })
const choose = (label: string) => fireEvent.click(field(label))
/** The weekly volume field, whose label follows the measure and the unit chosen. */
const typeVolume = (value: string) => fireEvent.change(screen.getByLabelText(/^Weekly (distance|time) \(/), { target: { value } })

const LONGEST = "Longest continuous easy time (minutes)"
const limit = (day: string) => `${day} time limit (minutes)`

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

describe("Your running now", () => {
  async function open(...saves: Reply[]) {
    serve(onboardingReply("IN_PROGRESS", BEFORE_RUNNING_NOW), ...saves)
    const view = await renderApp("/onboarding")
    await heading("Your running now")
    return view
  }

  it("saves a weekly distance in metres with the unit, moves on, and Back shows the saved answer", async () => {
    const { router } = await open(saved("saveRunningNow", afterRunningNow()))

    type("Weekly distance (km)", "30")
    type(LONGEST, "60")
    press("Continue")

    expect(await heading("Availability")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/availability")
    expect(sentSaves()).toEqual([
      expect.objectContaining({
        operationName: "SaveRunningNow",
        variables: { input: { distanceUnit: "KILOMETRES", weeklyDistanceMetres: 30000, longestEasyMinutes: 60 } },
      }),
    ])

    press("Back")

    expect(await heading("Your running now")).toBeInTheDocument()
    expect(field("Weekly distance (km)")).toHaveValue("30")
    expect(field(LONGEST)).toHaveValue("60")
  })

  it("sends miles as metres, and shows them as miles again", async () => {
    await open(saved("saveRunningNow", afterRunningNow({ distanceUnit: "MILES", weeklyDistanceMetres: 16093 })))

    choose("Miles")
    type("Weekly distance (miles)", "10")
    type(LONGEST, "60")
    press("Continue")

    await heading("Availability")
    expect(sentSaves()[0].variables).toEqual({ input: { distanceUnit: "MILES", weeklyDistanceMetres: 16093, longestEasyMinutes: 60 } })

    press("Back")
    await heading("Your running now")

    expect(field("Miles")).toBeChecked()
    expect(field("Weekly distance (miles)")).toHaveValue("10")
  })

  it("saves a weekly time instead of a distance, and zero for a runner who does not run yet", async () => {
    await open(saved("saveRunningNow", afterRunningNow({ weeklyDistanceMetres: null, weeklyMinutes: 0, longestEasyMinutes: 0 })))

    choose("Time")
    type("Weekly time (minutes)", "0")
    type(LONGEST, "0")
    press("Continue")

    await heading("Availability")
    expect(sentSaves()[0].variables).toEqual({ input: { distanceUnit: "KILOMETRES", weeklyMinutes: 0, longestEasyMinutes: 0 } })

    press("Back")
    await heading("Your running now")

    expect(field("Time")).toBeChecked()
    expect(field("Weekly time (minutes)")).toHaveValue("0")
  })

  it.each<[string, string[], string, string, string]>([
    ["no weekly running", [], "", "30", "Enter your weekly running. Zero is fine."],
    ["a negative distance", [], "-1", "30", "Weekly distance must be from 0 to 300 km."],
    ["more than 300 km", [], "300.01", "30", "Weekly distance must be from 0 to 300 km."],
    ["more than 300 km in miles", ["Miles"], "186.42", "30", "Weekly distance must be from 0 to 186.41 miles (300 km)."],
    ["more than 1500 minutes", ["Time"], "1501", "30", "Weekly time must be a whole number of minutes from 0 to 1500."],
    ["no longest easy time", [], "30", "", "Enter your longest continuous easy time. Zero is fine."],
    ["more than 300 minutes at once", [], "30", "301", "Longest easy time must be a whole number of minutes from 0 to 300."],
    ["part of a minute", [], "30", "30.5", "Longest easy time must be a whole number of minutes from 0 to 300."],
    ["a longest time over the weekly time", ["Time"], "60", "61", "Longest easy time cannot be more than your weekly time."],
  ])("holds back %s, with the rule beside the field", async (_case, choices, volume, longest, message) => {
    await open()

    for (const choice of choices) choose(choice)
    typeVolume(volume)
    type(LONGEST, longest)
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(sentSaves()).toEqual([])
  })

  it.each<[string, string[], string]>([
    ["km", [], "300"],
    ["miles", ["Miles"], "186.41"],
    ["minutes", ["Time"], "1500"],
  ])("accepts the most %s, with the longest easy time at 300", async (_case, choices, volume) => {
    await open(saved("saveRunningNow", afterRunningNow()))

    for (const choice of choices) choose(choice)
    typeVolume(volume)
    type(LONGEST, "300")
    press("Continue")

    expect(await heading("Availability")).toBeInTheDocument()
  })

  it.each([
    ["weeklyDistanceMetres", "Weekly distance (km)"],
    ["longestEasyMinutes", LONGEST],
  ])("shows what the server refused for %s beside its field", async (name, label) => {
    await open(refused(name, "Refused by the server"))

    type("Weekly distance (km)", "30")
    type(LONGEST, "60")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Refused by the server")
    expect(field(label)).toBeInvalid()
  })
})

describe("Availability", () => {
  async function open(...saves: Reply[]) {
    serve(afterRunningNow(), ...saves)
    const view = await renderApp("/onboarding")
    await heading("Availability")
    return view
  }

  it("saves the chosen days with their limits, moves on, and Back shows the saved answer", async () => {
    const { router } = await open(saved("saveAvailability", AFTER_AVAILABILITY))

    choose("Sunday")
    choose("Tuesday")
    type(limit("Tuesday"), "45")
    type(limit("Sunday"), "120")
    press("Continue")

    expect(await heading("Health")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/health")
    expect(sentSaves()).toEqual([
      expect.objectContaining({
        operationName: "SaveAvailability",
        variables: {
          input: {
            days: [
              { day: "TUESDAY", minutes: 45 },
              { day: "SUNDAY", minutes: 120 },
            ],
          },
        },
      }),
    ])

    press("Back")
    await heading("Availability")

    expect(field("Tuesday")).toBeChecked()
    expect(field("Monday")).not.toBeChecked()
    expect(field(limit("Sunday"))).toHaveValue("120")
    expect(screen.queryByLabelText(limit("Monday"))).not.toBeInTheDocument()
  })

  it("asks for at least one day", async () => {
    await open()

    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Pick at least one day you can train.")
    expect(sentSaves()).toEqual([])
  })

  it.each(["", "9", "301", "30.5"])("holds back a time limit of '%s', beside that day", async value => {
    await open()

    choose("Monday")
    type(limit("Monday"), value)
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Give a whole number of minutes from 10 to 300.")
    expect(field(limit("Monday"))).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it.each(["10", "300"])("accepts a time limit of %s", async value => {
    await open(saved("saveAvailability", AFTER_AVAILABILITY))

    choose("Monday")
    type(limit("Monday"), value)
    press("Continue")

    expect(await heading("Health")).toBeInTheDocument()
  })

  it("shows what the server refused beside the day it names by its place", async () => {
    await open(refused("days.1.minutes", "Refused by the server"))

    choose("Monday")
    choose("Friday")
    type(limit("Monday"), "30")
    type(limit("Friday"), "40")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Refused by the server")
    expect(field(limit("Friday"))).toBeInvalid()
    expect(field(limit("Monday"))).toBeValid()
  })

  it("shows what the server refused about the days as a whole beside them", async () => {
    await open(refused("days", "Refused by the server"))

    choose("Monday")
    type(limit("Monday"), "30")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent("Refused by the server")
    expect(screen.queryByText("We couldn't save your answer. Try again.")).not.toBeInTheDocument()
  })
})
