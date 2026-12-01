import OpenWorldRecursiveViability.Architectures.FiveOrgan.BrakeDelayEdge
import Mathlib.NumberTheory.Real.GoldenRatio

/-!
# The delayed brake's edge is a polygon diagonal; at delay 2 it is `1/φ`

`BrakeDelayEdge` and `BrakeDelayExact` give the stable gain window of the delayed brake
`x (n+d+1) = x (n+d) − k x n`, whose upper edge is `kEdge d = 2 sin(π/(2(2d+1)))`.
`BrakeDelay2` proves the two-step edge is `(√5 − 1)/2`. This module names the geometry.

* `diag n j = sin(jπ/n) / sin(π/n)` is the length of the chord spanning `j` edges of a regular
  `n`-gon with unit side.
* `kEdge_mul_diag`, `kEdge_eq_inv_diag`: `kEdge d = 1 / diag (2d+1) d`. The edge is the
  reciprocal of the longest diagonal of the regular `(2d+1)`-gon.
* `kEdge_one`: `kEdge 1 = 1` (triangle).
* `kEdge_two`: `kEdge 2 = (√5 − 1)/2` and `kEdge_two_golden`: `kEdge 2 = φ⁻¹`. The pentagon's
  diagonal is the golden ratio (`diag_five_two`).

Statements about the linear delayed-brake model. They add names, not new dynamics.
-/

namespace OWRV.GoldenEdge
open Real OWRV.BrakeDelayEdge

/-- Chord spanning `j` edges of a regular `n`-gon with unit side. -/
noncomputable def diag (n j : ℕ) : ℝ := sin (j * π / n) / sin (π / n)

theorem half_angle (d : ℕ) : θ d / 2 = π / (2 * (2 * d + 1)) := by
  unfold θ; field_simp

theorem kEdge_mul_diag (d : ℕ) (hd : 1 ≤ d) : kEdge d * diag (2 * d + 1) d = 1 := by
  set t := π / (2 * (2 * (d : ℝ) + 1)) with ht
  have hn : ((2 * d + 1 : ℕ) : ℝ) = 2 * (d : ℝ) + 1 := by push_cast; ring
  have h1 : π / ((2 * d + 1 : ℕ) : ℝ) = 2 * t := by rw [hn, ht]; field_simp
  have h2 : (d : ℝ) * π / ((2 * d + 1 : ℕ) : ℝ) = π / 2 - t := by rw [hn, ht]; field_simp; ring
  have htpos : 0 < t := by positivity
  have htlt : t < π / 2 := by
    rw [ht, div_lt_div_iff₀ (by positivity) (by norm_num)]
    have : (1 : ℝ) ≤ d := by exact_mod_cast hd
    nlinarith [pi_pos]
  have hs : 0 < sin t := sin_pos_of_pos_of_lt_pi htpos (by linarith [pi_pos])
  have hc : 0 < cos t := cos_pos_of_mem_Ioo ⟨by linarith, htlt⟩
  unfold kEdge diag
  rw [half_angle, ← ht, h1, h2, sin_pi_div_two_sub, sin_two_mul]
  field_simp

theorem kEdge_eq_inv_diag (d : ℕ) (hd : 1 ≤ d) : kEdge d = (diag (2 * d + 1) d)⁻¹ :=
  eq_inv_of_mul_eq_one_left (kEdge_mul_diag d hd)

theorem kEdge_one : kEdge 1 = 1 := by
  unfold kEdge θ
  have : π / (2 * ((1 : ℕ) : ℝ) + 1) / 2 = π / 6 := by push_cast; ring
  rw [this, sin_pi_div_six]; norm_num

theorem kEdge_two : kEdge 2 = (√5 - 1) / 2 := by
  unfold kEdge θ
  have e : π / (2 * ((2 : ℕ) : ℝ) + 1) / 2 = π / 2 - 2 * (π / 5) := by push_cast; ring
  rw [e, sin_pi_div_two_sub, cos_two_mul, cos_pi_div_five]
  have h5 : (√5) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith [h5]

theorem kEdge_two_golden : kEdge 2 = goldenRatio⁻¹ := by
  rw [kEdge_two, inv_goldenRatio, goldenConj]; ring

theorem diag_five_two : diag 5 2 = goldenRatio := by
  have h := kEdge_eq_inv_diag 2 (by norm_num)
  rw [kEdge_two_golden] at h
  have h' : diag (2 * 2 + 1) 2 = goldenRatio := by
    rw [← inv_inj, ← h]
  simpa using h'

end OWRV.GoldenEdge
