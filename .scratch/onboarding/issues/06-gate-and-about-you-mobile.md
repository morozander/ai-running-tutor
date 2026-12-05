# 06: Mobile onboarding gate and About you step

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the phone, a signed-in runner whose onboarding is not complete is sent to onboarding from every screen. They see the wizard frame and the About you step, and give their date of birth. A runner under 18 sees the under-18 screen. Onboarding started on the desktop continues on the phone at the same step.

**Blocked by:** 01

**Status:** resolved

- [x] The router's redirect sends a signed-in runner whose onboarding is not complete to the right onboarding screen, based on the onboarding state from `me`, in addition to the existing signed-in check. A runner whose onboarding is complete is sent away from onboarding.
- [x] The wizard shows the current step and how many remain, opens at the first step with a missing fact, and lets the runner go Back.
- [x] The About you step checks the same date-of-birth limits as the server, and shows server field errors beside the field.
- [x] The under-18 screen offers only correcting the date of birth.
- [x] Operations use ferry requests generated from the shared schema.
- [x] Tested through the whole app widget, with only the auth repository and the HTTP client faked.

## Comments

Built on `feat/onboarding-06`. Notes for the tickets that extend it:

- `me` now lives in `mobile/lib/core/account/`: `meProvider` is asked once per signed-in session, carries `onboarding`, and takes each step's saved answer without asking again.
- A new step gets its form in `step_content.dart` and saves through `onboardingSaveProvider(step)`. The shared `OnboardingFields` fragment is what every mutation selects, so new profile fields are added there.
- The sharp-pain screen holds only the stop message, as on the web; ticket 07 adds "my pain has stopped".
- The date of birth is typed as YYYY-MM-DD; there is no date picker.
- "Today" is the phone's date, while the server uses the UTC date, so near midnight a date of birth of "today" can be refused by the server, beside the field.
- Verified through the widget tests only; the app was not run on a device or against a live API.
