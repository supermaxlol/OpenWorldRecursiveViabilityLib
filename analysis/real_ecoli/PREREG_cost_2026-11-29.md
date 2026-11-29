# Pre-registration: cost of capacities, 20 bacteria (2026-11-29)

Status: written and frozen (with `cost_tests.py`) before the measure below was computed for any organism. Seen
before writing: strong-defect results (fit < -1, t < -4) for the 20 organisms (earlier tests), and counts of
annotated genes per SEED class. Knockout gains (fit > +1) had not been tabulated for any organism.

Label: real system, mapped capacities. Classes as in `PREREG_multi_2026-11-29.md`, plus
Motility = "Motility and Chemotaxis" for the sanity check.

## Model reading
In the model a capacity has an upkeep cost that is paid whether or not it is used. So removing a capacity should
help in conditions that do not need it. In a knockout screen, "removing it helps" is a gain: fit > +1 and t > +4.
- The Watcher (H1 passed) is needed for nutrient switching, so its cost should show in stress experiments, where
  the carbon and nitrogen sources stay fixed.
- The Skin's cost should show in nutrient experiments. Its need was not confirmed (H2 failed), so C2 tests the cost
  reading alone.

## Measures (per gene, per half)
cS = share of stress experiments with a gain; cN = the same for carbon/nitrogen experiments; cA = share over both.
Other = genes in none of the four classes.

## Organisms and split
The 4 organisms used earlier (Keio, psRCH2, Marino, Phaeo) and the 16 in PREREG_multi. An organism is dropped if
fewer than 20 Skin, Watcher or Motility genes have data in the half, or if C0 fails (p ≥ 0.05). Dev = even `num`
(bugs only), confirm = odd `num`.

## Hypotheses (confirm half), one-sided Mann-Whitney per organism
| ID | Prediction |
|---|---|
| C0 | sanity: cA(Motility) > cA(Other). Flagella are a known cost in shaken lab culture |
| C1 | cS(Watcher) > cS(Other) |
| C2 | cN(Skin) > cN(Other) |

## Pass rule
Per hypothesis, one-sided sign test on the number of eligible organisms with rank-biserial > 0, p < 0.05; fewer
than 8 eligible = "underpowered". Fisher's combined p and individual passes are reported, not used.

## Known limits
Gains are rarer and noisier than defects, so many genes have zero gains (ties); gains can also come from polar or
compensating effects, not from saved upkeep; the classes are annotation-based.
