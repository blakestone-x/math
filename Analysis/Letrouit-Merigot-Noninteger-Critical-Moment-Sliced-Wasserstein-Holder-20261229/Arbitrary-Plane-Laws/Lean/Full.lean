import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.Normed.Module.Basic

namespace PlaneLaw
noncomputable section
open Classical
open scoped BigOperators

theorem weighted_log_bound {r p : ℝ} (hr : 0 < r) (hr1 : r ≤ 1) (hp : 0 < p) :
    r^p * |Real.log r| ≤ 1/(Real.exp 1*p) := by
  have hl := Real.log_nonpos hr.le hr1
  rw [abs_of_nonpos hl,Real.rpow_def_of_pos hr]
  have h := Real.mul_exp_neg_le_exp_neg_one (-p*Real.log r)
  rw [show -(-p*Real.log r) = Real.log r*p by ring,Real.exp_neg] at h
  apply (le_div_iff₀ (mul_pos (Real.exp_pos _) hp)).2
  have hh := mul_le_mul_of_nonneg_right h (Real.exp_pos 1).le
  rw [inv_mul_cancel₀ (ne_of_gt (Real.exp_pos 1))] at hh
  nlinarith

theorem log_difference_bound {r R : ℝ} (hr : 0 < r) (h : r ≤ R) :
    r*|Real.log r-Real.log R| ≤ R-r := by
  have hR : 0 < R := hr.trans_le h
  have hl : Real.log r ≤ Real.log R := Real.strictMonoOn_log.monotoneOn hr hR h
  rw [abs_of_nonpos (sub_nonpos.mpr hl)]
  have hp := Real.log_le_sub_one_of_pos (div_pos hR hr)
  rw [Real.log_div hR.ne' hr.ne'] at hp
  have hm := mul_le_mul_of_nonneg_left hp hr.le
  calc
    r * -(Real.log r-Real.log R) = r*(Real.log R-Real.log r) := by ring
    _ ≤ r*(R/r-1) := hm
    _ = R-r := by field_simp

theorem power_difference_bound {r R : ℝ} (hr : 0 ≤ r) (hR : 0 ≤ R) (hle : r ≤ R)
    (n : ℕ) : R^(n+1)-r^(n+1) ≤ ((n+1:ℕ):ℝ)*R^n*(R-r) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hpow : r^(n+1) ≤ R^(n+1) := pow_le_pow_left₀ hr hle _
    have hnon : 0 ≤ R-r := sub_nonneg.mpr hle
    have h1 := mul_le_mul_of_nonneg_right ih hR
    have h2 := mul_le_mul_of_nonneg_right hpow hnon
    push_cast at *
    rw [pow_succ R (n+1),pow_succ r (n+1),pow_succ R n] at *
    nlinarith

theorem normalize_difference {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (y z : E) (hy : y≠0) (h : ‖y‖≤‖z‖) :
    ‖y‖*‖(‖y‖⁻¹ : ℝ) • y - (‖z‖⁻¹ : ℝ) • z‖ ≤ 2*‖y-z‖ := by
  have hr : 0 < ‖y‖ := norm_pos_iff.mpr hy
  have hR : 0 < ‖z‖ := hr.trans_le h
  let a := ‖y‖⁻¹
  let b := ‖z‖⁻¹
  have hd : 0 ≤ a-b := sub_nonneg.mpr (inv_anti₀ hr h)
  have he : a • y - b • z = a • (y-z)+(a-b) • z := by rw [smul_sub,sub_smul]; abel
  change ‖y‖*‖a • y-b • z‖ ≤ _
  rw [he]
  have hn := norm_add_le (a • (y-z)) ((a-b) • z)
  rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hr),abs_of_nonneg hd] at hn
  have hn2 := mul_le_mul_of_nonneg_left hn hr.le
  have eq : ‖y‖*(a*‖y-z‖+(a-b)*‖z‖) = ‖y-z‖+(‖z‖-‖y‖) := by
    dsimp [a,b]
    field_simp
  rw [eq] at hn2
  have hrev := norm_sub_norm_le z y
  rw [norm_sub_rev z y] at hrev
  linarith

