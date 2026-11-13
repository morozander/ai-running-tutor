# 08: Performance track

Spec: [Running Tutor first version](../../running-tutor-spec/spec.md)

**What to build:** A runner who names a time at a distance is placed on the performance track. Weeks match finish-line shape until a logged race or time trial gives VDOT paces. VDOT paces start only after six easy microcycles, with a repetition core first.

**Blocked by:** 07

**Status:** ready-for-agent

- [ ] Naming a time at a race distance places the runner on the performance track, including a first race with no prior result.
- [ ] A race date or a time-trial date is optional and can anchor the arc.
- [ ] Until a logged race or time trial at a race distance gives VDOT paces, weeks match the finish-line shape, including the five-minute step.
- [ ] VDOT is computed only from a logged race or time trial at a race distance.
- [ ] A Cooper 12-minute result is never used as a VDOT input.
- [ ] No VDOT pace appears before the runner has completed six easy microcycles.
- [ ] If fewer than six microcycles remain before the race, the pace session is not pulled forward.
- [ ] The first VDOT core is repetition pace; interval and threshold paces do not appear until a repetition core has been completed.
- [ ] Once paces start, one core uses a VDOT pace and the other sessions stay easy; easy volume holds.
