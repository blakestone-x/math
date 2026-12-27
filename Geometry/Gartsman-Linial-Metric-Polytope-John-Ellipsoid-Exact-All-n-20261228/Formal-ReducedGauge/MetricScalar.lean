import MetricInflation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

namespace MetricScalar
noncomputable section
open Set

def N (n : ℝ) : ℝ := n*(n-1)/2

def residual (n t : ℝ) : ℝ :=
  1 + (n-1)/(1+t*n/(n-2)) + (N n-n)/(1+2*t*(n-1)/(n-2)) -
    N n*t/(1-t)

theorem h3_nonneg {n : ℝ} (hn : 3 ≤ n) : 0 ≤ N n-n := by
  unfold N
  nlinarith [mul_nonneg (show 0 ≤ n by linarith) (show 0 ≤ n-3 by linarith)]

theorem residual_one_third {n : ℝ} (hn : 3 ≤ n) :
    residual n (1/3) > 0 := by
  have h2 : 0 < n-2 := by linarith
  have h1 : 0 < 2*n-3 := by linarith
  have h3 : 0 < 5*n-8 := by linarith
  have hA : 0 < 1+(1/3:ℝ)*n/(n-2) := by positivity
  have hB : 0 < 1+2*(1/3:ℝ)*(n-1)/(n-2) :=
    add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (by nlinarith) h2.le)
  have h : residual n (1/3) =
      n*(n-1)*(2*n^2-5*n+4)/(4*(2*n-3)*(5*n-8)) := by
    unfold residual N
    have ha : 1+(1/3:ℝ)*n/(n-2) = 2*(2*n-3)/(3*(n-2)) := by field_simp [h2.ne'] <;> ring
    have hb : 1+2*(1/3:ℝ)*(n-1)/(n-2) = (5*n-8)/(3*(n-2)) := by field_simp [h2.ne'] <;> ring
    rw [ha,hb,div_div_eq_mul_div,div_div_eq_mul_div]
    have hd1 : (-3+n*2) ≠ 0 := by linarith
    have hd2 : (-8+n*5) ≠ 0 := by linarith
    have hd3 : (24-n*31+n^2*10) ≠ 0 := by nlinarith [mul_pos h1 h3]
    have hd4 : (-6+n*4) ≠ 0 := by linarith
    have hd5 : (96-n*124+n^2*40) ≠ 0 := by nlinarith [mul_pos h1 h3]
    ring_nf
    field_simp [hd1,hd2,hd3,hd4,hd5]
    <;> ring
  rw [h]
  apply div_pos
  · apply mul_pos (mul_pos (by linarith) (by linarith))
    nlinarith [sq_nonneg (n-3)]
  · positivity

theorem residual_two_fifths {n : ℝ} (hn : 3 ≤ n) :
    residual n (2/5) < 0 := by
  have h2 : 0 < n-2 := by linarith
  have h1 : 0 < 7*n-10 := by linarith
  have h3 : 0 < 9*n-14 := by linarith
  have hA : 0 < 1+(2/5:ℝ)*n/(n-2) :=
    add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (by nlinarith) h2.le)
  have hB : 0 < 1+2*(2/5:ℝ)*(n-1)/(n-2) :=
    add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (by nlinarith) h2.le)
  have h : residual n (2/5) =
      -(n*(n-1)*(21*n^2-76*n+52)/(6*(7*n-10)*(9*n-14))) := by
    unfold residual N
    have ha : 1+(2/5:ℝ)*n/(n-2) = (7*n-10)/(5*(n-2)) := by field_simp [h2.ne'] <;> ring
    have hb : 1+2*(2/5:ℝ)*(n-1)/(n-2) = (9*n-14)/(5*(n-2)) := by field_simp [h2.ne'] <;> ring
    rw [ha,hb,div_div_eq_mul_div,div_div_eq_mul_div]
    have hd1 : (-10+n*7) ≠ 0 := by linarith
    have hd2 : (-14+n*9) ≠ 0 := by linarith
    have hd3 : (140-n*188+n^2*63) ≠ 0 := by nlinarith [mul_pos h1 h3]
    have hd4 : (840-n*1128+n^2*378) ≠ 0 := by nlinarith [mul_pos h1 h3]
    ring_nf
    field_simp [hd1,hd2,hd3,hd4]
    <;> ring
  rw [h]
  apply neg_neg_of_pos
  apply div_pos
  · apply mul_pos (mul_pos (by linarith) (by linarith))
    nlinarith [sq_nonneg (n-3)]
  · positivity

theorem residual_strictAnti {n : ℝ} (hn : 3 ≤ n) :
    StrictAntiOn (residual n) (Ioo 0 1) := by
  intro x hx y hy hxy
  have h2 : 0 < n-2 := by linarith
  have hn0 : 0 < n := by linarith
  have hn1 : 0 < n-1 := by linarith
  have hN : 0 < N n := by unfold N; positivity
  have h3 := h3_nonneg hn
  have hx1 : 0 < 1-x := by linarith [hx.2]
  have hy1 : 0 < 1-y := by linarith [hy.2]
  have hxA : 0 < 1+x*n/(n-2) := add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (mul_nonneg hx.1.le hn0.le) h2.le)
  have hyA : 0 < 1+y*n/(n-2) := add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (mul_nonneg hy.1.le hn0.le) h2.le)
  have hxB : 0 < 1+2*x*(n-1)/(n-2) := add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (mul_nonneg (mul_nonneg (by norm_num) hx.1.le) hn1.le) h2.le)
  have hyB : 0 < 1+2*y*(n-1)/(n-2) := add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (mul_nonneg (mul_nonneg (by norm_num) hy.1.le) hn1.le) h2.le)
  have hAB : (n-1)/(1+y*n/(n-2)) ≤ (n-1)/(1+x*n/(n-2)) := by
    apply div_le_div_of_nonneg_left hn1.le hxA
    gcongr
  have hBB : (N n-n)/(1+2*y*(n-1)/(n-2)) ≤ (N n-n)/(1+2*x*(n-1)/(n-2)) := by
    apply div_le_div_of_nonneg_left h3 hxB
    gcongr
  have hR : N n*x/(1-x) < N n*y/(1-y) := by
    apply (div_lt_div_iff₀ hx1 hy1).2
    nlinarith [mul_pos hN (sub_pos.mpr hxy)]
  unfold residual
  linarith

