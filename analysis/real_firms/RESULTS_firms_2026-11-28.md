# Results: Brake predictions on US listed-firm bankruptcies (confirm half, 2026-11-28)

Pre-registration: `PREREG_firms_2026-11-28.md` (sha256 4870409…). Script `firm_tests.py`, frozen after one bug fix
(DEVLOG). Output: `firm_confirm.json` (dev: `firm_dev.json`). Label: real system, mapped capacities.

Confirm half: 3,095 firms, 243 failures (Chapter 7/11 the following year).

| ID | Prediction | Failures / n (rate) | p | Verdict |
|---|---|---|---|---|
| F0 | low equity ratio fails more (sanity) | low 173/1032 (.168), mid 47/1031 (.046), high 23/1032 (.022) | < 1e-15 | pass |
| F1 | Brake U-shape in cost elasticity b after a revenue fall | low 40/290 (.138), mid 42/289 (.145), high 30/289 (.104) | .65, .95 | **fail** |
| F2 | delayed cost response fails more than immediate | immediate 80/680 (.118), delayed 8/74 (.108) | .66 | **fail** |

Dev gave the same pattern (F1 mid .150 vs .133/.113; F2 .143 vs .127, p .43), so this is not noise in one half.

## Reading
- The firm data give no sign of the Brake window. The middle tercile of b, roughly cost elasticity 0.5–0.96, has
  the highest failure rate, not the lowest. The high-b tercile (costs cut at least in proportion to revenue) has the
  lowest, which is the opposite of "too much brake diverges".
- The delayed group is small (74), but its rate is below the immediate group's, so the prediction is not merely
  underpowered.
- Under this mapping, both Brake predictions are **falsified** for listed firms. Three things could be at fault:
  - the annual three-year window is too crude to measure a gain;
  - operating expenses are not the firm's control variable;
  - the window theorem does not transfer to firms.
  This test cannot tell them apart.
