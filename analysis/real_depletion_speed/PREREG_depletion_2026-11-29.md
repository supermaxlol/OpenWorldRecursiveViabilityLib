# Pre-registration: time to death after loss of a capacity, Gallagher et al. 2020 (2026-11-29)

Status: written and frozen (with `depletion_tests.py`) before any number in the dataset was read. Seen before
writing: the sheet's header rows, the first three data rows with every number masked, and the count of genes in
each "Functional processes" category (text only). Not read: the paper's text, abstract or supplement PDF.
**Disclosure:** a web-search snippet about this paper said insertions in `lnt` (lipoprotein N-acyltransferase, an
envelope gene in the Skin class below) "were only lost after 18 h, reflecting more modest depletion sensitivity".
That is one gene of the Skin class, seen before freezing, pointing in the predicted direction.

Label: real system, mapped capacities. Data: `DATA.md` (Gallagher LA, Bailey J, Manoil C, PNAS 117:18010, 2020,
Dataset S1). *Acinetobacter baylyi* ADP1, transformation Tn-seq (TFNseq): an essential gene is knocked out at time
0 and the mutant pool is followed for 2 to 16 h. This is a direct intervention with a measured time to failure.

## Model reading
`analysis/coupled_stochastic` (RESULTS 2026-11-24, failure response under delay, g ≥ 1): when one capacity is
removed mid-run, median time to death afterwards is Brake 94, Memory 107, Watcher 154, Spotlight 162, Skin 190.
Skin is the slowest to kill. Its removal barely changes survival in the model; its loss is felt late.
Only two capacities have a defensible mapping onto essential genes:
- Skin (barrier) = cell envelope: categories containing any of "LPS synthesis", "LPS transport", "PG synthesis",
  "Lipoprotein production", "OMP localization", "Phospholipid synthesis".
- Watcher (sensing and regulation) = categories containing "General regulators".
Brake, Memory and Spotlight are not mapped (no clean counterpart among essential genes); they are not tested.
A gene whose category list hits both Skin and Watcher counts in neither.

## Measure
Column "Time to 2X dpln rel to pre-tfm", hours (time for the mutant's reads to fall to half). Primary trial (column
AP) is used for verdicts; secondary trial (AR) is reported. Values are parsed as floats; +Inf is kept (ranked
slowest), -Inf ranked fastest, NaN or non-numeric dropped. Larger = slower death.

## Split
Genes by sha256 of the `Locus` string (UTF-8); first byte even = dev (bug fixing only, `DEVLOG_depletion.md`),
odd = confirm.

## Hypotheses (confirm half), one-sided Mann-Whitney, alpha 0.05 each
| ID | Prediction |
|---|---|
| D1 | time(Skin) > time(Rest), Rest = all genes in neither mapped class |
| D2 | time(Skin) > time(Watcher) |

Watcher vs Rest is not predicted (the model puts the Watcher between unmapped organs) and is reported only.

Fewer than 10 genes in a class in the confirm half = "underpowered". Reported, not used for verdicts: counts,
medians, rank-biserial, the same tests on the secondary trial and on both halves pooled, and median time per
category.

## Known limits
Organ mapping is coarse and chosen by me; all genes are essential, so every class dies eventually and only order
is tested. Depletion speed depends on protein stability and abundance, which the model does not represent
directly (the model's "store" view, `../real_crispri_hawkins/`, predicts slower death for larger stores, which
would also favour envelope enzymes if they are abundant). One organism, one medium. One gene of the Skin class was
seen (above).
