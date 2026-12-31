import Annulus.Three
namespace Annulus
noncomputable section

def m4 (h : ℝ) : ℝ := 2385-3456*h^4-1440*h^6+135*h^8+2376*h^9
def w4 (h : ℝ) : ℝ := 849-960*h^2-1800*h^4+2376*h^5-480*h^6+15*h^8
def R4 (h : ℝ) : ℝ := 97470+389880*h+1406700*h^2+3677400*h^3+9744138*h^4+
  10815552*h^5+8641080*h^6+4970160*h^7-1513350*h^8+
  262872*h^9+686988*h^10+1551960*h^11-289170*h^12-71280*h^13

def denomM (h : ℝ) := 2160*(1-h^4)^2
def denomQ (h : ℝ) := 1920*(1-h^4)*(1-h^2)

def Mplus (h : ℝ) : ℝ := m4 h/denomM h
def qplus (h : ℝ) : ℝ := w4 h/denomQ h

def meanTerm (h : ℝ) (k : Fin 3) : ℝ :=
  let a : ℕ := 4+2*k.val
  let b : ℕ := 5-2*k.val
  let c : ℝ := if k=0 then 1 else if k=1 then 3/8 else -1/64
  c/a*((1-h^9)/9-h^a*(1-h^b)/b)

def boundaryTerm (h : ℝ) (k : Fin 3) : ℝ :=
  let a : ℕ := 4+2*k.val
  let b : ℕ := 5-2*k.val
  let c : ℝ := if k=0 then 1 else if k=1 then 3/8 else -1/64
  c*((1-h^a)/a-h^(2*k.val)*(1-h^b)/b)

open scoped BigOperators

theorem m4_truncation (h : ℝ) : m4 h=2160*32*∑ k : Fin 3,meanTerm h k := by
  simp [Fin.sum_univ_succ,meanTerm,m4]
  ring

theorem w4_truncation (h : ℝ) : w4 h=1920*4*∑ k : Fin 3,boundaryTerm h k := by
  simp [Fin.sum_univ_succ,boundaryTerm,w4]
  ring

theorem R4_factor (h : ℝ) : denomM h*denomQ h-2*m4 h*w4 h=(1-h)^4*R4 h := by
  unfold denomM denomQ m4 w4 R4
  ring

theorem R4_positive {h : ℝ} (h0 : 0≤h) (h1 : h≤1) : 0<R4 h := by
  have ha : 0≤4970160*h^7-1513350*h^8 := by
    have h := mul_nonneg (pow_nonneg h0 7) (show 0≤4970160-1513350*h by linarith)
    nlinarith
  have hb : 0≤1551960*h^11-289170*h^12-71280*h^13 := by
    have hs : h^2≤1 := by nlinarith
    have hh := mul_nonneg (pow_nonneg h0 11) (show 0≤1551960-289170*h-71280*h^2 by linarith)
    nlinarith
  have hc : 0≤389880*h+1406700*h^2+3677400*h^3+9744138*h^4+10815552*h^5+
    8641080*h^6+262872*h^9+686988*h^10 := by positivity
  unfold R4
  linarith

theorem m4_factor (h : ℝ) :
    m4 h=9*(1-h)^2*(264*h^7+543*h^6+822*h^5+941*h^4+1060*h^3+795*h^2+530*h+265) := by
  unfold m4
  ring

theorem w4_factor (h : ℝ) :
    w4 h=3*(1-h)^2*(5*h^6+10*h^5-145*h^4+492*h^3+529*h^2+566*h+283) := by
  unfold w4
  ring

theorem m4_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<m4 h := by
  rw [m4_factor]
  have hb : 0<1-h := by linarith
  positivity

theorem w4_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<w4 h := by
  rw [w4_factor]
  have hb : 0<1-h := by linarith
  have hp : 0≤492*h^3-145*h^4 := by
    have hh := mul_nonneg (pow_nonneg h0 3) (show 0≤492-145*h by linarith)
    nlinarith
  have hn : 0≤5*h^6+10*h^5+529*h^2+566*h := by positivity
  exact mul_pos (by positivity) (by linarith)

theorem denomM_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<denomM h := by
  unfold denomM
  have hh : h^4<1^4 := pow_lt_pow_left₀ h1 h0 (by decide)
  have hb : 0<1-h^4 := by linarith
  positivity

