import SignSemicircle
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
namespace SignSemicircle
open scoped BigOperators
open Finset

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

def dot (x y : ℂ) : ℝ := (((starRingEnd ℂ) x) * y).re
def cross (x y : ℂ) : ℝ := (((starRingEnd ℂ) x) * y).im

theorem cross_mul_common (z x y : ℂ) :
    cross (((starRingEnd ℂ) z)*x) (((starRingEnd ℂ) z)*y) =
      Complex.normSq z * cross x y := by
  simp [cross,Complex.mul_im,Complex.mul_re,Complex.normSq_apply]
  ring

theorem cross_coord (x y : ℂ) : cross x y = x.re*y.im - x.im*y.re := by
  simp [cross,Complex.mul_im]
  ring

theorem cross_pick_abs (x y : ℂ) (a b : Bool) :
    |cross (pick a x) (pick b y)| = |cross x y| := by
  have hl (x y : ℂ) : cross (-x) y = - cross x y := by simp [cross_coord];ring
  have hr (x y : ℂ) : cross x (-y) = - cross x y := by simp [cross_coord];ring
  cases a <;> cases b <;> simp [pick,hl,hr]

theorem pick_mul (x y : ℂ) (a : Bool) : x * pick a y = pick a (x*y) := by
  cases a <;> simp [pick]

noncomputable def slope (z x : ℂ) : ℝ :=
  (((starRingEnd ℂ) z) * x).im / (((starRingEnd ℂ) z) * x).re

/-- The slope ordering replaces all angle and branch-cut arguments. -/
theorem cross_le_zero_of_slope (z x y : ℂ) (hz : z ≠ 0)
    (hx : x = 0 ∨ 0 < dot z x) (hy : y = 0 ∨ 0 < dot z y)
    (h : slope z y ≤ slope z x) : cross x y ≤ 0 := by
  rcases hx with rfl | hx
  · simp [cross]
  rcases hy with rfl | hy
  · simp [cross]
  have h' := (div_le_div_iff₀ hy hx).mp h
  have hc := cross_mul_common z x y
  rw [cross_coord] at hc
  have hh : Complex.normSq z * cross x y ≤ 0 := by
    rw [←hc]
    unfold dot at h'
    nlinarith
  by_contra! hp
  exact (not_lt_of_ge hh) (mul_pos (Complex.normSq_pos.mpr hz) hp)

def before (z : ℂ) (y : ι → ℂ) (i j : ι) : Prop :=
  slope z (y j) < slope z (y i) ∨ (slope z (y j) = slope z (y i) ∧ i < j)

omit [Fintype ι] in
theorem before_total (z : ℂ) (y : ι → ℂ) {i j : ι} (h : i ≠ j) :
    before z y i j ∨ before z y j i := by
  unfold before
  rcases lt_trichotomy (slope z (y j)) (slope z (y i)) with hs | hs | hs
  · exact Or.inl (Or.inl hs)
  · rcases lt_or_gt_of_ne h with hij | hji
    · exact Or.inl (Or.inr ⟨hs,hij⟩)
    · exact Or.inr (Or.inr ⟨hs.symm,hji⟩)
  · exact Or.inr (Or.inl hs)

omit [Fintype ι] in
theorem before_asymm (z : ℂ) (y : ι → ℂ) {i j : ι} :
    before z y i j → ¬before z y j i := by
  unfold before
  rintro (h | ⟨h,hij⟩) (h' | ⟨h',hji⟩)
  all_goals first | linarith | exact (lt_asymm hij hji)

