# Results: replication of the RCH2 tests in *Marinobacter* (Marino) and *Phaeobacter* (Phaeo), confirm half (2026-11-29)

Label: **real system, mapped capacities.** Prereg `PREREG_repl_2026-11-29.md`; prereg and scripts frozen before
dev (`FROZEN_repl.sha256`, re-verified before confirm). Raw output `marino_confirm.json`, `phaeo_confirm.json`.

| Test | Marino p | Phaeo p | RCH2 p (for reference) |
|---|---|---|---|
| R0 sanity (amino-acid d < Other) | 8e-6 pass | 3e-9 pass | 2e-28 pass |
| R1 cell-wall d > Other | 0.034 pass | 0.084 fail | 0.0498 pass |
| R2 regulation d > Other | 0.46 fail | 0.78 fail | 0.96 fail |
| R3 cell-wall rS > regulation rS | **0.42 fail** | **0.054 fail** | 0.017 pass |

Confirm sizes: Marino 63 stress and 45 nutrient experiments, 3,648 genes (regulation 45, cell wall 58); Phaeo
60 and 61, 3,094 genes (33, 42). Dev gave the same R2 and R3 verdicts in both organisms.

## Verdict under the pre-registered rule
- R0 passes in both, so both organisms count.
- **R3 fails to replicate.** The one non-sanity theory prediction that had passed on a real system (RCH2) does
  not hold in two further organisms. In Phaeo the direction is the same and p = 0.054. In Marino there is no
  difference (cell wall rS .010, regulation .013).
- **R2 is refuted across four organisms** (E. coli, RCH2, Marino, Phaeo). Regulation and signalling genes are
  not needed more under stress than for nutrient changes.
- R1 is mixed (2 of 3 curated organisms) and close to known biology in any case.

Net for the bacterial tests: no theory-derived prediction about which capacity is needed under which condition
survives replication.