def test {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (n : ℕ) (a : E → ℝ) (ψ : ℝ → ℝ) (y : E) : ℝ :=
  if y=0 then 0 else ‖y‖^(n+1)*a ((‖y‖⁻¹ : ℝ) • y)*ψ (Real.log ‖y‖)

theorem test_ordered_lip {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (n : ℕ) (a : E → ℝ) (ψ : ℝ → ℝ) (A L : ℝ)
    (hA : 0 ≤ A) (hL : 0 ≤ L)
    (ha : ∀ x, |a x| ≤ A) (haL : ∀ x z, |a x-a z| ≤ L*‖x-z‖)
    (hψ : ∀ x, |ψ x| ≤ 1) (hψL : ∀ x z, |ψ x-ψ z| ≤ |x-z|)
    (y z : E) (h : ‖y‖≤‖z‖) :
    |test n a ψ y - test n a ψ z| ≤
      (((n+1:ℕ):ℝ)*A+2*L+A)*‖z‖^n*‖y-z‖ := by
  by_cases hy : y=0
  · subst y
    by_cases hz : z=0
    · subst z; simp [test]
    · simp [test,hz,abs_mul]
      have hn : 0 ≤ ‖z‖^(n+1) := by positivity
      have h1 := mul_le_mul_of_nonneg_left (ha ((‖z‖⁻¹ : ℝ) • z)) hn
      have h2 := mul_le_mul_of_nonneg_left (hψ (Real.log ‖z‖))
        (show 0 ≤ ‖z‖^(n+1)*|a ((‖z‖⁻¹ : ℝ) • z)| by positivity)
      have h3 : A ≤ (((n+1:ℕ):ℝ)*A+2*L+A) := by
        have : 0 ≤ ((n+1:ℕ):ℝ)*A := by positivity
        linarith
      have h4 := mul_le_mul_of_nonneg_right h3 (show 0 ≤ ‖z‖^n*‖z‖ by positivity)
      rw [pow_succ] at h1 h2 ⊢
      push_cast at h4
      nlinarith
  · have hr : 0 < ‖y‖ := norm_pos_iff.mpr hy
    have hR : 0 < ‖z‖ := hr.trans_le h
    have hz := norm_pos_iff.mp hR
    let r := ‖y‖
    let R := ‖z‖
    let u := (r⁻¹ : ℝ) • y
    let v := (R⁻¹ : ℝ) • z
    let P := ψ (Real.log r)
    let Q := ψ (Real.log R)
    have hpow := power_difference_bound hr.le hR.le h n
    have hpow' : r^(n+1) ≤ R^(n+1) := pow_le_pow_left₀ hr.le h _
    have hdiff := log_difference_bound hr h
    have hnorm := normalize_difference y z hy h
    have hD : R-r ≤ ‖y-z‖ := by simpa [R,r,norm_sub_rev z y] using norm_sub_norm_le z y
    have hpowy : 0 ≤ r^n := by positivity
    have hpowR : 0 ≤ R^n := by positivity
    have hpowle : r^n ≤ R^n := pow_le_pow_left₀ hr.le h _
    have hP : |P| ≤ 1 := hψ _
    have hQ : |Q| ≤ 1 := hψ _
    have had : |a u-a v| ≤ L*‖u-v‖ := haL _ _
    have hψd : |P-Q| ≤ |Real.log r-Real.log R| := hψL _ _
    have hnorm' : r*‖u-v‖ ≤ 2*‖y-z‖ := hnorm
    have hlog' : r*|P-Q| ≤ ‖y-z‖ :=
      (mul_le_mul_of_nonneg_left hψd hr.le).trans (hdiff.trans hD)
    have ha' : r*|a u-a v| ≤ 2*L*‖y-z‖ := by
      have h1 := mul_le_mul_of_nonneg_left had hr.le
      have h2 := mul_le_mul_of_nonneg_left hnorm' hL
      nlinarith
    have h1 : r^(n+1)*|a u-a v| * |P| ≤ 2*L*R^n*‖y-z‖ := by
      have hh := mul_le_mul_of_nonneg_left hP (show 0 ≤ r^(n+1)*|a u-a v| by positivity)
      have h2 := mul_le_mul_of_nonneg_left ha' hpowy
      have h3 := mul_le_mul_of_nonneg_right hpowle (show 0 ≤ 2*L*‖y-z‖ by positivity)
      rw [pow_succ] at hh ⊢
      nlinarith
    have h2 : r^(n+1)*|a v| * |P-Q| ≤ A*R^n*‖y-z‖ := by
      have hh := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (ha v)
        (show 0 ≤ r^(n+1) by positivity)) (abs_nonneg (P-Q))
      have h2 := mul_le_mul_of_nonneg_left hlog' (show 0 ≤ A*r^n by positivity)
      have h3 := mul_le_mul_of_nonneg_right hpowle (show 0 ≤ A*‖y-z‖ by positivity)
      rw [pow_succ] at hh ⊢
      nlinarith
    have h3 : (R^(n+1)-r^(n+1))*|a v| * |Q| ≤ ((n+1:ℕ):ℝ)*A*R^n*‖y-z‖ := by
      have hp : 0 ≤ R^(n+1)-r^(n+1) := sub_nonneg.mpr hpow'
      have hh := mul_le_mul_of_nonneg_left (ha v) hp
      have hh2 := mul_le_mul_of_nonneg_left hQ (show 0 ≤ (R^(n+1)-r^(n+1))*|a v| by positivity)
      have hp' : R^(n+1)-r^(n+1) ≤ ((n+1:ℕ):ℝ)*R^n*(R-r) := hpow
      have hh3 := mul_le_mul_of_nonneg_right hp' hA
      have hh4 := mul_le_mul_of_nonneg_left hD (show 0 ≤ ((n+1:ℕ):ℝ)*A*R^n by positivity)
      nlinarith
    have he : r^(n+1)*a u*P - R^(n+1)*a v*Q =
      (r^(n+1)*(a u-a v)*P + r^(n+1)*a v*(P-Q)) +
        (r^(n+1)-R^(n+1))*a v*Q := by ring
    have htri := abs_add_le (r^(n+1)*(a u-a v)*P + r^(n+1)*a v*(P-Q)) ((r^(n+1)-R^(n+1))*a v*Q)
    have htri2 := abs_add_le (r^(n+1)*(a u-a v)*P) (r^(n+1)*a v*(P-Q))
    simp only [abs_mul,abs_of_nonneg (show 0 ≤ r^(n+1) by positivity),
      abs_of_nonpos (sub_nonpos.mpr hpow')] at htri htri2
    simp only [test,if_neg hy,if_neg hz]
    change |r^(n+1)*a u*P-R^(n+1)*a v*Q| ≤ _
    rw [he]
    nlinarith


theorem test_lip {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (n : ℕ) (a : E → ℝ) (ψ : ℝ → ℝ) (A L : ℝ)
    (hA : 0 ≤ A) (hL : 0 ≤ L)
    (ha : ∀ x, |a x| ≤ A) (haL : ∀ x z, |a x-a z| ≤ L*‖x-z‖)
    (hψ : ∀ x, |ψ x| ≤ 1) (hψL : ∀ x z, |ψ x-ψ z| ≤ |x-z|)
    (y z : E) :
    |test n a ψ y-test n a ψ z| ≤
      (((n+1:ℕ):ℝ)*A+2*L+A)*(max ‖y‖ ‖z‖)^n*‖y-z‖ := by
  rcases le_total ‖y‖ ‖z‖ with h | h
  · rw [max_eq_right h]
    exact test_ordered_lip n a ψ A L hA hL ha haL hψ hψL y z h
  · rw [max_eq_left h,abs_sub_comm,norm_sub_rev y z]
    exact test_ordered_lip n a ψ A L hA hL ha haL hψ hψL z y h

def zval (p ξ : ℝ) : ℂ := (p:ℂ)-(ξ:ℂ)*Complex.I
def halfSymbol (d l : ℕ) (p ξ : ℝ) : ℂ :=
  let z := zval p ξ
  Complex.Gamma ((d:ℂ)/2)*Complex.Gamma (z+1) /
    ((2:ℂ)^(z+1)*Complex.Gamma ((z-(l:ℂ)+2)/2)*Complex.Gamma ((z+(l:ℂ)+(d:ℂ))/2))

theorem zval_re (p ξ : ℝ) : (zval p ξ).re = p := by simp [zval,Complex.mul_re]
theorem zval_im (p ξ : ℝ) : (zval p ξ).im = -ξ := by simp [zval,Complex.mul_im]

theorem halfSymbol_zero_iff (d l : ℕ) (p ξ : ℝ) (hd : 2 ≤ d) (hp : 1 ≤ p) :
    halfSymbol d l p ξ = 0 ↔ ξ=0 ∧ ∃ m : ℕ, (l:ℝ)=p+2+2*(m:ℝ) := by
  unfold halfSymbol
  dsimp only
  have hd' : (0:ℝ) < d := by exact_mod_cast (show 0<d by omega)
  have hnum1 : Complex.Gamma ((d:ℂ)/2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
    rw [Complex.div_ofNat_re]; simp; positivity)
  have hnum2 : Complex.Gamma (zval p ξ+1) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
    simp [zval_re]; linarith)
  have hden1 : (2:ℂ)^(zval p ξ+1) ≠ 0 := Complex.cpow_ne_zero_iff.mpr (Or.inl (by norm_num))
  have hden3 : Complex.Gamma ((zval p ξ+(l:ℂ)+(d:ℂ))/2) ≠ 0 :=
    Complex.Gamma_ne_zero_of_re_pos (by rw [Complex.div_ofNat_re]; simp [zval_re]; positivity)
  simp only [div_eq_zero_iff,mul_eq_zero,hnum1,hnum2,hden1,hden3,false_or,or_false]
  rw [Complex.Gamma_eq_zero_iff]
  constructor
  · rintro ⟨m,hm⟩
    have hre := congrArg Complex.re hm
    have him := congrArg Complex.im hm
    rw [Complex.div_ofNat_re] at hre
    rw [Complex.div_ofNat_im] at him
    simp [zval_re] at hre
    simp [zval_im] at him
    exact ⟨by linarith, m, by linarith⟩
  · rintro ⟨rfl,m,hm⟩
    refine ⟨m,Complex.ext ?_ ?_⟩
    · rw [Complex.div_ofNat_re]
      simp [zval_re]
      linarith
    · rw [Complex.div_ofNat_im]
      simp [zval_im]

theorem halfSymbol_nonzero_high (d l : ℕ) (p ξ : ℝ) (hd : 2 ≤ d) (hp : 1 ≤ p)
    (hξ : ξ ≠ 0) : halfSymbol d l p ξ ≠ 0 := by
  intro h
  exact hξ ((halfSymbol_zero_iff d l p ξ hd hp).1 h).1

theorem halfSymbol_noninteger (d l : ℕ) (p ξ : ℝ) (hd : 2 ≤ d) (hp : 1 ≤ p)
    (hn : ∀ m : ℤ, p ≠ (m:ℝ)) : halfSymbol d l p ξ ≠ 0 := by
  intro h
  obtain ⟨_,m,hm⟩ := (halfSymbol_zero_iff d l p ξ hd hp).1 h
  apply hn ((l:ℤ)-2-2*(m:ℤ))
  push_cast
  linarith

theorem halfSymbol_integer_zero (d l p : ℕ) (hd : 2 ≤ d) (hp : 1 ≤ p) :
    halfSymbol d l (p:ℝ) 0 = 0 ↔ ∃ m : ℕ, l=p+2+2*m := by
  rw [halfSymbol_zero_iff d l (p:ℝ) 0 hd (by exact_mod_cast hp)]
  simp only [true_and]
  constructor
  · rintro ⟨m,hm⟩
    exact ⟨m,by exact_mod_cast hm⟩
  · rintro ⟨m,hm⟩
    exact ⟨m,by exact_mod_cast hm⟩

def twoSymbol (d l : ℕ) (p ξ : ℝ) : ℂ :=
  (if l=0 then 1 else (1/2:ℂ)) * Complex.Gamma ((d:ℂ)/2) *
    Complex.Gamma (1+((l:ℂ)+zval p ξ)/2) /
    Complex.Gamma (((d:ℂ)+(l:ℂ)+zval p ξ)/2)

theorem twoSymbol_nonzero (d l : ℕ) (p ξ : ℝ) (hd : 2 ≤ d) (hp : 1 ≤ p) :
    twoSymbol d l p ξ ≠ 0 := by
  have hd' : (0:ℝ) < d := by exact_mod_cast (show 0<d by omega)
  have h1 : Complex.Gamma ((d:ℂ)/2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
    rw [Complex.div_ofNat_re]; simp; positivity)
  have h2 : Complex.Gamma (1+((l:ℂ)+zval p ξ)/2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
    rw [Complex.add_re,Complex.div_ofNat_re]; simp [zval_re]; positivity)
  have h3 : Complex.Gamma (((d:ℂ)+(l:ℂ)+zval p ξ)/2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
    rw [Complex.div_ofNat_re]; simp [zval_re]; positivity)
  unfold twoSymbol
  split_ifs <;> exact div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) h1) h2) h3

