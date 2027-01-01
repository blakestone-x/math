import PalGlobal
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (L R:ℕ):Fintype (Coords L R):=inferInstanceAs (Fintype (Fin L ⊕ Fin R))
local instance (L R:ℕ):DecidableEq (Coords L R):=inferInstanceAs (DecidableEq (Fin L ⊕ Fin R))

theorem mid_cross_disjoint (L R d j k:ℕ) (hjk:j+d+1 ≤ k):
    Disjoint (Mid L R d j) (Mid L R d k)  ∧ 
    Disjoint (Mid L R d j) (Bound L R d k)  ∧ 
    Disjoint (Bound L R d j) (Mid L R d k):=by
  refine ⟨?_,?_,?_⟩
  · apply Finset.disjoint_left.mpr
    intro i hj hk
    rcases i with i|i
    · rw [mid_inl] at hj hk; omega
    · exact mid_inr L R d j i hj
  · apply Finset.disjoint_left.mpr
    intro i hj hk
    rcases i with i|i
    · rw [mid_inl] at hj; rw [bound_inl] at hk; omega
    · exact mid_inr L R d j i hj
  · apply Finset.disjoint_left.mpr
    intro i hj hk
    rcases i with i|i
    · rw [bound_inl] at hj; rw [mid_inl] at hk; omega
    · exact mid_inr L R d k i hk

theorem union_bound_mid_disjoint (L R d j k:ℕ) (hjk:j+d+1 ≤ k):
    Disjoint (Bound L R d j∪Bound L R d k) (Mid L R d j∪Mid L R d k):=by
  have H:=mid_cross_disjoint L R d j k hjk
  apply Finset.disjoint_left.mpr
  intro i hi hj
  rcases Finset.mem_union.mp hi with hi|hi <;> rcases Finset.mem_union.mp hj with hj|hj
  · exact Finset.disjoint_left.mp (bound_mid_disjoint L R d j) hi hj
  · exact Finset.disjoint_left.mp H.2.2 hi hj
  · exact Finset.disjoint_left.mp H.2.1 hj hi
  · exact Finset.disjoint_left.mp (bound_mid_disjoint L R d k) hi hj

theorem boundary_inter_far (L R d j k:ℕ) (hjk:j+d+2 ≤ k):
    Disjoint (Bound L R d j) (Bound L R d k):=by
  apply Finset.disjoint_left.mpr
  intro i hj hk
  rcases i with i|i
  · rw [bound_inl] at hj hk; omega
  · rw [bound_inr] at hj hk; omega

theorem boundary_inter_adjacent (L R d j:ℕ) (hd:0<d) (hL:j+(d+1)+d+1 ≤ L):
    (Bound L R d j∩Bound L R d (j+d+1)).card=1:=by
  let a:Coords L R:=Sum.inl ⟨j+d,by omega⟩
  have H:Bound L R d j∩Bound L R d (j+d+1)={a}:=by
    ext i
    rcases i with i|i
    · rw [Finset.mem_inter,bound_inl,bound_inl,Finset.mem_singleton]
      simp only [a,Sum.inl.injEq,Fin.ext_iff]
      omega
    · rw [Finset.mem_inter,bound_inr,bound_inr,Finset.mem_singleton]
      simp only [a,Sum.inr_ne_inl]
      constructor
      · rintro ⟨h1,h2⟩; omega
      · intro h; exact False.elim h
  rw [H,Finset.card_singleton]

theorem boundary_inter_adjacent_zero (L R j:ℕ) (hL:j+2 ≤ L) (hR:j+2 ≤ R):
    (Bound L R 0 j∩Bound L R 0 (j+1)).card=2:=by
  let a:Coords L R:=Sum.inl ⟨j,by omega⟩
  let b:Coords L R:=Sum.inr ⟨j,by omega⟩
  have H:Bound L R 0 j∩Bound L R 0 (j+1)={a,b}:=by
    ext i
    rcases i with i|i
    · rw [Finset.mem_inter,bound_inl,bound_inl]
      simp only [a,b,Finset.mem_insert,Finset.mem_singleton,Sum.inl.injEq,Sum.inl_ne_inr,or_false,Fin.ext_iff]
      omega
    · rw [Finset.mem_inter,bound_inr,bound_inr]
      simp only [a,b,Finset.mem_insert,Finset.mem_singleton,Sum.inr.injEq,Sum.inr_ne_inl,false_or,Fin.ext_iff]
      omega
  rw [H]
  simp [a,b]

