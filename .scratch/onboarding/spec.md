# Spec: Onboarding and the runner profile

**Status:** ready-for-agent

Tickets: [issues/](issues/) (8 vertical slices: 01–05 web, 06–08 mobile).

Ticket: [running-tutor 01: Onboarding gate and profile](../running-tutor/issues/01-onboarding-gate-and-profile.md). The decisions are recorded there. Product rules: [Running Tutor first version](../running-tutor-spec/spec.md), [What onboarding must know before the first plan](../running-tutor-spec/issues/10-onboarding-minimum.md), and [How heart-rate zones and a lactate-threshold test enter the plan](../running-tutor-spec/issues/12-heart-rate-zones.md). Decisions: [ADR 0001](../../docs/adr/0001-create-user-on-first-use.md), [ADR 0002](../../docs/adr/0002-heart-rate-zones-from-reported-anchor.md). Vocabulary: [GLOSSARY.md](../../GLOSSARY.md).

## Problem Statement

A runner who has just created an account has nowhere to tell the coach who they are. The product knows only their email. It does not know their age, what they can run now, which days they can train and for how long, their injury history, their current pain, or what they want: to finish a race, to run a target time, or to keep a running habit.

Without those facts the coach would have to guess, and the product promises never to invent a value. Nothing stops a minor, or a runner in sharp pain, from going further. The phone and the desktop show a signed-in runner the same empty home, so there is no single place where onboarding happens and no way to finish on the desktop what was started on the phone.

## Solution

After signing in for the first time, the runner is taken into onboarding and cannot reach anything else until it is complete. Onboarding is a wizard of six steps, one topic each:

1. About you
2. Your running now
3. Availability
4. Health
5. Goal
6. Optional extras

Each step is saved to the server as soon as the runner continues. The runner can stop at any time and pick up where they left off on either surface. The server works out which required facts are still missing, and onboarding is complete only when none are missing and the runner presses Finish on the extras step. They then land on a placeholder home that says their plan is being prepared.

A runner under 18 is stopped after the first step with "no plan is offered under 18" and can only correct their date of birth. A runner who reports sharp pain sees the stop message instead of the wizard: stop running and see a clinician. They continue only when they report that the pain has stopped.

The product never asks for biological sex or resting heart rate.

## User Stories

