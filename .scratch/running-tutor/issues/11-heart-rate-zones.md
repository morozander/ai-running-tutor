# 11: Heart-rate zones and the lactate-threshold test

Spec: [Running Tutor first version](../../running-tutor-spec/spec.md). Decision: [How heart-rate zones and a lactate-threshold test enter the plan](../../running-tutor-spec/issues/12-heart-rate-zones.md)

**What to build:** A runner who has reported a lactate-threshold heart rate or a measured maximum heart rate sees, on each block, the heart-rate zone that matches the block's effort. On the performance track, the coach schedules an optional 30-minute lactate-threshold test, and its result sets the zones and a VDOT.

**Blocked by:** 01, 03, 08

**Status:** ready-for-agent

- [ ] A runner can report a lactate-threshold heart rate or a measured maximum heart rate, with the date measured, on both surfaces, after onboarding as well as during it. The latest figure is used.
- [ ] Zones come from the lactate-threshold heart rate when one exists, and from the measured maximum otherwise. A zone is never worked out from age.
- [ ] One five-zone scale. From the lactate-threshold heart rate: Z1 is below 85%, Z2 is 85–89%, Z3 is 90–94%, Z4 is 95–99%, and Z5 is 100% and above. From the maximum: Z1 is 50–60%, Z2 is 60–70%, Z3 is 70–80%, Z4 is 80–90%, and Z5 is 90–100%.
- [ ] The zone follows from the effort: easy is Z1–Z2, with the top of Z2 shown as a ceiling. Threshold pace is Z4 and interval pace is Z5, both for information only. Walk, repetition-pace, and test blocks show no zone.
- [ ] A runner with no anchor sees no zone anywhere. The checker rejects a zone for such a runner, and a zone that does not match its block's effort.
- [ ] A new figure updates the zones on every upcoming workout not yet logged. No session or volume changes, and the macrocycle check does not run.
- [ ] Test is a fourth effort. A test session is an easy warm-up, 30 minutes of hard, even effort, and an easy cool-down. The checker allows it only on the performance track, after six easy microcycles, in a session the coach scheduled. A test session is the microcycle's core session.
- [ ] A logged test result sets the lactate-threshold heart rate (average over the last 20 minutes) and is a VDOT input.
- [ ] A test result from outside the app is accepted on any track. The coach never schedules the test on the finish-line or longevity track.
- [ ] Logged heart rate never triggers a rewrite.
