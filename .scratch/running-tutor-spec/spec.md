# Running Tutor first version

Status: ready-for-agent

## Problem Statement

A recreational runner has a goal: finish a 5K, a 10K, a half marathon, or a marathon; run a named time at one of those distances; or keep running as a long-term habit. They train on their own or from a generic plan. The plan does not know how the week went. A missed run, a run cut short, a day of heavy fatigue, or a niggle leaves the runner either pushing through the plan or dropping the whole thing. Human coaching fixes this but costs far more than most runners will pay. Generic plans and popular running apps do not rewrite the remaining days when the runner's week changes.

## Solution

Running Tutor is a self-serve coach for one runner. The runner names one active goal, reports their situation, and gets a plan built from that goal and from what they report. When the runner reports a skipped session, a session cut short, a fatigue level of 4 or 5, a niggle, or sharp pain, the coach rewrites the upcoming days right away. The macrocycle, the arc toward the goal, changes only when the week no longer leads to that goal.

The product works in three tracks:

- **Finish-line:** cover a named race distance continuously, with a race date optional.
- **Performance:** run a named time at a named distance. Paces come from a logged race, time trial, or 30-minute lactate-threshold test.
- **Longevity:** a sustainable easy-running habit, with no race.

The phone and the desktop do the same jobs. Neither talks the runner through the workout. The session is there to read before it starts and to log after it ends.

The promise: training is built from what the runner reports and from the one active goal track, and it changes when the week changes. It makes no biomechanics claim, names no price, and does not claim to replace a human coach.

Access: one microcycle per account is free, with its logs and rewrites. Later microcycles, the macrocycle, and continued rewrites need a subscription. The price is provisional.

## User Stories

