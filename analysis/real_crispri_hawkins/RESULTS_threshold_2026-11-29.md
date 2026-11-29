# Results: shape and timing of the response to graded capacity loss, confirm half (2026-11-29)

Pre-registration `PREREG_threshold_2026-11-29.md`; script `threshold_tests.py`; both frozen before dev
(`FROZEN_threshold.sha256`; it and `data/SHA256SUMS` checked OK before the confirm run). Output
`threshold_confirm.json`; dev half in `DEVLOG_threshold.md`. Data: Hawkins et al. 2020 (`DATA.md`), not
redistributed; `fetch_data.sh` downloads it. Label: real system, mapped capacities.

| ID | Prediction | Result | Verdict |
|---|---|---|---|
| K0 | sanity: stronger predicted knockdown lowers fitness | E. coli 126/131 genes, p 1e-31; B. subtilis 130/130, p 7e-40 | pass (both) |
| K1e | E. coli: fitness flat, then drops (CI > 0) | 24/86 genes, p 1.00, median CI -0.046 | **fail** |
| K1b | B. subtilis: same | 81/120 genes, p 8e-5, median CI +0.060 | **pass** |
| K2 | E. coli: knockdown costs more in the later window than in the first 10 doublings, against controls | median late-minus-early -0.197 (4965 affected guides) vs +0.001 (440 controls), p 8e-28, rank-biserial +0.31 | **pass** |

Shape shares, reported only (genes with drop ≥ 0.2): E. coli 3.5% clear buffer (CI > 0.1), 73% near linear
(|CI| ≤ 0.1), 23% drop then flatten (CI < -0.1). B. subtilis 33%, 58%, 9%.

## Reading
- **K1 splits by organism.** In B. subtilis most curves lean flat-then-drop, as the buffer reading predicts. In
  E. coli they do not: most are near linear and the rest bend the other way (an early drop that then levels off).
  The pre-registered verdicts are one pass and one fail, so the threshold-shape prediction does not hold in general.
  Two things weaken the reading further. Predicted (not measured) knockdown blurs shapes toward linear, which works
  against the prediction in both organisms. And the authors' text already said shapes run "from linear to bimodal",
  so K1b is a check of their reading, not a new finding.
- **K2 passes strongly.** After CRISPRi is switched on, a knockdown's fitness cost is much larger in the later window
  than in the first 10 doublings; control guides show no change. This is the direction of the model's
  "stored capacity runs out first" reading. But the early window also includes the time dCas9 takes to build up
  after induction, which predicts the same direction with no stored capacity at all. These data cannot separate the
  two, so K2 is consistent with the buffer reading, not evidence for it over the simpler explanation.
- Net for the failure-response part of the goal: delayed onset is consistent with the theory (with a strong
  alternative explanation); threshold shape holds in one of two bacteria and fails in the other.
