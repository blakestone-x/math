import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace VertexMonotonicityScalar

def S (d : Nat) (x : ℝ) : ℝ := ∑ i ∈ Finset.range d, x^i
def N (d : Nat) (x : ℝ) : ℝ := ∑ i ∈ Finset.range d, (i:ℝ)*x^i
noncomputable def psi (d : Nat) (x : ℝ) : ℝ := N d x / S d x

theorem S_pos (d : Nat) (hd : 0 < d) (x : ℝ) (hx : 0 ≤ x) : 0 < S d x := by
  unfold S
  have h : (1:ℝ) ≤ ∑ i ∈ Finset.range d, x^i := by
    simpa using (Finset.single_le_sum (f := fun i : Nat => x^i)
      (fun i _ => pow_nonneg hx i) (Finset.mem_range.mpr hd))
  linarith

theorem N_le (d : Nat) (x : ℝ) (hx : 0 ≤ x) : N d x ≤ (d:ℝ)*S d x := by
  unfold N S
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast (Finset.mem_range.mp hi).le) (pow_nonneg hx i)

theorem psi_succ (d : Nat) (hd : 0 < d) (x : ℝ) (hx : 0 ≤ x) :
    psi d x ≤ psi (d+1) x := by
  unfold psi
  apply (div_le_div_iff₀ (S_pos d hd x hx) (S_pos (d+1) (by omega) x hx)).mpr
  unfold N S
  rw [Finset.sum_range_succ (f := fun i => (i:ℝ)*x^i), Finset.sum_range_succ (f := fun i => x^i)]
  have h := mul_le_mul_of_nonneg_right (N_le d x hx) (pow_nonneg hx d)
  unfold N S at h
  nlinarith

theorem psi_dim_mono (d D : Nat) (hd : 0 < d) (hD : d ≤ D)
    (x : ℝ) (hx : 0 ≤ x) : psi d x ≤ psi D x := by
  induction D, hD using Nat.le_induction with
  | base => exact le_rfl
  | succ D hD ih => exact ih.trans (psi_succ D (by omega) x hx)

theorem weighted_term (i j : Nat) (x y : ℝ) (hy : 0 ≤ y) (hxy : y ≤ x) :
    0 ≤ ((i:ℝ)-(j:ℝ))*(x^i*y^j - y^i*x^j) := by
  have hx : 0≤x := hy.trans hxy
  by_cases hij : j ≤ i
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hij
    have hpow : y^k ≤ x^k := pow_le_pow_left₀ hy hxy k
    have hmul := mul_le_mul_of_nonneg_left hpow (mul_nonneg (pow_nonneg hx j) (pow_nonneg hy j))
    rw [pow_add, pow_add]
    apply mul_nonneg
    · push_cast; linarith [show (0:ℝ) ≤ k by positivity]
    · nlinarith
  · have hji : i ≤ j := by omega
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hji
    have hpow : y^k ≤ x^k := pow_le_pow_left₀ hy hxy k
    have hmul := mul_le_mul_of_nonneg_left hpow (mul_nonneg (pow_nonneg hx i) (pow_nonneg hy i))
    rw [pow_add, pow_add]
    apply mul_nonneg_of_nonpos_of_nonpos
    · push_cast; linarith [show (0:ℝ) ≤ k by positivity]
    · nlinarith

theorem sum_cross (d : Nat) (x y : ℝ) :
    (∑ i ∈ Finset.range d, ∑ j ∈ Finset.range d, (i:ℝ)*x^i*y^j) = N d x * S d y := by
  unfold N S
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]

