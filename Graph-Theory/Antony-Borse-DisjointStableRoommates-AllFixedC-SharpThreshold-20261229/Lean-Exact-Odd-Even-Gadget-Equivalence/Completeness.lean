import ColorBuild
namespace Roommates
variable {I W : Type*} {R c s : ℕ}
variable (S : Source I W) (A : W→Finset (Fin c))

theorem raw_transfer_top_bottom (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hcs : 2*s≤c) (i j : I) (he : S.src (S.flip i)=S.src j) (p : Fin c) (hp : p.val<s) :
    rawColor S A hA head i p=rawColor S A hA head j p.rev := by
  have hp' : ¬p.rev.val<s := by have h:=Fin.val_rev p; have h0:=p.isLt; omega
  have hrev : p.rev.rev.val<s := by rw [Fin.rev_rev]; exact hp
  rw [raw_top S A hA head i p hp,raw_bottom S A hA head j p.rev hp' hrev]
  apply pick_congr
  · rw [he]
  · apply Fin.ext; simp

theorem raw_middle_shared_odd (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hcs : c=2*s+1) (i : I) (p : Fin c) (ht : ¬p.val<s) (hb : ¬p.rev.val<s) :
    rawColor S A hA head i p=rawColor S A hA head (S.flip i) p.rev := by
  have hpr : ¬p.rev.rev.val<s := by rw [Fin.rev_rev]; exact ht
  rw [raw_mid S A hA head i p ht hb,raw_mid S A hA head (S.flip i) p.rev hb hpr]
  apply pick_congr
  · exact (unused_flip S A i).symm
  · apply Fin.ext
    have h1:=midIndex_lt head i p ht hb
    have h2:=midIndex_lt head (S.flip i) p.rev hb hpr
    omega

theorem raw_middle_shared_even (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (i : I) (p : Fin c) (ht : ¬p.val<s) (hb : ¬p.rev.val<s) :
    rawColor S A hA head i p=rawColor S A hA head (S.flip i) p.rev := by
  have hpr : ¬p.rev.rev.val<s := by rw [Fin.rev_rev]; exact ht
  rw [raw_mid S A hA head i p ht hb,raw_mid S A hA head (S.flip i) p.rev hb hpr]
  apply pick_congr
  · exact (unused_flip S A i).symm
  · apply Fin.ext
    change midIndex (s:=s) head i p=midIndex (s:=s) head (S.flip i) p.rev
    unfold midIndex
    have hi:=hh i
    by_cases h : head i=1
    · have h' : head (S.flip i)≠1 := by omega
      simp only [if_pos h,if_neg h',Fin.rev_rev]
    · have h' : head (S.flip i)=1 := by omega
      simp only [if_neg h,if_pos h']

theorem odd_shared (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (hcs : c=2*s+1)
    (v : I×ZMod R) (r : Fin c) :
    rawColor S A hA head v.1 r=rawColor S A hA head (oddNbr S s v r).1 r.rev := by
  by_cases ht : r.val<s
  · rw [oddNbr,if_pos ht]
    exact raw_transfer_top_bottom S A hA head (by omega) v.1 _ (S.next_same (S.flip v.1)).symm r ht
  · by_cases hb : r.rev.val<s
    · rw [oddNbr,if_neg ht,if_pos hb]
      symm
      have he:=raw_transfer_top_bottom S A hA head (by omega) (S.flip (S.next.symm v.1)) v.1 (by rw [S.flip_invol,S.prev_same]) r.rev hb
      rwa [Fin.rev_rev] at he
    · rw [oddNbr,if_neg ht,if_neg hb]
      exact raw_middle_shared_odd S A hA head hcs v.1 r ht hb

theorem even_shared (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hcs : c=2*s+2)
    (v : I×ZMod R) (r : Fin c) :
    rawColor S A hA head v.1 r=rawColor S A hA head (evenNbr S head s v r).1 r.rev := by
  by_cases ht : r.val<s
  · rw [evenNbr,if_pos ht]
    exact raw_transfer_top_bottom S A hA head (by omega) v.1 _ (S.next_same (S.flip v.1)).symm r ht
  · by_cases hb : r.rev.val<s
    · rw [evenNbr,if_neg ht,if_pos hb]
      symm
      have he:=raw_transfer_top_bottom S A hA head (by omega) (S.flip (S.next.symm v.1)) v.1 (by rw [S.flip_invol,S.prev_same]) r.rev hb
      rwa [Fin.rev_rev] at he
    · rw [evenNbr,if_neg ht,if_neg hb]
      split_ifs
      all_goals exact raw_middle_shared_even S A hA head hh v.1 r ht hb

noncomputable def oddColoring (hA : KneserColoring S.src S.flip c s A) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    Coloring (oddInstance (R:=R) S hcs hs0 hR) :=
  ⟨fun v=>rankEquiv S A hA (fun _=>0) v.1,odd_shared S A hA (fun _=>0) hcs⟩

noncomputable def evenColoring (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hcs : c=2*s+2) (hR : s<R) (hR1 : 1<R) :
    Coloring (evenInstance (R:=R) S head hh hcs hR hR1) :=
  ⟨fun v=>rankEquiv S A hA head v.1,even_shared S A hA head hh hcs⟩

-- Prefix equality from exact matching colors of every lower rank.
theorem prefix_from_rank_agreement {V : Type*} {G : Instance V c} (C : Coloring G) (v : V) (r : Fin c)
    (h : ∀ p : Fin c,p<r→C.col v p=C.col (G.nbr v r) p.rev) :
    better C v r=worse C (G.nbr v r) r.rev := by
  ext j
  simp only [better,worse,Finset.mem_image,Finset.mem_Iio,Finset.mem_Ioi]
  constructor
  · rintro ⟨p,hp,he⟩
    exact ⟨p.rev,Fin.rev_lt_rev.mpr hp,(h p hp).symm.trans he⟩
  · rintro ⟨p,hp,he⟩
    have hp' : p.rev<r := by have hh:=Fin.rev_lt_rev.mpr hp; simpa only [Fin.rev_rev] using hh
    refine ⟨p.rev,hp',?_⟩
    rw [h _ hp',Fin.rev_rev,he]

theorem low_prefix_suffices {V : Type*} {G : Instance V c} (C : Coloring G)
    (hc : c≤2*s+2)
    (h : ∀ v r : _,(r:Fin c).val≤s → better C v r=worse C (G.nbr v r) r.rev) :
    ∀ h,Stable G (colorMatching C h) := by
  intro j
  refine ⟨color_matching C j,?_⟩
  intro v r hb
  by_cases hr : r.val≤s
  · exact (no_block_iff_prefix C v r).2 (h v r hr) j hb
  · have hrv : r.rev.val≤s := by have hh:=Fin.val_rev r; have hrr:=r.isLt; omega
    have revblock : Prefers (colorMatching C j) (G.nbr v r) r.rev ∧
        Prefers (colorMatching C j) (G.nbr (G.nbr v r) r.rev) r.rev.rev := by
      rw [G.back,Fin.rev_rev]
      exact hb.symm
    exact (no_block_iff_prefix C (G.nbr v r) r.rev).2 (h _ _ hrv) j revblock

theorem odd_actual_complete (hA : KneserColoring S.src S.flip c s A) (hcs : c=2*s+1)
    (hs0 : 0<s) (hR : s<R) :
    ∃ m,DisjointFamily (oddInstance (R:=R) S hcs hs0 hR) m := by
  let C:=oddColoring (R:=R) S A hA hcs hs0 hR
  refine ⟨colorMatching C,⟨low_prefix_suffices (s:=s) C (by omega) ?_,color_disjoint C⟩⟩
  intro v r hr
  apply prefix_from_rank_agreement
  intro p hp
  have hp' : p.val<s := by have hh:=Fin.lt_def.mp hp; omega
  change rawColor S A hA (fun _=>0) v.1 p=
    rawColor S A hA (fun _=>0) (oddNbr S s v r).1 p.rev
  by_cases hrt : r.val<s
  · rw [oddNbr,if_pos hrt]
    exact raw_transfer_top_bottom S A hA _ (by omega) v.1 _ (S.next_same (S.flip v.1)).symm p hp'
  · have hrv : ¬r.rev.val<s := by have h:=Fin.val_rev r; have h0:=r.isLt; omega
    rw [oddNbr,if_neg hrt,if_neg hrv]
    exact raw_transfer_top_bottom S A hA _ (by omega) v.1 (S.flip v.1) rfl p hp'

theorem even_actual_complete (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hcs : c=2*s+2)
    (hR : s<R) (hR1 : 1<R) :
    ∃ m,DisjointFamily (evenInstance (R:=R) S head hh hcs hR hR1) m := by
  let C:=evenColoring (R:=R) S A hA head hh hcs hR hR1
  refine ⟨colorMatching C,⟨low_prefix_suffices (s:=s) C (by omega) ?_,color_disjoint C⟩⟩
  intro v r hr
  apply prefix_from_rank_agreement
  intro p hp
  have hp' : p.val<s := by have hh:=Fin.lt_def.mp hp; omega
  change rawColor S A hA head v.1 p=rawColor S A hA head (evenNbr S head s v r).1 p.rev
  by_cases hrt : r.val<s
  · rw [evenNbr,if_pos hrt]
    exact raw_transfer_top_bottom S A hA head (by omega) v.1 _ (S.next_same (S.flip v.1)).symm p hp'
  · have hrv : ¬r.rev.val<s := by have h:=Fin.val_rev r; have h0:=r.isLt; omega
    have hre : r.val=s := by omega
    rw [evenNbr,if_neg hrt,if_neg hrv,if_pos hre]
    exact raw_transfer_top_bottom S A hA head (by omega) v.1 (S.flip v.1) rfl p hp'

end Roommates
#print axioms Roommates.raw_transfer_top_bottom
#print axioms Roommates.raw_middle_shared_odd
#print axioms Roommates.raw_middle_shared_even
#print axioms Roommates.odd_shared
#print axioms Roommates.even_shared
#print axioms Roommates.oddColoring
#print axioms Roommates.evenColoring
#print axioms Roommates.prefix_from_rank_agreement
#print axioms Roommates.low_prefix_suffices
#print axioms Roommates.odd_actual_complete
#print axioms Roommates.even_actual_complete
