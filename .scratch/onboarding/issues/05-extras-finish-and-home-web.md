# 05: Optional extras, Finish, and the placeholder home (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner reaches the last step, which is optional. They can give any of these or skip them all:

- a past race
- a Cooper result
- a long-run day
- cross-training access
- perceived aerobic comfort
- whether they have a heart-rate monitor, with a one-sentence note recommending one if they do not
- a lactate-threshold heart rate or a measured maximum heart rate, with the date measured

They press Finish. Onboarding is complete only when no required fact is missing and Finish has been pressed. The runner then lands on a home that says their plan is being prepared, and onboarding never appears again.

**Blocked by:** 02, 03, 04

**Status:** ready-for-agent

- [ ] Extras saves:
  - a past race: distance, a time within the bounds for that distance, and a date of today or earlier
  - a Cooper result of 1000 to 5000 m
  - a long-run day that is one of the available days
  - cross-training access
  - perceived aerobic comfort from 1 to 5
  - whether the runner has a heart-rate monitor
  - a lactate-threshold heart rate and a measured maximum heart rate, each 100 to 230 bpm and measured today or earlier
- [ ] Every extra is optional, and the step can be skipped.
- [ ] Saving availability clears a long-run day that is no longer an available day.
- [ ] When nothing required is missing and Finish has not been pressed, the wizard opens at Extras.
- [ ] Finish is refused while any required fact is missing, or while the state is under 18 or sharp pain.
- [ ] After Finish the state is complete, and every step save is refused.
- [ ] Biological sex and resting heart rate are never asked, and the schema has no such field.
- [ ] A runner whose onboarding is complete sees the placeholder home ("your plan is being prepared") in place of the current dashboard content.
- [ ] Heart-rate figures never appear in logs, traces, or error messages.
- [ ] Tested at the backend GraphQL seam and the web router seam, including a second client signed in as the same account that sees the same state.
