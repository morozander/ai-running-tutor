# Running Tutor product spec

## Destination

A product spec for Running Tutor: who it is for, what it promises, what the first version does, and the coaching rules a plan cannot break. Sharp enough to hand to a planning pass that writes build tickets.

## Notes

- The brief is the pasted idea this map was opened with: an adaptive tutor for a finish-line goal, a performance goal, and a longevity goal, on phone and desktop. Where that brief and the sibling spec disagree, the brief wins.
- The sibling folder `/Users/oleksandrmorozov/www/running-tutor` is a library (the coach skill, the 2026 athlete artifacts, and an older technical spec). Do not edit it.
- This map decides. It does not implement the product.
- Skills for every session: `.agents/skills/grilling/SKILL.md` and `.agents/skills/domain-modeling/SKILL.md`. Research tickets follow `.agents/skills/research/SKILL.md`.
- Settled for this effort:
  - Three goal tracks ship in the first version: finish-line, performance, and longevity.
  - Physiology is [reported physiology](../../GLOSSARY.md). A skip, a cut-short session, or high fatigue (4 or 5 on a 1–5 report) rewrites the microcycle immediately. The macrocycle moves only when that week no longer leads to the active goal.
  - Intensity inputs are recent race times or a 12-minute Cooper estimate, plus perceived aerobic comfort. A lactate-threshold test is not required. The training-system note finds that Cooper estimates laboratory VO2max and is not an input Daniels states for VDOT.
  - The phone and the desktop do the same jobs in the first version. Layout may fit the screen. Neither talks the runner through the workout.
  - One runner, self-serve.
  - An ongoing free tier is not part of the product. One preview microcycle per account is unpaid. Later weeks and the macrocycle require a subscription. The price number stays provisional.
- Working name: Running Tutor.
- Already on a branch, not a ticket here: `research/nrc-and-strava` (`docs/research/nrc-and-strava.md`). Nike Run Club and Strava, from their own pages, as of 13 October 2026. They leave a missed day or a fatigue note for the runner to handle. Importing runs from either product stays out of scope.

## Decisions so far

- [How heart-rate zones and a lactate-threshold test enter the plan](issues/12-heart-rate-zones.md): Zones come from a reported lactate-threshold heart rate, or else a measured maximum, never from age, on one five-zone scale. A block's zone follows from its effort. The 30-minute test is optional, scheduled on the performance track after six easy microcycles, and a VDOT input. Logged heart rate does not rewrite the week. This changes decisions 09, 10, and 11.
- [What a workout must contain](issues/11-workout-contract.md): Ordered blocks with minutes and one effort each (easy, walk, or a VDOT pace), no heart-rate target. The first VDOT core is repetition pace. A workout that fails a check is not shown; sharp pain shows the stop message, and any other failure shows an easy session no longer than the last valid one.
- [What onboarding must know before the first plan](issues/10-onboarding-minimum.md): A plan needs a goal, available days and time limits, current running, injury history, current pain, and age 18 or older. Sex and resting heart rate are not asked. A race, a Cooper result, and cross-training can wait. Sharp pain means no running plan.
- [Which training system sets the guardrails](issues/09-training-guardrails.md): Each track has its own guardrails. No percentage cap. Finish-line and longevity stay easy, growing the core by at most five minutes after a clean week. Performance uses VDOT only after a logged race or time trial, and only after six easy weeks. Cooper is not a VDOT. The Lydiard race pyramid, Friel zones, and the 30 km refusal are not used.
- [Whether anyone can use the coach without paying](issues/08-unpaid-access.md): One preview microcycle per account, with logs and rewrites. Later weeks, the macrocycle, and continued rewrites require a subscription. The price number stays provisional.
- [How injury history and current pain constrain a run](issues/07-injury-and-pain.md): A quiet injury limits the kinds of session and keeps the volume ramp conservative. A niggle softens the week. Sharp pain, or pain that stopped a session, stops running until the runner reports it has stopped. The product does not diagnose, prescribe exercises, or clear anyone to run.
- [How the three goal tracks differ](issues/03-goal-tracks.md): One active goal track. A named time is performance, even on a first race; a distance with no time is finish-line; longevity has no race. Distances are 5K, 10K, half marathon, and marathon. Success closes the track.
- [What the phone is for and what the desktop is for](issues/06-phone-and-desktop.md): Same jobs on both. Layout may fit the screen. Neither talks the runner through the workout.
- [What a missed or fatigued day rewrites](issues/05-rewrite-horizon.md): The microcycle rewrites immediately on a skip, a cut-short session, or fatigue of 4 or 5. The macrocycle moves only when that week no longer leads to the active goal. The core is kept or moved; lost work is not made up by adding volume.
- [What Running Tutor promises](issues/04-product-promise.md): Training is built from what the runner reports and from the one active goal track, and upcoming training changes when the week context changes. No biomechanics claim, no price, no human-coach replacement.
- [What VDOT, Lydiard, and the volume cap actually require](issues/01-training-system-facts.md): VDOT takes a recent race and returns paces; Cooper estimates lab VO2max and is not an input Daniels states; Lydiard's race order is aerobic base, hills, anaerobic work, coordination, then a freshen-up for competitive runners; the 10% cap is level-III advice that later novice trials and reviews do not support as an injury threshold.
- [What one active runner costs to coach for a month](issues/02-coaching-unit-cost.md): Assumed model spend on 14 Oct 2026 list prices is about $0.09–$1.47 per runner-month on Sonnet 5.5 and about $0.004–$0.07 on Haiku 5.5; a prompt cache does not span sessions hours apart.

## Not yet specified

- The coach's tone of voice.
- Which languages the first version speaks.
- Reminders and notifications.
- A rough sketch of the week screen. The shape of a workout is now decided, so this can be drawn in the planning pass. The phone and the desktop show the same jobs.

## Out of scope

- Cross-training (gym, bike) standing in for a run. Onboarding stores cross-training access and it does not change the first plan ([onboarding minimum](issues/10-onboarding-minimum.md)).
- Weather, travel, life stress, and illness apart from current pain as inputs. The promise leaves them out until a later decision ([product promise](issues/04-product-promise.md)).
- Building the product, and choosing a framework, database, or host. That belongs to the planning pass after this spec.
- Editing the sibling `SPEC.md`, and treating its stack (Bun, Next.js, SQLite, Paddle, Railway) as a constraint.
- Importing runs from a watch or from Strava.
- A dashboard for human coaches, clubs, and social features.
- Diagnosis, rehab programs, and clearing a runner to train through an injury.
- Brand, logo, domain, and legal pages.
