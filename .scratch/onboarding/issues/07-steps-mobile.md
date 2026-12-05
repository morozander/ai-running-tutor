# 07: Mobile steps: running now, availability, health, goal

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the phone, the runner completes Your running now, Availability, Health, and Goal with the same answers, limits, and outcomes as on the desktop. That includes the sharp-pain stop screen and "my pain has stopped".

**Blocked by:** 02, 03, 04, 06

**Status:** resolved

- [x] Running now, Availability, Health, and Goal save the same facts as on the web, and the phone checks the same limits.
- [x] Server field errors appear beside the field.
- [x] A niggle continues. Sharp pain shows the stop screen, which has no cause, no exercises, and no clearance to run, and shows again on reopening while sharp pain holds.
- [x] "My pain has stopped" continues at the next step with a missing fact.
- [x] Changing the goal choice shows only the fields the chosen track uses.
- [x] Tested through the whole app widget.

## Comments

Built on `feat/onboarding-07`. Notes for ticket 08:

- A step's form is a `StepForm` (judge from the first submit, save, say why a save failed). `ChoiceField` asks a one-of-a-few question and `QuestionGroup` frames controls that answer one question.
- For the extras: `raceDistances`, `parseRaceTime`, `formatRaceTime` and `raceTimeProblem` are in `race.dart`; `weekdayNames` is in `weekdays.dart`; calendar-date and whole-number checks are private to `onboarding_validators.dart`.
- `OnboardingFields` selects every profile fact the web's fragment does today. A fact added for the extras goes there and into `onboardingReply` in `test/support/app_harness.dart`.
- Dates and race times are typed (YYYY-MM-DD, h:mm:ss); there is no picker.
- As on the web, a weekly distance takes a point for decimals; a comma, which some phone keyboards offer instead, is refused with the field's rule.
- The race distance is picked from radio buttons, where the web has a select.
- "My pain has stopped" uses the Health step's save controller.
- Verified through the widget tests only; the app was not run on a device or against a live API.
