import Sorting.Restrict
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Source §2 structural necessary conditions, stated in matching language. -/
structure Structural (F S : Layer I) : Prop where
  noRepeat : noRepeat F S
  maximalFirst : F.free.card≤1
  isolatedCase : (∃ i,isolated F S i) → F.free.card=1 ∧ S.free.card=1
  twoStickCase : (∃ a b,twoStick F S a b) → F.free.card=0 ∧ S.free.card=2
  ordinaryEnds : (¬∃ i,isolated F S i) → (¬∃ a b,twoStick F S a b) → uniformEnds F S
  noFourStick : ∀ a b,S.mate a=b→a≠b→F.mate a≠a→F.mate b≠b→
    S.mate (F.mate a)=F.mate a→S.mate (F.mate b)=F.mate b→False

omit [Fintype I] [DecidableEq I] in
theorem card_set_finset (U : Finset I) : Fintype.card (↑U:Set I)=U.card := by
  classical
  exact (Fintype.card_congr (Equiv.refl (↑U:Set I) : (↑U:Set I) ≃ ↥U)).trans (Fintype.card_coe U)

theorem closed_four_first_perfect (F : Layer I) (hmax : F.free.card≤1) (U : Finset I)
    (hc : closed F (↑U:Set I)) (hcard : U.card=4) :
    (F.restrict (↑U:Set I) hc).free.card=0 := by
  have h := (F.restrict (↑U:Set I) hc).edge_card_formula
  have h' := (restrict_free_card_le F U hc).trans hmax
  rw [card_set_finset U,hcard] at h
  omega

theorem closed_four_second_perfect (F S : Layer I) (hS : Structural F S) (U : Finset I)
    (hF : closed F (↑U:Set I)) (hT : closed S (↑U:Set I)) (hcard : U.card=4) :
    (S.restrict (↑U:Set I) hT).free.card=0 := by
  classical
  let G := F.restrict (↑U:Set I) hF
  let T := S.restrict (↑U:Set I) hT
  have hG : G.free.card=0 := closed_four_first_perfect F hS.maximalFirst U hF hcard
  have hgp := free_card_zero G hG
  have hT' := T.edge_card_formula
  rw [card_set_finset U,hcard] at hT'
  change T.free.card=0
  by_contra! hn
  have hcases : T.free.card=4∨T.free.card=2 := by omega
  rcases hcases with h4|h2
  · have hfree : T.free=Finset.univ := by
      apply Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
      rw [Finset.card_univ,card_set_finset U,hcard,h4]
    have hfp : ∀ i,T.mate i=i := fun i => (T.mem_free i).1 (hfree.symm ▸ Finset.mem_univ i)
    have hU : Nonempty (↑U:Set I) := Fintype.card_pos_iff.mp (by rw [card_set_finset U,hcard];decide)
    obtain ⟨i⟩ := hU
    let a := (G.edgeAt i).1
    let b := (G.edgeAt i).2
    have he := G.edgeAt_edge i (hgp i)
    have he' : F.edge a.val b.val := (F.restrict_edge (↑U:Set I) hF a b).1 he
    have hstick : twoStick F S a.val b.val := ⟨he',
      (S.restrict_free_iff (↑U:Set I) hT a).1 (hfp a),
      (S.restrict_free_iff (↑U:Set I) hT b).1 (hfp b)⟩
    have hh := (hS.twoStickCase ⟨_,_,hstick⟩).2
    have hle := restrict_free_card_le S U hT
    change T.free.card≤S.free.card at hle
    omega
  · have hc : T.edgeSet.card=1 := by omega
    obtain ⟨p,hp⟩ := Finset.card_eq_one.mp hc
    rcases p with ⟨a,b⟩
    have he : T.edge a b := (T.mem_edgeSet a b).1 (by rw [hp];simp)
    have hnR := restrict_noRepeat F S (↑U:Set I) hF hT hS.noRepeat
    have hag : G.mate a≠a := hgp a
    have hbg : G.mate b≠b := hgp b
    have hga : G.mate a≠b := fun h => hnR a hag (he.1.trans h.symm)
    have hgb : G.mate b≠a := fun h => hnR b hbg ((T.edge_mate a b he).trans h.symm)
    have hfree (i : ↑U) (hi : i≠a) (hj : i≠b) : T.mate i=i := by
      by_contra h
      have hm := T.edgeAt_edge i h
      have hh : T.edgeAt i∈T.edgeSet := (T.mem_edgeSet _ _).2 hm
      rw [hp,Finset.mem_singleton] at hh
      have hin := T.edgeAt_incident i
      rw [hh] at hin
      exact hin.elim (fun h => hi h.symm) (fun h => hj h.symm)
    have hfa := hfree (G.mate a) hag hga
    have hfb := hfree (G.mate b) hgb hbg
    have he' := (S.restrict_edge (↑U:Set I) hT a b).1 he
    exact hS.noFourStick a.val b.val he'.1 he'.2.1
      (fun h => hag (Subtype.ext h)) (fun h => hbg (Subtype.ext h))
      (congrArg Subtype.val hfa) (congrArg Subtype.val hfb)
end Sorting

#print axioms Sorting.Structural
#print axioms Sorting.card_set_finset
#print axioms Sorting.closed_four_first_perfect
#print axioms Sorting.closed_four_second_perfect