theorem sum_cross₂ (d : Nat) (x y : ℝ) :
    (∑ i ∈ Finset.range d, ∑ j ∈ Finset.range d, (j:ℝ)*x^i*y^j) = N d y * S d x := by
  rw [Finset.sum_comm]
  convert sum_cross d y x using 1
  apply Finset.sum_congr rfl
  intro j hj
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem psi_x_mono (d : Nat) (hd : 0 < d) (x y : ℝ) (hy : 0≤y) (hxy : y≤x) :
    psi d y ≤ psi d x := by
  unfold psi
  apply (div_le_div_iff₀ (S_pos d hd y hy) (S_pos d hd x (hy.trans hxy))).mpr
  have hh : 0 ≤ ∑ i ∈ Finset.range d, ∑ j ∈ Finset.range d,
      ((i:ℝ)-(j:ℝ))*(x^i*y^j-y^i*x^j) :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => weighted_term i j x y hy hxy
  have hEq : (∑ i ∈ Finset.range d, ∑ j ∈ Finset.range d,
      ((i:ℝ)-(j:ℝ))*(x^i*y^j-y^i*x^j)) =
       2*(N d x*S d y-N d y*S d x) := by
    calc
      _ = ∑ i ∈ Finset.range d, ∑ j ∈ Finset.range d,
        ((i:ℝ)*x^i*y^j-(j:ℝ)*x^i*y^j-(i:ℝ)*y^i*x^j+(j:ℝ)*y^i*x^j) := by
        apply Finset.sum_congr rfl
        intro i hi
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = _ := by
        simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, sum_cross, sum_cross₂]
        ring
  rw [hEq] at hh
  linarith


theorem threshold_transfer (d : Nat) (a x : ℝ)
    (ha : 0≤a) (ha1 : a≤1) (hx : 0≤x)
    (hb : (1-a^d)^d > 1/2) (h : (1-x^d)^d ≤ 1/2) : a < x := by
  by_contra hc
  push Not at hc
  have hxa := pow_le_pow_left₀ hx hc d
  have hapow : a^d ≤ 1 := by simpa using pow_le_pow_left₀ ha ha1 d
  have hh := pow_le_pow_left₀ (show 0 ≤ 1-a^d by linarith)
    (show 1-a^d ≤ 1-x^d by linarith) d
  linarith

theorem tail_power_bound (d : Nat) (hd : 10 ≤ d) :
    (d:ℝ)*(73/100:ℝ)^d < 1/2 := by
  induction d, hd using Nat.le_induction with
  | base => norm_num
  | succ d hd ih =>
    have hcast : (10:ℝ) ≤ d := by exact_mod_cast hd
    have hcoef : ((d:ℝ)+1)*(73/100) ≤ d := by linarith
    rw [Nat.cast_succ, pow_succ]
    calc
      _ = ((d:ℝ)+1)*(73/100)*(73/100:ℝ)^d := by ring
      _ ≤ (d:ℝ)*(73/100:ℝ)^d := mul_le_mul_of_nonneg_right hcoef (by positivity)
      _ < 1/2 := ih

theorem threshold_tail (d : Nat) (hd : 8 ≤ d) :
    (1-(73/100:ℝ)^d)^d > 1/2 := by
  by_cases hd10 : d < 10
  · interval_cases d <;> norm_num
  · have hp := tail_power_bound d (by omega)
    have hpow : (73/100:ℝ)^d ≤ 1 := by
      simpa using pow_le_pow_left₀ (by norm_num : 0≤(73/100:ℝ)) (by norm_num : (73/100:ℝ)≤1) d
    have hh := one_add_mul_le_pow (show (-2:ℝ) ≤ -(73/100:ℝ)^d by linarith) d
    change 1 + (d:ℝ)*(-(73/100:ℝ)^d) ≤ (1 + -(73/100:ℝ)^d)^d at hh
    rw [← sub_eq_add_neg] at hh
    linarith

theorem scalar4 (x : ℝ) (hx : 0≤x) (hz : (1-x^4)^4 ≤ 1/2) :
    (3:ℝ)/6*(2-(1-x^4)^4) ≤ psi 4 x := by
  by_cases hsmall : 1-x^4 ≤ 4/5
  · have hx' : (2/3:ℝ) < x := by
      by_contra hc
      push Not at hc
      have hh := pow_le_pow_left₀ hx hc 4
      norm_num at hh
      linarith
    have hp := psi_x_mono 4 (by decide) x (2/3) (by norm_num) hx'.le
    have cert : (1:ℝ)<psi 4 (2/3) := by
      norm_num [psi, N, S, Finset.sum_range_succ]
    have hb : 0≤(1-x^4)^4 := by positivity
    linarith
  · have hx' : (63/100:ℝ) < x :=
      threshold_transfer 4 _ x (by norm_num) (by norm_num) hx (by norm_num) hz
    have hp := psi_x_mono 4 (by decide) x (63/100) (by norm_num) hx'.le
    have cert : (9/10:ℝ)<psi 4 (63/100) := by
      norm_num [psi, N, S, Finset.sum_range_succ]
    have hh := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤4/5) (show (4/5:ℝ)≤1-x^4 by linarith) 4
    norm_num at hh
    linarith

