# Results: access battery (confirm run 2026-11-25)

Frozen script and pre-registration, hashes verified after the run (local timestamp only).
**7 of 8 predictions pass: B1-B6 and B8 in 8/8 seeds; B7 fails (1/8 seeds).**

Run history: a first run was cut off by a tool error (empty log); a second never started because the log
file already existed (zsh noclobber); a third, multi-threaded, was stopped after about 10 minutes with no
output; the final run is single-threaded and unchanged. A 100-step timing call and a gradient check were
also run. No outcome was seen before the final run.

Medians over 8 seeds (w = 4):

| Measure | Value |
|---|---|
| accuracy T1 / T2 / T3 / R / U | .851 / .850 / .816 / .817 / .903 |
| unselected item, probe from h1 / from z | .747 / .122 |
| donor-follow R / T1 / T2 / T3 | .984 / .985 / .987 / .969 |
| workspace lesion T3 / R / U | .127 / .122 / .902 |
| confidence AUROC (B4) | .833 |
| confidence AUROC on foreign states (B5) | .499 |
| external ledger AUROC (B6) | .972 |

B7: T3 rises .077 and T1 .041 from w=2 to w=16; the difference (about .03-.05 by seed) is below the .05 rule
in 7 of 8 seeds. A narrow workspace hurt composition slightly more than lookup, not by the predicted margin.

## What this does and does not show

- B2 is partly by construction (z is the only route to those heads).
- U may read h1 directly, so its sparing under a z lesion (B3) is partly architectural.
- B5's AUROC near .5 says the confidence head shares the changed state; it cannot see the change.
- B6's ledger reads the raw input from outside the network. It is verification, not introspection.
- Small network, 8 values, synthetic task. Nothing here concerns phenomenal consciousness, and no
  self-report was used as evidence. The trained-network counterpart of `alias_fatal`.
