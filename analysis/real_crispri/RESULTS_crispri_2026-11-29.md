# Results: response to graded capacity loss, CRISPRi titration, confirm half (2026-11-29)

Pre-registration `PREREG_crispri_2026-11-29.md`; script `crispri_tests.py`; frozen before dev
(`FROZEN_crispri.sha256`; data hashes `data/SHA256SUMS`; both checked OK before the confirm run). Dev log
`DEVLOG_crispri.md` (no changes). Output `crispri_confirm.json`. Label: real system, mapped capacities.

| ID | Prediction | Genes in predicted direction | Sign p | Wilcoxon p | Median | Verdict |
|---|---|---|---|---|---|---|
| F0 | sanity: perfect-match guides knock down more than single-mismatch guides (glucose) | 32 / 38 | 1e-5 | 9e-7 | +0.035 | **pass** |
| F1 | the same partial knockdown costs less relative growth on glycerol (lower demand) than on glucose | 25 / 37 | **0.024** | 0.027 | +0.045 | **pass** |

Dev half, for comparison (not a verdict): F0 36/46, p 8e-5; F1 29/49, p 0.13, median +0.046.

## Reading
- **F1 passes**: across 37 held-out essential genes, a partial knockdown costs about 0.045 less normalised growth on
  glycerol than on glucose, for 25 of 37 genes. This is the first pre-registered test of a failure-response
  prediction on a real system, and it went the predicted way.
- **How strong it is:** modest. The dev half leaned the same way with a similar median but did not reach p < .05
  (29/49). Together, 54 of 86 genes lean the predicted way. The effect is a few percent of growth.
- **What it is not:** the prediction is close to known physiology (bacterial growth laws: slower growth needs less
  of each core machine per unit time). The test shows the model's buffer reading of partial capacity loss is
  consistent with real data, not that it predicts something new. Glycerol and glucose differ in more than growth
  rate, and the normalisation is the paper's (each medium relative to its own controls).
- Not tested: the threshold shape of the dose response and time to death after full loss (see the prereg).
