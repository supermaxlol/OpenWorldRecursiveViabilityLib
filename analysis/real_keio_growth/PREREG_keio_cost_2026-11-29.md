# Pre-registration: measured cost of unneeded capacities, Keio growth rates in LB and M63 (2026-11-29)

Status: written and frozen (with `keio_cost_tests.py`) before any growth value (K or r) in this dataset was read.
Seen before writing: sheet names, column headers, the first two data rows with every number masked, the
curve-to-gene table (gene IDs, names, the authors' gene-product categories, medium), the paper's text, and the
number of Keio strains in each UniProt class below. The paper's text gives no per-class growth results.

Label: real system, mapped capacities. Data: `DATA.md` (Lao and Ying, figshare 28342043 v2, CC BY 4.0; UniProt
keyword lists, CC BY 4.0). Bacteria and growth rates are real; mapping UniProt keywords to model capacities is an
assumption, and a fail falsifies the prediction under this mapping only.

## Model reading
In the model a capacity has an upkeep cost paid whether or not it is used (`analysis/coupled_stochastic`; the earlier
cost test `../real_ecoli/PREREG_cost_2026-11-29.md` used knockout gains in fitness screens and failed). Here the cost
is read from measured maximal growth rate r of each single-gene deletion strain. Removing a capacity the environment
does not need should raise r relative to other deletions; removing one it needs should lower r.
- Amino-acid biosynthesis is needed in M63 (glucose, ammonium, no amino acids) and not needed in LB (amino acids
  supplied). So deleting it should lower r in M63 (sanity, G0) and raise r in LB (cost, G1).
- Motility (flagella, chemotaxis) is not needed in shaken microplate wells, so deleting it should raise r (G2).
- The Watcher is needed when the environment shifts (bacterial H1 passed). M63 with glucose as sole source is a
  constant environment, so deleting it should raise r there (G3).
- The Skin blocks hazards; neither medium has added hazards, so deleting it should raise r in LB (G4).

## Classes (UniProt, proteome UP000000625, joined to Keio strains by JW identifier)
- AA = keyword KW-0028 (Amino-acid biosynthesis).
- Motility = KW-1005 (Bacterial flagellum biogenesis) or KW-0975 (Bacterial flagellum) or KW-0145 (Chemotaxis).
- Watcher = KW-0805 (Transcription regulation).
- Skin = KW-0961 (Cell wall biogenesis/degradation).
- Other = strains in none of the four. A strain may be in more than one of the four classes; it then counts in each.

## Measures
Per strain (JW identifier) and medium: r_g = median of r over its replicate curves with a finite r and
`indicator_r` not containing 2 (the authors' flag for unreliable slope selection). At least 2 such curves are
required, otherwise the strain is dropped for that medium. Indicator 3 (replicate outlier) is kept.

## Split
Strains by sha256 of the gene name as written in `Curves_knockouts_media.xlsx` (UTF-8); first byte even = dev
(bug fixing only, `DEVLOG_keio_cost.md`), odd = confirm. Strains sharing a gene name fall in the same half.

## Hypotheses (confirm half), one-sided Mann-Whitney, alpha 0.05 each
| ID | Prediction |
|---|---|
| G0 | sanity: M63 r(AA) < r(Other) |
| G1 | LB r(AA) > r(Other) |
| G2 | LB r(Motility) > r(Other) |
| G3 | M63 r(Watcher) > r(Other) |
| G4 | LB r(Skin) > r(Other) |

If G0 fails, G1 is "invalid". A test with fewer than 15 class strains in the confirm half is "underpowered".
Reported, not used for verdicts: class sizes, median r per class and medium, median difference, rank-biserial
effect, the same tests in the other medium, and the same tests on K.

## Known limits
- No wild-type wells in the dataset; deletions are compared with other deletions, not with the parent.
- r is a maximal log10 slope from three consecutive 15-minute intervals; noisy, and OD is not biomass for mutants
  with changed morphology.
- Biosynthesis genes are repressed in LB, so their upkeep there may already be near zero; a G1 fail is then what
  a regulated cell predicts, and it falsifies the "cost paid whether or not used" reading, not a cost model with a
  working Watcher.
- BW25113 motility in shaken plates is not characterised here; G2 fails if flagella are not made.
- Many transcription regulators activate needed genes, which works against G3.
- Keyword classes are coarse; essential genes are absent from Keio, so classes hold only non-essential genes.
