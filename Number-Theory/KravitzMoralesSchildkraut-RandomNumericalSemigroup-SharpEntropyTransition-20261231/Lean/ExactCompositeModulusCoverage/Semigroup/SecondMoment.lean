import Semigroup.Moments
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def countAt (V : Finset (I→ℤ)) (r : ZMod q) (X : I→ZMod q) : ℝ :=
  ∑ w∈V,indicator (residueSum w X=r)

noncomputable def badPairs (V : Finset (I→ℤ)) : ℝ :=
  ∑ w∈V,∑ v∈V,indicator (¬Good w v)

theorem count_mean (V : Finset (I→ℤ)) (r : ZMod q)
    (hunit : ∀ w∈V,∃ i,w i=1) (hn : 1≤Fintype.card I) :
    avg (countAt V r)=(V.card:ℝ)/(q:ℝ) := by
  unfold countAt
  rw [avg_sum]
  have h : (∑ w∈V,avg (fun X=>indicator (residueSum w X=r))) = ∑ _∈V,1/(q:ℝ) :=
    Finset.sum_congr rfl (fun w hw=>marginal_prob w (hunit w hw) r hn)
  rw [h,Finset.sum_const,nsmul_eq_mul]
  ring

theorem pair_bound (w v : I→ℤ) (M : ℕ)
    (hsum : ∑ i,w i=∑ i,v i) (hpos : 0<∑ i,w i) (hunit : ∃ i,w i=1)
    (hw : ∀ i,0≤w i ∧ w i≤M) (hv : ∀ i,0≤v i ∧ v i≤M) (r : ZMod q)
    (hn : 2≤Fintype.card I) :
    avg (fun X=>indicator (residueSum w X=r)*indicator (residueSum v X=r))≤
      indicator (w=v)/(q:ℝ)+1/(q:ℝ)^2+indicator (¬Good w v)*(M:ℝ)^2/(q:ℝ)^2 := by
  classical
  have hq := modulus_pos (q:=q)
  by_cases he : w=v
  · subst v
    simp_rw [indicator_mul,and_self]
    rw [marginal_prob w hunit r (by omega)]
    rw [show indicator True=1 by simp [indicator]]
    rw [add_assoc]
    exact le_add_of_nonneg_right (add_nonneg (div_nonneg (by norm_num) (sq_nonneg (q:ℝ)))
      (div_nonneg (mul_nonneg (indicator_nonneg _) (sq_nonneg _)) (sq_nonneg _)))
  · by_cases hg : Good w v
    · rw [good_joint_prob w v hg r r hn]
      simp [indicator,he,hg]
    · apply le_trans (bounded_joint_prob w v M he hsum hpos hunit hw hv r r hn)
      simp [indicator,he,hg]

