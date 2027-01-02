import Mandatory
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingOldStar : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingNewStar : CommRing (E (V (WithBot I))) where
  __ := (inferInstance : Ring (E (V (WithBot I))))
  mul_comm := fun x y => (all_commute x y).eq

variable {J : Type*} [DecidableEq J]
omit [Fintype I] [DecidableEq I] [LinearOrder I] [DecidableEq J] in
theorem extPad_product_wedges (v : J→V I) (S : Finset J) :
    extPad (∏ j∈S,wedge (v j))=∏ j∈S,wedge (pad (v j)) := by
  rw [map_prod]
  simp only [extPad_wedge]

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem extPad_starForm (v : J→V I) (S : Finset J) :
    extPad (starForm v S)=starForm (fun j=>pad (v j)) S := by
  unfold starForm
  rw [map_sum]
  simp only [extPad_product_wedges]

omit [Fintype I] [LinearOrder I] in
theorem centered_star_expand (v : J→V I) (S : Finset J) :
    (∏ j∈S,wedge (pad (v j)+unitVec (⊥ : WithBot I))) =
    extPad (∏ j∈S,wedge (v j))+
      wedge (unitVec (⊥ : WithBot I))*extPad (starForm v S) := by
  rw [anchor_expand,extPad_product_wedges,extPad_starForm]

theorem centered_star_eliminate (v : J→V I) (S : Finset J) (x : E (V I)) :
    topCoeff (extPad x*(∏ j∈S,wedge (pad (v j)+unitVec (⊥:WithBot I)))) =
      topCoeff (x*starForm v S) := by
  rw [centered_star_expand,mul_add,map_add,←map_mul]
  have h : topCoeff (extPad (x*(∏ j∈S,wedge (v j))))=0 :=
    congrArg (fun f : E (V I) →ₗ[ZMod 2] ZMod 2=>f (x*(∏ j∈S,wedge (v j)))) bareTopOption_zero
  rw [h,zero_add]
  have he : extPad x*(wedge (unitVec (⊥:WithBot I))*extPad (starForm v S))=
      wedge (unitVec (⊥:WithBot I))*extPad (x*starForm v S) := by rw [map_mul]; ring
  rw [he]
  change liftTop (x*starForm v S)=_
  rw [liftTop_eq]

theorem centered_choices_eliminate (v : J→V I) (A : Finset (Finset J)) (x : E (V I)) :
    topCoeff (extPad x*(∑ S∈A,∏ j∈S,wedge (pad (v j)+unitVec (⊥:WithBot I)))) =
      topCoeff (x*(∑ S∈A,starForm v S)) := by
  rw [Finset.mul_sum,Finset.mul_sum,map_sum,map_sum]
  exact Finset.sum_congr rfl (fun S hS=>centered_star_eliminate v S x)

end
end DegreeParity

#print axioms DegreeParity.extPad_product_wedges
#print axioms DegreeParity.extPad_starForm
#print axioms DegreeParity.centered_star_expand
#print axioms DegreeParity.centered_star_eliminate
#print axioms DegreeParity.centered_choices_eliminate
