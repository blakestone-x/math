import FactorialBound
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
noncomputable def localBad (B:Set ℕ) (N:ℕ) (hb:∀ i,b i∈B) (hN:∀ i,N<b i)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) (i:I) : Finset (ZMod (b i)) :=
  badResidues (smallProduct B N) (b i) (smallProduct_coprime B N (b i) (hb i) (hN i) hB) (goodPositions B N)
omit [Fintype I] [DecidableEq I] [∀ i,NeZero (b i)] in theorem localBad_card (B:Set ℕ) (N:ℕ) (hb:∀ i,b i∈B) (hN:∀ i,N<b i)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) (i:I) :
    (localBad b B N hb hN hB i).card=(goodPositions B N).card :=
  actual_goodPositions_residue_count B N (b i) (hb i) (hN i) hB
noncomputable def finiteCandidateCount (B:Set ℕ) (N K:ℕ) (b:I→ℕ) : ℕ := by
  classical
  exact ((range K).filter (fun k=>∀ i a,a∈goodPositions B N→¬b i∣a+smallProduct B N*(k+1))).card
omit [DecidableEq I] [∀ i,NeZero (b i)] in theorem window_actual_candidate_count (B:Set ℕ) (N K:ℕ) (hb:∀ i,b i∈B) (hN:∀ i,N<b i)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) :
    (avoiding (windowEvents b (localBad b B N hb hN hB) K) (range K)).card=finiteCandidateCount B N K b := by
  classical
  unfold avoiding windowEvents finiteCandidateCount
  congr 1
  ext k
  simp only [mem_filter,mem_range,localBad,mem_badResidues]
  constructor
  · rintro ⟨hK,h⟩; exact ⟨hK,fun i a ha hd=>h i ⟨hK,⟨a,ha,hd⟩⟩⟩
  · rintro ⟨hK,h⟩; exact ⟨hK,fun i he=>by obtain ⟨_,a,ha,hd⟩:=he; exact h i a ha hd⟩
theorem actual_finite_sieve (B:Set ℕ) (N K L:ℕ) (hb:∀ i,b i∈B) (hN:∀ i,N<b i)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) (hinj:Function.Injective b) (he:Even (L+1)) (ho:Odd L) :
    |(finiteCandidateCount B N K b:ℝ)-
      (K:ℝ)*∏ i,(1-((goodPositions B N).card:ℝ)/(b i:ℝ))|≤
      (K:ℝ)*((∑ i,((goodPositions B N).card:ℝ)/(b i:ℝ))^(L+1)/((L+1).factorial:ℝ))+
      ∑ j∈range (L+2),((Fintype.card I).choose j:ℝ)*((goodPositions B N).card:ℝ)^j := by
  let R:=localBad b B N hb hN hB
  have hp:Pairwise (Nat.Coprime on b):=fun i j hij=>hB (b i) (hb i) (b j) (hb j) (fun e=>hij (hinj e))
  have h:=finite_sieve_relative_error b hp R K L he ho
  have hr:∀ i,(R i).card=(goodPositions B N).card:=localBad_card b B N hb hN hB
  rw [window_actual_candidate_count b B N K hb hN hB,equal_card_truncationError b R _ _ hr] at h
  simp_rw [hr] at h
  apply h.trans
  apply add_le_add
  · apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg K)
    exact elementaryMass_le_power_div_factorial (fun i=>((goodPositions B N).card:ℝ)/(b i:ℝ))
          (fun i=>div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) univ (L+1)
  · rfl
end Translation675

#print axioms Translation675.localBad
#print axioms Translation675.localBad_card
#print axioms Translation675.finiteCandidateCount
#print axioms Translation675.window_actual_candidate_count
#print axioms Translation675.actual_finite_sieve