theorem root_bounds {n t : ℝ} (hn : 3 ≤ n) (ht0 : 0 < t) (ht1 : t < 1)
    (hr : residual n t = 0) : 1/3 < t ∧ t < 2/5 := by
  have hA := residual_one_third hn
  have hB := residual_two_fifths hn
  have ha : (1/3:ℝ) ∈ Ioo 0 1 := by constructor <;> norm_num
  have hb : (2/5:ℝ) ∈ Ioo 0 1 := by constructor <;> norm_num
  have ht : t ∈ Ioo 0 1 := ⟨ht0,ht1⟩
  constructor
  · by_contra! hn'
    rcases hn'.lt_or_eq with hlt | he
    · have h := residual_strictAnti hn ht ha hlt
      linarith
    · rw [he] at hr
      linarith
  · by_contra! hn'
    rcases hn'.lt_or_eq with hlt | he
    · have h := residual_strictAnti hn hb ht hlt
      linarith
    · rw [← he] at hr
      linarith

theorem residual_continuous {n : ℝ} (hn : 3 ≤ n) :
    ContinuousOn (residual n) (Icc (1/3) (2/5)) := by
  have h2 : 0 < n-2 := by linarith
  have hA : ∀ x ∈ Icc (1/3:ℝ) (2/5), 1+x*n/(n-2) ≠ 0 := by
    intro x hx
    have hx0 : 0 ≤ x := by linarith [hx.1]
    exact (add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (by nlinarith [mul_nonneg hx0 (show 0 ≤ n by linarith)]) h2.le)).ne'
  have hB : ∀ x ∈ Icc (1/3:ℝ) (2/5), 1+2*x*(n-1)/(n-2) ≠ 0 := by
    intro x hx
    have hx0 : 0 ≤ x := by linarith [hx.1]
    exact (add_pos_of_pos_of_nonneg zero_lt_one (div_nonneg (by nlinarith [mul_nonneg hx0 (show 0 ≤ n-1 by linarith)]) h2.le)).ne'
  have hR : ∀ x ∈ Icc (1/3:ℝ) (2/5), 1-x ≠ 0 := by
    intro x hx
    exact (show 0 < 1-x by linarith [hx.2]).ne'
  have hAc : ContinuousOn (fun x : ℝ => (n-1)/(1+x*n/(n-2))) (Icc (1/3) (2/5)) :=
    continuousOn_const.div (by fun_prop) hA
  have hBc : ContinuousOn (fun x : ℝ => (N n-n)/(1+2*x*(n-1)/(n-2))) (Icc (1/3) (2/5)) :=
    continuousOn_const.div (by fun_prop) hB
  have hRc : ContinuousOn (fun x : ℝ => N n*x/(1-x)) (Icc (1/3) (2/5)) :=
    (by fun_prop : ContinuousOn (fun x : ℝ => N n*x) (Icc (1/3) (2/5))).div (by fun_prop) hR
  exact (continuousOn_const.add hAc |>.add hBc).sub hRc

theorem unique_scalar_root {n : ℝ} (hn : 3 ≤ n) :
    ∃! t : ℝ, t ∈ Ioo 0 1 ∧ residual n t=0 := by
  have ha := residual_one_third hn
  have hb := residual_two_fifths hn
  have him : (0:ℝ) ∈ Icc (residual n (2/5)) (residual n (1/3)) := ⟨hb.le,ha.le⟩
  obtain ⟨t,ht,hr⟩ := intermediate_value_Icc' (by norm_num : (1/3:ℝ) ≤ 2/5)
    (residual_continuous hn) him
  have ht' : t ∈ Ioo 0 1 := ⟨by linarith [ht.1],by linarith [ht.2]⟩
  refine ⟨t,⟨ht',hr⟩,?_⟩
  intro u hu
  exact (residual_strictAnti hn).injOn hu.1 ht' (hu.2.trans hr.symm)

