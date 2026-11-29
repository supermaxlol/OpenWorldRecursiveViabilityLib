# DEVLOG — E. coli tests

- 2026-11-29: PREREG frozen (sha256 in FROZEN_ecoli.sha256) before any fitness value was read.
- First dev attempt: the Backup volume was unmounted (sqlite could not open the file). No data read; no code change.
- Dev run (num % 2 == 0): ran without error; 29 stress, 58 nutrient experiments, 3,585 genes
  (Watcher 65, Skin 123, Biosynthesis 42, Other 3,362). No bug found, so no code change.
  Dev outcomes were seen (E0 p .26, E1 p .009, E2 p .96, E3 p .41); hypotheses were not changed after this.
- Script frozen (chmod 444) before the confirm run:
  9806f1f1c9ce4d9e60e830e9c9df37c1c0382d48d22a546b3f3d267c2d518e9a  ecoli_tests.py

## RCH2 retest (PREREG_rch2_2026-11-29.md, frozen; sha256 in FROZEN_rch2.sha256)
- Dev run (num % 2 == 0): no error; 88 stress, 59 nutrient experiments, 3,345 genes (Watcher 46, Skin 46,
  amino-acid 205, Other 3,054). Skin and Watcher counts fall from 97/55 because many genes have no fitness values
  (likely essential). No bug, no code change. Dev outcomes seen (R0 p 6e-26, R1 .011, R2 .96, R3 .004);
  hypotheses unchanged.
- Script frozen before confirm: 0baad4582ea41d51fda061a4999605b62478542ac16c4750251f8cea49bf7be7  rch2_tests.py

## Replication in Marino and Phaeo (PREREG_repl_2026-11-29.md; prereg and both scripts frozen before dev, FROZEN_repl.sha256)
- Dev runs: no errors, no code change. Marino dev: R0 pass, R1 .36, R2 .077, R3 .84. Phaeo dev: R0 pass, R1 .020,
  R2 .23, R3 .14. Confirm run next with the frozen scripts unchanged.

## 2026-11-29 multi-organism revised tests (PREREG_multi)
Frozen: FROZEN_multi.sha256 (multi_tests.py 7ae38504...). Dev half ran with no errors; no code change.
Dev: 15/16 eligible. H1 13/15 positive, sign p 0.0037; H2 9/15, p 0.30; H3 11/15, p 0.059.

## 2026-11-29 capacity-cost tests (PREREG_cost)
Frozen: FROZEN_cost.sha256 (cost_tests.py 90edbcc0...). Dev half ran with no errors; no code change.
Dev: 9/20 eligible (C0 passed). C1 9/9 positive, sign p 0.002; C2 7/9, p 0.090.
