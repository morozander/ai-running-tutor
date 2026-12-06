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

**Status:** resolved

- [x] Extras saves:
  - a past race: distance, a time within the bounds for that distance, and a date of today or earlier
  - a Cooper result of 1000 to 5000 m
  - a long-run day that is one of the available days
  - cross-training access
  - perceived aerobic comfort from 1 to 5
  - whether the runner has a heart-rate monitor
  - a lactate-threshold heart rate and a measured maximum heart rate, each 100 to 230 bpm and measured today or earlier
- [x] Every extra is optional, and the step can be skipped.
- [x] Saving availability clears a long-run day that is no longer an available day.
- [x] When nothing required is missing and Finish has not been pressed, the wizard opens at Extras.
- [x] Finish is refused while any required fact is missing, or while the state is under 18 or sharp pain.
- [x] After Finish the state is complete, and every step save is refused.
- [x] Biological sex and resting heart rate are never asked, and the schema has no such field.
- [x] A runner whose onboarding is complete sees the placeholder home ("your plan is being prepared") in place of the current dashboard content.
- [x] Heart-rate figures never appear in logs, traces, or error messages.
- [x] Tested at the backend GraphQL seam and the web router seam, including a second client signed in as the same account that sees the same state.

## Comments

Built on `feat/onboarding-05`. Notes for ticket 08, which builds this on the phone:

- `saveExtras(input: ExtrasInput!)` takes the whole step, and `{}` clears it. Fields, all optional: `pastRace { distance timeSeconds date }`, `cooperResultMetres`, `longRunDay`, `hasCrossTrainingAccess`, `perceivedAerobicComfort`, `hasHeartRateMonitor`, `lactateThresholdHeartRate { bpm measuredOn }`, `measuredMaxHeartRate { bpm measuredOn }`. A past race or a heart-rate figure is given whole or as null.
- Limits: Cooper 1000 to 5000 m; comfort 1 to 5; heart rate 100 to 230 bpm; both measurement dates and the past race date today or earlier; the past race time within the bounds of its distance; the long-run day one of the available days. Refused fields are named as in the input, for example `pastRace.timeSeconds` or `measuredMaxHeartRate.measuredOn`.
- The heart-rate figures are accepted whether or not the runner says they have a monitor.
- `finishOnboarding` is refused with `ONBOARDING_FACTS_MISSING`, `ONBOARDING_UNDER_18` or `ONBOARDING_SHARP_PAIN`, and creates no profile when refused. Sent again after completion it succeeds and changes nothing, so a lost answer can be retried. Every other mutation, `reportPainStopped` included, is refused with `ONBOARDING_COMPLETE`.
- On the web, the one Finish button saves the form and then finishes; leaving the form blank is how the step is skipped. The home is a heading, "Your plan is being prepared", in place of the dashboard's former content.
- The monitor note, shown when the answer is "no": "We recommend a heart-rate monitor, so that your training can use heart-rate zones." It needs the product owner's review, as the other copy does.
- The step was exercised through the web router seam only, not in a real browser.