theorem scalar5 (x : ℝ) (hx : 0≤x) (hx1 : x≤1) (hz : (1-x^5)^5 ≤ 1/2) :
    (4:ℝ)/7*(2-(1-x^5)^5) ≤ psi 5 x := by
  have hx' : (66/100:ℝ) < x :=
    threshold_transfer 5 _ x (by norm_num) (by norm_num) hx (by norm_num) hz
  have hp := psi_x_mono 5 (by decide) x (66/100) (by norm_num) hx'.le
  have cert : (8/7:ℝ)<psi 5 (66/100) := by
    norm_num [psi, N, S, Finset.sum_range_succ]
  have hh : x^5 ≤ 1 := by simpa using pow_le_pow_left₀ hx hx1 5
  have hb : 0≤(1-x^5)^5 := pow_nonneg (by linarith) _
  linarith


theorem scalar6 (x : ℝ) (hx : 0≤x) (hx1 : x≤1) (hz : (1-x^6)^6 ≤ 1/2) :
    (5:ℝ)/8*(2-(1-x^6)^6) ≤ psi 6 x := by
  have hx' : (69/100:ℝ) < x :=
    threshold_transfer 6 _ x (by norm_num) (by norm_num) hx (by norm_num) hz
  have hp := psi_x_mono 6 (by decide) x (69/100) (by norm_num) hx'.le
  have cert : (10/8:ℝ)<psi 6 (69/100) := by
    norm_num [psi, N, S, Finset.sum_range_succ]
  have hh : x^6 ≤ 1 := by simpa using pow_le_pow_left₀ hx hx1 6
  have hb : 0≤(1-x^6)^6 := pow_nonneg (by linarith) _
  linarith

theorem scalar7 (x : ℝ) (hx : 0≤x) (hx1 : x≤1) (hz : (1-x^7)^7 ≤ 1/2) :
    (6:ℝ)/9*(2-(1-x^7)^7) ≤ psi 7 x := by
  have hx' : (71/100:ℝ) < x :=
    threshold_transfer 7 _ x (by norm_num) (by norm_num) hx (by norm_num) hz
  have hp := psi_x_mono 7 (by decide) x (71/100) (by norm_num) hx'.le
  have cert : (12/9:ℝ)<psi 7 (71/100) := by
    norm_num [psi, N, S, Finset.sum_range_succ]
  have hh : x^7 ≤ 1 := by simpa using pow_le_pow_left₀ hx hx1 7
  have hb : 0≤(1-x^7)^7 := pow_nonneg (by linarith) _
  linarith

theorem scalar_tail (d : Nat) (hd : 8≤d) (x : ℝ) (hx : 0≤x) (hx1 : x≤1)
    (hz : (1-x^d)^d ≤ 1/2) :
    ((d:ℝ)-1)/((d:ℝ)+2)*(2-(1-x^d)^d) ≤ psi d x := by
  have hx' : (73/100:ℝ) < x :=
    threshold_transfer d _ x (by norm_num) (by norm_num) hx (threshold_tail d hd) hz
  have hp := psi_x_mono 8 (by decide) x (73/100) (by norm_num) hx'.le
  have hdpsi := psi_dim_mono 8 d (by decide) hd x hx
  have cert : (2:ℝ)<psi 8 (73/100) := by
    norm_num [psi, N, S, Finset.sum_range_succ]
  have hh : x^d ≤ 1 := by simpa using pow_le_pow_left₀ hx hx1 d
  have hb : 0≤(1-x^d)^d := pow_nonneg (by linarith) _
  have hd' : (8:ℝ) ≤ d := by exact_mod_cast hd
  have hcoef : 0 ≤ ((d:ℝ)-1)/((d:ℝ)+2) := div_nonneg (by linarith) (by positivity)
  have hcoef' : ((d:ℝ)-1)/((d:ℝ)+2) ≤ 1 := by
    apply (div_le_iff₀ (by positivity : (0:ℝ)<(d:ℝ)+2)).mpr
    linarith
  have hl := mul_le_mul_of_nonneg_left (show 2-(1-x^d)^d ≤ 2 by linarith) hcoef
  linarith

