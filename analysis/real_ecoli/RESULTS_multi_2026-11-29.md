# Results: revised capacity predictions in 16 unseen bacteria, confirm half (2026-11-29)

Pre-registration `PREREG_multi_2026-11-29.md`; script `multi_tests.py`; both frozen before dev
(`FROZEN_multi.sha256`, checks OK before the confirm run). Output `multi_confirm.json`. Dev half: `DEVLOG_ecoli.md`.
Label: real system, mapped capacities.

Eligible: 15 of 16 (DvH dropped: fewer than 20 Watcher genes with data). H0 sanity passed in all 15.

| ID | Prediction | Organisms in predicted direction | Pass individually (p < .05) | Sign p | Fisher p | Verdict |
|---|---|---|---|---|---|---|
| H1 | rN(Watcher) > rN(Other) | 12 / 15 | 5 | **0.018** | 9e-8 | **pass** |
| H2 | d(Skin) > d(Other) | 7 / 15 | 4 | 0.70 | 2e-4 | **fail** |
| H3 | d(Skin) > d(Watcher) | 10 / 15 | 2 | 0.15 | 0.016 | **fail** |

Per organism, confirm half, p (rank-biserial):

| Organism | H1 | H2 | H3 |
|---|---|---|---|
| Btheta | .90 (-.07) | .87 (-.05) | .66 (-.03) |
| Burkholderia_OAS925 | .36 (+.01) | .061 (+.05) | .30 (+.03) |
| Caulo | .12 (+.11) | 1.0 (-.30) | .87 (-.14) |
| Cola | .040 (+.11) | .008 (+.11) | .031 (+.21) |
| Dino | .29 (+.03) | .67 (-.03) | .48 (+.01) |
| MR1 | .060 (+.09) | .90 (-.09) | .65 (-.04) |
| MycoTube | .66 (-.02) | .75 (-.03) | .64 (-.03) |
| Pedo557 | .68 (-.02) | .002 (+.14) | .066 (+.16) |
| SB2B | <.001 (+.31) | .95 (-.12) | .19 (+.11) |
| WCS417 | .48 (+.00) | .001 (+.12) | .059 (+.11) |
| acidovorax_3H11 | .079 (+.05) | .96 (-.09) | .66 (-.03) |
| pseudo1_N1B4 | .012 (+.08) | .77 (-.03) | .28 (+.04) |
| pseudo3_N2E3 | .005 (+.10) | .002 (+.12) | .020 (+.16) |
| pseudo5_N2C3_1 | .025 (+.07) | .18 (+.04) | .079 (+.10) |
| pseudo6_N2E2 | .22 (+.03) | .070 (+.05) | .11 (+.07) |

## Reading
- **H1 passes.** Across 15 bacteria not used to choose it, genes mapped to the Watcher (regulation and signalling)
  are more often needed when the cell must grow on a new carbon or nitrogen source than other genes are. This is
  the first theory-derived capacity-condition prediction to pass a pre-registered test in organisms held out from
  its choice.
- **How strong it is:** the effects are small (median rank-biserial about +0.05). The margin is one organism: 12 of
  15 is the minimum for p < .05, and WCS417 counts as positive with an effect of +0.002. Only 5 of 15 pass alone.
  The direction is consistent; the size is modest.
- **What it is not:** H1 is close to known physiology (catabolite and nitrogen regulators control nutrient
  switching). It shows the capacity mapping is coherent across bacteria, not a new biological discovery. It is
  post hoc in origin (chosen on four organisms; see the prereg).
- **H2 fails.** Cell-envelope genes are not consistently more stress-specific than other genes (7 of 15). The
  pooled Fisher p is small because of a few strong organisms, but the pre-registered rule is the sign test.
  Earlier R1 (the same test) was mixed; across 19 organisms it does not generalise.
- **H3 fails.** The Skin/Watcher crossover leans the predicted way (10 of 15) but is not consistent enough.
- Net: one of three revised predictions holds out of sample. The theory's Watcher, read as "the capacity needed to
  switch mode when the environment changes", predicts which genes matter under nutrient shifts in held-out
  bacteria. Its Skin predictions do not generalise.
