import Mathlib.Tactic

open Finset
namespace ThirdMoment

def act (c d e f : ℝ) (k : ℕ) : ℝ :=
  if k=1 then 1 else if k=2 then c else if k=3 then d else if k=4 then e else if k=5 then f else 0

def deriv (a : ℕ → ℝ) (k : ℕ) : ℝ := (k+1:ℕ)*a (k+1)

def conv (a b : ℕ → ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ range (k+1), a i*b (k-i)

theorem activation_square (c d e f : ℝ) :
    conv (act c d e f) (act c d e f) 2=1 ∧
    conv (act c d e f) (act c d e f) 4=c^2+2*d ∧
    conv (act c d e f) (act c d e f) 6=d^2+2*c*e+2*f := by
  norm_num [conv,act,sum_range_succ]
  constructor <;> ring

theorem activation_derivative_square (c d e f : ℝ) :
    conv (deriv (act c d e f)) (deriv (act c d e f)) 0=1 ∧
    conv (deriv (act c d e f)) (deriv (act c d e f)) 2=4*c^2+6*d ∧
    conv (deriv (act c d e f)) (deriv (act c d e f)) 4=9*d^2+16*c*e+10*f := by
  norm_num [conv,deriv,act,sum_range_succ]
  constructor <;> ring

def gaussianMoment (k : ℕ) : ℝ :=
  if k=0 then 1 else if k=2 then 1 else if k=4 then 3 else if k=6 then 15 else 0

def gaussianFunctional (a : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ range (n+1), a k*gaussianMoment k

def oddH (T j : ℝ) (k : ℕ) : ℝ :=
  if k=1 then 2*T else if k=3 then j else 0

theorem oddH_mean_zero (T j : ℝ) :
    gaussianFunctional (oddH T j) 3=0 := by
  norm_num [gaussianFunctional,gaussianMoment,oddH,sum_range_succ]

theorem oddH_covariance_zero (T j : ℝ) :
    gaussianFunctional (conv (oddH T j) (fun k => if k=2 then 1 else if k=0 then -1 else 0)) 5=0 := by
  norm_num [gaussianFunctional,gaussianMoment,oddH,conv,sum_range_succ]

theorem oddH_variance (T j : ℝ) :
    gaussianFunctional (conv (oddH T j) (oddH T j)) 6 = 4*T^2+12*T*j+15*j^2 := by
  norm_num [gaussianFunctional,gaussianMoment,oddH,conv,sum_range_succ]
  ring

theorem gaussian_correction (c T j : ℝ) :
    c^2/2*gaussianFunctional (conv (oddH T j) (oddH T j)) 6-4*c^2*T^2 =
    c^2*(-2*T^2+6*T*j+15/2*j^2) := by
  rw [oddH_variance]
  ring

theorem gaussian_correction_at_optimum (c j : ℝ) :
    c^2*(-2*j^2+6*j*j+15/2*j^2)=23/2*c^2*j^2 := by ring

def xseries (j k a : ℝ) (n : ℕ) : ℝ :=
  if n=1 then j else if n=2 then 2*k+a else 0

noncomputable def psiSeries (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  1/4*conv x x n-1/3*conv (conv x x) x n

theorem psi_cubic_difference (j k d₂ r₂ : ℝ) :
    psiSeries (xseries j k d₂) 3-psiSeries (xseries (-j) k r₂) 3 =
    2*j*k+j*(d₂+r₂)/2-2*j^3/3 := by
  norm_num [psiSeries,xseries,conv,sum_range_succ]
  ring

theorem critical_first_order (c d : ℝ) (h : -12*d-7*c^2=0) :
    3*(c^2+2*d)=-(c^2/2) ∧ 4*c^2+6*d=c^2/2 := by
  constructor <;> linarith

theorem critical_third_coefficient (c d e f : ℝ) (h : -12*d-7*c^2=0) :
    (c^2/2)*(3*(9*d^2+16*c*e+10*f)+15*(d^2+2*c*e+2*f))/2 -
      2*(c^2/2)^3/3 + 23/2*c^2*(c^2/2)^2 =
      611/96*c^6+39/2*c^3*e+15*c^2*f := by
  have hd : d=-(7*c^2)/12 := by linarith
  rw [hd]
  ring

def profile (j L x : ℝ) : ℝ := 2*j*x+L*x^3

theorem cubic_maximizer (j L : ℝ) (hj : 0 < j) (hL : L < 0) :
    let m := Real.sqrt (2*j/(-3*L))
    0 < m ∧ profile j L m=4*j/3*m ∧
      ∀ x ≥ 0, profile j L x ≤ profile j L m ∧
        (profile j L x=profile j L m ↔ x=m) := by
  dsimp
  let m := Real.sqrt (2*j/(-3*L))
  have hl : 0 < -L := neg_pos.mpr hL
  have hpos : 0 < 2*j/(-3*L) := div_pos (by positivity) (by linarith)
  have hm : 0 < m := Real.sqrt_pos.mpr hpos
  have hm2 : m^2=2*j/(-3*L) := Real.sq_sqrt hpos.le
  have hm3 : (-3*L)*m^2=2*j := by rw [hm2]; field_simp [ne_of_lt hL]
  change 0 < m ∧ profile j L m=4*j/3*m ∧ _
  refine ⟨hm, ?_, ?_⟩
  · unfold profile
    nlinarith [congrArg (fun t:ℝ => t*m) hm3]
  · intro x hx
    have he : profile j L m-profile j L x=(-L)*(x-m)^2*(x+2*m) := by
      unfold profile
      nlinarith [congrArg (fun t:ℝ => t*m) hm3,congrArg (fun t:ℝ => t*x) hm3]
    have hnon : 0 ≤ (-L)*(x-m)^2*(x+2*m) := by positivity
    refine ⟨by linarith,?_⟩
    constructor
    · intro hh
      have hz : (-L)*(x-m)^2*(x+2*m)=0 := by linarith
      have hnn : 0 < x+2*m := by linarith
      have hsq : (x-m)^2=0 := by
        rcases mul_eq_zero.mp hz with h|h
        · rcases mul_eq_zero.mp h with h'|h'
          · linarith
          · exact h'
        · linarith
      nlinarith
    · intro hh; rw [hh]

theorem cubic_sign (j L x : ℝ) (hj : 0 < j) (hL : L < 0) (hx : 0 < x) :
    let c := Real.sqrt (2*j/(-L))
    (0 < profile j L x ↔ x<c) ∧ (profile j L x < 0 ↔ c<x) := by
  dsimp
  let c := Real.sqrt (2*j/(-L))
  have hl : 0 < -L := neg_pos.mpr hL
  have hc0 : 0 < 2*j/(-L) := div_pos (by positivity) hl
  have hc : 0 < c := Real.sqrt_pos.mpr hc0
  have hc2 : c^2=2*j/(-L) := Real.sq_sqrt hc0.le
  have he : (-L)*c^2=2*j := by rw [hc2]; field_simp [ne_of_lt hL]
  have hf : profile j L x=(-L)*x*(c-x)*(c+x) := by
    unfold profile
    nlinarith [congrArg (fun t:ℝ => t*x) he]
  have hp : 0 < (-L)*x*(c+x) := by positivity
  have hf' : profile j L x=((-L)*x*(c+x))*(c-x) := by rw [hf]; ring
  rw [hf']
  constructor
  · rw [mul_pos_iff_of_pos_left hp,sub_pos]
  · constructor
    · intro h
      by_contra h'
      have hn : 0 ≤ c-x := sub_nonneg.mpr (le_of_not_gt h')
      linarith [mul_nonneg hp.le hn]
    · intro h
      exact mul_neg_of_pos_of_neg hp (sub_neg.mpr h)

theorem fallback_subcritical (η j v : ℝ) (hη : 0 < η) (hj : 0 ≤ j) (hv : 0 ≤ v) :
    (max 0 (-η+j*v/2))^2-(-η-j*v/2)^2 ≤ -η^2 := by
  by_cases h : -η+j*v/2 ≤ 0
  · rw [max_eq_left h]
    nlinarith [mul_nonneg hj hv]
  · rw [max_eq_right (le_of_not_ge h)]
    have h1 : 2*η ≤ j*v := by linarith
    nlinarith [mul_le_mul_of_nonneg_left h1 hη.le]

end ThirdMoment
#print axioms ThirdMoment.activation_square
#print axioms ThirdMoment.activation_derivative_square
#print axioms ThirdMoment.oddH_mean_zero
#print axioms ThirdMoment.oddH_covariance_zero
#print axioms ThirdMoment.oddH_variance
#print axioms ThirdMoment.gaussian_correction
#print axioms ThirdMoment.gaussian_correction_at_optimum
#print axioms ThirdMoment.psi_cubic_difference
#print axioms ThirdMoment.critical_first_order
#print axioms ThirdMoment.critical_third_coefficient
#print axioms ThirdMoment.cubic_maximizer
#print axioms ThirdMoment.cubic_sign
#print axioms ThirdMoment.fallback_subcritical
