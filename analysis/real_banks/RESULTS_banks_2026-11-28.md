# Results: five-capacity predictions on US bank failures (confirm half, 2026-11-28)

Pre-registration `PREREG_banks_2026-11-28.md` (sha256 7de1cdc5…), frozen before any financial data was
downloaded. Script `bank_tests.py`, frozen after a dev run that needed no code changes (`DEVLOG_banks.md`).
Data: FDIC BankFind, 710,692 bank-quarters 2001Q1–2026Q2 (`data/SHA256SUMS`). Output `bank_confirm.json`
(dev: `bank_dev.json`). Label: **real system, mapped capacities**.

Confirm half (odd CERT): 4,965 banks with an assessment window, 277 failures; 1,134 stress episodes.

| ID | Prediction | Confirm result | Verdict |
|---|---|---|---|
| B0 | low equity fails more (sanity) | low .138, mid .020, high .010 | pass |
| B1 | Brake U-shape: middle brake gain fails least | low .028, **mid .095**, high .043 (p = 1.0, 1.0) | **fail, inverted** |
| B1c | U-shape at fixed equity | low .012, **mid .033**, high .014 (p .995, .989) | **fail, inverted** |
| B2 | delayed braking (L ≥ 2) fails more | delayed .058 vs prompt .052, p .20 | fail |
| B3a | timely Watcher delays death | median ttd 3 vs 3 quarters, p .90 | fail |
| B3b | Watcher does not change failure probability | timely .314 vs late .153, p < 1e-6 | fail |
| B4 | ttd ∝ X²/a² (slope 1 in log–log) | slope .19, 95% CI [.14, .24], r .44 | fail: positive but far below 1 |

The dev half gave the same verdict on every row (B1 low .027, mid .104, high .058; B4 slope .17 [.12, .23]).

## Reading
- **The Brake window prediction is falsified in both real systems tested.** Banks show an inverted U: the middle
  tercile of brake gain fails most, and the pattern holds at fixed equity. Firms show the same inverted U
  (`../real_firms/RESULTS_firms_2026-11-28.md`, F1: mid .145 vs .138 and .104). The theory predicts a window, with
  failure at both extremes. Under these mappings the data show the opposite.
  - One likely reason is that the middle tercile (b near 0) is "loan growth does not respond to losses at all".
    That would make it the theory's *no-brake* case, not the in-window case. If so, the mapping from the tercile
    order to the window is wrong, and the test did not test the window.
  - This reading was formed after seeing the data. It is a hypothesis for a new pre-registration, not a rescue of
    this one.
- **Delay (B2): no effect.**
- **Watcher (B3).** Timely loss recognition goes with more failure, not the same. The obvious explanation is
  reverse causation: banks that provision ahead of charge-offs are the ones with real losses coming. The mapping
  cannot separate a Watcher from a symptom, so B3 says little about the theorem.
- **Time-to-death law (B4).** Time to failure rises with buffer/noise, but with elasticity about 0.19 rather than 1.
  Bank failure after stress is not diffusive escape. The drift dominates, and closure is a regulator's decision,
  which the model has no counterpart for.
- **Net.** The capacity mappings used here predicted nothing beyond the trivial capital buffer (B0). This is the
  first direct real-system test, and it falsifies every non-trivial prediction made under these mappings. It does
  not falsify the Lean theorems, which are about the models. It does show that the model classes, mapped this way,
  do not describe bank or firm survival.
