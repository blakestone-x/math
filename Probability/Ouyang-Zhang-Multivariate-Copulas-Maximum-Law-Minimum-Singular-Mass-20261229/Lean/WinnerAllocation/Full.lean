import Mathlib.Tactic

open Finset
namespace CopulaWinner

variable {I T : Type*} [Fintype I] [DecidableEq I] [Fintype T]

def winnerWeight (E : Finset I) (f : I → ℝ) (S : Finset I) : ℝ :=
  if E.Nonempty then (if S=E then 1 else 0)
  else ∑ i : I, if S={i} then f i else 0

theorem winner_nonnegative (E : Finset I) (f : I → ℝ) (hf : ∀ i, 0 ≤ f i)
    (S : Finset I) : 0 ≤ winnerWeight E f S := by
  unfold winnerWeight
  split
  · split <;> norm_num
  · exact sum_nonneg (fun i _ => by split <;> simp [hf])

theorem singleton_sum (i : I) (a : ℝ) :
    ∑ S : Finset I, (if S={i} then a else 0) = a := by
  classical
  simp

theorem normalized (E : Finset I) (f : I → ℝ) (hf : ∑ i, f i = 1) :
    ∑ S : Finset I, winnerWeight E f S = 1 := by
  classical
  by_cases h : E.Nonempty
  · simp [winnerWeight,h]
  · simp only [winnerWeight,h,if_false]
    rw [sum_comm]
    simp [hf]

theorem no_empty (E : Finset I) (f : I → ℝ) :
    winnerWeight E f ∅ = 0 := by
  classical
  by_cases h : E.Nonempty
  · simp [winnerWeight,h,Ne.symm (Finset.nonempty_iff_ne_empty.mp h)]
  · simp [winnerWeight,h]

def allocation (E : Finset I) (f : I → ℝ) (i : I) : ℝ :=
  if E.Nonempty then (if i ∈ E then 1 else 0) else f i

theorem member_marginal (E : Finset I) (f : I → ℝ) (i : I) :
    ∑ S : Finset I, (if i ∈ S then winnerWeight E f S else 0) =
    allocation E f i := by
  classical
  by_cases h : E.Nonempty
  · simp only [winnerWeight,allocation,h,if_true]
    have hh : (∑ S : Finset I, (if i ∈ S then (if S=E then (1:ℝ) else 0) else 0)) =
       ∑ S : Finset I, (if S=E then (if i ∈ E then (1:ℝ) else 0) else 0) := by
      apply sum_congr rfl
      intro S _
      by_cases hS : S=E
      · subst S; simp
      · simp [hS]
    rw [hh]
    simp
  · simp only [winnerWeight,allocation,h,if_false]
    have hh : (∑ S : Finset I, (if i ∈ S then (∑ j : I, if S={j} then f j else 0) else 0)) =
        ∑ S : Finset I, ∑ j : I, if S={j} then (if i=j then f j else 0) else 0 := by
      apply sum_congr rfl
      intro S _
      by_cases hS : i ∈ S
      · simp only [hS,if_true]
        apply sum_congr rfl
        intro j _
        by_cases hs : S={j}
        · subst S
          simp_all
        · simp [hs]
      · simp only [hS,if_false]
        symm
        apply sum_eq_zero
        intro j _
        by_cases hs : S={j}
        · subst S
          simp_all
        · simp [hs]
    rw [hh,sum_comm]
    simp

theorem ties (E : Finset I) (f : I → ℝ) :
    ∑ S : Finset I, (if 2 ≤ S.card then winnerWeight E f S else 0) =
      if 2 ≤ E.card then 1 else 0 := by
  classical
  by_cases h : E.Nonempty
  · simp only [winnerWeight,h,if_true]
    have hh : (∑ S : Finset I, (if 2 ≤ S.card then (if S=E then (1:ℝ) else 0) else 0)) =
       ∑ S : Finset I, (if S=E then (if 2 ≤ E.card then (1:ℝ) else 0) else 0) := by
      apply sum_congr rfl
      intro S _
      by_cases hs : S=E
      · subst S; simp
      · simp [hs]
    rw [hh]
    simp
  · have he : E=∅ := Finset.not_nonempty_iff_eq_empty.mp h
    subst E
    simp only [winnerWeight,Finset.not_nonempty_empty,if_false,card_empty]
    norm_num
    apply sum_eq_zero
    intro S _
    split
    next hs =>
      apply sum_eq_zero
      intro j _
      split
      next hj => subst S; simp at hs
      next => rfl
    next => rfl

