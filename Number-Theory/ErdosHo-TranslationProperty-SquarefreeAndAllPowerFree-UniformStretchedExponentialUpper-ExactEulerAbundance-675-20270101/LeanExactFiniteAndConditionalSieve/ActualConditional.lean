import Bounds
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
theorem actual_conditional_sieve_upper (B:Set ℕ) (N K L:ℕ) (hb:∀ i,b i∈B) (hN:∀ i,N<b i)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) (hinj:Function.Injective b)
    (m:ℕ) [NeZero m] (hm:m∈B) (hmN:N<m) (hd:∀ i,m≠b i)
    (he:Even (L+1)) (ho:Odd L) :
    ((avoiding (windowEvents b (localBad b B N hb hN hB) K)
      (extraWindow m (badResidues (smallProduct B N) m (smallProduct_coprime B N m hm hmN hB) (goodPositions B N)) K)).card:ℝ)≤
      (K:ℝ)*((goodPositions B N).card:ℝ)/m*
        ((∏ i,(1-((goodPositions B N).card:ℝ)/(b i:ℝ)))+
        (∑ i,((goodPositions B N).card:ℝ)/(b i:ℝ))^(L+1)/((L+1).factorial:ℝ))+
      ((goodPositions B N).card:ℝ)*∑ j∈range (L+2),((Fintype.card I).choose j:ℝ)*((goodPositions B N).card:ℝ)^j := by
  let R:=localBad b B N hb hN hB
  let S:=badResidues (smallProduct B N) m (smallProduct_coprime B N m hm hmN hB) (goodPositions B N)
  have hp:Pairwise (Nat.Coprime on b):=fun i j hij=>hB (b i) (hb i) (b j) (hb j) (fun e=>hij (hinj e))
  have hmB:∀ i,Nat.Coprime m (b i):=fun i=>hB m hm (b i) (hb i) (hd i)
  have h:=conditional_sieve_upper b hp R m hmB S K L he ho
  have hr:∀ i,(R i).card=(goodPositions B N).card:=localBad_card b B N hb hN hB
  have hs:S.card=(goodPositions B N).card:=actual_goodPositions_residue_count B N m hm hmN hB
  rw [equal_card_truncationError b R _ _ hr,hs] at h
  simp_rw [hr] at h
  apply h.trans
  rw [mul_div_assoc]
  apply add_le_add
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply add_le_add le_rfl
    exact elementaryMass_le_power_div_factorial (fun i=>((goodPositions B N).card:ℝ)/(b i:ℝ))
      (fun i=>div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) univ (L+1)
  · rfl
end Translation675

#print axioms Translation675.actual_conditional_sieve_upper
