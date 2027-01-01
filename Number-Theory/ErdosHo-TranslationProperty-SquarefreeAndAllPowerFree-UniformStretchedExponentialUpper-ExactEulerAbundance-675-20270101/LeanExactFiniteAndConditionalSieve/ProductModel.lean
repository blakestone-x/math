import Bonferroni
namespace Translation675
open Finset
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
noncomputable def productRestriction (R:∀ i,Finset (ZMod (b i))) : Finset (∀ i,ZMod (b i)) := by
  classical
  exact univ.filter (fun x=>∀ i,x i∈R i)
theorem mem_productRestriction (R:∀ i,Finset (ZMod (b i))) (x:∀ i,ZMod (b i)) :
    x∈productRestriction b R↔∀ i,x i∈R i := by
  classical
  simp [productRestriction]
theorem productRestriction_card (R:∀ i,Finset (ZMod (b i))) :
    (productRestriction b R).card=∏ i,(R i).card := by
  classical
  let f : ↥(productRestriction b R) ≃ ((i:I)→↥(R i)) :=
    {toFun:=fun z i=>⟨z.val i,(mem_productRestriction b R z.val).mp z.prop i⟩
     invFun:=fun z=>⟨fun i=>(z i).val,(mem_productRestriction b R _).mpr (fun i=>(z i).prop)⟩
     left_inv:=by intro z; apply Subtype.ext; rfl
     right_inv:=by intro z; funext i; apply Subtype.ext; rfl}
  simpa [Fintype.card_pi] using Fintype.card_congr f
noncomputable def productEvents (R:∀ i,Finset (ZMod (b i))) (i:I) : Finset (∀ i,ZMod (b i)) := by
  classical
  exact univ.filter (fun x=>x i∈R i)
theorem product_simultaneous (R:∀ i,Finset (ZMod (b i))) (J:Finset I) :
    simultaneous (productEvents b R) univ J=
      productRestriction b (fun i=>if i∈J then R i else univ) := by
  classical
  ext x
  simp only [simultaneous,productEvents,mem_filter,mem_univ,true_and,mem_productRestriction]
  constructor
  · intro h i
    split
    · exact h i ‹i∈J›
    · exact mem_univ _
  · intro h i hi
    simpa [hi] using h i
theorem product_avoiding (R:∀ i,Finset (ZMod (b i))) :
    avoiding (productEvents b R) univ=productRestriction b (fun i=>univ\R i) := by
  classical
  ext x
  simp [avoiding,productEvents,mem_productRestriction]
theorem product_simultaneous_ratio (R:∀ i,Finset (ZMod (b i))) (J:Finset I) :
    ((simultaneous (productEvents b R) univ J).card:ℝ)=
      (∏ i,(b i:ℝ))*∏ i∈J,((R i).card:ℝ)/(b i:ℝ) := by
  classical
  rw [product_simultaneous,productRestriction_card]
  push_cast
  have hJ : (∏ i∈J,((R i).card:ℝ)/(b i:ℝ))=∏ i,if i∈J then ((R i).card:ℝ)/(b i:ℝ) else 1 := by
    rw [←prod_filter]
    simp
  rw [hJ,←prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  by_cases hi:i∈J
  · simp only [if_pos hi]
    field_simp [ne_of_gt (show 0<(b i:ℝ) by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne _))]
  · simp [hi,ZMod.card]
theorem product_avoiding_ratio (R:∀ i,Finset (ZMod (b i))) :
    ((avoiding (productEvents b R) univ).card:ℝ)=
      (∏ i,(b i:ℝ))*∏ i,(1-((R i).card:ℝ)/(b i:ℝ)) := by
  classical
  rw [product_avoiding,productRestriction_card]
  push_cast
  rw [←prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  rw [card_sdiff_of_subset (subset_univ _),card_univ,ZMod.card,Nat.cast_sub (card_le_univ _ |>.trans_eq (ZMod.card _))]
  field_simp [ne_of_gt (show 0<(b i:ℝ) by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne _))]
end Translation675

#print axioms Translation675.productRestriction
#print axioms Translation675.mem_productRestriction
#print axioms Translation675.productRestriction_card
#print axioms Translation675.productEvents
#print axioms Translation675.product_simultaneous
#print axioms Translation675.product_avoiding
#print axioms Translation675.product_simultaneous_ratio
#print axioms Translation675.product_avoiding_ratio
