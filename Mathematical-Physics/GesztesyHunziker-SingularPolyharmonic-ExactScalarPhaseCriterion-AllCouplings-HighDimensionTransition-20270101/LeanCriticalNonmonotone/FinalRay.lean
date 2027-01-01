import LargePhase

namespace Polyharmonic
open Classical Complex Real Polynomial
noncomputable section
theorem original_norm_mono {m:ℕ} (hm:0<m) {Ds:List ℤ} (hD:offsetBound m Ds) {y z:ℝ}
    (hy:0≤y) (hyz:y≤z) :
    ‖(originalFactors m Ds y).prod‖≤‖(originalFactors m Ds z).prod‖ := by
  have hX:0≤4*y^2 := by positivity
  have hXY:4*y^2≤4*z^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hyz) (show 0≤z+y by linarith)]
  have H:=modulusVal_mono hm hD hX hXY
  rw [modulus_scaled_original m Ds hy,modulus_scaled_original m Ds (hy.trans hyz)] at H
  have h4:0<(4:ℝ)^Ds.length:=by positivity
  have h1:0≤(4:ℝ)^Ds.length*‖(originalFactors m Ds y).prod‖ := mul_nonneg h4.le (norm_nonneg _)
  have h2:0≤(4:ℝ)^Ds.length*‖(originalFactors m Ds z).prod‖ := mul_nonneg h4.le (norm_nonneg _)
  have H':(4:ℝ)^Ds.length*‖(originalFactors m Ds y).prod‖≤(4:ℝ)^Ds.length*‖(originalFactors m Ds z).prod‖ := by nlinarith
  by_contra hcontra
  exact (not_lt_of_ge H') (mul_lt_mul_of_pos_left (lt_of_not_ge hcontra) h4)
theorem high_channel_nonnegative {m n ell:ℕ} (hn:4*m≤n) :
    ∀ D∈integerOffsets m n ell,0≤D :=
  (offsets_nonnegative_iff m n ell).mpr (fun _ _=>radialOffset_nonneg hn)
theorem negative_count_zero {Ds:List ℤ} (hD:∀ D∈Ds,0≤D) : negativeOffsetCount Ds=0 := by
  unfold negativeOffsetCount
  apply List.length_eq_zero_iff.mpr
  apply List.filter_eq_nil_iff.mpr
  intro D h
  simp [not_lt_of_ge (hD D h)]
theorem high_channel_small_positive {m n ell:ℕ} (hn:4*m≤n) {c:ℝ} (hc:0<c)
    (hsmall:c≤zeroRadius (integerOffsets m n ell)) :
    scalarPhaseCriterion m (integerOffsets m n ell) c := by
  have hk:=negative_count_zero (high_channel_nonnegative (ell:=ell) hn)
  rcases lt_or_eq_of_le hsmall with h|h
  · exact Or.inl (Or.inr (Or.inl ⟨hc,h,hk⟩))
  · exact Or.inl (Or.inr (Or.inr ⟨hc,h,Or.inl hk⟩))
theorem high_channel_large_angular {m n ell:ℕ} (hm:0<m) (hn:4*m≤n) (hell:2*m^2≤ell) {c:ℝ}
    (hc:0<c) : scalarPhaseCriterion m (integerOffsets m n ell) c := by
  by_cases hsmall:c≤zeroRadius (integerOffsets m n ell)
  · exact high_channel_small_positive hn hc hsmall
  · have hlarge:=lt_of_not_ge hsmall
    obtain ⟨y,⟨hy,hc'⟩,_⟩:=unique_positive_height hm (integerOffsets_nonempty hm n ell) (integerOffsets_bound m n ell) hlarge
    exact Or.inr ⟨hlarge,y,hy,hc',(phase_large_angular hm hn hell hy).trans (by linarith [Real.pi_gt_three])⟩
theorem high_channel_large_c {m n ell:ℕ} (hm:0<m) (hn:4*m≤n) {c:ℝ}
    (hc:‖(originalFactors m (integerOffsets m n ell) (2*(m:ℝ)^2)).prod‖<c) :
    scalarPhaseCriterion m (integerOffsets m n ell) c := by
  have hcpos:0<c:=(norm_nonneg _).trans_lt hc
  by_cases hsmall:c≤zeroRadius (integerOffsets m n ell)
  · exact high_channel_small_positive hn hcpos hsmall
  · have hlarge:=lt_of_not_ge hsmall
    obtain ⟨y,⟨hy,hc'⟩,_⟩:=unique_positive_height hm (integerOffsets_nonempty hm n ell) (integerOffsets_bound m n ell) hlarge
    have hylarge:2*(m:ℝ)^2≤y := by
      by_contra h
      have H:=original_norm_mono hm (integerOffsets_bound m n ell) hy.le (le_of_lt (lt_of_not_ge h))
      rw [hc'] at H
      exact (not_lt_of_ge H) hc
    exact Or.inr ⟨hlarge,y,hy,hc',(phase_large_height hm hn hylarge).trans (by linarith [Real.pi_gt_three])⟩
theorem scalar_eventual_ray {m n:ℕ} (hm:0<m) (hn:4*m≤n) :
    ∃ C:ℝ,0<C∧∀ c≥C,∀ ell,scalarPolynomialCriterion m (integerOffsets m n ell) c := by
  let s:= ∑ ell∈Finset.range (2*m^2), ‖(originalFactors m (integerOffsets m n ell) (2*(m:ℝ)^2)).prod‖
  let C:=1+s
  have hs:0≤s:=Finset.sum_nonneg (fun _ _=>norm_nonneg _)
  have hC:0<C:=by dsimp [C]; linarith
  refine ⟨C,hC,?_⟩
  intro c hc ell
  have hpos:0<c:=hC.trans_le hc
  apply (scalar_criteria_equivalent hm (integerOffsets_nonempty hm n ell) (integerOffsets_bound m n ell) c).mp
  by_cases h:2*m^2≤ell
  · exact high_channel_large_angular hm hn h hpos
  · have H:‖(originalFactors m (integerOffsets m n ell) (2*(m:ℝ)^2)).prod‖≤s := by
      dsimp [s]
      exact Finset.single_le_sum (f:=fun ell=>‖(originalFactors m (integerOffsets m n ell) (2*(m:ℝ)^2)).prod‖) (fun _ _=>norm_nonneg _) (Finset.mem_range.mpr (lt_of_not_ge h))
    exact high_channel_large_c hm hn ((show _<C by dsimp [C]; linarith).trans_le hc)
end
end Polyharmonic

#print axioms Polyharmonic.original_norm_mono
#print axioms Polyharmonic.high_channel_nonnegative
#print axioms Polyharmonic.negative_count_zero
#print axioms Polyharmonic.high_channel_small_positive
#print axioms Polyharmonic.high_channel_large_angular
#print axioms Polyharmonic.high_channel_large_c
#print axioms Polyharmonic.scalar_eventual_ray
