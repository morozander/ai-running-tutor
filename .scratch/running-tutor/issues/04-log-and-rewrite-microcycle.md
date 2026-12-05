# 04: Log and rewrite the microcycle

Spec: [Running Tutor first version](../../running-tutor-spec/spec.md)

**What to build:** A runner logs a session as done, skipped, or cut short, and reports fatigue from 1 to 5. Saving a skip, a cut-short session, or fatigue of 4 or 5 rewrites the upcoming days in the microcycle at once.

**Blocked by:** 03

**Status:** ready-for-agent

- [ ] Logging a session as done, skipped, cut short, and a fatigue level from 1 to 5 is possible on both surfaces.
- [ ] A skip rewrites the microcycle as soon as it is saved.
- [ ] A cut-short session rewrites the microcycle as soon as it is saved. A session is cut short when stopped early or logged with less distance or time than the workout asked.
- [ ] Fatigue of 4 or 5 rewrites the microcycle; fatigue of 1, 2, or 3 does not, on its own.
- [ ] The core session is kept or moved to the next fitting day in the microcycle. Other sessions may be dropped.
- [ ] When the core is cut short, the partial effort stands and the remainder is not scheduled later in the microcycle.
- [ ] A rewrite adds no distance or intensity to make up lost work.
- [ ] A rewrite never marks a skipped or cut-short session as completed, and never changes the active track, the named distance, the named time, or the race date.
