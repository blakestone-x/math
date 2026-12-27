import Interchange
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.Normed.Operator.LinearIsometry

noncomputable section
namespace OrderedBalls

/-- Positivity here is stated pointwise, on the nonnegative cone. -/
def Positive {L K : Type} [TopologicalSpace L] [TopologicalSpace K]
    [CompactSpace L] [CompactSpace K] (T : C(L,ℝ) →ₗᵢ[ℝ] C(K,ℝ)) : Prop :=
  ∀ f : C(L,ℝ), (∀ x, 0 ≤ f x) → ∀ y, 0 ≤ T f y

theorem obstruction {L K : Type} [TopologicalSpace L] [TopologicalSpace K]
    [CompactSpace L] [CompactSpace K] [T2Space K]
    (G : Ops K) (F : ℝ → C(L,ℝ))
    (bounds : ∀ i x, F i x ∈ Set.Icc (0:ℝ) 1)
    (order : ∀ i j : ℝ, i < j → ∀ x, F j x ≤ F i x)
    (gap : ∀ i j : ℝ, i < j → ‖F i - F j‖ = 1)
    (T : C(L,ℝ) →ₗᵢ[ℝ] C(K,ℝ)) (hT : Positive T) : False := by
  have mon (i j : ℝ) (h : i < j) (y : K) : T (F j) y ≤ T (F i) y := by
    have q := hT _ (show ∀ x, 0 ≤ (F i - F j) x from fun x =>
      sub_nonneg.mpr (order i j h x)) y
    simpa only [map_sub, sub_apply, sub_nonneg] using q
  apply no_ordered_family G (fun i => T (F i)) mon
  intro i j h
  have big : ∃ y : K, 7/8 < T (F i) y - T (F j) y := by
    by_contra he
    have hsmall : ‖T (F i - F j)‖ ≤ 7/8 := by
      apply ((T (F i - F j)).norm_le (by norm_num : (0:ℝ) ≤ 7/8)).mpr
      intro y
      rw [map_sub, sub_apply, Real.norm_eq_abs,
        abs_of_nonneg (sub_nonneg.mpr (mon i j h y))]
      exact le_of_not_gt (fun hy => he ⟨y, hy⟩)
    rw [T.norm_map, gap i j h] at hsmall
    norm_num at hsmall
  obtain ⟨y, hy⟩ := big
  have lo := hT (F j) (fun x => (bounds j x).1) y
  have hi : ‖F i‖ ≤ 1 := by
    apply ((F i).norm_le zero_le_one).mpr
    intro x
    rw [Real.norm_eq_abs, abs_of_nonneg (bounds i x).1]
    exact (bounds i x).2
  have hi' : T (F i) y ≤ 1 := by
    have q := (T (F i)).norm_coe_le_norm y
    rw [T.norm_map, Real.norm_eq_abs] at q
    exact (le_abs_self _).trans (q.trans hi)
  exact ⟨y, by linarith, by linarith⟩

end OrderedBalls

#print axioms OrderedBalls.Positive
#print axioms OrderedBalls.obstruction
