# 03: Workout contract and pre-display checker

Spec: [Running Tutor first version](../../running-tutor-spec/spec.md)

**What to build:** Every session shown to a runner is an ordered list of blocks with minutes and one effort each. Before a workout is shown, it passes the checker. A failing workout is hidden and replaced by the fallback.

**Blocked by:** 02

**Status:** ready-for-agent

- [ ] Each workout is an ordered list of blocks (warm-up, main blocks with recovery where needed, cool-down).
- [ ] Every block has minutes and exactly one effort: easy, walk, or a VDOT pace. The test effort and heart-rate zones arrive in ticket 11.
- [ ] No heart-rate target appears in any workout until ticket 11 adds zones that follow from a block's effort.
- [ ] A workout with a block missing minutes or effort, or with a heart-rate target that does not follow from its effort, is not shown.
- [ ] A workout that fails any check is not shown; the runner sees an easy session no longer than the last valid one.
- [ ] Sharp pain shows the stop message instead of any workout.
- [ ] Walk blocks appear only on the finish-line track before continuous coverage.
- [ ] The checker and the workout contract are exercised by tests through the checker's public result: shown or rejected, and with what fallback.
