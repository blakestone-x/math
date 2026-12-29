import Orientation
namespace Roommates
open Finset
variable {W : Type*} [Fintype W] [DecidableEq W]
variable {c s R : ℕ}
variable (H : SimpleGraph W) [DecidableRel H.Adj]

-- Attach a four-cycle at EVERY source vertex (harmless stronger preprocessing).
abbrev AugVertex (W : Type*) := W ⊕ (W×Fin 3)

def augAdj : AugVertex W→AugVertex W→Prop
  | Sum.inl v,Sum.inl w => H.Adj v w
  | Sum.inl v,Sum.inr (w,j) => v=w ∧ (j=0 ∨ j=2)
  | Sum.inr (w,j),Sum.inl v => v=w ∧ (j=0 ∨ j=2)
  | Sum.inr (v,i),Sum.inr (w,j) => v=w ∧ (i.val+1=j.val ∨ j.val+1=i.val)

def augment : SimpleGraph (AugVertex W) where
  Adj := augAdj H
  symm := by
    intro a b h
    cases a with
    | inl v =>
      cases b with
      | inl w => exact H.symm h
      | inr p => exact h
    | inr p =>
      cases b with
      | inl w => exact h
      | inr q =>
        obtain ⟨hp,hq⟩:=h
        exact ⟨hp.symm,hq.symm⟩
  loopless := ⟨by
    intro a h
    cases a with
    | inl v => exact H.loopless.irrefl _ h
    | inr p =>
      obtain ⟨_,hh⟩:=h
      omega⟩

instance augmentAdjDecidable : DecidableRel (augment H).Adj := fun a b=>by
  change Decidable (augAdj H a b)
  cases a <;> cases b <;> unfold augAdj <;> infer_instance

theorem degree_at_least_two_of_neighbors {U : Type*} [Fintype U] [DecidableEq U]
    (G : SimpleGraph U) [DecidableRel G.Adj] (v a b : U)
    (ha : G.Adj v a) (hb : G.Adj v b) (hne : a≠b) : 2≤G.degree v := by
  have hsub : {a,b}⊆G.neighborFinset v := by
    intro x hx
    rw [Finset.mem_insert,Finset.mem_singleton] at hx
    rcases hx with he|he
    · subst x; exact (G.mem_neighborFinset v a).2 ha
    · subst x; exact (G.mem_neighborFinset v b).2 hb
  have h:=Finset.card_le_card hsub
  have hcard : ({a,b}:Finset U).card=2 := by simp [hne]
  rw [hcard,SimpleGraph.card_neighborFinset_eq_degree] at h
  exact h

theorem augment_min_degree : ∀ v,2≤(augment H).degree v := by
  intro v
  cases v with
  | inl w =>
    apply degree_at_least_two_of_neighbors (augment H) (Sum.inl w) (Sum.inr (w,0)) (Sum.inr (w,2))
    · exact ⟨rfl,Or.inl rfl⟩
    · exact ⟨rfl,Or.inr rfl⟩
    · intro h; have he:=congrArg Prod.snd (Sum.inr.inj h); exact (by decide : (0:Fin 3)≠2) he
  | inr p =>
    obtain ⟨w,j⟩:=p
    rcases (show j=0∨j=1∨j=2 by omega) with h|h|h
    · subst j
      apply degree_at_least_two_of_neighbors (augment H) _ (Sum.inl w) (Sum.inr (w,1))
      · exact ⟨rfl,Or.inl rfl⟩
      · exact ⟨rfl,Or.inl rfl⟩
      · exact Sum.inl_ne_inr
    · subst j
      apply degree_at_least_two_of_neighbors (augment H) _ (Sum.inr (w,0)) (Sum.inr (w,2))
      · exact ⟨rfl,Or.inr rfl⟩
      · exact ⟨rfl,Or.inl rfl⟩
      · intro h; have he:=congrArg Prod.snd (Sum.inr.inj h); exact (by decide : (0:Fin 3)≠2) he
    · subst j
      apply degree_at_least_two_of_neighbors (augment H) _ (Sum.inl w) (Sum.inr (w,1))
      · exact ⟨rfl,Or.inr rfl⟩
      · exact ⟨rfl,Or.inr rfl⟩
      · exact Sum.inl_ne_inr

theorem kneser_neighbor {c s : ℕ} (hcs : 2*s≤c) (A : Finset (Fin c)) (ha : A.card=s) :
    ∃ B : Finset (Fin c),B.card=s ∧ Disjoint A B := by
  have hu : (univ\A).card=c-s := by rw [card_sdiff,inter_univ,card_univ,Fintype.card_fin,ha]
  obtain ⟨B,hB,hbc⟩:=Finset.exists_subset_card_eq (s:=univ\A) (n:=s) (by omega)
  refine ⟨B,hbc,Finset.disjoint_left.2 ?_⟩
  intro a ham hbm
  exact (Finset.mem_sdiff.mp (hB hbm)).2 ham

