# 06: Mobile onboarding gate and About you step

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the phone, a signed-in runner whose onboarding is not complete is sent to onboarding from every screen. They see the wizard frame and the About you step, and give their date of birth. A runner under 18 sees the under-18 screen. Onboarding started on the desktop continues on the phone at the same step.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] The router's redirect sends a signed-in runner whose onboarding is not complete to the right onboarding screen, based on the onboarding state from `me`, in addition to the existing signed-in check. A runner whose onboarding is complete is sent away from onboarding.
- [ ] The wizard shows the current step and how many remain, opens at the first step with a missing fact, and lets the runner go Back.
- [ ] The About you step checks the same date-of-birth limits as the server, and shows server field errors beside the field.
- [ ] The under-18 screen offers only correcting the date of birth.
- [ ] Operations use ferry requests generated from the shared schema.
- [ ] Tested through the whole app widget, with only the auth repository and the HTTP client faked.
