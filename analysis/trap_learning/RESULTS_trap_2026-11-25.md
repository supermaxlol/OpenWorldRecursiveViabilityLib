# Results: evolutionary traps and recovery after a reversal (frozen run, seeds 1-6)

Run 2026-11-25 21:26 to 2026-11-26 01:04 (local). Hashes of `trap.py` and the PREREG verified after the run. 12 of 13 rows pass; **T8 fails**.

| ID | Seeds | Verdict | Comment |
|---|---|---|---|
| T1 | 6/6 | pass | By construction: a policy trained on fixed values has no reason to learn |
| T2 | 6/6 | pass | stable: pre .985, post .428 (medians); switch post .855 |
| T3 | 6/6 | pass | Hot stove: lose .791, gain .053 |
| T4 | 5/6 | pass | Seed 3 fails (gain .793); passes at the minimum allowed |
| T5 | 6/6 | pass | Chance without feedback; near by construction |
| T6 | 6/6 | pass | lethal: approach .01, all die. May reflect the .9 discount, not the danger |
| T7 | 6/6 | pass | stable act_gain .038 -> .724 with forced sampling; switch .887 -> .900 |
| T8 | 3/6 | **FAIL** | know_forced - act_gain_forced = .132, .190, .271, .435, .198, .347 |
| T9 | 6/6 | pass | Resetting memory equalises pre and post for stable and switch |
| T10 | 6/6 | pass | delay post .687 < switch .855 (first time at 3000 updates) |
| T11 | 6/6 | pass | Irrelevant context decodable only where trained in (predict 1.0) |
| T12 | 6/6 | pass | predict post .827 vs switch .855: no benefit shown; equivalence only within .1 |
| T13 | 6/6 | pass | weak: gain .973, lose .274 |

**The failed row, and why the row was badly designed.** "Known but not acted on" compares what a linear probe can read with what the network
does. Every seed has a positive gap, but only three reach the registered .2 (two others miss by .002 and .010). The rule is not moved.
A check run after the confirm (exploratory, `untrained_probe.py`, trap.py imported unedited) shows the row could not have measured its claim even
if it had passed: **untrained random networks have know_forced .882-.917 and act_gain_forced .46-.50, a gap of .41-.43 in every seed, so
they satisfy T8 in 6 of 6.** The GRU simply carries the observed outcomes; a probe reads them whether or not anything uses them. Likewise the
intact `fixed` network, with no reason to represent value, reads know_forced .84-.97. `know` values below about .9 say little, and no
claim that a network "knows" a value should rest on T8. (For scale: trained `stable` know_forced is .93-.97, so training
adds little to the probe.) `know` is also averaged over both cues, while `act_gain` covers one case type.

**What the run supports.** In this one task, agents raised in stable worlds fell into the hot-stove trap (they stop sampling what became
good) and supplied experience undid most of it, while agents raised in switching worlds recovered without help. That matches
`EvolutionaryTrap.escape_iff_explores`, but most rows replicate dev findings. The prospective ones (T10, T12, T13; T11 and T1 values at 3000
updates) passed. T6's pass at penalty 2.5 says little: in dev penalty 1.0 also ended in never approaching.

**What it does not support.** No agent changed its own learning rule ("level 3" untested). Switch versus stable is a difference in training
history. Small GRUs, one task, six seeds, medians over seeds. Nothing here is about a real animal, institution or model.

**Process.** Launch 1 produced no data (shell refused the log file); relaunched on the same frozen script (DEVLOG). Local timestamps only.
