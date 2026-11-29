# Pre-registration: shape and timing of the response to graded capacity loss, Hawkins et al. 2020 (2026-11-29)

Status: written and frozen (with `threshold_tests.py`) before any fitness value was read. Seen before writing:
sheet names, column headers, the preface sheets, the first two rows of each sheet with every number masked, and the
paper's text. The paper's text says expression-fitness curves "vary widely from linear to bimodal", that cofactor
synthesis genes are robust to low knockdown ("once this buffer is overcome, fitness decreases linearly"), and that
translation genes respond roughly linearly. So the direction of K1 is partly known from the authors' reading; K1 is
a quantitative check of the model's reading across all genes, not a new discovery. Nothing was seen about K2.

Label: real system, mapped capacities. Data: `DATA.md`. An essential gene is a capacity; a CRISPRi guide with
mismatches removes part of it. The x axis of Table S5 is the authors' model-predicted relative knockdown (sgRNA
activity relative to the perfect-match guide; 1 = full knockdown), not a measured protein level.

## Model reading
Buffer view of `analysis/coupled_stochastic` (viability is lost when delivered capacity falls below demand; the
phase boundary is near g = 1), as in `../real_crispri/PREREG_crispri_2026-11-29.md`:
- Shape. A capacity held with spare above demand loses nothing until the spare is used up, then falls. So fitness
  against knockdown should be flat and then drop (lie above the straight line joining its ends), not drop and then
  flatten. A linear response is the no-spare case.
- Timing. Capacity removed at time 0 is not lost at once: what is already stored has to run out
  (time to failure grows with the store). So the fitness cost of a knockdown should be smaller in the first window
  after induction (0 to 10 doublings) than later (the 10-15 doubling window), compared with non-targeting controls.

## Data used
- K0, K1: Table S5 (`supplement-6`), sheets "binned fitness medians (eco)" and "(bsu)": per gene, median fitness in
  17 bins centred at predicted knockdown 0.10, 0.15, ..., 0.90. Gene name from the matching
  "ontological annotations" sheet (joined on `eck_tag` for E. coli, `locus_tag` for B. subtilis).
- K2: Table S3 (`supplement-4`), E. coli only. Early = "relative fitness (eco data)", late = "10-15 relfit (eco)",
  joined on (`variant`, `original`); controls = "relative fitness (eco controls)" joined with
  "10-15 relfit (eco controls)" on `variant`. Targeting guides need `family_retained` true and a finite
  `relative fitness (mean)` in both windows.

## Split
Genes by sha256 of the gene name (UTF-8, as written); first byte even = dev (bug fixing only, `DEVLOG_threshold.md`),
odd = confirm. Control guides by sha256 of `variant`, same rule.

## Measures
Per gene curve f(x) over finite bins. Usable: at least 9 finite bins, first finite x ≤ 0.20, last finite x ≥ 0.80.
Ends: f_lo = f(first), f_hi = f(last); drop D = f_lo - f_hi.
Curvature index CI = mean over finite bins of (f(x) - chord(x)) / D, where chord is the straight line through
(first, f_lo) and (last, f_hi). CI > 0: flat then drop (buffer). CI < 0: drop then flat.
Per guide (K2): d = late - early.

## Hypotheses (confirm half)
| ID | Prediction | Test |
|---|---|---|
| K0 | sanity, per organism: stronger predicted knockdown lowers fitness, D > 0 | one-sided sign test over usable genes |
| K1e | E. coli: CI > 0 | one-sided sign test over usable genes with D ≥ 0.2 |
| K1b | B. subtilis: CI > 0 | same |
| K2 | E. coli: d(affected targeting guides) < d(controls) | one-sided Mann-Whitney |

Affected targeting guide: min(early, late) < 0.9 (symmetric in the two windows). alpha = 0.05 for each test. If K0
fails for an organism, its K1 is "invalid". K2 has no separate sanity test; it is reported "underpowered" if fewer
than 100 affected guides or 100 controls are in the confirm half. Reported, not used for the verdict: counts, median
CI, share of genes with CI > 0.1 / |CI| ≤ 0.1 / CI < -0.1, Wilcoxon signed-rank on CI, median d per group,
rank-biserial effect.

## Known limits
The x axis is predicted, not measured, knockdown; prediction error flattens curves toward linear and blurs
thresholds, so K1 is biased against the prediction. A buffer shape also follows from known physiology
(transcriptional derepression, excess enzyme), so a pass shows the mapping is coherent, not that the theory is
needed. K2: the early window also includes the time dCas9 takes to accumulate after induction, which gives the same
direction without any stored capacity; the two cannot be separated with these data. Two organisms, LB only, about
250 essential genes each.