theorem global_pair_compatible (g L R d j k:ℕ) (hg:2 ≤ g) (_hj:1 ≤ j) (hjk:j+d+1 ≤ k)
    (hL:k+d+1 ≤ L) (_hR:k+1 ≤ R):
    coordProbability g (fun i=>globalMask g L R d j (by omega) i∩globalMask g L R d k (by omega) i)=
      (((g:ℚ)-1)/g)^((Bound L R d j∪Bound L R d k).card)/(g:ℚ)^(2*d):=by
  let S:=Bound L R d j∪Bound L R d k
  let T:=Mid L R d j∪Mid L R d k
  have hST:=union_bound_mid_disjoint L R d j k hjk
  have HC:=mid_cross_disjoint L R d j k hjk
  have hT:T.card=2*d:=by
    dsimp [T]
    rw [Finset.card_union_of_disjoint HC.1,mid_card L R d j (by omega),mid_card L R d k hL]
    omega
  rw [mask_prob_classes g (by omega) S T hST _ (g-1) 1]
  · rw [hT]
    push_cast [show 1 ≤ g by omega]
    rw [show (1/(g:ℚ))^(2*d)=1/(g:ℚ)^(2*d) by rw [div_pow,one_pow]]
    dsimp [S]
    ring
  · intro i hi
    have hM1:i∉Mid L R d j:=fun h=>Finset.disjoint_left.mp hST hi (Finset.mem_union_left _ h)
    have hM2:i∉Mid L R d k:=fun h=>Finset.disjoint_left.mp hST hi (Finset.mem_union_right _ h)
    have hb:=Finset.mem_union.mp hi
    by_cases h1:i∈Bound L R d j <;> by_cases h2:i∈Bound L R d k
    · simp [globalMask,h1,h2,boundaryAllowed_card]
    · simp [globalMask,h1,h2,hM2,boundaryAllowed_card]
    · simp [globalMask,h1,h2,hM1,boundaryAllowed_card]
    · exact False.elim (hb.elim h1 h2)
  · intro i hi
    have hB1:i∉Bound L R d j:=fun h=>Finset.disjoint_left.mp hST (Finset.mem_union_left _ h) hi
    have hB2:i∉Bound L R d k:=fun h=>Finset.disjoint_left.mp hST (Finset.mem_union_right _ h) hi
    have hb:=Finset.mem_union.mp hi
    by_cases h1:i∈Mid L R d j <;> by_cases h2:i∈Mid L R d k
    · simp [globalMask,hB1,hB2,h1,h2]
    · simp [globalMask,hB1,hB2,h1,h2]
    · simp [globalMask,hB1,hB2,h1,h2]
    · exact False.elim (hb.elim h1 h2)
  · intro i hS hT
    have hb1:i∉Bound L R d j:=fun h=>hS (Finset.mem_union_left _ h)
    have hb2:i∉Bound L R d k:=fun h=>hS (Finset.mem_union_right _ h)
    have hm1:i∉Mid L R d j:=fun h=>hT (Finset.mem_union_left _ h)
    have hm2:i∉Mid L R d k:=fun h=>hT (Finset.mem_union_right _ h)
    simp [globalMask,hb1,hb2,hm1,hm2]

theorem global_pair_far (g L R d j k:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hjk:j+d+2 ≤ k)
    (hL:k+d+1 ≤ L) (hR:k+1 ≤ R):
    coordProbability g (fun i=>globalMask g L R d j (by omega) i∩globalMask g L R d k (by omega) i)=
        (((g:ℚ)-1)/g)^8/(g:ℚ)^(2*d):=by
  rw [global_pair_compatible g L R d j k hg hj (by omega) hL hR,
    Finset.card_union_of_disjoint (boundary_inter_far L R d j k hjk),
    bound_card L R d j hj (by omega) (by omega),bound_card L R d k (by omega) hL hR]
  

