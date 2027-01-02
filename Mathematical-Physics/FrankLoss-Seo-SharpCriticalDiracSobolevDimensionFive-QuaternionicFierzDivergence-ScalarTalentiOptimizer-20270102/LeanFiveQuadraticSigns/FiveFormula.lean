import FiveTables

noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DiracBernstein

def a5 (x:ℝ) := x^4/(1+x^4)
def m5 (x:ℝ) := a5 x*(1-a5 x)
def z5 (x:ℝ) := 1-2*a5 x
def g5 (x:ℝ) := (1-x)*(1+x^4)/(2*(1+x^5))
def w5 (x:ℝ) := (1+x^4)^5/(1+x^5)^4
def r5 (x u:ℝ) := m5 x*u^2
def sr5 (x u:ℝ) := x^2*u/(1+x^4)
def q5 (x:ℝ) := x^4-x^3+x^2-x+1

theorem q5_positive (x:ℝ) (hx:0<x) (hxx:x≤1) : 0<q5 x := by
  have he : q5 x = x^4+(1-x)*(1+x^2) := by unfold q5; ring
  rw [he]
  have hx1 : 0≤1-x:=sub_nonneg.mpr hxx
  positivity

theorem m5_eq (x:ℝ) : m5 x=x^4/(1+x^4)^2 := by
  have h : 1+x^4≠0 := by positivity
  unfold m5 a5
  field_simp
  ring

theorem z5_eq (x:ℝ) : z5 x=(1-x^4)/(1+x^4) := by
  have h : 1+x^4≠0 := by positivity
  unfold z5 a5
  field_simp
  ring

theorem sr5_sq (x u:ℝ) : sr5 x u^2=r5 x u := by
  rw [sr5,r5,m5_eq,div_pow]
  ring

def tc5 (x:ℝ) := (5/16)*(1/m5 x+4*g5 x^2)
def C05 (x u:ℝ) := ((3/2)-sr5 x u-2*r5 x u)*tc5 x-g5 x^2*(30+25*r5 x u)
def D205 (x u:ℝ) := (12*g5 x^2*r5 x u)^2*(m5 x-r5 x u)
def E05 (x u:ℝ) := 4*r5 x u*((4/5)*z5 x*g5 x-(6/5)*g5 x^2-g5 x^2*m5 x+(21/5)*g5 x^2*r5 x u)

def G5 (x:ℝ) := 2-20*g5 x^2
def W5 (x u:ℝ) := 2-(3244/1811)*(1-a5 x)-(2/5)*(sr5 x u+2*r5 x u)
def Wj5 (x u:ℝ) := 2-(2/5)*(sr5 x u+2*r5 x u)
def ah5 (x:ℝ) := (5/16)/a5 x*(1+2*a5 x*g5 x)^2
def aj5 (x:ℝ) := (5/16)/(1-a5 x)*(1-2*(1-a5 x)*g5 x)^2
def CF5 (x u:ℝ) := W5 x u*ah5 x+Wj5 x u*aj5 x+G5 x-10*g5 x^2*r5 x u
def D2F5 (x u:ℝ) := ((24/5)*g5 x^2*r5 x u)^2*(m5 x-r5 x u)
def EF5 (x u:ℝ) := (4/25)*G5 x*r5 x u+(2/5)*((16/5)*z5 x*g5 x*r5 x u-4*g5 x^2*m5 x*r5 x u+(84/5)*g5 x^2*(r5 x u)^2)

