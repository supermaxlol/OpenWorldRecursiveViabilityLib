# Results: measured cost of unneeded capacities, Keio growth rates, confirm half (2026-11-29)

Pre-registration `PREREG_keio_cost_2026-11-29.md`; script `keio_cost_tests.py`; both frozen before dev
(`FROZEN_keio_cost.sha256`; it and `data/SHA256SUMS` checked OK before the confirm run). Output
`keio_cost_confirm.json`; dev half in `DEVLOG_keio_cost.md`. Data: Lao and Ying 2026 growth curves and UniProt
keyword classes (`DATA.md`, both CC BY 4.0). Label: real system, mapped capacities.

Measure: per strain, median maximal growth rate r (log10 OD per hour) over replicate wells; 1944 strains per medium
in the confirm half. Each class is compared with strains in none of the four classes (n 1680).

| ID | Prediction | Class median r vs Other | Result | Verdict |
|---|---|---|---|---|
| G0 | sanity: amino-acid biosynthesis deletions grow slower in M63 | 0.464 vs 0.679 (n 51) | p 3e-15, rank-biserial -0.64 | pass |
| G1 | the same deletions grow faster in LB (capacity not needed) | 1.523 vs 1.540 | p 0.45, +0.01 | **fail** |
| G2 | motility deletions grow faster in LB | 1.597 vs 1.540 (n 18) | p 0.056, +0.22 | **fail** (right direction) |
| G3 | regulator deletions grow faster in M63 (constant medium) | 0.675 vs 0.679 (n 178) | p 0.89, -0.06 | **fail** |
| G4 | cell-wall deletions grow faster in LB | 1.502 vs 1.540 (n 24) | p 0.83, -0.11 | **fail** |

Reported only: in M63 the amino-acid deletions also reach a much lower K (median 0.027 vs 0.95), so the need side
is clear. No class shows a K gain in either medium. Dev half: G0 pass; G1 fail (AA deletions slower in LB, p 1.00);
G2 pass (p 0.010, n 36); G3, G4 fail. G2 is therefore the one prediction that leans the model's way in both halves
but does not reach the pre-registered threshold in confirm.

## Reading
- **Need is measurable, cost is not.** Removing a capacity the medium needs costs a lot (G0). Removing it where it
  is not needed gives no measurable gain (G1): amino-acid biosynthesis deletions grow at the same rate as other
  deletions in LB. The reading "upkeep is paid whether or not the capacity is used" fails. A regulated cell
  predicts exactly this, because those genes are repressed when amino acids are supplied. So the data fit a cost
  model in which the Watcher switches unneeded capacities off, not one with fixed upkeep.
- Motility is the only class with a gain in both halves (dev p .010, confirm p .056). Flagella are a known
  expense; the effect is small (about 4% of r) and not significant in the pre-registered half.
- Regulators and cell-wall genes show no cost in media that do not need them.
- This is the fourth cost test (after C1, C2 in fitness screens and YC in yeast growth rates) and the first on
  directly measured bacterial growth rates. All four fail; the cost part of the goal stays unsupported on real data.

## Limits
No wild-type wells; deletions are compared with other deletions. r is a noisy three-interval slope. Keyword classes
are coarse and hold only non-essential genes. One strain background, two media, batch culture.
