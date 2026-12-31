import Annulus.Four
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.ZPow
open Set MeasureTheory Real intervalIntegral
namespace Annulus
noncomputable section

def W (k : ℤ) (t : ℝ) : ℝ := exp (-2*(k:ℝ)*t)
def B (L t : ℝ) : ℝ := exp (-4*t)-exp (-5*(L-t))

theorem W_positive (k : ℤ) (t : ℝ) : 0<W k t := exp_pos _

theorem W_antitone {k : ℤ} (hk : 0≤k) : Antitone (W k) := by
  intro x y hxy
  unfold W
  apply exp_le_exp.mpr
  have hkr : 0≤(k:ℝ) := by exact_mod_cast hk
  nlinarith

theorem B_nonneg {L t : ℝ} (ht : t≤5*L/9) : 0≤B L t := by
  unfold B
  exact sub_nonneg.mpr (exp_le_exp.mpr (by linarith))

theorem B_nonpos {L t : ℝ} (ht : 5*L/9≤t) : B L t≤0 := by
  unfold B
  exact sub_nonpos.mpr (exp_le_exp.mpr (by linarith))

theorem bracket_integral_nonnegative (L : ℝ) (hL : 0≤L) :
    0≤∫ t in 0..L,B L t := by
  have h₁ : Continuous (fun t : ℝ=>exp (-4*t)) := by fun_prop
  have h₂ : Continuous (fun t : ℝ=>exp (-5*(L-t))) := by fun_prop
  have h₃ : Continuous (fun t : ℝ=>exp (-5*t)) := by fun_prop
  have hreflect : (∫ t in 0..L,exp (-5*(L-t)))=∫ t in 0..L,exp (-5*t) := by
    simpa using (integral_comp_sub_left (f:=fun t : ℝ=>exp (-5*t)) (a:=0) (b:=L) L)
  unfold B
  rw [integral_sub (h₁.intervalIntegrable _ _) (h₂.intervalIntegrable _ _),hreflect]
  apply sub_nonneg.mpr
  apply integral_mono_on hL (h₃.intervalIntegrable _ _) (h₁.intervalIntegrable _ _)
  intro t ht
  exact exp_le_exp.mpr (by linarith [ht.1])

theorem weighted_bracket_nonnegative (k : ℤ) (hk : 0≤k) (L : ℝ) (hL : 0≤L) :
    0≤∫ t in 0..L,W k t*B L t := by
  have hf : Continuous (fun t : ℝ=>W k (5*L/9)*B L t) := by unfold B;fun_prop
  have hg : Continuous (fun t : ℝ=>W k t*B L t) := by unfold W B;fun_prop
  have he : (∫ t in 0..L,W k (5*L/9)*B L t) ≤ ∫ t in 0..L,W k t*B L t := by
    apply integral_mono_on hL (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _)
    intro t _
    by_cases ht : t≤5*L/9
    · exact mul_le_mul_of_nonneg_right (W_antitone hk ht) (B_nonneg ht)
    · exact mul_le_mul_of_nonpos_right (W_antitone hk (le_of_not_ge ht)) (B_nonpos (le_of_not_ge ht))
  rw [intervalIntegral.integral_const_mul] at he
  exact (mul_nonneg (W_positive _ _).le (bracket_integral_nonnegative L hL)).trans he

theorem integral_exp_linear (c L : ℝ) (hc : c≠0) :
    (∫ t in 0..L,exp (c*t))=(exp (c*L)-1)/c := by
  have hcont : Continuous (fun t : ℝ=>exp (c*t)) := by fun_prop
  calc
    _ = exp (c*L)/c-exp (c*0)/c := by
      apply integral_eq_sub_of_hasDerivAt _ (hcont.intervalIntegrable _ _)
      intro t _
      have h := ((hasDerivAt_id t).const_mul c).exp.div_const c
      convert h using 1
      simp only [id_eq]
      field_simp
    _ = _ := by simp; ring

