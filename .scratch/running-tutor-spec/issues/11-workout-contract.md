# What a workout must contain

Type: grilling
Status: resolved
Blocked by: 05, 09

## Question

A workout is one day's prescribed session. The brief says the model emits structured blocks (warm-up, intervals, recovery, cool-down) so a plan cannot smuggle in a volume spike.

Using the guardrails and the rewrite rules, decide what a workout must contain for the runner to see it on the phone and on the desktop, what is checked before it is shown, and what is rejected instead of shown.

## Answer

A workout is one day's session. It is an ordered list of blocks: warm-up, main blocks with recovery between them where the session has them, and cool-down. Every block has minutes and exactly one effort: easy, walk, or a VDOT pace. No heart-rate target appears anywhere.

Pace rules:

- A VDOT pace is allowed only on the performance track, and only after a logged race or time trial and six easy microcycles ([Which training system sets the guardrails](09-training-guardrails.md)).
- The first VDOT core is repetition pace. Interval and threshold paces wait until a repetition core has been completed.
- Walk blocks are allowed only on the finish-line track before the runner can cover the distance continuously.

Checked before a workout is shown. All must pass:

- Every block has minutes and one allowed effort.
- Pace and walk rules above hold for the track and the stage the runner is in.
- The core and the week's total time respect the track's step: a core grows by at most five continuous minutes, or one walk break becomes running, and only after a clean microcycle. A rewrite adds no volume ([05](05-rewrite-horizon.md), [09](09-training-guardrails.md)).
- No session type the runner named as aggravating an injury is placed in the week. Under a niggle, no hard session is placed ([07](07-injury-and-pain.md)).
- The sessions fit the available days and the daily time limit ([10](10-onboarding-minimum.md)).

Rejected instead of shown:

- Sharp pain, or pain that stopped a session, shows the stop message from [07](07-injury-and-pain.md). No workout is shown.
- Any other failed check shows an easy session no longer than the last valid one.

## Comments

- 2026-10-15: [What a missed or fatigued day rewrites](05-rewrite-horizon.md) and [Which training system sets the guardrails](09-training-guardrails.md) are resolved, so this ticket is unblocked. The guardrails left one choice for this ticket: which VDOT pace band the first quality core uses. Daniels' order in the training-system note is easy, then repetitions, then interval and threshold.
- 2026-10-15, round 1, accepted: every block has minutes and an effort (easy, walk, or a VDOT pace). No heart-rate target. The first VDOT core is repetition pace; interval and threshold wait until a repetition core has been completed. A workout that fails the checks is not shown. Sharp pain shows the stop message. Any other failure shows an easy session no longer than the last valid one.
- 2026-10-15, round 1, accepted: every block has minutes and an effort (easy, walk, or a VDOT pace). No heart-rate target. The first VDOT core is repetition pace; interval and threshold wait until a repetition core has been completed. A workout that fails the checks is not shown. Sharp pain shows the stop message. Any other failure shows an easy session no longer than the last valid one.
- 2026-12-05: Changed by [How heart-rate zones and a lactate-threshold test enter the plan](12-heart-rate-zones.md). Blocks can show a heart-rate zone, worked out from their effort, when the runner has an anchor. Test is a fourth effort. The ban on heart-rate targets is lifted for zones that match their block's effort.
