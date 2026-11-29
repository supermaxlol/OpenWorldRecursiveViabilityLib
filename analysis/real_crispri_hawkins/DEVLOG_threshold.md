# Dev log, threshold/timing test (2026-11-29)

Dev half (genes with even first sha256 byte) run once with the frozen `threshold_tests.py`; output `threshold_dev.json`.
The script ran without errors; joins matched (E. coli 139 usable genes, B. subtilis 110, K2 6216 affected guides and
456 controls). No bug found, nothing changed. Hashes checked before the confirm run.

Dev results (not used for any verdict): K0 passes in both organisms; K1e 23/97 genes CI > 0 (median -0.063, fails);
K1b 66/104 (p .004, median +0.029); K2 median d affected -0.167 vs controls +0.009 (p 7e-26).