theorem integral_zpow_positive (h : ℝ) (hh : 0<h) (h1 : h≤1) (m : ℤ) (hm : m+1≠0) :
    (∫ s in h..1,s^m)=(1-h^(m+1))/((m+1:ℤ):ℝ) := by
  have hmc : ((m+1:ℤ):ℝ)≠0 := by exact_mod_cast hm
  have hcont : ContinuousOn (fun s : ℝ=>s^m) (uIcc h 1) := by
    apply (continuousOn_zpow₀ m).mono
    rw [uIcc_of_le h1]
    intro x hx
    exact (lt_of_lt_of_le hh hx.1).ne'
  calc
    _ = (1:ℝ)^(m+1)/((m+1:ℤ):ℝ)-h^(m+1)/((m+1:ℤ):ℝ) := by
      apply integral_eq_sub_of_hasDerivAt (f:=fun s : ℝ=>s^(m+1)/((m+1:ℤ):ℝ)) _ (hcont.intervalIntegrable)
      intro s hs
      have hs0 : s≠0 := by
        rw [uIcc_of_le h1] at hs
        exact (lt_of_lt_of_le hh hs.1).ne'
      have he := (hasDerivAt_zpow (m+1) s (Or.inl hs0)).div_const ((m+1:ℤ):ℝ)
      convert he using 1
      rw [show m+1-1=m by ring]
      field_simp
    _ = _ := by simp only [one_zpow];ring

def I (k : ℤ) (h : ℝ) : ℝ :=
  ∫ s in h..1,s^(3:ℤ)*(s^(2*k)-h^(2*k)*s^(1-2*k))

theorem I_closed (k : ℤ) (hk : 0≤k) (h : ℝ) (hh : 0<h) (h1 : h≤1) :
    I k h=(1-h^(4+2*k))/((4+2*k:ℤ):ℝ)-h^(2*k)*(1-h^(5-2*k))/((5-2*k:ℤ):ℝ) := by
  have ha : 3+2*k+1≠0 := by omega
  have hb : 3+(1-2*k)+1≠0 := by omega
  have hz (m : ℤ) : ContinuousOn (fun s : ℝ=>s^m) (uIcc h 1) := by
    apply (continuousOn_zpow₀ m).mono
    rw [uIcc_of_le h1]
    intro x hx
    exact (lt_of_lt_of_le hh hx.1).ne'
  unfold I
  calc
    _ = ∫ s in h..1,s^(3+2*k)-h^(2*k)*s^(3+(1-2*k)) := by
      apply integral_congr
      intro s hs
      have hs0 : s≠0 := by rw [uIcc_of_le h1] at hs; exact (lt_of_lt_of_le hh hs.1).ne'
      dsimp only
      rw [zpow_add₀ hs0,zpow_add₀ hs0]
      ring
    _ = (∫ s in h..1,s^(3+2*k))-h^(2*k)*(∫ s in h..1,s^(3+(1-2*k))) := by
      have hprod : ContinuousOn (fun s : ℝ=>h^(2*k)*s^(3+(1-2*k))) (uIcc h 1) := continuousOn_const.mul (hz _)
      rw [integral_sub (hz (3+2*k)).intervalIntegrable hprod.intervalIntegrable,intervalIntegral.integral_const_mul]
    _ = _ := by
      rw [integral_zpow_positive h hh h1 _ ha,integral_zpow_positive h hh h1 _ hb]
      rw [show 3+2*k+1=4+2*k by ring,show 3+(1-2*k)+1=5-2*k by ring]
      ring

