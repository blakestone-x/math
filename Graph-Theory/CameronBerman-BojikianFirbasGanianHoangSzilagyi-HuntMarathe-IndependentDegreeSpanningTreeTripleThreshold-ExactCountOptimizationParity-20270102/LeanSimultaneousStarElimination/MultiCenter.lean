import Mandatory
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I K X : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
  [Fintype K] [DecidableEq K] [LinearOrder K] [Fintype X] [DecidableEq X]
local instance extCommRingOldMulti : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingNewMulti : CommRing (E (V K)) where
  __ := (inferInstance : Ring (E (V K)))
  mul_comm := fun x y => (all_commute x y).eq

def padAlong (f : I→K) : V I →ₗ[ZMod 2] V K :=
  ∑ i : I,(LinearMap.proj i).smulRight (unitVec (f i))

omit [LinearOrder I] [Fintype K] [LinearOrder K] in
theorem padAlong_unit (f : I→K) (i : I) : padAlong f (unitVec i)=unitVec (f i) := by
  unfold padAlong
  rw [LinearMap.sum_apply,Finset.sum_eq_single i]
  · simp [unitVec]
  · intro j hj hn
    simp [unitVec,hn]
  · simp

def extAlong (f : I→K) : E (V I) →ₐ[ZMod 2] E (V K) := ExteriorAlgebra.map (padAlong f)
omit [DecidableEq I] [LinearOrder I] [Fintype K] [LinearOrder K] in
theorem extAlong_wedge (f : I→K) (v : V I) : extAlong f (wedge v)=wedge (padAlong f v) :=
  ExteriorAlgebra.map_apply_ι _ _

theorem extAlong_basis (f : I→K) (hf : Function.Injective f) (S : Finset I) :
    extAlong f (extBasis S)=extBasis (S.image f) := by
  rw [basis_monomial,basis_monomial,map_prod,Finset.prod_image hf.injOn]
  apply Finset.prod_congr rfl
  intro i hi
  rw [extAlong_wedge,padAlong_unit]

def centerProduct (c : X→K) (B : Finset X) : E (V K) :=
  ∏ x∈B,wedge (unitVec (c x))
omit [Fintype X] [DecidableEq X] in
theorem centerProduct_basis (c : X→K) (hc : Function.Injective c) (B : Finset X) :
    centerProduct c B=extBasis (B.image c) := by
  unfold centerProduct
  rw [basis_monomial,Finset.prod_image hc.injOn]

def centerTop (f : I→K) (c : X→K) (B : Finset X) : E (V I) →ₗ[ZMod 2] ZMod 2 :=
  (topCoeff : E (V K) →ₗ[ZMod 2] ZMod 2).comp
    (((Algebra.lmul (ZMod 2) (E (V K))) (centerProduct c B)).comp (extAlong f).toLinearMap)

theorem centerTop_basis (f : I→K) (hf : Function.Injective f) (c : X→K) (hc : Function.Injective c)
    (hdis : ∀ i x,f i≠c x) (hcov : ∀ k,(∃i,f i=k)∨(∃x,c x=k))
    (B : Finset X) (S : Finset I) :
    centerTop f c B (extBasis S)=if B=Finset.univ ∧ S=Finset.univ then 1 else 0 := by
  change topCoeff (centerProduct c B*extAlong f (extBasis S))=_
  rw [centerProduct_basis c hc,extAlong_basis f hf,basis_monomial_mul,if_pos,topCoeff_basis]
  · have he : B.image c∪S.image f=Finset.univ ↔ B=Finset.univ ∧ S=Finset.univ := by
      constructor
      · intro h
        constructor
        · ext x
          have hx : c x∈B.image c∪S.image f := h ▸ Finset.mem_univ _
          rcases Finset.mem_union.mp hx with hx|hx
          · obtain ⟨y,hy,hxy⟩ := Finset.mem_image.mp hx
            simpa [hc hxy] using hy
          · obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hx
            exact False.elim (hdis i x he)
        · ext i
          have hi : f i∈B.image c∪S.image f := h ▸ Finset.mem_univ _
          rcases Finset.mem_union.mp hi with hi|hi
          · obtain ⟨x,hx,he⟩ := Finset.mem_image.mp hi
            exact False.elim (hdis i x he.symm)
          · obtain ⟨j,hj,hji⟩ := Finset.mem_image.mp hi
            simpa [hf hji] using hj
      · rintro ⟨rfl,rfl⟩
        ext k
        simp only [Finset.mem_union,Finset.mem_image,Finset.mem_univ,true_and,iff_true]
        exact (hcov k).symm
    by_cases h : B=Finset.univ ∧ S=Finset.univ
    · rw [if_pos (he.mpr h),if_pos h]
    · rw [if_neg (he.not.mpr h),if_neg h]
  · apply Finset.disjoint_left.mpr
    intro k h1 h2
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp h1
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp h2
    exact hdis i x he

