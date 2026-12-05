# 08: Mobile extras, Finish, and placeholder home

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the phone, the runner gives or skips the optional extras and presses Finish. They then land on the placeholder home that says their plan is being prepared. Onboarding started on one surface can be finished on the other, and no onboarding job exists on only one surface.

**Blocked by:** 05, 07

**Status:** resolved

- [x] The extras step offers the same optional facts and limits as on the web, including the note recommending a heart-rate monitor, and can be skipped.
- [x] The long-run day can be picked only from the available days.
- [x] Finish shows the server's refusal when a required fact is missing, and otherwise completes onboarding.
- [x] A runner whose onboarding is complete sees the placeholder home in place of the current home content, and never sees onboarding again.
- [x] Tested through the whole app widget, including a runner whose required facts were all given on the other surface opening at Extras.

## Comments

Built on `feat/onboarding-08`.

- The one Finish button saves the extras and then finishes, and a blank form skips the step, as on the web. A runner who goes back while the extras are being saved is not finished once the extras step has left the screen.
- The home now shows only "Your plan is being prepared" and "You have finished onboarding.", in place of the account's name and email.
- The optional choices, the past race distance among them, are drop-downs with "No answer", as on the web.
- The two measurement dates are labelled "Lactate-threshold date measured" and "Maximum heart rate date measured", shorter than the web's, so that they are less likely to be cut off on a phone.
- Dates and race times are typed (YYYY-MM-DD, h:mm:ss), and "today" is the phone's date, while the server uses the UTC date.
- The monitor note and the home copy still need the product owner's review.
- Verified through the widget tests only; the app was not run on a device or against a live API.
