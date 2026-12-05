# 01: Onboarding gate and profile

Spec: [Running Tutor first version](../../running-tutor-spec/spec.md)

**What to build:** A runner creates a profile on the phone or the desktop. No plan is generated until every required fact is present. The runner gets the stop message when sharp pain is reported, and no plan under 18.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] A new runner can create a profile with age, training days, daily time limit, current running (weekly distance or time, longest continuous easy time, zero allowed), injury history, and current pain.
- [ ] Biological sex and resting heart rate are never requested.
- [ ] A missing required fact causes the runner to be asked again; no value is invented, and no plan is generated.
- [ ] Age under 18 produces no plan.
- [ ] Sharp pain at onboarding produces the stop message (stop running, see a clinician) and no plan, with no cause, exercises, or clearance to run.
- [ ] A niggle at onboarding still allows a plan.
- [ ] The finish-line track requires a race distance; the performance track requires a race distance and a time; the longevity track requires neither.
- [ ] Optional facts (race date, past race, Cooper result, long-run day, cross-training access, perceived aerobic comfort) can be given and are not required.
