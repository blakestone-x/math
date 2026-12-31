import Semigroup.Shifts
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def missingFraction (V : Finset (I→ℤ)) (X : I→ZMod q) : ℝ :=
  (∑ r : ZMod q,indicator (countAt V r X=0))/(q:ℝ)

theorem avg_missing_fraction (V : Finset (I→ℤ)) (M : ℕ)
    (hne : V.Nonempty)
    (hsum : ∀ w∈V,∀ v∈V,∑ i,w i=∑ i,v i)
    (hpos : ∀ w∈V,0<∑ i,w i)
    (hunit : ∀ w∈V,∃ i,w i=1) (hb : ∀ w∈V,∀ i,0≤w i ∧ w i≤M)
    (hn : 2≤Fintype.card I) :
    avg (q:=q) (missingFraction V)≤
      (q:ℝ)/(V.card:ℝ)+(M:ℝ)^2*badPairs V/(V.card:ℝ)^2 := by
  let B := (q:ℝ)/(V.card:ℝ)+(M:ℝ)^2*badPairs V/(V.card:ℝ)^2
  have hq := modulus_pos (q:=q)
  have he :
      avg (q:=q) (missingFraction V)=
      (∑ r : ZMod q,avg (fun X=>indicator (countAt V r X=0)))/(q:ℝ) := by
    change avg (fun X=>(∑ r : ZMod q,indicator (countAt V r X=0))/(q:ℝ))=_
    simp_rw [div_eq_mul_inv,mul_comm _ (q:ℝ)⁻¹]
    rw [avg_smul,avg_sum]
  rw [he]
  apply le_trans (div_le_div_of_nonneg_right
    (Finset.sum_le_sum (fun r _=>missing_residue_prob_bound V M r hne hsum hpos hunit hb hn)) hq.le)
  change (∑ _ : ZMod q,B)/(q:ℝ)≤B
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,ZMod.card]
  field_simp [ne_of_gt hq]
  exact le_rfl

theorem missingFraction_nonneg (V : Finset (I→ℤ)) (X : I→ZMod q) :
    0≤missingFraction V X := by
  unfold missingFraction
  exact div_nonneg (Finset.sum_nonneg (fun _ _=>indicator_nonneg _)) (modulus_pos (q:=q)).le

theorem missing_fraction_markov (V : Finset (I→ℤ)) (τ : ℝ) (hτ : 0<τ) :
    avg (q:=q) (I:=I) (fun X=>indicator (τ<missingFraction V X))≤avg (q:=q) (missingFraction V)/τ := by
  classical
  have h (X : I→ZMod q) : indicator (τ<missingFraction V X)≤missingFraction V X/τ := by
    by_cases he : τ<missingFraction V X
    · rw [show indicator (τ<missingFraction V X)=1 by simp [indicator,he]]
      exact (le_div_iff₀ hτ).mpr (by simpa using he.le)
    · rw [show indicator (τ<missingFraction V X)=0 by simp [indicator,he]]
      exact div_nonneg (missingFraction_nonneg V X) hτ.le
  apply le_trans (avg_mono _ _ h)
  unfold avg
  rw [←Finset.sum_div]
  exact le_of_eq (by ring)

theorem bad_shift_count_bound {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]
    (H : Finset G) (k : ℕ) :
    Nat.card {Z : Fin k→G // ∃ y : G,∀ j,y-Z j∉H} ≤
      Fintype.card G*(Fintype.card G-H.card)^k := by
  classical
  let f : {Z : Fin k→G // ∃ y : G,∀ j,y-Z j∉H}→Σ y : G,misses H y k :=
    fun Z=>⟨Classical.choose Z.property,⟨Z.val,Classical.choose_spec Z.property⟩⟩
  have hf : Function.Injective f := by
    intro X Y he
    exact Subtype.ext (congrArg (fun t : Σ y : G,misses H y k=>t.2.val) he)
  calc _≤Nat.card (Σ y : G,misses H y k):=Nat.card_le_card_of_injective f hf
    _=∑ y : G,Nat.card (misses H y k):=Nat.card_sigma
    _=Fintype.card G*(Fintype.card G-H.card)^k:=by simp only [misses_card,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]; rfl

theorem attainable_residue_count (V : Finset (I→ℤ)) (X : I→ZMod q) :
    (V.image (fun w=>residueSum w X)).card + (Finset.univ.filter (fun r : ZMod q=>countAt V r X=0)).card=q := by
  classical
  let H:=V.image (fun w=>residueSum w X)
  have hcomp : Finset.univ.filter (fun r : ZMod q=>countAt V r X=0)=Hᶜ := by
    ext r
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_compl]
    unfold countAt
    rw [Finset.sum_eq_zero_iff_of_nonneg (fun w _=>indicator_nonneg _)]
    simp only [H,Finset.mem_image,not_exists,not_and]
    constructor
    · intro h w hw he
      have hh:=h w hw
      simp [indicator,he] at hh
    · intro h w hw
      simp [indicator,h w hw]
  rw [hcomp,Finset.card_compl,ZMod.card]
  have hle : H.card≤q := by simpa using (Finset.card_le_univ H)
  change H.card+(q-H.card)=q
  omega

end SemigroupCover

#print axioms SemigroupCover.missingFraction
#print axioms SemigroupCover.avg_missing_fraction
#print axioms SemigroupCover.missingFraction_nonneg
#print axioms SemigroupCover.missing_fraction_markov
#print axioms SemigroupCover.bad_shift_count_bound
#print axioms SemigroupCover.attainable_residue_count
