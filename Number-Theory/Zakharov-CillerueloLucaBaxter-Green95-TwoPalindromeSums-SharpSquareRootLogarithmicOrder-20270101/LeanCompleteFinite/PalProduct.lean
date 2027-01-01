import PalFree
namespace Palindrome
open scoped BigOperators

variable {ι:Type*} [Fintype ι]

def allowedEquiv (g:ℕ) (A:ι → Finset (Fin g)):
    {f:ι → Fin g // ∀ i,f i∈A i} ≃ (∀ i,{a:Fin g // a∈A i}) where
  toFun f i:=⟨f.val i,f.property i⟩
  invFun f:=⟨fun i=>(f i).val,fun i=>(f i).property⟩
  left_inv _:=rfl
  right_inv f:=by funext i; rfl

theorem allowed_card (g:ℕ) (A:ι → Finset (Fin g)):
    Nat.card {f:ι → Fin g // ∀ i,f i∈A i}=∏i, (A i).card:=by
  classical
  rw [Nat.card_congr (allowedEquiv g A),Nat.card_eq_fintype_card,Fintype.card_pi]
  simp

theorem allowed_intersection (g:ℕ) (A B:ι → Finset (Fin g)):
    Nat.card {f:ι → Fin g // (∀ i,f i∈A i)  ∧  (∀ i,f i∈B i)}=
      ∏i,(A i∩B i).card:=by
  let e:{f:ι → Fin g // (∀ i,f i∈A i)  ∧  (∀ i,f i∈B i)}≃{f:ι → Fin g // ∀ i,f i∈A i∩B i}:=
    Equiv.subtypeEquivRight (fun f=>by simp only [Finset.mem_inter]; exact ⟨fun h i=>⟨h.1 i,h.2 i⟩,fun h=>⟨fun i=>(h i).1,fun i=>(h i).2⟩⟩)
  rw [Nat.card_congr e,allowed_card]

theorem allowed_three_class (g:ℕ) (S T:Finset ι) [DecidableEq ι] (hST:Disjoint S T)
    (A B:Finset (Fin g)):
    Nat.card {f:ι → Fin g // ∀ i, f i∈ (if i∈S then A else if i∈T then B else Finset.univ)}=
      A.card^S.card * B.card^T.card * g^(Fintype.card ι-S.card-T.card):=by
  classical
  rw [allowed_card]
  let U:=Finset.univ \ (S∪T)
  have hSU:Disjoint S U:=by exact Finset.disjoint_left.mpr (fun i hi hU=> (Finset.mem_sdiff.mp hU).2 (Finset.mem_union_left T hi))
  have hTU:Disjoint T U:=by exact Finset.disjoint_left.mpr (fun i hi hU=> (Finset.mem_sdiff.mp hU).2 (Finset.mem_union_right S hi))
  have hu:Disjoint (S∪T) U:=Finset.disjoint_sdiff
  have hcover:(S∪T)∪U=Finset.univ:=Finset.union_sdiff_of_subset (Finset.subset_univ _)
  conv_lhs=> rw [←hcover,Finset.prod_union hu,Finset.prod_union hST]
  have HS:∏i∈S,(if i∈S then A else if i∈T then B else Finset.univ).card=A.card^S.card:=by
    rw [←Finset.prod_const]
    exact Finset.prod_congr rfl (fun i hi=>by simp [hi])
  have HT:∏i∈T,(if i∈S then A else if i∈T then B else Finset.univ).card=B.card^T.card:=by
    rw [←Finset.prod_const]
    exact Finset.prod_congr rfl (fun i hi=>by simp [hi,show i∉S from fun h=>Finset.disjoint_left.mp hST h hi])
  have HU:∏i∈U,(if i∈S then A else if i∈T then B else Finset.univ).card=g^U.card:=by
    rw [←Finset.prod_const]
    exact Finset.prod_congr rfl (fun i hi=>by simp [show i∉S from fun h=>Finset.disjoint_left.mp hSU h hi,show i∉T from fun h=>Finset.disjoint_left.mp hTU h hi])
  rw [HS,HT,HU]
  have hc:U.card=Fintype.card ι-S.card-T.card:=by
    have H:=Finset.card_union_of_disjoint hu
    rw [hcover,Finset.card_union_of_disjoint hST,Finset.card_univ] at H
    omega
  rw [hc]

end Palindrome
#print axioms Palindrome.allowed_three_class
#print axioms Palindrome.allowed_card
#print axioms Palindrome.allowed_intersection