noncomputable def augColors {c : ℕ} (A B : W→Finset (Fin c)) : AugVertex W→Finset (Fin c)
  | Sum.inl v => A v
  | Sum.inr (v,j) => if j=1 then A v else B v

omit [Fintype W] [DecidableEq W] [DecidableRel H.Adj] in theorem augment_kneser_iff {c s : ℕ} (hcs : 2*s≤c) :
    (∃ A,GraphKneserColoring H c s A) ↔ ∃ A,GraphKneserColoring (augment H) c s A := by
  constructor
  · rintro ⟨A,hA⟩
    choose B hB hdis using fun v=>kneser_neighbor hcs (A v) (hA.1 v)
    refine ⟨augColors A B,⟨?_,?_⟩⟩
    · intro v
      cases v with
      | inl w => exact hA.1 w
      | inr p => obtain ⟨w,j⟩:=p; simp only [augColors]; split_ifs; exact hA.1 w; exact hB w
    · intro x y he
      cases x with
      | inl v =>
        cases y with
        | inl w => exact hA.2 v w he
        | inr p =>
          obtain ⟨w,j⟩:=p
          obtain ⟨h,hj⟩:=he
          subst w
          rcases hj with rfl|rfl
          · simpa [augColors] using hdis v
          · simpa [augColors] using hdis v
      | inr p =>
        obtain ⟨v,i⟩:=p
        cases y with
        | inl w =>
          obtain ⟨h,hj⟩:=he
          subst w
          rcases hj with rfl|rfl
          · simpa [augColors] using (hdis v).symm
          · simpa [augColors] using (hdis v).symm
        | inr p =>
          obtain ⟨w,j⟩:=p
          obtain ⟨h,hij⟩:=he
          subst w
          have hcases : (i=1 ∧ j≠1) ∨ (i≠1 ∧ j=1) := by omega
          rcases hcases with ⟨hi,hj⟩|⟨hi,hj⟩
          · simpa [augColors,hi,hj] using hdis v
          · simpa [augColors,hi,hj] using (hdis v).symm
  · rintro ⟨A,hA⟩
    exact ⟨fun v=>A (Sum.inl v),⟨fun v=>hA.1 _,fun v w he=>hA.2 _ _ he⟩⟩


theorem arbitrary_graph_odd (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    (∃ m,DisjointFamily (oddInstance (R:=R) (sourceFromGraph (augment H) (augment_min_degree H)) hcs hs0 hR) m) ↔
      ∃ A,GraphKneserColoring H c s A := by
  rw [graph_odd_exact (augment H) (augment_min_degree H) hcs hs0 hR]
  exact (augment_kneser_iff H (by omega)).symm

theorem arbitrary_graph_cubic [NeZero R] (hR : 1<R) :
    (∃ m,StablePair (oddInstance (R:=R) (s:=1) (c:=3) (sourceFromGraph (augment H) (augment_min_degree H))
      (by decide) (by decide) hR) m) ↔
      ∃ A,GraphKneserColoring H 3 1 A := by
  rw [graph_cubic_exact (augment H) (augment_min_degree H) hR]
  exact (augment_kneser_iff H (by decide)).symm

theorem arbitrary_graph_even [Fact R.Prime] (hcs : c=2*s+2) (hs0 : 0<s) (hR : s<R) (hR1 : 1<R)
    (hdeg : ∀ w,(augment H).degree w<R) :
    (∃ m,DisjointFamily (evenInstance (R:=R) (sourceFromGraph (augment H) (augment_min_degree H))
      (graphHead (augment H) (augment_min_degree H)) (graphHead_flip (augment H) (augment_min_degree H))
      hcs hR hR1) m) ↔ ∃ A,GraphKneserColoring H c s A := by
  rw [graph_even_exact (augment H) (augment_min_degree H) hdeg hcs hs0 hR hR1]
  exact (augment_kneser_iff H (by omega)).symm

end Roommates
#print axioms Roommates.AugVertex
#print axioms Roommates.augAdj
#print axioms Roommates.augment
#print axioms Roommates.augmentAdjDecidable
#print axioms Roommates.degree_at_least_two_of_neighbors
#print axioms Roommates.augment_min_degree
#print axioms Roommates.kneser_neighbor
#print axioms Roommates.augColors
#print axioms Roommates.augment_kneser_iff
#print axioms Roommates.arbitrary_graph_odd
#print axioms Roommates.arbitrary_graph_cubic
#print axioms Roommates.arbitrary_graph_even
