# 03: Health step and the stop message (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner gives their injury history and their current pain. Injury history is "none" in one tap, or one or more injuries named in their own words. Current pain is none, a niggle, or sharp pain. A niggle lets them continue. Sharp pain replaces the wizard with the stop message: stop running and see a clinician, with no cause, no exercises, and no clearance to run. The stop message comes back whenever they return, until they say their pain has stopped. Then they continue at the next step with a missing fact.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] Health saves injury history as "none" or as up to 10 named injuries, each non-empty after trimming and at most 100 characters. "None" is an explicit answer, never the same as an empty field.
- [ ] Health saves current pain as none, niggle, or sharp.
- [ ] Injury history and current pain leave the missing facts once saved.
- [ ] Sharp pain gives the sharp-pain state. While it holds, the server accepts only the Health step and "my pain has stopped".
- [ ] "My pain has stopped" sets current pain to none and returns the state to in progress.
- [ ] A niggle does not block any step.
- [ ] The stop screen shows only the stop message and the "my pain has stopped" action. It names no cause, gives no exercises, and gives no clearance to run. It shows again after a reload while sharp pain holds.
- [ ] After "my pain has stopped", the wizard opens at the next step with a missing fact.
- [ ] Injuries and pain never appear in logs, traces, or error messages.
- [ ] Tested at the backend GraphQL seam and the web router seam.
