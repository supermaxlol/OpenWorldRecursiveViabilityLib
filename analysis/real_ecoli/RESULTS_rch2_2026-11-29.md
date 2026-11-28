# Results: *P. stutzeri* RCH2 retest, curated SEED mapping, confirm half (2026-11-29)

> **Update, same day:** R3 did **not** replicate in the pre-registered test in *Marinobacter* and *Phaeobacter*
> (p 0.42, 0.054), and R2 failed in both. See `RESULTS_repl_2026-11-29.md`. The reading below is kept as
> written before the replication.

Label: **real system, mapped capacities.** Prereg `PREREG_rch2_2026-11-29.md` (frozen; `FROZEN_rch2.sha256`);
script hash in `DEVLOG_ecoli.md`; raw output `rch2_confirm.json`.

Confirm half: 86 stress and 66 nutrient experiments; 3,345 genes (Watcher 46, Skin 46, amino-acid 205,
Other 3,054).

| ID | Prediction | p (one-sided MWU) | Verdict |
|---|---|---|---|
| R0 | Amino-acid genes have lower d than Other (sanity) | 2e-28 | pass |
| R1 | Skin d > Other | 0.0498 | pass (marginal) |
| R2 | Watcher d > Other | 0.96 | **fail** |
| R3 | Skin rS > Watcher rS | 0.017 | pass |

Descriptive means (rS / rN / d; share of genes with no strong defect in any confirm experiment):

| Class | rS | rN | d | no defect |
|---|---|---|---|---|
| Watcher | 0.026 | 0.055 | −0.030 | 0.65 |
| Skin | 0.055 | 0.040 | +0.015 | 0.41 |
| Amino acid | 0.044 | 0.140 | −0.096 | 0.45 |
| Other | 0.012 | 0.018 | −0.005 | 0.72 |

The dev half gave the same verdicts (R0 6e-26, R1 .011, R2 .96, R3 .004).

## Reading
- **The instrument is valid here.** R0 passes strongly, unlike the keyword mapping in E. coli. So R1–R3 count as
  tests of the mapped predictions.
- **R3 passes.** Under persistent stress, boundary (cell-wall) genes are needed more than regulatory/sensing genes.
  This is the first theory-derived, non-sanity prediction to pass on a real system in this project. It is one
  organism, with p = 0.017. The E. coli version (E3, keyword mapping) failed, but that instrument also failed its
  sanity check.
- **R1 passes only marginally** and is close to known biology: antibiotics act on the envelope.
- **R2 fails again, replicating E. coli E2.** Sensing and regulation genes are needed more for nutrient
  changes than for stress, in both organisms. The prediction "Watcher matters under disturbance" is falsified under
  both mappings. Regulation in bacteria looks like a capacity for *switching resources*, not for withstanding stress.
- Every class has genes with no strong defect in any experiment (41–72%). Many mapped capacity genes are not
  practically necessary in these assays (descriptive, not tested).
