# Pre-registration: revised capacity predictions in 16 unseen bacteria (2026-11-29)

Status: written and frozen (with `multi_tests.py`) before any fitness value of the 16 organisms below was read.
What had been seen before writing: for all Fitness Browser organisms, the count of stress and carbon/nitrogen
experiments and the count of genes in each curated SEED class (no fitness values).

The label is "real system, mapped capacities". Bacteria are real; the mapping of SEED classes to model capacities
is an assumption, the same as in `PREREG_rch2_2026-11-29.md`:
Watcher = "Regulation and Cell signaling", Skin = "Cell Wall and Capsule", sanity class = "Amino Acids and
Derivatives".

## Why these hypotheses are revised, and where they came from
The original predictions failed (E. coli E2/E3, RCH2 and replication R2, R3 not replicated). The revised
hypotheses were chosen after looking at four organisms already used: Keio, psRCH2, Marino and Phaeo
(`explore_seen.py`, all experiments, both halves). There they gave, as one-sided Mann-Whitney p (rank-biserial):

| | Keio | psRCH2 | Marino | Phaeo |
|---|---|---|---|---|
| H1 | .021 (+.09) | .011 (+.14) | .002 (+.11) | .77 (-.05) |
| H2 | .0001 (+.16) | .015 (+.16) | .028 (+.10) | .039 (+.13) |
| H3 | .025 (+.15) | .019 (+.24) | .37 (+.03) | .13 (+.14) |

So they are **post hoc in origin**. This test only asks whether they hold in organisms not used to choose them.
None of the four organisms above is in the test set.

Model reading: the Watcher is the capacity needed when the environment departs from the default and the system
must switch mode (here: grow on a new carbon or nitrogen source). The Skin is the capacity that blocks hazards
(here: stress compounds). H3 is the crossover: each capacity is relatively more needed in its own kind of
condition. H1 and H2 are close to known bacterial physiology (regulators control catabolic switching; envelope
genes protect against antibiotics and metals). A pass would show that the capacity mapping is coherent across
organisms, not a new biological discovery.

## Organisms
All Fitness Browser organisms with ≥ 40 stress and ≥ 40 carbon/nitrogen experiments, ≥ 20 annotated Skin genes
and ≥ 20 annotated Watcher genes, excluding the four above: Btheta, Burkholderia_OAS925, Caulo, Cola, Dino, DvH,
MR1, MycoTube, Pedo557, SB2B, WCS417, acidovorax_3H11, pseudo1_N1B4, pseudo3_N2E3, pseudo5_N2C3_1,
pseudo6_N2E2. (Excluded on annotation counts: Bifido, Methanococcus_S2.)

## Measures (per gene, per half)
rS = share of stress experiments with fit < -1 and t < -4; rN = the same for carbon/nitrogen source experiments;
d = rS - rN. "Other" = genes in none of the three classes.

## Split
Dev = experiments with even `num` (bug fixing only); confirm = odd `num`. Changes after freezing are logged in
`DEVLOG_ecoli.md`. Hypotheses, eligibility rules and pass rules are final.

## Hypotheses (confirm half), one-sided Mann-Whitney per organism
| ID | Prediction |
|---|---|
| H0 | sanity: d(Other) > d(amino acid). An organism whose H0 p ≥ 0.05 is dropped before H1-H3 are scored |
| H1 | rN(Watcher) > rN(Other) |
| H2 | d(Skin) > d(Other) |
| H3 | d(Skin) > d(Watcher) |

An organism is also dropped if fewer than 20 Skin or 20 Watcher genes have fitness data in the confirm half.

## Pass rule (one per hypothesis, across organisms)
Primary: one-sided sign test on the number of eligible organisms with rank-biserial > 0, p < 0.05. With 16
organisms that needs 12 of 16 in the predicted direction. If fewer than 8 organisms are eligible, the result is
"underpowered". Also reported, not used for the verdict: Fisher's combined p and the count passing individually.

## Known limits
Annotation-based classes; SEED coverage differs by organism; fitness defects are counts of strong phenotypes, not
costs in energy or growth rate; observational knockouts, not graded capacity removal; experiments are not
independent (shared conditions).
