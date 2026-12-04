import OpenWorldRecursiveViability.Core.RecursiveViability
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# A state space that grows

The rest of the library fixes the state space. Here the agent's world acquires new components.

**Decoupled growth.** `piSys S` runs a family of systems side by side, indexed by any type `ι`
(`ι = ℕ` gives a state with one new component per epoch and no bound on their number). Each
component has its own actions, disturbances and constraint.
* `kern_pi`: if every component's disturbance set is nonempty, the kernel of the whole is exactly
  the product of the components' kernels. Growth neither helps nor hurts the old components.
* `new_doomed`: a state is doomed as soon as one component (old or new) is outside its own
  kernel, whatever the agent does on the others. In particular, a new component the agent cannot
  steer, and that is not already safe under all disturbances, dooms the agent.

**Growth with a shared budget.** `budgetSys n` couples `n` components through one reserve: income
`g` per step, and every component needs spending of at least `c` per step to stay in its
constraint (`hcost`).
* `budget_empty`: if `g < n c` the kernel is empty, from any reserve, however large.
* `budget_full`: if one action costs at most `c` and keeps every component in its constraint, and
  `n c ≤ g`, every constrained state is in the kernel.
So the number of components that can be maintained forever is exactly `⌊g / c⌋`: a growing world
eventually outruns any fixed income. Statements about the model.
-/

namespace OWRV.GrowState

open OWRV.RecursiveViability Finset

/-! ### Decoupled components -/

section Pi

variable {ι : Type*} {X A W : ι → Type*}

/-- Components side by side. -/
def piSys (S : ∀ i, Sys (X i) (A i) (W i)) : Sys (∀ i, X i) (∀ i, A i) (∀ i, W i) where
  F x a w i := (S i).F (x i) (a i) (w i)
  adm x := {w | ∀ i, w i ∈ (S i).adm (x i)}
  K := {x | ∀ i, x i ∈ (S i).K}

/-- **The kernel of a product is the product of the kernels.** -/
theorem kern_pi (S : ∀ i, Sys (X i) (A i) (W i)) (hadm : ∀ i x, ((S i).adm x).Nonempty) :
    Kern (piSys S) = {x | ∀ i, x i ∈ Kern (S i)} := by
  classical
  ext x
  constructor
  · rintro ⟨C, ⟨hCK, hCs⟩, hxC⟩ i
    refine ⟨{y | ∃ z ∈ C, z i = y}, ⟨?_, ?_⟩, ⟨x, hxC, rfl⟩⟩
    · rintro y ⟨z, hz, rfl⟩
      exact hCK hz i
    · rintro y ⟨z, hz, rfl⟩
      obtain ⟨a, ha⟩ := hCs z hz
      refine ⟨a i, fun wi hwi => ?_⟩
      let w : ∀ j, W j := Function.update (fun j => (hadm j (z j)).some) i wi
      have hw : w ∈ (piSys S).adm z := by
        intro j
        by_cases hj : j = i
        · subst hj; simpa [w] using hwi
        · simpa [w, Function.update_of_ne hj] using (hadm j (z j)).some_mem
      refine ⟨(piSys S).F z a w, ha w hw, ?_⟩
      simp [piSys, w]
  · intro hx
    choose C hC hxC using hx
    refine ⟨{z | ∀ i, z i ∈ C i}, ⟨fun z hz i => (hC i).1 (hz i), fun z hz => ?_⟩, hxC⟩
    have h := fun i => (hC i).2 (z i) (hz i)
    choose a ha using h
    exact ⟨a, fun w hw i => ha i (w i) (hw i)⟩

/-- **One bad component dooms the whole.** -/
theorem new_doomed (S : ∀ i, Sys (X i) (A i) (W i)) (hadm : ∀ i x, ((S i).adm x).Nonempty)
    {x : ∀ i, X i} {i : ι} (hi : x i ∉ Kern (S i)) : x ∉ Kern (piSys S) := by
  rw [kern_pi S hadm]
  exact fun h => hi (h i)

/-- Adding components keeps the old ones viable exactly when the new ones are. -/
theorem grow_iff (S : ∀ i, Sys (X i) (A i) (W i)) (hadm : ∀ i x, ((S i).adm x).Nonempty)
    (x : ∀ i, X i) : x ∈ Kern (piSys S) ↔ ∀ i, x i ∈ Kern (S i) := by
  rw [kern_pi S hadm]; rfl

end Pi

/-! ### Components sharing one budget -/

section Budget

variable {Y B : Type*}

/-- `n` components with states in `Y`, actions in `B`, and a shared reserve. -/
def budgetSys (n : ℕ) (f : Y → B → Y) (cost : B → ℝ) (KY : Set Y) (g : ℝ) :
    Sys (ℝ × (Fin n → Y)) (Fin n → B) Unit where
  F s b _ := (s.1 + g - ∑ i, cost (b i), fun i => f (s.2 i) (b i))
  adm _ := Set.univ
  K := {s | 0 ≤ s.1 ∧ ∀ i, s.2 i ∈ KY}

variable {n : ℕ} {f : Y → B → Y} {cost : B → ℝ} {KY : Set Y} {g c : ℝ}

/-- **Too many components for the income: no viable state.** -/
theorem budget_empty (hcost : ∀ y b, f y b ∈ KY → c ≤ cost b) (hg : g < n * c) :
    Kern (budgetSys n f cost KY g) = ∅ := by
  set δ := n * c - g
  have hδ : 0 < δ := by simp only [δ]; linarith
  ext s
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨C, ⟨hCK, hCs⟩, hsC⟩
  have key : ∀ k : ℕ, ∀ t ∈ C, (k : ℝ) * δ ≤ t.1 := by
    intro k
    induction k with
    | zero => intro t ht; simpa using (hCK ht).1
    | succ k ih =>
      intro t ht
      obtain ⟨b, hb⟩ := hCs t ht
      have hnext := hb () (Set.mem_univ _)
      have hK := (hCK hnext).2
      have hsum : (n : ℝ) * c ≤ ∑ i, cost (b i) := by
        calc (n : ℝ) * c = ∑ _i : Fin n, c := by simp
          _ ≤ ∑ i, cost (b i) := sum_le_sum fun i _ => hcost _ _ (hK i)
      have := ih _ hnext
      simp only [budgetSys] at this
      push_cast
      simp only [δ] at this ⊢
      linarith
  obtain ⟨k, hk⟩ := exists_nat_gt (s.1 / δ)
  rw [div_lt_iff₀ hδ] at hk
  linarith [key k s hsC]

/-- **Few enough components: every constrained state is viable.** -/
theorem budget_full {b₀ : B} (hb₀ : cost b₀ ≤ c) (hstay : ∀ y ∈ KY, f y b₀ ∈ KY)
    (hg : n * c ≤ g) : Kern (budgetSys n f cost KY g) = (budgetSys n f cost KY g).K := by
  refine Set.Subset.antisymm (fun s ⟨C, hC, hs⟩ => hC.1 hs) fun s hs => ⟨_, ⟨le_rfl, ?_⟩, hs⟩
  intro t ht
  refine ⟨fun _ => b₀, fun _ _ => ⟨?_, fun i => hstay _ (ht.2 i)⟩⟩
  have : ∑ _i : Fin n, cost b₀ ≤ (n : ℝ) * c := by
    simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_left hb₀ (Nat.cast_nonneg n)
  show 0 ≤ t.1 + g - ∑ _i : Fin n, cost b₀
  linarith [ht.1]

end Budget

end OWRV.GrowState
