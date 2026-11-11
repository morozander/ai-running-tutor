# What Running Tutor promises

Type: grilling
Status: resolved

## Question

The brief calls the product the first biomechanically grounded, context-aware running tutor, and compares it to a $200/month human coach. The inputs the first version actually has are reported physiology, schedule, and injury history. There is no gait, force, or watch stream.

Decide the promise the spec will use: what we claim, what "context" includes, and which of those phrases we will not use.

## Answer

The spec uses this claim and no other:

> Running Tutor builds training from what the runner reports about themselves and from their one active goal track. It changes the upcoming training when that week changes: a skipped or cut-short session, fatigue, available days and time, injury history, or current pain.

Week context is the active goal track, available days and time limits, a skipped or cut-short session, a fatigue report, injury history, and current pain.

The promise does not use "biomechanically grounded," "the first," gait, or running form. It names no price and does not say the product replaces a human coach. Weather, travel, and life stress stay out of the promise until a later decision adds them.

How far "upcoming" reaches is [What a missed or fatigued day rewrites](05-rewrite-horizon.md). What pain does to a session, beyond being a limit the training has to respect, is [How injury history and current pain constrain a run](07-injury-and-pain.md).

## Comments

- Prior reading, not a blocker: branch `research/nrc-and-strava`, file `docs/research/nrc-and-strava.md`. Nike Run Club and Strava do not rewrite the remaining days from a miss or from fatigue.
- 2026-10-15, round 1, accepted: no biomechanics, gait, form, or "the first." Context in the promise is the active goal track, available days and time limits, a skipped or cut-short session, fatigue, injury history, and current pain. Weather, travel, and life stress stay out of the promise. No dollar figure and no claim to replace a human coach.
