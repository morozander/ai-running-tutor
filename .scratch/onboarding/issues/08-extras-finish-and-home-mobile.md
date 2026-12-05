# 08: Mobile extras, Finish, and placeholder home

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the phone, the runner gives or skips the optional extras and presses Finish. They then land on the placeholder home that says their plan is being prepared. Onboarding started on one surface can be finished on the other, and no onboarding job exists on only one surface.

**Blocked by:** 05, 07

**Status:** ready-for-agent

- [ ] The extras step offers the same optional facts and limits as on the web, including the note recommending a heart-rate monitor, and can be skipped.
- [ ] The long-run day can be picked only from the available days.
- [ ] Finish shows the server's refusal when a required fact is missing, and otherwise completes onboarding.
- [ ] A runner whose onboarding is complete sees the placeholder home in place of the current home content, and never sees onboarding again.
- [ ] Tested through the whole app widget, including a runner whose required facts were all given on the other surface opening at Extras.
