# OWRV independent review notes (internal, 2026-12-16)

Status: preliminary reading of the theorem statements, their Lean proof structure, the reviewer packet, the central map, and the cited literature. No reviewer has been contacted. This is a scope and coherence review, not a fresh line-by-line audit of all 3,473 audited declarations.

## Assessment of the headline theorem

The formal statement appears coherent at the level inspected. Its central construction is modular:

1. For each epoch, the detector gives a false-alarm plus miss-risk bound using a history-dependent pre-change law dominated by `qs`, a finite post-change regime family with prior weights bounded below by `pmin`, and a uniform per-history overlap bound `β < 1`.
2. It chooses a fixed schedule from the theorem parameters (`As i = 2^(i+2)/ε`; each `Wf i` makes that epoch's miss term small enough), so the schedule does not inspect the realized environment `E`.
3. Summable epoch risks give the infinite-trajectory event through the prefix-to-measure and decreasing-intersection arguments.
4. A separate deterministic certificate (`C`, `polB`, reserve/jump conditions, and a safe initial state) turns the detector's success event into physical safety.

The last point matters for the claim: the theorem does not synthesize a safe physical policy/certificate for an arbitrary plant. It proves a uniform statistical schedule and composes it with physical-safety hypotheses supplied by the caller. The conclusion is pathwise on `SurviveForever`, conditional on those hypotheses.

The concrete theorem is a meaningful non-vacuity witness: binary observations, two explicit post-change channels, a pre-change probability interval, and a boom/bust model with two-step belief inference and a shrinking cap. The theorem quantifies universally over a restricted environment class rather than including an existential environment witness. That class is visibly nonempty: take constant pre-change probability `1/2`, constant post-change regime `0`, and no arrivals. “Only ε remains as an unspecified numeric parameter” is fair; “zero assumptions” without that qualification is not.

## Load-bearing hypotheses and the reach of the sharpness claims

The theorem uses finite observation and regime types, strictly positive channels/envelopes, a common overlap bound `β < 1`, and a strictly positive lower bound on every candidate's prior weight. The physical composition additionally assumes a viability certificate, bounded resource/jump terms, safe retirement/input/arrival rules, and a viable initial state. Each premise should be visible in the canonical statement or a short assumptions table.

There are useful boundary results: indistinguishable laws defeat detection; required windows diverge as overlap approaches one; summable priors on a countable regime set have no uniform positive floor; and selected reserve/jump deficits defeat viability. These prove specific obstructions. They do not establish that every formal premise is necessary in every alternative detector or every physical model. Prefer “selected sharp failure boundaries” to “each assumption has a proved breakage counterpart.”

The growing-window result should also be scoped to the specified anytime-detector risk bound and repeated-change setting. `Forever.bound_floor` shows a fixed window leaves a positive floor in that per-change bound (with positive overlap and fixed quiet length); `windows_exist` constructs growing windows. This is a strong result about this bound/model. A reviewer should still distinguish it from a theorem that every possible policy must use growing windows under every weaker formulation.

## Prior-art positioning

| Area | Assessment |
|---|---|
| Viability kernels | The kernel / controlled-invariance concepts and recursion are established mathematics. Aubin's viability framework and later control texts are direct foundations. The OWRV work is a formalization plus a setting-specific composition with uncertain worlds, statistical detection, and component turnover; novelty should attach to the added statements/bridges, not to viability kernels themselves. |
| Robust controlled invariance | Rungger–Tabuada compute robust controlled invariant sets for bounded perturbations; Mitchell and coauthors develop sampled-data discriminating kernels against adversarial inputs. OWRV's probabilistic change detection and history-reactive observation laws are a different uncertainty model. Explain the bridge and the model difference instead of claiming a new general kernel theory. |
| Sequential analysis | Wald, Shiryaev–Roberts, Chernoff, Ville, and modern time-uniform inference supply much of the detector toolkit. Close neighbors include nonparametric e-detectors with nonasymptotic average-run-length control, including settings without an i.i.d. assumption, and quickest detection with non-stationary post-change laws under a stationary known pre-change law. OWRV's stated target is a summable probability bound on any failure across infinitely many epochs under history-dependent envelope-dominated pre-change laws, followed by a safety-certificate composition. This is a scoped difference in assumptions and guarantee; a theorem-by-theorem comparison remains necessary before making a novelty claim. |
| Nayebi (2026) | The nearby selection-theorem paper derives predictive structure from low average-case regret on explicit task distributions, including partial-observation memory claims. OWRV's guarantee is worst-case over an environment class and concerns survival probability under resource and detector assumptions. The two results are adjacent, not equivalent, and neither by itself implies the other's representation claims. See [Nayebi, arXiv:2603.02491](https://arxiv.org/abs/2603.02491). |

Useful primary references: [Aubin, *Viability Theory*](https://link.springer.com/book/10.1007/978-0-8176-4910-4); [Rungger & Tabuada, *Computing Robust Controlled Invariant Sets of Linear Systems*](https://arxiv.org/abs/1601.00416); [Mitchell et al., *Safety Preserving Control Synthesis for Sampled Data Systems*](https://doi.org/10.1016/j.nahs.2013.04.003); [Shin, Ramdas & Rinaldo, *E-detectors*](https://nejsds.nestat.org/journal/NEJSDS/article/59/text); [Liang, Tartakovsky & Veeravalli, *Quickest Change Detection with Non-Stationary Post-Change Observations*](https://arxiv.org/abs/2110.01581).

## Average-case regret does not imply uniform survival by itself

An average-case regret bound cannot control the worst environment without a support or regularity condition. A task/environment with very small probability mass can have arbitrarily bad regret or survival failure while barely affecting the expectation. For infinite-horizon survival, small average per-step regret also does not imply a summable failure probability: repeated small risks can accumulate to eventual failure with probability one.

A viable bridge theorem needs, at minimum:

* a declared common task/environment distribution and a quantitative lower-mass or density-domination condition covering every environment whose survival is claimed;
* a calibrated implication from regret to a per-epoch failure/hazard bound (for example, a margin that makes failure incur at least a known regret cost);
* epoch-wise error bounds that are summable, or another explicit tail condition that controls the infinite intersection;
* compatible policy classes and an explicit mapping from Nayebi's predictive distinctions to OWRV's regimes, observations, and physical safety conditions.

For a finite environment set, a prior floor can convert an average bound into a coarse uniform bound. For a continuous class, full support alone is insufficient; one would also need quantitative mass on neighborhoods and continuity/Lipschitz control of regret and failure with respect to the environment. No formal average-regret-to-uniform-survival theorem was found in the OWRV repository during this pass. The review packet now states that OWRV makes no such bridge claim and treats any regret-to-survival theorem as separate future work; an exact statement and hypotheses would be required before assessing that future theorem.

## Five-organ interpretation

The source supports a careful, relative reading:

* `OpenWorldViability.FiveOrgan` defines a world-relative predicate: all five listed properties are necessary in that model.
* `fiveOrgan_refuted` is a generic logical characterization: failure of that predicate is equivalent to a viable state missing some listed property. By itself, it does not produce a counterexample for a specific biological or engineering model.
* `OpenWorld.open_world_incomplete` gives the open-world result: any finite list can be made incomplete by adding a novel unmet demand with persistent hazard. `closed_world_complete` is explicitly relative to a closed, stipulated demand list.
* `OrganCount.five_demands_need_five` derives a lower bound of five only when there are five persistent demands and every organ serves at most one. `generalist_survives` shows how that count changes when one organ can serve multiple demands.
* `FiveOrganAgent` proves five-organ necessity inside its constructed five-hazard model. Since the model assigns one failure stream per capacity, this establishes the theorem under those modeling choices; empirical evidence must independently validate the demand and capacity mapping.

Thus there is no formal contradiction between a five-organ model being internally viable and “exactly five” not being complete for an open class. The main risk is rhetorical: `fiveOrgan_refuted` is not the theorem that refutes universal completeness; cite `OpenWorld.open_world_incomplete` for that result. The demand-to-capacity mapping is not logically circular if stated as a model premise, but using the resulting ablation theorem as independent evidence for that same mapping would be circular empirically.

## Empirical scope

`FAILED_PREDICTIONS.md` is a strength of the packet: it keeps mathematical validity separate from failures of fixed-upkeep, Brake, Watcher, and other empirical mappings. Preserve that distinction. Negative results reject the tested prediction under its chosen mapping/setup; they do not refute the Lean theorem. They do lower confidence that the stylized premises apply broadly to cells, firms, banks, or organisms.

## Generality priorities

Scores are qualitative (1–5 each); the product is a prioritization aid, not a measured quantity.

| Rank | Gap | Importance × tractability | First proof target |
|---:|---|---:|---|
| 1 | MIMO internal-model principle | 5 × 4 = 20 | Extend the existing SISO feedback theorem to finite-dimensional plant and exosystem matrices. Separate necessity (the controller must represent relevant exosystem modes not already supplied/canceled by the plant-output dynamics) from sufficiency (regulator equations plus stabilizability/detectability). State multiplicity and rank/PBH conditions precisely. This is the cleanest high-value next theorem. |
| 2 | Nonlinear convex upkeep with positive decay | 5 × 3 = 15 | Use the existing bracket and counterexample to define a Bellman/backward-reachability characterization for the exact `(e,R,ρ)` dynamics. First characterize finite-horizon kernels, then prove convergence to the infinite-horizon kernel and identify when an optimal policy has a threshold/switch structure. Avoid assuming the failed greedy rule. This gap is especially relevant because the fixed-upkeep biological prediction failed repeatedly. |
| 3 | Nonlinear Tikhonov–Fenichel viability bridge | 4 × 3 = 12 | Narrow the target: the repo already contains upstream nonlinear Tikhonov/Fenichel formalizations and a critical-tube viability bridge. Prove a new result for state constraints through the fast transient, with explicit normal-hyperbolicity, attraction, and boundary-margin hypotheses. Do not describe the entire classical theorem as absent. |
| 4 | Unbounded novelty/component kinds | 5 × 2 = 10 | Start with a no-go theorem: absent a prior/tail bound, safe fallback, or finite-time identifiability, an adversary can introduce a type that is observationally aliased until after the damage point. Then state a positive theorem under compactness or summable tail mass. |
| 5 | Continuous-state survival without finite binning | 4 × 2 = 8 | Generalize one finite-alphabet detection lemma to standard Borel spaces under a common dominating measure, measurable densities, a uniform Rényi/Bhattacharyya overlap bound, and measurable environment kernels. Prove the prefix and infinite-path extension before coupling it to physical viability. |
| 6 | Kuramoto `N > 2` stability | 3 × 2 = 6 | Fix graph, phase-cohesive domain, frequency spread, and coupling assumptions; prove local/exponential stability in a phase-difference norm, then bridge that set into `Kern`. This is mathematically substantial but less central to the survival theorem. |

If empirical relevance is weighted more heavily than proof tractability, move nonlinear upkeep with decay to the top. For a fast, clean theorem addition, MIMO is the recommended first proof.

## Documentation corrections made alongside this note

The initial paper-to-Lean pass found that the manuscript's abstract did not make physical safety conditional on the certificate premises, the main theorem did not spell out all deterministic certificate obligations, the concrete section said “zero abstract assumptions,” and the failure section claimed every core assumption had a quantitative converse. These passages have been narrowed; the main result now lists the role of the safety hypotheses and names their Lean premises. A follow-up check compiled the paper to 15 pages in three `pdflatex` passes, with 17 labels and 16 citation keys resolving. It checked all 24 appendix entries against their Lean sources: 23 theorem entries appear in `Audit.lean`, while `OWRV.InfiniteSurvival.trajLaw` is a source definition and not a separate audit entry. The manuscript has 119 `\id{}` occurrences overall; these include module names, axioms, and prose references, so they are not a theorem count, and the narrative occurrences were not exhaustively audited.

Across the canonical theorem, paper, review packet, and core map, physical safety is described as conditional on the supplied certificate; the concrete example is identified as restricted but non-vacuous; and the failure discussion refers to selected boundaries rather than a complete converse. The packet's five-organ question points to the actual open-world incompleteness result. Lean changes are docstrings only; no proof terms or theorem declarations changed. GitHub CI run `49827161620` passed both jobs on `1e9d691`; confirm the current `main` CI status before any reviewer invitation. No reviewer has been contacted.