theorem all_dimension_scalar (d : Nat) (hd : 4≤d) (x : ℝ)
    (hx : 0≤x) (hx1:x≤1) (hz : (1-x^d)^d ≤ 1/2) :
    ((d:ℝ)-1)/((d:ℝ)+2)*(2-(1-x^d)^d) ≤ psi d x := by
  by_cases htail : 8≤d
  · exact scalar_tail d htail x hx hx1 hz
  · interval_cases d
    · convert scalar4 x hx hz using 1
      norm_num
    · convert scalar5 x hx hx1 hz using 1
      norm_num
    · convert scalar6 x hx hx1 hz using 1
      norm_num
    · convert scalar7 x hx hx1 hz using 1
      norm_num


theorem geom_identity (d : Nat) (x : ℝ) : (1-x)*S d x = 1-x^d := by
  induction d with
  | zero => simp [S]
  | succ d ih =>
    unfold S at *
    rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
    ring

theorem weighted_identity (d : Nat) (x : ℝ) :
    (1-x)*N d x = x*S d x-(d:ℝ)*x^d := by
  induction d with
  | zero => simp [S,N]
  | succ d ih =>
    unfold N S at *
    rw [Finset.sum_range_succ (f := fun i => (i:ℝ)*x^i), mul_add, ih,
      Finset.sum_range_succ (f := fun i => x^i), Nat.cast_succ, pow_succ]
    ring

