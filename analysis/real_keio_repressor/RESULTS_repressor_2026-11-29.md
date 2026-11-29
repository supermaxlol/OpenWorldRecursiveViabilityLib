# Results: cost of capacities forced on (repressor vs activator deletions), confirm half (2026-11-29)

Pre-registration `PREREG_repressor_2026-11-29.md` (post hoc after the Keio G1 fail, on partly seen data; see its
disclosure); script `repressor_tests.py`; both frozen before dev and hash-checked before confirm. Label: real system,
mapped capacities. Data as in `../real_keio_growth/DATA.md` plus UniProt KW-0678, KW-0010 (CC BY 4.0).

| ID | Prediction | Median r (Rep vs comparison) | p | Verdict |
|---|---|---|---|---|
| Q1 | LB: repressor deletions slower than Other | 1.533 vs 1.540 (45 vs 1679) | 0.54 | **fail** |
| Q2 | LB: slower than activator deletions | 1.533 vs 1.546 (45 vs 48) | 0.55 | **fail** |
| Q3 | M63: slower than Other | 0.675 vs 0.679 | 0.23 | **fail** |
| Q4 | M63: slower than activator deletions | 0.675 vs 0.679 | 0.29 | **fail** |

Dev half: all four fail too (p 0.34 to 0.70). Rank-biserial effects are all within ±0.07.

## Reading
The revised reading ("upkeep is paid only while a capacity is on, so forcing it on costs growth") also fails.
Deleting a repressor, deleting an activator and deleting an unrelated gene give the same growth rate in both media.
Together with G1-G4, upkeep cost of regulated or unneeded capacities is not detectable in these growth rates at
all, at a resolution of about 1-2% of r. The cost clause of the goal is unsupported on every real dataset tried
(five tests), and this one was the most favourable kind of test (post hoc, chosen to fit the previous fail).
