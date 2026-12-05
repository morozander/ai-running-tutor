# 04: Goal step (web)

Spec: [Onboarding and the runner profile](../spec.md)

**What to build:** On the desktop, the runner chooses what they want, and that choice sets their goal track:

- **Finish a race** (finish-line track): a race distance, and a race date if they have one.
- **Run a target time** (performance track): a race distance, a time in h:mm:ss, and a race or time-trial date if they have one.
- **Keep a running habit** (longevity track): nothing more.

Changing the choice clears the answers the new track does not use.

**Blocked by:** 01

**Status:** resolved

- [x] Goal saves the goal track, and the race distance (5K, 10K, half marathon, marathon), target time, and goal date that the track uses.
- [x] The missing facts include a race distance when the track is finish-line or performance, and a target time when the track is performance. Longevity requires neither.
- [x] Saving a goal clears every goal field the chosen track does not use.
- [x] A goal date must be after today.
- [x] The target time is within these bounds:

  | Distance | Fastest | Slowest |
  |---|---|---|
  | 5K | 0:12:00 | 1:30:00 |
  | 10K | 0:26:00 | 3:00:00 |
  | Half marathon | 0:57:00 | 6:00:00 |
  | Marathon | 2:00:00 | 8:00:00 |

- [x] Every limit is enforced by the server with an error naming the field, and checked on the client with the same rules.
- [x] Tested at the backend GraphQL seam and the web router seam.

## Comments

Built on `feat/onboarding-04`.

- The server accepts a finish-line or performance goal without a distance or target time and reports them in the missing facts; the web form requires both. A target time sent without a distance is refused, naming `raceDistance`, because it has no bounds to meet.
- Answers the chosen track does not use are dropped without being checked.
- For ticket 05: `RaceDistance` and `assertRaceTime` are in `entities/race-distance.ts`; on the web, the distances, their bounds, and h:mm:ss parsing and formatting are in `model/race.ts`.
- The sharp-pain refusal of this step is not tested at the GraphQL seam: no mutation records sharp pain on this branch. The under-18 refusal is.
