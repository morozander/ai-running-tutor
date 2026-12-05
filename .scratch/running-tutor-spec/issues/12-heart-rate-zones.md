# How heart-rate zones and a lactate-threshold test enter the plan

Type: grilling
Status: resolved
Blocked by: 09, 10, 11

## Question

The product owner decided on 2026-12-05 that training uses heart-rate zones, and that a lactate-threshold test is offered as optional. This reverses part of three resolved decisions:

- [Which training system sets the guardrails](09-training-guardrails.md) rejected Friel zones and the lactate-threshold test.
- [What a workout must contain](11-workout-contract.md) allowed no heart-rate target in a workout.
- [What onboarding must know before the first plan](10-onboarding-minimum.md) left heart rate out of onboarding.

Decide where zones come from, how they sit alongside VDOT paces and the talk test, what the workout checker allows, and what onboarding asks. Runs are still not imported from a watch, so the coach sees only the heart-rate figures the runner types in.

## Answer

- **Anchor.** Zones come from a lactate-threshold heart rate (LTHR) when the runner has one, and from a maximum heart rate the runner has measured when they have no LTHR. Zones never come from an age formula. A runner with neither gets no zones; their workouts use the talk test and paces as before. Resting heart rate is still not asked.
- **Source.** The runner types in their LTHR or measured maximum, with the date it was measured. The coach uses the latest figure. Runs are not imported from a watch.
- **Rewrites.** Logged heart rate does not trigger a rewrite. The triggers stay a skip, a cut-short session, high fatigue, and pain.
- **The test.** On the performance track, the coach schedules a 30-minute lactate-threshold test behind the same gate as VDOT paces: after six easy microcycles. The test's average pace counts as a time trial for VDOT. A result from a test done outside the app is accepted on any track; the coach never schedules the test on the finish-line or longevity track.
- **Onboarding.** The optional extras ask whether the runner has a heart-rate monitor, recommending one if they do not, and take an LTHR or measured maximum with its date, if known.
- **Scale.** There is one five-zone scale, whichever anchor the runner has. From LTHR, using Friel's running percentages: Z1 is below 85%, Z2 is 85–89%, Z3 is 90–94%, Z4 is 95–99%, and Z5 is 100% and above. From a measured maximum: Z1 is 50–60%, Z2 is 60–70%, Z3 is 70–80%, Z4 is 80–90%, and Z5 is 90–100%.
- **Contract.** A block keeps exactly one effort, and its zone is worked out from that effort: easy is Z1–Z2, threshold pace is Z4, and interval pace is Z5. Walk and repetition-pace blocks show no zone. The checker rejects a zone that does not match its block's effort, and any zone shown to a runner with no anchor.
- **Precedence.** On easy blocks, the top of Z2 is a ceiling for the runner. On pace blocks the VDOT pace governs, and the zone is shown for information only. With no anchor, the talk test governs easy running.
- **A new figure.** When the runner types in a new LTHR or maximum, every upcoming workout not yet logged shows the new zones straight away. This is not a rewrite: no volume or sessions change, and the macrocycle check does not run.
- **Tracks.** All three tracks show zones once the runner has an anchor.
- **VDOT from the test.** The 30-minute test is a VDOT input, alongside a logged race or time trial at a race distance. Daniels' formula holds for any effort from about 3.5 minutes to about 4 hours.
- **Test effort.** The workout contract has a fourth effort, test. A test session is an easy warm-up, one 30-minute block of hard, even effort, and an easy cool-down. The checker allows a test block only on the performance track, after six easy microcycles, in a session the coach scheduled. A test session is that microcycle's core session, and its test block shows no zone.

## Comments

- 2026-12-05: Opened during the onboarding grilling (running-tutor ticket 01). Decisions 09, 10, and 11 stay in force until this ticket resolves.
- 2026-12-05, round 1, accepted: the anchor, source, rewrite, test, and onboarding points above.
- 2026-12-05, round 2, accepted: the scale, contract, precedence, new-figure, and tracks points above. The heart-rate limit in onboarding is 100 to 230 bpm, measured on a date no later than today.
- 2026-12-05, round 3, accepted: the 30-minute test is a VDOT input, and test is a fourth effort in the workout contract. Resolved. Decisions 09, 10, and 11 carry a comment pointing here. The reasoning is recorded in [ADR 0002](../../../docs/adr/0002-heart-rate-zones-from-reported-anchor.md).
