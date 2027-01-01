import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace BPS

def q (x : ℝ) := 1+x^2
def tripleStationary (t x y z : ℝ) : Prop :=
  x*q y*q z=t*(y+z) ∧ y*q x*q z=t*(x+z) ∧ z*q x*q y=t*(x+y)

theorem q_pos (x : ℝ) : 0<q x := by unfold q; positivity
theorem q_ge_one (x : ℝ) : 1≤q x := by unfold q; nlinarith [sq_nonneg x]
theorem twice_abs_le_q (x : ℝ) : 2*|x|≤q x := by
  have h := sq_nonneg (|x|-1)
  rw [sub_sq, sq_abs] at h
  unfold q
  linarith

theorem coordinate_bound {t x y z : ℝ} (ht : 0≤t)
    (h : x*q y*q z=t*(y+z)) : |x|≤t := by
  have hq : 0<q y*q z := mul_pos (q_pos _) (q_pos _)
  have h1 := calc
    |x| *(q y*q z) = |x*q y*q z| := by rw [abs_mul, abs_mul,abs_of_pos (q_pos y),abs_of_pos (q_pos z)]; ring
    _ = t * |y+z| := by rw [h,abs_mul,abs_of_nonneg ht]
    _ ≤ t*(|y|+|z|) := mul_le_mul_of_nonneg_left (abs_add_le _ _) ht
  have hy := twice_abs_le_q y
  have hz := twice_abs_le_q z
  have hy' : |y|≤q y/2 := by linarith
  have hz' : |z|≤q z/2 := by linarith
  have hb : |y|+|z|≤q y*q z := by
    have a := mul_le_mul_of_nonneg_left (q_ge_one z) (show 0≤q y/2 by exact div_nonneg (q_pos y).le (by norm_num))
    have b := mul_le_mul_of_nonneg_left (q_ge_one y) (show 0≤q z/2 by exact div_nonneg (q_pos z).le (by norm_num))
    linarith
  have c := h1.trans (mul_le_mul_of_nonneg_left hb ht)
  by_contra! H
  nlinarith [mul_pos (sub_pos.mpr H) hq]

theorem pair_equal {t x y z : ℝ} (ht : 0<t) (ht1 : t<1)
    (h1 : x*q y*q z=t*(y+z)) (h2 : y*q x*q z=t*(x+z)) : x=y := by
  have hx := coordinate_bound ht.le h1
  have hy := coordinate_bound ht.le h2
  have hxyabs : |x*y|≤t*t := by rw [abs_mul]; exact mul_le_mul hx hy (abs_nonneg _) ht.le
  have hxy : x*y<1 := by nlinarith [le_abs_self (x*y),mul_pos ht (sub_pos.mpr ht1)]
  have hfac : 0<(1-x*y)*q z+t := by have H := mul_pos (sub_pos.mpr hxy) (q_pos z); linarith
  have h : (x-y)*((1-x*y)*q z+t)=0 := by unfold q at *; nlinarith [h1,h2]
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hfac.ne')

theorem all_equal {t x y z : ℝ} (ht : 0<t) (ht1 : t<1)
    (h : tripleStationary t x y z) : x=y ∧ y=z := by
  refine ⟨pair_equal ht ht1 h.1 h.2.1,?_⟩
  apply pair_equal (z:=x) ht ht1
  · convert h.2.1 using 1 <;> ring
  · convert h.2.2 using 1 <;> ring

theorem triple_iff {t x y z : ℝ} (ht : 0<t) (ht1 : t<1) :
    tripleStationary t x y z ↔ x=y ∧ y=z ∧ (x=0 ∨ q x^2=2*t) := by
  constructor
  · intro h
    obtain ⟨hxy,hyz⟩ := all_equal ht ht1 h
    refine ⟨hxy,hyz,?_⟩
    subst z; subst y
    have he := h.1
    have hz : x*(q x^2-2*t)=0 := by nlinarith
    rcases mul_eq_zero.mp hz with hz|hz
    · exact Or.inl hz
    · exact Or.inr (sub_eq_zero.mp hz)
  · rintro ⟨rfl,rfl,h⟩
    rcases h with h|h
    · simp [tripleStationary,h,q]
    · unfold tripleStationary
      have he : x*q x*q x=t*(x+x) := by calc
        _ = x*(q x)^2 := by ring
        _ = _ := by rw [h]; ring
      exact ⟨he,he,he⟩

noncomputable def root (t : ℝ) := Real.sqrt (Real.sqrt (2*t)-1)

theorem root_sq {t : ℝ} (ht : 1/2<t) : (root t)^2=Real.sqrt (2*t)-1 := by
  have hp : 1<Real.sqrt (2*t) := by
    have h := Real.sq_sqrt (show 0≤2*t by linarith)
    nlinarith [Real.sqrt_nonneg (2*t)]
  exact Real.sq_sqrt (sub_nonneg.mpr hp.le)

theorem root_pos {t : ℝ} (ht : 1/2<t) : 0<root t := by
  have hp : 1<Real.sqrt (2*t) := by
    have h := Real.sq_sqrt (show 0≤2*t by linarith)
    nlinarith [Real.sqrt_nonneg (2*t)]
  exact Real.sqrt_pos.2 (sub_pos.mpr hp)

theorem exact_three {t x y z : ℝ} (ht : 1/2<t) (ht1 : t<1) :
    tripleStationary t x y z ↔
    (x=0 ∧ y=0 ∧ z=0) ∨
    (x=root t ∧ y=root t ∧ z=root t) ∨
    (x= -root t ∧ y= -root t ∧ z= -root t) := by
  rw [triple_iff (by linarith : 0<t) ht1]
  have hroot := root_sq ht
  have hr2 := Real.sq_sqrt (show 0≤2*t by linarith)
  have hrp := root_pos ht
  constructor
  · rintro ⟨hxy,hyz,h⟩
    rcases h with h|h
    · exact Or.inl ⟨h,hxy.symm.trans h,hyz.symm.trans (hxy.symm.trans h)⟩
    · have hq : q x=Real.sqrt (2*t) := by
        nlinarith [q_pos x,Real.sqrt_nonneg (2*t)]
      have he : x*x=(root t)*(root t) := by unfold q at hq; nlinarith
      have hf : (x-root t)*(x+root t)=0 := by nlinarith
      rcases mul_eq_zero.mp hf with h|h
      · have h := sub_eq_zero.mp h
        exact Or.inr (Or.inl ⟨h,hxy.symm.trans h,hyz.symm.trans (hxy.symm.trans h)⟩)
      · have h : x= -root t := by linarith
        exact Or.inr (Or.inr ⟨h,hxy.symm.trans h,hyz.symm.trans (hxy.symm.trans h)⟩)
  · rintro (⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩)
    · simp
    · refine ⟨rfl,rfl,Or.inr ?_⟩
      have h : q (root t)=Real.sqrt (2*t) := by unfold q; linarith
      rw [h,hr2]
    · refine ⟨rfl,rfl,Or.inr ?_⟩
      have h : q (-root t)=Real.sqrt (2*t) := by unfold q; nlinarith
      rw [h,hr2]

end BPS

#print axioms BPS.q_pos
#print axioms BPS.q_ge_one
#print axioms BPS.twice_abs_le_q
#print axioms BPS.coordinate_bound
#print axioms BPS.pair_equal
#print axioms BPS.all_equal
#print axioms BPS.triple_iff
#print axioms BPS.root_sq
#print axioms BPS.root_pos
#print axioms BPS.exact_three
