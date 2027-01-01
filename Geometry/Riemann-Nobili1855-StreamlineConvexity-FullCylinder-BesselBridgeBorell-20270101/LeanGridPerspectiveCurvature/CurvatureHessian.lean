import CurvatureLine
import Mathlib.Analysis.Calculus.FDeriv.CompCLM
open Set Filter
open scoped Topology
namespace Nobili
noncomputable section
def eR : Point := (1,0)
def eZ : Point := (0,1)
def levelTangent (A : Point →L[ℝ] ℝ) : Point := (A eZ,-A eR)
theorem tangent_decomposition (A : Point →L[ℝ] ℝ) :
    levelTangent A = (A eZ) • eR+(-A eR) • eZ := by ext <;> simp [levelTangent,eR,eZ]
theorem tangent_annihilated (A : Point →L[ℝ] ℝ) : A (levelTangent A)=0 := by
  rw [tangent_decomposition,map_add,map_smul,map_smul]
  simp only [smul_eq_mul]
  ring
theorem directional_Hessian_nonpositive (D : Set Point) (w : Point → ℝ)
    (dw : Point → Point →L[ℝ] ℝ) (H : Point →L[ℝ] (Point →L[ℝ] ℝ))
    (x : Point) (ε : ℝ)
    (hε : 0<ε) (hr : 0<x.1) (hpos : ∀ p∈D,0<w p)
    (hF : ConvexOn ℝ D (fluxPerspective w))
    (hline : ∀ t∈Ioo (-ε) ε,x+t • levelTangent (dw x)∈D)
    (hderiv : ∀ p∈D,HasFDerivAt w (dw p) p) (hH : HasFDerivAt dw H x) :
    H (levelTangent (dw x)) (levelTangent (dw x)) ≤ 0 := by
  let T := levelTangent (dw x)
  let dg := fun t : ℝ => dw (x+t • T) T
  have hline' (t : ℝ) : HasDerivAt (fun t : ℝ => x+t • T) T t := by
    simpa only [id_eq,one_smul] using ((hasDerivAt_id t).smul_const T).const_add x
  have hg : ∀ t∈Ioo (-ε) ε,HasDerivAt (fun t => w (x+t • T)) (dg t) t := by
    intro t ht
    exact (hderiv _ (hline t ht)).comp_hasDerivAt t (hline' t)
  have hDT : HasDerivAt (fun t : ℝ => dw (x+t • T)) (H T) 0 := by
    apply hH.comp_hasDerivAt_of_eq 0 (hline' 0)
    simp
  have hgg : HasDerivAt dg (H T T) 0 := by
    exact (ContinuousLinearMap.apply ℝ ℝ T).hasFDerivAt.comp_hasDerivAt 0 hDT
  have hT : dg 0=0 := by simp [dg,T,tangent_annihilated]
  exact flux_tangent_second_nonpositive D w x T dg (H T T) ε hε hr hpos hF hline hg hgg hT
def curvatureNumerator (A : Point →L[ℝ] ℝ) (H : Point →L[ℝ] (Point →L[ℝ] ℝ)) : ℝ :=
    H eR eR*(A eZ)^2 - 2*H eR eZ*(A eR)*(A eZ)+H eZ eZ*(A eR)^2
theorem curvatureNumerator_eq_tangent (A : Point →L[ℝ] ℝ)
    (H : Point →L[ℝ] (Point →L[ℝ] ℝ)) (hsym : H eR eZ = H eZ eR) :
    curvatureNumerator A H = H (levelTangent A) (levelTangent A) := by
  rw [tangent_decomposition]
  simp only [map_add,map_smul,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,smul_eq_mul,curvatureNumerator,←hsym]
  ring
def signedCurvature (A : Point →L[ℝ] ℝ) (H : Point →L[ℝ] (Point →L[ℝ] ℝ)) : ℝ :=
    curvatureNumerator A H / ((A eR)^2+(A eZ)^2)^((3:ℝ)/2)
theorem curvatureNumerator_neg_scale (A : Point →L[ℝ] ℝ) (H : Point →L[ℝ] (Point →L[ℝ] ℝ))
    (C : ℝ) : curvatureNumerator ((-C) • A) ((-C) • H) = -C^3*curvatureNumerator A H := by
  simp only [curvatureNumerator,ContinuousLinearMap.smul_apply,smul_eq_mul]
  ring
theorem nobili_signed_curvature_nonnegative (D : Set Point) (w : Point → ℝ)
    (dw : Point → Point →L[ℝ] ℝ) (H : Point →L[ℝ] (Point →L[ℝ] ℝ))
    (x : Point) (ε C : ℝ) (hC : 0<C)
    (hε : 0<ε) (hr : 0<x.1) (hpos : ∀ p∈D,0<w p)
    (hF : ConvexOn ℝ D (fluxPerspective w))
    (hline : ∀ t∈Ioo (-ε) ε,x+t • levelTangent (dw x)∈D)
    (hderiv : ∀ p∈D,HasFDerivAt w (dw p) p) (hH : HasFDerivAt dw H x)
    (hsym : H eR eZ = H eZ eR) :
    0 ≤ signedCurvature ((-C) • dw x) ((-C) • H) := by
  have h := directional_Hessian_nonpositive D w dw H x ε hε hr hpos hF hline hderiv hH
  have h' := (curvatureNumerator_eq_tangent (dw x) H hsym).le.trans h
  unfold signedCurvature
  rw [curvatureNumerator_neg_scale]
  exact div_nonneg (mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.mpr (pow_nonneg hC.le 3)) h') (by positivity)
def streamfunction (C : ℝ) (w : Point → ℝ) (x : Point) : ℝ := C*(1-w x)
theorem streamfunction_first_derivative (C : ℝ) (w : Point → ℝ) (x : Point)
    (A : Point →L[ℝ] ℝ) (h : HasFDerivAt w A x) :
    HasFDerivAt (streamfunction C w) ((-C) • A) x := by
  have h' := ((hasFDerivAt_const (1:ℝ) x).sub h).const_smul C
  have he : (-C) • A = C • ((0:Point →L[ℝ] ℝ)-A) := by
    apply ContinuousLinearMap.ext
    intro p
    simp only [ContinuousLinearMap.smul_apply,ContinuousLinearMap.sub_apply,ContinuousLinearMap.zero_apply,smul_eq_mul]
    ring
  rw [he]
  exact h'
theorem streamfunction_second_derivative (C : ℝ) (dw : Point → Point →L[ℝ] ℝ)
    (H : Point →L[ℝ] (Point →L[ℝ] ℝ)) (x : Point) (h : HasFDerivAt dw H x) :
    HasFDerivAt (fun y => (-C) • dw y) ((-C) • H) x := h.const_smul (-C)
theorem coordinate_gradient_nonzero (A : Point →L[ℝ] ℝ) (hA : A≠0) :
    0<(A eR)^2+(A eZ)^2 := by
  by_contra! h
  have hR : A eR=0 := by nlinarith [sq_nonneg (A eR),sq_nonneg (A eZ)]
  have hZ : A eZ=0 := by nlinarith [sq_nonneg (A eR),sq_nonneg (A eZ)]
  apply hA
  apply ContinuousLinearMap.ext
  intro y
  have he : y = y.1 • eR+y.2 • eZ := by ext <;> simp [eR,eZ]
  rw [he,map_add,map_smul,map_smul,hR,hZ]
  simp
theorem curvature_denominator_positive (A : Point →L[ℝ] ℝ) (hA : A≠0) :
    0 < ((A eR)^2+(A eZ)^2)^((3:ℝ)/2) :=
  Real.rpow_pos_of_pos (coordinate_gradient_nonzero A hA) _
end
end Nobili

#print axioms Nobili.eR
#print axioms Nobili.eZ
#print axioms Nobili.levelTangent
#print axioms Nobili.tangent_decomposition
#print axioms Nobili.tangent_annihilated
#print axioms Nobili.directional_Hessian_nonpositive
#print axioms Nobili.curvatureNumerator
#print axioms Nobili.curvatureNumerator_eq_tangent
#print axioms Nobili.signedCurvature
#print axioms Nobili.curvatureNumerator_neg_scale
#print axioms Nobili.nobili_signed_curvature_nonnegative
#print axioms Nobili.streamfunction
#print axioms Nobili.streamfunction_first_derivative
#print axioms Nobili.streamfunction_second_derivative
#print axioms Nobili.coordinate_gradient_nonzero
#print axioms Nobili.curvature_denominator_positive
