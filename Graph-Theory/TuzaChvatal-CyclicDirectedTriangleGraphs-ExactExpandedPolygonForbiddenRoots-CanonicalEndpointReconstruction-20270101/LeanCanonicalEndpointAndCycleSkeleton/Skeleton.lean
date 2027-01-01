import CycleIndices
namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
theorem next_next_ne (n:ℕ) (hn:3≤n) (i:Fin n) :
    nextIndex n (by omega) (nextIndex n (by omega) i)≠i := by
  intro h
  have hh:=congrArg Fin.val h
  rw [nextIndex_cases,nextIndex_cases] at hh
  split at hh <;> split at hh <;> omega
omit [DecidableEq V] in theorem induced_cycle_shared_arcs (n:ℕ) (hn:5≤n) (T:Fin n→Finset (Arc V))
    (hAdj:∀ i j,i≠j→(intersects (T i) (T j)↔cycleAdjLinear n i j)) :
    ∃ e:Fin n→Arc V,Function.Injective e∧∀ i,e i∈T i∧e i∈T (nextIndex n (by omega) i) := by
  classical
  let next := nextIndex n (show 0<n by omega)
  have he:∀ i,∃ e,e∈T i∧e∈T (next i) := by
    intro i
    exact (hAdj i (next i) (next_ne n (by omega) i)).mpr (cycleAdj_next n (by omega) i)
  choose e he using he
  refine ⟨e,?_,he⟩
  intro i j h
  by_contra hij
  have hine:i≠next i:=next_ne n (by omega) i
  have hjne:j≠next j:=next_ne n (by omega) j
  have hshare : intersects (T i) (T j):=⟨e i,(he i).1,h.symm▸(he j).1⟩
  have hijadj:cycleAdjLinear n i j:=(hAdj i j hij).mp hshare
  by_cases heq:j=next i
  · have hini:i≠next j:=by rw [heq]; exact Ne.symm (next_next_ne n (by omega) i)
    have hiJ:intersects (T i) (T (next j)):=⟨e i,(he i).1,h.symm▸(he j).2⟩
    exact cycleAdj_no_triangle n (by omega) i j (next j) hijadj
      ((hAdj i (next j) hini).mp hiJ) (cycleAdj_next n (by omega) j)
  · have hnj:intersects (T (next i)) (T j):=⟨e i,(he i).2,h.symm▸(he j).1⟩
    exact cycleAdj_no_triangle n (by omega) i (next i) j (cycleAdj_next n (by omega) i)
      hijadj ((hAdj (next i) j (Ne.symm heq)).mp hnj)
theorem induced_cycle_private_arcs (n:ℕ) (hn:5≤n) (T:Fin n→Finset (Arc V))
    (hT:∀ i,cyclic (T i)) (hTi:Function.Injective T)
    (hAdj:∀ i j,i≠j→(intersects (T i) (T j)↔cycleAdjLinear n i j)) :
    ∃ e p:Fin n→Arc V,Function.Injective e ∧ Function.Injective p ∧
      (∀ i j,p i≠e j) ∧ ∀ i,T i={e (prevIndex n (by omega) i),e i,p i} := by
  classical
  let next:=nextIndex n (show 0<n by omega)
  let prev:=prevIndex n (show 0<n by omega)
  obtain ⟨e,heinj,he⟩:=induced_cycle_shared_arcs n hn T hAdj
  have heprev:∀ i,e (prev i)∈T i:=by
    intro i
    have h:next (prev i)=i:=next_prev n (by omega) i
    have hh: e (prev i)∈T (next (prev i)):=(he (prev i)).2
    rw [h] at hh
    exact hh
  have hprevne:∀ i,prev i≠i:=by
    intro i h
    have hh:=next_prev n (by omega) i
    change next (prev i)=i at hh
    rw [h] at hh
    exact next_ne n (by omega) i hh.symm
  have hchoice:∀ i,∃ p,p∈T i∧p≠e i∧p≠e (prev i) := by
    intro i
    by_contra! h
    have hh:T i⊆{e i,e (prev i)}:=by
      intro x hx
      simp only [mem_insert,mem_singleton]
      by_contra! hne
      exact hne.2 (h x hx hne.1)
    have hc:=card_le_card hh
    rw [cyclic_card _ (hT i)] at hc
    have h2:({e i,e (prev i)}:Finset (Arc V)).card≤2:=by
      calc _≤({e (prev i)}:Finset (Arc V)).card+1:=card_insert_le _ _
           _=2:=by simp
    omega
  choose p hp using hchoice
  have hprivate:∀ i j,i≠j→p i∉T j := by
    intro i j hij hmem
    have hadj:cycleAdjLinear n i j:=(hAdj i j hij).mp ⟨p i,(hp i).1,hmem⟩
    rcases (cycleAdj_iff_next_or_prev n (by omega) i j).mp hadj with hnext|hprev
    · change j=next i at hnext
      subst j
      exact (hp i).2.1 (two_cycles_share_unique _ _ (hT i) (hT (next i))
        (fun h=>hij (hTi h)) _ _ (hp i).1 hmem (he i).1 (he i).2)
    · change j=prev i at hprev
      subst j
      exact (hp i).2.2 (two_cycles_share_unique _ _ (hT i) (hT (prev i))
        (fun h=>hij (hTi h)) _ _ (hp i).1 hmem (heprev i) (he (prev i)).1)
  have hp_inj:Function.Injective p:=by
    intro i j heq
    by_contra hij
    exact hprivate i j hij (heq.symm▸(hp j).1)
  have hdisj:∀ i j,p i≠e j:=by
    intro i j heq
    by_cases hij:i=j
    · subst j
      exact (hp i).2.1 heq
    · exact hprivate i j hij (heq.symm▸(he j).1)
  refine ⟨e,p,heinj,hp_inj,hdisj,?_⟩
  intro i
  apply eq_of_subset_of_card_le _ _
  · intro x hx
    by_contra hnmem
    have hs : ({e (prev i),e i,p i}:Finset (Arc V))⊆T i:=by
      intro y hy
      simp only [mem_insert,mem_singleton] at hy
      rcases hy with rfl|rfl|rfl
      · exact heprev i
      · exact (he i).1
      · exact (hp i).1
    have hcard:=card_le_card (insert_subset_iff.mpr ⟨hx,hs⟩)
    rw [card_insert_of_notMem hnmem] at hcard
    have hEn:e (prev i)≠e i:=fun h=>hprevne i (heinj h)
    have hcard3:({e (prev i),e i,p i}:Finset (Arc V)).card=3:=by
      simp [hEn,Ne.symm (hp i).2.1,Ne.symm (hp i).2.2]
    rw [hcard3,cyclic_card _ (hT i)] at hcard
    omega
  · change ({e (prev i),e i,p i}:Finset (Arc V)).card≤(T i).card
    have hEn:e (prev i)≠e i:=fun h=>hprevne i (heinj h)
    rw [cyclic_card _ (hT i)]
    simp [hEn,Ne.symm (hp i).2.1,Ne.symm (hp i).2.2]
end TuzaCyclic

#print axioms TuzaCyclic.next_next_ne
#print axioms TuzaCyclic.induced_cycle_shared_arcs
#print axioms TuzaCyclic.induced_cycle_private_arcs
