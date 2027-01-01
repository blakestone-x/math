import PalWindow
namespace Palindrome
open scoped BigOperators
noncomputable section
variable {ι:Type*} [Fintype ι]

def coordProbability (g:ℕ) (A:ι → Finset (Fin g)):ℚ:=
  (Nat.card {f:ι → Fin g // ∀ i,f i∈A i}:ℚ)/(g:ℚ)^(Fintype.card ι)

theorem prob_product (g:ℕ) (_hg:0<g) (A:ι → Finset (Fin g)):
    coordProbability g A=∏i,((A i).card:ℚ)/g:=by
  unfold coordProbability
  rw [allowed_card]
  push_cast
  simp [Finset.prod_div_distrib]
  
theorem mask_card_classes [DecidableEq ι] (g:ℕ) (S T:Finset ι) (hST:Disjoint S T)
    (A:ι → Finset (Fin g)) (a b:ℕ)
    (hS:∀ i∈S,(A i).card=a)
    (hT:∀ i∈T,(A i).card=b)
    (hU:∀ i,i∉S → i∉T → (A i).card=g):
    Nat.card {f:ι → Fin g // ∀ i,f i∈A i}=a^S.card*b^T.card*g^(Fintype.card ι-S.card-T.card):=by
  rw [allowed_card]
  let U:=Finset.univ \ (S∪T)
  have hD:Disjoint (S∪T) U:=Finset.disjoint_sdiff
  have hcover:(S∪T)∪U=Finset.univ:=Finset.union_sdiff_of_subset (Finset.subset_univ _)
  conv_lhs=>rw [←hcover,Finset.prod_union hD,Finset.prod_union hST]
  have HS:∏i∈S,(A i).card=a^S.card:=by rw [Finset.prod_congr rfl hS,Finset.prod_const]
  have HT:∏i∈T,(A i).card=b^T.card:=by rw [Finset.prod_congr rfl hT,Finset.prod_const]
  have HU:∏i∈U,(A i).card=g^U.card:=by
    rw [←Finset.prod_const]
    apply Finset.prod_congr rfl
    intro i hi
    exact hU i (fun h=> (Finset.mem_sdiff.mp hi).2 (Finset.mem_union_left T h))
      (fun h=> (Finset.mem_sdiff.mp hi).2 (Finset.mem_union_right S h))
  rw [HS,HT,HU]
  have hc:=Finset.card_union_of_disjoint hD
  rw [hcover,Finset.card_union_of_disjoint hST,Finset.card_univ] at hc
  rw [show U.card=Fintype.card ι-S.card-T.card by omega]

theorem mask_prob_classes [DecidableEq ι] (g:ℕ) (hg:0<g) (S T:Finset ι) (hST:Disjoint S T)
    (A:ι → Finset (Fin g)) (a b:ℕ)
    (hS:∀ i∈S,(A i).card=a)
    (hT:∀ i∈T,(A i).card=b)
    (hU:∀ i,i∉S → i∉T → (A i).card=g):
    coordProbability g A=((a:ℚ)/g)^S.card*((b:ℚ)/g)^T.card:=by
  rw [prob_product g hg]
  let U:=Finset.univ \ (S∪T)
  have hD:Disjoint (S∪T) U:=Finset.disjoint_sdiff
  have hcover:(S∪T)∪U=Finset.univ:=Finset.union_sdiff_of_subset (Finset.subset_univ _)
  conv_lhs=>rw [←hcover,Finset.prod_union hD,Finset.prod_union hST]
  have HS:∏i∈S,((A i).card:ℚ)/g=((a:ℚ)/g)^S.card:=by
    rw [←Finset.prod_const]
    exact Finset.prod_congr rfl (fun i hi=>by rw [hS i hi])
  have HT:∏i∈T,((A i).card:ℚ)/g=((b:ℚ)/g)^T.card:=by
    rw [←Finset.prod_const]
    exact Finset.prod_congr rfl (fun i hi=>by rw [hT i hi])
  have HU:∏i∈U,((A i).card:ℚ)/g=1:=by
    apply Finset.prod_eq_one
    intro i hi
    rw [hU i (fun h=> (Finset.mem_sdiff.mp hi).2 (Finset.mem_union_left T h))
      (fun h=> (Finset.mem_sdiff.mp hi).2 (Finset.mem_union_right S h)),div_self]
    exact_mod_cast (Nat.ne_of_gt hg)
  rw [HS,HT,HU,mul_one]

end
end Palindrome
#print axioms Palindrome.prob_product
#print axioms Palindrome.mask_card_classes
#print axioms Palindrome.mask_prob_classes
