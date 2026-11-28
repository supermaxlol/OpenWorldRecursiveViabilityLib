# Pre-registration: replication of the RCH2 tests in *Marinobacter adhaerens* HP15 and *Phaeobacter inhibens* DSM 17395 (2026-11-29)

Status: written before any `GeneFitness` value for orgId `Marino` or `Phaeo` was read. Seen before writing: all
E. coli and RCH2 results (R0, R1 marginal, R3 pass; R2 fail); for these two organisms only their names,
experiment counts per `expGroup` (Marino: stress 133, carbon+nitrogen 90; Phaeo: 111, 129), and class sizes from
SEED annotation (Marino: amino acid 286, cell wall 103, regulation 52; Phaeo: 278, 84, 38).

Method: **identical to `PREREG_rch2_2026-11-29.md`** (same measures, SEED top-level classes, parity split, tests and
α = 0.05 one-sided Mann–Whitney), with orgId replaced. Scripts `marino_tests.py` and `phaeo_tests.py` are
`rch2_tests.py` with only the orgId string changed. They are frozen with this file, and their hashes are in
`FROZEN_repl.sha256`.

## Hypotheses, per organism (confirm half)
- R0 (sanity): amino-acid d < Other. If R0 fails in an organism, that organism's R1–R3 are uninterpretable.
- R1: cell-wall d > Other.
- R2: regulation d > Other. Prior expectation, after E. coli and RCH2: fails.
- R3: cell-wall rS > regulation rS. **This is the replication target.**

## Replication rule (fixed now)
- R3 **replicates** if it passes (p < 0.05) in both organisms whose R0 passes.
- R3 **fails to replicate** if it fails in any organism whose R0 passes.
- If only one organism has a valid R0, the result is reported for that organism only and called **partial**.
- R2 is judged the same way. If it fails in both, it is counted as refuted across four organisms.

Label: **real system, mapped capacities.** Known limits as in the RCH2 prereg.
