# What onboarding must know before the first plan

Type: grilling
Status: resolved
Blocked by: 03, 07, 09

## Question

Before the first plan, which facts are required, which can wait, and which differ by goal track?

The brief lists age, biological sex, resting heart rate, current weekly mileage, recent race times or a Cooper estimate, perceived aerobic comfort, available days, preferred long-run day, cross-training access, daily time limits, and injury history.

Using the track boundaries, the injury policy, and the guardrails, decide the minimum set that makes the first plan safe, and what the product does when a required fact is missing.

How cross-training stands in for a run is not this decision. Collecting whether the runner has access to it can be.

## Answer

The first plan is generated only when every required fact is present. If one is missing, the product asks again. It does not invent a value.

Required on every track:

- Age, and it is 18 or older. Under 18, there is no plan. Age does not set pace or volume.
- The days they can train, and the time limit on those days.
- What they can run now: weekly distance or time, and the longest continuous easy time. Zero continuous minutes is allowed.
- Injury history: none, or a named injury. What makes it worse can wait.
- Current pain: none, a niggle, or sharp pain.

The success differs by track. Finish-line requires a race distance. Performance requires a race distance and a time. Longevity requires neither.

Sharp pain at this step produces no running plan. The runner gets the stop message from [How injury history and current pain constrain a run](07-injury-and-pain.md). A niggle still allows a plan, and that plan is the softened week from the same decision.

The product does not ask for biological sex or resting heart rate. A race date, a past race, a Cooper result, a preferred long-run day, cross-training access, and perceived aerobic comfort may be given and are not required. Cross-training is stored and does not change the first plan. If no long-run day is named, the core goes on an available day that fits the time limit.

## Comments

- 2026-10-15: [How the three goal tracks differ](03-goal-tracks.md) and [How injury history and current pain constrain a run](07-injury-and-pain.md) are resolved. [Which training system sets the guardrails](09-training-guardrails.md) is resolved, so this ticket is unblocked.
- 2026-12-05: Changed by [How heart-rate zones and a lactate-threshold test enter the plan](12-heart-rate-zones.md). The optional facts add a heart-rate monitor (yes or no) and a lactate-threshold or measured maximum heart rate with its date. Resting heart rate and biological sex are still not asked.