1. As a new runner, I want to create a profile before any plan is built, so that the coach knows who I am.
2. As a new runner, I want to name one goal track, so that the coach knows what the week is working toward.
3. As a finish-line runner, I want to name a race distance with no time, so that I am coached toward finishing rather than toward a pace.
4. As a finish-line runner, I want to optionally give a race date, so that the arc runs toward that day.
5. As a finish-line runner with no date, I want the arc to run until I cover the distance, so that I am not forced onto a calendar I did not choose.
6. As a performance runner, I want to name a distance and a target time, so that the coach can aim the arc at that time.
7. As a runner who wants a time, I want a named time to put me on the performance track even if I have never raced, so that the coach does not guess my goal.
8. As a performance runner, I want to optionally give a race date or a time-trial date, so that the arc has an anchor.
9. As a longevity runner, I want to pursue a habit without a race date, so that I am not pushed toward a race I do not want.
10. As a longevity runner, I want a week to count as worked when my planned easy minutes were done, so that I can tell the plan is working.
11. As a longevity runner, I want the coach to track whether easy running feels easier or lasts longer over months, so that I can see progress without a race.
12. As a runner, I want to name a different success and have the active track switch, so that my plan follows what I now want.
13. As a runner who has reached a goal, I want the track to close and the coach to wait for my next goal, so that a new arc does not start without me.
14. As a runner, I want to give the days I can train and the time limit on those days, so that every session fits my life.
15. As a runner, I want to tell the coach what I can run now, in weekly distance or time and in longest continuous easy time, so that the first week starts where I am.
16. As a runner, I want to report zero continuous running minutes and still get a plan, so that someone starting from nothing is not turned away.
17. As a runner, I want to say whether I have an injury history, and name it if I have one, so that the coach respects it.
18. As a runner with a quiet injury, I want the coach to keep my volume rising conservatively, so that the old injury is not reopened.
19. As a runner with a quiet injury who knows what makes it worse, I want the coach to leave that kind of session out, so that I am not exposed to it.
20. As a runner with a quiet injury who does not know what makes it worse, I want the history kept and the ramp kept conservative, so that I can still train without a guess being forced on me.
21. As a runner, I want to report my current pain as none, a niggle, or sharp pain, so that the coach can respond to how I feel today.
22. As a runner with a niggle, I want the week to soften and the hard session to be dropped, so that the niggle does not turn into an injury.
23. As a runner with a niggle, I want easy running to remain when it is sensible, so that I keep the habit.
24. As a runner with sharp pain, I want the product to tell me to stop running and see a clinician, so that I am not pushed into more running.
25. As a runner with sharp pain, I want no running plan until I report that the pain has stopped, so that the product does not prescribe training through a warning sign.
26. As a runner who reports that sharp pain has stopped, I want to restart with easy training, so that I can return without the hard sessions coming back that day.
27. As a runner, I do not want the product to name a cause for my pain, list exercises for it, or say I am cleared to run, so that I do not mistake the coach for a clinician.
28. As a runner, I want the first plan to be generated only when every required fact is present, so that the coach never guesses a value.
29. As a runner, I want the coach to ask again for a missing fact rather than inventing it, so that the plan is built on what I really said.
30. As a runner, I do not want to be asked for my biological sex or resting heart rate, so that onboarding asks only what the plan needs.
31. As a runner, I want to optionally give a past race, a Cooper result, a preferred long-run day, cross-training access, and perceived aerobic comfort, so that I can add what I know without being forced to.
32. As a runner under 18, I want the product to say no plan is offered, so that a minor is not coached by an adult-oriented product.
33. As a runner, I want the coach to place my long effort on an available day that fits my time limit when I have not named a long-run day, so that the core still lands.
34. As a runner, I want to see today's session and the rest of this microcycle on my phone and on my desktop, so that I can plan my week wherever I am.
35. As a runner, I want to log a session as done, skipped, cut short, or with a fatigue level from 1 to 5, so that the coach knows how the week went.
36. As a runner, I want the microcycle to rewrite as soon as I save a skip, a cut-short session, or a fatigue report of 4 or 5, so that the next days reflect what I just reported.
37. As a runner, I want a fatigue report of 1, 2, or 3 to leave my week as it is, so that normal tiredness does not rewrite my plan.
38. As a runner, I want a cut-short session to count as shortfall when I logged less distance or time than the workout asked, so that the coach sees what I actually did.
39. As a runner, I want the core session moved to the next fitting day when I skip it or when high fatigue falls on it, so that the most important work still happens this week.
40. As a runner, I want the rewrite not to add distance or intensity to make up for lost work, so that a missed session does not become a spike.
41. As a runner, I want the coach not to mark a skipped or cut-short session as completed, so that my log stays honest.
42. As a runner, I want the macrocycle to stay when my rewritten week still leads to my goal, so that one bad day does not rebuild the whole arc.
43. As a runner, I want the macrocycle to move only when a week no longer leads to my goal, so that the arc changes only when it has to.
44. As a runner whose macrocycle moves, I want later build weeks dropped or shortened and no volume added, so that the change is safe and the race date stays put.
45. As a runner, I want my volume to rise only after a clean microcycle, so that growth follows evidence of recovery.
46. As a runner with a quiet injury history, I want volume to rise only after two clean microcycles in a row, so that the history is respected.
47. As a finish-line runner, I want the core to grow by at most five continuous minutes after a clean microcycle, or one walk break to become running, but not both in the same step, so that the increase is gradual.
48. As a performance runner, I want my weeks to match the finish-line shape until VDOT paces unlock, so that I am not given paces before I have earned them.
49. As a performance runner, I want VDOT paces only after a logged race or time trial and six easy microcycles, so that the pace is based on a real result.
50. As a performance runner who has VDOT paces, I want one core at a pace while the other sessions stay easy, so that quality work is added without overload.
51. As a performance runner with fewer than six microcycles before the race, I want the pace session not pulled forward, so that the pace work does not come too soon.
52. As a longevity runner, I want no quality core, no hills, and no anaerobic work, so that the plan stays aimed at sustained easy running.
53. As a runner, I want the coach to refuse to place a Cooper result as a VDOT, so that a field estimate is not treated as a race result.
54. As a runner, I want my weekly volume to be accepted under 30 km a week, so that I am not turned away for running less.
55. As a runner, I want the lactate-threshold test to be optional, so that I get heart-rate zones if I take it and a full plan if I do not.
56. As a runner, I want the workouts shown to me to list blocks of minutes with one effort each, so that I know what to do before I start.
57. As a runner who has given a lactate-threshold or measured maximum heart rate, I want each block to show the heart-rate zone that matches its effort, so that I can check my effort with a monitor. Without either figure, I want no heart-rate target at all, so that I am never given a zone guessed from my age.
58. As a runner, I want a workout that fails the coach's checks to be hidden, so that I never see a session the product could not stand behind.
59. As a runner, I want a failed check to show an easy session no longer than my last valid one, so that I still have something safe to do.
60. As a runner, I want the first week to be free for one microcycle, including its logs and rewrites, so that I can judge the coach before paying.
61. As a free-week runner, I want any macrocycle change my free week causes to be kept and shown when I subscribe, so that the free week is not wasted.
62. As a runner who has used the free microcycle, I want to subscribe to keep getting microcycles, the macrocycle, and rewrites, so that the coach keeps working for me.
63. As a runner, I want the product not to offer an ongoing free tier, so that I know the free use is limited to one week.
64. As a runner, I want to change my goal track, race distance, time, race date, and available days at any point, so that my plan follows my life.
65. As a runner, I want a quick check of the macrocycle on both phone and desktop, so that I see the arc from any device.
66. As a runner, I want both phone and desktop to show the same jobs, so that I never have to switch device to do a task.
67. As a runner, I want the product to show me the stop message and nothing else when I report sharp pain, so that the warning is clear.
68. As a runner, I want the product to make no biomechanics or gait claims, so that I am not told things the product has no data to support.