theorem count_second_moment (V : Finset (I→ℤ)) (M : ℕ) (r : ZMod q)
    (hsum : ∀ w∈V,∀ v∈V,∑ i,w i=∑ i,v i)
    (hpos : ∀ w∈V,0<∑ i,w i)
    (hunit : ∀ w∈V,∃ i,w i=1) (hb : ∀ w∈V,∀ i,0≤w i ∧ w i≤M)
    (hn : 2≤Fintype.card I) :
    avg (fun X=>(countAt V r X)^2)≤
      (V.card:ℝ)/(q:ℝ)+(V.card:ℝ)^2/(q:ℝ)^2+badPairs V*(M:ℝ)^2/(q:ℝ)^2 := by
  classical
  have he (X : I→ZMod q) : (countAt V r X)^2 =
    ∑ w∈V,∑ v∈V,indicator (residueSum w X=r)*indicator (residueSum v X=r) := by
    unfold countAt
    rw [pow_two,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro w hw
    rw [Finset.mul_sum]
  simp_rw [he]
  rw [avg_sum]
  simp_rw [avg_sum]
  apply le_trans (Finset.sum_le_sum (fun w hw=>Finset.sum_le_sum (fun v hv=>
    pair_bound w v M (hsum w hw v hv) (hpos w hw) (hunit w hw) (hb w hw) (hb v hv) r hn)))
  have hdiag (w : I→ℤ) (hw : w∈V) : ∑ v∈V,indicator (w=v)/(q:ℝ)=1/(q:ℝ) := by
    rw [←Finset.sum_div]
    rw [Finset.sum_eq_single w]
    · simp [indicator]
    · intro v hv hvw; simp [indicator,Ne.symm hvw]
    · exact fun hn=>False.elim (hn hw)
  simp_rw [Finset.sum_add_distrib]
  have hd : (∑ w∈V,∑ v∈V,indicator (w=v)/(q:ℝ)) = (V.card:ℝ)/(q:ℝ) := by
    calc _=∑ _∈V,1/(q:ℝ) := Finset.sum_congr rfl hdiag
      _=_:=by rw [Finset.sum_const,nsmul_eq_mul]; ring
  have hconst : (∑ _∈V,∑ _∈V,1/(q:ℝ)^2)=(V.card:ℝ)^2/(q:ℝ)^2 := by simp [Finset.sum_const,nsmul_eq_mul]; ring
  have hbad : (∑ w∈V,∑ v∈V,indicator (¬Good w v)*(M:ℝ)^2/(q:ℝ)^2)=badPairs V*(M:ℝ)^2/(q:ℝ)^2 := by
    unfold badPairs
    simp_rw [←Finset.sum_div,←Finset.sum_mul]
  rw [hd,hconst,hbad]

theorem missing_residue_prob_bound (V : Finset (I→ℤ)) (M : ℕ) (r : ZMod q)
    (hne : V.Nonempty)
    (hsum : ∀ w∈V,∀ v∈V,∑ i,w i=∑ i,v i)
    (hpos : ∀ w∈V,0<∑ i,w i)
    (hunit : ∀ w∈V,∃ i,w i=1) (hb : ∀ w∈V,∀ i,0≤w i ∧ w i≤M)
    (hn : 2≤Fintype.card I) :
    avg (fun X=>indicator (countAt V r X=0)) ≤
      (q:ℝ)/(V.card:ℝ)+(M:ℝ)^2*badPairs V/(V.card:ℝ)^2 := by
  classical
  let μ : ℝ := (V.card:ℝ)/(q:ℝ)
  have hq := modulus_pos (q:=q)
  have hN : 0<(V.card:ℝ) := by exact_mod_cast Finset.card_pos.mpr hne
  have hμ : 0<μ := div_pos hN hq
  have hmean : avg (countAt V r)=μ := count_mean V r hunit (by omega)
  have hvar : avg (fun X=>(countAt V r X-μ)^2)=
      avg (fun X=>(countAt V r X)^2)-μ^2 := by
    have he (X : I→ZMod q) : (countAt V r X-μ)^2 =
        (countAt V r X)^2+(-2*μ)*countAt V r X+μ^2 := by ring
    simp_rw [he]
    rw [avg_add,avg_add,avg_smul,hmean,avg_const]
    ring
  have hpoint (X : I→ZMod q) : indicator (countAt V r X=0)≤
      (countAt V r X-μ)^2/μ^2 := by
    by_cases h : countAt V r X=0
    · rw [indicator,if_pos h,h,zero_sub,neg_sq,div_self (pow_ne_zero _ (ne_of_gt hμ))]
    · rw [indicator,if_neg h]
      positivity
  calc _≤avg (fun X=>(countAt V r X-μ)^2/μ^2):=avg_mono _ _ hpoint
    _=avg (fun X=>(countAt V r X-μ)^2)/μ^2 := by unfold avg; rw [←Finset.sum_div]; ring
    _≤((V.card:ℝ)/(q:ℝ)+(V.card:ℝ)^2/(q:ℝ)^2+badPairs V*(M:ℝ)^2/(q:ℝ)^2-μ^2)/μ^2 := by
      rw [hvar]
      exact div_le_div_of_nonneg_right (sub_le_sub_right (count_second_moment V M r hsum hpos hunit hb hn) _) (sq_nonneg _)
    _=_:=by dsimp [μ]; field_simp [ne_of_gt hq,ne_of_gt hN]; ring

end SemigroupCover

#print axioms SemigroupCover.countAt
#print axioms SemigroupCover.badPairs
#print axioms SemigroupCover.count_mean
#print axioms SemigroupCover.pair_bound
#print axioms SemigroupCover.count_second_moment
#print axioms SemigroupCover.missing_residue_prob_bound