theorem denomQ_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<denomQ h := by
  unfold denomQ
  have h4 : h^4<1^4 := pow_lt_pow_left₀ h1 h0 (by decide)
  have h2 : h^2<1^2 := pow_lt_pow_left₀ h1 h0 (by decide)
  have hb4 : 0<1-h^4 := by linarith
  have hb2 : 0<1-h^2 := by linarith
  positivity

theorem Mplus_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<Mplus h :=
  div_pos (m4_positive h0 h1) (denomM_positive h0 h1)

theorem qplus_positive {h : ℝ} (h0 : 0≤h) (h1 : h<1) : 0<qplus h :=
  div_pos (w4_positive h0 h1) (denomQ_positive h0 h1)

theorem Mplus_formula {h : ℝ} (h0 : 0≤h) (h1 : h<1) :
    Mplus h=32/(1-h^4)^2*∑ k : Fin 3,meanTerm h k := by
  have hb : 0<1-h^4 := by linarith [pow_lt_pow_left₀ h1 h0 (show 4≠0 by decide)]
  unfold Mplus denomM
  rw [m4_truncation]
  field_simp

theorem qplus_formula {h : ℝ} (h0 : 0≤h) (h1 : h<1) :
    qplus h=4/((1-h^4)*(1-h^2))*∑ k : Fin 3,boundaryTerm h k := by
  have hb4 : 0<1-h^4 := by linarith [pow_lt_pow_left₀ h1 h0 (show 4≠0 by decide)]
  have hb2 : 0<1-h^2 := by linarith [pow_lt_pow_left₀ h1 h0 (show 2≠0 by decide)]
  unfold qplus denomQ
  rw [w4_truncation]
  field_simp

theorem strict_rational_comparison {h : ℝ} (h0 : 0≤h) (h1 : h<1) :
    2*Mplus h*qplus h<1 := by
  have hM := denomM_positive h0 h1
  have hQ := denomQ_positive h0 h1
  have hfac := R4_factor h
  have hpos : 0<(1-h)^4*R4 h := mul_pos (pow_pos (sub_pos.mpr h1) _) (R4_positive h0 h1.le)
  have hnum : 2*m4 h*w4 h<denomM h*denomQ h := by linarith
  calc
    _ = (2*m4 h*w4 h)/(denomM h*denomQ h) := by unfold Mplus qplus;ring
    _ < 1 := (div_lt_one (mul_pos hM hQ)).mpr hnum

theorem derivative_factor_positive {h M q : ℝ} (h0 : 0≤h) (h1 : h<1)
    (_hM : 0≤M) (hq : 0≤q) (hMb : M≤Mplus h) (hqb : q≤qplus h) :
    0<1-2*M*q := by
  have hm := mul_le_mul hMb hqb hq (Mplus_positive h0 h1).le
  linarith [strict_rational_comparison h0 h1]

theorem J4_derivative_positive {h M q b : ℝ} (h0 : 0≤h) (h1 : h<1) (hb : 0<b)
    (hM : 0≤M) (hq : 0≤q) (hMb : M≤Mplus h) (hqb : q≤qplus h) :
    0<2*b^2*(1-h^2)*(1-2*M*q) := by
  have hh : 0<1-h^2 := by linarith [pow_lt_pow_left₀ h1 h0 (show 2≠0 by decide)]
  exact mul_pos (by positivity) (derivative_factor_positive h0 h1 hM hq hMb hqb)

end
end Annulus

#print axioms Annulus.m4
#print axioms Annulus.w4
#print axioms Annulus.R4
#print axioms Annulus.denomM
#print axioms Annulus.denomQ
#print axioms Annulus.Mplus
#print axioms Annulus.qplus
#print axioms Annulus.meanTerm
#print axioms Annulus.boundaryTerm
#print axioms Annulus.m4_truncation
#print axioms Annulus.w4_truncation
#print axioms Annulus.R4_factor
#print axioms Annulus.R4_positive
#print axioms Annulus.m4_factor
#print axioms Annulus.w4_factor
#print axioms Annulus.m4_positive
#print axioms Annulus.w4_positive
#print axioms Annulus.denomM_positive
#print axioms Annulus.denomQ_positive
#print axioms Annulus.Mplus_positive
#print axioms Annulus.qplus_positive
#print axioms Annulus.Mplus_formula
#print axioms Annulus.qplus_formula
#print axioms Annulus.strict_rational_comparison
#print axioms Annulus.derivative_factor_positive
#print axioms Annulus.J4_derivative_positive