theorem C05_exact (x u:ℝ) (hx:0<x) :
    C05 x u = E0_CPoly x u/(32*x^4*(1+x^5)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  unfold C05 tc5 sr5 r5 g5
  rw [m5_eq]
  simp [E0_CPoly,E0_CRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem W5_exact (x u:ℝ) :
    W5 x u = F_WPoly x u/(9055*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  unfold W5 sr5 r5 a5
  rw [m5_eq]
  simp [F_WPoly,F_WRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem E05_exact (x u:ℝ) (hx:0<x) :
    E05 x u = (x-1)^2*u^2*x^4*E0_EPoly x u/(5*(1+x^5)^2*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  unfold E05 r5 g5
  rw [m5_eq,z5_eq]
  simp [E0_EPoly,E0_ERows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem E0det5_exact (x u:ℝ) (hx:0<x) :
    4*C05 x u*E05 x u-D205 x u =
      (x-1)^2*u^2*E0_detPoly x u/(8*(1+x^5)^4*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  rw [C05_exact x u hx,E05_exact x u hx]
  unfold D205 r5 g5
  rw [m5_eq]
  simp [E0_CPoly,E0_CRows,E0_EPoly,E0_ERows,E0_detPoly,E0_detRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem Wj5_exact (x u:ℝ) :
    Wj5 x u = F_WjPoly x u/(5*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  unfold Wj5 sr5 r5
  rw [m5_eq]
  simp [F_WjPoly,F_WjRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem one_sub_a5 (x:ℝ) : 1-a5 x=1/(1+x^4) := by
  have h1:1+x^4≠0:=by positivity
  unfold a5
  field_simp
  ring

theorem CF5_exact (x u:ℝ) (hx:0<x) :
    CF5 x u = F_CPoly x u/(14488*x^4*(1+x^5)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  rw [CF5,W5_exact,Wj5_exact]
  unfold ah5 aj5 G5 r5 g5
  rw [m5_eq,one_sub_a5]
  unfold a5
  simp [F_WPoly,F_WRows,F_WjPoly,F_WjRows,F_CPoly,F_CRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem EF5_exact (x u:ℝ) (hx:0<x) :
    EF5 x u = u^2*x^4*F_EPoly x u/(25*(1+x^5)^2*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  unfold EF5 G5 r5 g5
  rw [m5_eq,z5_eq]
  simp [F_EPoly,F_ERows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

theorem Fdet5_exact (x u:ℝ) (hx:0<x) :
    4*CF5 x u*EF5 x u-D2F5 x u =
      u^2*F_detPoly x u/(45275*(1+x^5)^4*(1+x^4)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  rw [CF5_exact x u hx,EF5_exact x u hx]
  unfold D2F5 r5 g5
  rw [m5_eq]
  simp [F_CPoly,F_CRows,F_EPoly,F_ERows,F_detPoly,F_detRows,evalPower,coordHom,coordEval,Fin.sum_univ_succ]
  field_simp
  ring

end DiracBernstein

#print axioms DiracBernstein.a5
#print axioms DiracBernstein.m5
#print axioms DiracBernstein.z5
#print axioms DiracBernstein.g5
#print axioms DiracBernstein.w5
#print axioms DiracBernstein.r5
#print axioms DiracBernstein.sr5
#print axioms DiracBernstein.q5
#print axioms DiracBernstein.q5_positive
#print axioms DiracBernstein.m5_eq
#print axioms DiracBernstein.z5_eq
#print axioms DiracBernstein.sr5_sq
#print axioms DiracBernstein.tc5
#print axioms DiracBernstein.C05
#print axioms DiracBernstein.D205
#print axioms DiracBernstein.E05
#print axioms DiracBernstein.G5
#print axioms DiracBernstein.W5
#print axioms DiracBernstein.Wj5
#print axioms DiracBernstein.ah5
#print axioms DiracBernstein.aj5
#print axioms DiracBernstein.CF5
#print axioms DiracBernstein.D2F5
#print axioms DiracBernstein.EF5
#print axioms DiracBernstein.C05_exact
#print axioms DiracBernstein.W5_exact
#print axioms DiracBernstein.E05_exact
#print axioms DiracBernstein.E0det5_exact
#print axioms DiracBernstein.Wj5_exact
#print axioms DiracBernstein.one_sub_a5
#print axioms DiracBernstein.CF5_exact
#print axioms DiracBernstein.EF5_exact
#print axioms DiracBernstein.Fdet5_exact
