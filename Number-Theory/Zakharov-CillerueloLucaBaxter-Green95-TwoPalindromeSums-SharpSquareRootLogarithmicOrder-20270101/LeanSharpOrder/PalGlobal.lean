import PalMask
namespace Palindrome
open scoped BigOperators
noncomputable section

abbrev Coords (L R:ℕ):Type:=Fin L ⊕ Fin R

local instance (L R:ℕ):Fintype (Coords L R):=inferInstanceAs (Fintype (Fin L ⊕ Fin R))
local instance (L R:ℕ):DecidableEq (Coords L R):=inferInstanceAs (DecidableEq (Fin L ⊕ Fin R))

def Bound (L R d j:ℕ):Finset (Coords L R):=by
  classical
  exact Finset.univ.filter (fun i=>match i with
    | Sum.inl i=>i.val+1=j ∨ i.val+1=j+d+1
    | Sum.inr i=>i.val+1=j ∨ i.val+1=j+1)

def Mid (L R d j:ℕ):Finset (Coords L R):=by
  classical
  exact Finset.univ.filter (fun i=>match i with
    | Sum.inl i=>j < i.val+1  ∧  i.val+1 ≤ j+d
    | Sum.inr _=>False)

theorem bound_inl (L R d j:ℕ) (i:Fin L):
    (Sum.inl i:Coords L R)∈Bound L R d j ↔ i.val+1=j ∨ i.val+1=j+d+1:=by simp [Bound]
theorem bound_inr (L R d j:ℕ) (i:Fin R):
    (Sum.inr i:Coords L R)∈Bound L R d j ↔ i.val+1=j ∨ i.val+1=j+1:=by simp [Bound]
theorem mid_inl (L R d j:ℕ) (i:Fin L):
    (Sum.inl i:Coords L R)∈Mid L R d j ↔ j < i.val+1  ∧  i.val+1 ≤ j+d:=by simp [Mid]
theorem mid_inr (L R d j:ℕ) (i:Fin R):
    (Sum.inr i:Coords L R)∉Mid L R d j:=by simp [Mid]

theorem bound_card (L R d j:ℕ) (hj:1 ≤ j) (hL:j+d+1 ≤ L) (hR:j+1 ≤ R):
    (Bound L R d j).card=4:=by
  let a:Coords L R:=Sum.inl ⟨j-1,by omega⟩
  let b:Coords L R:=Sum.inl ⟨j+d,by omega⟩
  let c:Coords L R:=Sum.inr ⟨j-1,by omega⟩
  let e:Coords L R:=Sum.inr ⟨j,by omega⟩
  have H:Bound L R d j={a,b,c,e}:=by
    ext i
    rcases i with i|i
    · rw [bound_inl]
      simp only [a,b,c,e,Finset.mem_insert,Finset.mem_singleton,Sum.inl.injEq,Sum.inl_ne_inr,or_false,Fin.ext_iff]
      omega
    · rw [bound_inr]
      simp only [a,b,c,e,Finset.mem_insert,Finset.mem_singleton,Sum.inr.injEq,Sum.inr_ne_inl,false_or,Fin.ext_iff]
      omega
  rw [H]
  have hab:a ≠ b:=by intro h; have H:=Sum.inl.inj h; have :=congrArg Fin.val H; dsimp [a,b] at this; omega
  have hce:c ≠ e:=by intro h; have H:=Sum.inr.inj h; have :=congrArg Fin.val H; dsimp [c,e] at this; omega
  have hac:a≠c:=by simp [a,c]
  have hae:a≠e:=by simp [a,e]
  have hbc:b≠c:=by simp [b,c]
  have hbe:b≠e:=by simp [b,e]
  rw [Finset.card_insert_of_notMem (by simp [hab,hac,hae]),Finset.card_insert_of_notMem (by simp [hbc,hbe]),Finset.card_insert_of_notMem (by simp [hce]),Finset.card_singleton]

