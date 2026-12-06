import OpenWorldRecursiveViability.Architectures.FiveOrgan.Memory
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Watcher
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Brake
import OpenWorldRecursiveViability.Core.Viability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelay
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherFallback
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Spotlight
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Skin
import OpenWorldRecursiveViability.Architectures.FiveOrgan.TwoSpeed
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SpotlightNoisy
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelay2
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherCompliance
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayD
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayUnstable
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherSpillover
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayEdge
import OpenWorldRecursiveViability.Core.ViabilityStochastic
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Claims
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SkinViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.TwoSpeedViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.MemoryViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SpotlightViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.JointViability
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherDiscerning
import OpenWorldRecursiveViability.Architectures.FiveOrgan.MemoryRandom
import OpenWorldRecursiveViability.Architectures.FiveOrgan.FiveOrganAgent
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SkinSelective
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherDiscernSpill
import OpenWorldRecursiveViability.CrossScale.CrossScale
import OpenWorldRecursiveViability.CrossScale.CrossScaleApprox
import OpenWorldRecursiveViability.CrossScale.CrossScaleHazard
import OpenWorldRecursiveViability.CrossScale.CrossScaleMarkov
import OpenWorldRecursiveViability.CrossScale.CrossScaleLongRun
import OpenWorldRecursiveViability.Architectures.FiveOrgan.OpenWorld
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SpotlightEntropy
import OpenWorldRecursiveViability.Architectures.FiveOrgan.SkinStochastic
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayExact
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayAtEdge
import OpenWorldRecursiveViability.Architectures.FiveOrgan.JointCorrelated
import OpenWorldRecursiveViability.CrossScale.CrossScaleTest
import OpenWorldRecursiveViability.CrossScale.CrossScaleContract
import OpenWorldRecursiveViability.Architectures.FiveOrgan.OrganCount
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeWatcherLatency
import OpenWorldRecursiveViability.Statistics.RowConcentration
import OpenWorldRecursiveViability.CrossScale.CrossScaleContrast
import OpenWorldRecursiveViability.CrossScale.DiffContrast
import OpenWorldRecursiveViability.CrossScale.MarkovOrder
import OpenWorldRecursiveViability.CrossScale.MarkovOrderK
import OpenWorldRecursiveViability.Statistics.RandomCount
import OpenWorldRecursiveViability.CrossScale.FadingMemory
import OpenWorldRecursiveViability.CrossScale.BlockConcentration
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CanonicalAgent
import OpenWorldRecursiveViability.Statistics.PoissonTail
import OpenWorldRecursiveViability.Statistics.PoissonConf
import OpenWorldRecursiveViability.Statistics.PoissonRandom
import OpenWorldRecursiveViability.Statistics.PoissonFlip
import OpenWorldRecursiveViability.Statistics.BernKL
import OpenWorldRecursiveViability.Statistics.BennettDiff
import OpenWorldRecursiveViability.Statistics.BennettRandom
import OpenWorldRecursiveViability.Statistics.Ville
import OpenWorldRecursiveViability.Information.Compression
import OpenWorldRecursiveViability.Information.CompressionInfo
import OpenWorldRecursiveViability.Information.CompressionCode
import OpenWorldRecursiveViability.Statistics.VilleTwoArm
import OpenWorldRecursiveViability.Information.UsefulCompression
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Coupled
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CoupledAblation
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CoupledTransfer
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CoupledRoles
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CoupledPartial
import OpenWorldRecursiveViability.Architectures.FiveOrgan.CoupledStochastic
import OpenWorldRecursiveViability.Dynamics.CoupledEndogenous
import OpenWorldRecursiveViability.Dynamics.EvolutionaryTrap
import OpenWorldRecursiveViability.Dynamics.AdaptiveCompression
import OpenWorldRecursiveViability.Core.GenerativeSelf
import OpenWorldRecursiveViability.Dynamics.MultiAgentEvolution
import OpenWorldRecursiveViability.Dynamics.ModelRevision
import OpenWorldRecursiveViability.Resources.ResourceEcology
import OpenWorldRecursiveViability.Core.RecursiveViability
import OpenWorldRecursiveViability.Information.SensingRate
import OpenWorldRecursiveViability.Information.ControlEntropy
import OpenWorldRecursiveViability.Information.GrowthValue
import OpenWorldRecursiveViability.Information.KnownStart
import OpenWorldRecursiveViability.Information.Scrambling
import OpenWorldRecursiveViability.Information.DataRate
import OpenWorldRecursiveViability.Core.ViabilityUndecidable
import OpenWorldRecursiveViability.Classical.PriceFisher
import OpenWorldRecursiveViability.Classical.Consensus
import OpenWorldRecursiveViability.Resources.Allocation
import OpenWorldRecursiveViability.Classical.Homeostasis
import OpenWorldRecursiveViability.Classical.Variety
import OpenWorldRecursiveViability.Classical.ErrorThreshold
import OpenWorldRecursiveViability.Classical.SystemsMath
import OpenWorldRecursiveViability.Core.OpenWorldViability
import OpenWorldRecursiveViability.Core.KernelBridges
import OpenWorldRecursiveViability.Resources.CapacityCost
import OpenWorldRecursiveViability.Resources.EdgeCapacity
import OpenWorldRecursiveViability.World.ProbSandwich
import OpenWorldRecursiveViability.World.HazardMixture
import OpenWorldRecursiveViability.World.IdentifyValue
import OpenWorldRecursiveViability.World.LearnCost
import OpenWorldRecursiveViability.World.Predict
import OpenWorldRecursiveViability.World.JointStrategy
import OpenWorldRecursiveViability.World.CountableWorlds
import OpenWorldRecursiveViability.World.IdentifyAverage
import OpenWorldRecursiveViability.Information.MaxEntropy
import OpenWorldRecursiveViability.Information.Witness
import OpenWorldRecursiveViability.Classical.EscapeKernel
import OpenWorldRecursiveViability.Resources.UpkeepConvex
import OpenWorldRecursiveViability.Resources.EdgeSlack
import OpenWorldRecursiveViability.Resources.SharedReserve
import OpenWorldRecursiveViability.Classical.BarrierPricing
import OpenWorldRecursiveViability.World.IdentifySurvival
import OpenWorldRecursiveViability.World.IdentifyShannon
import OpenWorldRecursiveViability.Information.NoisyProbe
import OpenWorldRecursiveViability.Information.GoodRegulator
import OpenWorldRecursiveViability.Resources.EdgeClimb
import OpenWorldRecursiveViability.Resources.ClimbKernel
import OpenWorldRecursiveViability.Resources.OverAdaptation
import OpenWorldRecursiveViability.Dynamics.InternalModel
import OpenWorldRecursiveViability.Information.NoisyProbeBound
import OpenWorldRecursiveViability.Classical.TuringInstability
import OpenWorldRecursiveViability.Resources.MurrayLaw
import OpenWorldRecursiveViability.Architectures.FiveOrgan.GoldenEdge
import OpenWorldRecursiveViability.Resources.MurrayGeneral
import OpenWorldRecursiveViability.Resources.InducibleCapacity
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Stacking
import OpenWorldRecursiveViability.Classical.SurvivalSelection
import OpenWorldRecursiveViability.Architectures.FiveOrgan.StackClosure
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Nesting
import OpenWorldRecursiveViability.Architectures.FiveOrgan.ReflexiveFive
import OpenWorldRecursiveViability.Architectures.FiveOrgan.MaxSpend
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Gradient
import OpenWorldRecursiveViability.Architectures.FiveOrgan.Theatre
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherKL
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherTest
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherSequential
import OpenWorldRecursiveViability.Architectures.FiveOrgan.LearnOnce
import OpenWorldRecursiveViability.Information.FiniteEntropy
import OpenWorldRecursiveViability.Information.NoisyCapacity
import OpenWorldRecursiveViability.Dynamics.ShiftAnnihilator
import OpenWorldRecursiveViability.Resources.ReserveShift
import OpenWorldRecursiveViability.Dynamics.LinearStability
import OpenWorldRecursiveViability.Dynamics.VolumeContraction
import OpenWorldRecursiveViability.Dynamics.GrowthRate
import OpenWorldRecursiveViability.Dynamics.Bifurcation1D
import OpenWorldRecursiveViability.Dynamics.HopfLinear
import OpenWorldRecursiveViability.Classical.KuramotoTwo
import OpenWorldRecursiveViability.Dynamics.SlowFast
import OpenWorldRecursiveViability.Classical.PowerLaw
import OpenWorldRecursiveViability.Classical.Phyllotaxis
import OpenWorldRecursiveViability.Classical.EntropyProduction
import OpenWorldRecursiveViability.Classical.Autocatalytic
import OpenWorldRecursiveViability.Resources.DivisionArea
import OpenWorldRecursiveViability.Information.FreeEnergy
import OpenWorldRecursiveViability.Dynamics.JacobianContraction
import OpenWorldRecursiveViability.Dynamics.SlowTracking
import OpenWorldRecursiveViability.Classical.KuramotoN
import OpenWorldRecursiveViability.Classical.GoldenApprox
import OpenWorldRecursiveViability.Dynamics.ControllerModel
import OpenWorldRecursiveViability.Classical.KuramotoLock
import OpenWorldRecursiveViability.Classical.GoldenSharp
import OpenWorldRecursiveViability.Dynamics.Liouville
import OpenWorldRecursiveViability.Resources.SlackHover
import OpenWorldRecursiveViability.Resources.SlackKernel
import OpenWorldRecursiveViability.Resources.SlackDecay
import OpenWorldRecursiveViability.Resources.DriftSigns
import OpenWorldRecursiveViability.Resources.SlackFormula
import OpenWorldRecursiveViability.Resources.DecayGreedy
import OpenWorldRecursiveViability.Resources.DecayValue
import OpenWorldRecursiveViability.Architectures.FiveOrgan.RequisiteThresholds
import OpenWorldRecursiveViability.Dynamics.FastSlowFlow
import OpenWorldRecursiveViability.Classical.Hurwitz
import OpenWorldRecursiveViability.Resources.UpkeepKernel
import OpenWorldRecursiveViability.Resources.NoveltyTransition
import OpenWorldRecursiveViability.Resources.UpkeepFormula
import OpenWorldRecursiveViability.Resources.DetectSurvive
import OpenWorldRecursiveViability.Resources.ExpTail
import OpenWorldRecursiveViability.Resources.ChangePoint
import OpenWorldRecursiveViability.Resources.MultiChange
import OpenWorldRecursiveViability.Resources.AgentChain
import OpenWorldRecursiveViability.Resources.DetectNecessary
import OpenWorldRecursiveViability.Resources.AnytimeDetect
import OpenWorldRecursiveViability.Resources.ValueOfInfo
import OpenWorldRecursiveViability.Resources.GrowState
import OpenWorldRecursiveViability.Resources.AnytimeChain
import OpenWorldRecursiveViability.Resources.Integrated
import OpenWorldRecursiveViability.Resources.AdaptiveSense
import OpenWorldRecursiveViability.Resources.Domains
import OpenWorldRecursiveViability.Resources.Forever
import OpenWorldRecursiveViability.Resources.IntegratedGrow
import OpenWorldRecursiveViability.Resources.TwoStageSense
import OpenWorldRecursiveViability.Resources.OpenWorldUnified
import OpenWorldRecursiveViability.Resources.AdaptiveForever
import OpenWorldRecursiveViability.Resources.CompositeNoisy
import OpenWorldRecursiveViability.Resources.ChernoffLower
import OpenWorldRecursiveViability.Resources.AdaptiveIdentify
import OpenWorldRecursiveViability.Resources.UpkeepConvexFormula
import OpenWorldRecursiveViability.Resources.GrandUnified
import OpenWorldRecursiveViability.Resources.InfiniteSurvival
import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayDiverge
import OpenWorldRecursiveViability.World.McMillan
import OpenWorldRecursiveViability.Information.NoisyCapacityGeneral
import OpenWorldRecursiveViability.Information.StochasticLimits
import OpenWorldRecursiveViability.Architectures.FiveOrgan.WaldUnbounded
import OpenWorldRecursiveViability.Dynamics.InternalModelFeedback
import OpenWorldRecursiveViability.Classical.ClassicalKernelBridges

open OWRV

