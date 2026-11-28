# Pre-registration: access / monitoring / verification dissociations in a small trained network

Date 2026-11-25; frozen before any training run whose outcomes were seen (local timestamp only). The only
prior run is `selftest` (a numerical gradient check). No tuning. Functional measurements only: nothing here
bears on phenomenal consciousness, and no self-report is used as evidence of experience.

Network (numpy, Adam, 4000 steps, batch 256, 8 training seeds, widths w in {2,4,16}): inputs are two
noisy one-hot items a, b (8 values, noise sd 0.4), a cue choosing one, and a clean context (4 values).
h1 = 64 ReLU; workspace z = tanh, width w; h2 = 64 ReLU from [z, context]. Heads on h2: T1 (fixed random
map 8->4 of the selected item), T2 (another), T3 ((selected + context) mod 8), report R (selected value),
confidence M (trained on whether R was correct). Automatic head U (is item a >= 4, whatever the cue) reads
h1 and z; training decides the route. Task heads other than U reach the input only through z.

Scoring: 4000 test trials per seed; w = 4 unless stated; a prediction passes if it holds in >= 6 of 8 seeds.

| ID | Prediction | Rule |
|---|---|---|
| B1 | Represented but not accessible: unselected item is decodable from h1, not from z | ridge probe: h1 >= 0.5 and z <= 0.275 (chance 0.125) |
| B2 | Causal access: replacing z by another trial's z makes R, T1, T2 and T3 (with own context) follow the donor | each >= 0.7 agreement with the network's own donor answer (T3: donor value with own context) |
| B3 | Workspace lesion (z = mean) removes T3 and spares U | T3 <= 0.225 and U >= 0.9 x intact U |
| B4 | Monitoring carries information | AUROC of M for R-correct >= 0.65 |
| B5 | Monitoring does not detect a foreign state | under donor z (different selected value): AUROC of M separating swapped from intact trials in [0.4, 0.6] |
| B6 | Independent verification does | nearest-template reading of the raw cued input vs R flags swapped vs intact trials, AUROC >= 0.75 |
| B7 | A narrow workspace hurts composition more than lookup | (T3 w=16 - T3 w=2) - (T1 w=16 - T1 w=2) >= 0.05 |
| B8 | Capacity limit changes what is kept | z-probe of the unselected item at w=16 minus at w=4 >= 0.05 |

B2 is partly by construction (z is the only route). B5 is the claim that a monitor that shares the changed state cannot
see the change; B6 uses a channel outside the network, so it is an external check, not introspection.
