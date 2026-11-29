# Dev log: Keio measured-cost test (2026-11-29)

Dev half run once with the frozen script (`keio_cost_dev.json`). No bugs found; no change to script or prereg.
1963 strains with r in each medium. Results (dev, bug-checking only, not verdicts):
- G0 sanity M63 AA < Other: 46 vs 1707, median r 0.555 vs 0.675, p 2e-7 (pass).
- G1 LB AA > Other: median 1.406 vs 1.539, p 1.00 (fail; AA deletions grow slower in LB too).
- G2 LB Motility > Other: 36 strains, median 1.608 vs 1.539, p 0.010 (pass).
- G3 M63 Watcher > Other: 151 strains, median 0.681 vs 0.675, p 0.29 (fail).
- G4 LB Skin > Other: 27 strains, median 1.472 vs 1.539, p 0.89 (fail).
