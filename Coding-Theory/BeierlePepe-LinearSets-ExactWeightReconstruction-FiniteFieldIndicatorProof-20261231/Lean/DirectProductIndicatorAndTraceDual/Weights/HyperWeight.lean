import Weights.Projective
open scoped BigOperators Polynomial
namespace Weights
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K] (r : ℕ)
open MvPolynomial

def lineSpecialize (v w : Fin r→K) : R K r→+* K[X] :=
    eval₂Hom Polynomial.C (fun i=>Polynomial.C (v i)+Polynomial.C (w i)*Polynomial.X)

omit [Fintype K] [DecidableEq K] in
theorem lineSpecialize_linPoly (a v w : Fin r→K) :
    lineSpecialize K r v w (linPoly K r a)=Polynomial.C (dot K r v a)+Polynomial.C (dot K r w a)*Polynomial.X := by
  unfold lineSpecialize linPoly dot
  simp only [map_sum,map_mul,eval₂Hom_C,eval₂Hom_X']
  simp only [mul_add,Finset.sum_add_distrib]
  congr 1
  · simp only [←map_mul,←map_sum]
    congr 1
    exact Finset.sum_congr rfl (fun i _=>mul_comm _ _)
  · simp only [←mul_assoc,←map_mul,←Finset.sum_mul,←map_sum]
    congr 2
    exact Finset.sum_congr rfl (fun i _=>mul_comm _ _)

omit [Fintype K] [DecidableEq K] in
theorem lineSpecialize_nonzero (a v w : Fin r→K) (hw : dot K r w a≠0) :
    lineSpecialize K r v w (linPoly K r a)≠0 := by
  intro he
  rw [lineSpecialize_linPoly] at he
  have h := congrArg (fun f : K[X]=>f.coeff 1) he
  simp at h
  exact hw h

omit [Fintype K] in
theorem lineSpecialize_multiplicity (a v w : Fin r→K) (hw : dot K r w a≠0) :
    Polynomial.rootMultiplicity 0 (lineSpecialize K r v w (linPoly K r a)) =
      if dot K r v a=0 then 1 else 0 := by
  rw [lineSpecialize_linPoly]
  by_cases h : dot K r v a=0
  · rw [if_pos h,h,map_zero,zero_add,Polynomial.rootMultiplicity_mul (mul_ne_zero (Polynomial.C_ne_zero.mpr hw) Polynomial.X_ne_zero),Polynomial.rootMultiplicity_C,zero_add]
    simpa using (Polynomial.rootMultiplicity_X_sub_C_self (R:=K) (x:=0))
  · rw [if_neg h]
    apply Polynomial.rootMultiplicity_eq_zero
    intro he
    apply h
    simpa [Polynomial.IsRoot.def] using he

variable {A : Type v} [AddGroup A] [Fintype A] [DecidableEq A]

def hyperCount (e : A→+ (Fin r→K)) (v : Fin r→K) : ℕ :=
  ((nzA : Finset A).filter (fun a=>dot K r v (e a)=0)).card

theorem exists_good_normal (e : A→+ (Fin r→K)) (he : Function.Injective e) (hcard : Fintype.card A=Fintype.card K) :
    ∃ w,¬incidence K r e w := by
  by_contra! h
  have hz := grid_unique_zero K r (hyperProduct K r e) (hyperProduct_degree K r e hcard)
    (fun w=>hyper_eval_zero K r e w (h w))
  exact hyperProduct_ne K r e he hz

theorem hyperCount_multiplicity (e : A→+ (Fin r→K)) (v w : Fin r→K) (hw : ¬incidence K r e w) :
    Polynomial.rootMultiplicity 0 (lineSpecialize K r v w (hyperProduct K r e))=hyperCount K r e v := by
  have hne (a : A) (ha : a∈(nzA:Finset A)) : dot K r w (e a)≠0 :=
    fun he=>hw ⟨a,Finset.ne_of_mem_erase ha,he⟩
  unfold hyperProduct
  simp only [map_mul,map_prod,lineSpecialize,eval₂Hom_C]
  change Polynomial.rootMultiplicity 0 (Polynomial.C ((denominator K)⁻¹) *
    ∏ a∈(nzA:Finset A),lineSpecialize K r v w (linPoly K r (e a)))=_
  have hprod : (∏ a∈(nzA:Finset A),lineSpecialize K r v w (linPoly K r (e a)))≠0 :=
    Finset.prod_ne_zero_iff.mpr (fun a ha=>lineSpecialize_nonzero K r (e a) v w (hne a ha))
  rw [Polynomial.rootMultiplicity_mul (mul_ne_zero (by simp [denominator_ne]) hprod),Polynomial.rootMultiplicity_C,
      zero_add,rootMultiplicity_prod_zero _ _ (fun a ha=>lineSpecialize_nonzero K r (e a) v w (hne a ha))]
  unfold hyperCount
  calc _=∑ a∈(nzA:Finset A),if dot K r v (e a)=0 then 1 else 0 := Finset.sum_congr rfl (fun a ha=>lineSpecialize_multiplicity K r (e a) v w (hne a ha))
    _=_:=by rw [Finset.sum_ite];simp

theorem hyper_reconstruction_equal {B : Type*} [AddGroup B] [Fintype B] [DecidableEq B]
    (e : A→+ (Fin r→K)) (f : B→+ (Fin r→K)) (he : Function.Injective e)
    (hcardA : Fintype.card A=Fintype.card K) (hcardB : Fintype.card B=Fintype.card K)
    (hinc : ∀ v,incidence K r e v↔incidence K r f v) :
    ∀ v,hyperCount K r e v=hyperCount K r f v := by
  intro v
  obtain ⟨w,hw⟩ := exists_good_normal K r e he hcardA
  rw [←hyperCount_multiplicity K r e v w hw,←hyperCount_multiplicity K r f v w (mt (hinc w).mpr hw),
    hyper_product_equal K r e f hcardA hcardB hinc]

end
end Weights

#print axioms Weights.lineSpecialize
#print axioms Weights.lineSpecialize_linPoly
#print axioms Weights.lineSpecialize_nonzero
#print axioms Weights.lineSpecialize_multiplicity
#print axioms Weights.hyperCount
#print axioms Weights.exists_good_normal
#print axioms Weights.hyperCount_multiplicity
#print axioms Weights.hyper_reconstruction_equal
