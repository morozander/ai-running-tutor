# 02: Your running now and Availability steps (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner tells the coach what they can run now and when they can train. They choose km or miles and give weekly running as a distance or as minutes; zero is allowed. They give their longest continuous easy time, and zero is allowed there too. Then they pick the days they can train, with a time limit for each day. Both steps save to the server and clear those facts from the missing list.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] Running now saves a display unit (km or miles), weekly volume as exactly one of distance or minutes, and the longest continuous easy time in minutes.
- [ ] Weekly volume is 0 to 300 km (stored in metres; the unit is for display only) or 0 to 1500 minutes. The longest continuous easy time is 0 to 300 minutes, and when weekly volume is in minutes it cannot be more than that figure.
- [ ] Availability saves at least one day, each day at most once, each with 10 to 300 minutes.
- [ ] Saving a step again replaces all of that step's facts.
- [ ] Weekly volume, longest easy time, and availability leave the missing facts once saved.
- [ ] Every limit is enforced by the server with an error naming the field, and checked on the client with the same rules.
- [ ] A runner who does not run yet can save zero weekly running and zero continuous minutes.
- [ ] Tested at the backend GraphQL seam and the web router seam.
