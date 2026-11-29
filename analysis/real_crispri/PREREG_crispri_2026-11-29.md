# Pre-registration: response to graded capacity loss, CRISPRi titration in E. coli (2026-11-29)

Status: written and frozen (with `crispri_tests.py`) before any growth-rate value was read. Seen before writing:
column headers of the three tables, guide IDs, gene names (about 90 essential genes plus negC controls) and the
counts of each "Mut. type" label. No growth value was printed.

Label: real system, mapped capacities. Data: Mathis et al. 2021, NAR 49:e6 (CC BY 4.0), pooled growth of E. coli
CRISPRi strains whose guides carry 0, 1 or 2 mismatches, so each essential gene is knocked down to several levels;
growth rates measured in glucose and in glycerol minimal media. `norm.GR` is the growth rate normalised as in the
paper. See `DATA.md`.

## Why this test
Failure response (how a system responds when a capacity is partly lost) is the one part of the goal never tested on
a real system. Here an essential gene is a capacity and a CRISPRi guide removes part of it.

Model reading (buffer view of `analysis/coupled_stochastic`: viability is lost when delivered capacity falls below
demand, the phase boundary near g = 1): a given loss of capacity hurts less where demand is lower. Growth on
glycerol is slower than on glucose, so demand on each essential function per unit time is lower. Prediction: the
same partial knockdown costs less relative growth on glycerol than on glucose. The theory gives a direction, not a
size. Glycerol differs from glucose in many other ways, and some genes (glycolysis, gluconeogenesis) change role
between them; the test is across genes, not per gene.

## Units
Guides of target genes: every row of Tables S5/S6 whose gene prefix (text before the first "_") is not "negC" and
whose Table S1 "Mut. type" is Parent, Single, Double or Comp ("Org. Cell Death" rows excluded). A guide needs a
finite `norm.GR` in the table used.

## Split
Genes, by sha256 of the gene name: first byte even = dev (bug fixing only, `DEVLOG_crispri.md`), odd = confirm.

## Hypotheses (confirm half)
| ID | Prediction | Test |
|---|---|---|
| F0 | sanity: perfect-match guides (Parent) knock down more than single-mismatch guides, so per gene median norm.GR(Parent) < median norm.GR(Single), glucose | one-sided sign test across genes with ≥ 2 Parent and ≥ 5 Single guides |
| F1 | same knockdown hurts less where demand is lower: per gene, median over affected guides of norm.GR(glycerol) - norm.GR(glucose) > 0 | one-sided sign test across genes with ≥ 5 affected guides |

Affected guide: finite norm.GR in both media and the smaller of the two below 0.9 (a symmetric rule, so it does not
favour either medium). alpha = 0.05. If F0 fails, F1 is "invalid". Also reported, not used for the verdict: number
of genes, median of the per-gene medians, a Wilcoxon signed-rank test on the per-gene medians.

## Not tested, and why
A threshold-shaped dose response (flat, then a sharp drop) also follows from the model, but the tables give no
measured knockdown level per guide, so no null can be stated without new assumptions. Time to death after full loss
(ttd ∝ X²/a²) needs time courses, which these data do not have.

## Known limits
One organism, two media, about 90 genes; growth normalisation is the paper's; mapping "slower growth = lower demand"
is an assumption; essential genes are core functions, not the five organs one by one.