omit [Fintype ι] in
theorem before_trans (z : ℂ) (y : ι → ℂ) {i j k : ι} :
    before z y i j → before z y j k → before z y i k := by
  unfold before
  rintro (h | ⟨h,hij⟩) (h' | ⟨h',hjk⟩)
  · exact Or.inl (h'.trans h)
  · exact Or.inl (h'.trans_lt h)
  · exact Or.inl (h'.trans_le h.le)
  · exact Or.inr ⟨h'.trans h,hij.trans hjk⟩

omit [Fintype ι] in
theorem cross_le_zero_of_before (z : ℂ) (y : ι → ℂ) (hz : z ≠ 0)
    (h : ∀ i, y i = 0 ∨ 0 < dot z (y i)) {i j : ι}
    (hb : before z y i j) : cross (y i) (y j) ≤ 0 := by
  apply cross_le_zero_of_slope _ _ _ hz (h i) (h j)
  rcases hb with hh | ⟨hh,_⟩
  · exact hh.le
  · exact hh.le

theorem cross_swap (x y : ℂ) : cross y x = - cross x y := by
  simp only [cross_coord]
  ring

noncomputable def pairSum (f : ι → ι → ℝ) : ℝ :=
  ∑ i, ∑ j ∈ Finset.univ.filter (fun j => i<j), f i j

noncomputable def weighted (w : ι → ℝ) (x : ι → ℂ) : ι → ℂ :=
  fun i => (w i : ℂ) * x i

noncomputable def baseTerm (a : ℝ) (w d : ι → ℝ) (x : ι → ℂ) : ℝ :=
  (∑ i, d i * Complex.normSq (x i)) +
  a*(Complex.normSq (∑ i, weighted w x i) - ∑ i, Complex.normSq (weighted w x i))

noncomputable def envelope (a b : ℝ) (w d : ι → ℝ) (x : ι → ℂ) : ℝ :=
  baseTerm a w d x + 2*b*pairSum (fun i j => |cross (weighted w x i) (weighted w x j)|)

noncomputable def rayleigh (a b : ℝ) (w d : ι → ℝ) (T : ι → ι → Prop)
    (x : ι → ℂ) : ℝ := by
  classical
  exact baseTerm a w d x + 2*b*pairSum (fun i j =>
    if T i j then -cross (weighted w x i) (weighted w x j)
    else cross (weighted w x i) (weighted w x j))

theorem rayleigh_le_envelope (a b : ℝ) (hb : 0 ≤ b) (w d : ι → ℝ)
    (T : ι → ι → Prop) (x : ι → ℂ) :
    rayleigh a b w d T x ≤ envelope a b w d x := by
  classical
  unfold rayleigh envelope pairSum
  apply add_le_add_right
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Finset.sum_le_sum
  intro i hi
  apply Finset.sum_le_sum
  intro j hj
  dsimp only
  split_ifs
  · exact neg_le_abs _
  · exact le_abs_self _

theorem envelope_fold (a b : ℝ) (ha : 0 ≤ a) (w d : ι → ℝ)
    (x : ι → ℂ) (ε : ι → Bool)
    (hmax : ∀ δ : ι → Bool, Complex.normSq (signedSum (weighted w x) δ) ≤
      Complex.normSq (signedSum (weighted w x) ε)) :
    envelope a b w d x ≤ envelope a b w d (fun i => pick (ε i) (x i)) := by
  classical
  have hsum : (∑ i, weighted w (fun i => pick (ε i) (x i)) i) =
      signedSum (weighted w x) ε := by
    unfold signedSum weighted
    simp_rw [pick_mul]
  have horig : signedSum (weighted w x) (fun _ => true) =
      ∑ i, weighted w x i := by
    simp [signedSum,pick]
  have hh := hmax (fun _ => true)
  rw [horig,←hsum] at hh
  unfold envelope baseTerm
  simp_rw [show ∀ i, weighted w (fun i => pick (ε i) (x i)) i =
    pick (ε i) (weighted w x i) from fun i => pick_mul _ _ _]
  simp_rw [pick_normSq,cross_pick_abs]
  -- signed sum comparison remains
  apply add_le_add_left
  apply add_le_add_right
  simp_rw [show ∀ i, weighted w (fun i => pick (ε i) (x i)) i =
    pick (ε i) (weighted w x i) from fun i => pick_mul _ _ _] at hh
  exact mul_le_mul_of_nonneg_left (sub_le_sub_right hh _) ha

theorem order_realizes_envelope (a b : ℝ) (w d : ι → ℝ)
    (x : ι → ℂ) (z : ℂ) (hz : z ≠ 0)
    (h : ∀ i, weighted w x i = 0 ∨ 0 < dot z (weighted w x i)) :
    rayleigh a b w d (before z (weighted w x)) x = envelope a b w d x := by
  classical
  unfold rayleigh envelope pairSum
  congr 2
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  have hij := (Finset.mem_filter.mp hj).2
  dsimp only
  split_ifs with hb
  · rw [abs_of_nonpos (cross_le_zero_of_before z (weighted w x) hz h hb)]
  · have hr := (before_total z (weighted w x) hij.ne).resolve_left hb
    have hh := cross_le_zero_of_before z (weighted w x) hz h hr
    rw [cross_swap] at hh
    rw [abs_of_nonneg (by linarith)]


omit [Fintype ι] in
theorem before_irrefl (z : ℂ) (y : ι → ℂ) (i : ι) :
    ¬ before z y i i := by simp [before]

/-- Every variational Rayleigh value is bounded above by the Rayleigh
    value of a transitive ordering, with the same weights and diagonal
    potentials and the same squared norm of the complex vector.
    This is the full sign-folding variational reduction in the paper. -/
theorem tournament_variational_reduction
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (w d : ι → ℝ)
    (x : ι → ℂ) (T : ι → ι → Prop) :
    ∃ (x' : ι → ℂ) (T' : ι → ι → Prop),
      (∀ i, ¬T' i i) ∧
      (∀ i j, T' i j → ¬T' j i) ∧
      (∀ i j k, T' i j → T' j k → T' i k) ∧
      (∀ i j, i ≠ j → T' i j ∨ T' j i) ∧
      (∀ i, Complex.normSq (x' i) = Complex.normSq (x i)) ∧
      rayleigh a b w d T x ≤ rayleigh a b w d T' x' := by
  classical
  obtain ⟨ε,hmax⟩ := exists_max_signs (weighted w x)
  let x' : ι → ℂ := fun i => pick (ε i) (x i)
  have hp : ∀ i, weighted w x' i = pick (ε i) (weighted w x i) :=
    fun i => pick_mul _ _ _
  have hf := envelope_fold a b ha w d x ε hmax
  have hm := max_sign_projection (weighted w x) ε hmax
  obtain ⟨z,hz,hall⟩ : ∃ z : ℂ, z ≠ 0 ∧
      ∀ i, weighted w x' i = 0 ∨ 0 < dot z (weighted w x' i) := by
    by_cases hzero : ∀ i, weighted w x i = 0
    · refine ⟨1,one_ne_zero,fun i => Or.inl ?_⟩
      rw [hp,hzero i]
      cases ε i <;> simp [pick]
    · push Not at hzero
      obtain ⟨i,hi⟩ := hzero
      let z := signedSum (weighted w x) ε
      have hz : z ≠ 0 := by
        intro hz'
        have hh := hm i
        change Complex.normSq (weighted w x i) ≤ (((starRingEnd ℂ) z) *
          pick (ε i) (weighted w x i)).re at hh
        rw [hz'] at hh
        simp at hh
        exact (not_le.mpr (Complex.normSq_pos.mpr hi)) hh
      refine ⟨z,hz,fun i => ?_⟩
      by_cases h_i : weighted w x i = 0
      · left
        rw [hp,h_i]
        cases ε i <;> simp [pick]
      · right
        rw [hp]
        exact (Complex.normSq_pos.mpr h_i).trans_le (hm i)
  let T' := before z (weighted w x')
  refine ⟨x',T',?_,?_,?_,?_,?_,?_⟩
  · intro i; exact before_irrefl z (weighted w x') i
  · intro i j; exact before_asymm z (weighted w x')
  · intro i j k; exact before_trans z (weighted w x')
  · intro i j h; exact before_total z (weighted w x') h
  · intro i; exact pick_normSq _ _
  · have he := order_realizes_envelope a b w d x' z hz hall
    exact (rayleigh_le_envelope a b hb w d T x).trans (hf.trans he.ge)

end SignSemicircle

#print axioms SignSemicircle.dot
#print axioms SignSemicircle.cross
#print axioms SignSemicircle.cross_mul_common
#print axioms SignSemicircle.cross_coord
#print axioms SignSemicircle.cross_pick_abs
#print axioms SignSemicircle.pick_mul
#print axioms SignSemicircle.slope
#print axioms SignSemicircle.cross_le_zero_of_slope
#print axioms SignSemicircle.before
#print axioms SignSemicircle.before_total
#print axioms SignSemicircle.before_asymm
#print axioms SignSemicircle.before_trans
#print axioms SignSemicircle.cross_le_zero_of_before
#print axioms SignSemicircle.cross_swap
#print axioms SignSemicircle.pairSum
#print axioms SignSemicircle.weighted
#print axioms SignSemicircle.baseTerm
#print axioms SignSemicircle.envelope
#print axioms SignSemicircle.rayleigh
#print axioms SignSemicircle.rayleigh_le_envelope
#print axioms SignSemicircle.envelope_fold
#print axioms SignSemicircle.order_realizes_envelope
#print axioms SignSemicircle.before_irrefl
#print axioms SignSemicircle.tournament_variational_reduction
