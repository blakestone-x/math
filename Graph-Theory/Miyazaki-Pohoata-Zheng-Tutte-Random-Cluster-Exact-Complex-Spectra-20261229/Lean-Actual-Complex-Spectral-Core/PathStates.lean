import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
namespace Tutte
open Finset
variable {k:ℕ}
def pathState (F:Finset (Fin k)) : SimpleGraph (Fin (k+1)) where
  Adj i j := (∃ a∈F,i=a.castSucc ∧ j=a.succ) ∨ (∃ a∈F,j=a.castSucc ∧ i=a.succ)
  symm := fun _ _ h=>h.symm
  loopless := ⟨by
    intro i h
    rcases h with ⟨a,_,h1,h2⟩|⟨a,_,h1,h2⟩ <;>
      have he:=congrArg Fin.val (h1.symm.trans h2) <;> simp at he⟩

def missing (F:Finset (Fin k)) : Finset (Fin k) := Finset.univ \ F
def cutLabel (F:Finset (Fin k)) (i:Fin (k+1)):ℕ :=
  ((missing F).filter (fun a : Fin k => a.val < i.val)).card

theorem label_adj (F:Finset (Fin k)) {i j:Fin (k+1)} (h:(pathState F).Adj i j) :
    cutLabel F i=cutLabel F j := by
  have hp (a:Fin k) (ha:a∈F) : cutLabel F a.castSucc=cutLabel F a.succ := by
    unfold cutLabel
    apply congrArg Finset.card
    ext b
    simp only [mem_filter,Fin.val_castSucc,Fin.val_succ,missing,mem_sdiff,mem_univ,true_and]
    constructor
    · rintro ⟨h1,h2⟩; exact ⟨h1,by omega⟩
    · rintro ⟨h1,h2⟩
      refine ⟨h1,?_⟩
      by_contra! hn
      have he:b=a := Fin.ext (by omega)
      exact h1 (he ▸ ha)
  rcases h with ⟨a,ha,rfl,rfl⟩|⟨a,ha,rfl,rfl⟩
  · exact hp a ha
  · exact (hp a ha).symm

theorem reachable_label (F:Finset (Fin k)) {i j:Fin (k+1)} (h:(pathState F).Reachable i j) :
    cutLabel F i=cutLabel F j := by
  rw [SimpleGraph.reachable_iff_reflTransGen] at h
  induction h with
  | refl => rfl
  | tail _ ha ih => exact ih.trans (label_adj F ha)

theorem label_mono (F:Finset (Fin k)) {i j:Fin (k+1)} (h:i.val≤j.val) :
    cutLabel F i≤cutLabel F j := by
  unfold cutLabel
  apply card_le_card
  intro a ha
  have hh:=mem_filter.mp ha
  exact mem_filter.mpr ⟨hh.1,hh.2.trans_le h⟩

theorem same_label_interval (F:Finset (Fin k)) {i j:Fin (k+1)} (hi:i.val≤j.val)
    (he:cutLabel F i=cutLabel F j) :
    ∀ a:Fin k,i.val≤a.val→a.val<j.val→a∈F := by
  intro a ha hj
  by_contra hn
  have hsub:(missing F).filter (fun a : Fin k => a.val < i.val) ⊆ (missing F).filter (fun a : Fin k => a.val < j.val) := by
    intro b hb
    have h:=mem_filter.mp hb
    exact mem_filter.mpr ⟨h.1,h.2.trans_le hi⟩
  have hmem:a∈(missing F).filter (fun a : Fin k => a.val < j.val) := by simp [missing,hn,hj]
  have hnot:a∉(missing F).filter (fun a : Fin k => a.val < i.val) := by simp [missing,ha.not_gt]
  have hstrict:((missing F).filter (fun a : Fin k => a.val < i.val)).card<((missing F).filter (fun a : Fin k => a.val < j.val)).card :=
    card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub,by intro h; exact hnot (h ▸ hmem)⟩)
  exact hstrict.ne he

theorem interval_reachable (F:Finset (Fin k)) (i j:Fin (k+1)) (hi:i.val≤j.val)
    (h:∀ a:Fin k,i.val≤a.val→a.val<j.val→a∈F) :
    (pathState F).Reachable i j := by
  induction hj:j.val using Nat.strongRecOn generalizing j with
  | ind d ih =>
    by_cases he:i=j
    · subst j; exact SimpleGraph.Reachable.rfl
    · have hlt:i.val<j.val:=lt_of_le_of_ne hi (fun h=>he (Fin.ext h))
      let a:Fin k:=⟨j.val-1,by omega⟩
      have ha:a∈F:=h a (by dsimp [a]; omega) (by dsimp [a]; omega)
      have hc:a.succ=j:=Fin.ext (by dsimp [a]; omega)
      have hp: (pathState F).Reachable i a.castSucc := ih a.val (by dsimp [a]; omega) a.castSucc
         (by dsimp [a]; omega) (fun b hb hb' =>h b hb (by dsimp [a] at hb' ⊢; omega)) rfl
      have hab:(pathState F).Adj a.castSucc j:=Or.inl ⟨a,ha,rfl,hc.symm⟩
      exact hp.trans hab.reachable

theorem reachable_iff_label (F:Finset (Fin k)) (i j:Fin (k+1)) :
    (pathState F).Reachable i j ↔ cutLabel F i=cutLabel F j := by
  constructor
  · exact reachable_label F
  · intro he
    rcases le_total i.val j.val with hij|hji
    · exact interval_reachable F i j hij (same_label_interval F hij he)
    · exact (interval_reachable F j i hji (same_label_interval F hji he.symm)).symm

theorem endpoints_connected (F:Finset (Fin k)) :
    (pathState F).Reachable 0 (Fin.last k) ↔ F=Finset.univ := by
  rw [reachable_iff_label]
  have h0:cutLabel F 0=0:=by simp [cutLabel]
  have hk:cutLabel F (Fin.last k)=(missing F).card:=by
    unfold cutLabel
    apply congrArg Finset.card
    ext a
    simp
  rw [h0,hk,eq_comm,card_eq_zero]
  simp [missing]

end Tutte

#print axioms Tutte.pathState
#print axioms Tutte.missing
#print axioms Tutte.cutLabel
#print axioms Tutte.label_adj
#print axioms Tutte.reachable_label
#print axioms Tutte.label_mono
#print axioms Tutte.same_label_interval
#print axioms Tutte.interval_reachable
#print axioms Tutte.reachable_iff_label
#print axioms Tutte.endpoints_connected
