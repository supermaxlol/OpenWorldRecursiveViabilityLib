# Results: H1 and the Watcher cost in yeast, confirm half (2026-11-29)

Pre-registration `PREREG_yeast_2026-11-29.md`; script `yeast_tests.py`; frozen before dev (`FROZEN_yeast.sha256`;
data hashes `data/SHA256SUMS`; both checked OK before the confirm run). Dev half: `DEVLOG_yeast.md`, no changes.
Output `yeast_confirm.json`. Label: real system, mapped capacities.

| ID | Prediction | n (class / Other) | p | Rank-biserial | Verdict |
|---|---|---|---|---|---|
| Y0 | sanity: aa genes more often slow on new nutrient sources than Other | 61 / 2114 | 0.33 | +0.03 | **fail** |
| Y1 | H1: Watcher genes more often slow on new nutrient sources than Other | 136 / 2114 | 0.78 | -0.04 | **invalid** (Y0 failed) |
| YC | Watcher deletions grow relatively faster in the default medium than Other | 136 / 2113 | 0.26 | +0.03 | **fail** |

Dev half, for comparison (not a verdict): Y0 p .021 (+.14), Y1 p .35 (+.02), YC p .39 (+.01).

## Reading
- **Y1 is invalid under the frozen rule**: the sanity check failed in the confirm half, so the test could not be
  scored. It also leaned the wrong way (-0.04), and was null in the dev half (+0.02). In this yeast data there is
  no sign that H1 transfers: Watcher-mapped genes are not more often needed on new carbon or nitrogen sources.
- The sanity failure means the defect measure (z at or below the FDR 10% slow threshold, counted over 20
  conditions) separates even amino-acid genes weakly here. One possible reason (not checked) is that the z-scores
  measure departure from expected growth in each condition, so genes slow everywhere may not score. This was not
  checked before freezing and is noted, not fixed.
- **YC fails**: in the default medium, Watcher deletions do not grow relatively faster than other deletions.
  This is the first cost test on a measured growth rate, and it gives no support to the Watcher upkeep-cost claim.
- So H1 is supported in bacteria (15 held-out organisms, small effect) but did not transfer to yeast under this
  measure. The theory's one passing real-system prediction is, so far, bacteria-specific or measure-specific.
