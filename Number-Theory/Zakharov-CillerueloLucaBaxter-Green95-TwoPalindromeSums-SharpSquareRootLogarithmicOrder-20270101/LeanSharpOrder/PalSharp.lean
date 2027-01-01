import PalCountX
import Mathlib.Analysis.SpecialFunctions.Log.Basic
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem Acount_sharp_nat (g:ℕ) (hg:2 ≤ g):
    ∃ c C:ℝ,0<c  ∧  0<C  ∧  ∃ X0:ℕ,∀ X≥X0,
      c*(X:ℝ)/Real.sqrt (Real.log X) ≤ (Acount g X:ℝ)  ∧ 
      (Acount g X:ℝ) ≤ C*(X:ℝ)/Real.sqrt (Real.log X):=by
  obtain ⟨c,C,hc,hC,N,H⟩:=Acount_log_order g hg
  have hg':(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hglog:0<Real.log (g:ℝ):=Real.log_pos hg'
  refine ⟨c*Real.sqrt (Real.log g),C*Real.sqrt (2*Real.log g),by positivity,by positivity,max N g,?_⟩
  intro X hX
  have HX:g ≤ X:=le_trans (le_max_right _ _) hX
  have HX0:N ≤ X:=le_trans (le_max_left _ _) hX
  have hxR:(1:ℝ)<X:=by exact_mod_cast (show 1<X by omega)
  let D:=Nat.log g X
  have hD:1 ≤ D:=Nat.le_log_of_pow_le (by omega) (by simpa using HX)
  have hDpos:0<(D:ℝ):=by exact_mod_cast (show 0<D by omega)
  have HP:(g:ℝ)^D ≤ X:=by exact_mod_cast Nat.pow_log_le_self g (show X≠0 by omega)
  have HH:(X:ℝ)<(g:ℝ)^(D+1):=by exact_mod_cast Nat.lt_pow_succ_log_self (show 1<g by omega) X
  have HL:(D:ℝ)*Real.log g ≤ Real.log X:=by
    have H':Real.log ((g:ℝ)^D) ≤ Real.log (X:ℝ):=Real.log_le_log (pow_pos (by linarith) _) HP
    simpa [Real.log_pow] using H'
  have HU:Real.log X ≤ 2*(D:ℝ)*Real.log g:=by
    have H':Real.log (X:ℝ) ≤ Real.log ((g:ℝ)^(D+1)):=Real.log_le_log (by linarith) HH.le
    rw [Real.log_pow,Nat.cast_add,Nat.cast_one] at H'
    have HD:(1:ℝ) ≤ D:=by exact_mod_cast hD
    nlinarith [mul_le_mul_of_nonneg_right HD hglog.le]
  have hlogX:0<Real.log (X:ℝ):=Real.log_pos hxR
  have hsX:0<Real.sqrt (Real.log X):=Real.sqrt_pos.2 hlogX
  have hsD:0<Real.sqrt (D:ℝ):=Real.sqrt_pos.2 hDpos
  have HsL:Real.sqrt (D:ℝ)*Real.sqrt (Real.log g) ≤ Real.sqrt (Real.log X):=by
    rw [←Real.sqrt_mul hDpos.le]
    exact Real.sqrt_le_sqrt HL
  have HsU:Real.sqrt (Real.log X) ≤ Real.sqrt (D:ℝ)*Real.sqrt (2*Real.log g):=by
    rw [←Real.sqrt_mul hDpos.le]
    apply Real.sqrt_le_sqrt
    linarith only [HU]
  obtain ⟨Hlow,Hup⟩:=H X HX0
  constructor
  · apply le_trans _ Hlow
    apply (div_le_div_iff₀ hsX hsD).mpr
    nlinarith [mul_le_mul_of_nonneg_left HsL (show 0 ≤ c*(X:ℝ) by positivity)]
  · apply Hup.trans
    apply (div_le_div_iff₀ hsD hsX).mpr
    nlinarith [mul_le_mul_of_nonneg_left HsU (show 0 ≤ C*(X:ℝ) by positivity)]

