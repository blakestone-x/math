import PalProduct
namespace Palindrome
open scoped BigOperators

def TopDigit (g:ℕ) (hg:0<g):Fin g:=⟨g-1,by omega⟩
def BottomDigit (g:ℕ) (hg:0<g):Fin g:=⟨0,hg⟩

def windowAllowed (g d:ℕ) (hg:0<g) (i:Fin (d+2) ⊕ Fin 2):Finset (Fin g):=
  match i with
  | Sum.inl i=>if i.val=0 ∨ i.val=d+1 then Finset.univ.erase (TopDigit g hg) else {TopDigit g hg}
  | Sum.inr _=>Finset.univ.erase (BottomDigit g hg)

def windowSuccess (g d:ℕ) (f:(Fin (d+2) ⊕ Fin 2) → Fin g):Prop:=
  (∀ i:Fin (d+2), (i.val=0 ∨ i.val=d+1) → (f (Sum.inl i)).val  ≤  g-2)  ∧ 
  (∀ i:Fin (d+2), 1  ≤  i.val → i.val  ≤  d → (f (Sum.inl i)).val=g-1)  ∧ 
  (∀ i:Fin 2,1  ≤  (f (Sum.inr i)).val)

theorem window_iff (g d:ℕ) (hg:2  ≤  g) (f:(Fin (d+2) ⊕ Fin 2) → Fin g):
    windowSuccess g d f ↔ ∀ i, f i∈windowAllowed g d (by omega) i:=by
  constructor
  · intro H i
    rcases i with i|i
    · change f (Sum.inl i)∈(if i.val=0∨i.val=d+1 then Finset.univ.erase (TopDigit g (by omega)) else {TopDigit g (by omega)})
      split
      · rename_i h
        simp only [Finset.mem_erase,Finset.mem_univ,and_true]
        intro he
        have HH:=H.1 i h
        have hv:=congrArg Fin.val he
        dsimp [TopDigit] at hv
        omega
      · rename_i h
        apply Finset.mem_singleton.mpr
        apply Fin.ext
        have :=H.2.1 i (by omega) (by have :=i.isLt; omega)
        exact this
    · simp only [windowAllowed,Finset.mem_erase,Finset.mem_univ,and_true]
      intro he
      have H':=H.2.2 i
      have hv:=congrArg Fin.val he
      dsimp [BottomDigit] at hv
      omega
  · intro H
    refine ⟨?_,?_,?_⟩
    · intro i hi
      have H':=H (Sum.inl i)
      change f (Sum.inl i)∈(if i.val=0∨i.val=d+1 then Finset.univ.erase (TopDigit g (by omega)) else {TopDigit g (by omega)}) at H'
      rw [if_pos hi] at H'
      simp only [Finset.mem_erase,Finset.mem_univ,and_true] at H'
      have hv:(f (Sum.inl i)).val  ≠  g-1:=fun h=>H' (Fin.ext h)
      have :=(f (Sum.inl i)).isLt
      omega
    · intro i h1 h2
      have H':=H (Sum.inl i)
      change f (Sum.inl i)∈(if i.val=0∨i.val=d+1 then Finset.univ.erase (TopDigit g (by omega)) else {TopDigit g (by omega)}) at H'
      rw [if_neg (by omega)] at H'
      simp only [Finset.mem_singleton] at H'
      exact congrArg Fin.val H'
    · intro i
      have H':=H (Sum.inr i)
      simp [windowAllowed] at H'
      have hv:(f (Sum.inr i)).val  ≠  0:=fun h=>H' (Fin.ext h)
      omega

theorem window_card (g d:ℕ) (hg:2  ≤  g):
    Nat.card {f:(Fin (d+2) ⊕ Fin 2) → Fin g // windowSuccess g d f}=(g-1)^4:=by
  classical
  rw [Nat.card_congr (Equiv.subtypeEquivRight (window_iff g d hg)),allowed_card]
  rw [Fintype.prod_sum_type]
  have H1:∏i:Fin (d+2),(windowAllowed g d (by omega) (Sum.inl i)).card=(g-1)^2:=by
    let S:Finset (Fin (d+2)):={⟨0,by omega⟩,⟨d+1,by omega⟩}
    have hS:S.card=2:=by simp [S]
    have H (i:Fin (d+2)):(windowAllowed g d (by omega) (Sum.inl i)).card=(if i∈S then g-1 else 1):=by
      have hi:i∈S↔i.val=0 ∨ i.val=d+1:=by simp only [S,Finset.mem_insert,Finset.mem_singleton,Fin.ext_iff]
      by_cases h:i∈S
      · change (if i.val=0∨i.val=d+1 then Finset.univ.erase (TopDigit g (by omega)) else {TopDigit g (by omega)}).card=_
        rw [if_pos (hi.mp h),if_pos h]
        simp
      · change (if i.val=0∨i.val=d+1 then Finset.univ.erase (TopDigit g (by omega)) else {TopDigit g (by omega)}).card=_
        rw [if_neg (fun h'=>h (hi.mpr h')),if_neg h]
        simp
    simp_rw [H]
    have HP:∏i:Fin (d+2),(if i∈S then g-1 else 1)=∏i∈S,(if i∈S then g-1 else 1):=by
      symm
      apply Finset.prod_subset (Finset.subset_univ _)
      intro i _ hi
      rw [if_neg hi]
    rw [HP,Finset.prod_congr rfl (g:=fun _=>g-1) (fun i hi=>if_pos hi),Finset.prod_const,hS]
  have H2:∏i:Fin 2,(windowAllowed g d (by omega) (Sum.inr i)).card=(g-1)^2:=by
    simp [windowAllowed]
  rw [H1,H2]
  ring

theorem window_probability (g d:ℕ) (hg:2 ≤ g):
    (Nat.card {f:(Fin (d+2) ⊕ Fin 2) → Fin g // windowSuccess g d f}:ℚ)/
      Nat.card ((Fin (d+2) ⊕ Fin 2) → Fin g)=(((g:ℚ)-1)/g)^4/(g:ℚ)^d:=by
  rw [window_card g d hg]
  have H:Nat.card ((Fin (d+2) ⊕ Fin 2) → Fin g)=g^(d+4):=by
    rw [Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_sum]
    simp
  rw [H]
  push_cast [show 1 ≤ g by omega]
  rw [pow_add,div_pow]
  have hG:(g:ℚ) ≠ 0:=by exact_mod_cast (show g ≠ 0 by omega)
  field_simp

end Palindrome
#print axioms Palindrome.window_probability
#print axioms Palindrome.window_iff
#print axioms Palindrome.window_card