#print axioms Memory.separates
#print axioms Memory.memoryless_fails
#print axioms Memory.adequate_iff
#print axioms Memory.card_le_of_pairwise
#print axioms Memory.card_le_two_pow
#print axioms Watcher.helps_iff
#print axioms Watcher.helps_iff_threshold
#print axioms Watcher.sham_hurts
#print axioms Watcher.forced_check_formula
#print axioms Watcher.forced_check_tendsto
#print axioms Brake.bounded_of_window
#print axioms Brake.unbounded_of_outside
#print axioms Brake.window_iff
#print axioms Viability.stays_viable
#print axioms Viability.myopic_prefers_exploit
#print axioms Viability.sustain_beats_exploit
#print axioms Viability.sustain_invariant
#print axioms BrakeDelay.E_succ
#print axioms BrakeDelay.delayed_bounded
#print axioms BrakeDelay.delayed_unbounded
#print axioms BrakeDelay.delay_shrinks_window
#print axioms WatcherFallback.fallback_helps_iff
#print axioms WatcherFallback.flip_special_case
#print axioms WatcherFallback.independent_helps_iff
#print axioms WatcherFallback.always_flag_constant
#print axioms WatcherFallback.sham_fallback_hurts
#print axioms Spotlight.payoff_le
#print axioms Spotlight.spot_optimal
#print axioms Spotlight.spot_beats_uniform
#print axioms Spotlight.misdirected_spotlight
#print axioms Skin.skin_invariant
#print axioms Skin.skin_breach
#print axioms Skin.skin_window
#print axioms TwoSpeed.ema_diff
#print axioms TwoSpeed.step_error
#print axioms TwoSpeed.alt_amplitude
#print axioms TwoSpeed.single_rate_conflict
#print axioms TwoSpeed.two_rates_suffice
#print axioms TwoSpeed.conflict_instance
#print axioms SpotlightNoisy.noisy_pick_regret
#print axioms SpotlightNoisy.noisy_spot_near_optimal
#print axioms SpotlightNoisy.noisy_spot_beats_uniform
#print axioms SpotlightNoisy.noisy_spot_can_lose
#print axioms BrakeDelay2.E_formula
#print axioms BrakeDelay2.root_exists
#print axioms BrakeDelay2.b_gt_one
#print axioms BrakeDelay2.delay2_unbounded
#print axioms BrakeDelay2.delay2_shrinks_window
#print axioms BrakeDelay2.delay2_instance
#print axioms BrakeDelay2.root_stable
#print axioms BrakeDelay2.Eg_formula
#print axioms BrakeDelay2.delay2_bounded
#print axioms WatcherCompliance.gainQ_eq
#print axioms WatcherCompliance.perfect_watcher_gain
#print axioms WatcherCompliance.ignored_watcher_useless
#print axioms WatcherCompliance.gain_monotone_in_q
#print axioms BrakeDelay2.root_small
#print axioms BrakeDelay2.delay2_bounded_small
#print axioms BrakeDelay2.delay2_window
#print axioms BrakeDelayD.root_d
#print axioms BrakeDelayD.tele_bound
#print axioms BrakeDelayD.delayD_bounded_small
#print axioms BrakeDelayD.delay1_bounded_small
#print axioms BrakeDelayUnstable.big_root
#print axioms BrakeDelayUnstable.delayD_unbounded
#print axioms BrakeDelayUnstable.nodelay_bounded
#print axioms BrakeDelayUnstable.delay_caps_gain
#print axioms BrakeDelayUnstable.eq_dx
#print axioms BrakeDelayUnstable.delay1_window
#print axioms WatcherSpillover.gainQS_eq
#print axioms WatcherSpillover.no_spill_is_compliance
#print axioms WatcherSpillover.perfect_watcher_spill
#print axioms WatcherSpillover.adversarial_watcher
#print axioms WatcherSpillover.adversarial_full_defer
#print axioms BrakeDelayEdge.edge_rec
#print axioms BrakeDelayEdge.edge_no_decay
#print axioms BrakeDelayEdge.edge_pos
#print axioms BrakeDelayEdge.edge_le_one
#print axioms BrakeDelayEdge.edge_strict_anti
#print axioms BrakeDelayEdge.edge_one
#print axioms BrakeDelayEdge.edge_two
#print axioms ViabilityStochastic.surv_mem
#print axioms ViabilityStochastic.surv_ge
#print axioms ViabilityStochastic.budget_viable
#print axioms ViabilityStochastic.uniform_split
#print axioms ViabilityStochastic.const_hazard_dies
#print axioms ViabilityStochastic.geometric_viable
#print axioms ViabilityStochastic.surv_le_exp
#print axioms ViabilityStochastic.viable_bounded_hazard
#print axioms Claims.absence_fails
#print axioms Claims.misconfigured_worse_than_absent
#print axioms BrakeViability.geom_le
#print axioms BrakeViability.brake_in_window_viable
#print axioms BrakeViability.surv_le_pow
#print axioms BrakeViability.brake_out_of_window_dies
#print axioms WatcherViability.watcher_lowers_hazard
#print axioms WatcherViability.watcher_improves_survival
#print axioms WatcherViability.watcher_strictly_improves
#print axioms WatcherViability.static_watcher_still_dies
#print axioms WatcherViability.learning_watcher_viable
#print axioms WatcherViability.instance_watcher
#print axioms SkinViability.skin_in_window_safe
#print axioms SkinViability.steady_push_above
#print axioms SkinViability.skin_out_of_window_dies
#print axioms TwoSpeedViability.single_rate_dies
#print axioms TwoSpeedViability.two_rates_survive
#print axioms TwoSpeedViability.two_speed_instance
#print axioms MemoryViability.memoryless_trap
#print axioms MemoryViability.memoryless_dies
#print axioms MemoryViability.memory_survives
#print axioms MemoryViability.memory_instance
#print axioms SpotlightViability.meets_survives
#print axioms SpotlightViability.short_dies
#print axioms SpotlightViability.spot_survives_if_any
#print axioms SpotlightViability.demanding_world
#print axioms SpotlightViability.misdirected_world
#print axioms SpotlightViability.spotlight_instance
#print axioms JointViability.joint_eq_steps
#print axioms JointViability.joint_le
#print axioms JointViability.joint_needs_each
#print axioms JointViability.one_out_kills
#print axioms JointViability.all_in_budget
#print axioms JointViability.joint_instance
#print axioms WatcherDiscerning.gain2_eq
#print axioms WatcherDiscerning.constant_q
#print axioms WatcherDiscerning.undiscerning_sham_hurts
#print axioms WatcherDiscerning.discerning_never_hurts
#print axioms WatcherDiscerning.helps_iff_discernment
#print axioms WatcherDiscerning.adversarial_discerning
#print axioms WatcherDiscerning.adversarial_harmless_iff
#print axioms WatcherDiscerning.v6_instance
#print axioms MemoryRandom.rhz_mem
#print axioms MemoryRandom.memoryless_rhz_ge
#print axioms MemoryRandom.surv_le_of_ge
#print axioms MemoryRandom.memoryless_rate
#print axioms MemoryRandom.memoryless_dies_random
#print axioms MemoryRandom.memory_safe_random
#print axioms MemoryRandom.random_instance
#print axioms FiveOrganAgent.agentHz_mem
#print axioms FiveOrganAgent.agent_budget
#print axioms FiveOrganAgent.agent_one_fails
#print axioms FiveOrganAgent.brake_budget
#print axioms FiveOrganAgent.brake_hz_ge
#print axioms FiveOrganAgent.skin_hz_zero
#print axioms FiveOrganAgent.two_speed_hz_zero
#print axioms FiveOrganAgent.memory_hz_zero
#print axioms FiveOrganAgent.spot_hz_zero
#print axioms FiveOrganAgent.five_organs_viable
#print axioms FiveOrganAgent.brake_failure_kills
#print axioms FiveOrganAgent.skin_failure_kills
#print axioms FiveOrganAgent.one_rate_kills
#print axioms FiveOrganAgent.memoryless_kills
#print axioms FiveOrganAgent.short_focus_kills
#print axioms FiveOrganAgent.five_organs_instance
#print axioms SkinSelective.traj2_eq
#print axioms SkinSelective.sel_invariant
#print axioms SkinSelective.sel_breach
#print axioms SkinSelective.leaky_window
#print axioms SkinSelective.window_mono
#print axioms SkinSelective.selective_beats_uniform
#print axioms SkinSelective.selective_instance
#print axioms WatcherDiscernSpill.acc3_eq
#print axioms WatcherDiscernSpill.acc3_no_spill
#print axioms WatcherDiscernSpill.spill_helps_iff
#print axioms WatcherDiscernSpill.adversarial_spill
#print axioms WatcherDiscernSpill.sham_helps_iff
#print axioms WatcherDiscernSpill.honest_spill
#print axioms WatcherDiscernSpill.spill_tradeoff
#print axioms WatcherDiscernSpill.v6_sham_instance
#print axioms WatcherDiscernSpill.v6_all_arms
#print axioms CrossScale.iterate_comm
#print axioms CrossScale.viable_transfer
#print axioms CrossScale.ablation_transfer
#print axioms CrossScale.ablation_kills_iff
#print axioms CrossScale.intact_transfer
#print axioms CrossScale.implements_comp
#print axioms CrossScale.orbit_realizes_anything
#print axioms CrossScale.behaviour_not_enough
#print axioms CrossScale.implements_instance
#print axioms CrossScaleApprox.approx_iterate
#print axioms CrossScaleApprox.geom_le
#print axioms CrossScaleApprox.approx_uniform
#print axioms CrossScaleApprox.robust_stay
#print axioms CrossScaleApprox.robust_leave
#print axioms CrossScaleApprox.robust_ablation
#print axioms CrossScaleApprox.edge_flip
#print axioms CrossScaleHazard.surv_diff
#print axioms CrossScaleHazard.hazard_transfer_stay
#print axioms CrossScaleHazard.hazard_transfer_kill
#print axioms CrossScaleHazard.finite_horizon
#print axioms CrossScaleHazard.constant_mismatch_flips
#print axioms CrossScaleHazard.summable_instance
#print axioms CrossScaleMarkov.lump_sum
#print axioms CrossScaleMarkov.sv_lump
#print axioms CrossScaleMarkov.ablation_lump
#print axioms CrossScaleMarkov.survival_factors
#print axioms CrossScaleMarkov.no_chain_of_split
#print axioms CrossScaleMarkov.split_instance
#print axioms CrossScaleMarkov.lump_instance
#print axioms CrossScaleMarkov.sv_nonneg
#print axioms CrossScaleMarkov.sv_le_one
#print axioms CrossScaleMarkov.sv_out
#print axioms CrossScaleMarkov.markov_hazard_lower
#print axioms CrossScaleMarkov.markov_hazard_upper
#print axioms CrossScaleMarkov.fiber_sum
#print axioms CrossScaleMarkov.sv_approx_lump
#print axioms CrossScaleLongRun.drift_unbounded
#print axioms CrossScaleLongRun.longrun_flip
#print axioms OpenWorld.open_world_incomplete
#print axioms OpenWorld.closed_world_complete
#print axioms OpenWorld.organ_not_universal
#print axioms SpotlightEntropy.gibbs_term
#print axioms SpotlightEntropy.Z_pos
#print axioms SpotlightEntropy.softmax_pos
#print axioms SpotlightEntropy.softmax_sum
#print axioms SpotlightEntropy.log_softmax
#print axioms SpotlightEntropy.softmax_optimal
#print axioms SpotlightEntropy.entropy_le_log
#print axioms SpotlightEntropy.softmax_payoff_ge
#print axioms SpotlightEntropy.softmax_spreads
#print axioms SpotlightEntropy.expected_regret
#print axioms SkinStochastic.skin_step_safe
#print axioms SkinStochastic.exit_le_tail
#print axioms SkinStochastic.exit_ge_push
#print axioms SkinStochastic.surv_anti
#print axioms SkinStochastic.tail_viable
#print axioms SkinStochastic.heavy_tail_dies
#print axioms BrakeDelayExact.polar_pow
#print axioms BrakeDelayExact.roots_inside
#print axioms BrakeDelayExact.eig_root
#print axioms BrakeDelayExact.specRad_lt
#print axioms BrakeDelayExact.exact_edge_stable
#print axioms BrakeDelayExact.unbounded_of_root
#print axioms BrakeDelayExact.param_root
#print axioms BrakeDelayExact.rho_gt
#print axioms BrakeDelayExact.kf_edge
#print axioms BrakeDelayExact.exact_edge_unstable
#print axioms BrakeDelayExact.exact_window
#print axioms BrakeDelayAtEdge.bps_step
#print axioms BrakeDelayAtEdge.unit_bound
#print axioms BrakeDelayAtEdge.sh_pow
#print axioms BrakeDelayAtEdge.aeval_lin
#print axioms BrakeDelayAtEdge.bps_of_roots_inside
#print axioms BrakeDelayAtEdge.lam_norm
#print axioms BrakeDelayAtEdge.lam_conj_norm
#print axioms BrakeDelayAtEdge.lam_root
#print axioms BrakeDelayAtEdge.lam_conj_root
#print axioms BrakeDelayAtEdge.lam_ne
#print axioms BrakeDelayAtEdge.sector_absurd
#print axioms BrakeDelayAtEdge.roots_edge
#print axioms BrakeDelayAtEdge.pC_monic
#print axioms BrakeDelayAtEdge.pC_ne
#print axioms BrakeDelayAtEdge.pC_eval
#print axioms BrakeDelayAtEdge.deriv_ne
#print axioms BrakeDelayAtEdge.count_le_one
#print axioms BrakeDelayAtEdge.roots_decomp
#print axioms BrakeDelayAtEdge.exact_edge_bounded
#print axioms BrakeDelayAtEdge.edge_bounded_window
#print axioms JointCorrelated.P_mono
#print axioms JointCorrelated.P_and_ge
#print axioms JointCorrelated.allAlive_succ
#print axioms JointCorrelated.joint_le_marg
#print axioms JointCorrelated.joint_ge
#print axioms JointCorrelated.corr_all_in_budget
#print axioms JointCorrelated.corr_needs_each
#print axioms JointCorrelated.corr_one_out_kills
#print axioms JointCorrelated.allAlive_two
#print axioms JointCorrelated.dependence_matters
#print axioms OWRV.CrossScaleTest.blk_sum
#print axioms OWRV.CrossScaleTest.blk_nonneg
#print axioms OWRV.CrossScaleTest.blk_dist
#print axioms OWRV.CrossScaleTest.defect_transfer
#print axioms OWRV.CrossScaleTest.certified_transfer
#print axioms OWRV.CrossScaleTest.spread_eq_defect
#print axioms OWRV.CrossScaleTest.data_test
#print axioms OWRV.CrossScaleTest.split_rejects
#print axioms OWRV.CrossScaleTest.lumpable_defect_zero
#print axioms OWRV.CrossScaleTest.split_refutes_lumpable
#print axioms OWRV.CrossScaleContract.B_nonneg
#print axioms OWRV.CrossScaleContract.sv_gap_rec
#print axioms OWRV.CrossScaleContract.B_decay
#print axioms OWRV.CrossScaleContract.B_decay_le
#print axioms OWRV.CrossScaleContract.stayP_le_one
#print axioms OWRV.CrossScaleContract.sv_gap_uniform
#print axioms OWRV.CrossScaleContract.data_test_uniform
#print axioms OWRV.CrossScaleContract.Pl_sv
#print axioms OWRV.CrossScaleContract.Qs_sv
#print axioms OWRV.CrossScaleContract.Pl_defect
#print axioms OWRV.CrossScaleContract.no_uniform_without_exit
#print axioms OWRV.OrganCount.cov_mem
#print axioms OWRV.OrganCount.covered_survives
#print axioms OWRV.OrganCount.uncovered_dies
#print axioms OWRV.OrganCount.viable_covers_all
#print axioms OWRV.OrganCount.single_purpose_count
#print axioms OWRV.OrganCount.fewer_single_purpose_dies
#print axioms OWRV.OrganCount.k_purpose_count
#print axioms OWRV.OrganCount.five_demands_need_five
#print axioms OWRV.OrganCount.generalist_survives
#print axioms OWRV.BrakeWatcherLatency.θ_pos'
#print axioms OWRV.BrakeWatcherLatency.θ_le_pi
#print axioms OWRV.BrakeWatcherLatency.θ_strictAnti
#print axioms OWRV.BrakeWatcherLatency.kEdge_strictAnti
#print axioms OWRV.BrakeWatcherLatency.kEdge_le
#print axioms OWRV.BrakeWatcherLatency.latency_destabilizes
#print axioms OWRV.BrakeWatcherLatency.latency_gap
#print axioms OWRV.BrakeWatcherLatency.latency_breaks_any_gain
#print axioms OWRV.BrakeWatcherLatency.safe_gain_under_latency
#print axioms OWRV.RowConcentration.l1_eq_two_pos
#print axioms OWRV.RowConcentration.l1_witness
#print axioms OWRV.RowConcentration.ind_eq_sum
#print axioms OWRV.RowConcentration.ind_univ
#print axioms OWRV.RowConcentration.ind_mem
#print axioms OWRV.RowConcentration.emp_sum
#print axioms OWRV.RowConcentration.emp_gain
#print axioms OWRV.RowConcentration.mean_ind
#print axioms OWRV.RowConcentration.subset_tail
#print axioms OWRV.RowConcentration.l1_tail
#print axioms OWRV.RowConcentration.rows_tail
#print axioms OWRV.RowConcentration.delta_solves
#print axioms OWRV.CrossScaleContrast.contrast_refutes
#print axioms OWRV.CrossScaleContrast.set_tail
#print axioms OWRV.CrossScaleContrast.t_solves
#print axioms OWRV.DiffContrast.weighted_tail
#print axioms OWRV.DiffContrast.weighted_abs_tail
#print axioms OWRV.DiffContrast.wt_sq_sum
#print axioms OWRV.DiffContrast.wt_centered
#print axioms OWRV.DiffContrast.diff_tail
#print axioms OWRV.DiffContrast.diff_t_solves
#print axioms OWRV.DiffContrast.diff_refutes
#print axioms OWRV.MarkovOrder.lift_blk
#print axioms OWRV.MarkovOrder.lift_nonneg
#print axioms OWRV.MarkovOrder.lift_rowsum
#print axioms OWRV.MarkovOrder.markov_iff_lumpable
#print axioms OWRV.MarkovOrder.sv_markov
#print axioms OWRV.MarkovOrder.markov_check_refutes
#print axioms OWRV.MarkovOrder.order2_of_order1
#print axioms OWRV.MarkovOrder.lift_blk_eq
#print axioms OWRV.MarkovOrder.mem_sv_split
#print axioms OWRV.MarkovOrder.mem_not_markov
#print axioms OWRV.MarkovOrderK.liftH_blk
#print axioms OWRV.MarkovOrderK.order_iff_lumpable
#print axioms OWRV.MarkovOrderK.sv_order
#print axioms OWRV.MarkovOrderK.order_check_refutes
#print axioms OWRV.MarkovOrderK.shift_inj
#print axioms OWRV.MarkovOrderK.tail_shift
#print axioms OWRV.MarkovOrderK.window_order_iff
#print axioms OWRV.MarkovOrderK.window_sv
#print axioms OWRV.RandomCount.random_index_le
#print axioms OWRV.RandomCount.interleave_inj
#print axioms OWRV.RandomCount.random_diff
#print axioms OWRV.RandomCount.random_diff_alpha
#print axioms OWRV.FadingMemory.liftH_nonneg
#print axioms OWRV.FadingMemory.liftH_rowsum
#print axioms OWRV.FadingMemory.liftH_defect_le
#print axioms OWRV.FadingMemory.fading_sv
#print axioms OWRV.FadingMemory.memory_var_bound
#print axioms OWRV.FadingMemory.window_fading_sv
#print axioms OWRV.FadingMemory.geometric_order
#print axioms OWRV.BlockConcentration.blkErr_le
#print axioms OWRV.BlockConcentration.defect_transfer_blk
#print axioms OWRV.BlockConcentration.certified_transfer_blk
#print axioms OWRV.BlockConcentration.data_test_blk
#print axioms OWRV.BlockConcentration.split_rejects_blk
#print axioms OWRV.BlockConcentration.split_refutes_lumpable_blk
#print axioms OWRV.BlockConcentration.ind_map
#print axioms OWRV.BlockConcentration.emp_map
#print axioms OWRV.BlockConcentration.blk_tail
#print axioms OWRV.BlockConcentration.blk_rows_random
#print axioms OWRV.BlockConcentration.blk_delta_solves
#print axioms OWRV.BlockConcentration.blk_rows_alpha
#print axioms OWRV.CanonicalAgent.surv_merge
#print axioms OWRV.CanonicalAgent.mergeHz_mem
#print axioms OWRV.CanonicalAgent.le_mergeHz_left
#print axioms OWRV.CanonicalAgent.le_mergeHz_right
#print axioms OWRV.CanonicalAgent.watchHz_mem
#print axioms OWRV.CanonicalAgent.watch_budget
#print axioms OWRV.CanonicalAgent.canonical_viable
#print axioms OWRV.CanonicalAgent.canon_skin_kills
#print axioms OWRV.CanonicalAgent.memory_part_kills
#print axioms OWRV.CanonicalAgent.memory_one_rate_kills
#print axioms OWRV.CanonicalAgent.memory_memoryless_kills
#print axioms OWRV.CanonicalAgent.canon_spot_kills
#print axioms OWRV.CanonicalAgent.canon_brake_kills
#print axioms OWRV.CanonicalAgent.static_watcher_kills
#print axioms OWRV.CanonicalAgent.canonical_instance
#print axioms OWRV.PoissonTail.exp_le_chord
#print axioms OWRV.PoissonTail.integrable_exp
#print axioms OWRV.PoissonTail.mgf_le
#print axioms OWRV.PoissonTail.mgf_sum_le
#print axioms OWRV.PoissonTail.upper_tail
#print axioms OWRV.PoissonTail.lower_tail
#print axioms OWRV.PoissonTail.upper_opt
#print axioms OWRV.PoissonTail.lower_opt
#print axioms OWRV.PoissonTail.poisKL_alpha
#print axioms OWRV.PoissonTail.upper_alpha
#print axioms OWRV.PoissonTail.lower_alpha
#print axioms OWRV.PoissonTail.two_sided_alpha
#print axioms OWRV.PoissonTail.poisKL_ge
#print axioms OWRV.PoissonTail.beats_hoeffding
#print axioms OWRV.PoissonConf.poisKL_eq
#print axioms OWRV.PoissonConf.poisKL_cont
#print axioms OWRV.PoissonConf.poisKL_zero
#print axioms OWRV.PoissonConf.kl_upper
#print axioms OWRV.PoissonConf.lower_zero
#print axioms OWRV.PoissonConf.kl_lower
#print axioms OWRV.PoissonConf.kl_conf
#print axioms OWRV.PoissonConf.exp_neg_log
#print axioms OWRV.PoissonConf.kl_conf_alpha
#print axioms OWRV.PoissonConf.kl_two_sample
#print axioms OWRV.PoissonConf.kl_two_sample_alpha
#print axioms OWRV.PoissonRandom.kl_conf_random
#print axioms OWRV.PoissonRandom.card_Icc_one
#print axioms OWRV.PoissonRandom.pos_of_Icc
#print axioms OWRV.PoissonRandom.kl_conf_random_alpha
#print axioms OWRV.PoissonRandom.kl_two_sample_random
#print axioms OWRV.PoissonRandom.kl_two_sample_random_alpha
#print axioms OWRV.PoissonFlip.flip_measurable
#print axioms OWRV.PoissonFlip.flip_indep
#print axioms OWRV.PoissonFlip.flip_range
#print axioms OWRV.PoissonFlip.flip_mean
#print axioms OWRV.PoissonFlip.kl_two_sample_flip
#print axioms OWRV.PoissonFlip.kl_two_sample_flip_alpha
#print axioms OWRV.BernKL.mgf_le_bern
#print axioms OWRV.BernKL.bern_pos
#print axioms OWRV.BernKL.mgf_sum_bern
#print axioms OWRV.BernKL.sum_range_mem
#print axioms OWRV.BernKL.upper_tail_bern
#print axioms OWRV.BernKL.binKL_symm
#print axioms OWRV.BernKL.upper_opt_bern
#print axioms OWRV.BernKL.binKL_one
#print axioms OWRV.BernKL.upper_one_bern
#print axioms OWRV.BernKL.binKL_cont
#print axioms OWRV.BernKL.poisKL_le_binKL
#print axioms OWRV.BernKL.kl_upper_bern
#print axioms OWRV.BernKL.flip_avg
#print axioms OWRV.BernKL.kl_lower_bern
#print axioms OWRV.BernKL.kl_conf_bern
#print axioms OWRV.BernKL.kl_conf_bern_alpha
#print axioms OWRV.BernKL.kl_two_sample_bern
#print axioms OWRV.BernKL.kl_two_sample_bern_alpha
#print axioms OWRV.BernKL.kl_conf_bern_random
#print axioms OWRV.BernKL.kl_two_sample_bern_random_alpha