1. As a runner who has just created an account, I want to be taken straight into onboarding, so that I know what to do next.
2. As a runner whose onboarding is not complete, I want every page and screen to send me back to onboarding, so that I cannot reach a part of the product that needs facts I have not given.
3. As a runner whose onboarding is complete, I want onboarding never to appear again, so that I am not asked twice.
4. As a runner, I want onboarding split into short steps with one topic each, so that it does not feel like one long form.
5. As a runner, I want to see which step I am on and how many remain, so that I know how long it will take.
6. As a runner, I want each step saved when I continue, so that I do not lose what I typed if I close the app.
7. As a runner who started onboarding on my phone, I want to finish it on my desktop, so that I can use whichever device is at hand.
8. As a returning runner, I want onboarding to open at the first step that still needs an answer, so that I do not repeat steps I finished.
9. As a runner who gave every required fact but has not pressed Finish, I want onboarding to open at the extras step, so that I can see the optional questions before finishing.
10. As a runner, I want to go back to any earlier step and change my answer before I press Finish, so that I can fix a mistake.
11. As a runner, I want a changed answer to be saved and checked again, so that the coach works from what I said last.
12. As a runner, I want to give my date of birth once, so that my age stays right for as long as I train.
13. As a runner under 18, I want to be told that no plan is offered under 18, so that I understand why I cannot continue.
14. As a runner who mistyped my date of birth, I want to correct it from the under-18 screen, so that a typo does not lock me out.
15. As a runner under 18, I want no further step to open, on either device, so that a minor is not coached by an adult-oriented product.
16. As a runner, I want to choose km or miles, so that I can answer in the unit I think in.
17. As a runner, I want to give my weekly running as either a distance or minutes, so that I can answer however I track it.
18. As a runner who does not run yet, I want to give zero weekly running and zero continuous minutes, so that I am not turned away for starting from nothing.
19. As a runner, I want to give my longest continuous easy time in minutes, so that the first week starts from what I can do now.
20. As a runner, I want to be stopped when my longest continuous time is more than my weekly minutes, so that I do not save two answers that contradict each other.
21. As a runner, I want to pick the days I can train, so that sessions land only on those days.
22. As a runner, I want a separate time limit for each training day, so that a short weekday and a long weekend day are both respected.
23. As a runner, I want to be told I must pick at least one day, so that I know a plan needs one.
24. As a runner, I want each day's time limit to be between 10 and 300 minutes, so that the answers are ones a plan can use.
25. As a runner without past injuries, I want to say so in one tap, so that I am not asked to describe nothing.
26. As a runner with a past injury, I want to name it in my own words, so that I do not have to find it on a list.
27. As a runner with more than one past injury, I want to name each one, so that none is forgotten.
28. As a runner, I want to say whether I have pain now: none, a niggle, or sharp pain, so that the coach knows how I am today.
29. As a runner with a niggle, I want to continue onboarding, so that a niggle does not stop me getting a plan.
30. As a runner with sharp pain, I want to see the stop message at once (stop running and see a clinician), so that I am not pushed further.
31. As a runner with sharp pain, I do not want to be told a cause, given exercises, or cleared to run, so that I do not mistake the product for a clinician.
32. As a runner shown the stop message, I want to say my pain has stopped, so that I can continue when it has.
33. As a runner whose pain has stopped, I want to continue at the Goal step, so that I do not redo the steps before it.
34. As a runner reopening the app while the stop message applies, I want to see the stop message again, so that the warning is not lost by closing the app.
35. As a runner, I want to choose what I want from three options (finish a race, run a target time, keep a running habit), so that the coach knows my goal track.
36. As a runner who wants to finish a race, I want to pick 5K, 10K, half marathon, or marathon, so that the coach knows the distance.
37. As a runner who wants to finish a race, I want to add a race date if I have one, so that the arc can run toward it.
38. As a runner who wants a target time, I want to give a distance and a time in h:mm:ss, so that the coach knows what I am aiming at.
39. As a runner who wants a target time, I want to add a race date or a time-trial date if I have one, so that the arc has an anchor.
40. As a runner who wants a running habit, I want to give nothing more, so that I am not pushed toward a race.
41. As a runner, I want a goal date in the past to be refused, so that the arc never points at a day that has gone.
42. As a runner, I want an implausible target time for the distance to be refused, so that a typo does not become my goal.
43. As a runner who changes my goal, I want answers that no longer apply to be cleared, so that a habit goal does not keep an old target time.
44. As a runner, I want the extras step to be skippable, so that I can finish without it.
45. As a runner, I want to add a past race (distance, time, and date), so that the coach can use a real result.
46. As a runner, I want to add a Cooper result in metres, so that I can share a field test I have done.
47. As a runner, I want to name a long-run day from my training days, so that the longest session lands where I want it.
48. As a runner, I want to be stopped from naming a long-run day I cannot train on, so that the answer can be used.
49. As a runner who removes a day from my availability, I want a long-run day on that day to be cleared, so that my answers never contradict each other.
50. As a runner, I want to say whether I have access to cross-training, so that the coach knows.
51. As a runner, I want to rate how my usual easy run feels from 1 (could chat all day) to 5 (only a few words at a time), so that the coach knows my perceived aerobic comfort.
52. As a runner, I want to say whether I have a heart-rate monitor, so that the coach knows whether zones are of use to me.
53. As a runner without a heart-rate monitor, I want a short note recommending one, so that I know the plan can use one.
54. As a runner who knows my lactate-threshold heart rate, I want to give it with the date I measured it, so that zones can come from it later.
55. As a runner who knows my measured maximum heart rate, I want to give it with the date I measured it, so that zones can come from it when I have no threshold figure.
56. As a runner, I want a heart-rate figure outside 100–230 bpm, or a measurement date in the future, to be refused, so that a typo is not stored.
57. As a runner, I do not want to be asked my biological sex or my resting heart rate, so that onboarding asks only what the plan needs.
58. As a runner, I want to press Finish only when nothing required is missing, so that I am never told I am done when I am not.
59. As a runner who pressed Finish, I want to land on a home that says my plan is being prepared, so that I know the product has what it needs.
60. As a runner, I want the same rules on the phone and the desktop, so that an answer is never accepted by one and refused by the other.
61. As a runner, I want a refused answer to tell me which field is wrong and why, next to that field, so that I can fix it.
62. As a runner, I want the server to refuse any answer outside the limits, even from an old or altered app, so that a stored fact is always one the plan can use.
63. As a runner, I want my date of birth, injuries, and pain kept out of logs and error reports, so that my health data does not leak.
64. As a runner, I want only my own account to read or change my runner profile, so that no one else sees my health data.

## Implementation Decisions

**Modules.** Following the vertical-slice rules:

- A new read-only domain module owns the runner profile.
- A new feature module owns every onboarding mutation and the onboarding state shown to clients.
- The user domain module is not changed, apart from the relation the profile needs.

**The runner profile.** An entity holds one runner profile per account, keyed by the account's id. It is a rich domain model: each step is a method on the entity that normalises and checks its input against the limits, raising a domain validation error that names the field. The profile is created on the first step the runner saves, never on sign-in, so an account with no profile is "not started".

**Stored facts.**

