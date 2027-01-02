import General
import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Determinant
open scoped BigOperators
namespace FreyerHenk
open Module Matrix
theorem latticeL_linear_range {n : ℕ} (F : ZVec n→ₗ[ℤ] ZVec n) :
    latticeL F.toAddMonoidHom=(LinearMap.range ((2:ℤ) • F)).toAddSubgroup := by
  ext x
  change (∃ z,F ((2:ℕ) • z)=x)↔∃ z,(2:ℤ) • F z=x
  simp only [two_nsmul,two_zsmul,map_add]
theorem double_linear_injective {n : ℕ} (F : ZVec n→ₗ[ℤ] ZVec n) (hF : Function.Injective F) :
    Function.Injective ((2:ℤ) • F) := by
  intro x y h
  apply hF
  funext i
  have hi := congrFun h i
  change 2*(F x i)=2*(F y i) at hi
  omega
theorem latticeL_card_exact {n : ℕ} (F : ZVec n→ₗ[ℤ] ZVec n) (hF : Function.Injective F) :
    Nat.card (ZVec n ⧸ latticeL F.toAddMonoidHom)=2^n*(LinearMap.det F).natAbs := by
  let C := (2:ℤ) • F
  have hC : Function.Injective C := double_linear_injective F hF
  let e : ZVec n ≃ₗ[ℤ] C.range := LinearEquiv.ofInjective C hC
  have he := Submodule.natAbs_det_equiv C.range e.toAddEquiv
  have hcomp : C.range.subtype ∘ₗ AddMonoidHom.toIntLinearMap (e.toAddEquiv : ZVec n→+C.range)=C := by rfl
  rw [hcomp] at he
  rw [latticeL_linear_range]
  change Nat.card (ZVec n ⧸ C.range)=_
  rw [←he]
  unfold C
  rw [LinearMap.det_smul,Int.natAbs_mul,Int.natAbs_pow,Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
  rfl
noncomputable def realMap {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) :
    RVec n ≃ₗ[ℝ] RVec n := by
  let M := A.map (Int.castRingHom ℝ)
  have hd : M.det≠0 := by
    have he := (Int.castRingHom ℝ).map_det A
    change (A.det:ℝ)=M.det at he
    rw [←he]
    exact_mod_cast hA
  refine LinearEquiv.ofIsUnitDet (v:=Pi.basisFun ℝ (Fin n)) (v':=Pi.basisFun ℝ (Fin n))
    (f:=Matrix.toLin' M) ?_
  simpa [LinearMap.toMatrix_eq_toMatrix'] using (isUnit_iff_ne_zero.mpr hd)
theorem realMap_cast {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) (x : ZVec n) :
    realMap A hA (castVec x)=castVec (Matrix.toLin' A x) := by
  have he : (realMap A hA : RVec n→ₗ[ℝ] RVec n)=Matrix.toLin' (A.map (Int.castRingHom ℝ)) := by
    unfold realMap
    exact LinearEquiv.coe_ofIsUnitDet _
  change (realMap A hA : RVec n→ₗ[ℝ] RVec n) (castVec x)=_
  rw [he,Matrix.toLin'_apply,Matrix.toLin'_apply]
  funext i
  simp [Matrix.mulVec,dotProduct,castVec]
theorem integerMatrix_injective {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) :
    Function.Injective (Matrix.toLin' A) := by
  intro x y h
  have he : castVec x=castVec y := (realMap A hA).injective (by rw [realMap_cast,realMap_cast,h])
  funext i
  have hi := congrFun he i
  change (x i:ℝ)=(y i:ℝ) at hi
  exact_mod_cast hi
theorem integer_matrix_centered_bound {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (K : Set (RVec n)) (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n))
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔transformedPoint (realMap A hA) 0 x∈K) :
    T.card≤(2^n*A.det.natAbs-2^n+1)*S.card := by
  classical
  let F := Matrix.toLin' A
  have hf : Function.Injective F := integerMatrix_injective A hA
  have hcard := latticeL_card_exact F hf
  rw [LinearMap.det_toLin'] at hcard
  have hne : Nat.card (ZVec n ⧸ latticeL F.toAddMonoidHom)≠0 := by
    rw [hcard]
    exact Nat.mul_ne_zero (pow_ne_zero _ (by decide)) (Int.natAbs_ne_zero.mpr hA)
  letI : Finite (ZVec n ⧸ latticeL F.toAddMonoidHom) := Nat.finite_of_card_ne_zero hne
  letI : Fintype (ZVec n ⧸ latticeL F.toAddMonoidHom) := Fintype.ofFinite _
  have h := integer_map_centered_upper F.toAddMonoidHom hf (realMap A hA) (realMap_cast A hA)
      K hK hsym S T hS hT
  rw [←Nat.card_eq_fintype_card,hcard] at h
  exact h
theorem integer_matrix_translation_bound {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (K : Set (RVec n)) (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n)) (t : RVec n)
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔transformedPoint (realMap A hA) t x∈K) :
    T.card≤2^n*A.det.natAbs*S.card := by
  classical
  let F := Matrix.toLin' A
  have hf : Function.Injective F := integerMatrix_injective A hA
  have hcard := latticeL_card_exact F hf
  rw [LinearMap.det_toLin'] at hcard
  have hne : Nat.card (ZVec n ⧸ latticeL F.toAddMonoidHom)≠0 := by
    rw [hcard]
    exact Nat.mul_ne_zero (pow_ne_zero _ (by decide)) (Int.natAbs_ne_zero.mpr hA)
  letI : Finite (ZVec n ⧸ latticeL F.toAddMonoidHom) := Nat.finite_of_card_ne_zero hne
  letI : Fintype (ZVec n ⧸ latticeL F.toAddMonoidHom) := Fintype.ofFinite _
  have h := integer_map_translation_upper F.toAddMonoidHom (realMap A hA) (realMap_cast A hA)
      K hK hsym S T t hS hT
  rw [←Nat.card_eq_fintype_card,hcard] at h
  exact h
end FreyerHenk
#print axioms FreyerHenk.latticeL_linear_range
#print axioms FreyerHenk.double_linear_injective
#print axioms FreyerHenk.latticeL_card_exact
#print axioms FreyerHenk.realMap_cast
#print axioms FreyerHenk.integerMatrix_injective
#print axioms FreyerHenk.integer_matrix_centered_bound
#print axioms FreyerHenk.integer_matrix_translation_bound