-- BennettDiff
#print axioms OWRV.BennettDiff.phi_nonneg
#print axioms OWRV.BennettDiff.wtail
#print axioms OWRV.BennettDiff.wtail_flip
#print axioms OWRV.BennettDiff.scaled_tail
#print axioms OWRV.BennettDiff.bennett_test
#print axioms OWRV.BennettDiff.tw_stat
#print axioms OWRV.BennettDiff.tw_sum
#print axioms OWRV.BennettDiff.bennett_two_sample
#print axioms OWRV.BennettDiff.wtail_bern
#print axioms OWRV.BennettDiff.scaled_tail_bern
#print axioms OWRV.BennettDiff.bern_diff_test
#print axioms OWRV.BennettDiff.bern_diff_two_sample

-- BennettRandom
#print axioms OWRV.BennettRandom.sum_range_two_mul
#print axioms OWRV.BennettRandom.ew_stat
#print axioms OWRV.BennettRandom.ew_sum
#print axioms OWRV.BennettRandom.bern_diff_random
#print axioms OWRV.BennettRandom.bern_diff_random_alpha

-- Ville
#print axioms OWRV.Ville.mul_le_abs
#print axioms OWRV.Ville.int_exp
#print axioms OWRV.Ville.mgf_pos'
#print axioms OWRV.Ville.g_nonneg
#print axioms OWRV.Ville.g_le
#print axioms OWRV.Ville.g_int
#print axioms OWRV.Ville.g_integral
#print axioms OWRV.Ville.tm_nonneg
#print axioms OWRV.Ville.tm_int
#print axioms OWRV.Ville.tm_eq
#print axioms OWRV.Ville.meas_nat
#print axioms OWRV.Ville.tm_sm
#print axioms OWRV.Ville.tm_martingale
#print axioms OWRV.Ville.ville
#print axioms OWRV.Ville.bern_base_pos
#print axioms OWRV.Ville.ville_bern
#print axioms OWRV.Ville.ville_bern_grid
#print axioms OWRV.Compression.decEquiv_equivalence
#print axioms OWRV.Compression.factor_adequate
#print axioms OWRV.Compression.safeSet_adequate
#print axioms OWRV.Compression.adequate_transport
#print axioms OWRV.Compression.covers_of_safe
#print axioms OWRV.Compression.safe_of_covers
#print axioms OWRV.Compression.adequate_fin_iff
#print axioms OWRV.Compression.bits_iff
#print axioms OWRV.Compression.pairwise_bound_loose
#print axioms OWRV.Compression.seq_sufficient
#print axioms OWRV.Compression.law_factors
#print axioms OWRV.Compression.card_laws_le
#print axioms OWRV.Compression.regret_le
#print axioms OWRV.Compression.expected_regret_le
#print axioms OWRV.Compression.merge_regret_ge
#print axioms OWRV.Compression.approx_compression_survives
#print axioms OWRV.Compression.forget_safe_iff
#print axioms OWRV.Compression.forget_kills
#print axioms OWRV.CompressionInfo.push_nonneg
#print axioms OWRV.CompressionInfo.push_sum
#print axioms OWRV.CompressionInfo.le_push
#print axioms OWRV.CompressionInfo.ent_push_eq
#print axioms OWRV.CompressionInfo.ent_factor_le
#print axioms OWRV.CompressionInfo.ent_le_log_card
#print axioms OWRV.CompressionInfo.safe_entropy_bound
#print axioms OWRV.CompressionInfo.memory_ge_decision_entropy
#print axioms OWRV.CompressionInfo.entropy_bound_tight
#print axioms OWRV.CompressionInfo.seq_sufficient_pos
#print axioms OWRV.CompressionInfo.law_sufficient
#print axioms OWRV.CompressionInfo.law_posUpdatable
#print axioms OWRV.CompressionInfo.law_minimal
#print axioms OWRV.CompressionInfo.compression_budget
#print axioms OWRV.CompressionInfo.summable_compression_viable
#print axioms OWRV.CompressionInfo.useful_compression_task_relative
#print axioms OWRV.CompressionCode.sum_le_one_of_nil
#print axioms OWRV.CompressionCode.kraft
#print axioms OWRV.CompressionCode.kraft_code
#print axioms OWRV.CompressionCode.code_length_ge_entropy
#print axioms OWRV.CompressionCode.push_mul_sum
#print axioms OWRV.CompressionCode.safe_code_bound
#print axioms OWRV.VilleTwoArm.dif_mem
#print axioms OWRV.VilleTwoArm.dif_meas
#print axioms OWRV.VilleTwoArm.int_unit
#print axioms OWRV.VilleTwoArm.dif_mean
#print axioms OWRV.VilleTwoArm.dif_indep
#print axioms OWRV.VilleTwoArm.ville_two_arm
#print axioms OWRV.VilleTwoArm.ville_two_arm_alpha
#print axioms OWRV.UsefulCompression.useful_iff_viable
#print axioms OWRV.UsefulCompression.useful_compression
#print axioms OWRV.UsefulCompression.trivial_useful_iff
#print axioms OWRV.UsefulCompression.useful_compression_full
#print axioms OWRV.Coupled.xa_conv
#print axioms OWRV.Coupled.xd_conv
#print axioms OWRV.Coupled.xC_conv
#print axioms OWRV.Coupled.hd_quarter
#print axioms OWRV.Coupled.hd_one_three
#print axioms OWRV.Coupled.hd_one_six
#print axioms OWRV.Coupled.hd_one_abs_block
#print axioms OWRV.Coupled.hd_one_abs_sum
#print axioms OWRV.Coupled.h_B_delay
#print axioms OWRV.Coupled.h_B_nodelay
#print axioms OWRV.Coupled.h_nB_nodelay
#print axioms OWRV.Coupled.h_nB_delay
#print axioms OWRV.Coupled.sum_quarter
#print axioms OWRV.Coupled.sum_threeq
#print axioms OWRV.Coupled.sum_zero_pow
#print axioms OWRV.Coupled.h_nonneg
#print axioms OWRV.Coupled.h_anti
#print axioms OWRV.Coupled.S_le
#print axioms OWRV.Coupled.S_tendsto
#print axioms OWRV.Coupled.sum_le_initial
#print axioms OWRV.Coupled.sum_le_initial'
#print axioms OWRV.Coupled.sfac_pos
#print axioms OWRV.Coupled.L1_pos
#print axioms OWRV.Coupled.abs_sub_le2
#print axioms OWRV.Coupled.dr_le
#print axioms OWRV.Coupled.card_window
#print axioms OWRV.Coupled.drift_sum_le
#print axioms OWRV.Coupled.traj_le
#print axioms OWRV.Coupled.traj_const
#print axioms OWRV.Coupled.exceed_const
#print axioms OWRV.Coupled.exceed
#print axioms OWRV.Coupled.unstable_exceed
#print axioms OWRV.Coupled.stays_iff
#print axioms OWRV.Coupled.resource_iff
#print axioms OWRV.Coupled.viable_iff
#print axioms OWRV.Coupled.lat_pos
#print axioms OWRV.Coupled.Hs_eq
#print axioms OWRV.Coupled.peak_eq
#print axioms OWRV.Coupled.viable_closed
#print axioms OWRV.Coupled.brake_necessary
#print axioms OWRV.Coupled.watcher_redundant
#print axioms OWRV.Coupled.cost_W
#print axioms OWRV.Coupled.viable_drop_watcher
#print axioms OWRV.Coupled.memory_harmful
#print axioms OWRV.Coupled.memory_helps_noshift
#print axioms OWRV.Coupled.Hs_le_L1
#print axioms OWRV.Coupled.Hs_mono
#print axioms OWRV.Coupled.watcher_helps
#print axioms OWRV.Coupled.spotlight_helps
#print axioms OWRV.Coupled.skin_helps
#print axioms OWRV.Coupled.brake_harmful_nodelay
#print axioms OWRV.CoupledAblation.mk_ok
#print axioms OWRV.CoupledAblation.calm_table
#print axioms OWRV.CoupledAblation.delay_table
#print axioms OWRV.CoupledAblation.shiftFast_table
#print axioms OWRV.CoupledAblation.shiftSlow_table
#print axioms OWRV.CoupledAblation.deadbeatShift_table
#print axioms OWRV.CoupledAblation.hostile_table
#print axioms OWRV.CoupledAblation.poor_table
#print axioms OWRV.CoupledAblation.complementary_MW
#print axioms OWRV.CoupledAblation.substitutable_SP
#print axioms OWRV.CoupledAblation.similar_not_same
#print axioms OWRV.CoupledAblation.harmful_M_B
#print axioms OWRV.CoupledAblation.not_monotone
#print axioms OWRV.CoupledAblation.organ_necessity_relative
#print axioms OWRV.CoupledAblation.brake_nec_suff
#print axioms OWRV.CoupledAblation.resources_bind
#print axioms OWRV.CoupledTransfer.xC_linear
#print axioms OWRV.CoupledTransfer.xC_add
#print axioms OWRV.CoupledTransfer.xC_err_le
#print axioms OWRV.CoupledTransfer.macro_micro_gap
#print axioms OWRV.CoupledTransfer.transfer_viable
#print axioms OWRV.CoupledTransfer.transfer_failure
#print axioms OWRV.CoupledTransfer.transfer_intervention
#print axioms OWRV.CoupledRoles.calm_b
#print axioms OWRV.CoupledRoles.delay_b
#print axioms OWRV.CoupledRoles.shiftFast_b
#print axioms OWRV.CoupledRoles.shiftSlow_b
#print axioms OWRV.CoupledRoles.deadbeat_b
#print axioms OWRV.CoupledRoles.hostile_b
#print axioms OWRV.CoupledRoles.poor_b
#print axioms OWRV.CoupledRoles.roles_calm
#print axioms OWRV.CoupledRoles.roles_delay
#print axioms OWRV.CoupledRoles.roles_shiftFast
#print axioms OWRV.CoupledRoles.roles_shiftSlow
#print axioms OWRV.CoupledRoles.roles_deadbeat
#print axioms OWRV.CoupledRoles.roles_hostile
#print axioms OWRV.CoupledRoles.roles_poor
#print axioms OWRV.CoupledRoles.minimal_calm
#print axioms OWRV.CoupledRoles.minimal_delay
#print axioms OWRV.CoupledRoles.minimal_shiftFast
#print axioms OWRV.CoupledRoles.minimal_shiftSlow
#print axioms OWRV.CoupledRoles.minimal_deadbeat
#print axioms OWRV.CoupledRoles.minimal_hostile
#print axioms OWRV.CoupledRoles.minimal_poor
#print axioms OWRV.CoupledRoles.no_capacity_always_necessary
#print axioms OWRV.CoupledRoles.no_universal_minimum
#print axioms OWRV.CoupledRoles.every_role_occurs
#print axioms OWRV.CoupledRoles.role_flip
#print axioms OWRV.CoupledPartial.unit_le
#print axioms OWRV.CoupledPartial.partial_bound
#print axioms OWRV.CoupledPartial.partial_viable
#print axioms OWRV.CoupledPartial.resPath_adm
#print axioms OWRV.CoupledPartial.res_theta
#print axioms OWRV.CoupledPartial.res_mem
#print axioms OWRV.CoupledPartial.res_traj
#print axioms OWRV.CoupledPartial.partial_unstable
#print axioms OWRV.CoupledPartial.adapt_exact
#print axioms OWRV.CoupledPartial.no_adapt_without_watcher
#print axioms OWRV.CoupledPartial.no_baseline_without_memory
#print axioms OWRV.CoupledPartial.resist_iff
#print axioms OWRV.CoupledPartial.brake_resistance_nodelay
#print axioms OWRV.CoupledPartial.perturbed_loop
#print axioms OWRV.CoupledStochastic.resp_reflect
#print axioms OWRV.CoupledStochastic.sq_reflect
#print axioms OWRV.CoupledStochastic.memLp_resp
#print axioms OWRV.CoupledStochastic.var_resp_eq
#print axioms OWRV.CoupledStochastic.var_resp
#print axioms OWRV.CoupledStochastic.mean_resp
#print axioms OWRV.CoupledStochastic.cheb_resp
#print axioms OWRV.CoupledStochastic.xC_shock
#print axioms OWRV.CoupledEndogenous.step_lower
#print axioms OWRV.CoupledEndogenous.rate_impossible
#print axioms OWRV.CoupledEndogenous.clip_abs
#print axioms OWRV.CoupledEndogenous.rate_sufficient
#print axioms OWRV.CoupledEndogenous.clipPath_is_path
#print axioms OWRV.CoupledEndogenous.rate_iff
#print axioms OWRV.CoupledEndogenous.rate_iff_exogenous
#print axioms OWRV.CoupledEndogenous.regen_closed
#print axioms OWRV.CoupledEndogenous.eventually_neg
#print axioms OWRV.CoupledEndogenous.depletion_kills
#print axioms OWRV.CoupledEndogenous.static_not_recursive
#print axioms OWRV.CoupledEndogenous.exogenous_sustainable
#print axioms OWRV.CoupledEndogenous.mode_zero
#print axioms OWRV.CoupledEndogenous.mode_twice_zero
#print axioms OWRV.CoupledEndogenous.alternate_two
#print axioms OWRV.CoupledEndogenous.alternate_run
#print axioms OWRV.CoupledEndogenous.alternate_unbounded
#print axioms OWRV.CoupledEndogenous.run_zero_stays
#print axioms OWRV.CoupledEndogenous.dwell_two_safe
#print axioms OWRV.CoupledEndogenous.response_lower
#print axioms OWRV.CoupledEndogenous.drift_sum_ge
#print axioms OWRV.CoupledEndogenous.afford_impossible
#print axioms OWRV.CoupledEndogenous.accel_impossible
#print axioms OWRV.CoupledStochastic.h_zero
#print axioms OWRV.CoupledStochastic.sum_sq_le
#print axioms OWRV.CoupledStochastic.stable_fail_le
#print axioms OWRV.CoupledStochastic.stable_horizon_le
#print axioms OWRV.CoupledStochastic.hd1_cases
#print axioms OWRV.CoupledStochastic.hd1_sq
#print axioms OWRV.CoupledStochastic.hd1_sq_sum
#print axioms OWRV.CoupledStochastic.nobrake_var_eq
#print axioms OWRV.CoupledStochastic.nobrake_var_unbounded
#print axioms OWRV.CoupledStochastic.worst_vs_average
#print axioms OWRV.CoupledStochastic.sustainable_count
#print axioms OWRV.RecursiveViability.kern_inv
#print axioms OWRV.RecursiveViability.strategy_preserves
#print axioms OWRV.RecursiveViability.recursive_sub_kern
#print axioms OWRV.RecursiveViability.reach_append
#print axioms OWRV.RecursiveViability.toStrat_after
#print axioms OWRV.RecursiveViability.feedback_suffices
#print axioms OWRV.RecursiveViability.recursive_iff
#print axioms OWRV.RecursiveViability.leave_doomed
#print axioms OWRV.RecursiveViability.valence_iff
#print axioms OWRV.RecursiveViability.kern_mono
#print axioms OWRV.RecursiveViability.unrestricted_empty
#print axioms OWRV.RecursiveViability.kern_sub_kernN
#print axioms OWRV.RecursiveViability.kernN_succ_sub
#print axioms OWRV.RecursiveViability.kernN_anti
#print axioms OWRV.RecursiveViability.kern_eq_iInter
#print axioms OWRV.RecursiveViability.countdown_kernN
#print axioms OWRV.RecursiveViability.countdown_kern_empty
#print axioms OWRV.RecursiveViability.finite_horizon_not_recursive
#print axioms OWRV.ResourceEcology.index_step
#print axioms OWRV.ResourceEcology.tipping
#print axioms OWRV.ResourceEcology.sustain_iff
#print axioms OWRV.ResourceEcology.rescue
#print axioms OWRV.ResourceEcology.entrant_kills
#print axioms OWRV.ModelRevision.errs_succ
#print axioms OWRV.ModelRevision.mem_surv
#print axioms OWRV.ModelRevision.surv_succ
#print axioms OWRV.ModelRevision.surv_sub
#print axioms OWRV.ModelRevision.true_mem
#print axioms OWRV.ModelRevision.inadequacy_detected
#print axioms OWRV.ModelRevision.errors_add_card
#print axioms OWRV.ModelRevision.errors_lt_card
#print axioms OWRV.ModelRevision.reserve_survives
#print axioms OWRV.ModelRevision.halving_errors
#print axioms OWRV.ModelRevision.inadequacy_undetectable
#print axioms OWRV.ModelRevision.hist_foil
#print axioms OWRV.ModelRevision.no_universal_predictor
#print axioms OWRV.ModelRevision.novelty_kills
#print axioms OWRV.ModelRevision.alias_fatal
#print axioms OWRV.MultiAgentEvolution.joint_of_guarantee
#print axioms OWRV.MultiAgentEvolution.cooperation_needed
#print axioms OWRV.MultiAgentEvolution.agreement_helps
#print axioms OWRV.MultiAgentEvolution.agreement_is_necessary
#print axioms OWRV.GenerativeSelf.belief_iff
#print axioms OWRV.GenerativeSelf.belief_sound
#print axioms OWRV.GenerativeSelf.belief_exact
#print axioms OWRV.GenerativeSelf.correct_sub_predict
#print axioms OWRV.GenerativeSelf.predict_mono
#print axioms OWRV.GenerativeSelf.imagine_mono
#print axioms OWRV.GenerativeSelf.imagination_grows
#print axioms OWRV.GenerativeSelf.hsafe_iff
#print axioms OWRV.GenerativeSelf.viable_iff_belief_kern
#print axioms OWRV.GenerativeSelf.belief_policy_suffices
#print axioms OWRV.GenerativeSelf.belief_kern_anti
#print axioms OWRV.GenerativeSelf.correction_needed
#print axioms OWRV.GenerativeSelf.joint_needed
#print axioms OWRV.GenerativeSelf.post_eq
#print axioms OWRV.GenerativeSelf.gain_opt
#print axioms OWRV.GenerativeSelf.extremes_worse
#print axioms OWRV.GenerativeSelf.uncorrected_unbounded
#print axioms OWRV.GenerativeSelf.corrected_bounded
#print axioms OWRV.GenerativeSelf.sim_sound
#print axioms OWRV.GenerativeSelf.sim_unsound
#print axioms OWRV.GenerativeSelf.selfmodel_unsound
#print axioms OWRV.GenerativeSelf.sensor_valuation_fatal
#print axioms OWRV.EvolutionaryTrap.hist_length
#print axioms OWRV.EvolutionaryTrap.same_hist
#print axioms OWRV.EvolutionaryTrap.hot_stove
#print axioms OWRV.EvolutionaryTrap.escape_iff_explores
#print axioms OWRV.EvolutionaryTrap.cnt_succ
#print axioms OWRV.EvolutionaryTrap.cnt_mono
#print axioms OWRV.EvolutionaryTrap.cnt_unbounded
#print axioms OWRV.EvolutionaryTrap.no_free_escape
#print axioms OWRV.EvolutionaryTrap.lethal_first
#print axioms OWRV.EvolutionaryTrap.rate_bound
#print axioms OWRV.EvolutionaryTrap.act_periodic
#print axioms OWRV.EvolutionaryTrap.cnt_periodic
#print axioms OWRV.EvolutionaryTrap.explore_sustainable
#print axioms OWRV.EvolutionaryTrap.blind_fails
#print axioms OWRV.AdaptiveCompression.irrelevant_code
#print axioms OWRV.AdaptiveCompression.relevant_code
#print axioms OWRV.AdaptiveCompression.predictable_not_valuable
#print axioms OWRV.AdaptiveCompression.full_breakeven
#print axioms OWRV.AdaptiveCompression.revise_beats_full
#print axioms OWRV.AdaptiveCompression.free_tracking_wins
#print axioms OWRV.AdaptiveCompression.rate_threshold
#print axioms OWRV.AdaptiveCompression.threshold_mono
#print axioms OWRV.AdaptiveCompression.revise_only_viable
#print axioms OWRV.SensingRate.exists_cell
#print axioms OWRV.SensingRate.cell_spec
#print axioms OWRV.SensingRate.cell_safe
#print axioms OWRV.SensingRate.count_needed
#print axioms OWRV.SensingRate.step_iff
#print axioms OWRV.SensingRate.forever_iff
#print axioms OWRV.SensingRate.messages_iff
#print axioms OWRV.SensingRate.bits_forever_iff
#print axioms OWRV.SensingRate.blind_dies
#print axioms OWRV.SensingRate.sensor_error_iff
#print axioms OWRV.SensingRate.critical_error
#print axioms OWRV.ControlEntropy.ent_eq
#print axioms OWRV.ControlEntropy.mC_nonneg
#print axioms OWRV.ControlEntropy.J_zero
#print axioms OWRV.ControlEntropy.J_eq
#print axioms OWRV.ControlEntropy.cond_nonneg
#print axioms OWRV.ControlEntropy.cond_sum
#print axioms OWRV.ControlEntropy.cond_chain
#print axioms OWRV.ControlEntropy.ent_mix_ge
#print axioms OWRV.ControlEntropy.mC_sum
#print axioms OWRV.ControlEntropy.closed_eq
#print axioms OWRV.ControlEntropy.touchette_lloyd
#print axioms OWRV.ControlEntropy.ent_nonneg
#print axioms OWRV.ControlEntropy.img_nonneg
#print axioms OWRV.ControlEntropy.img_sum
#print axioms OWRV.ControlEntropy.openSet_bdd
#print axioms OWRV.ControlEntropy.touchette_lloyd_sup
#print axioms OWRV.ControlEntropy.mX_eq_mix
#print axioms OWRV.ControlEntropy.mi_nonneg
#print axioms OWRV.ControlEntropy.ent_le_entJ
#print axioms OWRV.ControlEntropy.mi_le_log_card
#print axioms OWRV.ControlEntropy.reduction_le_messages
#print axioms OWRV.ControlEntropy.cnot_tight
#print axioms OWRV.ControlEntropy.log_four
#print axioms OWRV.ControlEntropy.same_state_fails
#print axioms OWRV.GrowthValue.mi_eq
#print axioms OWRV.GrowthValue.mix_mean
#print axioms OWRV.GrowthValue.J_le_mC
#print axioms OWRV.GrowthValue.J_le_mX
#print axioms OWRV.GrowthValue.mix_dist
#print axioms OWRV.GrowthValue.mix_survives
#print axioms OWRV.GrowthValue.value_le_mi
#print axioms OWRV.GrowthValue.mean_diag
#print axioms OWRV.GrowthValue.kelly_blind
#print axioms OWRV.GrowthValue.kelly_cue
#print axioms OWRV.GrowthValue.kelly_value_eq
#print axioms OWRV.GrowthValue.indiv_eq
#print axioms OWRV.GrowthValue.indiv_value_le
#print axioms OWRV.GrowthValue.log_eight
#print axioms OWRV.GrowthValue.mi_Jxy
#print axioms OWRV.GrowthValue.indiv_beats_mi
#print axioms OWRV.SensingRate.vol_fat
#print axioms OWRV.SensingRate.hist_congr
#print axioms OWRV.SensingRate.reach_step
#print axioms OWRV.SensingRate.grow
#print axioms OWRV.SensingRate.known_start_iff
#print axioms OWRV.Scrambling.st_succ
#print axioms OWRV.Scrambling.st_one
#print axioms OWRV.Scrambling.hist_clean
#print axioms OWRV.Scrambling.first_scrambled_fatal
#print axioms OWRV.Scrambling.scramble_iff
#print axioms OWRV.Scrambling.wt_nonneg
#print axioms OWRV.Scrambling.wt_sum
#print axioms OWRV.Scrambling.wt_clean
#print axioms OWRV.Scrambling.wt_first
#print axioms OWRV.Scrambling.separation
#print axioms OWRV.DataRate.len
#print axioms OWRV.DataRate.diff
#print axioms OWRV.DataRate.radius_lower
#print axioms OWRV.DataRate.R_pos
#print axioms OWRV.DataRate.zoom
#print axioms OWRV.DataRate.stabilise_iff
#print axioms OWRV.ViabilityUndecidable.haltSys_iterate
#print axioms OWRV.ViabilityUndecidable.haltSys_fail_primrec
#print axioms OWRV.ViabilityUndecidable.haltSys_viable_iff
#print axioms OWRV.ViabilityUndecidable.viability_undecidable
#print axioms OWRV.ViabilityUndecidable.viability_not_re
#print axioms OWRV.ViabilityUndecidable.failure_re
#print axioms OWRV.ViabilityUndecidable.horizon_decidable
#print axioms OWRV.ViabilityUndecidable.visited_early
#print axioms OWRV.ViabilityUndecidable.finite_viable_iff
#print axioms OWRV.ViabilityUndecidable.finite_decidable
#print axioms OWRV.PriceFisher.centred
#print axioms OWRV.PriceFisher.price
#print axioms OWRV.PriceFisher.fisher_eq
#print axioms OWRV.PriceFisher.var_nonneg
#print axioms OWRV.PriceFisher.fisher
#print axioms OWRV.PriceFisher.rep_sum
#print axioms OWRV.PriceFisher.rep_mean_up
#print axioms OWRV.Consensus.le_hi
#print axioms OWRV.Consensus.lo_le
#print axioms OWRV.Consensus.spread_nonneg
#print axioms OWRV.Consensus.sum_gap_hi
#print axioms OWRV.Consensus.sum_gap_lo
#print axioms OWRV.Consensus.step_le_hi
#print axioms OWRV.Consensus.lo_le_step
#print axioms OWRV.Consensus.hi_step_le
#print axioms OWRV.Consensus.lo_le_lo_step
#print axioms OWRV.Consensus.step_le_mix
#print axioms OWRV.Consensus.mix_le_step
#print axioms OWRV.Consensus.spread_step
#print axioms OWRV.Consensus.spread_iter
#print axioms OWRV.Consensus.consensus
#print axioms OWRV.Allocation.gibbs
#print axioms OWRV.Allocation.kelly
#print axioms OWRV.Allocation.jensen_log
#print axioms OWRV.Homeostasis.prop_offset
#print axioms OWRV.Homeostasis.prop_offset_ne
#print axioms OWRV.Homeostasis.integral_fixed
#print axioms OWRV.Homeostasis.integral_error
#print axioms OWRV.Homeostasis.integral_converges
#print axioms OWRV.Homeostasis.overgain_no_converge
#print axioms OWRV.Variety.requisite_variety
#print axioms OWRV.Variety.perfect_needs
#print axioms OWRV.ErrorThreshold.den_ge
#print axioms OWRV.ErrorThreshold.step_nonneg
#print axioms OWRV.ErrorThreshold.step_le
#print axioms OWRV.ErrorThreshold.extinct
#print axioms OWRV.ErrorThreshold.fixed
#print axioms OWRV.ErrorThreshold.xstar_pos_iff
#print axioms OWRV.ErrorThreshold.xstar_le_one
#print axioms OWRV.ErrorThreshold.step_mono
#print axioms OWRV.ErrorThreshold.grows_below
#print axioms OWRV.ErrorThreshold.persist
#print axioms OWRV.ErrorThreshold.threshold_len
#print axioms OWRV.SystemsMath.band_kern
#print axioms OWRV.SystemsMath.integral_kern
#print axioms OWRV.SystemsMath.unregulable_empty
#print axioms OWRV.SystemsMath.consensus_viable
#print axioms OWRV.SystemsMath.master_viable
#print axioms OWRV.SystemsMath.master_not_viable
#print axioms OWRV.OpenWorldViability.uviable_iff
#print axioms OWRV.OpenWorldViability.uviable_known
#print axioms OWRV.OpenWorldViability.switching_uviable
#print axioms OWRV.OpenWorldViability.sandwich
#print axioms OWRV.OpenWorldViability.novelty_unviable
#print axioms OWRV.OpenWorldViability.repeat_switching
#print axioms OWRV.OpenWorldViability.repeat_unknown
#print axioms OWRV.OpenWorldViability.blind_known
#print axioms OWRV.OpenWorldViability.blind_unknown
#print axioms OWRV.OpenWorldViability.gaps_strict
#print axioms OWRV.OpenWorldViability.necessary_up
#print axioms OWRV.OpenWorldViability.sufficient_down
#print axioms OWRV.OpenWorldViability.not_necessary_iff
#print axioms OWRV.OpenWorldViability.benign_kern
#print axioms OWRV.OpenWorldViability.benign_necessary_iff
#print axioms OWRV.OpenWorldViability.hostile_sufficient_iff
#print axioms OWRV.OpenWorldViability.fiveOrgan_iff
#print axioms OWRV.OpenWorldViability.fiveOrgan_refuted
#print axioms OWRV.OpenWorldViability.fiveOrgan_up
#print axioms OWRV.OpenWorldViability.kern_action_mono
#print axioms OWRV.KernelBridges.kern_iff_run
#print axioms OWRV.KernelBridges.drift_kern_iff
#print axioms OWRV.KernelBridges.drift_kern_empty
#print axioms OWRV.KernelBridges.resource_kern_iff_sustainable
#print axioms OWRV.KernelBridges.resource_kern_iff
#print axioms OWRV.KernelBridges.prod_kern
#print axioms OWRV.KernelBridges.env_resource_kern_iff
#print axioms OWRV.CapacityCost.upkeep_necessary
#print axioms OWRV.CapacityCost.edge_viable
#print axioms OWRV.CapacityCost.kern_nonempty_iff
#print axioms OWRV.CapacityCost.upkeep_shrinks
#print axioms OWRV.CapacityCost.income_enlarges
#print axioms OWRV.CapacityCost.kern_eq
#print axioms OWRV.CapacityCost.reconfig_enlarges
#print axioms OWRV.CapacityCost.clip_of_mem
#print axioms OWRV.CapacityCost.clip_le
#print axioms OWRV.CapacityCost.reconf_upkeep_necessary
#print axioms OWRV.CapacityCost.reconf_viable
#print axioms OWRV.CapacityCost.reserve_decides
#print axioms OWRV.EdgeCapacity.potential_le
#print axioms OWRV.EdgeCapacity.capacity_necessary
#print axioms OWRV.EdgeCapacity.edge_kern_iff
#print axioms OWRV.EdgeCapacity.reserve_decides'
#print axioms OWRV.ProbSandwich.ind_le
#print axioms OWRV.ProbSandwich.pStrat_le_known
#print axioms OWRV.ProbSandwich.pKnown_le_one
#print axioms OWRV.ProbSandwich.pStrat_nonneg
#print axioms OWRV.ProbSandwich.safeFor_mono
#print axioms OWRV.ProbSandwich.switching_one
#print axioms OWRV.ProbSandwich.pStrat_eq_known_iff
#print axioms OWRV.ProbSandwich.blind_gap
#print axioms OWRV.HazardMixture.mix_mem
#print axioms OWRV.HazardMixture.mix_lower
#print axioms OWRV.HazardMixture.mix_budget
#print axioms OWRV.HazardMixture.surv_le_pow
#print axioms OWRV.HazardMixture.mix_le_lose
#print axioms OWRV.HazardMixture.lose_world
#print axioms OWRV.IdentifyValue.mix_le_lose_set
#print axioms OWRV.IdentifyValue.weight_le_one
#print axioms OWRV.IdentifyValue.committed_loses
#print axioms OWRV.IdentifyValue.identify_value
#print axioms OWRV.IdentifyValue.identify_value_all
#print axioms OWRV.IdentifyValue.match_example
#print axioms OWRV.LearnCost.learnHaz_mem
#print axioms OWRV.LearnCost.learn_budget
#print axioms OWRV.LearnCost.learn_mix
#print axioms OWRV.LearnCost.surv_le_first
#print axioms OWRV.LearnCost.learn_loss_real
#print axioms OWRV.LearnCost.learn_value
#print axioms OWRV.LearnCost.learn_beats
#print axioms OWRV.LearnCost.commit_beats_learn
#print axioms OWRV.LearnCost.match_threshold
#print axioms OWRV.LearnCost.match_threshold_edge
-- Predict
#print axioms OWRV.Predict.seqProb_pos
#print axioms OWRV.Predict.logLoss_eq
#print axioms OWRV.Predict.mix_ge
#print axioms OWRV.Predict.mix_regret
#print axioms OWRV.Predict.uniform_regret
#print axioms OWRV.Predict.avg_regret
#print axioms OWRV.Predict.perplexity_ratio
#print axioms OWRV.Predict.commit_regret_linear
#print axioms OWRV.Predict.identify_card
#print axioms OWRV.Predict.identify_steps
#print axioms OWRV.Predict.probe_survival
#print axioms OWRV.Predict.identify_cost
#print axioms OWRV.Predict.chain_lower
#print axioms OWRV.Predict.chain_upper
#print axioms OWRV.Predict.window_high
#print axioms OWRV.Predict.window_low
-- JointStrategy
#print axioms OWRV.JointStrategy.feasible_iff
#print axioms OWRV.JointStrategy.feasible_clog
#print axioms OWRV.JointStrategy.optimal_length
#print axioms OWRV.JointStrategy.best_survival
-- CountableWorlds
#print axioms OWRV.CountableWorlds.term_summable
#print axioms OWRV.CountableWorlds.cmix_budget
#print axioms OWRV.CountableWorlds.cmix_set
#print axioms OWRV.CountableWorlds.clos_world
#print axioms OWRV.CountableWorlds.surv_anti
#print axioms OWRV.CountableWorlds.surv_tendsto
#print axioms OWRV.CountableWorlds.cmix_limit
#print axioms OWRV.CountableWorlds.identify_most
#print axioms OWRV.CountableWorlds.informed_lower
#print axioms OWRV.CountableWorlds.surv_lateHit_le
#print axioms OWRV.CountableWorlds.surv_lateHit_gt
#print axioms OWRV.CountableWorlds.survLim_lateHit
#print axioms OWRV.CountableWorlds.no_uniform_horizon
-- IdentifyAverage
#print axioms OWRV.IdentifyAverage.kraft_bool
#print axioms OWRV.IdentifyAverage.gibbs_term
#print axioms OWRV.IdentifyAverage.entropy_le_expected_length
#print axioms OWRV.IdentifyAverage.expected_length_ge
#print axioms OWRV.IdentifyAverage.expected_hazard
#print axioms OWRV.IdentifyAverage.uniform_expected
-- MaxEntropy
#print axioms OWRV.MaxEntropy.negMulLog_le_aux
#print axioms OWRV.MaxEntropy.entropy_le_log_card
#print axioms OWRV.MaxEntropy.entropy_uniform
#print axioms OWRV.MaxEntropy.price_of_not_knowing
-- Witness
#print axioms OWRV.Witness.narrator_mix
#print axioms OWRV.Witness.narrator_regret
#print axioms OWRV.Witness.narrator_eq_coin
#print axioms OWRV.Witness.narrator_card
#print axioms OWRV.Witness.holdout_union
#print axioms OWRV.Witness.holdout_tight
#print axioms OWRV.Witness.sham_cancel
#print axioms OWRV.Witness.no_sham_bias
-- EscapeKernel
#print axioms OWRV.EscapeKernel.kern_auto
#print axioms OWRV.EscapeKernel.escape_step
#print axioms OWRV.EscapeKernel.orbit_grow
#print axioms OWRV.EscapeKernel.filled_eq_kern
#print axioms OWRV.EscapeKernel.quad_zero_iter
#print axioms OWRV.EscapeKernel.filled_zero
#print axioms OWRV.EscapeKernel.noisy_sub_filled
#print axioms OWRV.EscapeKernel.pushed_grow
#print axioms OWRV.EscapeKernel.noisy_strict
-- UpkeepConvex
#print axioms OWRV.UpkeepConvex.upkeep_convex_necessary
#print axioms OWRV.UpkeepConvex.upkeep_convex_recovers
-- EdgeSlack
#print axioms OWRV.EdgeSlack.capacity_necessary_eta
#print axioms OWRV.EdgeSlack.edge_sufficient_eta
#print axioms OWRV.EdgeSlack.edge_kern_iff_eta
#print axioms OWRV.EdgeSlack.eta_zero_recovers
-- SharedReserve
#print axioms OWRV.SharedReserve.shared_necessary
#print axioms OWRV.SharedReserve.shared_sufficient
#print axioms OWRV.SharedReserve.each_not_enough

