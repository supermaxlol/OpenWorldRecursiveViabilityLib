# Pre-registration: H1 and the Watcher cost in yeast (2026-11-29)

Status: written and frozen (with `yeast_tests.py`) before any per-gene growth value or z-score was tabulated.
Seen before writing: column headers of all files; the per-condition FDR thresholds (Additional file 4, summary
values, not per gene); two raw growth values printed by accident while checking layout (YAL002W, YAL004W, first
column); a frequency count of the first column of the wild-type file (wild-type glucose-ammonium values only);
counts of genes per GO slim term. No deletion-strain value was compared with any class.

Label: real system, mapped capacities. Data: VanderSluis et al. 2014, Genome Biology 15:R64 (prototrophic
*S. cerevisiae* deletion collection, colony growth rates in 4 carbon x 7 nitrogen sources). See `DATA.md`.

## Why this test
H1 (Watcher genes are more often needed on a new carbon or nitrogen source) passed in 15 held-out bacteria
(`../real_ecoli/RESULTS_multi_2026-11-29.md`). It is now a fixed prediction. This asks whether it transfers to a
eukaryote, with a different annotation system and a different measurement (growth rate, not pooled fitness).
It also gives the first cost test on a measured growth rate. H1 is close to known physiology (nitrogen catabolite
and glucose repression regulators); a pass shows the mapping carries over, not a new discovery.

## Classes (SGD GO slim mapping, by ORF; not exclusive)
- Watcher: process "signal transduction" or function "DNA-binding transcription factor activity".
- Skin: process "cell wall organization or biogenesis" or component "cell wall" (not tested; excluded from Other).
- aa (sanity class): process "amino acid metabolic process".
- Other: ORFs in the growth data with at least one GO slim entry and in none of the three classes.

## Measures (per gene)
- rN: share of the 20 z-score conditions (Additional file 3; every one is a carbon and/or nitrogen source other
  than the default glucose + ammonium) with z at or below that condition's FDR 10% "slow" threshold
  (Additional file 4). Conditions with a missing z or threshold are skipped; a gene needs 10 or more.
- g (cost): in the default medium (glucose + ammonium replicate columns present in both Additional files 1 and 2),
  growth rate divided by the median wild-type rate in the same column; g = median over columns; a gene needs 3 or
  more columns. Model reading: the Watcher has an upkeep cost paid even when the environment does not change, so
  removing it should help, or hurt less than average, in the default medium.

## Split
Genes, by sha256 of the ORF name: first byte even = dev (bug fixing only, logged in `DEVLOG_yeast.md`), odd =
confirm. Hypotheses, classes and pass rules are final.

## Hypotheses (confirm half), one-sided Mann-Whitney, alpha 0.05, rank-biserial reported
| ID | Prediction |
|---|---|
| Y0 | sanity: rN(aa) > rN(Other). If Y0 fails, Y1 is "invalid", not a pass or fail |
| Y1 | rN(Watcher) > rN(Other) (H1 transferred) |
| YC | g(Watcher) > g(Other) (Watcher cost) |

## Known limits
One organism, so no across-organism replication; annotation-based classes; colony-size growth on agar; no stress
conditions in the z-score set, so H2/H3 cannot be tested; no sanity check exists for the cost measure, and YC
competes with the general rule that deleting a regulator often slows growth.
