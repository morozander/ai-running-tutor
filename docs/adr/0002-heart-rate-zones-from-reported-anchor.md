# Heart-rate zones from a reported anchor, never from age

Training shows heart-rate zones. They are worked out from a lactate-threshold heart rate the runner reports, or else from a maximum heart rate the runner has measured. They are never estimated from age. Runs are not imported from a watch, so the coach cannot check a guessed anchor, and an age formula can be off by 10–20 bpm. The coach would be inventing a value, which the onboarding rule forbids. A runner with no anchor still gets a full plan, with the talk test and VDOT paces as before. This reverses the first spec's rejection of zones and of the lactate-threshold test (spec decisions 09 and 11). The reasons are recorded in `.scratch/running-tutor-spec/issues/12-heart-rate-zones.md`.

## Consequences

The workout contract gains derived zones and a fourth effort, test. A zone always follows from its block's effort, so the checker validates a zone without the planner choosing one. Logged heart rate is not a rewrite trigger.