-- Classical/BarrierPricing
#print axioms OWRV.BarrierPricing.sum_cons
#print axioms OWRV.BarrierPricing.back_eq_paths
#print axioms OWRV.BarrierPricing.knock_eq_paths
#print axioms OWRV.BarrierPricing.knock_zero_of_no_path
#print axioms OWRV.BarrierPricing.weight_nonneg
#print axioms OWRV.BarrierPricing.knock_le_back

-- World/IdentifySurvival
#print axioms OWRV.IdentifySurvival.survival_holder
#print axioms OWRV.IdentifySurvival.pow_rpow_swap
#print axioms OWRV.IdentifySurvival.survival_hazard
#print axioms OWRV.IdentifySurvival.uniform_survival

-- World/IdentifyShannon
#print axioms OWRV.IdentifyShannon.length_bits
#print axioms OWRV.IdentifyShannon.bits_prefix
#print axioms OWRV.IdentifyShannon.bits_inj
#print axioms OWRV.IdentifyShannon.prec_irrefl
#print axioms OWRV.IdentifyShannon.prec_trans
#print axioms OWRV.IdentifyShannon.prec_le
#print axioms OWRV.IdentifyShannon.prec_total
#print axioms OWRV.IdentifyShannon.cnum_ge
#print axioms OWRV.IdentifyShannon.cnum_lt
#print axioms OWRV.IdentifyShannon.length_code
#print axioms OWRV.IdentifyShannon.code_not_prefix
#print axioms OWRV.IdentifyShannon.kraft_converse
#print axioms OWRV.IdentifyShannon.half_pow_shLen_le
#print axioms OWRV.IdentifyShannon.kraft_shLen
#print axioms OWRV.IdentifyShannon.shannon_code
#print axioms OWRV.IdentifyShannon.optimal_within_one