omit [Fintype I] in
theorem allocation_dominated (E : Finset I) (f : I → ℝ) (ν : ℝ)
    (hν : 0 ≤ ν) (hν1 : ν ≤ 1) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1)
    (hsat : ∀ i ∈ E, f i = ν) (i : I) :
    0 ≤ ν*allocation E f i ∧ ν*allocation E f i ≤ ν ∧
      ν*allocation E f i ≤ f i := by
  unfold allocation
  by_cases h : E.Nonempty
  · simp only [h,if_true]
    by_cases hi : i ∈ E
    · simp [hi,hsat i hi,hν]
    · simp [hi,hν,(hf i).1]
  · simp only [h,if_false]
    exact ⟨mul_nonneg hν (hf i).1,
      mul_le_of_le_one_right hν (hf i).2,
      mul_le_of_le_one_left (hf i).1 hν1⟩

def alpha (E : T → Finset I) (f : T → I → ℝ) (ν κ : T → ℝ) (i : I) (t : T) : ℝ :=
  κ t * (ν t * allocation (E t) (f t) i)

omit [Fintype I] [Fintype T] in
theorem residual_nonnegative (E : T → Finset I) (f : T → I → ℝ)
    (ν κ : T → ℝ) (hκ : ∀ t, 0 ≤ κ t)
    (hν : ∀ t, 0 ≤ ν t ∧ ν t ≤ 1) (hf : ∀ t i, 0 ≤ f t i ∧ f t i ≤ 1)
    (hsat : ∀ t i, i ∈ E t → f t i = ν t) (i : I) (t : T) :
    0 ≤ κ t*f t i-alpha E f ν κ i t ∧ 0 ≤ κ t*ν t-alpha E f ν κ i t := by
  have h := allocation_dominated (E t) (f t) (ν t) (hν t).1 (hν t).2 (hf t) (hsat t) i
  unfold alpha
  exact ⟨sub_nonneg.mpr (mul_le_mul_of_nonneg_left h.2.2 (hκ t)),
    sub_nonneg.mpr (mul_le_mul_of_nonneg_left h.2.1 (hκ t))⟩

omit [Fintype I] [Fintype T] in
theorem residual_saturation (E : T → Finset I) (f : T → I → ℝ)
    (ν κ : T → ℝ) (hsat : ∀ t i, i ∈ E t → f t i = ν t)
    (i : I) (t : T) (hi : i ∈ E t) :
    κ t*f t i-alpha E f ν κ i t = 0 ∧ κ t*ν t-alpha E f ν κ i t = 0 := by
  have he : (E t).Nonempty := ⟨i,hi⟩
  simp [alpha,allocation,he,hi,hsat t i hi]

omit [Fintype I] in
theorem residual_same_mass (E : T → Finset I) (f : T → I → ℝ)
    (ν κ : T → ℝ) (i : I)
    (hm : ∑ t, κ t*f t i = ∑ t, κ t*ν t) :
    ∑ t, (κ t*f t i-alpha E f ν κ i t) =
    ∑ t, (κ t*ν t-alpha E f ν κ i t) := by
  rw [sum_sub_distrib,sum_sub_distrib,hm]

omit [Fintype I] [Fintype T] in
theorem residual_cdf_difference (E : T → Finset I) (f : T → I → ℝ)
    (ν κ : T → ℝ) (i : I) (A : Finset T) :
    (∑ t ∈ A, (κ t*f t i-alpha E f ν κ i t)) -
    (∑ t ∈ A, (κ t*ν t-alpha E f ν κ i t)) =
    (∑ t ∈ A, κ t*f t i) - (∑ t ∈ A, κ t*ν t) := by
  rw [sum_sub_distrib,sum_sub_distrib]
  ring

/-- The total maximal-tie mass of the literal winner law is exactly saturation overlap. -/
theorem law_tie_mass (E : T → Finset I) (f : T → I → ℝ) (ν κ : T → ℝ) :
    ∑ t : T, ∑ S : Finset I, (if 2 ≤ S.card then κ t*ν t*winnerWeight (E t) (f t) S else 0) =
      ∑ t : T, (if 2 ≤ (E t).card then κ t*ν t else 0) := by
  classical
  apply sum_congr rfl
  intro t _
  have hh : (∑ S : Finset I, (if 2 ≤ S.card then κ t*ν t*winnerWeight (E t) (f t) S else 0)) =
    κ t*ν t*∑ S : Finset I, (if 2 ≤ S.card then winnerWeight (E t) (f t) S else 0) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro S _
    split <;> simp_all
  rw [hh,ties]
  split <;> ring

end CopulaWinner
#print axioms CopulaWinner.winner_nonnegative
#print axioms CopulaWinner.singleton_sum
#print axioms CopulaWinner.normalized
#print axioms CopulaWinner.no_empty
#print axioms CopulaWinner.member_marginal
#print axioms CopulaWinner.ties
#print axioms CopulaWinner.allocation_dominated
#print axioms CopulaWinner.residual_nonnegative
#print axioms CopulaWinner.residual_saturation
#print axioms CopulaWinner.residual_same_mass
#print axioms CopulaWinner.residual_cdf_difference
#print axioms CopulaWinner.law_tie_mass
