import Gray.Data
namespace Gray
open Finset
inductive Generated (G : Finset T) : T→Prop
| gen {f} : f∈G → Generated G f
| product {f g} : Generated G f → Generated G g → Generated G (mul f g)

theorem generated_closed {G : Finset T} (hG : G⊆members) {f : T} (hf : Generated G f) : S f := by
  induction hf with
  | gen hm => exact (mem_members _).mp (hG hm)
  | product _ _ ih₁ ih₂ => exact S_mul ih₁ ih₂

def six : Finset T := univ.image gen

theorem six_subset : six⊆members := by decide

theorem six_card : six.card=6 := by decide

theorem six_rank_three (f : T) (hf : f∈six) : rank f=3 := by
  obtain ⟨i,_,rfl⟩ := mem_image.mp hf
  fin_cases i <;> decide

def wordValue (w : Fin 6 × List (Fin 6)) : T :=
    w.2.foldl (fun f i=>mul f (gen i)) (gen w.1)

theorem gen_mem_six (i : Fin 6) : gen i∈six := mem_image_of_mem _ (mem_univ _)

theorem generated_fold (l : List (Fin 6)) (f : T) (hf : Generated six f) :
    Generated six (l.foldl (fun a i=>mul a (gen i)) f) := by
  induction l generalizing f with
  | nil => exact hf
  | cons a l ih =>
    exact ih _ (Generated.product hf (Generated.gen (gen_mem_six a)))

theorem generated_wordValue (w : Fin 6 × List (Fin 6)) : Generated six (wordValue w) :=
  generated_fold _ _ (Generated.gen (gen_mem_six w.1))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem word_image : words.toFinset.image wordValue=members := by decide

theorem six_generate (f : T) : Generated six f ↔ S f := by
  constructor
  · exact generated_closed six_subset
  · intro h
    have hm : f∈words.toFinset.image wordValue := by rw [word_image];exact (mem_members _).mpr h
    obtain ⟨w,_,rfl⟩ := mem_image.mp hm
    exact generated_wordValue _

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inverse_image : inversePairs.toFinset.image Prod.fst=members := by decide

def goodInverse (p : T × T) : Prop := S p.2 ∧ mul (mul p.1 p.2) p.1=p.1
instance (p : T × T) : Decidable (goodInverse p) := by unfold goodInverse;infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inverse_good : ∀ p∈inversePairs.toFinset,goodInverse p := by decide

theorem regular (f : T) (hf : S f) : ∃ g : T,S g ∧ mul (mul f g) f=f := by
  have hm : f∈inversePairs.toFinset.image Prod.fst := by rw [inverse_image];exact (mem_members _).mpr hf
  obtain ⟨p,hp,h⟩ := mem_image.mp hm
  obtain ⟨hs,he⟩ := inverse_good p hp
  exact ⟨p.2,hs,by rw [←h];exact he⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem members_card : members.card=94 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem members_rank_card :
    (members.filter fun f=>rank f=3).card=18 ∧
    (members.filter fun f=>rank f=2).card=72 ∧
    (members.filter fun f=>rank f=1).card=4 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group_card_nonzero (i : P) (hi : i≠0) : (groupMembers i).card=6 := by
  fin_cases i
  · exact (hi rfl).elim
  · decide
  · decide
  · decide
end Gray

#print axioms Gray.Generated
#print axioms Gray.generated_closed
#print axioms Gray.six
#print axioms Gray.six_subset
#print axioms Gray.six_card
#print axioms Gray.six_rank_three
#print axioms Gray.wordValue
#print axioms Gray.gen_mem_six
#print axioms Gray.generated_fold
#print axioms Gray.generated_wordValue
#print axioms Gray.word_image
#print axioms Gray.six_generate
#print axioms Gray.inverse_image
#print axioms Gray.goodInverse
#print axioms Gray.inverse_good
#print axioms Gray.regular
#print axioms Gray.members_card
#print axioms Gray.members_rank_card
#print axioms Gray.group_card_nonzero