theorem centerTop_eq (f : I→K) (hf : Function.Injective f) (c : X→K) (hc : Function.Injective c)
    (hdis : ∀ i x,f i≠c x) (hcov : ∀ k,(∃i,f i=k)∨(∃x,c x=k)) (B : Finset X) :
    centerTop f c B=if B=Finset.univ then topCoeff else 0 := by
  apply Module.Basis.ext (extBasis (I:=I))
  intro S
  rw [centerTop_basis f hf c hc hdis hcov]
  by_cases h : B=Finset.univ
  · rw [if_pos h,topCoeff_basis]
    simp [h]
  · rw [if_neg h]
    simp [h]

theorem centerTop_apply (f : I→K) (hf : Function.Injective f) (c : X→K) (hc : Function.Injective c)
    (hdis : ∀ i x,f i≠c x) (hcov : ∀ k,(∃i,f i=k)∨(∃x,c x=k)) (B : Finset X) (z : E (V I)) :
    topCoeff (centerProduct c B*extAlong f z)=if B=Finset.univ then topCoeff z else 0 := by
  change centerTop f c B z=_
  rw [centerTop_eq f hf c hc hdis hcov]
  split_ifs <;> simp

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I K X : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
  [Fintype K] [DecidableEq K] [LinearOrder K] [Fintype X] [DecidableEq X]
local instance extCommRingOldMulti2 : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingNewMulti2 : CommRing (E (V K)) where
  __ := (inferInstance : Ring (E (V K)))
  mul_comm := fun x y => (all_commute x y).eq

theorem centers_eliminate (f : I→K) (hf : Function.Injective f) (c : X→K) (hc : Function.Injective c)
    (hdis : ∀ i x,f i≠c x) (hcov : ∀ k,(∃i,f i=k)∨(∃x,c x=k))
    (a b : X→E (V I)) (z : E (V I)) :
    topCoeff (extAlong f z*∏ x : X,(extAlong f (a x)+wedge (unitVec (c x))*extAlong f (b x))) =
      topCoeff (z*∏ x : X,b x) := by
  rw [Finset.prod_add,Finset.mul_sum,map_sum]
  rw [Finset.sum_eq_single (∅ : Finset X)]
  · simp only [Finset.prod_empty,one_mul,Finset.sdiff_empty,Finset.prod_mul_distrib]
    have hh : extAlong f z*((∏ x : X,wedge (unitVec (c x)))*(∏ x : X,extAlong f (b x))) =
      centerProduct c Finset.univ*extAlong f (z*∏ x : X,b x) := by
      rw [map_mul,map_prod,centerProduct]
      ring
    rw [hh,centerTop_apply f hf c hc hdis hcov,if_pos rfl]
  · intro A hA hne
    rw [Finset.prod_mul_distrib,←map_prod (extAlong f),←map_prod (extAlong f)]
    have hh : extAlong f z*(extAlong f (∏ x∈A,a x)*
      ((∏ x ∈ Finset.univ\A,wedge (unitVec (c x)))*extAlong f (∏ x∈Finset.univ\A,b x))) =
      centerProduct c (Finset.univ\A)*extAlong f (z*(∏ x∈A,a x)*(∏ x∈Finset.univ\A,b x)) := by
      rw [map_mul,map_mul,centerProduct]
      ring
    rw [hh,centerTop_apply f hf c hc hdis hcov,if_neg]
    intro h
    apply hne
    ext x
    constructor
    · intro hx
      have hh : x∈(Finset.univ : Finset X)\A := by rw [h]; exact Finset.mem_univ _
      exact False.elim ((Finset.mem_sdiff.mp hh).2 hx)
    · simp
  · simp
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I K X J : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
  [Fintype K] [DecidableEq K] [LinearOrder K] [Fintype X] [DecidableEq X] [DecidableEq J]
