import OpenWorldRecursiveViability.Architectures.FiveOrgan.WatcherKL

/-!
# The detection delay of a sequential Watcher: `d · KL ≤ log(1/α) + M` (G17, stretch)

`WatcherKL.worth_of_delay_bound` assumes the delay bound `d·KL ≤ L`. Here it is proved for the
sequential likelihood-ratio test. The Watcher adds `ℓ(ω) = log (p ω / q ω)` for each outcome
and raises the alarm the first time the running sum reaches `L`. It gives up after `k` steps
(horizon), so the delay counted is `min(τ, k)`: the number of steps spent on the stale code.

The expectations are written in their recursive (Bellman) form, step by step from a current
running sum `s`:
* `steps k s`: expected number of further steps before the alarm or the horizon (outcomes ~ `p`);
* `gain k s`: expected further log-likelihood ratio collected over those steps (outcomes ~ `p`);
* `alarmP k s`: probability of an alarm within `k` steps when there was no shift (outcomes ~ `q`).

Results.
* `wald`: **Wald's identity.** `gain = KL · steps`: evidence accrues at KL per step on average.
* `overshoot`: from below the threshold, `s + gain ≤ L + M`, where `M` bounds a single step's
  `ℓ`. The test stops at most one step past `L`.
* `delay_bound`: **expected delay × KL ≤ L + M**, for every horizon `k`.
* `false_alarm_seq`: **Ville's bound.** With no shift, the alarm sounds within any horizon with
  probability `≤ e^{s − L}`, so `≤ e^{−L}` from `s = 0`.
* `alpha_test`: with `L = log(1/α)`, false alarm `≤ α` and expected delay × KL `≤ log(1/α) + M`,
  i.e. `d ≈ log(1/α)/KL` up to one step's overshoot.
* `worth_of_sequential`: the Watcher running this test is worth its cost if
  `c < T·KL − log(1/α) − M` (with `d` the expected delay; regret is linear in `d`).

Scope. Outcomes are i.i.d. from a finite alphabet with `p, q > 0`. Whether a real monitor's
evidence is i.i.d. is EMP?.
-/

namespace OWRV.WatcherSequential
open Finset Real OWRV.WatcherKL

variable {Ω : Type*} [Fintype Ω]

/-- One step's evidence `log (p/q)`. -/
noncomputable def ell (p q : Ω → ℝ) (ω : Ω) : ℝ := log (p ω / q ω)

/-- Expected further steps before the alarm or the horizon, from running sum `s`. -/
noncomputable def steps (p q : Ω → ℝ) (L : ℝ) : ℕ → ℝ → ℝ
  | 0, _ => 0
  | k + 1, s => if L ≤ s then 0 else 1 + ∑ ω, p ω * steps p q L k (s + ell p q ω)

/-- Expected further evidence collected before the alarm or the horizon. -/
noncomputable def gain (p q : Ω → ℝ) (L : ℝ) : ℕ → ℝ → ℝ
  | 0, _ => 0
  | k + 1, s => if L ≤ s then 0 else ∑ ω, p ω * (ell p q ω + gain p q L k (s + ell p q ω))

/-- Probability of an alarm within `k` steps when outcomes come from `q` (no shift). -/
noncomputable def alarmP (p q : Ω → ℝ) (L : ℝ) : ℕ → ℝ → ℝ
  | 0, s => if L ≤ s then 1 else 0
  | k + 1, s => if L ≤ s then 1 else ∑ ω, q ω * alarmP p q L k (s + ell p q ω)

/-- **Wald's identity:** expected evidence = KL × expected steps. -/
theorem wald (p q : Ω → ℝ) (L : ℝ) :
    ∀ k s, gain p q L k s = kl p q * steps p q L k s := by
  intro k
  induction k with
  | zero => intro s; simp [gain, steps]
  | succ k ih =>
    intro s
    simp only [gain, steps]
    split_ifs
    · simp
    · simp_rw [ih, mul_add, sum_add_distrib]
      rw [mul_one, mul_sum]
      exact congrArg₂ (· + ·) rfl (sum_congr rfl fun ω _ => by ring)

theorem gain_stop {p q : Ω → ℝ} {L s : ℝ} (k : ℕ) (h : L ≤ s) : gain p q L k s = 0 := by
  cases k <;> simp [gain, h]

