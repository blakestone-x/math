module
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic

@[expose] public section
namespace FMMRestricted
open scoped BigOperators

/-- The finite barycentric formulation of the restricted difference body:
alpha, beta are witnesses in the simplex, while alpha+beta-c lies in it. -/
def restricted {I : Type*} [Fintype I] (c d : I → ℝ) : Prop :=
  ∃ a b : I → ℝ, (∀ i, 0 ≤ a i ∧ 0 ≤ b i ∧ c i ≤ a i + b i ∧ d i = a i - b i) ∧
    (∑ i, a i) = 1 ∧ (∑ i, b i) = 1

theorem simplex_restricted_iff {I : Type*} [Fintype I] [Nonempty I]
    (c d : I → ℝ) :
    restricted c d ↔ (∑ i, d i) = 0 ∧ (∑ i, max (c i) |d i|) ≤ 2 := by
  classical
  constructor
  · rintro ⟨a,b,h,ha,hb⟩
    constructor
    · calc
        (∑ i, d i) = ∑ i, (a i - b i) := Finset.sum_congr rfl (fun i _ => (h i).2.2.2)
        _ = 0 := by rw [Finset.sum_sub_distrib, ha, hb]; norm_num
    · calc
        (∑ i, max (c i) |d i|) ≤ ∑ i, (a i + b i) := by
          apply Finset.sum_le_sum
          intro i _
          apply max_le (h i).2.2.1
          rw [(h i).2.2.2, abs_le]
          exact ⟨by linarith [(h i).1], by linarith [(h i).2.1]⟩
        _ = 2 := by rw [Finset.sum_add_distrib, ha, hb]; norm_num
  · rintro ⟨hd,hm⟩
    let m : I → ℝ := fun i => max (c i) |d i|
    let k : ℝ := (2 - ∑ i, m i) / Fintype.card I
    have hn : (0 : ℝ) < Fintype.card I := by exact_mod_cast Fintype.card_pos
    have hk : 0 ≤ k := div_nonneg (sub_nonneg.mpr hm) hn.le
    let s : I → ℝ := fun i => m i + k
    have hs : (∑ i, s i) = 2 := by
      simp only [s, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      dsimp [k]
      field_simp
      ring
    have hcd (i : I) : c i ≤ s i := le_trans (le_max_left _ _) (le_add_of_nonneg_right hk)
    have hab (i : I) : |d i| ≤ s i := le_trans (le_max_right _ _) (le_add_of_nonneg_right hk)
    let a : I → ℝ := fun i => (s i + d i) / 2
    let b : I → ℝ := fun i => (s i - d i) / 2
    refine ⟨a,b,?_,?_,?_⟩
    · intro i
      have hh := abs_le.mp (hab i)
      dsimp [a,b]
      exact ⟨by linarith [hh.1], by linarith [hh.2], by linarith [hcd i], by ring⟩
    · simp only [a, ← Finset.sum_div, Finset.sum_add_distrib, hs, hd]
      norm_num
    · simp only [b, ← Finset.sum_div, Finset.sum_sub_distrib, hs, hd]
      norm_num

/-- One of the six signed sectors of the centered triangle, exactly. -/
theorem centered_triangle_sector (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    max (1/3) x + max (1/3) y + max (1/3) (x+y) ≤ 2 ↔
    x+y ≤ 1 ∧ x+2*y ≤ 5/3 ∧ 2*x+y ≤ 5/3 := by
  constructor
  · intro h
    have h1 := le_max_right (1/3 : ℝ) x
    have h2 := le_max_right (1/3 : ℝ) y
    have h3 := le_max_right (1/3 : ℝ) (x+y)
    have h4 := le_max_left (1/3 : ℝ) x
    have h5 := le_max_left (1/3 : ℝ) y
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h1,h2,h3⟩
    rcases le_total x (1/3) with hx'|hx'
    · rw [max_eq_left hx']
      rcases le_total y (1/3) with hy'|hy'
      · rw [max_eq_left hy']
        apply add_le_of_le_sub_left
        apply max_le <;> linarith
      · rw [max_eq_right hy', max_eq_right (by linarith : (1/3 : ℝ) ≤ x+y)]
        linarith
    · rw [max_eq_right hx', max_eq_right (by linarith : (1/3 : ℝ) ≤ x+y)]
      rcases le_total y (1/3) with hy'|hy'
      · rw [max_eq_left hy']; linarith
      · rw [max_eq_right hy']; linarith

/-- Every origin of an n-simplex with n≥2 misses a vertex difference.
The witnesses are precisely the coordinate vertices, not merely a bound on
some particular placement of the origin. -/
theorem simplex_vertex_difference_missing {I : Type*} [Fintype I] [Nonempty I]
    [DecidableEq I] (c : I → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hcs : (∑ i, c i) = 1) (hn : 3 ≤ Fintype.card I) :
    ∃ i j : I, i ≠ j ∧ ¬ restricted c (fun k => (if k = i then 1 else 0) -
      (if k = j then 1 else 0)) := by
  classical
  obtain ⟨k,hk⟩ : ∃ k, 0 < c k := by
    by_contra! nh
    have hs : (∑ i, c i) ≤ (∑ _i : I, (0 : ℝ)) :=
      Finset.sum_le_sum (fun i _ => nh i)
    simp [hcs] at hs
    linarith
  have hiCard : ({k} : Finset I).card < (Finset.univ : Finset I).card := by
    simp; omega
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_notMem_of_card_lt_card hiCard
  have hik : i ≠ k := by simpa using hi
  have hjCard : ({i,k} : Finset I).card < (Finset.univ : Finset I).card := by
    simp [hik]; omega
  obtain ⟨j,_,hj⟩ := Finset.exists_mem_notMem_of_card_lt_card hjCard
  have hji : j ≠ i := by intro h; apply hj; simp [h]
  have hjk : j ≠ k := by intro h; apply hj; simp [h]
  refine ⟨i,j,hji.symm,?_⟩
  intro hr
  obtain ⟨a,b,hab,ha,hb⟩ := hr
  have hai : a i ≥ 1 := by
    have hh := (hab i).2.2.2
    simp [hji.symm] at hh
    linarith [(hab i).2.1]
  have hbj : b j ≥ 1 := by
    have hh := (hab j).2.2.2
    simp [hji] at hh
    linarith [(hab j).1]
  have hak : a k = 0 := by
    have hh : (∑ l ∈ ({i,k} : Finset I), a l) ≤ ∑ l, a l :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun l _ _ => (hab l).1)
    simp [hik,ha] at hh
    linarith [(hab k).1]
  have hbk : b k = 0 := by
    have hh : (∑ l ∈ ({j,k} : Finset I), b l) ≤ ∑ l, b l :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun l _ _ => (hab l).2.1)
    simp [hjk,hb] at hh
    linarith [(hab k).2.1]
  linarith [(hab k).2.2.1]

#print axioms simplex_restricted_iff
#print axioms centered_triangle_sector
#print axioms simplex_vertex_difference_missing
end FMMRestricted
