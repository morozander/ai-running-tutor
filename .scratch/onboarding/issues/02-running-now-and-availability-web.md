# 02: Your running now and Availability steps (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner tells the coach what they can run now and when they can train. They choose km or miles and give weekly running as a distance or as minutes; zero is allowed. They give their longest continuous easy time, and zero is allowed there too. Then they pick the days they can train, with a time limit for each day. Both steps save to the server and clear those facts from the missing list.

**Blocked by:** 01

**Status:** resolved

- [x] Running now saves a display unit (km or miles), weekly volume as exactly one of distance or minutes, and the longest continuous easy time in minutes.
- [x] Weekly volume is 0 to 300 km (stored in metres; the unit is for display only) or 0 to 1500 minutes. The longest continuous easy time is 0 to 300 minutes, and when weekly volume is in minutes it cannot be more than that figure.
- [x] Availability saves at least one day, each day at most once, each with 10 to 300 minutes.
- [x] Saving a step again replaces all of that step's facts.
- [x] Weekly volume, longest easy time, and availability leave the missing facts once saved.
- [x] Every limit is enforced by the server with an error naming the field, and checked on the client with the same rules.
- [x] A runner who does not run yet can save zero weekly running and zero continuous minutes.
- [x] Tested at the backend GraphQL seam and the web router seam.

## Comments

Built on `feat/onboarding-02`, with `feat/onboarding` (ticket 04) merged in.

- The API takes weekly distance as `weeklyDistanceMetres`; the web form converts from km or miles. `DistanceUnit` is `KILOMETRES` or `MILES`, and the most miles the form accepts is 186.41.
- A refused day limit is named by its place in the input (`days.<index>.minutes`); a missing or repeated day is named `days`. `useSaveFailure` now takes an optional translation from the server's field name to the form's.
- Availability is stored in week order, as `AvailabilityDay` values. The web has the weekdays and their names in `model/weekdays.ts`.
- For ticket 05: saving availability does not yet clear a long-run day, which no field records until then. `saveAvailability` is the place.
- The sharp-pain refusal of these steps is not tested at the GraphQL seam: no mutation records sharp pain on this branch. The under-18 refusal is.
- The end-to-end app does not install the validation pipe, so the two inputs are also run through it in `step-inputs.spec.ts`.
- The two screens were exercised through the web router seam only, not in a real browser.
