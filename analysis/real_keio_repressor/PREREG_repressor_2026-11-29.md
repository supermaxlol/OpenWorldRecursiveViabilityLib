# Pre-registration: cost of capacities forced on, Keio repressor vs activator deletions (2026-11-29)

Status: written and frozen (with `repressor_tests.py`) after the Keio measured-cost test
(`../real_keio_growth/RESULTS_keio_cost_2026-11-29.md`) and before any growth value was read for the classes below.
**Disclosure:** the same growth data were used there. The union class "Transcription regulation" (KW-0805), which
contains most repressors and activators, was seen in both halves and both media: median r about equal to Other
(LB confirm 1.534 vs 1.540, M63 confirm 0.675 vs 0.679; dev similar). The repressor-only and activator-only subsets
were not looked at. This hypothesis was chosen after the G1 fail, so it is a revised, post hoc prediction tested on
partly seen data, not an independent test. Label: real system, mapped capacities.

## Revised model reading
G1 failed: removing an unneeded capacity gives no growth gain, which fits a cell whose Watcher switches unneeded
capacities off (so their upkeep is near zero). The revised reading says upkeep is paid only while a capacity is
on. Deleting a repressor forces its targets on when they are not needed, so it should cost growth. Deleting an
activator leaves its targets off, so it should cost little where they are not needed. Prediction in LB and in M63:
repressor deletions grow slower than Other and slower than activator deletions.

## Classes (UniProt UP000000625, JW identifiers; files in `data/`)
Rep = KW-0678 (Repressor) and not KW-0010 (Activator). Act = KW-0010 and not KW-0678. Dual-role genes are excluded.
Other = strains in none of KW-0678, KW-0010, KW-0805, KW-0028, KW-1005, KW-0975, KW-0145, KW-0961 (the earlier
classes, so Other matches the earlier test).

## Measures and split
Exactly as in `../real_keio_growth/PREREG_keio_cost_2026-11-29.md`: per strain and medium, median r over replicate
curves with finite r and `indicator_r` not containing 2, at least 2 curves; split by sha256 of gene name, even = dev
(bugs only), odd = confirm.

## Hypotheses (confirm half), one-sided Mann-Whitney, alpha 0.05 each
| ID | Prediction |
|---|---|
| Q1 | LB r(Rep) < r(Other) |
| Q2 | LB r(Rep) < r(Act) |
| Q3 | M63 r(Rep) < r(Other) |
| Q4 | M63 r(Rep) < r(Act) |
Sanity: G0 of the earlier test (passed). Fewer than 15 strains in a class = "underpowered". Reported: medians,
rank-biserial, K.

## Known limits
Post hoc and on partly seen data (above). Keyword roles are coarse; many regulators both repress and activate
different targets; a repressor deletion may cost because of what its targets do, not their upkeep; no wild type.
