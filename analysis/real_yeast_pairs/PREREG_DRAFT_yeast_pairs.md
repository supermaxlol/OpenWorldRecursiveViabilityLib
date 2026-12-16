# DRAFT pre-registration: redundant capacities in yeast double knockouts

Status: **DRAFT. Not frozen.** Freezing (chmod 444 plus SHA-256 in `FROZEN_yeast_pairs.sha256`)
needs the owner's approval. No interaction data have been downloaded. Data must not be fetched
until this file is frozen.

## Why this test

The Lean model (`Resources/Redundancy.lean`) says a capacity served by two or more covering routes
hides every single loss and shows its need only when its routes are lost together. Our earlier
single-knockout tests (see `FAILED_PREDICTIONS.md`) could not see such a capacity. A pair test can.

The literature review (`LIT_REVIEW_redundancy.md`) shows that the general pattern is already known:
negative interactions concentrate in pairs of genes with a shared function. So this test does
**not** ask whether redundancy exists. It asks whether the framework's named capacities (Watcher,
Skin) behave as redundant capacities **more than other GO slim classes of similar size do**. That
is a test of our mapping. A pass would mean only that the mapping picks out unusually buffered
classes. A fail falsifies the mapping, not the redundancy model.

## Data (to fetch only after freeze)

- Costanzo et al. 2016, Science 353:aaf1420, SGA genetic interaction data from TheCellMap
  (thecellmap.org) or the Boone lab supplement. Files: ExE, NxN and ExN/NxE. Record the URL, the
  date and a SHA-256 for each file in `DATA.md` at download.
- Expected fields, to be confirmed at download (the mapping below is fixed before any value is
  read): query ORF, array ORF, genetic interaction score ε, p-value, query single mutant fitness,
  array single mutant fitness, double mutant fitness.
- GO slim classes: reuse `analysis/real_yeast/data/sgd_go_slim_mapping.tab` exactly as hashed in
  `analysis/real_yeast/data/SHA256SUMS`. No new download of the mapping.

## Classes (unchanged from `PREREG_yeast_2026-11-29.md`)

- Watcher: process "signal transduction" or function "DNA-binding transcription factor activity".
- Skin: process "cell wall organization or biogenesis" or component "cell wall".
- Comparison classes: every other GO slim *process* term with between 50 and 600 ORFs present in
  the interaction data (fixed after download from gene lists only, before any ε is read).

## Pairs

- A pair is one query/array record with distinct ORFs. If a pair appears more than once (for
  example in two files or with two alleles), keep the record with the smallest p-value. Ties go to
  the first in file order.
- Temperature-sensitive alleles of essential genes (ExE, ExN/NxE) are included. A sensitivity run
  using NxN only is reported but does not decide any prediction.
- Within-class pair: both ORFs in class C. Across pair for C: exactly one ORF in C.
- Negative interaction: ε < -0.08 and p < 0.05 (the intermediate cutoff used by Costanzo et al.
  2016; to verify against the paper at download, before any ε is read).

## Split

Pairs are split by the SHA-256 of the sorted ORF pair "ORF1|ORF2". First byte even = dev. Dev is for
fixing bugs only, and every change is logged in `DEVLOG_yeast_pairs.md`. The analysis script is
hashed before the confirm half is run. Only confirm-half results count.

## Statistic

For class C, let E(C) be the enrichment ratio: the negative-interaction rate among within-C pairs,
divided by the rate among across-C pairs.

## Predictions

| ID | Prediction | Pass rule |
|---|---|---|
| P0 | sanity: within-class pairs are more often negative than across pairs, pooled over all comparison classes | pooled ratio > 1, one-sided Fisher p < 0.01. If P0 fails the test is "invalid", not a pass |
| P1 | Watcher redundancy: E(Watcher) ranks above the median of E over comparison classes | E(Watcher) above the 50th percentile, and its own within-vs-across Fisher test p < 0.05 |
| P2 | Skin redundancy: same rule for Skin | as P1 |
| P3 | invisible singles: among negative within-class pairs, the fraction with both single fitnesses ≥ 0.9 is higher for Watcher plus Skin than for comparison classes pooled | one-sided Fisher p < 0.05 |

A fail on P1 or P2 falsifies that class under this mapping. P3 is reported for the pooled named
classes only.

## Limits stated before the data

- P0 is known biology (Kelley and Ideker 2005; Costanzo 2016). It is a sanity check, not a result.
- Pairs are not independent (genes recur across many pairs). Fisher p-values are therefore
  optimistic. A gene-level permutation (shuffle class labels across ORFs, 2,000 draws, seed 20261210)
  is reported for P1 and P2 as a check. If the permutation p is above 0.05 while Fisher passes, the
  result is reported as "fragile".
- The test cannot tell redundancy from feedback masking. Both predict mild singles.
- Comparison classes overlap. Overlap is reported, not removed.

## What is not claimed

No result here says the Lean theorem is true of yeast. "Lean-verified" refers only to the model
statements.