local instance extCommRingOldStars3 : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingNewStars3 : CommRing (E (V K)) where
  __ := (inferInstance : Ring (E (V K)))
  mul_comm := fun x y => (all_commute x y).eq

omit [DecidableEq I] [LinearOrder I] [Fintype K] [LinearOrder K] [DecidableEq J] in
theorem extAlong_product_wedges (f : I→K) (v : J→V I) (S : Finset J) :
    extAlong f (∏ j∈S,wedge (v j))=∏ j∈S,wedge (padAlong f (v j)) := by
  rw [map_prod]
  simp only [extAlong_wedge]
omit [DecidableEq I] [LinearOrder I] [Fintype K] [LinearOrder K] in
theorem extAlong_starForm (f : I→K) (v : J→V I) (S : Finset J) :
    extAlong f (starForm v S)=starForm (fun j=>padAlong f (v j)) S := by
  unfold starForm
  rw [map_sum]
  simp only [extAlong_product_wedges]

omit [DecidableEq I] [LinearOrder I] [Fintype K] [LinearOrder K] in
theorem centered_star_general (f : I→K) (v : J→V I) (S : Finset J) (k : K) :
    (∏ j∈S,wedge (padAlong f (v j)+unitVec k)) =
    extAlong f (∏ j∈S,wedge (v j)) + wedge (unitVec k)*extAlong f (starForm v S) := by
  rw [anchor_expand,extAlong_product_wedges,extAlong_starForm]

def starChoicesA (v : J→V I) (L : Finset (Finset J)) : E (V I) :=
  ∑ S∈L,∏ j∈S,wedge (v j)
def starChoicesB (v : J→V I) (L : Finset (Finset J)) : E (V I) :=
  ∑ S∈L,starForm v S

omit [DecidableEq I] [LinearOrder I] [Fintype K] [LinearOrder K] in
theorem centered_choice_general (f : I→K) (v : J→V I) (L : Finset (Finset J)) (k : K) :
    (∑ S∈L,∏ j∈S,wedge (padAlong f (v j)+unitVec k)) =
    extAlong f (starChoicesA v L)+wedge (unitVec k)*extAlong f (starChoicesB v L) := by
  unfold starChoicesA starChoicesB
  rw [map_sum,map_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun S _=>centered_star_general f v S k)

theorem all_centered_choices_eliminate (f : I→K) (hf : Function.Injective f) (c : X→K) (hc : Function.Injective c)
    (hdis : ∀ i x,f i≠c x) (hcov : ∀ k,(∃i,f i=k)∨(∃x,c x=k))
    (v : X→J→V I) (L : X→Finset (Finset J)) (z : E (V I)) :
    topCoeff (extAlong f z*∏ x : X,(∑ S∈L x,∏ j∈S,wedge (padAlong f (v x j)+unitVec (c x)))) =
      topCoeff (z*∏ x : X,starChoicesB (v x) (L x)) := by
  have hprod : (∏ x : X,(∑ S∈L x,∏ j∈S,wedge (padAlong f (v x j)+unitVec (c x)))) =
    ∏ x : X,(extAlong f (starChoicesA (v x) (L x))+wedge (unitVec (c x))*extAlong f (starChoicesB (v x) (L x))) := by
    exact Finset.prod_congr rfl (fun x _=>centered_choice_general f (v x) (L x) (c x))
  rw [hprod]
  exact centers_eliminate f hf c hc hdis hcov _ _ z

end
end DegreeParity

#print axioms DegreeParity.padAlong_unit
#print axioms DegreeParity.extAlong_wedge
#print axioms DegreeParity.extAlong_basis
#print axioms DegreeParity.centerProduct_basis
#print axioms DegreeParity.centerTop_basis
#print axioms DegreeParity.centerTop_eq
#print axioms DegreeParity.centerTop_apply
#print axioms DegreeParity.centers_eliminate
#print axioms DegreeParity.extAlong_product_wedges
#print axioms DegreeParity.extAlong_starForm
#print axioms DegreeParity.centered_star_general
#print axioms DegreeParity.centered_choice_general
#print axioms DegreeParity.all_centered_choices_eliminate