-- Information/NoisyProbe
#print axioms OWRV.NoisyProbe.lik_half
#print axioms OWRV.NoisyProbe.noisy_half_no_gain
#print axioms OWRV.NoisyProbe.guess_attains

-- Information/GoodRegulator
#print axioms OWRV.GoodRegulator.mixture
#print axioms OWRV.GoodRegulator.deterministic_le
#print axioms OWRV.GoodRegulator.optimal_model_exists
#print axioms OWRV.GoodRegulator.optimal_support_const
#print axioms OWRV.GoodRegulator.select_optimal
#print axioms OWRV.GoodRegulator.optimal_not_model

-- Resources/EdgeClimb
#print axioms OWRV.EdgeClimb.hold_sufficient
#print axioms OWRV.EdgeClimb.necessary_everywhere
#print axioms OWRV.EdgeClimb.gap_le
#print axioms OWRV.EdgeClimb.climb_step
#print axioms OWRV.EdgeClimb.climb_sufficient

-- Dynamics/InternalModel
#print axioms OWRV.InternalModel.readout_aeval
#print axioms OWRV.InternalModel.internal_model
#print axioms OWRV.InternalModel.internal_model_family
#print axioms OWRV.InternalModel.scalar_tracks

-- Information/NoisyProbeBound
#print axioms OWRV.NoisyProbeBound.lik_le
#print axioms OWRV.NoisyProbeBound.noisy_bound
#print axioms OWRV.NoisyProbeBound.probes_needed

-- Resources/ClimbKernel
#print axioms OWRV.ClimbKernel.climb_succ'
#print axioms OWRV.ClimbKernel.climb_sub
#print axioms OWRV.ClimbKernel.climb_telescope
#print axioms OWRV.ClimbKernel.climb_necessary
#print axioms OWRV.ClimbKernel.climb_kern_iff
#print axioms OWRV.ClimbKernel.timing_necessary
#print axioms OWRV.ClimbKernel.buy_step
#print axioms OWRV.ClimbKernel.climb_kern_iff_buy

-- Resources/OverAdaptation
#print axioms OWRV.OverAdaptation.err_nonneg
#print axioms OWRV.OverAdaptation.err_phase1
#print axioms OWRV.OverAdaptation.err_le
#print axioms OWRV.OverAdaptation.survives_iff
#print axioms OWRV.OverAdaptation.full_adaptation_dies
#print axioms OWRV.OverAdaptation.full_adaptation_short_run
#print axioms OWRV.OverAdaptation.minimal_adaptation_dies
#print axioms OWRV.OverAdaptation.interior_optimum
#print axioms OWRV.OverAdaptation.sooner_switch_easier
#print axioms OWRV.OverAdaptation.least_capacity_mono
#print axioms OWRV.OverAdaptation.robust_iff
#print axioms OWRV.OverAdaptation.reversible_reserve
#print axioms OWRV.TuringInstability.modeDet_eq
#print axioms OWRV.TuringInstability.modeTr_neg
#print axioms OWRV.TuringInstability.pos_eigen_of_det_neg
#print axioms OWRV.TuringInstability.turing_iff
#print axioms OWRV.TuringInstability.equal_diffusion_stable
#print axioms OWRV.TuringInstability.activator_inhibitor
#print axioms OWRV.TuringInstability.inhibitor_faster
#print axioms OWRV.TuringInstability.most_unstable
#print axioms OWRV.TuringInstability.turing_growth
#print axioms OWRV.TuringInstability.example_turing
#print axioms OWRV.MurrayLaw.cost_sub
#print axioms OWRV.MurrayLaw.cost_min
#print axioms OWRV.MurrayLaw.cost_eq_imp
#print axioms OWRV.MurrayLaw.exists_root
#print axioms OWRV.MurrayLaw.opt_iff
#print axioms OWRV.MurrayLaw.K_pos
#print axioms OWRV.MurrayLaw.K_sq
#print axioms OWRV.MurrayLaw.opt_iff_cube
#print axioms OWRV.MurrayLaw.murray
#print axioms OWRV.MurrayLaw.opt_iff_shear
#print axioms OWRV.MurrayLaw.network_opt_iff
#print axioms OWRV.GoldenEdge.half_angle
#print axioms OWRV.GoldenEdge.kEdge_mul_diag
#print axioms OWRV.GoldenEdge.kEdge_eq_inv_diag
#print axioms OWRV.GoldenEdge.kEdge_one
#print axioms OWRV.GoldenEdge.kEdge_two
#print axioms OWRV.GoldenEdge.kEdge_two_golden
#print axioms OWRV.GoldenEdge.diag_five_two
#print axioms OWRV.MurrayGeneral.w_sum
#print axioms OWRV.MurrayGeneral.w₁_pos
#print axioms OWRV.MurrayGeneral.w₂_pos
#print axioms OWRV.MurrayGeneral.G_const
#print axioms OWRV.MurrayGeneral.G_le_cost
#print axioms OWRV.MurrayGeneral.cost_eq_G_of_stationary
#print axioms OWRV.MurrayGeneral.cost_min
#print axioms OWRV.MurrayGeneral.rStar_pos
#print axioms OWRV.MurrayGeneral.rStar_stationary
#print axioms OWRV.MurrayGeneral.stationary_flow_iff
#print axioms OWRV.MurrayGeneral.optimal_power
#print axioms OWRV.MurrayGeneral.branch_law
#print axioms OWRV.MurrayGeneral.alpha_laminar
#print axioms OWRV.MurrayGeneral.alpha_rough
#print axioms OWRV.MurrayGeneral.alpha_blasius
#print axioms OWRV.InducibleCapacity.errEp_eq
#print axioms OWRV.InducibleCapacity.episode_safe_iff
#print axioms OWRV.InducibleCapacity.forever_iff
#print axioms OWRV.InducibleCapacity.con_survives_iff
#print axioms OWRV.InducibleCapacity.ind_survives_iff
#print axioms OWRV.InducibleCapacity.saving
#print axioms OWRV.InducibleCapacity.inducible_wins
#print axioms OWRV.InducibleCapacity.constitutive_wins
#print axioms OWRV.InducibleCapacity.max_latency
#print axioms OWRV.InducibleCapacity.rarer_demand_helps
-- Classical/SurvivalSelection
#print axioms OWRV.SurvivalSelection.select_shift
#print axioms OWRV.SurvivalSelection.neutral
#print axioms OWRV.SurvivalSelection.necessary_fixes
#print axioms OWRV.SurvivalSelection.necessary_raises
-- Architectures/FiveOrgan/Stacking
#print axioms OWRV.Stacking.implements_id
#print axioms OWRV.Stacking.tower
#print axioms OWRV.Stacking.tower_viable
#print axioms OWRV.Stacking.tower_ablation_kills_iff
#print axioms OWRV.Stacking.meet_iff
#print axioms OWRV.Stacking.single_fails
#print axioms OWRV.Stacking.enough_units
#print axioms OWRV.Stacking.collective_beats_single
#print axioms OWRV.Stacking.survivable_iff
#print axioms OWRV.Stacking.capability_mono
#print axioms OWRV.Stacking.drop_loses_iff
-- Architectures/FiveOrgan/StackClosure
#print axioms OWRV.StackClosure.lvl_succ
#print axioms OWRV.StackClosure.lvl_step
#print axioms OWRV.StackClosure.lvl_mono
#print axioms OWRV.StackClosure.survivable_up
#print axioms OWRV.StackClosure.fixed_after
#print axioms OWRV.StackClosure.stabilizes
#print axioms OWRV.StackClosure.full_closed
#print axioms OWRV.StackClosure.missing_propagates
#print axioms OWRV.StackClosure.missing_kills_next
#print axioms OWRV.StackClosure.slow_gives_skin
#print axioms OWRV.StackClosure.capT_succ
#print axioms OWRV.StackClosure.level_meets_iff
#print axioms OWRV.StackClosure.cap_tower_ge
-- Architectures/FiveOrgan/Nesting
#print axioms OWRV.Nesting.card_organ
#print axioms OWRV.Nesting.mem_build
#print axioms OWRV.Nesting.build_mono
#print axioms OWRV.Nesting.build_univ
#print axioms OWRV.Nesting.skin_needs_slow
#print axioms OWRV.Nesting.slow_gives_skin_build
#print axioms OWRV.Nesting.slow_mem_build
#print axioms OWRV.Nesting.build_idem
#print axioms OWRV.Nesting.all_five_everywhere
#print axioms OWRV.Nesting.same_five_above
#print axioms OWRV.Nesting.no_new_kinds
#print axioms OWRV.Nesting.slow_lost_forever
#print axioms OWRV.Nesting.amnesiac_no_skin
#print axioms OWRV.Nesting.amnesiac_fails
#print axioms OWRV.Nesting.amnesiac_cell_has_skin
#print axioms OWRV.Nesting.capacity_grows

-- Architectures/FiveOrgan/ReflexiveFive
#print axioms OWRV.ReflexiveFive.kern_of_safe_policy
#print axioms OWRV.ReflexiveFive.unexploitable_iff
#print axioms OWRV.ReflexiveFive.exploited
#print axioms OWRV.ReflexiveFive.coupled_exploited
#print axioms OWRV.ReflexiveFive.all_features_all_functions
#print axioms OWRV.ReflexiveFive.change_row
#print axioms OWRV.ReflexiveFive.drift_row
#print axioms OWRV.ReflexiveFive.exposure_row
#print axioms OWRV.ReflexiveFive.delay_row
#print axioms OWRV.ReflexiveFive.overload_row
#print axioms OWRV.ReflexiveFive.rows_not_one_to_one
#print axioms OWRV.ReflexiveFive.reflexive_five

-- Architectures/FiveOrgan/MaxSpend
#print axioms OWRV.MaxSpend.spend_more_dies
#print axioms OWRV.MaxSpend.more_is_not_better
#print axioms OWRV.MaxSpend.poor_max_unaffordable
#print axioms OWRV.MaxSpend.poor_empty_survives