- **About you:** date of birth. Age is computed from it on each request, against the current date.
- **Running now:**
  - a display unit (km or miles)
  - weekly volume as exactly one of metres or minutes
  - the longest continuous easy time in minutes
- **Availability:** a set of days, each with a time limit in minutes. Each weekday appears at most once.
- **Health:**
  - Injury history: "not given", "none", or a list of free-text names. "None" is an explicit answer, never the same as an empty field.
  - Current pain: none, niggle, or sharp.
- **Goal:**
  - the goal track: finish-line, performance, or longevity
  - a race distance: 5K, 10K, half marathon, or marathon
  - a target time in seconds
  - a goal date
- **Extras:**
  - a past race (distance, time in seconds, date)
  - a Cooper result in metres
  - a long-run day
  - cross-training access (yes or no)
  - perceived aerobic comfort (1–5)
  - whether the runner has a heart-rate monitor
  - a lactate-threshold heart rate with its measurement date
  - a measured maximum heart rate with its measurement date
- **Finish:** the time the runner pressed Finish.

The facts are stored as columns and embedded values. The availability, injury, and past-race values are embedded rather than separate tables. A new migration adds the table.

**Limits enforced by the entity.** The clients check the same limits.

- Date of birth: from 1900-01-01 up to today.
- Availability: at least one day, each with 10 to 300 minutes.
- Weekly volume: 0 to 300 km (stored in metres), or 0 to 1500 minutes.
- Longest continuous easy time: 0 to 300 minutes. When weekly volume is in minutes, it cannot be more than that figure.
- Injury names: non-empty after trimming, at most 100 characters, at most 10 injuries.
- Goal date: after today.
- Target time and past race time, by distance:

  | Distance | Fastest | Slowest |
  |---|---|---|
  | 5K | 0:12:00 | 1:30:00 |
  | 10K | 0:26:00 | 3:00:00 |
  | Half marathon | 0:57:00 | 6:00:00 |
  | Marathon | 2:00:00 | 8:00:00 |

- Past race date: today or earlier.
- Cooper result: 1000 to 5000 m.
- Long-run day: one of the available days.
- Perceived aerobic comfort: 1 to 5.
- Heart-rate figures: 100 to 230 bpm, measured today or earlier.

The time bounds, the Cooper bounds, and the injury caps were not part of the grilling. They are this spec's reading of "plausible", and can be changed without changing anything else.

**Replacing a step.** Saving a step replaces all of that step's facts, so saving twice gives the same result as saving once.

- Saving a goal clears every goal field the chosen track does not use. For example, choosing longevity clears the distance, the target time, and the date.
- Saving availability clears a long-run day that is no longer an available day.

**Missing facts and onboarding state.** The entity computes two values.

The list of missing required facts:

- date of birth
- weekly volume
- longest continuous easy time
- availability
- injury history
- current pain
- goal track
- race distance, when the track is finish-line or performance
- target time, when the track is performance

The onboarding state, taking the first that applies:

1. **Not started:** there is no profile.
2. **Under 18:** the date of birth is present and the runner is under 18 today.
3. **Sharp pain:** current pain is sharp.
4. **Complete:** nothing is missing and Finish has been pressed.
5. **In progress:** otherwise.

**Server-side step rules.**

- While the state is under 18, only the About you step can be saved.
- While the state is sharp pain, only the Health step and "my pain has stopped" can be saved. "My pain has stopped" sets current pain to none.
- Finish is refused while any required fact is missing, or the state is under 18 or sharp pain.
- Once onboarding is complete, the step mutations are refused. Changing the profile afterwards belongs to running-tutor ticket 10.

Each refusal is a business-rule error with a stable code that the clients map to a message.

**GraphQL contract.**

- `me` gains an `onboarding` field, resolved by the feature module. It carries:
  - the state
  - the missing facts
  - the runner profile, nullable while not started
- There is one mutation per step: about you, running now, availability, health, goal, and extras. Each takes that step's whole input and returns the onboarding field.
- There is one mutation for "my pain has stopped" and one for Finish.
- Every operation is guarded by the existing auth guard and acts only on the caller's own profile. No input carries an account id.
- Enums are exposed for:
  - state
  - missing fact
  - goal track
  - race distance
  - current pain
  - weekday
  - distance unit
- Clients get their types from codegen. None are hand-written.

**Step order and resume.** The wizard order is fixed:

1. About you
2. Running now
3. Availability
4. Health
5. Goal
6. Extras

Both clients open the first step that has a missing fact. When nothing is missing, they open Extras. The server decides what is missing; the clients only map missing facts to steps.

**Web.**

- A new onboarding feature provides the wizard, one route per step, the under-18 screen, and the stop screen.
- An onboarding gate sits inside the existing auth guard. It reads `me { onboarding }` and does two things:
  - It sends any signed-in route other than onboarding to the right onboarding screen while the state is not complete.
  - It sends the onboarding routes to the home once the state is complete.
