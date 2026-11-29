# Results: cost of capacities, confirm half (2026-11-29)

Pre-registration `PREREG_cost_2026-11-29.md`; script `cost_tests.py`; frozen before dev (`FROZEN_cost.sha256`,
checks OK before the confirm run). Output `cost_confirm.json`. Label: real system, mapped capacities.

Eligible: 9 of 20. Dropped for too few class genes: Btheta, Cola, MycoTube, Pedo557 (few motility genes) and DvH
(few Watcher genes). Dropped because sanity C0 failed: Keio, Phaeo, Dino, acidovorax_3H11, pseudo1_N1B4,
pseudo3_N2E3. The sanity check itself (flagellar genes show knockout gains) failed in 6 of 15 organisms that had
the genes, so the gain measure is weaker than planned.

| ID | Prediction | Organisms in predicted direction | Pass individually | Sign p | Fisher p | Verdict |
|---|---|---|---|---|---|---|
| C1 | Watcher knockouts gain under stress more than Other | 7 / 9 | 4 | 0.090 | 1e-7 | **fail** |
| C2 | Skin knockouts gain on nutrient shifts more than Other | 7 / 9 | 5 | 0.090 | 9e-24 | **fail** |

Per eligible organism, confirm half, p (rank-biserial): C1 / C2
psRCH2 .15 (+.06) / <.001 (+.21); Marino .095 (+.06) / .72 (-.01); Burkholderia_OAS925 .003 (+.06) / <.001 (+.11);
Caulo <.001 (+.34) / .81 (-.05); MR1 .013 (+.10) / <.001 (+.44); SB2B .001 (+.15) / <.001 (+.25);
WCS417 .24 (+.02) / <.001 (+.07); pseudo5_N2C3_1 .54 (-.00) / .26 (+.01); pseudo6_N2E2 .70 (-.01) / .32 (+.01).

## Reading
- Both cost predictions **fail** the pre-registered rule: 7 of 9 is one short of the 8 needed.
- Both lean the predicted way, and the pooled Fisher p is very small, but the rule fixed in advance is the sign
  test, and a few strong organisms drive the pooled p. Not a pass.
- The sanity check failing in 6 organisms means knockout gains are a poor proxy for upkeep cost in this data set.
  A better cost test needs growth-rate or resource measurements, not knockout fitness counts.
- So under this proxy the cost predictions fail, and the proxy itself is weak: the theory's cost claims have no
  real-system support.