theorem weighted_closed (k : ℤ) (hk : 0≤k) (L : ℝ) :
    (∫ t in 0..L,W k t*B L t)=
      (1-exp (-(4+2*(k:ℝ))*L))/(4+2*(k:ℝ)) -
      exp (-5*L)*(exp ((5-2*(k:ℝ))*L)-1)/(5-2*(k:ℝ)) := by
  have ha : (4+2*(k:ℝ))≠0 := by
    have hk' : 0≤(k:ℝ) := by exact_mod_cast hk
    linarith
  have hb : (5-2*(k:ℝ))≠0 := by
    exact_mod_cast (show (5-2*k:ℤ)≠0 by omega)
  have hc₁ : Continuous (fun t : ℝ=>exp (-(4+2*(k:ℝ))*t)) := by fun_prop
  have hc₂ : Continuous (fun t : ℝ=>exp (-5*L)*exp ((5-2*(k:ℝ))*t)) := by fun_prop
  calc
    _ = ∫ t in 0..L,exp (-(4+2*(k:ℝ))*t)-exp (-5*L)*exp ((5-2*(k:ℝ))*t) := by
      apply integral_congr
      intro t _
      unfold W B
      dsimp only
      rw [mul_sub,←exp_add,←exp_add,←exp_add]
      congr 2 <;> ring
    _ = _ := by
      rw [integral_sub (hc₁.intervalIntegrable _ _) (hc₂.intervalIntegrable _ _),intervalIntegral.integral_const_mul,
        integral_exp_linear _ _ (neg_ne_zero.mpr ha),integral_exp_linear _ _ hb]
      field_simp [ha,hb]
      ring

theorem exp_zpow (x : ℝ) (n : ℤ) : exp x ^ n=exp ((n:ℝ)*x) := by
  cases n
  · simp [exp_nat_mul]
  · simp [exp_add,add_mul,pow_add,exp_neg,exp_nat_mul]

theorem I_exp_eq (k : ℤ) (hk : 0≤k) (L : ℝ) (hL : 0≤L) :
    I k (exp (-L))=∫ t in 0..L,W k t*B L t := by
  rw [I_closed k hk _ (exp_pos _) (exp_le_one_iff.mpr (by linarith)),weighted_closed k hk]
  simp only [exp_zpow]
  push_cast
  have he : exp (-(5:ℝ)*L)*exp ((5-2*(k:ℝ))*L)=exp (-(2*(k:ℝ))*L) := by rw [←exp_add];congr 1;ring
  have hf : exp (-(2*(k:ℝ))*L)*exp (-(5-2*(k:ℝ))*L)=exp (-(5:ℝ)*L) := by rw [←exp_add];congr 1;ring
  have h₁ : exp ((4+2*(k:ℝ))*(-L))=exp (-(4+2*(k:ℝ))*L) := by congr 1;ring
  have h₂ : exp ((2*(k:ℝ))*(-L))=exp (-(2*(k:ℝ))*L) := by congr 1;ring
  have h₃ : exp ((5-2*(k:ℝ))*(-L))=exp (-(5-2*(k:ℝ))*L) := by congr 1;ring
  rw [h₁,h₂,h₃]
  have hprod : exp (-(2*(k:ℝ))*L)*(1-exp (-(5-2*(k:ℝ))*L))=
      exp (-(5:ℝ)*L)*(exp ((5-2*(k:ℝ))*L)-1) := by
    rw [mul_sub,mul_sub,mul_one,mul_one,hf,he]
  rw [hprod]

theorem I_nonnegative (k : ℤ) (hk : 0≤k) (h : ℝ) (hh : 0<h) (h1 : h≤1) :
    0≤I k h := by
  let L := -log h
  have hL : 0≤L := neg_nonneg.mpr (log_nonpos hh.le h1)
  have he : exp (-L)=h := by dsimp [L];rw [neg_neg,exp_log hh]
  rw [←he,I_exp_eq k hk L hL]
  exact weighted_bracket_nonnegative k hk L hL

end
end Annulus

#print axioms Annulus.W
#print axioms Annulus.B
#print axioms Annulus.W_positive
#print axioms Annulus.W_antitone
#print axioms Annulus.B_nonneg
#print axioms Annulus.B_nonpos
#print axioms Annulus.bracket_integral_nonnegative
#print axioms Annulus.weighted_bracket_nonnegative
#print axioms Annulus.integral_exp_linear
#print axioms Annulus.integral_zpow_positive
#print axioms Annulus.I
#print axioms Annulus.I_closed
#print axioms Annulus.weighted_closed
#print axioms Annulus.exp_zpow
#print axioms Annulus.I_exp_eq
#print axioms Annulus.I_nonnegative