theorem unique_scalar_root_interval {n : ℝ} (hn : 3 ≤ n) :
    ∃! t : ℝ, t ∈ Ioo (1/3) (2/5) ∧ residual n t=0 := by
  obtain ⟨t,⟨ht,hr⟩,hu⟩ := unique_scalar_root hn
  refine ⟨t,⟨root_bounds hn ht.1 ht.2 hr,hr⟩,?_⟩
  intro u hu'
  apply hu
  exact ⟨⟨by linarith [hu'.1.1],by linarith [hu'.1.2]⟩,hu'.2⟩

def scalarRoot (n : ℕ) (hn : 3 ≤ n) : ℝ :=
  Classical.choose (ExistsUnique.exists (unique_scalar_root_interval (show (3:ℝ) ≤ n by exact_mod_cast hn)))

theorem scalarRoot_spec (n : ℕ) (hn : 3 ≤ n) :
    scalarRoot n hn ∈ Ioo (1/3) (2/5) ∧ residual n (scalarRoot n hn)=0 :=
  Classical.choose_spec (ExistsUnique.exists (unique_scalar_root_interval (show (3:ℝ) ≤ n by exact_mod_cast hn)))

theorem scalar_equation_iff (n : ℝ) (hn : 3 ≤ n) (t : ℝ) :
    residual n t=0 ↔
      1+(n-1)/(1+t*(2*(n-1)/(n-2)-1)) +
      (N n-n)/(1+t*((3*n-4)/(n-2)-1)) = N n*t/(1-t) := by
  have hn' : n-2 ≠ 0 := by linarith
  have ha : 2*(n-1)/(n-2)-1=n/(n-2) := by field_simp [hn']; ring
  have hb : (3*n-4)/(n-2)-1=2*(n-1)/(n-2) := by field_simp [hn']; ring
  rw [ha,hb]
  unfold residual
  rw [sub_eq_zero]
  simp only [mul_div_assoc, mul_assoc]
  rw [mul_left_comm (2:ℝ) t]

theorem root_reducedGauge_optimum (n : ℕ) (hn : 3 ≤ n) (d : MetricInflation.MetricBox n) :
    let t := scalarRoot n hn
    MetricInflation.reducedGauge t d ≤
      ((n:ℝ)*((n:ℝ)-1)/2*(1-t)^2+(3*t-1)*MetricInflation.balancedMass n/2)/(t*(1-t)) ∧
    (MetricInflation.reducedGauge t d =
      ((n:ℝ)*((n:ℝ)-1)/2*(1-t)^2+(3*t-1)*MetricInflation.balancedMass n/2)/(t*(1-t)) ↔
        ∃ a : Fin n → Bool, d.d=(MetricInflation.cut a).d ∧
          (((MetricInflation.trueSet a).card=n/2 ∧ (MetricInflation.falseSet a).card=n-n/2) ∨
           ((MetricInflation.falseSet a).card=n/2 ∧ (MetricInflation.trueSet a).card=n-n/2))) := by
  exact MetricInflation.reducedGauge_exact_value n hn _ (scalarRoot_spec n hn).1.1 (scalarRoot_spec n hn).1.2.le d

theorem root_reducedGauge_attained (n : ℕ) (hn : 3 ≤ n) :
    ∃ d : MetricInflation.MetricBox n,
      let t := scalarRoot n hn
      MetricInflation.reducedGauge t d =
      ((n:ℝ)*((n:ℝ)-1)/2*(1-t)^2+(3*t-1)*MetricInflation.balancedMass n/2)/(t*(1-t)) := by
  obtain ⟨a,ha,hb⟩ := MetricInflation.balanced_exists n
  exact ⟨MetricInflation.cut a, (root_reducedGauge_optimum n hn _).2.2 ⟨a,rfl,Or.inl ⟨ha,hb⟩⟩⟩

end
end MetricScalar

#print axioms MetricScalar.N
#print axioms MetricScalar.residual
#print axioms MetricScalar.h3_nonneg
#print axioms MetricScalar.residual_one_third
#print axioms MetricScalar.residual_two_fifths
#print axioms MetricScalar.residual_strictAnti
#print axioms MetricScalar.root_bounds
#print axioms MetricScalar.residual_continuous
#print axioms MetricScalar.unique_scalar_root
#print axioms MetricScalar.unique_scalar_root_interval
#print axioms MetricScalar.scalarRoot
#print axioms MetricScalar.scalarRoot_spec
#print axioms MetricScalar.scalar_equation_iff
#print axioms MetricScalar.root_reducedGauge_optimum
#print axioms MetricScalar.root_reducedGauge_attained
