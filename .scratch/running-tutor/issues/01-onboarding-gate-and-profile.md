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

## Decisions (grilling, 2026-12-05)

**Scope.** This ticket covers the gate, the required facts, the track choice, the under-18 stop, and the sharp-pain stop. Plan generation is out of scope, and so is editing the runner profile after onboarding (ticket 10). One backend serves both surfaces. Delivery comes in two slices: backend and web first, then mobile.

**Wizard.** Onboarding has one topic per step, in this order:

1. About you (date of birth)
2. Your running now
3. Availability
4. Health
5. Goal
6. Optional extras (skippable)

Each step saves to the server, so a runner can start on one device and finish on another. The backend computes which required facts are missing, and that list is the gate. Before Finish, the runner can go back to any step and change it. Saving it again re-runs the missing-facts check.

**Gate.** A signed-in runner whose onboarding is not complete is sent to onboarding on every entry, on both clients, and can reach nothing else. `me` carries the onboarding state. Onboarding is complete only when every required fact is present *and* the runner has pressed Finish on the extras step. After that, the runner lands on a placeholder home ("your plan is being prepared").

**About you.** The runner gives a date of birth, and age is computed from it. If they are under 18, the wizard stops as soon as this step is saved. They see "no plan is offered under 18" and can correct the date of birth, but cannot go further. Their facts stay saved.

**Running now.** The runner picks km or miles. They give weekly volume as either a distance or minutes; distance is stored in metres and the unit is for display only. They also give the longest continuous easy time in minutes, and 0 is allowed.

**Availability.** The runner picks one or more days and gives a time limit in minutes for each day.

**Health.** Injury history is either "none" or one or more injuries, each named in free text. The aggravating session type waits for ticket 05. Current pain is none, niggle, or sharp pain; a niggle collects nothing more, such as a body location. If the step is saved with sharp pain, the stop message replaces the wizard: stop running and see a clinician, with no cause, no exercises, and no clearance to run. A "my pain has stopped" action sets current pain to none and continues at the Goal step.

**Goal.** The runner chooses one of three successes:

- Finish a race: the finish-line track. It needs a distance (5K, 10K, half marathon, or marathon), and a race date is optional.
- Run a target time: the performance track. It needs a distance and a target time (h:mm:ss), and a race date or time-trial date is optional.
- Keep a running habit: the longevity track. It needs nothing more.

Any date given here must be in the future.

**Optional extras.**

- A past race: a distance from the same four, a time, and a date in the past.
- A Cooper result, in metres covered in 12 minutes.
- A long-run day, which must be one of the available days.
- Cross-training access: yes or no.
- Perceived aerobic comfort, from 1 (could chat all day) to 5 (only a few words at a time).
- Whether the runner has a heart-rate monitor: yes or no. If they answer no, the step shows a short note recommending one.
- A lactate-threshold heart rate or a measured maximum heart rate, in bpm, with the date it was measured. See spec ticket [12](../../running-tutor-spec/issues/12-heart-rate-zones.md) for how plans use it. Resting heart rate is still not asked.

**Limits.** The backend rejects any value outside these limits, and the clients check the same ones.

- Date of birth: from 1900 up to today.
- Available days: at least one, each with a limit of 10 to 300 minutes.
- Weekly volume: 0 to 300 km, or 0 to 1500 minutes.
- Longest continuous easy time: 0 to 300 minutes. When weekly volume is given in minutes, it cannot exceed that weekly figure.
- Target time: within a plausible range for the chosen distance.
- Lactate-threshold or maximum heart rate: 100 to 230 bpm, measured on a date no later than today.

## Comments

- 2026-12-05: Implementation spec written: [Onboarding and the runner profile](../../onboarding/spec.md).
