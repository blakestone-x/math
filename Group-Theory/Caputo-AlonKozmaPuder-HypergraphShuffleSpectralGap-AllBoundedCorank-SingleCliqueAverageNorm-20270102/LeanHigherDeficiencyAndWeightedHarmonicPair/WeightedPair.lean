import PairCompare
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
noncomputable def weightedPairAverage (F : Finset (Finset A)) (w : Finset A→ℝ)
    (f : A→A→ℝ) (x y : A) : ℝ := ∑ E∈F,w E*pairAverage E f x y
omit [DecidableEq A] in
theorem pairSum_weighted (F : Finset (Finset A)) (w : Finset A→ℝ) (f : A→A→ℝ) (S : Finset A) :
    pairSum (weightedPairAverage F w f) S=∑ E∈F,w E*pairSum (pairAverage E f) S := by
  unfold pairSum weightedPairAverage
  calc
    _ = ∑ x∈S,∑ E∈F,∑ y∈S,w E*pairAverage E f x y := Finset.sum_congr rfl (fun x hx=>Finset.sum_comm)
    _ = ∑ E∈F,∑ x∈S,∑ y∈S,w E*pairAverage E f x y := Finset.sum_comm
    _ = _ := by simp_rw [←Finset.mul_sum]
theorem weighted_harmonic_pair_domination (F : Finset (Finset A)) (w : Finset A→ℝ)
    (K : ℕ) (hK : 2≤K) (hbig : 2*K^2≤Fintype.card A)
    (hw : ∀ E∈F,0≤w E) (hk : ∀ E∈F,Eᶜ.card≤K)
    (f : A→A→ℝ) (hf : Harmonic f) (hnonzero : ∃ x y,f x y≠0)
    (Λ : ℝ) (hl : 0≤Λ) (heigen : ∀ x y,weightedPairAverage F w f x y=Λ*f x y) :
    ∃ S : Finset A,2≤S.card ∧ S.card≤K ∧ Λ≤∑ E∈F,w E*standardRay S E := by
  obtain ⟨S,hS2,hSK,hM,hQ⟩ := cliqueScore_max K hK hf hnonzero
  have hpos : 0 < |pairSum f S| := by
    unfold cliqueScore at hM
    have hh : (1:ℝ)<S.card := by exact_mod_cast (show 1<S.card by omega)
    have hp : 0<(S.card:ℝ)-1 := by linarith
    exact (div_pos_iff.mp hM).resolve_right (by intro h; linarith) |>.1
  have heq : pairSum (weightedPairAverage F w f) S=Λ*pairSum f S := by
    unfold pairSum
    simp_rw [heigen,←Finset.mul_sum]
  have hineq : Λ*|pairSum f S|≤(∑ E∈F,w E*standardRay S E)*|pairSum f S| := by
    calc
      _ = |pairSum (weightedPairAverage F w f) S| := by rw [heq,abs_mul,abs_of_nonneg hl]
      _ = |∑ E∈F,w E*pairSum (pairAverage E f) S| := by rw [pairSum_weighted]
      _ ≤ ∑ E∈F,|w E*pairSum (pairAverage E f) S| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ E∈F,w E*|pairSum (pairAverage E f) S| := by
        apply Finset.sum_congr rfl
        intro E hE
        rw [abs_mul,abs_of_nonneg (hw E hE)]
      _ ≤ ∑ E∈F,w E*(standardRay S E*|pairSum f S|) := by
        apply Finset.sum_le_sum
        intro E hE
        exact mul_le_mul_of_nonneg_left
          (pair_projection_at_adapted_max hK hbig hf S E hS2 hSK (hk E hE) hM hQ) (hw E hE)
      _ = _ := by simp_rw [←mul_assoc,Finset.sum_mul]
  refine ⟨S,hS2,hSK,?_⟩
  by_contra! hh
  linarith [mul_lt_mul_of_pos_right hh hpos]
end CaputoPair

#print axioms CaputoPair.weightedPairAverage
#print axioms CaputoPair.pairSum_weighted
#print axioms CaputoPair.weighted_harmonic_pair_domination
