# Standalone Mathematical Paper

This directory holds a self-contained mathematical manuscript built around the core viability, detection, and infinite-horizon survival theorems of `OpenWorldRecursiveViabilityLib`.

* **`owrv_infinite_survival.tex`** — Main manuscript (*Infinite-Horizon Stochastic Viability Against Reactive Open-World Environments*), written for readers who want the definitions, theorems, proofs, failure boundaries, and literature positioning without wading through 670 repository files.

## What the Paper Covers

1. **Formal model:** Reactive open-world environments, the Ionescu–Tulcea probability space on infinite observation streams `ℕ → Ω`, and the coupled physical agent (unmet demand, reserve, growing and retiring components, and belief-based inference of hidden component types).
2. **Main results:**
   * Exact agreement between finite-horizon recursions and the Ionescu–Tulcea measure (`trajLaw_prefix_integral`).
   * Uniform infinite-horizon survival (`∃ π, ∀ E ∈ ℰ, P_{π, E}(SurviveForever) ≥ 1 - ε`) against history-reactive pre-change laws, history-reactive post-change adversaries, and state-reacting arrival adversaries (`exists_policy_forall_fully_reactive_env_infinite_survival`).
   * Physical viability on every surviving trajectory, conditional on the separate physical-model, invariant-set, retirement/input/arrival, resource, jump, and initial-state certificate premises in the theorem.
   * Explicit non-vacuous instantiation with concrete numbers (`concrete_infinite_survival_instance`).
   * Tight finite-sample and asymptotic Chernoff–Stein converse for randomized batch and sequential tests (`chernoff_lower_seq`, `chernoff_exponent_tight`).
   * Multi-attempt two-stage adaptive sensing and endogenous optimal design of component cap and sensing period (`grand_unified_open_world`, `optimal_design`), plus the exact convex-upkeep viability kernel (`UpkeepConvexFormula.convex_iff`).
3. **Selected sharp failure boundaries:** Zero and vanishing separation (`β → 1⁻`), disappearing prior floor on countable `Θ = ℕ`, resource and jump-tolerance shortfalls, and countable observation alphabets (`ℕ`) via finite binning versus blind fibers. These are specific obstructions and lower bounds, not a complete converse for every theorem hypothesis or policy.
4. **Two diagrams, assumption map, and related-work comparison:** One diagram shows the observation/detection layer coupled to the physical agent and its conditional safety certificate; the other shows the proof path from finite-prefix bounds to infinite-horizon survival. The premise map translates the physical certificate hypotheses into conditions a modeler must establish. The comparison table distinguishes OWRV's assumptions and risk criterion from e-detectors, non-stationary and distributionally robust detection, and probabilistic controlled invariance. It states that the physical certificate is assumed rather than synthesized and that formalization alone does not establish novelty.
5. **Cross-reference appendix:** Maps the manuscript's main formal results directly to their Lean 4 identifiers. A 17-page, three-pass `pdflatex` build with both diagrams, the premise map, and related-work table succeeded on 2026-12-16 with no unresolved references or LaTeX warnings; all 21 LaTeX labels, 19 active citation keys, and the 24 appendix identifier entries were checked. The 23 theorem entries in that table occur in `Audit.lean`; `OWRV.InfiniteSurvival.trajLaw` is a definition in its Lean module and is not a separate audit entry. The paper contains 119 `\id{}` occurrences overall, including module names, axioms, and prose references; those narrative occurrences are not a theorem count and have not all been individually audited.

## Compiling the LaTeX Source

Any standard TeX installation (`pdflatex`, `xelatex`, or `lualatex`) with `amsmath`, `amssymb`, `amsthm`, `booktabs`, `hyperref`, and TikZ/PGF compiles the paper:

```bash
cd paper
pdflatex owrv_infinite_survival.tex
pdflatex owrv_infinite_survival.tex
pdflatex owrv_infinite_survival.tex
```

## Scope Reminder

Every theorem in the paper is a formal statement about mathematical models, machine-checked in Lean 4 + Mathlib with zero `sorry` and only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The paper separates this general viability framework from the five-organ architecture hypothesis tested empirically in `../analysis/`.