## Implementation Decisions

**Goal tracks.** The runner has one active goal track at a time. The track is chosen from the success they name: a distance with no time is finish-line; a named time at a named distance is performance; a sustainable easy-running habit with no race is longevity. Changing the named success switches the active track. Success closes the track, and the next success must be named before the following week is coached. Race distances in the first version are 5K, 10K, half marathon, and marathon.

**Onboarding gate.** A first plan is generated only when every required fact is present: age of 18 or older; training days and the daily time limit; current weekly distance or time and the longest continuous easy time (zero is allowed); injury history (none or a named injury); current pain (none, niggle, or sharp pain). The finish-line track requires a race distance. The performance track requires a race distance and a time. The longevity track requires neither. Sharp pain at onboarding produces no running plan. Biological sex and resting heart rate are not collected. A race date, a past race, a Cooper result, a long-run day, cross-training access, perceived aerobic comfort, whether the runner has a heart-rate monitor, and a lactate-threshold or measured maximum heart rate with its date are optional. Cross-training access is stored and does not change the first plan.

**Guardrails per track.** Each track has its own rules; there is no percentage weekly cap. Easy running is defined by perceived aerobic comfort: the runner can speak in sentences.
- Finish-line: weeks are easy time on feet with walk breaks allowed until the distance is continuous. The core is the long effort. Other sessions stay easy. No hills, anaerobic work, or paces from a time.
- Performance: until a logged race or time trial at a race distance produces VDOT paces, the weeks match the finish-line shape. VDOT paces start only after six easy microcycles. If fewer than six remain before the race, the pace session is not pulled forward. Once paces start, one core uses a VDOT pace and the other sessions stay easy.
- Longevity: easy running guided by perceived aerobic comfort. No VDOT, no quality core, no hills, no anaerobic work.
- Volume rises only after a clean microcycle: the core was done, fatigue was 1 to 3, and there was no niggle or sharp pain. With a quiet injury history, volume holds until two clean microcycles in a row. Otherwise volume holds or falls. A rewrite never adds volume.
- The core grows by at most five continuous minutes, or one walk break becomes running, not both, after a clean microcycle.

