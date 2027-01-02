import FiveFormula
import Mathlib.Data.Real.Sqrt

noncomputable section
namespace DiracBernstein

theorem quadratic_nonneg (C D E y:ℝ) (hC:0<C) (hdet:0≤4*C*E-D^2) :
    0≤C*y^2-D*y+E := by
  have he : 4*C*(C*y^2-D*y+E)=(2*C*y-D)^2+(4*C*E-D^2) := by ring
  have h : 0≤4*C*(C*y^2-D*y+E) := by rw [he]; positivity
  exact nonneg_of_mul_nonneg_right h (by positivity)

theorem quadratic_pos (C D E y:ℝ) (hC:0<C) (hdet:0<4*C*E-D^2) :
    0<C*y^2-D*y+E := by
  have he : 4*C*(C*y^2-D*y+E)=(2*C*y-D)^2+(4*C*E-D^2) := by ring
  have h : 0<4*C*(C*y^2-D*y+E) := by rw [he]; positivity
  exact pos_of_mul_pos_right h (by positivity)

theorem D205_nonneg (x u:ℝ) (hu:0≤u) (huu:u≤1) : 0≤D205 x u := by
  unfold D205 r5
  have hm : 0≤m5 x := by rw [m5_eq]; positivity
  have h : m5 x - m5 x*u^2=m5 x*(1-u^2):=by ring
  rw [h]
  have hu2:0≤1-u^2:=by nlinarith
  positivity

theorem D2F5_nonneg (x u:ℝ) (hu:0≤u) (huu:u≤1) : 0≤D2F5 x u := by
  unfold D2F5 r5
  have hm : 0≤m5 x := by rw [m5_eq]; positivity
  have h : m5 x - m5 x*u^2=m5 x*(1-u^2):=by ring
  rw [h]
  have hu2:0≤1-u^2:=by nlinarith
  positivity

theorem E0_coefficient_signs5 (x u:ℝ) (hx:0<x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) :
    0<C05 x u ∧ 0≤E05 x u ∧ 0≤4*C05 x u*E05 x u-D205 x u := by
  have hC:=E0_C_positive x u hx.le hxx hu huu
  have hE:=E0_E_positive x u hx.le hxx hu huu
  have hdet:=E0_det_positive x u hx.le hxx hu huu
  refine ⟨?_,?_,?_⟩
  · rw [C05_exact x u hx]; positivity
  · rw [E05_exact x u hx]; positivity
  · rw [E0det5_exact x u hx]; positivity

theorem F_coefficient_signs5 (x u:ℝ) (hx:0<x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) :
    0<W5 x u ∧ 0<Wj5 x u ∧ 0<CF5 x u ∧ 0≤EF5 x u ∧
      0≤4*CF5 x u*EF5 x u-D2F5 x u := by
  have hw:=F_W_positive x u hx.le hxx hu huu
  have hwj:=F_Wj_positive x u hx.le hxx hu huu
  have hC:=F_C_positive x u hx.le hxx hu huu
  have hE:=F_E_positive x u hx.le hxx hu huu
  have hdet:=F_det_positive x u hx.le hxx hu huu
  refine ⟨?_,?_,?_,?_,?_⟩
  · rw [W5_exact]; positivity
  · rw [Wj5_exact]; positivity
  · rw [CF5_exact x u hx]; positivity
  · rw [EF5_exact x u hx]; positivity
  · rw [Fdet5_exact x u hx]; positivity

theorem E0_scalar_quadratic5 (x u y:ℝ) (hx:0<x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) :
    0≤C05 x u*y^2-Real.sqrt (D205 x u)*y+E05 x u := by
  obtain ⟨hC,_,hdet⟩:=E0_coefficient_signs5 x u hx hxx hu huu
  apply quadratic_nonneg _ _ _ _ hC
  rw [Real.sq_sqrt (D205_nonneg x u hu huu)]
  exact hdet

theorem F_scalar_quadratic5 (x u y:ℝ) (hx:0<x) (hxx:x≤1) (hu:0≤u) (huu:u≤1) :
    0≤CF5 x u*y^2-Real.sqrt (D2F5 x u)*y+EF5 x u := by
  obtain ⟨_,_,hC,_,hdet⟩:=F_coefficient_signs5 x u hx hxx hu huu
  apply quadratic_nonneg _ _ _ _ hC
  rw [Real.sq_sqrt (D2F5_nonneg x u hu huu)]
  exact hdet

theorem F_scalar_quadratic5_strict (x u y:ℝ) (hx:0<x) (hxx:x≤1) (hu:0<u) (huu:u≤1) :
    0<CF5 x u*y^2-Real.sqrt (D2F5 x u)*y+EF5 x u := by
  obtain ⟨_,_,hC,_,_⟩:=F_coefficient_signs5 x u hx hxx hu.le huu
  apply quadratic_pos _ _ _ _ hC
  rw [Real.sq_sqrt (D2F5_nonneg x u hu.le huu),Fdet5_exact x u hx]
  have hdet:=F_det_positive x u hx.le hxx hu.le huu
  positivity

end DiracBernstein

#print axioms DiracBernstein.quadratic_nonneg
#print axioms DiracBernstein.quadratic_pos
#print axioms DiracBernstein.D205_nonneg
#print axioms DiracBernstein.D2F5_nonneg
#print axioms DiracBernstein.E0_coefficient_signs5
#print axioms DiracBernstein.F_coefficient_signs5
#print axioms DiracBernstein.E0_scalar_quadratic5
#print axioms DiracBernstein.F_scalar_quadratic5
#print axioms DiracBernstein.F_scalar_quadratic5_strict
