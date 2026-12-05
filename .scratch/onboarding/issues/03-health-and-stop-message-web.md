# 03: Health step and the stop message (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner gives their injury history and their current pain. Injury history is "none" in one tap, or one or more injuries named in their own words. Current pain is none, a niggle, or sharp pain. A niggle lets them continue. Sharp pain replaces the wizard with the stop message: stop running and see a clinician, with no cause, no exercises, and no clearance to run. The stop message comes back whenever they return, until they say their pain has stopped. Then they continue at the next step with a missing fact.

**Blocked by:** 01

**Status:** resolved

- [x] Health saves injury history as "none" or as up to 10 named injuries, each non-empty after trimming and at most 100 characters. "None" is an explicit answer, never the same as an empty field.
- [x] Health saves current pain as none, niggle, or sharp.
- [x] Injury history and current pain leave the missing facts once saved.
- [x] Sharp pain gives the sharp-pain state. While it holds, the server accepts only the Health step and "my pain has stopped".
- [x] "My pain has stopped" sets current pain to none and returns the state to in progress.
- [x] A niggle does not block any step.
- [x] The stop screen shows only the stop message and the "my pain has stopped" action. It names no cause, gives no exercises, and gives no clearance to run. It shows again after a reload while sharp pain holds.
- [x] After "my pain has stopped", the wizard opens at the next step with a missing fact.
- [x] Injuries and pain never appear in logs, traces, or error messages.
- [x] Tested at the backend GraphQL seam and the web router seam.

## Comments

Built on `feat/onboarding-03`.

- Injury history is one value, `injuryHistory { noPastInjuries injuries }`, null while not given. `HealthInput` states "none" with `noPastInjuries`; an empty list without it is refused, naming `injuries`.
- "My pain has stopped" is the `reportPainStopped` mutation. Without sharp pain it changes nothing and creates no profile, so it is safe to repeat; under 18 it is refused. It goes through the new `OnboardingService.changeProfile`.
- The refusal of other steps while sharp pain holds is tested on the entity: those steps have no mutation on this branch.
- "Continues at the next step with a missing fact" is the gate's existing resume rule: the first step with a missing fact.
- The stop message copy still needs the product owner's review, as the spec says.