theorem twoSymbol_beta (d l : ℕ) (p ξ : ℝ) (hd : 3 ≤ d) (hp : 1 ≤ p) :
    twoSymbol d l p ξ =
      (if l=0 then 1 else (1/2:ℂ))*(((d:ℂ)-2)/2)*
        Complex.betaIntegral (1+((l:ℂ)+zval p ξ)/2) (((d:ℂ)-2)/2) := by
  let w : ℂ := 1+((l:ℂ)+zval p ξ)/2
  let s : ℂ := ((d:ℂ)-2)/2
  have hs : 0 < s.re := by
    dsimp [s]; rw [Complex.div_ofNat_re]; simp
    have hd' : (3:ℝ) ≤ d := by exact_mod_cast hd
    linarith
  have hw : 0 < w.re := by
    dsimp [w]; rw [Complex.div_ofNat_re]; simp [zval_re]; positivity
  have hs0 : s ≠ 0 := by intro he; rw [he] at hs; simp at hs
  have he1 : (d:ℂ)/2=s+1 := by dsimp [s]; ring
  have he2 : ((d:ℂ)+(l:ℂ)+zval p ξ)/2=w+s := by dsimp [w,s]; ring
  have hgamma := Complex.Gamma_mul_Gamma_eq_betaIntegral hw hs
  have hg : Complex.Gamma (w+s) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by simp; positivity)
  unfold twoSymbol
  rw [he1,Complex.Gamma_add_one _ hs0,he2]
  change (if l=0 then 1 else (1/2:ℂ))*(s*Complex.Gamma s)*Complex.Gamma w /
    Complex.Gamma (w+s) = (if l=0 then 1 else (1/2:ℂ))*s*Complex.betaIntegral w s
  rw [show (if l=0 then 1 else (1/2:ℂ))*(s*Complex.Gamma s)*Complex.Gamma w =
    (if l=0 then 1 else (1/2:ℂ))*s*(Complex.Gamma w*Complex.Gamma s) by ring,hgamma]
  field_simp


