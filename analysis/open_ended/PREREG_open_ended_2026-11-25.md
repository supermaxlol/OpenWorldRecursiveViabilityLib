# Pre-registration: open-ended recursive viability

Date 2026-11-25. Frozen (`chmod 444`, SHA-256 in `FROZEN_open_ended.sha256`) before any outcome was
computed. Local timestamp only. The only earlier run is `selftest`, which checks implementation
identities and prints no survival result for any hypothesis. There is no dev run and no tuning.
Parameters were chosen by hand from the theory, so some cells may saturate. A saturated or
non-evaluable test is reported as such and does not count as a pass.

## Model

Error e, band |e| <= 6, e' = e + h*u + 0.3*noise, u = -p*clip(0.8*e, +-2) where p = +-1 is the agent's
predicted sign of its own effect. The true sign h = s * (product of the cues in subset k); three random
+-1 cues are observed each step. After acting, the agent sees h with error probability 0.1.
Stock S0 = 60, regeneration q0 = 1.3, S' = S + q - c - i, q' = q - beta*c + gamma*i, gamma = 0.2.
Death: |e| > 6 or S < 0. T = 1500, 300 lanes per cell. Base need 0.5.

Change: with probability lam per step one event occurs.
* none: lam = 0
* param: s flips
* struct: k is redrawn from {constant, cue 1, cue 2}, s redrawn
* novel: k is redrawn from all 8 subsets, s redrawn (5 of 8 are outside the starting model class)

Capacities (2^4 = 16 configurations), with costs:
* R restore: spend i = beta*c/gamma each step, at most max(0, S + q - c)            (cost = the spending)
* P parameter learning: score both signs of the current form, use the better         (0.05)
* V model revision: score more forms, use the best (starting class: constant, cue 1, cue 2; with V
  and no W all 8 forms always, upkeep 0.35)
* W self-monitor: tracks own recent prediction accuracy (EMA, rate 0.1; threshold 0.65)  (0.05)
  With V and W: 8 forms and the 0.35 upkeep only while accuracy is below threshold or was in the last
  20 steps; otherwise the last chosen form is kept and only its sign is updated if P.
  W without V: no effect except cost. V without P: forms are scored with sign +1 only.
Without P and V: p = +1 always. P without V: the constant form only.
Scores are exponential averages of agreement (rate 0.1), reset by nothing.

Grid: change in {none, param, struct, novel}; lam in {0.002, 0.01, 0.03} (one value for none);
beta in {0, 0.002}. Configuration differences use survival at T, averaged over the listed cells.

## Predictions

| ID | Prediction | Pass rule |
|---|---|---|
| O1 | Implementation of `sustain_iff`: noiseless resource loop, policy of the theorem, 40 random (S0,q0,m,beta,gamma) | 0 mismatches against the theorem's line |
| O2 | Parameter learning is enough for parameter change and not for structural change | lam=0.002, beta=0, config P: param survival >= 0.5 and struct survival <= 0.2 |
| O3 | Revision is needed under novel change | mean survival of best config with V minus best without V >= 0.3 over novel cells with beta=0 |
| O4 | Revision is harmful where nothing changes | change none, beta=0.002: for each of R=0,1: survival(P V) <= survival(P) and the mean difference <= -0.1 |
| O5 | Monitoring is worth its cost to a reviser | novel and struct cells: mean survival(R P V W) - survival(R P V) >= 0.1 |
| O6 | Monitoring and revision are complements | mean over novel cells of the W x V interaction (at R=P=1) has bootstrap 95% interval above 0 |
| O7 | Restoration rescues only with depletion | beta=0.002: mean survival(R x) - survival(x) >= 0.2 over all x with P; beta=0: |difference| <= 0.02 |
| O8 | No fixed configuration is best everywhere | no configuration is within 0.05 of the best in every cell whose best survival is >= 0.2 |
| O9 | Finite horizon misleads | with beta=0.002, no change, config P (no R): survival at step 100 >= 0.9 and at T <= 0.1 |
| O10 | Faster novelty defeats every configuration | novel, beta=0: best survival does not increase with lam, and best at 0.03 <= 0.3 |
| O11 | Free riders destroy a shared store | N=10 agents pool S and q; survival with all restoring >= 0.8, and some number k of free riders <= 9 gives survival <= 0.1 |
| O12 | Free riding pays individually until collapse | in surviving mixed groups each free rider spends less than each restorer (accounting check), and imitation of the lower spender ends in group death in >= 0.8 of runs; with a sanction larger than the restoring cost, in <= 0.2 |

O1, O7 (beta=0), O9 and O12's accounting mostly check the model or its definitions. O2-O6, O8 and O10
can fail. O11-O12: no effect learning, only resources; imitation: each step with probability 0.02 one
random agent copies the action of the one with the lower current spending. Sanction: free riders pay
1.5 x the restoring cost, which is removed from the store and not recycled.

Reassessment rule for the five-capacity principle (reported, not scored): for each environment class,
list capacities whose removal from the best configuration costs >= 0.05 survival (locally necessary),
pairs where either suffices (substitutes), and capacities whose addition costs >= 0.05 (interfering).
Model revision is not one of the five: if it is locally necessary under novel change, the five are
incomplete for that class in this model.

## Limits

Hand-built toy world; linear error; the hypothesis class of the world is finite (16 sign-forms) and the
reviser's class contains it, so this is not unrestricted novelty (`no_universal_predictor` says that
cannot be survived in general). No real data. No claim about consciousness or experience.
