import Weights.HyperIndicator
open scoped BigOperators Polynomial
namespace Weights
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]
variable (r : ℕ)
open MvPolynomial

abbrev R := MvPolynomial (Fin r) K

def shiftPoly (p : Fin r→K) (j : Fin r) : (R K r)[X] :=
    Polynomial.X-Polynomial.C (C ((p j)⁻¹)*linPoly K r p)

def specialize (p : Fin r→K) (j : Fin r) : R K r →+* (R K r)[X] :=
    eval₂Hom (Polynomial.C.comp C) (fun i=>Polynomial.C (X i)+(if i=j then shiftPoly K r p j else 0))

omit [Fintype K] [DecidableEq K] in
theorem specialize_linPoly (p a : Fin r→K) (j : Fin r) :
    specialize K r p j (linPoly K r a)=
      Polynomial.C (linPoly K r a-C (a j/(p j))*linPoly K r p)+Polynomial.C (C (a j))*Polynomial.X := by
  unfold specialize linPoly
  simp only [map_sum,map_mul,eval₂Hom_C,eval₂Hom_X',RingHom.comp_apply]
  simp_rw [mul_add,Finset.sum_add_distrib,←map_mul,←map_sum]
  have h : (∑ i : Fin r,Polynomial.C (C (a i))*(if i=j then shiftPoly K r p j else 0)) =
      Polynomial.C (C (a j))*shiftPoly K r p j := by
    rw [Finset.sum_eq_single j]
    · simp
    · intro b _ hb; simp [hb]
    · simp
  rw [h]
  unfold shiftPoly
  simp only [div_eq_mul_inv,map_mul,map_sub]
  unfold linPoly
  ring

def projected (p a : Fin r→K) (j : Fin r) : Fin r→K := fun i=>a i-(a j/(p j))*p i

omit [Fintype K] [DecidableEq K] in
theorem linPoly_projected (p a : Fin r→K) (j : Fin r) :
    linPoly K r (projected K r p a j)=linPoly K r a-C (a j/(p j))*linPoly K r p := by
  unfold linPoly projected
  simp only [map_sub,map_mul,sub_mul,Finset.sum_sub_distrib,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  ring

omit [Fintype K] [DecidableEq K] in
theorem linPoly_eq_zero (a : Fin r→K) : linPoly K r a=0 ↔ a=0 := by
  constructor
  · intro he; by_contra hn; exact linPoly_ne K r a hn he
  · rintro rfl; simp [linPoly]

def parallel (p a : Fin r→K) : Prop := ∃ c : K, a=fun i=>c*p i

omit [Fintype K] [DecidableEq K] in
theorem projected_zero_iff (p a : Fin r→K) (j : Fin r) (hp : p j≠0) :
    projected K r p a j=0 ↔ parallel K r p a := by
  constructor
  · intro he
    use a j/p j
    funext i
    have hh := congrFun he i
    exact sub_eq_zero.mp hh
  · rintro ⟨c,rfl⟩
    funext i
    unfold projected
    change c*p i-(c*p j/(p j))*p i=0
    field_simp [hp]
    ring

omit [Fintype K] [DecidableEq K] in
theorem coefficient_nonzero (p a : Fin r→K) (j : Fin r) (hp : p j≠0) (ha : a≠0)
    (hpar : parallel K r p a) : a j≠0 := by
  obtain ⟨c,rfl⟩ := hpar
  intro he
  rcases mul_eq_zero.mp he with hc|hc
  · apply ha; funext i; simp [hc]
  · exact hp hc

omit [Fintype K] [DecidableEq K] in
theorem specialize_linPoly_shape (p a : Fin r→K) (j : Fin r) :
    specialize K r p j (linPoly K r a)=Polynomial.C (linPoly K r (projected K r p a j))+
      Polynomial.C (C (a j))*Polynomial.X := by rw [specialize_linPoly,linPoly_projected]

omit [Fintype K] [DecidableEq K] in
theorem specialize_linPoly_nonzero (p a : Fin r→K) (j : Fin r) (hp : p j≠0) (ha : a≠0) :
    specialize K r p j (linPoly K r a)≠0 := by
  intro he
  rw [specialize_linPoly_shape] at he
  have h0 := congrArg (fun f : (R K r)[X]=>f.coeff 0) he
  have h1 := congrArg (fun f : (R K r)[X]=>f.coeff 1) he
  simp at h0 h1
  have hpar := (projected_zero_iff K r p a j hp).mp ((linPoly_eq_zero K r _).mp h0)
  exact coefficient_nonzero K r p a j hp ha hpar h1

omit [Fintype K] [DecidableEq K] in
theorem specialize_multiplicity (p a : Fin r→K) (j : Fin r) (hp : p j≠0) (ha : a≠0)
    [Decidable (parallel K r p a)] :
    Polynomial.rootMultiplicity 0 (specialize K r p j (linPoly K r a)) = if parallel K r p a then 1 else 0 := by
  rw [specialize_linPoly_shape]
  by_cases hpar : parallel K r p a
  · rw [if_pos hpar, (projected_zero_iff K r p a j hp).mpr hpar]
    simp only [linPoly,Pi.zero_apply,map_zero,zero_mul,Finset.sum_const_zero,zero_add]
    have hne : C (a j)≠(0:R K r) := by simpa using coefficient_nonzero K r p a j hp ha hpar
    rw [Polynomial.rootMultiplicity_mul (mul_ne_zero (Polynomial.C_ne_zero.mpr hne) Polynomial.X_ne_zero),Polynomial.rootMultiplicity_C]
    simpa using (Polynomial.rootMultiplicity_X_sub_C_self (R:=R K r) (x:=0))
  · rw [if_neg hpar]
    apply Polynomial.rootMultiplicity_eq_zero
    intro he
    have h0 : linPoly K r (projected K r p a j)=0 := by
      simpa [Polynomial.IsRoot.def] using he
    exact hpar ((projected_zero_iff K r p a j hp).mp ((linPoly_eq_zero K r _).mp h0))

theorem rootMultiplicity_prod_zero {S : Type*} [CommRing S] [IsDomain S]
    {ι : Type*} (s : Finset ι) (f : ι→S[X]) (hf : ∀ i∈s,f i≠0) :
    Polynomial.rootMultiplicity 0 (∏ i∈s,f i)=∑ i∈s,Polynomial.rootMultiplicity 0 (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi,Finset.sum_insert hi,Polynomial.rootMultiplicity_mul]
    · rw [ih (fun x hx=>hf x (Finset.mem_insert_of_mem hx))]
    · exact mul_ne_zero (hf i (Finset.mem_insert_self _ _)) (Finset.prod_ne_zero_iff.mpr (fun x hx=>hf x (Finset.mem_insert_of_mem hx)))

variable {A : Type v} [AddGroup A] [Fintype A] [DecidableEq A]

noncomputable def pointCount (e : A→+ (Fin r→K)) (p : Fin r→K) : ℕ := by
  classical
  exact ((nzA : Finset A).filter (fun a=>parallel K r p (e a))).card

theorem pointCount_multiplicity (e : A→+ (Fin r→K)) (he : Function.Injective e)
    (p : Fin r→K) (j : Fin r) (hp : p j≠0) :
    Polynomial.rootMultiplicity 0 (specialize K r p j (hyperProduct K r e))=pointCount K r e p := by
  classical
  have hne (a : A) (ha : a∈(nzA:Finset A)) : e a≠0 := fun h=>Finset.ne_of_mem_erase ha (he (h.trans (map_zero e).symm))
  unfold hyperProduct
  simp only [map_mul, map_prod,specialize,eval₂Hom_C,RingHom.comp_apply]
  have hs : (Polynomial.C (C ((denominator K)⁻¹)): (R K r)[X]) ≠0 := by simp [denominator_ne]
  have hprod : (∏ a∈(nzA:Finset A), specialize K r p j (linPoly K r (e a)))≠0 :=
      Finset.prod_ne_zero_iff.mpr (fun a ha=>specialize_linPoly_nonzero K r p (e a) j hp (hne a ha))
  change Polynomial.rootMultiplicity 0 (Polynomial.C (C ((denominator K)⁻¹)) *
       ∏ a∈(nzA:Finset A),specialize K r p j (linPoly K r (e a)))=_
  rw [Polynomial.rootMultiplicity_mul (mul_ne_zero hs hprod),Polynomial.rootMultiplicity_C,zero_add,
      rootMultiplicity_prod_zero _ _ (fun a ha=>specialize_linPoly_nonzero K r p (e a) j hp (hne a ha))]
  unfold pointCount
  calc _=∑ a∈(nzA:Finset A),if parallel K r p (e a) then 1 else 0 := by
        apply Finset.sum_congr rfl
        intro a ha
        exact specialize_multiplicity K r p (e a) j hp (hne a ha)
    _=_:=by rw [Finset.sum_ite];simp

theorem point_reconstruction_equal {B : Type*} [AddGroup B] [Fintype B] [DecidableEq B]
    (e : A→+ (Fin r→K)) (f : B→+ (Fin r→K)) (he : Function.Injective e) (hf : Function.Injective f)
    (hcardA : Fintype.card A=Fintype.card K) (hcardB : Fintype.card B=Fintype.card K)
    (hinc : ∀ v,incidence K r e v↔incidence K r f v) :
    ∀ p : Fin r→K,p≠0→pointCount K r e p=pointCount K r f p := by
  intro p hp
  classical
  obtain ⟨j,hj⟩ : ∃ j,p j≠0 := by
    by_contra! hn
    exact hp (funext hn)
  rw [←pointCount_multiplicity K r e he p j hj,←pointCount_multiplicity K r f hf p j hj,
    hyper_product_equal K r e f hcardA hcardB hinc]

end
end Weights

#print axioms Weights.R
#print axioms Weights.shiftPoly
#print axioms Weights.specialize
#print axioms Weights.specialize_linPoly
#print axioms Weights.projected
#print axioms Weights.linPoly_projected
#print axioms Weights.linPoly_eq_zero
#print axioms Weights.parallel
#print axioms Weights.projected_zero_iff
#print axioms Weights.coefficient_nonzero
#print axioms Weights.specialize_linPoly_shape
#print axioms Weights.specialize_linPoly_nonzero
#print axioms Weights.specialize_multiplicity
#print axioms Weights.rootMultiplicity_prod_zero
#print axioms Weights.pointCount
#print axioms Weights.pointCount_multiplicity
#print axioms Weights.point_reconstruction_equal