def AcountReal (g:ℕ) (X:ℝ):ℕ:=Acount g ⌊X⌋₊

theorem Acount_sharp_real (g:ℕ) (hg:2 ≤ g):
    ∃ c C:ℝ,0<c  ∧  0<C  ∧  ∃ X0:ℝ,∀ X≥X0,
      c*X/Real.sqrt (Real.log X) ≤ (AcountReal g X:ℝ)  ∧ 
      (AcountReal g X:ℝ) ≤ C*X/Real.sqrt (Real.log X):=by
  obtain ⟨c,C,hc,hC,N,H⟩:=Acount_sharp_nat g hg
  refine ⟨c/2,C*Real.sqrt 2,by positivity,by positivity, max ((N:ℝ)+1) 4,?_⟩
  intro X hX
  let M:=⌊X⌋₊
  have h4:(4:ℝ) ≤ X:=le_trans (le_max_right _ _) hX
  have hN:(N:ℝ)+1 ≤ X:=le_trans (le_max_left _ _) hX
  have hXpos:0<X:=by linarith
  have hMX:(M:ℝ) ≤ X:=Nat.floor_le hXpos.le
  have hXM:X<(M:ℝ)+1:=Nat.lt_floor_add_one X
  have hMN:N ≤ M:=by exact_mod_cast (show (N:ℝ) ≤ M by linarith)
  have hM:(1:ℝ)<M:=by linarith
  have hMhalf:X/2 ≤ M:=by linarith
  have hlogX:0<Real.log X:=Real.log_pos (by linarith)
  have hlogM:0<Real.log (M:ℝ):=Real.log_pos hM
  have hsX:0<Real.sqrt (Real.log X):=Real.sqrt_pos.2 hlogX
  have hsM:0<Real.sqrt (Real.log (M:ℝ)):=Real.sqrt_pos.2 hlogM
  have Hlog:Real.log (M:ℝ) ≤ Real.log X:=Real.log_le_log (by linarith) hMX
  have Hsqrt:Real.sqrt X ≤ M:=by
    have hS:0 ≤ Real.sqrt X:=Real.sqrt_nonneg _
    have Hsq: X ≤ (X/2)^2:=by nlinarith
    have H':Real.sqrt X ≤ X/2:=by nlinarith [Real.sq_sqrt hXpos.le]
    exact H'.trans hMhalf
  have Hlog2:Real.log X ≤ 2*Real.log (M:ℝ):=by
    have H':Real.log (Real.sqrt X) ≤ Real.log (M:ℝ):=Real.log_le_log (Real.sqrt_pos.2 hXpos) Hsqrt
    rw [Real.log_sqrt hXpos.le] at H'
    linarith
  have Hsqrtlog:Real.sqrt (Real.log X) ≤ Real.sqrt 2*Real.sqrt (Real.log (M:ℝ)):=by
    rw [←Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
    exact Real.sqrt_le_sqrt Hlog2
  obtain ⟨Hlow,Hup⟩:=H M hMN
  constructor
  · change _ ≤ (Acount g M:ℝ)
    apply le_trans _ Hlow
    apply (div_le_div_iff₀ hsX hsM).mpr
    have Hs:Real.sqrt (Real.log (M:ℝ)) ≤ Real.sqrt (Real.log X):=Real.sqrt_le_sqrt Hlog
    have H1:=mul_le_mul_of_nonneg_right hMhalf hc.le
    have H2:=mul_le_mul H1 Hs hsM.le (by positivity :0 ≤ (M:ℝ)*c)
    nlinarith only [H2]
  · change (Acount g M:ℝ) ≤ _
    apply Hup.trans
    apply (div_le_div_iff₀ hsM hsX).mpr
    have H1:=mul_le_mul_of_nonneg_left hMX hC.le
    have H2:=mul_le_mul H1 Hsqrtlog hsX.le (by positivity :0 ≤ C*X)
    nlinarith only [H2]

end
end Palindrome
#print axioms Palindrome.Acount_sharp_nat
#print axioms Palindrome.Acount_sharp_real
