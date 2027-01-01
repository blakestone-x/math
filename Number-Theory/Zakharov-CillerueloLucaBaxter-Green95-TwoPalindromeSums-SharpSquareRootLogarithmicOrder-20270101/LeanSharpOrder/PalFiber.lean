import PalMoment
namespace Palindrome
open scoped BigOperators
noncomputable section

variable {α β:Type*} [DecidableEq β]
def repCount (A:Finset α) (f:α → β) (y:β):ℕ:=(A.filter (fun x=>f x=y)).card

theorem reciprocal_image (A:Finset α) (f:α → β):
    ((A.image f).card:ℚ)=∑x∈A,1/(repCount A f (f x):ℚ):=by
  rw [←Finset.sum_fiberwise_of_maps_to (fun x hx=>Finset.mem_image_of_mem f hx)]
  symm
  rw [Finset.card_eq_sum_ones]
  push_cast
  apply Finset.sum_congr rfl
  intro y hy
  have H:0<repCount A f y:=by
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hy
    exact Finset.card_pos.mpr ⟨x,Finset.mem_filter.mpr ⟨hx,rfl⟩⟩
  have HN:(repCount A f y:ℚ) ≠ 0:=by exact_mod_cast (Nat.ne_of_gt H)
  have HS:∑x∈A.filter (fun x=>f x=y),1/(repCount A f (f x):ℚ)=
      ∑x∈A.filter (fun x=>f x=y),1/(repCount A f y:ℚ):=by
    apply Finset.sum_congr rfl
    intro x hx
    rw [(Finset.mem_filter.mp hx).2]
  rw [HS,Finset.sum_const,nsmul_eq_mul]
  change (repCount A f y:ℚ)*(1/(repCount A f y:ℚ))=1
  field_simp

theorem reciprocal_bound (A:Finset α) (f:α → β) (S:α → ℕ)
    (h:∀ x∈A,2^(S x) ≤ repCount A f (f x)):
    ((A.image f).card:ℚ) ≤ ∑x∈A,((1/2:ℚ)^(S x)):=by
  rw [reciprocal_image]
  apply Finset.sum_le_sum
  intro x hx
  have H:((2:ℚ)^(S x)) ≤ repCount A f (f x):=by exact_mod_cast h x hx
  rw [div_pow,one_pow]
  exact one_div_le_one_div_of_le (by positivity) H

variable {ι γ:Type*} [Fintype ι] [Fintype γ]
variable [DecidableEq ι]

theorem product_expectation (w:ι → γ → ℚ):
    ∑x:(ι → γ),∏i,w i (x i)=∏i,∑a:γ,w i a:=by
  symm
  exact Finset.prod_univ_sum (fun _=>Finset.univ) w

theorem block_factor (E:γ → Prop) [DecidablePred E]:
    ∑a:γ,(if E a then (1/2:ℚ) else 1)=(Fintype.card γ:ℚ)-(Finset.univ.filter E).card/2:=by
  have H:∑a:γ,(if E a then (1/2:ℚ) else 1)=∑a:γ,(1-(if E a then (1/2:ℚ) else 0)):=by
    apply Finset.sum_congr rfl
    intro a _
    by_cases h:E a <;> norm_num [h]
  rw [H,Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,mul_one,Finset.card_univ]
  congr 1
  rw [←Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
  ring

end
end Palindrome
#print axioms Palindrome.reciprocal_image
#print axioms Palindrome.reciprocal_bound
#print axioms Palindrome.product_expectation
#print axioms Palindrome.block_factor
