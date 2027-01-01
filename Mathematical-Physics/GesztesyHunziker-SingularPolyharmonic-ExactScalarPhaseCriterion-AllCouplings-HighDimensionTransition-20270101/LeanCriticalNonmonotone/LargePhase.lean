import CriticalFailure

namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
theorem offset_value_nonneg {m n ell j:ℕ} (hn:4*m≤n) :
    0≤(integerOffset m n ell j:ℝ)/4 := by rw [offset_relate]; exact radialOffset_nonneg hn
theorem originalFactor_re_eq (m:ℕ) (D:ℤ) (y:ℝ) :
    (originalFactor m D y).re=y^2+(D:ℝ)/4 := by
  unfold originalFactor
  simp only [Complex.add_re,Complex.ofReal_re,Complex.mul_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero]
theorem originalFactor_im_eq (m:ℕ) (D:ℤ) (y:ℝ) :
    (originalFactor m D y).im=2*m*y := by
  unfold originalFactor
  simp only [Complex.add_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,Complex.I_re,Complex.I_im,mul_zero,mul_one,zero_add,add_zero]
theorem originalFactor_arg_ratio {m:ℕ} (hm:0<m) {D:ℤ} (hD:0≤D) {y:ℝ} (hy:0<y) :
    Complex.arg (originalFactor m D y)=Real.arctan (2*m*y/(y^2+(D:ℝ)/4)) := by
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  have hD':0≤(D:ℝ):=by exact_mod_cast hD
  rw [arg_eq_arctan_ratio (by rw [originalFactor_re_eq]; positivity) (by rw [originalFactor_im_eq]; positivity),
    originalFactor_im_eq,originalFactor_re_eq]
theorem phase_channel_sum (m n ell:ℕ) (y:ℝ) :
    phase (originalFactors m (integerOffsets m n ell) y)=
    ∑ j∈Finset.range m,Complex.arg (originalFactor m (integerOffset m n ell j) y) := by
  unfold phase originalFactors integerOffsets
  simp only [List.map_map]
  change (List.map (fun j=>Complex.arg (originalFactor m (integerOffset m n ell j) y)) (List.range m)).sum=_
  rw [← List.sum_toFinset _ List.nodup_range,List.toFinset_range]
theorem angular_offset_ge_square {m n ell j:ℕ} (hn:4*m≤n) :
    (ell:ℝ)^2≤radialOffset m n ell j := by
  unfold radialOffset
  have H:(4*m:ℝ)≤n := by exact_mod_cast hn
  have he:0≤(ell:ℝ):=Nat.cast_nonneg _
  have hj:0≤(j:ℝ):=Nat.cast_nonneg _
  have hm:0≤(m:ℝ):=Nat.cast_nonneg _
  have hb:(m:ℝ)+(ell:ℝ)≤(n:ℝ)/2+ell-m+2*j := by linarith
  nlinarith [mul_nonneg hm he,sq_nonneg ((n:ℝ)/2-2*m+2*j)]
theorem arctan_le_self_nonneg {x:ℝ} (hx:0≤x) : Real.arctan x≤x := by
  have H:=Real.le_tan (Real.arctan_nonneg.mpr hx) (Real.arctan_lt_pi_div_two x)
  rwa [Real.tan_arctan] at H
theorem phase_large_height {m n ell:ℕ} (hm:0<m) (hn:4*m≤n) {y:ℝ} (hy:2*(m:ℝ)^2≤y) :
    phase (originalFactors m (integerOffsets m n ell) y)≤1 := by
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  have hy':0<y:=(show 0<2*(m:ℝ)^2 by positivity).trans_le hy
  rw [phase_channel_sum]
  calc
    (∑ j∈Finset.range m,Complex.arg (originalFactor m (integerOffset m n ell j) y))≤∑ j∈Finset.range m, (1/(m:ℝ)) := by
      apply Finset.sum_le_sum
      intro j _
      have hD:0 ≤ integerOffset m n ell j := by
        exact_mod_cast (show 0≤(integerOffset m n ell j:ℝ) by linarith [offset_value_nonneg (j:=j) (ell:=ell) hn])
      rw [originalFactor_arg_ratio hm hD hy']
      have hden:0<y^2+(integerOffset m n ell j:ℝ)/4:=by positivity
      have hratio:0≤2*m*y/(y^2+(integerOffset m n ell j:ℝ)/4):=by positivity
      refine (arctan_le_self_nonneg hratio).trans ?_
      rw [div_le_div_iff₀ hden hm']
      have H:=mul_nonneg hy'.le (sub_nonneg.mpr hy)
      nlinarith [offset_value_nonneg (j:=j) (ell:=ell) hn]
    _=1 := by simp [hm'.ne']
theorem phase_large_angular {m n ell:ℕ} (hm:0<m) (hn:4*m≤n) (hell:2*m^2≤ell) {y:ℝ} (hy:0<y) :
    phase (originalFactors m (integerOffsets m n ell) y)≤1 := by
  have hm':0<(m:ℝ):=by exact_mod_cast hm
  have he:(2*(m:ℝ)^2)≤ell := by exact_mod_cast hell
  rw [phase_channel_sum]
  calc
    (∑ j∈Finset.range m,Complex.arg (originalFactor m (integerOffset m n ell j) y))≤∑ j∈Finset.range m,(1/(m:ℝ)) := by
      apply Finset.sum_le_sum
      intro j _
      have hD:0 ≤ integerOffset m n ell j := by exact_mod_cast (show 0≤(integerOffset m n ell j:ℝ) by linarith [offset_value_nonneg (j:=j) (ell:=ell) hn])
      rw [originalFactor_arg_ratio hm hD hy]
      have hden:0<y^2+(integerOffset m n ell j:ℝ)/4:=by positivity
      have hratio:0≤2*m*y/(y^2+(integerOffset m n ell j:ℝ)/4):=by positivity
      refine (arctan_le_self_nonneg hratio).trans ?_
      rw [div_le_div_iff₀ hden hm',offset_relate]
      have hd:=angular_offset_ge_square (j:=j) (ell:=ell) hn
      nlinarith [sq_nonneg (y-(ell:ℝ)),mul_nonneg hy.le (sub_nonneg.mpr he)]
    _=1 := by simp [hm'.ne']
end
end Polyharmonic

#print axioms Polyharmonic.offset_value_nonneg
#print axioms Polyharmonic.originalFactor_re_eq
#print axioms Polyharmonic.originalFactor_im_eq
#print axioms Polyharmonic.originalFactor_arg_ratio
#print axioms Polyharmonic.phase_channel_sum
#print axioms Polyharmonic.angular_offset_ge_square
#print axioms Polyharmonic.arctan_le_self_nonneg
#print axioms Polyharmonic.phase_large_height
#print axioms Polyharmonic.phase_large_angular
