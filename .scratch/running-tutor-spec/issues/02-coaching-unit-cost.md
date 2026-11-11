# What one active runner costs to coach for a month

Type: research
Status: resolved
Findings: branch `research/coaching-unit-cost` @ `38d45db010141de2390cc4c82e377efeb11adccd`, file `docs/research/coaching-unit-cost.md`

## Question

Estimate the model spend to coach one active runner for a month, so a later decision can judge whether any unpaid access is affordable. Do not set a price and do not decide whether a free tier exists.

Use current official Anthropic prices only. State every usage assumption as an assumption. The sibling spec's token prices and quotas are a prior internal guess, not a source.

Cover a plausible month for one runner who trains on a plan that gets rewritten when life happens:

- A range for generating one week of structured workouts.
- A range for rewriting the upcoming seven days once.
- A range for a short check-in reply.
- A low month and a busy month (more rewrites).
- What prompt caching does to that cost when the standing instructions stay stable.
- The same ranges on a smaller current model and on the model the sibling spec named, if both still have official prices.

Report USD per runner per month as ranges, with the price page dated.

## Answer

On 14 October 2026 official Anthropic list prices, assumed model spend for one runner stays under about $2 in a busy month on Sonnet, and under about $0.08 on Haiku. Token counts are assumptions, not measured traffic. This does not set a price and does not decide whether unpaid access exists.

Uncached month, low (4 week plans, 1 rewrite, 4 check-ins) versus busy (5 week plans, 8 rewrites, 12 check-ins):

- Claude Sonnet 5.5: about $0.09–$0.53 versus $0.25–$1.47
- Claude Haiku 5.5: about $0.004–$0.027 versus $0.012–$0.073
- Claude Sonnet 4.6: about $0.10–$0.68 versus $0.29–$1.86

A 5-minute or 1-hour prompt cache expires between sessions hours apart, so it does not cut that month unless a later call lands inside the TTL. A cache write with no later read costs more than ordinary input.

The sibling spec's Sonnet 4.6 rates ($3 / $15 per million input/output, $0.30 cache read) match the official page. Its $2 per day per user cap is that spec's own limit, not an Anthropic price. Official cache-write rates were missing from that spec ($3.75 and $6 per million on Sonnet 4.6 for 5 minutes and 1 hour).

Full note: `docs/research/coaching-unit-cost.md` on `research/coaching-unit-cost` at `38d45db010141de2390cc4c82e377efeb11adccd`. Pushed to origin. The branch is not merged.

## Comments

- Charted 2026-10-14. Claimed for a research subagent.
- Resolved 2026-10-14 from that note.
