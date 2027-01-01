import NonpositiveRegion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Real.Pi.Bounds

namespace Polyharmonic
open Complex Real
noncomputable section
theorem originalFactors_positive {m:ℕ} (hm:0<m) (Ds:List ℤ) {y:ℝ} (hy:0<y) :
    positiveFactors (originalFactors m Ds y) := by
  intro z hz
  obtain ⟨D,_,rfl⟩:=List.mem_map.mp hz
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  unfold originalFactor
  rw [Complex.add_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
  simp only [mul_one,mul_zero,add_zero,zero_add]
  positivity
theorem phase_excess_of_negative_im {L:List ℂ} (h:positiveFactors L) (hne:L≠[]) (hi:L.prod.im<0) :
    π<phase L := by
  by_contra H
  exact (not_lt_of_ge ((phase_signs_forward h hne (le_of_not_gt H)).2)) hi
theorem exact_im_negative_five :
    ((originalFactors 5 (integerOffsets 5 20 0) (45/8:ℝ)).prod).im<0 := by
  norm_num [originalFactors,integerOffsets,integerOffset,originalFactor,List.range_succ,Complex.mul_im,Complex.mul_re]
theorem exact_im_negative_six :
    ((originalFactors 6 (integerOffsets 6 24 0) 6).prod).im<0 := by
  norm_num [originalFactors,integerOffsets,integerOffset,originalFactor,List.range_succ,Complex.mul_im,Complex.mul_re]
theorem phase_excess_five : π<phase (originalFactors 5 (integerOffsets 5 20 0) (45/8:ℝ)) :=
  phase_excess_of_negative_im (originalFactors_positive (by decide) _ (by norm_num))
    (by simpa [originalFactors] using integerOffsets_nonempty (by decide :0<5) 20 0) exact_im_negative_five
theorem phase_excess_six : π<phase (originalFactors 6 (integerOffsets 6 24 0) 6) :=
  phase_excess_of_negative_im (originalFactors_positive (by decide) _ (by norm_num))
    (by simpa [originalFactors] using integerOffsets_nonempty (by decide :0<6) 24 0) exact_im_negative_six
theorem arg_eq_arctan_ratio {z:ℂ} (hre:0<z.re) (him:0<z.im) :
    Complex.arg z=Real.arctan (z.im/z.re) := by
  have hp:=positive_im_arg him
  have hlt:=Complex.arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  rw [← Complex.tan_arg,Real.arctan_tan (by linarith [Real.pi_pos,hp.1]) hlt]
def criticalFactor (m j:ℕ) : ℂ :=
  originalFactor m (integerOffset m (4*m) 0 j) m
theorem criticalFactor_re (m j:ℕ) :
    (criticalFactor m j).re=(m:ℝ)^2+4*j*((m:ℝ)+j) := by
  unfold criticalFactor originalFactor integerOffset
  simp only [Complex.add_re,Complex.ofReal_re,Complex.mul_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero]
  push_cast
  ring
theorem criticalFactor_im (m j:ℕ) :
    (criticalFactor m j).im=2*(m:ℝ)^2 := by
  unfold criticalFactor originalFactor
  simp only [Complex.add_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,Complex.I_re,Complex.I_im,mul_zero,mul_one,zero_add,add_zero]
  ring
theorem criticalFactor_arg {m:ℕ} (hm:0<m) (j:ℕ) :
    Complex.arg (criticalFactor m j)=Real.arctan (2*(m:ℝ)^2/((m:ℝ)^2+4*j*((m:ℝ)+j))) := by
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  have hr:0<(criticalFactor m j).re:=by rw [criticalFactor_re]; positivity
  have hi:0<(criticalFactor m j).im:=by rw [criticalFactor_im]; positivity
  rw [arg_eq_arctan_ratio hr hi,criticalFactor_re,criticalFactor_im]
theorem criticalFactor_arg_mono {m:ℕ} (hm:6≤m) (j:ℕ) :
    Complex.arg (criticalFactor 6 j)≤Complex.arg (criticalFactor m j) := by
  rw [criticalFactor_arg (by decide),criticalFactor_arg (by omega)]
  apply Real.arctan_mono
  have hm':(6:ℝ)≤m:=by exact_mod_cast hm
  have hj:0≤(j:ℝ):=Nat.cast_nonneg _
  have h6:0<(6:ℝ)^2+4*j*((6:ℝ)+j):=by nlinarith [sq_nonneg (j:ℝ)]
  have hmpos:0<(m:ℝ)^2+4*j*((m:ℝ)+j):=by nlinarith [mul_nonneg hj (show 0≤(m:ℝ)+j by linarith)]
  change 2*(6:ℝ)^2/((6:ℝ)^2+4*j*((6:ℝ)+j))≤2*(m:ℝ)^2/((m:ℝ)^2+4*j*((m:ℝ)+j))
  rw [div_le_div_iff₀ h6 hmpos]
  have H1:0≤48*(j:ℝ)*(m:ℝ)*((m:ℝ)-6):=mul_nonneg (by positivity) (sub_nonneg.mpr hm')
  have H2:0≤8*(j:ℝ)^2*((m:ℝ)^2-36):=by
    apply mul_nonneg (by positivity)
    nlinarith
  have H:=add_nonneg H1 H2
  nlinarith
theorem critical_phase_sum (m:ℕ) :
    phase (originalFactors m (integerOffsets m (4*m) 0) m)=∑ j∈Finset.range m,Complex.arg (criticalFactor m j) := by
  unfold phase originalFactors integerOffsets
  simp only [List.map_map]
  change (List.map (fun j=>Complex.arg (criticalFactor m j)) (List.range m)).sum=_
  rw [← List.sum_toFinset _ List.nodup_range,List.toFinset_range]
theorem phase_excess_all_six_up {m:ℕ} (hm:6≤m) :
    π<phase (originalFactors m (integerOffsets m (4*m) 0) m) := by
  have h6:=phase_excess_six
  change π<phase (originalFactors 6 (integerOffsets 6 (4*6) 0) ((6:ℕ):ℝ)) at h6
  rw [critical_phase_sum 6] at h6
  rw [critical_phase_sum]
  refine h6.trans_le ?_
  calc (∑ j∈Finset.range 6,Complex.arg (criticalFactor 6 j))≤∑ j∈Finset.range 6,Complex.arg (criticalFactor m j) :=
        Finset.sum_le_sum (fun j _=>criticalFactor_arg_mono hm j)
    _≤∑ j∈Finset.range m,Complex.arg (criticalFactor m j) := by
      apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hm)
      intro j _ _
      rw [criticalFactor_arg (by omega)]
      exact Real.arctan_nonneg.mpr (by positivity)
theorem phase_excess_critical_dimensions {m:ℕ} (hm:5≤m) :
    ∃ y:ℝ,0<y∧π<phase (originalFactors m (integerOffsets m (4*m) 0) y) := by
  by_cases h:m=5
  · subst m
    exact ⟨45/8,by norm_num,phase_excess_five⟩
  · exact ⟨m,by exact_mod_cast (show 0<m by omega),phase_excess_all_six_up (by omega)⟩
end
end Polyharmonic

#print axioms Polyharmonic.originalFactors_positive
#print axioms Polyharmonic.phase_excess_of_negative_im
#print axioms Polyharmonic.exact_im_negative_five
#print axioms Polyharmonic.exact_im_negative_six
#print axioms Polyharmonic.phase_excess_five
#print axioms Polyharmonic.phase_excess_six
#print axioms Polyharmonic.arg_eq_arctan_ratio
#print axioms Polyharmonic.criticalFactor
#print axioms Polyharmonic.criticalFactor_re
#print axioms Polyharmonic.criticalFactor_im
#print axioms Polyharmonic.criticalFactor_arg
#print axioms Polyharmonic.criticalFactor_arg_mono
#print axioms Polyharmonic.critical_phase_sum
#print axioms Polyharmonic.phase_excess_all_six_up
#print axioms Polyharmonic.phase_excess_critical_dimensions