theorem psi_identity (d : Nat) (hd : 0<d) (x : ℝ) (hx : 0≤x) (hx1 : x<1) :
    psi d x = x/(1-x)-(d:ℝ)*x^d/(1-x^d) := by
  have hS := S_pos d hd x hx
  have hX : 0<1-x := by linarith
  have hG := geom_identity d x
  have hN := weighted_identity d x
  have hP : 0<1-x^d := by rw [← hG]; positivity
  unfold psi
  field_simp [hS.ne',hX.ne',hP.ne']
  rw [← hG]
  nlinarith [congrArg (fun a : ℝ => a*S d x) hN]

theorem geometric_sum_lower (d : Nat) (q : ℝ) (hq : 0≤q) (hq1 : q≤1) :
    (d:ℝ)*q^d ≤ S d q := by
  have h : ∀ i : Nat, i≤d → q^d ≤ q^i := by
    intro i hi
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [pow_add]
    have hpow : q^k ≤ 1 := by simpa using pow_le_pow_left₀ hq hq1 k
    simpa only [mul_one] using mul_le_mul_of_nonneg_left hpow (pow_nonneg hq i)
  unfold S
  have hh := Finset.sum_le_sum (s := Finset.range d) (fun i hi => h i (Finset.mem_range.mp hi).le)
  simpa [Finset.sum_const, nsmul_eq_mul] using hh

theorem tangent_power (d : Nat) (q : ℝ) (hq : 0≤q) (hq1 : q≤1) :
    (d:ℝ)*q^(d+1) ≥ ((d:ℝ)+1)*q^d-1 := by
  have h := mul_le_mul_of_nonneg_left (geometric_sum_lower d q hq hq1) (show 0≤1-q by linarith)
  rw [geom_identity] at h
  rw [pow_succ]
  nlinarith

/-- Full scalar contradiction from the cone inequality and the strict
cap-subsolution inequality (before the final dimension comparison). -/
theorem cap_scalar_contradiction (d : Nat) (hd : 4≤d)
    (x eta p q : ℝ) (hx : 0<x) (hx1 : x<1) (he : 0<eta)
    (_hp : 0<p) (hp1 : p<1) (hhalf : p^d≤1/2)
    (hq : 0<q) (hq1 : q≤1) (hpq : q^d=1-p^d)
    (hcone : (d:ℝ)*(1-p)*eta ≤ p*x)
    (hsub : 2+(x/q^d)*(1/(1-x)-1/eta) <
      (d:ℝ)+1-(d:ℝ)*((d:ℝ)-1)*q/((d:ℝ)+2)) :
    eta < (1-x^d)/((d:ℝ)*x^(d-1)) := by
  by_contra hneg
  push Not at hneg
  have hd' : (0:ℝ)<d := by positivity
  have hd4 : (4:ℝ)≤d := by exact_mod_cast hd
  have hxd : 0<x^d := pow_pos hx _
  have hpow : x^d < 1 := by
    simpa using pow_lt_pow_left₀ hx1 hx.le (show d≠0 by omega)
  have hzp : 0<1-x^d := by linarith
  have hxp : 0<x^(d-1) := pow_pos hx _
  have hxd_eq : x^(d-1)*x = x^d := by
    rw [← pow_succ]
    congr 1
    omega
  have hh₁ : 1-x^d ≤ eta*((d:ℝ)*x^(d-1)) :=
    (div_le_iff₀ (mul_pos hd' hxp)).mp hneg
  have hh₂ := mul_le_mul_of_nonneg_right hh₁ (show 0≤1-p by linarith)
  have hh₃ := mul_le_mul_of_nonneg_right hcone hxp.le
  have hz : 1-x^d ≤ p := by
    have heq₁ : eta*((d:ℝ)*x^(d-1))*(1-p) = ((d:ℝ)*(1-p)*eta)*x^(d-1) := by ring
    have heq₂ : p*x*x^(d-1) = p*x^d := by rw [← hxd_eq]; ring
    rw [heq₁] at hh₂
    rw [heq₂] at hh₃
    have H := hh₂.trans hh₃
    nlinarith
  have hzpow : (1-x^d)^d ≤ p^d := pow_le_pow_left₀ hzp.le hz _
  have hqpow : 0<q^d := pow_pos hq _
  have hZ : 1/eta ≤ ((d:ℝ)*x^(d-1))/(1-x^d) := by
    apply (div_le_div_iff₀ he hzp).mpr
    nlinarith
  have hpsi := psi_identity d (by omega) x hx.le hx1
  have hL : psi d x ≤ x*(1/(1-x)-1/eta) := by
    rw [hpsi]
    have hh := mul_le_mul_of_nonneg_left hZ hx.le
    have heq : x*(((d:ℝ)*x^(d-1))/(1-x^d)) = (d:ℝ)*x^d/(1-x^d) := by
      rw [← hxd_eq]
      ring
    rw [heq] at hh
    calc
      _ ≤ x/(1-x)-x*(1/eta) := sub_le_sub_left hh _
      _ = _ := by ring
  have hsub' : x*(1/(1-x)-1/eta) <
      ((d:ℝ)-1)*q^d-((d:ℝ)*((d:ℝ)-1)/((d:ℝ)+2))*q^(d+1) := by
    have h := mul_lt_mul_of_pos_right hsub hqpow
    rw [pow_succ]
    field_simp [hqpow.ne', show (d:ℝ)+2≠0 by positivity] at h ⊢
    nlinarith
  have htan := tangent_power d q hq.le hq1
  have hcoef : 0≤((d:ℝ)-1)/((d:ℝ)+2) := div_nonneg (by linarith) (by positivity)
  have ht := mul_le_mul_of_nonneg_left htan hcoef
  have hright : ((d:ℝ)-1)*q^d-((d:ℝ)*((d:ℝ)-1)/((d:ℝ)+2))*q^(d+1) ≤
      ((d:ℝ)-1)/((d:ℝ)+2)*(1+q^d) := by
    field_simp [show (d:ℝ)+2≠0 by positivity] at ht ⊢
    nlinarith
  have hr := mul_le_mul_of_nonneg_left (show 1+q^d ≤ 2-(1-x^d)^d by rw [hpq]; linarith) hcoef
  have hlast := all_dimension_scalar d hd x hx.le hx1.le (hzpow.trans hhalf)
  exact (not_lt_of_ge hlast) (hL.trans_lt (hsub'.trans_le (hright.trans hr)))


theorem positive_tangent_gap (d : Nat) (hd : 2≤d) (w t : ℝ)
    (hw : 0<w) (ht : 0<t) :
    w^d+(d:ℝ)*w^(d-1)*t < (w+t)^d := by
  induction d, hd using Nat.le_induction with
  | base =>
    norm_num
    nlinarith [sq_pos_of_pos ht]
  | succ d hd ih =>
    have hdpos : 0 < (d:ℝ) := by positivity
    have hpow : 0 < w^(d-1) := pow_pos hw _
    have hh := mul_lt_mul_of_pos_right ih (show 0<w+t by linarith)
    have hwp : w^(d-1)*w = w^d := by
      rw [← pow_succ]
      congr 1
      omega
    have heq : (w^d+(d:ℝ)*w^(d-1)*t)*(w+t) =
      w^(d+1)+((d:ℝ)+1)*w^d*t+(d:ℝ)*w^(d-1)*t^2 := by
      rw [pow_succ, ← hwp]
      ring
    rw [heq, pow_succ w d] at hh
    rw [pow_succ w d, pow_succ (w+t) d]
    have hpos : 0 < (d:ℝ)*w^(d-1)*t^2 := by positivity
    have hdd : d+1-1=d := by omega
    rw [Nat.cast_succ,hdd]
    nlinarith

def vertexKernel (d K : Nat) (w : ℝ) : ℝ :=
  w^K*((1-w)^d-w^d-(d:ℝ)*w^(d-1)*(1-2*w))

theorem vertexKernel_positive (d K : Nat) (hd : 2≤d) (w : ℝ)
    (hw : 0<w) (hw1 : w<1/2) :
    0 < vertexKernel d K w := by
  have h := positive_tangent_gap d hd w (1-2*w) hw (by linarith)
  have hh : w+(1-2*w) = 1-w := by ring
  rw [hh] at h
  unfold vertexKernel
  apply mul_pos (pow_pos hw _)
  linarith


theorem vertexKernel_integral_positive (d K : Nat) (hd : 2≤d) :
    0 < ∫ w : ℝ in (0:ℝ)..(1/2:ℝ), vertexKernel d K w := by
  apply intervalIntegral.intervalIntegral_pos_of_pos_on
  · have h : Continuous (vertexKernel d K) := by
      unfold vertexKernel
      fun_prop
    exact h.intervalIntegrable _ _
  · intro w hw
    exact vertexKernel_positive d K hd w hw.1 hw.2
  · norm_num

end VertexMonotonicityScalar

#print axioms VertexMonotonicityScalar.S_pos
#print axioms VertexMonotonicityScalar.N_le
#print axioms VertexMonotonicityScalar.psi_succ
#print axioms VertexMonotonicityScalar.psi_dim_mono
#print axioms VertexMonotonicityScalar.weighted_term
#print axioms VertexMonotonicityScalar.sum_cross
#print axioms VertexMonotonicityScalar.sum_cross₂
#print axioms VertexMonotonicityScalar.psi_x_mono
#print axioms VertexMonotonicityScalar.threshold_transfer
#print axioms VertexMonotonicityScalar.tail_power_bound
#print axioms VertexMonotonicityScalar.threshold_tail
#print axioms VertexMonotonicityScalar.scalar4
#print axioms VertexMonotonicityScalar.scalar5
#print axioms VertexMonotonicityScalar.scalar6
#print axioms VertexMonotonicityScalar.scalar7
#print axioms VertexMonotonicityScalar.scalar_tail
#print axioms VertexMonotonicityScalar.all_dimension_scalar
#print axioms VertexMonotonicityScalar.geom_identity
#print axioms VertexMonotonicityScalar.weighted_identity
#print axioms VertexMonotonicityScalar.psi_identity
#print axioms VertexMonotonicityScalar.geometric_sum_lower
#print axioms VertexMonotonicityScalar.tangent_power
#print axioms VertexMonotonicityScalar.cap_scalar_contradiction
#print axioms VertexMonotonicityScalar.positive_tangent_gap
#print axioms VertexMonotonicityScalar.vertexKernel_positive
#print axioms VertexMonotonicityScalar.vertexKernel_integral_positive
