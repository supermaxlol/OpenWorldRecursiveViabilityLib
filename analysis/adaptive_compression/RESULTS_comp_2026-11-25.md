# Results: adaptive compression

Confirm seeds 5000-5009 (400 lanes each), frozen script, hashes verified after the run. Timestamps local only.
**9 of 9 rows pass. Read that with care:** K1-K7 were set after the dev run and replicate it; K1 and B = 0 in K6 hold by
construction (the misleading cue hides the relevant feature from them); K8's "full collapses" follows from the energy
numbers (upkeep .008 exceeds the break-even (.1-.04)/9 = .0067, Lean `full_breakeven`). K9 is an interpolation. The later-upkeep cells were
not run on dev, but the C-over-full result there is close to arithmetic. No row was a genuinely risky test.

Mean survival to T = 800 (upkeep .0015 unless stated):

| Scenario | B fixed code | C revises | full (9 tracked) |
|---|---|---|---|
| no change (lambda 0) | .928 | .926 | .997 |
| slow change (.002) | .311 | .733 | .968 |
| fast change (.01) | .011 | .203 | .859 |
| misleading signal, lambda 0 | 0 | .451 | .942 |
| upkeep .008 from t = 100, lambda 0 | .928 | .692 | .005 |
| upkeep .008 from t = 100, lambda .002 | .301 | .385 | .002 |
| new cell: lambda .005, upkeep .003 | .059 | .318 | .857 |

## Findings
- Revision pays under change at every upkeep tested up to .005 (lambda .002) and .003 (.01): C wins 10/10 seeds at lambda .002, upkeep .0015 and in the new cell. Reorganising blindly (Cblindrev) is no better than B, so it is the information that matters.
- **Against the hypothesis:** keeping everything beat C in every cell of the main sweep above the floor, in 10 of 10 seeds, except 7 of 10 at lambda .01, upkeep .006, where both are near zero. "Adaptive compression" wins only when upkeep rises so far that full tracking cannot pay for itself.
- When upkeep rises late and the world does NOT change, the fixed code B beats C (.928 vs .692): revision has a cost, and it buys nothing in a static world. K8 compares C with full, so it does not show this. It is an unregistered observation.
- Cmeta (own choice among three learning rates) loses to C once upkeep is positive. The free version helps a little under fast change (.434 vs .338 at lambda .01, upkeep 0) and by 0 to .05 elsewhere in the main sweep. "Improving its own learning" was only a choice among three rates.
- The irrelevant, predictable feature carries no value (A survives 0). This is by construction, not a finding about compression.
- Recovery is slow: C is near chance in the first 20 steps after a change (.54) and .92 at 60-119 steps (lambda .002, upkeep .0015). Living lanes only.

## Lean
`FiveOrgans/AdaptiveCompression.lean` (9 results): an irrelevant code is worth nothing under any policy; full tracking breaks
even iff c < (I-m)/(1+k); reorganising beats full iff the time it costs is below kc/(I+kc); free tracking always wins.
These are accounting identities about an abstract agent, not evidence about real systems. The simulation is
not a test of the `d` in that model: `d` was not measured.

## Not tested
Novel situations needing entirely new policies, destructive rewards, generalization to new tasks, learned codes,
agents that change their own learning architecture. No claim about consciousness; compression is treated as a process.