-- Architectures/FiveOrgan/Gradient
#print axioms OWRV.Gradient.carnot_nonneg
#print axioms OWRV.Gradient.carnot_lt_one
#print axioms OWRV.Gradient.carnot_eq_zero_iff
#print axioms OWRV.Gradient.cost_nonpos
#print axioms OWRV.Gradient.budget_caps
#print axioms OWRV.Gradient.no_budget_no_organs
#print axioms OWRV.Gradient.no_gradient_no_organs
#print axioms OWRV.Gradient.hostileAt_ok
#print axioms OWRV.Gradient.cost_le_half
#print axioms OWRV.Gradient.cost_five
#print axioms OWRV.Gradient.viable_hostileAt
#print axioms OWRV.Gradient.hostile_survivable_iff
#print axioms OWRV.Gradient.no_gradient_hostile
#print axioms OWRV.Gradient.min_gradient
#print axioms OWRV.Gradient.hostile_min_gradient
#print axioms OWRV.Gradient.gradient_mono

-- Architectures/FiveOrgan/Theatre
#print axioms OWRV.Theatre.theatre_reach
#print axioms OWRV.Theatre.theatre_lift
#print axioms OWRV.Theatre.full_obs_kern
#print axioms OWRV.Theatre.monitor_cannot_save
#print axioms OWRV.Theatre.partial_obs_monitor_needed

-- Architectures/FiveOrgan/WatcherKL
#print axioms OWRV.WatcherKL.term_eq
#print axioms OWRV.WatcherKL.excess_eq_kl
#print axioms OWRV.WatcherKL.term_ge
#print axioms OWRV.WatcherKL.kl_nonneg
#print axioms OWRV.WatcherKL.kl_eq_zero_iff
#print axioms OWRV.WatcherKL.blind_regret
#print axioms OWRV.WatcherKL.watcher_regret
#print axioms OWRV.WatcherKL.watcher_worth_iff
#print axioms OWRV.WatcherKL.no_shift_no_watcher
#print axioms OWRV.WatcherKL.shift_makes_watcher_worth
#print axioms OWRV.WatcherKL.worth_of_delay_bound