theorem global_pair_adjacent (g L R d j:ℕ) (hg:2 ≤ g) (hd:0<d) (hj:1 ≤ j)
    (hL:j+(d+1)+d+1 ≤ L) (hR:j+d+2 ≤ R):
    coordProbability g (fun i=>globalMask g L R d j (by omega) i∩globalMask g L R d (j+d+1) (by omega) i)=
        (((g:ℚ)-1)/g)^7/(g:ℚ)^(2*d):=by
  rw [global_pair_compatible g L R d j (j+d+1) hg hj (by omega) hL (by omega)]
  have H:=Finset.card_union_add_card_inter (Bound L R d j) (Bound L R d (j+d+1))
  rw [boundary_inter_adjacent L R d j hd hL,bound_card L R d j hj (by omega) (by omega),
    bound_card L R d (j+d+1) (by omega) hL (by omega)] at H
  rw [show (Bound L R d j∪Bound L R d (j+d+1)).card=7 by omega]

theorem global_pair_adjacent_zero (g L R j:ℕ) (hg:2 ≤ g) (hj:1 ≤ j)
    (hL:j+2 ≤ L) (hR:j+2 ≤ R):
    coordProbability g (fun i=>globalMask g L R 0 j (by omega) i∩globalMask g L R 0 (j+1) (by omega) i)=
        (((g:ℚ)-1)/g)^6:=by
  rw [global_pair_compatible g L R 0 j (j+1) hg hj (by omega) (by omega) hR]
  have H:=Finset.card_union_add_card_inter (Bound L R 0 j) (Bound L R 0 (j+1))
  rw [boundary_inter_adjacent_zero L R j hL hR,bound_card L R 0 j hj (by omega) (by omega),
    bound_card L R 0 (j+1) (by omega) (by omega) hR] at H
  rw [show (Bound L R 0 j∪Bound L R 0 (j+1)).card=6 by omega]
  simp

theorem global_pair_impossible (g L R d j k:ℕ) (hg:2 ≤ g) (hjk:j<k) (hk:k ≤ j+d) (hL:k ≤ L):
    coordProbability g (fun i=>globalMask g L R d j (by omega) i∩globalMask g L R d k (by omega) i)=0:=by
  let i:Coords L R:=Sum.inl ⟨k-1,by omega⟩
  have hB1:i∉Bound L R d j:=by change (Sum.inl (⟨k-1,by omega⟩:Fin L):Coords L R) ∉ Bound L R d j; rw [bound_inl]; change ¬(k-1+1=j∨k-1+1=j+d+1); omega
  have hM1:i∈Mid L R d j:=by
    dsimp [i]; rw [mid_inl]; change j<k-1+1 ∧ k-1+1≤j+d; omega
  have hB2:i∈Bound L R d k:=by
    dsimp [i]; rw [bound_inl]; change k-1+1=k∨k-1+1=k+d+1; omega
  have H:globalMask g L R d j (by omega) i∩globalMask g L R d k (by omega) i=∅:=by
    rw [globalMask,if_neg hB1,if_pos hM1,globalMask,if_pos hB2]
    simp [i,boundaryAllowed]
  rw [prob_product g (by omega)]
  apply Finset.prod_eq_zero (Finset.mem_univ i)
  simp [H]

end
end Palindrome
#print axioms Palindrome.boundary_inter_far
#print axioms Palindrome.boundary_inter_adjacent
#print axioms Palindrome.boundary_inter_adjacent_zero
#print axioms Palindrome.global_pair_compatible
#print axioms Palindrome.global_pair_far
#print axioms Palindrome.global_pair_adjacent
#print axioms Palindrome.global_pair_adjacent_zero
#print axioms Palindrome.global_pair_impossible
