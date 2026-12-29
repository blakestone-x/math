import PathStates
namespace Tutte
open Finset
variable {k:ℕ}

theorem label_step (F:Finset (Fin k)) (a:Fin k) :
    cutLabel F a.succ≤cutLabel F a.castSucc+1 := by
  unfold cutLabel
  have hs:(missing F).filter (fun b=>b.val<a.succ.val) ⊆ insert a ((missing F).filter (fun b=>b.val<a.castSucc.val)) := by
    intro b hb
    have hb':=(mem_filter.mp hb)
    by_cases hh:b=a
    · subst b; exact mem_insert_self _ _
    · apply mem_insert_of_mem
      refine mem_filter.mpr ⟨hb'.1,?_⟩
      have hne:b.val≠a.val:=fun h=>hh (Fin.ext h)
      simp only [Fin.val_succ] at hb'
      simp only [Fin.val_castSucc]
      omega
  exact (card_le_card hs).trans (card_insert_le _ _)

theorem label_zero (F:Finset (Fin k)) : cutLabel F 0=0 := by simp [cutLabel]
theorem label_last (F:Finset (Fin k)) : cutLabel F (Fin.last k)=(missing F).card := by
  unfold cutLabel
  congr 1
  ext a
  simp

theorem label_le_card (F:Finset (Fin k)) (i:Fin (k+1)) : cutLabel F i≤(missing F).card := by
  exact card_le_card (filter_subset _ _)

theorem label_surjective_up_to (F:Finset (Fin k)) (i:Fin (k+1)) (m:ℕ) (hm:m≤cutLabel F i) :
    ∃ j:Fin (k+1),cutLabel F j=m := by
  induction hi:i.val using Nat.strongRecOn generalizing i with
  | ind d ih =>
    by_cases he:m=cutLabel F i
    · exact ⟨i,he.symm⟩
    · have hd:0 < i.val := by
        by_contra! hh
        have hi0:i=0:=Fin.ext (by change i.val=0; omega)
        subst i
        rw [label_zero] at hm he
        omega
      let a:Fin k:=⟨i.val-1,by omega⟩
      have hai:a.succ=i:=Fin.ext (by dsimp [a]; omega)
      have hs:=label_step F a
      rw [hai] at hs
      have hma:m≤cutLabel F a.castSucc:=by omega
      exact ih a.val (by dsimp [a]; omega) a.castSucc hma rfl

def componentLabel (F:Finset (Fin k)) : (pathState F).ConnectedComponent→Fin ((missing F).card+1) :=
  Quot.lift (fun i=>⟨cutLabel F i,by have h:=label_le_card F i; omega⟩)
    (fun i j h=>Fin.ext (reachable_label F h))

theorem componentLabel_bijective (F:Finset (Fin k)) : Function.Bijective (componentLabel F) := by
  constructor
  · intro a b
    induction a using SimpleGraph.ConnectedComponent.ind with
    | _ i =>
      induction b using SimpleGraph.ConnectedComponent.ind with
      | _ j =>
        intro h
        exact SimpleGraph.ConnectedComponent.sound ((reachable_iff_label F i j).2 (congrArg Fin.val h))
  · intro z
    obtain ⟨j,hj⟩:=label_surjective_up_to F (Fin.last k) z.val (by rw [label_last]; omega)
    exact ⟨(pathState F).connectedComponentMk j,Fin.ext hj⟩

theorem path_component_count (F:Finset (Fin k)) :
    Nat.card (pathState F).ConnectedComponent=k+1-F.card := by
  have h:=Nat.card_congr (Equiv.ofBijective _ (componentLabel_bijective F))
  rw [Nat.card_fin] at h
  rw [h,missing,Finset.card_sdiff]
  simp
  have hf:=F.card_le_univ
  simp at hf
  omega

end Tutte

#print axioms Tutte.label_step
#print axioms Tutte.label_zero
#print axioms Tutte.label_last
#print axioms Tutte.label_le_card
#print axioms Tutte.label_surjective_up_to
#print axioms Tutte.componentLabel
#print axioms Tutte.componentLabel_bijective
#print axioms Tutte.path_component_count
