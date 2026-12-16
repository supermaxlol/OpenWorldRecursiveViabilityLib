# Standalone Mathematical Paper

This directory holds a self-contained mathematical manuscript built around the core viability, detection, and infinite-horizon survival theorems of `OpenWorldRecursiveViabilityLib`.

* **`owrv_infinite_survival.tex`** — Main manuscript (*Infinite-Horizon Stochastic Viability Against Reactive Open-World Environments*), written for readers who want the definitions, theorems, proofs, failure boundaries, and literature positioning without wading through 670 repository files.

## What the Paper Covers

1. **Formal model:** Reactive open-world environments, the Ionescu–Tulcea probability space on infinite observation streams `ℕ → Ω`, and the coupled physical agent (unmet demand, reserve, growing and retiring components, and belief-based inference of hidden component types).
2. **Main results:**
   * Exact agreement between finite-horizon recursions and the Ionescu–Tulcea measure (`trajLaw_prefix_integral`).
   * Uniform infinite-horizon survival (`∃ π, ∀ E ∈ ℰ, P_{π, E}(SurviveForever) ≥ 1 - ε`) against history-reactive pre-change laws, history-reactive post-change adversaries, and state-reacting arrival adversaries (`exists_policy_forall_fully_reactive_env_infinite_survival`).
   * Explicit non-vacuous instantiation with concrete numbers (`concrete_infinite_survival_instance`).
   * Tight finite-sample and asymptotic Chernoff–Stein converse for randomized batch and sequential tests (`chernoff_lower_seq`, `chernoff_exponent_tight`).
   * Multi-attempt two-stage adaptive sensing and endogenous optimal design of component cap and sensing period (`grand_unified_open_world`, `optimal_design`), plus the exact convex-upkeep viability kernel (`UpkeepConvexFormula.convex_iff`).
3. **Sharp failure boundaries:** Zero and vanishing separation (`β → 1⁻`), disappearing prior floor on countable `Θ = ℕ`, resource and jump-tolerance shortfalls, and countable observation alphabets (`ℕ`) via finite binning versus blind fibers.
4. **Cross-reference appendix:** Maps every definition and theorem in the manuscript directly to its machine-checked Lean 4 identifier.

## Compiling the LaTeX Source

Any standard TeX installation (`pdflatex`, `xelatex`, or `lualatex`) with `amsmath`, `amssymb`, `amsthm`, `booktabs`, and `hyperref` compiles the paper:

```bash
cd paper
pdflatex owrv_infinite_survival.tex
pdflatex owrv_infinite_survival.tex
```

## Scope Reminder

Every theorem in the paper is a formal statement about mathematical models, machine-checked in Lean 4 + Mathlib with zero `sorry` and only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The paper separates this general viability framework from the five-organ architecture hypothesis tested empirically in `../analysis/`.
