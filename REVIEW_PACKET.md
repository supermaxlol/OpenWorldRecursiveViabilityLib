# OWRV independent review packet (prepared 2026-12-16; CI verified)

Purpose: external mathematicians/engineers challenge assumptions,
novelty, dependencies and empirical interpretation — not merely
whether Lean compiles. Freeze anchors: baseline `baseline-2039`
(`adacdd4`, 2,039 audit entries, CI run `47635390411` green) and
the expanded code tag `expansion-3473` (`60820eb`). The tag's
first CI runs failed because its committed `AXIOM_AUDIT.txt` was
stale (2,039 rows versus 3,473 generated rows); the Lean build
and analysis checks passed. Corrective commit `9bfbd06` refreshed
that file, and [CI run `49812168443`](https://github.com/supermaxlol/OpenWorldRecursiveViabilityLib/actions/runs/49812168443)
passed both workflows. Use
`9bfbd06` as the verified review head; `expansion-3473` still
points to `60820eb`. The 3,473 audit rows are not a count of new
or novel theorems. No reviewer invitation has been sent.

## Canonical claim to review

`InfiniteSurvivalSharp.exists_policy_forall_fully_reactive_env_infinite_survival`:
one fixed policy \(\pi\) achieves \(\Pr_{\pi,E}(\text{SurviveForever})\ge1-\varepsilon\)
for every environment in an envelope class (history-dominated
pre-change laws, history-reactive post-change adversary,
state-reacting arrivals), with a concrete non-vacuous instance
and sharp failure boundaries. Full statement, assumptions and
quantifiers: `CENTRAL_THEOREMS.md` + `CORE_MAP.md` §4 in the repo.

## Questions for reviewers

1. **Assumptions.** Are envelope/separation/prior-floor/resource
   assumptions stated tightly enough that the theorem is falsifiable
   as mathematics (not vacuously true or secretly inconsistent)?
   Is the concrete instance genuinely non-vacuous?
2. **Novelty vs prior art.** Position each core result against:
   Aubin viability theory; robust controlled-invariant/discriminating
   kernels (Rungger–Tabuada; Mitchell et al.); Wald/Chernoff–Stein
   classical sequential analysis; Nayebi et al. (2026) average-case
   selection theorems. Which OWRV statements are new, which are
   formalisations, which are bridges?
3. **Quantifier bridge.** Average-case regret (Nayebi) vs pathwise
   uniform survival (OWRV): is the proposed bridge theorem true as
   stated, and what extra hypotheses does it need?
4. **Five-organ status.** Is `fiveOrgan_refuted` + relativised
   necessity (per world class) the correct framing? Any hidden
   circularity in capacity definitions?
5. **Empirical interpretation.** Given `FAILED_PREDICTIONS.md`
   (fixed upkeep falsified in cells; Brake/Watcher mappings fail
   in banks/firms/bacteria; worst-case ≠ average-case necessity),
   are the paper's empirical claims scoped correctly?
6. **Generality priorities.** Rank by importance×tractability:
   nonlinear convex upkeep with decay; general Tikhonov–Fenichel;
   MIMO internal model; Kuramoto N>2 stability; continuous-state
   viability without finite binning; unbounded novelty/component
   kinds. Which one first, and what would a proof attempt need?

## What reviewers receive

Repo at commit `9bfbd06` (verified CI head), `CENTRAL_THEOREMS.md`, `CORE_MAP.md`,
`paper/owrv_infinite_survival.tex`, `RELEASE_AUDIT.md`,
`FAILED_PREDICTIONS.md`, axiom audit (`Audit.lean` +
`AXIOM_AUDIT.txt` regeneration instructions in README).
Local build requires Lean v4.35.0 + Mathlib (lake-manifest pinned);
CI workflow is the reference build.

## Success criterion

Reviewer report that either (a) confirms a coherent, novel,
correctly-scoped mathematical contribution with named gaps, or
(b) identifies a load-bearing flaw — either outcome is publishable
progress and will be recorded verbatim in the repo.
