# Catalogue of failed and unreplicated predictions

This file gathers in one place every pre-registered prediction that failed, did not replicate, or was withdrawn.
Each row comes from a results file in `analysis/`; the numbers are copied, not recomputed. A fail falsifies the
prediction **under its mapping or simulation setup**. It does not say whether the mapping, the model or the theory
is at fault. No row here touches a Lean theorem: the theorems hold under their stated assumptions, and these rows
test whether real or simulated systems meet those assumptions.

## Real systems (mapped capacities)

| System | Prediction | Result | Assumption that failed or is in doubt | Source |
|---|---|---|---|---|
| US banks, FDIC 2001–2026 | B1, B1c: Brake U-shape (middle brake gain fails least) | Inverted: middle tercile fails most (low .028, mid .095, high .043) | Brake = loan cut after charge-offs; window theorem applies to banks | `analysis/real_banks/RESULTS_banks_2026-11-28.md` |
| US banks | B2: delayed braking fails more | Fail | Brake delay mapping | same |
| US banks | B3a, B3b: timely Watcher delays death but does not prevent it | Fail | Watcher = provision timeliness | same |
| US banks | B4: time to death ∝ X²/a² | Slope 0.19, not 1 | Diffusive-shock model of equity | same |
| US listed firms | F1, F2 | Both fail | Firm capacity mapping | `analysis/real_firms/` |
| *P. stutzeri* RCH2, *Marinobacter*, *Phaeobacter* | R2: stress needs sensing more than switching does | Fails in all four organisms (reversed) | Stress-Watcher mapping | `analysis/real_ecoli/` (`*_rch2_*`, `*_repl_*`) |
| *Marinobacter*, *Phaeobacter* | R3 replication: cell wall needed more under persistent stress | Fails to replicate (p = 0.42, 0.054) after passing in RCH2 | Skin mapping generalises across organisms | `analysis/real_ecoli/` (`*_repl_*`) |
| 15 held-out bacteria | H2: cell-wall genes stress-specific | 7 of 15, fail | Skin specificity | `analysis/real_ecoli/` (`*_multi_*`) |
| 15 held-out bacteria | H3: crossover pattern | 10 of 15, fail | Crossover between capacities | same |
| 20 bacteria | C1, C2: knockouts grow better where the capacity is not needed | 7 of 9 each, sign p = 0.090, fail; proxy weak | **Fixed upkeep cost** | `analysis/real_ecoli/` (`*_cost_*`) |
| Yeast deletions, 28 conditions | H1 transfer; Watcher cost on growth (YC) | Sanity check failed; H1 leaned wrong way; YC p = 0.26 | Transfer to eukaryotes; fixed upkeep cost | `analysis/real_yeast/` |
| *E. coli* and *B. subtilis* mismatch-CRISPRi | Threshold shape "flat, then drop" | Fails in *E. coli* (24 of 86 genes), passes in *B. subtilis* | Buffer shape is universal | `analysis/real_crispri_hawkins/` |
| *E. coli* Keio, LB vs M63 | Deleting an unneeded capacity speeds growth | Fail (p = 0.45) | **Fixed upkeep cost** | `analysis/real_keio_growth/` |
| *E. coli* Keio | Post hoc: repressor deletions grow slower | Fail | Revised cost assumption | `analysis/real_keio_repressor/` |
| *A. baylyi* knockouts | Watcher dies before Skin | Reversed: regulators die later (6.18 h, p = 0.98) | Failure order of capacities | `analysis/real_depletion_speed/` |

Not counted (instrument failed its sanity check): *E. coli* keyword mapping E1–E3; the yeast H1 confirm half.

## Simulations (pre-registered; no real system involved)

| Experiment | Failed rows | Note | Source |
|---|---|---|---|
| Coupled stochastic (600 environments) | H4b, H7, H8 latency trend, H12, H13a (did not replicate) | 16 of 21 rows passed; dev funding-order claim withdrawn | `analysis/coupled_stochastic/RESULTS_stochastic_2026-11-24.md` |
| Coupled, average case | Several | Worst-case necessity did not always appear as average-case necessity (53.7% of worst-case-necessary pairs are not necessary on average) | `analysis/coupled/` |
| Sensing (threshold M*) | P2, P3, P5, P6, P8 | 4 of 9 passed; memory helped nowhere predicted | `analysis/sensing/RESULTS_sensing_2026-11-26.md` |
| Emergence (evolved vs five-organ) | E4 | Evolved nets used action-outcome memory, not the cue | `analysis/emergence/RESULTS_emergence_2026-11-26.md` |
| Open-ended recursive viability | 6 of 12 | Watcher × reviser interfered; a generalist existed | `analysis/open_ended/` |
| Learned world–self model; traps; access battery | G3; T8; B7 | Thresholds set after dev, so these are replications | each `RESULTS_*.md` |
| Coevolution | Claim withdrawn | "Reconfiguration beats every fixed configuration" withdrawn; only two fixed agents were beaten | `analysis/coevolution/RESULTS_coevolution_2026-11-23.md` |

## What the pattern says

1. **Fixed upkeep cost is the most clearly falsified assumption.** Every cost test in bacteria and yeast fails. The
   data fit cells that switch unneeded capacities off. The Lean cost results still hold, but their cost model does
   not match these organisms.
2. **The Brake and stress-Watcher mappings fail across banks, firms and bacteria.** This is a failure of the
   five-organ architecture as mapped, not of the general viability theorems, which make no claim about
   which capacities a bank or cell has.
3. **Worst-case necessity is not average-case necessity.** A capacity the theorems prove necessary in the worst
   case is often not needed in typical random environments.
4. **What passed is narrow and close to known biology:** regulation when switching nutrient source (15 bacteria),
   lower cost of partial loss under low demand (CRISPRi), Skin knockouts dying later (*A. baylyi*).

## Not yet tested

The adapt-or-fail interaction from `IntegratedGrow.unified` and `Domains.lean` (systems whose reserve covers the
worst-case shift survive without detection; the rest need detection) has never been tested on real data. A
prospective draft is at `analysis/prospective_banks/PREREG_DRAFT_prospective_banks.md` (not frozen).