/-- **Overshoot:** the stopped running sum is at most one step past `L` on average. -/
theorem overshoot {p q : Ω → ℝ} (hp : ∀ ω, 0 ≤ p ω) (hsp : ∑ ω, p ω = 1) {L M : ℝ}
    (hM : ∀ ω, ell p q ω ≤ M) (hM0 : 0 ≤ M) :
    ∀ k s, s < L → s + gain p q L k s ≤ L + M := by
  intro k
  induction k with
  | zero => intro s hs; simp [gain]; linarith
  | succ k ih =>
    intro s hs
    simp only [gain, not_le.2 hs, ↓reduceIte]
    have each : ∀ ω, s + ell p q ω + gain p q L k (s + ell p q ω) ≤ L + M := by
      intro ω
      by_cases h : L ≤ s + ell p q ω
      · rw [gain_stop k h]; linarith [hM ω]
      · have := ih _ (not_le.1 h); linarith
    calc s + ∑ ω, p ω * (ell p q ω + gain p q L k (s + ell p q ω))
        = ∑ ω, p ω * (s + ell p q ω + gain p q L k (s + ell p q ω)) := by
          simp_rw [show ∀ ω, p ω * (s + ell p q ω + gain p q L k (s + ell p q ω)) =
            s * p ω + p ω * (ell p q ω + gain p q L k (s + ell p q ω)) from fun ω => by ring]
          rw [sum_add_distrib, ← mul_sum, hsp, mul_one]
      _ ≤ ∑ ω, p ω * (L + M) := sum_le_sum fun ω _ => mul_le_mul_of_nonneg_left (each ω) (hp ω)
      _ = L + M := by rw [← sum_mul, hsp, one_mul]

/-- **The detection-delay bound:** expected delay × KL ≤ L + M, at every horizon. -/
theorem delay_bound {p q : Ω → ℝ} (hp : ∀ ω, 0 ≤ p ω) (hsp : ∑ ω, p ω = 1) {L M : ℝ}
    (hL : 0 < L) (hM : ∀ ω, ell p q ω ≤ M) (hM0 : 0 ≤ M) (k : ℕ) :
    steps p q L k 0 * kl p q ≤ L + M := by
  have h := overshoot hp hsp hM hM0 k 0 hL
  rw [wald] at h
  linarith

/-- **Ville's bound:** with no shift, alarm within any horizon `≤ e^{s − L}`. -/
theorem false_alarm_seq {p q : Ω → ℝ} (hp : ∀ ω, 0 < p ω) (hq : ∀ ω, 0 < q ω)
    (hsp : ∑ ω, p ω = 1) (L : ℝ) : ∀ k s, alarmP p q L k s ≤ exp (s - L) := by
  intro k
  induction k with
  | zero =>
    intro s; simp only [alarmP]
    split_ifs with h
    · exact one_le_exp (by linarith)
    · exact (exp_pos _).le
  | succ k ih =>
    intro s; simp only [alarmP]
    split_ifs with h
    · exact one_le_exp (by linarith)
    · calc ∑ ω, q ω * alarmP p q L k (s + ell p q ω)
          ≤ ∑ ω, q ω * exp (s + ell p q ω - L) :=
            sum_le_sum fun ω _ => mul_le_mul_of_nonneg_left (ih _) (hq ω).le
        _ = ∑ ω, exp (s - L) * p ω := by
            refine sum_congr rfl fun ω _ => ?_
            rw [show s + ell p q ω - L = (s - L) + ell p q ω by ring, exp_add, ell,
              exp_log (div_pos (hp ω) (hq ω))]
            field_simp [(hq ω).ne']
        _ = exp (s - L) := by rw [← mul_sum, hsp, mul_one]

/-- **`d ≈ log(1/α)/KL`:** with threshold `log(1/α)`, false alarm `≤ α` and
expected delay × KL `≤ log(1/α) + M`. -/
theorem alpha_test {p q : Ω → ℝ} (hp : ∀ ω, 0 < p ω) (hq : ∀ ω, 0 < q ω)
    (hsp : ∑ ω, p ω = 1) {α M : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hM : ∀ ω, ell p q ω ≤ M) (hM0 : 0 ≤ M) (k : ℕ) :
    alarmP p q (log (1 / α)) k 0 ≤ α ∧
      steps p q (log (1 / α)) k 0 * kl p q ≤ log (1 / α) + M := by
  have hL : 0 < log (1 / α) := log_pos (by rw [one_div]; exact one_lt_inv_iff₀.2 ⟨hα0, hα1⟩)
  refine ⟨?_, delay_bound (fun ω => (hp ω).le) hsp hL hM hM0 k⟩
  have h := false_alarm_seq hp hq hsp (log (1 / α)) k 0
  have e : exp (0 - log (1 / α)) = α := by
    rw [zero_sub, one_div, log_inv, neg_neg, exp_log hα0]
  rwa [e] at h

/-- **Worth it from the proved delay bound:** `c < T·KL − log(1/α) − M` suffices. -/
theorem worth_of_sequential {p q : Ω → ℝ} (hp : ∀ ω, 0 < p ω) (hq : ∀ ω, 0 < q ω)
    (hsp : ∑ ω, p ω = 1) {α M T c : ℝ} (hα0 : 0 < α) (hα1 : α < 1)
    (hM : ∀ ω, ell p q ω ≤ M) (hM0 : 0 ≤ M) (k : ℕ)
    (h : c < T * kl p q - (log (1 / α) + M)) :
    watchCost T (steps p q (log (1 / α)) k 0) c p q < blindCost T p q :=
  worth_of_delay_bound hq (alpha_test hp hq hsp hα0 hα1 hM hM0 k).2 h

end OWRV.WatcherSequential
