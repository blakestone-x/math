import Components
namespace Tutte
open Finset
variable {k:ℕ}

def cycleState (F:Finset (Fin k)) : SimpleGraph (Fin (k+1)) :=
  pathState F ⊔ SimpleGraph.edge 0 (Fin.last k)

def wrapLabel (F:Finset (Fin k)) (i:Fin (k+1)):ℕ :=
  if cutLabel F i=(missing F).card then 0 else cutLabel F i

theorem wrap_adj (F:Finset (Fin k)) {i j:Fin (k+1)} (h:(cycleState F).Adj i j) :
    wrapLabel F i=wrapLabel F j := by
  rcases h with h|h
  · simp [wrapLabel,label_adj F h]
  · rw [SimpleGraph.edge_adj] at h
    rcases h.1 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp [wrapLabel,label_zero,label_last]

theorem wrap_reachable (F:Finset (Fin k)) {i j:Fin (k+1)} (h:(cycleState F).Reachable i j) :
    wrapLabel F i=wrapLabel F j := by
  rw [SimpleGraph.reachable_iff_reflTransGen] at h
  induction h with
  | refl => rfl
  | tail _ ha ih => exact ih.trans (wrap_adj F ha)

theorem path_to_cycle (F:Finset (Fin k)) {i j:Fin (k+1)} (h:(pathState F).Reachable i j) :
    (cycleState F).Reachable i j :=
  h.mono le_sup_left

theorem wrap_equal_reachable (F:Finset (Fin k)) (hk:0 < k) {i j:Fin (k+1)}
    (h:wrapLabel F i=wrapLabel F j) : (cycleState F).Reachable i j := by
  have hpath (a b:Fin (k+1)) (he:cutLabel F a=cutLabel F b) : (cycleState F).Reachable a b :=
    path_to_cycle F ((reachable_iff_label F a b).2 he)
  have hedge : (cycleState F).Adj 0 (Fin.last k) := by
    right
    rw [SimpleGraph.edge_adj]
    refine ⟨Or.inl ⟨rfl,rfl⟩,?_⟩
    intro he
    have hv:=congrArg Fin.val he
    simp at hv
    omega
  unfold wrapLabel at h
  by_cases hi:cutLabel F i=(missing F).card <;> by_cases hj:cutLabel F j=(missing F).card <;> simp only [hi,hj,if_true,if_false] at h
  · exact hpath i j (hi.trans hj.symm)
  · exact (hpath i (Fin.last k) (hi.trans (label_last F).symm)).trans
      (hedge.reachable.symm.trans (hpath 0 j ((label_zero F).trans h)))
  · exact (hpath i 0 (h.trans (label_zero F).symm)).trans
      (hedge.reachable.trans (hpath (Fin.last k) j ((label_last F).trans hj.symm)))
  · exact hpath i j h

theorem wrap_lt (F:Finset (Fin k)) (i:Fin (k+1)) : wrapLabel F i < max 1 (missing F).card := by
  unfold wrapLabel
  have h:=label_le_card F i
  split_ifs with he
  · omega
  · omega

def cycleComponentLabel (F:Finset (Fin k)) : (cycleState F).ConnectedComponent→Fin (max 1 (missing F).card) :=
  Quot.lift (fun i=>⟨wrapLabel F i,wrap_lt F i⟩) (fun _ _ h=>Fin.ext (wrap_reachable F h))

theorem cycleLabel_bijective (F:Finset (Fin k)) (hk:0 < k):Function.Bijective (cycleComponentLabel F) := by
  constructor
  · intro a b
    induction a using SimpleGraph.ConnectedComponent.ind with
    | _ i =>
      induction b using SimpleGraph.ConnectedComponent.ind with
      | _ j =>
        intro h
        exact SimpleGraph.ConnectedComponent.sound (wrap_equal_reachable F hk (congrArg Fin.val h))
  · intro z
    by_cases h0:(missing F).card=0
    · have hz:z.val=0:=by have hz:=z.isLt; omega
      refine ⟨(cycleState F).connectedComponentMk 0,Fin.ext ?_⟩
      change wrapLabel F 0=z.val
      simp [hz,wrapLabel,label_zero]
    · have hz:z.val<(missing F).card:=by have h:=z.isLt; omega
      obtain ⟨j,hj⟩:=label_surjective_up_to F (Fin.last k) z.val (by rw [label_last]; omega)
      refine ⟨(cycleState F).connectedComponentMk j,Fin.ext ?_⟩
      change wrapLabel F j=z.val
      simp [wrapLabel,hj,hz.ne]

theorem cycle_component_count (F:Finset (Fin k)) (hk:0 < k):
    Nat.card (cycleState F).ConnectedComponent=max 1 (k-F.card) := by
  have he:=Nat.card_congr (Equiv.ofBijective _ (cycleLabel_bijective F hk))
  rw [Nat.card_fin] at he
  rw [he,missing,Finset.card_sdiff]
  simp
end Tutte

#print axioms Tutte.cycleState
#print axioms Tutte.wrapLabel
#print axioms Tutte.wrap_adj
#print axioms Tutte.wrap_reachable
#print axioms Tutte.path_to_cycle
#print axioms Tutte.wrap_equal_reachable
#print axioms Tutte.wrap_lt
#print axioms Tutte.cycleComponentLabel
#print axioms Tutte.cycleLabel_bijective
#print axioms Tutte.cycle_component_count
