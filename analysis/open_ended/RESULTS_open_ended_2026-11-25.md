# Results: open-ended recursive viability (confirm run 2026-11-25)

Frozen script and pre-registration, hashes verified after the run; local timestamp only. No dev run was made.
**6 of 12 predictions pass. 6 fail.** Toy world, 300 lanes per cell, T = 1500.

| ID | Verdict | Measured |
|---|---|---|
| O1 | pass (checks the code against the theorem) | 0 mismatches |
| O2 | **fail** | config P survives .093 (param) and .143 (struct); predicted >= .5 and <= .2. Parameter learning is not enough even for parameter change at these settings |
| O3 | pass | advantage of V: .76, .493, .113 at lam = .002, .01, .03. V may help partly by hedging or exploring; not tested |
| O4 | **fail** | survival differences 0.0 (R=0; a floor, everything dies) and -.013 (R=1); rule -.1 |
| O5 | **fail** | monitoring never paid for a reviser: 12 negative differences, -.007 to -.107 |
| O6 | **fail** | W x V interaction -.044 [-.061, -.030]: interference, the opposite of the prediction |
| O7 | pass | +.261 with depletion, 0 without |
| O8 | **fail** | RPV is within .05 of the best in all 12 evaluable environments: a generalist exists |
| O9 | pass (partly by construction) | survival 1.0 at step 100, 0.0 at T |
| O10 | pass | best survival .833, .493, .113 |
| O11 | pass, trivially | 1.0 with no free riders, 0.0 with any number. No slack in the parameters, so it shows little |
| O12 | **fail** | death 1.0 without sanction, .9 with (rule <= .2); the spending accounting was not evaluable (no surviving mixed groups) |

## Reassessment of the five-capacity principle (reported, not scored)

- Novel and struct change, and param at lam=.002: P and V are locally necessary, plus R when beta > 0.
- W interferes (>= .05) in novel .01, struct .01 and param .002. In none, beta=.002 the empty configuration is
  best and P, V, W interfere.
- Model revision (V) is not one of the five capacities, so in this model the five are incomplete for these
  change classes. This is a statement about this model only.
- Param at lam = .01/.03 is saturated near zero and says nothing.

## Limits

Hand-chosen parameters; linear scalar error; the world has 16 sign-forms and the reviser's class contains
them. W's cost saving never mattered at these prices, so O5/O6 do not show that monitoring is useless in
general, only that it was not worth it here. Single model class, no real data.
