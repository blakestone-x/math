import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic
open Real Set
namespace Annulus
noncomputable section

def p3 (h : ℝ) : ℝ := 72-105*h^3-42*h^5+75*h^7
def p3prime (h : ℝ) : ℝ := -315*h^2-210*h^4+525*h^6
def N3 (h : ℝ) : ℝ := 5880*(1-h^5)*(1-h^3)^3-p3 h^2
def N3prime (h : ℝ) : ℝ := 5880*((-5*h^4)*(1-h^3)^3+(1-h^5)*3*(1-h^3)^2*(-3*h^2))-2*p3 h*p3prime h
def H3 (h : ℝ) : ℝ := 3*(1-h^3)*N3prime h+42*h^2*N3 h
def Q3 (h : ℝ) : ℝ := 6552+26208*h+68040*h^2+177030*h^3+171360*h^4+85428*h^5-46368*h^6+3150*h^7+37800*h^8

def D3 (h : ℝ) : ℝ := 4900*Real.exp ((14/3 : ℝ)*Real.log (1-h^3))
def J3 (h : ℝ) : ℝ := N3 h/D3 h

theorem p3_deriv (h : ℝ) : HasDerivAt p3 (p3prime h) h := by
  unfold p3 p3prime
  have hh := hasDerivAt_id h
  convert (((hasDerivAt_const h (72:ℝ)).sub ((hh.pow 3).const_mul 105)).sub ((hh.pow 5).const_mul 42)).add ((hh.pow 7).const_mul 75) using 1
  simp only [id_eq]
  ring

theorem N3_deriv (h : ℝ) : HasDerivAt N3 (N3prime h) h := by
  unfold N3 N3prime
  have hh := hasDerivAt_id h
  have h5 := (hasDerivAt_const h (1:ℝ)).sub (hh.pow 5)
  have h3 := (hasDerivAt_const h (1:ℝ)).sub (hh.pow 3)
  convert ((h5.mul (h3.pow 3)).const_mul 5880).sub ((p3_deriv h).pow 2) using 1
  · funext x
    simp only [Pi.sub_apply,Pi.pow_apply,Pi.mul_apply,id_eq]
    ring
  · simp only [Pi.sub_apply,Pi.pow_apply,id_eq]
    ring

theorem H3_factor (h : ℝ) : H3 h=(1-h)^4*h^2*Q3 h := by
  unfold H3 N3prime N3 p3prime p3 Q3
  ring

theorem Q3_positive {h : ℝ} (h0 : 0≤h) (h1 : h≤1) : 0<Q3 h := by
  have hpair : 0≤85428*h^5-46368*h^6 := by
    have hh : 0≤h^5*(85428-46368*h) := mul_nonneg (pow_nonneg h0 _) (by linarith)
    nlinarith
  unfold Q3
  have hp : 0≤26208*h+68040*h^2+177030*h^3+171360*h^4+3150*h^7+37800*h^8 := by positivity
  linarith

theorem H3_positive {h : ℝ} (h0 : 0<h) (h1 : h<1) : 0<H3 h := by
  rw [H3_factor]
  exact mul_pos (mul_pos (pow_pos (sub_pos.mpr h1) _) (pow_pos h0 _)) (Q3_positive h0.le h1.le)

theorem base3_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<1-h^3 := by
  have hh : h^3<1^3 := pow_lt_pow_left₀ h1 h0 (by decide)
  linarith

theorem D3_positive (h : ℝ) : 0<D3 h := by unfold D3; positivity

theorem D3_deriv {h : ℝ} (hb : 0<1-h^3) :
    HasDerivAt D3 (D3 h*(-14*h^2/(1-h^3))) h := by
  unfold D3
  have h3 := (hasDerivAt_const h (1:ℝ)).sub ((hasDerivAt_id h).pow 3)
  have hlog := (Real.hasDerivAt_log hb.ne').comp h h3
  have hexp := (hlog.const_mul (14/3 : ℝ)).exp
  convert hexp.const_mul 4900 using 1
  simp only [Function.comp_apply,Pi.sub_apply,Pi.pow_apply,id_eq]
  ring

theorem J3_deriv {h : ℝ} (hb : 0<1-h^3) :
    HasDerivAt J3 (H3 h/(3*(1-h^3)*D3 h)) h := by
  unfold J3
  convert (N3_deriv h).div (D3_deriv hb) (D3_positive h).ne' using 1
  unfold H3
  field_simp [(D3_positive h).ne',hb.ne']
  ring

theorem J3_deriv_positive {h : ℝ} (h0 : 0<h) (h1 : h<1) :
    0<deriv J3 h := by
  have hb := base3_positive h0.le h1
  rw [(J3_deriv hb).deriv]
  exact div_pos (H3_positive h0 h1) (mul_pos (mul_pos (by norm_num) hb) (D3_positive h))

theorem J3_strictMono : StrictMonoOn J3 (Ico (0:ℝ) 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Ico _ _)
  · intro h hh
    exact (J3_deriv (base3_positive hh.1 hh.2)).continuousAt.continuousWithinAt
  · intro h hh
    rw [interior_Ico] at hh
    exact J3_deriv_positive hh.1 hh.2

theorem J3_literal {h : ℝ} (h0 : 0≤h) (h1 : h<1) :
    J3 h=N3 h/(4900*(1-h^3)^(14/3:ℝ)) := by
  unfold J3 D3
  rw [Real.rpow_def_of_pos (base3_positive h0 h1)]
  rw [mul_comm (14/3:ℝ) (Real.log (1-h^3))]

theorem J3_zero : J3 0=(174/1225:ℝ) := by
  norm_num [J3,D3,N3,p3]

theorem J3_unique_minimum (h : ℝ) (h0 : 0≤h) (h1 : h<1) :
    (174/1225:ℝ)≤N3 h/(4900*(1-h^3)^(14/3:ℝ)) ∧
    (N3 h/(4900*(1-h^3)^(14/3:ℝ))=(174/1225:ℝ) ↔ h=0) := by
  rw [←J3_literal h0 h1,←J3_zero]
  constructor
  · exact J3_strictMono.monotoneOn ⟨le_rfl,by norm_num⟩ ⟨h0,h1⟩ h0
  · constructor
    · intro he
      by_contra hn
      have hpos : 0<h := lt_of_le_of_ne h0 (Ne.symm hn)
      have hs := J3_strictMono (show (0:ℝ)∈Ico 0 1 by norm_num) ⟨h0,h1⟩ hpos
      exact hs.ne he.symm
    · rintro rfl
      rfl

end
end Annulus

#print axioms Annulus.p3
#print axioms Annulus.p3prime
#print axioms Annulus.N3
#print axioms Annulus.N3prime
#print axioms Annulus.H3
#print axioms Annulus.Q3
#print axioms Annulus.D3
#print axioms Annulus.J3
#print axioms Annulus.p3_deriv
#print axioms Annulus.N3_deriv
#print axioms Annulus.H3_factor
#print axioms Annulus.Q3_positive
#print axioms Annulus.H3_positive
#print axioms Annulus.base3_positive
#print axioms Annulus.D3_positive
#print axioms Annulus.D3_deriv
#print axioms Annulus.J3_deriv
#print axioms Annulus.J3_deriv_positive
#print axioms Annulus.J3_strictMono
#print axioms Annulus.J3_literal
#print axioms Annulus.J3_zero
#print axioms Annulus.J3_unique_minimum