**VDOT and Cooper.** VDOT is computed from a logged race or time trial at a race distance, or from the 30-minute lactate-threshold test. A Cooper 12-minute result is not a VDOT input. Reverse Linear Periodization and the Lydiard race pyramid are not used.

**Heart-rate zones.** Zones come from a lactate-threshold heart rate the runner reports, or else from a measured maximum heart rate; never from an age formula. The lactate-threshold heart rate is the average over the last 20 minutes of a 30-minute solo test. There is one five-zone scale. From the lactate-threshold heart rate, using Friel's running percentages: Z1 is below 85%, Z2 is 85–89%, Z3 is 90–94%, Z4 is 95–99%, and Z5 is 100% and above. From a measured maximum: Z1 is 50–60%, Z2 is 60–70%, Z3 is 70–80%, Z4 is 80–90%, and Z5 is 90–100%. A runner with neither figure gets no zones, and the talk test governs easy running. The test is optional. On the performance track the coach schedules it after six easy microcycles; on any track a result from outside the app is accepted. Logged heart rate does not trigger a rewrite. A new figure updates the zones on upcoming workouts that are not yet logged; that is not a rewrite. The 10% weekly cap is not used.

**Rewrite rules.** A skip, a cut-short session, or a fatigue report of 4 or 5 rewrites the microcycle as soon as the log is saved. A skip is a planned session reported not done. A cut-short session is one reported as stopped early, or logged with less distance or time than the workout asked. Fatigue of 1 to 3 does not rewrite the week on its own. The core is kept or moved to the next fitting day within the microcycle. Other sessions may be dropped. When the core is cut short, the partial effort stands and the remainder is not scheduled later in that microcycle. A rewrite does not mark a skip or cut-short session as completed, and does not change the active track, the named distance, the named time, or the race date.

**Macrocycle.** The macrocycle stays when the rewritten week still leads to the active goal. It moves only when that week no longer does. When it moves, later build weeks are dropped or shortened; no volume is added and the race date is kept. On the longevity track the arc continues at the held or lower volume. A niggle does not, by itself, move the macrocycle. On finish-line and performance, a lost core that leaves the microcycle triggers the macrocycle check.

**Injury and pain.** A quiet past injury does not block training. The runner names the injury and, if known, the session type that aggravates it; that session type is not placed. If the runner cannot name it, the history is kept, the ramp stays conservative, and no session type is banned. A niggle drops intensity and shortens or moves the core. Easy running may remain; no hard session is restored that week. Sharp pain, or pain that stopped a session, prescribes no running until the runner reports that it has stopped. When they report that, training is easy and follows the history rule; hard sessions are not restored that day. For sharp pain, the product gives the stop message: stop running and see a clinician. The product does not name a cause, prescribe exercises, or clear the runner to run. A generated plan cannot override the stop or the injury rules.

**Workout contract.** A workout is one day's session: an ordered list of blocks (warm-up, main blocks with recovery where needed, cool-down). Every block has minutes and exactly one effort: easy, walk, a VDOT pace, or test. When the runner has a heart-rate anchor, the zone is worked out from the effort: easy is Z1–Z2 and its top is a ceiling; threshold pace is Z4; interval pace is Z5, for information only, because the pace governs. Walk, repetition-pace, and test blocks show no zone. A test block is allowed only in a test session the coach scheduled on the performance track after six easy microcycles. A test session is the microcycle's core session. The first VDOT core is repetition pace; interval and threshold paces wait until a repetition core has been completed. Before a workout is shown, it must pass: every block has minutes and an allowed effort; pace and walk rules hold for track and stage; the core and weekly time respect the track's step and the no-added-volume rule; no aggravating session type is placed, and no hard session under a niggle; sessions fit the available days and daily time limit. A workout that fails a check is not shown. Sharp pain shows the stop message. Any other failure shows an easy session no longer than the last valid one.

