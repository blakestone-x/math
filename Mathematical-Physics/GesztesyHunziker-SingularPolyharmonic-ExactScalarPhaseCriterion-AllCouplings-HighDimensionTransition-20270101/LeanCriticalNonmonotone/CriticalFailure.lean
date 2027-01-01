import CriticalExcess

namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
theorem zeroRadius_critical {m:ℕ} (hm:0<m) : zeroRadius (integerOffsets m (4*m) 0)=0 := by
  change |offsetProduct (integerOffsets m (4*m) 0)|=0
  rw [offsetProduct_eq_channel,channelZeroProduct_radial,Dproduct_boundary m hm,abs_zero]
theorem critical_positive_failure {m:ℕ} (hm:5≤m) :
    ∃ c:ℝ,0<c∧¬scalarPolynomialCriterion m (integerOffsets m (4*m) 0) c := by
  obtain ⟨y,hy,hphase⟩:=phase_excess_critical_dimensions hm
  let Ds:=integerOffsets m (4*m) 0
  let c:=‖(originalFactors m Ds y).prod‖
  have hm':0<m:=by omega
  have hc:0<c:=product_norm_pos (originalFactors_positive hm' Ds hy)
  have hA:zeroRadius Ds=0:=zeroRadius_critical hm'
  have houter:zeroRadius Ds<c:=by rwa [hA]
  refine ⟨c,hc,?_⟩
  intro h
  have H:scalarPhaseCriterion m Ds c := (scalar_criteria_equivalent hm' (integerOffsets_nonempty hm' _ _) (integerOffsets_bound _ _ _) c).mpr h
  rcases H with hlow|⟨_,houterTest⟩
  · rcases hlow with ⟨hn,_⟩|⟨_,hlow,_⟩|⟨_,heq,_⟩
    · exact (not_le_of_gt hc) hn
    · linarith
    · linarith
  · obtain ⟨z,hz,hzc,hzphase⟩:=houterTest
    obtain ⟨w,hw,hu⟩:=unique_positive_height hm' (integerOffsets_nonempty hm' _ _) (integerOffsets_bound _ _ _) houter
    have hzy:z=y:=(hu _ ⟨hz,hzc⟩).trans (hu _ ⟨hy,rfl⟩).symm
    subst z
    exact (not_le_of_gt hphase) hzphase
theorem critical_dimension_no_scalar_threshold {m:ℕ} (hm:5≤m) :
    (∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) 0) ∧
    ∃ c:ℝ,0<c∧¬(∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) c) := by
  have hm':0<m:=by omega
  constructor
  · apply (scalar_nonpositive_all_dimensions hm' (by omega) 0 (by norm_num)).mpr
    rw [Dproduct_boundary m hm',neg_zero]
    exact ⟨le_rfl,le_rfl⟩
  · obtain ⟨c,hc,hf⟩:=critical_positive_failure hm
    exact ⟨c,hc,fun h=>hf (h 0)⟩
end
end Polyharmonic

#print axioms Polyharmonic.zeroRadius_critical
#print axioms Polyharmonic.critical_positive_failure
#print axioms Polyharmonic.critical_dimension_no_scalar_threshold
