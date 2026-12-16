# Reader's Guide to the Core Library

This repository holds over 690 files and more than 3,400 Lean statements. Most of those files are supporting lemmas, bridges to textbook results, worked examples, and pre-registered empirical scripts.

You do not need to read all of them to check the main mathematical contribution. **Eight Lean files carry the central story.** This guide maps those eight files, explains what the main theorems prove (and what they do not), and shows how to verify the claims in 15 minutes.

---

## 1. The Central Question

Suppose an agent must stay inside a safe region forever. Its world is uncertain and can change over time:

* The agent does not know the exact law that generates its observations.
* At unknown times, the world switches to a new regime.
* Keeping capabilities alive costs scarce resources, and sensing also costs resources.
* New components arrive while the agent runs. Their hidden types must be inferred from observations, and older components may have to be retired when income drops.

The library asks: **when can a single policy keep such an agent viable forever, and where does that guarantee break?**

> **Note on scope:** Every Lean proof establishes a theorem about a mathematical model under stated assumptions. It does not prove that a real organism, firm, or AI system satisfies those assumptions. The five-organ architecture studied elsewhere in the repository is one testable hypothesis inside this broader framework—and most of its real-system predictions were falsified (see `README.md` and `analysis/`).

---

## 2. The Eight Core Modules

Read these files in order if you want the full arc from basic definitions to the infinite-horizon theorems.

| Order | File | Plain-language role | Headline theorem(s) |
|---|---|---|---|
| 1 | `OpenWorldRecursiveViability/Core/RecursiveViability.lean` | Defines viability kernels and controlled invariant sets for deterministic dynamics. | `recursive_iff`, `feedback_suffices`, `leave_doomed` |
| 2 | `OpenWorldRecursiveViability/Core/OpenWorldViability.lean` | Treats the unknown world class as hidden state and separates architectures from the general framework. | `uviable_iff`, `sandwich`, `necessary_up`, generic witness criterion `fiveOrgan_refuted`; the explicit open-world incompleteness result is in `Architectures/FiveOrgan/OpenWorld.lean` (`open_world_incomplete`) |
| 3 | `OpenWorldRecursiveViability/Resources/AnytimeDetect.lean` | Builds a weighted Shiryaev–Roberts detector for history-dependent observations, with anytime false-alarm control. | `fa_anytime`, `bad_anytime` |
| 4 | `OpenWorldRecursiveViability/Resources/OpenWorldUnified.lean` | Joins unknown post-change laws, multi-step belief inference, state-reacting component arrivals, and retirement in one agent model. | `multistep_beats_onestep`, `retire_necessary`, `unified_open_world`, `inst_open_world` |
| 5 | `OpenWorldRecursiveViability/Resources/GrandUnified.lean` | Adds observation-adaptive two-stage sensing, multi-attempt confirmation, and optimal choice of component cap and sensing period. | `multiPost_bound`, `srAttempt_bound`, `grand_unified_open_world`, `optimal_design` |
| 6 | `OpenWorldRecursiveViability/Resources/ChernoffLower.lean` | Proves a matching finite-sample and asymptotic Chernoff–Stein converse for every randomized batch or sequential rule. | `chernoff_opt_exists`, `chernoff_lower_batch`, `chernoff_lower_seq`, `chernoff_exponent_tight` |
| 7 | `OpenWorldRecursiveViability/Resources/InfiniteSurvival.lean` | Constructs the Ionescu–Tulcea measure on infinite trajectories `ℕ → Ω` and proves uniform infinite-horizon survival (`≥ 1 - ε`). | `trajLaw_prefix_integral`, `infinite_survival_of_prefix_bound`, `exists_policy_forall_env_infinite_survival` |
| 8 | `OpenWorldRecursiveViability/Resources/InfiniteSurvivalSharp.lean` | Upgrades to a history-reactive post-change adversary, gives an explicit non-vacuity witness under stated environment restrictions, and proves selected failure boundaries. | `exists_policy_forall_fully_reactive_env_infinite_survival`, `concrete_infinite_survival_instance`, `vanishing_separation_blowup`, `finite_binning_blind_pair` |

**Optional companion (resource economics):** `OpenWorldRecursiveViability/Resources/UpkeepConvexFormula.lean` proves an exact viability kernel for arbitrary convex, non-decreasing upkeep without decay (`convex_iff`), and builds counterexamples showing greedy optimality fails for concave upkeep (`concave_greedy_fails`) and for convex upkeep with positive decay (`convex_decay_greedy_fails`).