theorem gamma_nat_shift (w : ℂ) (hw : 0 < w.re) (m : ℕ) :
    Complex.Gamma (w+(m:ℂ)) = Complex.Gamma w * ∏ j ∈ Finset.range m, (w+(j:ℂ)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hn : w+(m:ℂ) ≠ 0 := by
      intro h
      have hre := congrArg Complex.re h
      simp at hre
      have hm : 0 ≤ (m:ℝ) := by positivity
      linarith
    rw [Nat.cast_succ,←add_assoc,Complex.Gamma_add_one _ hn,ih,Finset.prod_range_succ]
    ring

theorem twoSymbol_even_product (m l : ℕ) (p ξ : ℝ) (hp : 1 ≤ p) :
    let w := 1+((l:ℂ)+zval p ξ)/2
    twoSymbol (2*m+2) l p ξ * (∏ j ∈ Finset.range m, (w+(j:ℂ))) =
      (if l=0 then 1 else (1/2:ℂ))*Complex.Gamma (((2*m+2:ℕ):ℂ)/2) := by
  dsimp only
  let w : ℂ := 1+((l:ℂ)+zval p ξ)/2
  have hw : 0 < w.re := by dsimp [w]; rw [Complex.div_ofNat_re]; simp [zval_re]; positivity
  have h1 : (((2*m+2:ℕ):ℂ)+(l:ℂ)+zval p ξ)/2 = w+(m:ℂ) := by push_cast; dsimp [w]; ring
  have hΓ := gamma_nat_shift w hw m
  have hne : Complex.Gamma (w+(m:ℂ)) ≠ 0 :=
    Complex.Gamma_ne_zero_of_re_pos (by simp; positivity)
  unfold twoSymbol
  rw [h1]
  change (if l=0 then 1 else (1/2:ℂ))*Complex.Gamma (((2*m+2:ℕ):ℂ)/2)*
    Complex.Gamma w/Complex.Gamma (w+(m:ℂ)) * (∏ j ∈ Finset.range m, (w+(j:ℂ))) = _
  field_simp
  rw [hΓ]
  ring

end
end PlaneLaw

#print axioms PlaneLaw.weighted_log_bound
#print axioms PlaneLaw.log_difference_bound
#print axioms PlaneLaw.power_difference_bound
#print axioms PlaneLaw.normalize_difference
#print axioms PlaneLaw.test_ordered_lip
#print axioms PlaneLaw.test_lip
#print axioms PlaneLaw.zval_re
#print axioms PlaneLaw.zval_im
#print axioms PlaneLaw.halfSymbol_zero_iff
#print axioms PlaneLaw.halfSymbol_nonzero_high
#print axioms PlaneLaw.halfSymbol_noninteger
#print axioms PlaneLaw.halfSymbol_integer_zero
#print axioms PlaneLaw.twoSymbol_nonzero
#print axioms PlaneLaw.twoSymbol_beta
#print axioms PlaneLaw.gamma_nat_shift
#print axioms PlaneLaw.twoSymbol_even_product