**Surfaces.** The phone and the desktop are the same product with the same jobs: see today's session and the microcycle; log done, skipped, cut short, and fatigue; see the macrocycle; change the active track, distance, time, race date, and available days; create the first profile and choose the track. Layout may fit the screen. Neither surface guides the runner through the workout.

**Promise and claims.** The product builds training from what the runner reports and from the active track, and changes upcoming training when week context changes. Week context is the active track, available days and time limits, a skip or cut-short session, fatigue, injury history, and current pain. The product makes no biomechanics, gait, or form claim, uses no "first" claim, states no price, and does not claim to replace a human coach.

**Access.** Each account gets one free microcycle, including its profile, sessions, logs, and rewrites. If that microcycle moves the macrocycle, the change is kept and shown at subscription. An ongoing free tier does not exist. The subscription unlocks every later microcycle, the macrocycle, and continued rewrites, on both surfaces. The price is provisional. Cost research on 14 October 2026 puts assumed model spend for one busy runner-month at about $0.25 to $1.47 on Sonnet 5.5 and about $0.01 to $0.07 on Haiku 5.5. These are assumptions, not measured traffic.

**Modules.** The spec names these modules for the planning pass to place: onboarding gate; goal-track selection and closure; per-track guardrail rules; microcycle and macrocycle planner; rewrite engine driven by logs; workout contract and pre-display checker; injury and pain policy; free-microcycle entitlement; shared phone and desktop surface.

## Testing Decisions

What makes a good test here: it checks what the runner sees or what the plan allows, not how the planner computes it. A test reads like a rule: "a runner with sharp pain gets the stop message and no workout."

Seams (proposed, to be confirmed by the user):
- **Plan generation** from a complete onboarding record and a track: the highest seam, input to output.
- **Rewrite** from a microcycle and a new log entry: output is the rewritten microcycle and whether the macrocycle moved.
- **Workout checker** from a workout and the runner state: output is shown or rejected, and with what fallback.
- **Entitlement** from an account and a microcycle request: output is allowed or requires a subscription.

Modules to test: onboarding gate, track selection and closure, each track's guardrails, rewrite engine, workout checker, injury and pain policy, entitlement.

Prior art: none in this repository. The sibling library at `running-tutor` holds an older coach skill and technical spec, which is prior art for ideas only; its stack and limits are not constraints.

Must-have test cases, taken from the decisions:
- Sharp pain at onboarding and mid-plan produces the stop message and no workout.
- A skip or a cut-short session rewrites the microcycle at once; fatigue 1 to 3 does not.
- A rewrite never adds volume and never marks a skipped session completed.
- A Cooper result is never used as a VDOT input.
- VDOT paces are never shown before a logged race or time trial and six easy microcycles.
- Interval or threshold paces are never shown before a repetition core is completed.
- Volume rises only after a clean microcycle; with a quiet injury history, only after two.
- A workout with a block lacking minutes, with a zone that does not match its effort, or with a zone for a runner who has no heart-rate anchor is rejected.
- A zone is never worked out from age.
- The free microcycle's changes persist when the account subscribes.

## Out of Scope

- Building the product, and choosing a framework, database, or host. That belongs to the planning pass after this spec.
- Importing runs from a watch, from Strava, or from Nike Run Club. Nike Run Club and Strava are not integrated.
- A dashboard for human coaches, clubs, and social features.
- Diagnosis, rehab programs, exercises for pain, and clearing a runner to train through an injury.
- Cross-training (gym, bike) standing in for a run.
- Weather, travel, life stress, and illness apart from current pain as inputs.
- Brand, logo, domain, and legal pages.
- A price number. The subscription price stays provisional.

## Further Notes

- The coach's tone of voice, the languages the first version speaks, reminders and notifications, and a rough sketch of the week screen remain open for the planning pass.
- The map at `map.md` holds the decision trail. Each decision above links to its ticket under `issues/`.
- Research behind the decisions is on the branches `research/vdot-lydiard-guardrails` and `research/coaching-unit-cost`, and `research/nrc-and-strava`. None is merged.