---

## 3. Dependency Chain

```
RecursiveViability
  ├── OpenWorldViability (hidden world class, testable architectures)
  └── AnytimeDetect ──► OpenWorldUnified ──► CompositeNoisy ──┐
            │                                                  ├──► GrandUnified ──► InfiniteSurvival ──► InfiniteSurvivalSharp
            └──► TwoStageSense ──┬──► AdaptiveForever ────────┘                                                  ▲
                                 └──► ChernoffLower ─────────────────────────────────────────────────────────────┘
```

Notice that `InfiniteSurvival.lean` and `InfiniteSurvivalSharp.lean` depend only on targeted Mathlib imports, not on monolithic `import Mathlib`.

---

## 4. Reading the Main Theorem Carefully

The headline result in `InfiniteSurvivalSharp.lean` is:

$$\exists \pi, \quad \forall E \in \mathcal{E}, \quad \mathbb{P}_{\pi, E}\!\left(\text{survive forever}\right) \ge 1 - \varepsilon.$$

Pay attention to the quantifiers and to what each part of the environment `E` can do:

1. **One policy for the whole class.** The policy $\pi = (A_i, W_i)$ is fixed once from the class parameters $(\varepsilon, p_{\min}, s, \beta, T_i)$. It never inspects the hidden environment `E`.
2. **Each environment induces its own infinite-trajectory measure.** Given `E`, the theorem builds the Ionescu–Tulcea probability measure `trajLaw` on `ℕ → Ω` from `E`'s step-by-step transition law.
3. **Three distinct forms of uncertainty in `E`:**
   * *Pre-change law `E.μ`:* can depend on the full past observation history at every step, as long as it stays below the positive envelope `qs` (`E.μ i h ω ≤ qs i h ω`). This class is uncountable.
   * *Post-change adversary `E.advPost` (in `InfiniteSurvivalSharp.lean`):* at the exact change instant of epoch `i`, reads the full realized observation history up to that step and picks any candidate regime `θ₀ ∈ Θ`; that regime stays fixed for the epoch while the observation channel can continue reacting to history. (In `InfiniteSurvival.lean`, the earlier version used an epoch-indexed sequence `E.θ₀ : ℕ → Θ`; `InfiniteSurvivalSharp.lean` strictly generalizes its choice at change instants.)
   * *Component arrival adversary `E.adv`:* reacts to the agent's current physical state and clock (`OSt Z → Option Z`), subject to offering components inside the belief-invariant set `Cb C`.
4. **Conditional physical safety.** The theorem's probability bound concerns the observation event `SurviveForever`. Given a separately supplied physical model, belief-safe sets, policy, resource/jump bounds, and initial-state certificate, every trajectory in that event stays inside `Ko` at every step of every epoch: error stays within `X`, reserve stays non-negative, active components stay safe, and hidden newcomer types are tracked by belief updates alone. The theorem composes detection with a safety certificate; it does not construct that certificate for an arbitrary physical system.

### Selected Obstruction Results (Not a Complete Converse)

`InfiniteSurvivalSharp.lean` proves several informative failure examples and lower bounds. They do not give a complete classification of every hypothesis for every alternative policy:

