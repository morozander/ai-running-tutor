import { cleanup, fireEvent, screen, within } from "@testing-library/react"
import { toast } from "sonner"
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest"

import { graphqlResponse, healthReply, meData, onboardingReply, profileReply } from "@/tests/onboarding-fixtures"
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
type Reply = () => Promise<Response>

const sentSaves = () => fetchMock.mock.calls.map(([, init]) => JSON.parse(String(init?.body)) as Sent).filter(({ operationName }) => operationName !== "Me")

const AT_HEALTH = onboardingReply("IN_PROGRESS", ["INJURY_HISTORY", "CURRENT_PAIN", "GOAL_TRACK"])
const atGoal = (...health: Parameters<typeof healthReply>) => onboardingReply("IN_PROGRESS", ["GOAL_TRACK"], profileReply("1990-05-17", healthReply(...health)))
const SHARP = onboardingReply("SHARP_PAIN", ["GOAL_TRACK"], profileReply("1990-05-17", healthReply("SHARP", "Left Achilles")))

const answered =
  (data: object): Reply =>
  () =>
    graphqlResponse({ data })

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
const choose = (name: string) => fireEvent.click(screen.getByRole("radio", { name }))
const nameInjury = (position: number, value: string) => fireEvent.change(screen.getByLabelText(`Injury ${position}`), { target: { value } })

async function openHealth(...saves: Reply[]) {
  serve(AT_HEALTH, ...saves)
  const view = await renderApp("/onboarding/health")
  await heading("Health")
  return view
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

describe("the Health step", () => {
  it("takes no past injuries in one tap, saves, and moves on", async () => {
    const { router } = await openHealth(answered({ saveHealth: atGoal("NONE") }))

    choose("No past injuries")
    choose("No pain")
    press("Continue")

    expect(await heading("Goal")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/goal")
    expect(sentSaves()).toEqual([
      expect.objectContaining({ operationName: "SaveHealth", variables: { input: { noPastInjuries: true, injuries: [], currentPain: "NONE" } } }),
    ])
  })

  it("takes several injuries in the runner's own words, trimmed, and lets a niggle continue", async () => {
    await openHealth(answered({ saveHealth: atGoal("NIGGLE", "Left Achilles", "Shin splints") }))

    choose("I have had an injury")
    nameInjury(1, "  Left Achilles ")
    press("Add another injury")
    nameInjury(2, "typo")
    press("Add another injury")
    nameInjury(3, "Shin splints")
    press("Remove injury 2")
    choose("A niggle")
    press("Continue")

    expect(await heading("Goal")).toBeInTheDocument()
    expect(sentSaves()[0].variables).toEqual({ input: { noPastInjuries: false, injuries: ["Left Achilles", "Shin splints"], currentPain: "NIGGLE" } })
  })

  it("asks for both answers, assuming neither", async () => {
    await openHealth()

    press("Continue")

    expect(await screen.findByText("Say whether you have had an injury.")).toBeInTheDocument()
    expect(screen.getByText("Say whether you have pain now.")).toBeInTheDocument()
    expect(sentSaves()).toEqual([])
  })

  it.each([
    ["a blank name", "   ", "Enter the injury, or remove it."],
    ["a name over 100 characters", "a".repeat(101), "Use at most 100 characters."],
  ])("holds back %s, with the rule beside the field", async (_case, value, message) => {
    await openHealth()

    choose("I have had an injury")
    nameInjury(1, value)
    choose("No pain")
    press("Continue")

    expect(await screen.findByRole("alert")).toHaveTextContent(message)
    expect(screen.getByLabelText("Injury 1")).toBeInvalid()
    expect(sentSaves()).toEqual([])
  })

  it("offers no more than 10 injuries", async () => {
    await openHealth()

    choose("I have had an injury")
    for (let added = 1; added < 10; added++) press("Add another injury")

    expect(screen.getByLabelText("Injury 10")).toBeInTheDocument()
    expect(screen.queryByRole("button", { name: "Add another injury" })).not.toBeInTheDocument()
  })

  it("shows what the server refused beside the injuries", async () => {
    await openHealth(refused({ code: "DOMAIN_VALIDATION_ERROR", field: "injuries" }, "At most 10 injuries can be named"))

    choose("I have had an injury")
    nameInjury(1, "Shin splints")
    choose("No pain")
    press("Continue")

    const injuries = screen.getByRole("group", { name: "Past injuries" })
    expect(await within(injuries).findByRole("alert")).toHaveTextContent("At most 10 injuries can be named")
  })

  it("shows the saved answers when the runner comes back to it", async () => {
    serve(atGoal("NIGGLE", "Left Achilles"))

    await renderApp("/onboarding/health")
    await heading("Health")

    expect(screen.getByRole("radio", { name: "I have had an injury" })).toBeChecked()
    expect(screen.getByLabelText("Injury 1")).toHaveValue("Left Achilles")
    expect(screen.getByRole("radio", { name: "A niggle" })).toBeChecked()
  })

  it("replaces the wizard with the stop message as soon as sharp pain is saved", async () => {
    const { router } = await openHealth(answered({ saveHealth: SHARP }))

    choose("No past injuries")
    choose("Sharp pain")
    press("Continue")

    expect(await heading("Stop running and see a clinician")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/stop")
  })
})

describe("the stop message", () => {
  it.each(["/dashboard", "/onboarding", "/onboarding/health"])("comes back to a runner who returns to %s", async path => {
    serve(SHARP)

    const { router } = await renderApp(path)

    expect(await heading("Stop running and see a clinician")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/stop")
  })

  it("offers only to say the pain has stopped", async () => {
    serve(SHARP)

    await renderApp("/onboarding")
    await heading("Stop running and see a clinician")

    const message = within(screen.getByRole("region", { name: "Stop running and see a clinician" }))
    expect(message.getAllByRole("button").map(button => button.textContent)).toEqual(["My pain has stopped"])
    expect(message.queryByRole("link")).not.toBeInTheDocument()
    expect(message.queryByRole("textbox")).not.toBeInTheDocument()
    // Nothing the runner told about the injury is read back as a cause.
    expect(screen.queryByText(/Achilles/)).not.toBeInTheDocument()
  })

  it.each([
    [["GOAL_TRACK"], "Goal", "/onboarding/goal"],
    [["AVAILABILITY", "GOAL_TRACK"], "Availability", "/onboarding/availability"],
    [[], "Optional extras", "/onboarding/extras"],
  ] as const)("continues, with %j missing, at %s once the pain has stopped", async (missing, title, path) => {
    const stopped = onboardingReply("IN_PROGRESS", [...missing], profileReply("1990-05-17", healthReply("NONE", "Left Achilles")))
    serve(SHARP, answered({ reportPainStopped: stopped }))
    const { router } = await renderApp("/onboarding")
    await heading("Stop running and see a clinician")

    press("My pain has stopped")

    expect(await heading(title)).toBeInTheDocument()
    expect(router.state.location.pathname).toBe(path)
    expect(sentSaves().map(({ operationName }) => operationName)).toEqual(["ReportPainStopped"])
  })

  it("stays, and says so, when the report cannot be saved", async () => {
    serve(SHARP, refused({ code: "INTERNAL_SERVER_ERROR" }, "raw server text"))
    const { router } = await renderApp("/onboarding")
    await heading("Stop running and see a clinician")

    press("My pain has stopped")

    expect(await screen.findByText("We couldn't save your answer. Try again.")).toBeInTheDocument()
    expect(router.state.location.pathname).toBe("/onboarding/stop")
    expect(screen.getByRole("button", { name: "My pain has stopped" })).toBeEnabled()
  })
})