theorem mid_card (L R d j:ℕ) (hL:j+d+1 ≤ L):
    (Mid L R d j).card=d:=by
  let a:Fin L:=⟨j,by omega⟩
  let b:Fin L:=⟨j+d,by omega⟩
  let e:Fin L ↪ Coords L R:=⟨Sum.inl,Sum.inl_injective⟩
  have H:Mid L R d j=(Finset.Ico a b).map e:=by
    ext i
    rcases i with i|i
    · rw [mid_inl]
      change (j < i.val+1  ∧  i.val+1 ≤ j+d)↔(Sum.inl i:Coords L R)∈(Finset.Ico a b).map e
      rw [Finset.mem_map]
      constructor
      · intro H
        exact ⟨i,Finset.mem_Ico.mpr ⟨by change j ≤ i.val; omega,by change i.val<j+d; omega⟩,rfl⟩
      · rintro ⟨x,hx,he⟩
        have Hx:x=i:=Sum.inl.inj he
        subst x
        obtain ⟨h1,h2⟩:=Finset.mem_Ico.mp hx
        change j ≤ i.val at h1
        change i.val<j+d at h2
        omega
    · rw [iff_false_intro (mid_inr L R d j i)]
      symm
      apply iff_false_intro
      intro H
      obtain ⟨x,_,hx⟩:=Finset.mem_map.mp H
      exact Sum.inl_ne_inr hx
  rw [H,Finset.card_map,Fin.card_Ico]
  change j+d-j=d
  omega

theorem bound_mid_disjoint (L R d j:ℕ):Disjoint (Bound L R d j) (Mid L R d j):=by
  apply Finset.disjoint_left.mpr
  intro i hb hm
  rcases i with i|i
  · rw [bound_inl] at hb; rw [mid_inl] at hm; omega
  · exact mid_inr L R d j i hm

def boundaryAllowed (g L R:ℕ) (hg:0<g) (i:Coords L R):Finset (Fin g):=
  match i with
  | Sum.inl _=>Finset.univ.erase (TopDigit g hg)
  | Sum.inr _=>Finset.univ.erase (BottomDigit g hg)

def globalMask (g L R d j:ℕ) (hg:0<g) (i:Coords L R):Finset (Fin g):=
    if i∈Bound L R d j then boundaryAllowed g L R hg i
    else if i∈Mid L R d j then {TopDigit g hg}
    else Finset.univ

theorem boundaryAllowed_card (g L R:ℕ) (hg:0<g) (i:Coords L R):
    (boundaryAllowed g L R hg i).card=g-1:=by rcases i with i|i <;> simp [boundaryAllowed]

theorem global_probability (g L R d j:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hL:j+d+1 ≤ L) (hR:j+1 ≤ R):
    coordProbability g (globalMask g L R d j (by omega))=(((g:ℚ)-1)/g)^4/(g:ℚ)^d:=by
  rw [mask_prob_classes g (by omega) (Bound L R d j) (Mid L R d j)
      (bound_mid_disjoint L R d j) _ (g-1) 1]
  · rw [bound_card L R d j hj hL hR,mid_card L R d j hL]
    push_cast [show 1 ≤ g by omega]
    rw [show (1/(g:ℚ))^d=1/(g:ℚ)^d by rw [div_pow,one_pow]]
    ring
  · intro i hi
    simp only [globalMask,if_pos hi,boundaryAllowed_card]
  · intro i hi
    rw [globalMask,if_neg (fun h=>Finset.disjoint_left.mp (bound_mid_disjoint L R d j) h hi),if_pos hi,Finset.card_singleton]
  · intro i hi hj
    simp [globalMask,hi,hj]

end
end Palindrome
#print axioms Palindrome.bound_card
#print axioms Palindrome.mid_card
#print axioms Palindrome.bound_mid_disjoint
#print axioms Palindrome.global_probability