* **Finite alphabet and positive separation (`β < 1`):** If `μ = ν`, every sequential rule has error at least `1/2` (`zero_separation_floor`). As overlap `ρ → 1⁻`, any adaptive policy needs at least $\log(1/(2\varepsilon)) / (2\log(1/\rho)) \to \infty$ observations (`vanishing_separation_window_lower`, `vanishing_separation_blowup`).
* **Finite candidate set with positive prior floor (`pmin > 0`):** On countable `Θ = ℕ`, every summable prior approaches `0` (`countable_prior_floor_vanishes`), so no fixed window can uniformly bound the miss penalty (`countable_prior_window_unbounded`).
* **Resource and jump budgets:** A negative matched block surplus exhausts reserve even with zero detection delay (`reserve_deficit_breaks_viability`). A demand rise exceeding tolerance breaks viability even at fixed blind delay (`jump_exceeds_tolerance_breaks_viability`).
* **Countable observation alphabets (`ℕ`):** Any finite binning `φ : ℕ → Fin K` preserves probability mass and envelopes, extending infinite survival whenever binned separation stays below `1` (`binned_infinite_survival`). Conversely, every fixed finite binning maps at least two distinct positive laws on `ℕ` to the exact same binned law, defeating every detector reading through `φ` (`finite_binning_blind_pair`).
* **Non-vacuity:** `concrete_infinite_survival_instance` exhibits an explicit numerical witness (`Ω = Bool`, `Θ = Fin 2`, `q = 9/16`, `β = 15/16`, coupled to the boom/bust agent with 2-step belief inference and cap shrinking `3 → 1`). It quantifies over a restricted, nonempty class of environments: pre-change probabilities stay in `[7/16, 9/16]`, post-change channels are the specified pair, and arrivals meet the stated type constraints. For example, the class contains constant pre-change probability `1/2`, constant post-change regime `0`, and no arrivals. The witness removes unspecified model parameters beyond `ε`; it is not assumption-free.

---

## 5. How to Verify the Repository Independently (15 Minutes)

1. **Check the Lean toolchain and build the core modules:**
   ```bash
   lake build OpenWorldRecursiveViability.Resources.InfiniteSurvival
   lake build OpenWorldRecursiveViability.Resources.InfiniteSurvivalSharp
   ```
2. **Build the entire library and check axioms:**
   ```bash
   lake build
   lake env lean OpenWorldRecursiveViability/Audit.lean > /tmp/audit_check.txt
   grep -c "sorryAx" /tmp/audit_check.txt   # expect 0
   ```
   Every audited statement depends only on Lean's three standard axioms: `propext`, `Classical.choice`, and `Quot.sound`.
3. **Inspect the theorem statements directly:**
   * Infinite-trajectory measure & finite-prefix bridge: `InfiniteSurvival.lean` (`trajLaw`, `trajLaw_prefix_integral`, `infinite_survival_of_prefix_bound`).
   * Main reactive-adversary theorem, concrete instance, and sharpness boundaries: `InfiniteSurvivalSharp.lean` (`exists_policy_forall_fully_reactive_env_infinite_survival`, `concrete_infinite_survival_instance`, `vanishing_separation_blowup`, `finite_binning_blind_pair`).
   * Matching Chernoff converse: `ChernoffLower.lean` (`chernoff_lower_seq`, `chernoff_exponent_tight`).
   * Endogenous design & multi-attempt confirmation: `GrandUnified.lean` (`grand_unified_open_world`, `optimal_design`).
4. **Read the standalone mathematical paper:**
   See `paper/owrv_infinite_survival.tex` (and `paper/README.md`) for a self-contained mathematical presentation with a complete cross-reference table to Lean identifiers.

---

## 6. Where Everything Else Lives

* `OpenWorldRecursiveViability/Upstream/` — 379 modules ported from `google-deepmind/formal-papers` (`PaperLib`) and `TauCetiProject/TauCeti` under Apache-2.0, with per-file source mapping in `THIRD_PARTY_NOTICES.md`. They are audited in `Audit.lean` but are not part of the eight-file core story above.
* Four bridge files (`Core/ContinuousViabilityBridge.lean`, `Resources/GeneralSpaceSurvival.lean`, `World/MarkovGameViabilityBridge.lean`, `Classical/UpstreamClassicalBridges.lean`) connect the ported results to `OWRV.*` viability kernels, infinite survival, Markov-game viability, and the classical systems.
* `OpenWorldRecursiveViability/Core/` — abstract viability kernels, partial observation, undecidability (`ViabilityUndecidable.lean`).
* `OpenWorldRecursiveViability/Resources/` — capacity economics, upkeep kernels (`UpkeepConvexFormula.lean`), detection, and infinite survival.
* `OpenWorldRecursiveViability/World/` — world-class uncertainty, identification limits, coding (`McMillan.lean`).
* `OpenWorldRecursiveViability/Architectures/FiveOrgan/` — the five-capacity architecture as one specific testable hypothesis (not assumed by the core framework).
* `OpenWorldRecursiveViability/CrossScale/`, `Statistics/`, `Dynamics/`, `Information/`, `Classical/` — coarse-graining, concentration inequalities, and formalized textbook bridges.
* `analysis/` and `data/` — pre-registered simulations and real-system tests, including all negative results.
