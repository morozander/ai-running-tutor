# 04: Goal step (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner chooses what they want, and that choice sets their goal track:

- **Finish a race** (finish-line track): a race distance, and a race date if they have one.
- **Run a target time** (performance track): a race distance, a time in h:mm:ss, and a race or time-trial date if they have one.
- **Keep a running habit** (longevity track): nothing more.

Changing the choice clears the answers the new track does not use.

**Blocked by:** 01

**Status:** ready-for-agent

- [ ] Goal saves the goal track, and the race distance (5K, 10K, half marathon, marathon), target time, and goal date that the track uses.
- [ ] The missing facts include a race distance when the track is finish-line or performance, and a target time when the track is performance. Longevity requires neither.
- [ ] Saving a goal clears every goal field the chosen track does not use.
- [ ] A goal date must be after today.
- [ ] The target time is within these bounds:

  | Distance | Fastest | Slowest |
  |---|---|---|
  | 5K | 0:12:00 | 1:30:00 |
  | 10K | 0:26:00 | 3:00:00 |
  | Half marathon | 0:57:00 | 6:00:00 |
  | Marathon | 2:00:00 | 8:00:00 |

- [ ] Every limit is enforced by the server with an error naming the field, and checked on the client with the same rules.
- [ ] Tested at the backend GraphQL seam and the web router seam.
