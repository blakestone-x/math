import ExactValue
namespace PerfectOrder
open Finset
variable {V:Type*} [DecidableEq V]
def prune (value:Finset V→ℕ) : List V→Finset V→Finset V
  | [],S=>S
  | v::rest,S=>prune value rest (if value (S.erase v)=value S then S.erase v else S)
theorem prune_subset (value:Finset V→ℕ) (l:List V) (S:Finset V) : prune value l S⊆S := by
  induction l generalizing S with
  | nil=>exact Subset.rfl
  | cons v l ih=>
    rw [prune]
    apply (ih _).trans
    split
    · exact erase_subset _ _
    · exact Subset.rfl
theorem prune_value (value:Finset V→ℕ) (l:List V) (S:Finset V) : value (prune value l S)=value S := by
  induction l generalizing S with
  | nil=>rfl
  | cons v l ih=>
    rw [prune,ih]
    split <;> simp_all
theorem prune_irredundant (value:Finset V→ℕ) (hm:Monotone value) (l:List V) (S:Finset V)
    (v:V) (hv:v∈l) (hs:v∈prune value l S) :
    value ((prune value l S).erase v)<value (prune value l S) := by
  induction l generalizing S with
  | nil=>simp at hv
  | cons x l ih=>
    rw [List.mem_cons] at hv
    rcases hv with he|ht
    · subst x
      have hh : value (S.erase v)≠value S := by
        intro he
        rw [prune,if_pos he] at hs
        have hbad:=prune_subset value l (S.erase v) hs
        simp at hbad
      rw [prune,if_neg hh,prune_value value l S]
      have hsub : (prune value l S).erase v⊆S.erase v := erase_subset_erase v (prune_subset value l S)
      exact (hm hsub).trans_lt (lt_of_le_of_ne (hm (erase_subset _ _)) hh)
    · rw [prune] at hs ⊢
      exact ih _ ht hs
theorem prune_optimum (value:Finset V→ℕ) (hm:Monotone value) (p:Finset V→Prop)
    (hatt:∀ S,∃ A⊆S,p A∧A.card=value S)
    (hub:∀ A S,A⊆S→p A→A.card≤value S)
    (l:List V) (S:Finset V) (hlist:∀ v∈S,v∈l) :
    p (prune value l S) ∧ (prune value l S).card=value S ∧ prune value l S⊆S := by
  let R:=prune value l S
  obtain ⟨A,hAR,hA,hcard⟩:=hatt R
  have hEq:A=R := by
    apply Subset.antisymm hAR
    intro v hv
    by_contra hn
    have hvr:=prune_irredundant value hm l S v (hlist v (prune_subset value l S hv)) hv
    have he : A⊆R.erase v := by
      intro w hw
      rw [mem_erase]
      exact ⟨fun e=>hn (e▸hw),hAR hw⟩
    have hh:=hub A (R.erase v) he hA
    rw [hcard] at hh
    exact (not_lt.mpr hh) hvr
  subst A
  exact ⟨hA,hcard.trans (prune_value value l S),prune_subset value l S⟩
end PerfectOrder

#print axioms PerfectOrder.prune
#print axioms PerfectOrder.prune_subset
#print axioms PerfectOrder.prune_value
#print axioms PerfectOrder.prune_irredundant
#print axioms PerfectOrder.prune_optimum
