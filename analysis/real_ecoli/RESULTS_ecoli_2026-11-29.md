# Results: E. coli capacity tests, confirm half (2026-11-29)

Label: **real system, mapped capacities.** Pre-registration `PREREG_ecoli_2026-11-29.md` (frozen, sha256 in
`FROZEN_ecoli.sha256`); script hash in `DEVLOG_ecoli.md`; raw output `ecoli_confirm.json`.

Confirm half: 26 stress and 57 nutrient experiments; 3,585 genes (Watcher 65, Skin 123, Biosynthesis 42,
Other 3,362).

| ID | Prediction | p (one-sided MWU) | Verdict |
|---|---|---|---|
| E0 | Biosynthesis d < Other (sanity check) | 0.69 | **fail** |
| E1 | Skin d > Other | 0.0004 | pass |
| E2 | Watcher d > Other | 0.76 | **fail** |
| E3 | Skin rS > Watcher rS | 0.63 | **fail** |

Descriptive (mean rS / mean rN / mean d; share of genes with no strong defect in any confirm experiment):

| Class | rS | rN | d | no defect |
|---|---|---|---|---|
| Watcher | 0.030 | 0.062 | −0.032 | 0.68 |
| Skin | 0.026 | 0.036 | −0.009 | 0.75 |
| Biosynthesis | 0.012 | 0.060 | −0.048 | 0.76 |
| Other | 0.011 | 0.046 | −0.035 | 0.76 |

Dev half gave the same verdicts (E0 .26, E1 .009, E2 .96, E3 .41).

## Reading
- **The sanity check failed.** The `biosynthesis` keyword matched only 42 genes, so it misses most known nutrient-
  essential genes. The keyword mapping is therefore a weak instrument, and that weakens every row, including the
  pass.
- **E1 passed**, but it is close to known biology: the stress set is mostly antibiotics and metals, which act on the
  cell envelope. It is weak evidence for the theory specifically.
- **E2 falsified under this mapping.** Sensing genes are not specifically needed under stress. Their mean nutrient
  rate (0.062) exceeds their stress rate (0.030). This fits the regulation of nutrient switching (two-component
  systems for carbon and nitrogen) better than the "Watcher for disturbance" mapping.
- **E3 falsified under this mapping.** Envelope genes do not show more stress defects than sensing genes.
- About 70–76% of genes in every class show no strong defect in any confirm experiment. Most mapped capacity
  genes are not practically necessary in these lab conditions. This is consistent with the project's
  worst-case vs practical necessity distinction, but it was not a pre-registered test.

Together with the bank and firm tests: on all three real systems, the specific non-trivial predictions failed
under the mappings used. Only the sanity-type or near-known-biology rows passed.