-- Architectures/FiveOrgan/LearnOnce
#print axioms OWRV.LearnOnce.g_succ_le
#print axioms OWRV.LearnOnce.g_anti
#print axioms OWRV.LearnOnce.g_le
#print axioms OWRV.LearnOnce.q_anti
#print axioms OWRV.LearnOnce.Hc_mono
#print axioms OWRV.LearnOnce.Hc_nonneg
#print axioms OWRV.LearnOnce.lat_mono
#print axioms OWRV.LearnOnce.cost_eq
#print axioms OWRV.LearnOnce.sfac_eq
#print axioms OWRV.LearnOnce.peakC_mono
#print axioms OWRV.LearnOnce.viable_mono
#print axioms OWRV.LearnOnce.learn_once
#print axioms OWRV.LearnOnce.five_everywhere_easier
#print axioms OWRV.GoldenEdge.kEdge_three_cubic
#print axioms OWRV.WatcherTest.mass
#print axioms OWRV.WatcherTest.prod_nonneg'
#print axioms OWRV.WatcherTest.prod_q_exp
#print axioms OWRV.WatcherTest.false_alarm
#print axioms OWRV.WatcherTest.factor
#print axioms OWRV.WatcherTest.prod_p_bc
#print axioms OWRV.WatcherTest.missed_detection
#print axioms OWRV.WatcherTest.sqrt_le_avg
#print axioms OWRV.WatcherTest.sqrt_lt_avg
#print axioms OWRV.WatcherTest.bc_nonneg
#print axioms OWRV.WatcherTest.bc_le_one
#print axioms OWRV.WatcherTest.bc_lt_one
#print axioms OWRV.WatcherTest.miss_eventually_small
#print axioms OWRV.WatcherTest.llr_mean
#print axioms OWRV.WatcherTest.test_worth_iff
#print axioms OWRV.WatcherTest.worth_of_test
#print axioms OWRV.WatcherSequential.wald
#print axioms OWRV.WatcherSequential.gain_stop
#print axioms OWRV.WatcherSequential.overshoot
#print axioms OWRV.WatcherSequential.delay_bound
#print axioms OWRV.WatcherSequential.false_alarm_seq
#print axioms OWRV.WatcherSequential.alpha_test
#print axioms OWRV.WatcherSequential.worth_of_sequential
#print axioms OWRV.WatcherSequential.psum_zero
#print axioms OWRV.WatcherSequential.psum_cons_succ
#print axioms OWRV.WatcherSequential.crossed_cons
#print axioms OWRV.WatcherSequential.below_zero
#print axioms OWRV.WatcherSequential.below_cons
#print axioms OWRV.WatcherSequential.count_cons
#print axioms OWRV.WatcherSequential.split_sum
#print axioms OWRV.WatcherSequential.mass_one
#print axioms OWRV.WatcherSequential.alarmP_eq
#print axioms OWRV.WatcherSequential.steps_eq
#print axioms OWRV.FiniteEntropy.sum_negMulLog_le
#print axioms OWRV.FiniteEntropy.H_nonneg
#print axioms OWRV.FiniteEntropy.H_le_log_card
#print axioms OWRV.FiniteEntropy.group_two
#print axioms OWRV.FiniteEntropy.fano
#print axioms OWRV.FiniteEntropy.split_sum
#print axioms OWRV.FiniteEntropy.prod_mass
#print axioms OWRV.FiniteEntropy.H_iid
#print axioms OWRV.FiniteEntropy.H_bij
#print axioms OWRV.NoisyCapacity.flips_injective
#print axioms OWRV.NoisyCapacity.flips_bijective
#print axioms OWRV.NoisyCapacity.bsc_sum
#print axioms OWRV.NoisyCapacity.H_bsc
#print axioms OWRV.NoisyCapacity.lik_eq
#print axioms OWRV.NoisyCapacity.lik_sum
#print axioms OWRV.NoisyCapacity.lik_entropy
#print axioms OWRV.NoisyCapacity.weak_converse
#print axioms OWRV.ShiftAnnihilator.shift_sub
#print axioms OWRV.ShiftAnnihilator.shift_geom
#print axioms OWRV.ShiftAnnihilator.shift_output
#print axioms OWRV.ShiftAnnihilator.shift_kills
#print axioms OWRV.ShiftAnnihilator.shift_null
#print axioms OWRV.ShiftAnnihilator.geom_null
#print axioms OWRV.ShiftAnnihilator.asymptotic_internal_model
#print axioms OWRV.ShiftAnnihilator.asymptotic_family
#print axioms OWRV.ShiftAnnihilator.tracks_asymptotic
#print axioms OWRV.ReserveShift.kernN_mono
#print axioms OWRV.ReserveShift.kern_mono
#print axioms OWRV.ReserveShift.slack_prepay
#print axioms OWRV.ReserveShift.slack_sandwich
#print axioms OWRV.ReserveShift.kern_slack_necessary
#print axioms OWRV.LinearStability.pow_apply_norm_le
#print axioms OWRV.LinearStability.orbit_tendsto_zero
#print axioms OWRV.LinearStability.pow_eigen
#print axioms OWRV.LinearStability.eigen_norm
#print axioms OWRV.LinearStability.eigen_unbounded
#print axioms OWRV.LinearStability.decay_eigen_lt_one
#print axioms OWRV.LinearStability.iterate_contract
#print axioms OWRV.LinearStability.attractor_of_bound
#print axioms OWRV.LinearStability.local_attractor
#print axioms OWRV.VolumeContraction.image_pow
#print axioms OWRV.VolumeContraction.volume_shrinks
#print axioms OWRV.VolumeContraction.volume_preserved
#print axioms OWRV.VolumeContraction.image_pow_of_invariant
#print axioms OWRV.VolumeContraction.invariant_null
#print axioms OWRV.GrowthRate.growth_rate
#print axioms OWRV.GrowthRate.eventually_rate_lt
#print axioms OWRV.Bifurcation1D.sn_exists_iff
#print axioms OWRV.Bifurcation1D.sn_lower_stable
#print axioms OWRV.Bifurcation1D.sn_upper_unstable
#print axioms OWRV.Bifurcation1D.pf_eq_iff
#print axioms OWRV.Bifurcation1D.pf_only_zero
#print axioms OWRV.Bifurcation1D.pf_branch_stable
#print axioms OWRV.Bifurcation1D.logistic_two_cycle
#print axioms OWRV.HopfLinear.eigen
#print axioms OWRV.HopfLinear.radial_identity
#print axioms OWRV.HopfLinear.circle_invariant
#print axioms OWRV.HopfLinear.inside_grows
#print axioms OWRV.HopfLinear.outside_shrinks
#print axioms OWRV.HopfLinear.no_cycle
#print axioms OWRV.KuramotoTwo.phase_diff
#print axioms OWRV.KuramotoTwo.locked_iff
#print axioms OWRV.KuramotoTwo.locked_stable
#print axioms OWRV.KuramotoTwo.drift
#print axioms OWRV.KuramotoTwo.drift_pos
#print axioms OWRV.SlowFast.fast_closed
#print axioms OWRV.SlowFast.fast_tendsto
#print axioms OWRV.PowerLaw.homogeneous_power
#print axioms OWRV.PowerLaw.sim_dim_iff
#print axioms OWRV.PowerLaw.cantor_dim
#print axioms OWRV.PowerLaw.cantor_count
#print axioms OWRV.Phyllotaxis.one_sub_inv
#print axioms OWRV.Phyllotaxis.golden_angle
#print axioms OWRV.Phyllotaxis.golden_fraction_eq
#print axioms OWRV.Phyllotaxis.never_aligns
#print axioms OWRV.Phyllotaxis.fib_ratio
#print axioms OWRV.EntropyProduction.term_nonneg
#print axioms OWRV.EntropyProduction.term_eq_zero
#print axioms OWRV.EntropyProduction.sigma_nonneg
#print axioms OWRV.EntropyProduction.sigma_eq_zero
#print axioms OWRV.EntropyProduction.sigma_pos
#print axioms OWRV.Autocatalytic.food_sub
#print axioms OWRV.Autocatalytic.cl_closed
#print axioms OWRV.Autocatalytic.cl_mono
#print axioms OWRV.Autocatalytic.raf_sUnion
#print axioms OWRV.Autocatalytic.maxRAF_raf
#print axioms OWRV.Autocatalytic.maxRAF_sub
#print axioms OWRV.Autocatalytic.le_maxRAF
#print axioms OWRV.DivisionArea.halves_area_cube
#print axioms OWRV.DivisionArea.cube_lt
#print axioms OWRV.DivisionArea.area_pos
#print axioms OWRV.DivisionArea.halves_area_gt
#print axioms OWRV.DivisionArea.grown_area_cube
#print axioms OWRV.DivisionArea.membrane_outpaces
#print axioms OWRV.FreeEnergy.term_le
#print axioms OWRV.FreeEnergy.term_lt
#print axioms OWRV.FreeEnergy.flip
#print axioms OWRV.FreeEnergy.KL_eq_neg
#print axioms OWRV.FreeEnergy.KL_nonneg
#print axioms OWRV.FreeEnergy.KL_eq_zero
#print axioms OWRV.FreeEnergy.Z_pos
#print axioms OWRV.FreeEnergy.post_pos
#print axioms OWRV.FreeEnergy.post_sum
#print axioms OWRV.FreeEnergy.F_eq
#print axioms OWRV.FreeEnergy.F_ge
#print axioms OWRV.FreeEnergy.F_eq_iff
#print axioms OWRV.JacobianContraction.image_le
#print axioms OWRV.JacobianContraction.invariant_null
#print axioms OWRV.SlowTracking.gronwall_step
#print axioms OWRV.SlowTracking.step_error
#print axioms OWRV.SlowTracking.tracking
#print axioms OWRV.KuramotoN.coupling_sum_zero
#print axioms OWRV.KuramotoN.sum_vel
#print axioms OWRV.KuramotoN.locked_freq
#print axioms OWRV.KuramotoN.locked_needs
#print axioms OWRV.KuramotoN.spread_forbids
#print axioms OWRV.GoldenApprox.norm_identity
#print axioms OWRV.GoldenApprox.norm_ne_zero
#print axioms OWRV.GoldenApprox.golden_far
#print axioms OWRV.GoldenApprox.leaf_far
#print axioms OWRV.ControllerModel.driven_null
#print axioms OWRV.ControllerModel.controller_internal_model
#print axioms OWRV.KuramotoLock.lock_exists
#print axioms OWRV.KuramotoLock.critical_bracket
#print axioms OWRV.GoldenSharp.fib_err
#print axioms OWRV.GoldenSharp.fib_prod
#print axioms OWRV.GoldenSharp.fib_abs
#print axioms OWRV.GoldenSharp.psi_sq_lt
#print axioms OWRV.GoldenSharp.psi_pow_bounds
#print axioms OWRV.GoldenSharp.abs_bounds
#print axioms OWRV.GoldenSharp.fib_sharp
#print axioms OWRV.GoldenSharp.fib_tendsto
#print axioms OWRV.Liouville.line_deriv
#print axioms OWRV.Liouville.entry_differentiable
#print axioms OWRV.Liouville.det_differentiable
#print axioms OWRV.Liouville.flow_det_deriv0
#print axioms OWRV.Liouville.flow_det_mul
#print axioms OWRV.Liouville.flow_det_deriv
#print axioms OWRV.Liouville.det_exp
#print axioms OWRV.Liouville.flow_volume
#print axioms OWRV.Liouville.flow_preserves
#print axioms OWRV.Liouville.flow_squeezes
#print axioms OWRV.Liouville.flow_invariant_null
#print axioms OWRV.SlackHover.mem_of_step
#print axioms OWRV.SlackHover.kern_mono_income
#print axioms OWRV.SlackHover.hover_mem
#print axioms OWRV.SlackHover.full_capacity_all
#print axioms OWRV.SlackHover.slack_strict
#print axioms OWRV.FastSlowFlow.exp_div_deriv
#print axioms OWRV.FastSlowFlow.track_bound
#print axioms OWRV.FastSlowFlow.track_const
#print axioms OWRV.Hurwitz.crit
#print axioms OWRV.Hurwitz.le_crit
#print axioms OWRV.Hurwitz.sqrt5_irrational
#print axioms OWRV.Hurwitz.three_candidates
#print axioms OWRV.Hurwitz.sb_good
#print axioms OWRV.Hurwitz.hurwitz
#print axioms OWRV.Hurwitz.golden_limit
#print axioms OWRV.SlackKernel.last_step
#print axioms OWRV.SlackKernel.kern_of_kernN
#print axioms OWRV.SlackKernel.kern_iff_kernN
#print axioms OWRV.SlackKernel.kern_iff_horizon
#print axioms OWRV.SlackKernel.rich_iff
#print axioms OWRV.SlackDecay.hold_all
#print axioms OWRV.SlackDecay.last_step
#print axioms OWRV.SlackDecay.kern_of_kernN
#print axioms OWRV.SlackDecay.kern_iff_kernN
#print axioms OWRV.SlackDecay.kern_iff_horizon
#print axioms OWRV.SlackDecay.rich_iff
#print axioms OWRV.DriftSigns.clip_neg
#print axioms OWRV.DriftSigns.empty_of_neg_income
#print axioms OWRV.DriftSigns.free_iff
#print axioms OWRV.DriftSigns.reflect_mem
#print axioms OWRV.DriftSigns.kern_reflect
#print axioms OWRV.DriftSigns.lower_iff_horizon
#print axioms OWRV.DriftSigns.lower_rich_iff
#print axioms OWRV.SlackFormula.tl_shift
#print axioms OWRV.SlackFormula.tl_sub
#print axioms OWRV.SlackFormula.tl_nonpos
#print axioms OWRV.SlackFormula.step_ineq
#print axioms OWRV.SlackFormula.necessary
#print axioms OWRV.SlackFormula.sufficient
#print axioms OWRV.SlackFormula.formula_iff
#print axioms OWRV.SlackFormula.cheap_iff
#print axioms OWRV.DecayGreedy.gstep_eq
#print axioms OWRV.DecayGreedy.greedy_exits
#print axioms OWRV.DecayGreedy.start_viable
#print axioms OWRV.DecayGreedy.greedy_not_optimal
#print axioms OWRV.DecayValue.necessary_of_bellman
#print axioms OWRV.DecayValue.viable_le
#print axioms OWRV.DecayValue.sufficient_of_policy
#print axioms OWRV.DecayValue.cheap_iff
#print axioms OWRV.DecayValue.dual_bound
#print axioms OWRV.DecayValue.plan_sufficient
#print axioms OWRV.DecayValue.exact_of_match
#print axioms OWRV.DecayValue.greedy_exact
#print axioms OWRV.DecayValue.exact_of_cs
#print axioms OWRV.DecayValue.fullspend_exact
#print axioms OWRV.DecayValue.deadline_exact
#print axioms OWRV.DecayValue.capgreedy_exact
#print axioms OWRV.DecayValue.decay_exact
#print axioms OWRV.RequisiteThresholds.adequate_iff
#print axioms OWRV.RequisiteThresholds.minimal_adequate
#print axioms OWRV.RequisiteThresholds.necessary_iff
#print axioms OWRV.RequisiteThresholds.adequate_survives
#print axioms OWRV.RequisiteThresholds.inadequate_dies
#print axioms OWRV.RequisiteThresholds.viable_iff
#print axioms OWRV.RequisiteThresholds.profile_demanded
#print axioms OWRV.RequisiteThresholds.cutoff_nested
#print axioms OWRV.RequisiteThresholds.no_single_cutoff
#print axioms OWRV.RequisiteThresholds.exists_delay_below
#print axioms OWRV.RequisiteThresholds.brake_delay_threshold
#print axioms OWRV.RequisiteThresholds.brake_threshold
#print axioms OWRV.RequisiteThresholds.coupled_threshold
#print axioms OWRV.RequisiteThresholds.sensing_demanded_iff
#print axioms OWRV.RequisiteThresholds.observation_demanded_iff
#print axioms OWRV.RequisiteThresholds.sensing_scale_free
#print axioms OWRV.RequisiteThresholds.skin_demanded_iff
#print axioms OWRV.RequisiteThresholds.skin_threshold
#print axioms OWRV.RequisiteThresholds.single_rate_iff
#print axioms OWRV.RequisiteThresholds.memoryless_iff
#print axioms OWRV.RequisiteThresholds.memory_demanded_iff
#print axioms OWRV.UpkeepKernel.clip_of_abs_le
#print axioms OWRV.UpkeepKernel.F_eq
#print axioms OWRV.UpkeepKernel.m_nonneg
#print axioms OWRV.UpkeepKernel.m_le_d
#print axioms OWRV.UpkeepKernel.lazy_band
#print axioms OWRV.UpkeepKernel.lazy_step
#print axioms OWRV.UpkeepKernel.hold_inv
#print axioms OWRV.UpkeepKernel.kern_necessary
#print axioms OWRV.UpkeepKernel.kern_sufficient
#print axioms OWRV.UpkeepKernel.kern_iff_free
#print axioms OWRV.UpkeepKernel.kern_iff_covered
#print axioms OWRV.UpkeepKernel.kern_bracket
#print axioms OWRV.UpkeepKernel.kern_empty
#print axioms OWRV.UpkeepKernel.kern_nonempty_iff
#print axioms OWRV.UpkeepKernel.kern_of_step
#print axioms OWRV.UpkeepKernel.gap_real
#print axioms OWRV.NoveltyTransition.blind_succ
#print axioms OWRV.NoveltyTransition.blindStep_eq_F
#print axioms OWRV.NoveltyTransition.blind_rho
#print axioms OWRV.NoveltyTransition.blind_R
#print axioms OWRV.NoveltyTransition.blind_e
#print axioms OWRV.NoveltyTransition.blind_e_zero
#print axioms OWRV.NoveltyTransition.survives_zero
#print axioms OWRV.NoveltyTransition.survives_pred
#print axioms OWRV.NoveltyTransition.survives_mono
#print axioms OWRV.NoveltyTransition.dead_after
#print axioms OWRV.NoveltyTransition.blind_exits
#print axioms OWRV.NoveltyTransition.deadline
#print axioms OWRV.NoveltyTransition.never_identify
#print axioms OWRV.NoveltyTransition.edge_no_delay
#print axioms OWRV.NoveltyTransition.margin_capacity
#print axioms OWRV.NoveltyTransition.deadline_zero
#print axioms OWRV.NoveltyTransition.transition_necessary
#print axioms OWRV.NoveltyTransition.transition_sufficient
#print axioms OWRV.NoveltyTransition.transition_iff_free
#print axioms OWRV.UpkeepFormula.kern_le_reconf
#print axioms OWRV.UpkeepFormula.affine_sufficient
#print axioms OWRV.UpkeepFormula.affine_iff
#print axioms OWRV.UpkeepFormula.affine_cheap_iff
#print axioms OWRV.DetectSurvive.weight_nonneg
#print axioms OWRV.DetectSurvive.prob_compl
#print axioms OWRV.DetectSurvive.prob_mono
#print axioms OWRV.DetectSurvive.count_nonneg
#print axioms OWRV.DetectSurvive.count_of_not_crossed
#print axioms OWRV.DetectSurvive.miss_le_steps
#print axioms OWRV.DetectSurvive.detect_within
#print axioms OWRV.DetectSurvive.detect_imp
#print axioms OWRV.DetectSurvive.detect_survive
#print axioms OWRV.DetectSurvive.quiet_bound
#print axioms OWRV.DetectSurvive.two_world_survive
#print axioms OWRV.ExpTail.bc_nonneg
#print axioms OWRV.ExpTail.pow_sum
#print axioms OWRV.ExpTail.psum_full
#print axioms OWRV.ExpTail.tail_point
#print axioms OWRV.ExpTail.exp_tail
#print axioms OWRV.ExpTail.bc_term
#print axioms OWRV.ExpTail.bc_le_one
#print axioms OWRV.ExpTail.bc_lt_one
#print axioms OWRV.ExpTail.tail_rate
#print axioms OWRV.ExpTail.detect_exp
#print axioms OWRV.ExpTail.detect_survive_exp
#print axioms OWRV.ExpTail.two_world_exp
#print axioms OWRV.ChangePoint.calarm_cons
#print axioms OWRV.ChangePoint.ctime_le
#print axioms OWRV.ChangePoint.cstate_nonneg
#print axioms OWRV.ChangePoint.prob_cons
#print axioms OWRV.ChangePoint.prob_nonneg
#print axioms OWRV.ChangePoint.prob_true
#print axioms OWRV.ChangePoint.lr_mean
#print axioms OWRV.ChangePoint.cusum_false
#print axioms OWRV.ChangePoint.calarm_of_crossed
#print axioms OWRV.ChangePoint.cusum_detect
#print axioms OWRV.ChangePoint.probCP_eq
#print axioms OWRV.ChangePoint.probCP_nonneg
#print axioms OWRV.ChangePoint.change_point
#print axioms OWRV.ChangePoint.change_point_alpha
#print axioms OWRV.MultiChange.multi_factor
#print axioms OWRV.MultiChange.one_sub_sum_le_prod
#print axioms OWRV.MultiChange.multi_change
#print axioms OWRV.AgentChain.run_safe
#print axioms OWRV.AgentChain.cert_of_robust
#print axioms OWRV.AgentChain.cp_detect
#print axioms OWRV.AgentChain.probMulti_mono
#print axioms OWRV.AgentChain.delays_le
#print axioms OWRV.AgentChain.chain_survive
#print axioms OWRV.AgentChain.change_point_horizon
#print axioms OWRV.AgentChain.dstep_maps
#print axioms OWRV.AgentChain.robust_instance
#print axioms OWRV.AgentChain.instance_chain
#print axioms OWRV.AgentChain.instance_no_detection
#print axioms OWRV.DetectNecessary.clip_min
#print axioms OWRV.DetectNecessary.dstep_eq
#print axioms OWRV.DetectNecessary.hold_one
#print axioms OWRV.DetectNecessary.blind_one
#print axioms OWRV.DetectNecessary.pend_one
#print axioms OWRV.DetectNecessary.hold_iter
#print axioms OWRV.DetectNecessary.blind_iter
#print axioms OWRV.DetectNecessary.blind_exact
#print axioms OWRV.DetectNecessary.no_buy_error
#print axioms OWRV.DetectNecessary.no_buy_fails
#print axioms OWRV.DetectNecessary.late_not_kern
#print axioms OWRV.DetectNecessary.early_kern
#print axioms OWRV.DetectNecessary.alarm_late
#print axioms OWRV.DetectNecessary.alarm_early
#print axioms OWRV.DetectNecessary.mem_K
#print axioms OWRV.DetectNecessary.q_nonneg
#print axioms OWRV.DetectNecessary.entry
#print axioms OWRV.DetectNecessary.ncert
#print axioms OWRV.DetectNecessary.nchain_survive
#print axioms OWRV.DetectNecessary.rI_nonneg
#print axioms OWRV.DetectNecessary.inst_cert
#print axioms OWRV.DetectNecessary.inst_late
#print axioms OWRV.AnytimeDetect.wt_eq
#print axioms OWRV.AnytimeDetect.wt_pos
#print axioms OWRV.AnytimeDetect.tail_nonneg
#print axioms OWRV.AnytimeDetect.upd_nonneg
#print axioms OWRV.AnytimeDetect.fa_le
#print axioms OWRV.AnytimeDetect.fa_anytime
#print axioms OWRV.AnytimeDetect.bc_step
#print axioms OWRV.AnytimeDetect.miss_le
#print axioms OWRV.AnytimeDetect.miss_first
#print axioms OWRV.AnytimeDetect.missP_nonneg
#print axioms OWRV.AnytimeDetect.bad_le
#print axioms OWRV.AnytimeDetect.bad_anytime
#print axioms OWRV.AnytimeDetect.post_le_miss
#print axioms OWRV.AnytimeDetect.outcome_le
#print axioms OWRV.AnytimeDetect.agent_anytime
#print axioms OWRV.ValueOfInfo.traj_cap
#print axioms OWRV.ValueOfInfo.cap_nonneg
#print axioms OWRV.ValueOfInfo.err_lower
#print axioms OWRV.ValueOfInfo.res_upper
#print axioms OWRV.ValueOfInfo.no_blind_plan
#print axioms OWRV.ValueOfInfo.traj_shift
#print axioms OWRV.ValueOfInfo.no_blind_plan_at
#print axioms OWRV.ValueOfInfo.instA_hold
#print axioms OWRV.ValueOfInfo.instB_cert
#print axioms OWRV.ValueOfInfo.inst_no_plan
#print axioms OWRV.GrowState.kern_pi
#print axioms OWRV.GrowState.new_doomed
#print axioms OWRV.GrowState.grow_iff
#print axioms OWRV.GrowState.budget_empty
#print axioms OWRV.GrowState.budget_full
#print axioms OWRV.ValueOfInfo.traj_congr
#print axioms OWRV.ValueOfInfo.policy_must_differ
#print axioms OWRV.ValueOfInfo.inst_policy
#print axioms OWRV.ValueOfInfo.gRule_inst
#print axioms OWRV.AnytimeChain.bound_nonneg
#print axioms OWRV.AnytimeChain.idle_le
#print axioms OWRV.AnytimeChain.post_le
#print axioms OWRV.AnytimeChain.pre_le
#print axioms OWRV.AnytimeChain.good_shift
#print axioms OWRV.AnytimeChain.chain_le
#print axioms OWRV.AnytimeChain.agent_chain
#print axioms OWRV.GrowState.compose
#print axioms OWRV.GrowState.weak_coupling
#print axioms OWRV.GrowState.strong_coupling
#print axioms OWRV.GrowState.kern_K
#print axioms OWRV.GrowState.kern_step
#print axioms OWRV.GrowState.grow_length
#print axioms OWRV.GrowState.grow_sub
#print axioms OWRV.GrowState.grow_kern
#print axioms OWRV.GrowState.grow_doomed
#print axioms OWRV.GrowState.paid_viable
#print axioms OWRV.GrowState.paid_reach
#print axioms OWRV.GrowState.paid_doomed
#print axioms OWRV.GrowState.crowd_viable
#print axioms OWRV.GrowState.crowd_doomed
#print axioms OWRV.GrowState.paid_uniform
#print axioms OWRV.GrowState.opt_viable
#print axioms OWRV.GrowState.opt_doomed
#print axioms OWRV.GrowState.learn_known
#print axioms OWRV.GrowState.learn_new
#print axioms OWRV.GrowState.sign_learn
#print axioms OWRV.GrowState.sign_blind
#print axioms OWRV.Integrated.iter_r
#print axioms OWRV.Integrated.iter_e_match
#print axioms OWRV.Integrated.iter_e_short
#print axioms OWRV.Integrated.iter_e_bound
#print axioms OWRV.Integrated.hold_good
#print axioms OWRV.Integrated.cert
#print axioms OWRV.Integrated.integrated_survival
#print axioms OWRV.Integrated.never_detect_rise
#print axioms OWRV.Integrated.never_detect_drop
#print axioms OWRV.Integrated.fixed_fails
#print axioms OWRV.Integrated.inst_v
#print axioms OWRV.Integrated.inst_n
#print axioms OWRV.Integrated.inst_survival
#print axioms OWRV.Integrated.inst_fixed_fails
#print axioms OWRV.Integrated.inst_never_detect_fails
#print axioms OWRV.AdaptiveSense.hm_le_left
#print axioms OWRV.AdaptiveSense.hm_le_right
#print axioms OWRV.AdaptiveSense.test_lower_w
#print axioms OWRV.AdaptiveSense.test_lower
#print axioms OWRV.AdaptiveSense.adaptive_lower
#print axioms OWRV.AdaptiveSense.iterS_r
#print axioms OWRV.AdaptiveSense.iterS_e
#print axioms OWRV.AdaptiveSense.blk_eq
#print axioms OWRV.AdaptiveSense.blockAgent_eq
#print axioms OWRV.AdaptiveSense.sense_survival
#print axioms OWRV.AdaptiveSense.between_safe
#print axioms OWRV.AdaptiveSense.dense_fails
#print axioms OWRV.AdaptiveSense.sparse_fails
#print axioms OWRV.AdaptiveSense.instS_v
#print axioms OWRV.AdaptiveSense.instS_n
#print axioms OWRV.AdaptiveSense.inst_dense_fails
#print axioms OWRV.AdaptiveSense.inst_period_two
#print axioms OWRV.AdaptiveSense.inst_sparse_fails
#print axioms OWRV.Domains.lin_a
#print axioms OWRV.Domains.lin_b
#print axioms OWRV.Domains.lin_survival
#print axioms OWRV.Domains.lin_fixed_fails
#print axioms OWRV.Domains.lin_no_adapt_needed
#print axioms OWRV.Domains.lin_adapt_needed
#print axioms OWRV.Forever.certV_const
#print axioms OWRV.Forever.runV_safe
#print axioms OWRV.Forever.chain_le_var
#print axioms OWRV.Forever.agent_chain_var
#print axioms OWRV.Forever.sum_range_list
#print axioms OWRV.Forever.agent_forever
#print axioms OWRV.Forever.windows_exist
#print axioms OWRV.Forever.bound_floor
#print axioms OWRV.Forever.fixed_window_sum
#print axioms OWRV.IntegratedGrow.step_comp
#print axioms OWRV.IntegratedGrow.step_props
#print axioms OWRV.IntegratedGrow.quiet_props
#print axioms OWRV.IntegratedGrow.blk_props
#print axioms OWRV.IntegratedGrow.iter_blk
#print axioms OWRV.IntegratedGrow.blk_match
#print axioms OWRV.IntegratedGrow.iter_blk_match
#print axioms OWRV.IntegratedGrow.hold_Y
#print axioms OWRV.IntegratedGrow.Y_K
#print axioms OWRV.IntegratedGrow.certV
#print axioms OWRV.IntegratedGrow.within_block
#print axioms OWRV.IntegratedGrow.grow_forever
#print axioms OWRV.IntegratedGrow.polH_blind
#print axioms OWRV.IntegratedGrow.hidden_ok
#print axioms OWRV.IntegratedGrow.unified
#print axioms OWRV.IntegratedGrow.bound_le
#print axioms OWRV.IntegratedGrow.unified_exists
#print axioms OWRV.IntegratedGrow.full_step
#print axioms OWRV.IntegratedGrow.len_mono
#print axioms OWRV.IntegratedGrow.len_full
#print axioms OWRV.IntegratedGrow.quiet_full
#print axioms OWRV.IntegratedGrow.blk_full
#print axioms OWRV.IntegratedGrow.iter_blk_full
#print axioms OWRV.IntegratedGrow.step_upper
#print axioms OWRV.IntegratedGrow.blk_upper
#print axioms OWRV.IntegratedGrow.deficit_fails
#print axioms OWRV.IntegratedGrow.quiet_e_short
#print axioms OWRV.IntegratedGrow.sparse_fails
#print axioms OWRV.IntegratedGrow.inst_ok
#print axioms OWRV.IntegratedGrow.inst_forever
#print axioms OWRV.TwoStageSense.rand_lower_w
#print axioms OWRV.TwoStageSense.rand_sense_lower
#print axioms OWRV.TwoStageSense.two_world_rand_lower
#print axioms OWRV.TwoStageSense.two_world_rand_max
#print axioms OWRV.TwoStageSense.sum_ite_mem_le
#print axioms OWRV.TwoStageSense.burst_bound
#print axioms OWRV.TwoStageSense.patrol_bound
#print axioms OWRV.TwoStageSense.solvency_anytime
#print axioms OWRV.TwoStageSense.post_le_one
#print axioms OWRV.TwoStageSense.post_bound
#print axioms OWRV.TwoStageSense.two_stage_world1
#print axioms OWRV.TwoStageSense.two_stage_physical
#print axioms OWRV.TwoStageSense.sepMu_pos
#print axioms OWRV.TwoStageSense.sepNu_pos
#print axioms OWRV.TwoStageSense.sepMu_sum
#print axioms OWRV.TwoStageSense.sepNu_sum
#print axioms OWRV.TwoStageSense.sep_bc_ge
#print axioms OWRV.TwoStageSense.sep_fixed_high_fails
#print axioms OWRV.TwoStageSense.sep_never_switch_fails
#print axioms OWRV.TwoStageSense.sep_dense_period_fails
#print axioms OWRV.TwoStageSense.sep_sparse_period_fails
#print axioms OWRV.TwoStageSense.sep_adaptive_succeeds
#print axioms OWRV.TwoStageSense.adaptive_beats_all_fixed
#print axioms OWRV.OpenWorldUnified.updM_nonneg
#print axioms OWRV.OpenWorldUnified.mixStat_step
#print axioms OWRV.OpenWorldUnified.mix_fa_le
#print axioms OWRV.OpenWorldUnified.mix_fa_anytime
#print axioms OWRV.OpenWorldUnified.mix_miss_le
#print axioms OWRV.OpenWorldUnified.mix_miss_first
#print axioms OWRV.OpenWorldUnified.mix_bad_le
#print axioms OWRV.OpenWorldUnified.mix_bad_anytime
#print axioms OWRV.OpenWorldUnified.mixBound_nonneg
#print axioms OWRV.OpenWorldUnified.mix_post_le
#print axioms OWRV.OpenWorldUnified.mix_pre_le
#print axioms OWRV.OpenWorldUnified.mix_good_shift
#print axioms OWRV.OpenWorldUnified.mix_chain_var
#print axioms OWRV.OpenWorldUnified.mix_agent_forever
#print axioms OWRV.OpenWorldUnified.mix_windows_exist
#print axioms OWRV.OpenWorldUnified.belief_sound
#print axioms OWRV.OpenWorldUnified.belief_mono
#print axioms OWRV.OpenWorldUnified.polB_blind
#print axioms OWRV.OpenWorldUnified.belief_ok
#print axioms OWRV.OpenWorldUnified.multistep_beats_onestep
#print axioms OWRV.OpenWorldUnified.stepO_props
#print axioms OWRV.OpenWorldUnified.quietO_props
#print axioms OWRV.OpenWorldUnified.blkO_props
#print axioms OWRV.OpenWorldUnified.iter_blkO
#print axioms OWRV.OpenWorldUnified.blkO_match
#print axioms OWRV.OpenWorldUnified.iter_blkO_match
#print axioms OWRV.OpenWorldUnified.holdO_Y
#print axioms OWRV.OpenWorldUnified.Yo_K
#print axioms OWRV.OpenWorldUnified.certO
#print axioms OWRV.OpenWorldUnified.unified_open_world
#print axioms OWRV.OpenWorldUnified.retire_necessary
#print axioms OWRV.OpenWorldUnified.inst_open_world
#print axioms OWRV.OpenWorldUnified.inst_open_world_satisfiable
#print axioms OWRV.OpenWorldUnified.inst_no_retire_fails
#print axioms OWRV.AdaptiveForever.patrol_drift_bound
#print axioms OWRV.AdaptiveForever.sum_telescoping_le_one
#print axioms OWRV.AdaptiveForever.anytime_burst_exists
#print axioms OWRV.AdaptiveForever.anytime_two_stage
#print axioms OWRV.AdaptiveForever.unaligned_physical
#print axioms OWRV.AdaptiveForever.adapPostC_le_one
#print axioms OWRV.AdaptiveForever.adapPostC_bound
#print axioms OWRV.AdaptiveForever.adapTerm_nonneg
#print axioms OWRV.AdaptiveForever.burstFail_le_one
#print axioms OWRV.AdaptiveForever.patrolFailD_le_one
#print axioms OWRV.AdaptiveForever.adapChain_le_one
#print axioms OWRV.AdaptiveForever.adap_chain_bound
#print axioms OWRV.AdaptiveForever.adap_forever
#print axioms OWRV.AdaptiveForever.adap_forever_exists
#print axioms OWRV.CompositeNoisy.chernoff_step
#print axioms OWRV.CompositeNoisy.updEnv_nonneg
#print axioms OWRV.CompositeNoisy.envStat_step
#print axioms OWRV.CompositeNoisy.env_fa_anytime
#print axioms OWRV.CompositeNoisy.env_miss_le
#print axioms OWRV.CompositeNoisy.env_miss_first
#print axioms OWRV.CompositeNoisy.env_bad_anytime
#print axioms OWRV.CompositeNoisy.chernoff_strictly_better_than_bc
#print axioms OWRV.CompositeNoisy.env_uncountable_family
#print axioms OWRV.CompositeNoisy.envBound_nonneg
#print axioms OWRV.CompositeNoisy.env_post_le
#print axioms OWRV.CompositeNoisy.env_pre_le
#print axioms OWRV.CompositeNoisy.env_good_shift
#print axioms OWRV.CompositeNoisy.env_chain_var
#print axioms OWRV.CompositeNoisy.env_agent_forever
#print axioms OWRV.CompositeNoisy.pair_miss_le
#print axioms OWRV.CompositeNoisy.ml_err_union
#print axioms OWRV.CompositeNoisy.noisy_ident_error
#print axioms OWRV.CompositeNoisy.noisy_stream_exists
#print axioms OWRV.CompositeNoisy.joint_env_and_noisy_types
#print axioms OWRV.ChernoffLower.chernZ_pos
#print axioms OWRV.ChernoffLower.tiltQ_pos
#print axioms OWRV.ChernoffLower.tiltQ_sum
#print axioms OWRV.ChernoffLower.mu_eq_tilt
#print axioms OWRV.ChernoffLower.nu_eq_tilt
#print axioms OWRV.ChernoffLower.gibbs_neg
#print axioms OWRV.ChernoffLower.chernoff_min
#print axioms OWRV.ChernoffLower.chernoff_opt_exists
#print axioms OWRV.ChernoffLower.expP_mono
#print axioms OWRV.ChernoffLower.expP_const
#print axioms OWRV.ChernoffLower.expP_add
#print axioms OWRV.ChernoffLower.expP_sub
#print axioms OWRV.ChernoffLower.expP_const_mul
#print axioms OWRV.ChernoffLower.expP_mu_to_tilt
#print axioms OWRV.ChernoffLower.expP_nu_to_tilt
#print axioms OWRV.ChernoffLower.expP_sumL_sq
#print axioms OWRV.ChernoffLower.chernoff_lower_batch
#print axioms OWRV.ChernoffLower.staySuffix_bounds
#print axioms OWRV.ChernoffLower.seqQuiet_eq_expP
#print axioms OWRV.ChernoffLower.seqFire_add_quiet
#print axioms OWRV.ChernoffLower.chernoff_lower_seq
#print axioms OWRV.ChernoffLower.chernoff_exponent_tight
#print axioms OWRV.AdaptiveIdentify.bayes_opt_stop_error
#print axioms OWRV.AdaptiveIdentify.pairExceed_le
#print axioms OWRV.AdaptiveIdentify.opt_stop_timeout_bound
#print axioms OWRV.AdaptiveIdentify.uncountable_exact_impossible
#print axioms OWRV.AdaptiveIdentify.eps_net_cover
#print axioms OWRV.AdaptiveIdentify.uncountable_eps_net_ident
#print axioms OWRV.UpkeepConvexFormula.three_slope
#print axioms OWRV.UpkeepConvexFormula.costRate_three_slope
#print axioms OWRV.UpkeepConvexFormula.climb_nonneg
#print axioms OWRV.UpkeepConvexFormula.climb_of_ge
#print axioms OWRV.UpkeepConvexFormula.gStep_wealth
#print axioms OWRV.UpkeepConvexFormula.gStep_nonneg
#print axioms OWRV.UpkeepConvexFormula.convex_master
#print axioms OWRV.UpkeepConvexFormula.bellman_step
#print axioms OWRV.UpkeepConvexFormula.convex_necessary
#print axioms OWRV.UpkeepConvexFormula.convex_sufficient
#print axioms OWRV.UpkeepConvexFormula.convex_iff
#print axioms OWRV.UpkeepConvexFormula.convex_cheap_iff
#print axioms OWRV.UpkeepConvexFormula.concaveC_concave
#print axioms OWRV.UpkeepConvexFormula.concaveC_mono
#print axioms OWRV.UpkeepConvexFormula.concave_greedy_fails
#print axioms OWRV.UpkeepConvexFormula.quadC_convex
#print axioms OWRV.UpkeepConvexFormula.quadC_mono
#print axioms OWRV.UpkeepConvexFormula.convex_decay_greedy_fails
#print axioms OWRV.GrandUnified.oneAttempt_le_one
#print axioms OWRV.GrandUnified.oneAttempt_tight
#print axioms OWRV.GrandUnified.multiPostC_le_one
#print axioms OWRV.GrandUnified.multiPost_bound
#print axioms OWRV.GrandUnified.srAttempt_bound
#print axioms OWRV.GrandUnified.multiTerm_nonneg
#print axioms OWRV.GrandUnified.multiChain_le_one
#print axioms OWRV.GrandUnified.multi_chain_bound
#print axioms OWRV.GrandUnified.multi_forever
#print axioms OWRV.GrandUnified.grand_unified_open_world
#print axioms OWRV.GrandUnified.grand_multi_budget_exists
#print axioms OWRV.GrandUnified.optimal_cap_exists
#print axioms OWRV.GrandUnified.optimal_cap_formula
#print axioms OWRV.GrandUnified.optimal_period
#print axioms OWRV.GrandUnified.optimal_design
#print axioms OWRV.InfiniteSurvival.stepMeas_apply_univ
#print axioms OWRV.InfiniteSurvival.isProbabilityMeasure_stepMeas
#print axioms OWRV.InfiniteSurvival.integrable_stepMeas
#print axioms OWRV.InfiniteSurvival.integral_stepMeas
#print axioms OWRV.InfiniteSurvival.prefixList_length
#print axioms OWRV.InfiniteSurvival.histAux_frestrictLe
#print axioms OWRV.InfiniteSurvival.histOf_frestrictLe
#print axioms OWRV.InfiniteSurvival.isMarkovKernel_stepKernel
#print axioms OWRV.InfiniteSurvival.isProbabilityMeasure_trajLaw
#print axioms OWRV.InfiniteSurvival.measurable_prefixList_comp
#print axioms OWRV.InfiniteSurvival.integrable_of_finite_domain
#print axioms OWRV.InfiniteSurvival.evalHist_step
#print axioms OWRV.InfiniteSurvival.trajLaw_map_zero
#print axioms OWRV.InfiniteSurvival.trajLaw_prefix_integral
#print axioms OWRV.InfiniteSurvival.trajLaw_prefix_set
#print axioms OWRV.InfiniteSurvival.infinite_survival_of_prefix_bound
#print axioms OWRV.InfiniteSurvival.epochPosAux_add
#print axioms OWRV.InfiniteSurvival.epochPos_at
#print axioms OWRV.InfiniteSurvival.epochLaw_nonneg
#print axioms OWRV.InfiniteSurvival.epochLaw_sum
#print axioms OWRV.InfiniteSurvival.detPost_le
#print axioms OWRV.InfiniteSurvival.detPre_le
#print axioms OWRV.InfiniteSurvival.detPostH_eq_isNone
#print axioms OWRV.InfiniteSurvival.detPreH_eq_isNone
#print axioms OWRV.InfiniteSurvival.epochDetFail_iff_prefix
#print axioms OWRV.InfiniteSurvival.trajLaw_epochDetFail_le
#print axioms OWRV.InfiniteSurvival.realizedDelay_le
#print axioms OWRV.InfiniteSurvival.infinite_survival_prob
#print axioms OWRV.InfiniteSurvival.exists_policy_forall_env_infinite_survival
#print axioms OWRV.BrakeDelayDiverge.stepVec_iter
#print axioms OWRV.BrakeDelayDiverge.traj_init
#print axioms OWRV.BrakeDelayDiverge.traj_rec
#print axioms OWRV.BrakeDelayDiverge.eq_traj
#print axioms OWRV.BrakeDelayDiverge.imp_lt
#print axioms OWRV.BrakeDelayDiverge.imp_eq_d
#print axioms OWRV.BrakeDelayDiverge.imp_rec
#print axioms OWRV.BrakeDelayDiverge.repr_by_imp
#print axioms OWRV.BrakeDelayDiverge.imp_unbounded
#print axioms OWRV.BrakeDelayDiverge.basis_shift_eq_imp
#print axioms OWRV.BrakeDelayDiverge.basis_unbounded
#print axioms OWRV.BrakeDelayDiverge.const_unbounded
#print axioms OWRV.BrakeDelayDiverge.kEdge_lt_one
#print axioms OWRV.BrakeDelayDiverge.exists_decaying_nonzero
#print axioms OWRV.McMillan.ud_injective
#print axioms OWRV.McMillan.ud_nonempty
#print axioms OWRV.McMillan.prefix_free_uniquely_decodable
#print axioms OWRV.McMillan.mcmillan_inequality
#print axioms OWRV.McMillan.mcmillan_binary
#print axioms OWRV.McMillan.ud_exists_prefix_free
#print axioms OWRV.McMillan.ud_expected_length_ge
#print axioms OWRV.NoisyCapacityGeneral.weak_converse_general
#print axioms OWRV.NoisyCapacityGeneral.bscWord_nonneg
#print axioms OWRV.NoisyCapacityGeneral.bscWord_sum
#print axioms OWRV.NoisyCapacityGeneral.codeAns_causal
#print axioms OWRV.NoisyCapacityGeneral.lik_codeAns
#print axioms OWRV.NoisyCapacityGeneral.mlDec_max
#print axioms OWRV.NoisyCapacityGeneral.ml_error_le_bc
#print axioms OWRV.NoisyCapacityGeneral.cutoff_lt_one
#print axioms OWRV.NoisyCapacityGeneral.bsc_achievable
#print axioms OWRV.StochasticLimits.prodW_nonneg
#print axioms OWRV.StochasticLimits.split_snoc
#print axioms OWRV.StochasticLimits.prodW_sum
#print axioms OWRV.StochasticLimits.emaMean_eq
#print axioms OWRV.StochasticLimits.emaVar_rec
#print axioms OWRV.StochasticLimits.emaVar_formula
#print axioms OWRV.StochasticLimits.emaVar_tendsto
#print axioms OWRV.StochasticLimits.stochastic_single_rate_conflict
#print axioms OWRV.StochasticLimits.growth_eq_sum_prod
#print axioms OWRV.StochasticLimits.growth_emp_mean
#print axioms OWRV.StochasticLimits.growth_emp_var
#print axioms OWRV.StochasticLimits.growth_lln_chebyshev
#print axioms OWRV.StochasticLimits.growth_lln_tendsto
#print axioms OWRV.WaldUnbounded.sum_range_eq_tsum_indicator
#print axioms OWRV.WaldUnbounded.integral_nat_eq_tsum_tail
#print axioms OWRV.WaldUnbounded.wald_unbounded_general
#print axioms OWRV.WaldUnbounded.steps_nonneg
#print axioms OWRV.WaldUnbounded.steps_mono
#print axioms OWRV.WaldUnbounded.alarmP_nonneg
#print axioms OWRV.WaldUnbounded.alarmP_mono
#print axioms OWRV.WaldUnbounded.steps_bddAbove
#print axioms OWRV.WaldUnbounded.steps_tendsto_inf
#print axioms OWRV.WaldUnbounded.gain_tendsto_inf
#print axioms OWRV.WaldUnbounded.delay_bound_unbounded
#print axioms OWRV.WaldUnbounded.false_alarm_unbounded
#print axioms OWRV.WaldUnbounded.noStopP_mul_le_steps
#print axioms OWRV.WaldUnbounded.no_stop_prob_tendsto_zero
#print axioms OWRV.InternalModelFeedback.shift_eq_sum_of_ge
#print axioms OWRV.InternalModelFeedback.shift_zero
#print axioms OWRV.InternalModelFeedback.shift_add
#print axioms OWRV.InternalModelFeedback.shift_finset_sum
#print axioms OWRV.InternalModelFeedback.shift_monomial
#print axioms OWRV.InternalModelFeedback.shift_mul
#print axioms OWRV.InternalModelFeedback.plant_iter
#print axioms OWRV.InternalModelFeedback.plantNum_zero
#print axioms OWRV.InternalModelFeedback.shift_plantNum
#print axioms OWRV.InternalModelFeedback.plant_shift_eq
#print axioms OWRV.InternalModelFeedback.closed_loop_internal_model
#print axioms OWRV.InternalModelFeedback.closed_loop_output_disturbance
#print axioms OWRV.InternalModelFeedback.cl_error_system
#print axioms OWRV.InternalModelFeedback.feedback_deadbeat_tracking
#print axioms OWRV.InternalModelFeedback.feedback_robust_tracking
#print axioms OWRV.ClassicalKernelBridges.routh_hurwitz_2
#print axioms OWRV.ClassicalKernelBridges.cubic_real_root
#print axioms OWRV.ClassicalKernelBridges.routh_hurwitz_3
#print axioms OWRV.ClassicalKernelBridges.kuramoto_kern_iff
#print axioms OWRV.ClassicalKernelBridges.turing_mode_kern_collapse
#print axioms OWRV.ClassicalKernelBridges.liouville_kern_volume
#print axioms OWRV.ClassicalKernelBridges.liouville_kern_null
#print axioms OWRV.ClassicalKernelBridges.free_energy_kern_iff
#print axioms OWRV.ClassicalKernelBridges.fast_slow_kern_eq
#print axioms OWRV.ClassicalKernelBridges.entropy_prod_kern_iff
#print axioms OWRV.ClassicalKernelBridges.raf_kern_iff