- The placeholder home replaces the current dashboard content for a runner whose onboarding is complete.
- Forms follow the project's form rules: React Hook Form with Zod schemas that mirror the server limits.
- Server field errors appear next to the field they name.

**Mobile.**

- A new onboarding feature provides the same screens.
- The go_router redirect gains the same gate, driven by the onboarding state from the `me` query, in addition to the existing signed-in check.
- Validators mirror the same limits.
- Saving uses ferry mutations generated from the shared schema.

**Copy.**

- The stop message names no cause, gives no exercises, and gives no clearance to run.
- The under-18 message says no plan is offered under 18 and offers only a way to correct the date of birth.
- The note recommending a monitor is one sentence.

**Privacy.** Health and date-of-birth values never appear in logs, traces, or error messages. Validation errors name the field and the rule, not the value.

**Delivery.** There are two slices:

1. Backend and web.
2. Mobile, against the same schema.

Both are under running-tutor ticket 01.

## Testing Decisions

- **Good tests** drive each surface from its outermost seam and assert only what a caller can observe: GraphQL responses and error codes, stored rows, and rendered screens and routes. They never assert internal calls, entity methods, or private state. There is one seam per surface, the same ones the auth spec uses.
- **Backend seam: a GraphQL HTTP request against the whole application,** backed by the test Postgres, with id tokens signed in the test. Prior art: the `me` and authentication end-to-end tests and their support helpers. Cases:
  - `me` reports "not started" with every required fact missing for a new account.
  - Each step saves, and saving it again replaces it.
  - The missing facts shrink as steps are saved.
  - A second client, signed in as the same account, sees the same state and profile.
  - Every limit is enforced, and each refusal names the field. That includes the minutes rule for the longest easy time, the long-run day being one of the available days, past goal dates, the time bounds by distance, and the heart-rate bounds.
  - Finish-line requires a distance, performance requires a distance and a time, and longevity requires neither. Changing the track clears goal fields the new track does not use.
  - A date of birth under 18 gives the under-18 state, and every later step is refused. Correcting the date of birth leaves that state.
  - Sharp pain gives the sharp-pain state, and only Health or "my pain has stopped" is accepted. "My pain has stopped" returns the runner to in progress.
  - A niggle does not block.
  - Finish is refused while a fact is missing. After Finish the state is complete and step mutations are refused.
  - One account can never read or change another account's profile.
  - No operation accepts biological sex or resting heart rate. The schema has no such field.
- **Web seam: the real router plus the auth provider,** rendered with Vitest and Testing Library. Only the auth module and `fetch` are faked, and `fetch` serves GraphQL replies. Prior art: the account and authentication tests. Cases:
  - A signed-in runner who has not finished onboarding is sent from any route to the right onboarding step. A runner who has finished is sent from the onboarding routes to the home.
  - The wizard opens at the first step with a missing fact. Once nothing is missing, it opens at Extras.
  - Continue saves the step and moves on, Back returns to an earlier step, and Extras can be skipped.
  - Client-side limits block submission with the message beside the field, and server field errors appear the same way.
  - The under-18 screen offers only correcting the date of birth.
  - The stop screen shows the stop message, and "my pain has stopped" continues at the Goal step.
  - Finish lands on the placeholder home.
- **Mobile seam: the whole app widget,** with only the auth repository and the HTTP client faked. Prior art: the app widget test. Cases: the same as web.
- **Not tested separately:** entity methods and Zod schemas are covered through these seams. A unit test is added only when a seam test cannot reach a case cheaply, for example the date-of-birth boundary on the 18th birthday, using a fixed clock.

## Out of Scope

- Generating any plan, microcycle, or workout. The placeholder home stands in until running-tutor ticket 02.
- Changing the runner profile after onboarding is complete, including changing the goal track (running-tutor ticket 10).
- The session type that aggravates an injury (running-tutor ticket 05).
- Heart-rate zones, the lactate-threshold test session, and any use of the heart-rate figures beyond storing them (running-tutor ticket 11).
- The free microcycle and the subscription gate (running-tutor ticket 09).
- Collecting biological sex, resting heart rate, a name, or any health fact beyond injury history and current pain.
- Importing data from a watch, Strava, or Nike Run Club.
- Languages other than the product's current one, and reminders to finish onboarding.

## Further Notes

- A confirmed account that never signs in has no user row (ADR 0001), so it has no runner profile either. Onboarding starts the first time `me` is called.
- The age check uses the date at request time. A runner who turns 18 while stopped can continue without changing anything.
- Copy for the stop message, the under-18 message, and the note recommending a monitor should be reviewed by the product owner before release. The rules it must follow are fixed above.
