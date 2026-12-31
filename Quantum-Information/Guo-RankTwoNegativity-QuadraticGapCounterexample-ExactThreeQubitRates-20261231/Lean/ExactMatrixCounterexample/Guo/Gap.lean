import Guo.Spectral
namespace Guo

noncomputable def normalizedGap (L : ℝ)
    (So : SpectralData (oddBlock (amp L))) (Se : SpectralData (evenBlock (amp L)))
    (Sab : SpectralData (trC (X (amp L)))) : ℝ :=
  (negWeight So+negWeight Se-negWeight Sab)/Z (amp L)

noncomputable def normalizedAC (L : ℝ) (Sac : SpectralData (trB (X (amp L)))) : ℝ :=
  negWeight Sac/Z (amp L)

theorem source_quantitative_gap (L : ℝ) (hL : 16≤L)
    (So : SpectralData (oddBlock (amp L))) (Se : SpectralData (evenBlock (amp L)))
    (Sab : SpectralData (trC (X (amp L)))) (Sac : SpectralData (trB (X (amp L)))) :
    normalizedGap L So Se Sab≤16/L^5 ∧ 1/(128*L^2)≤normalizedAC L Sac := by
  obtain ⟨hZlo,hZhi,ht0,ht16,hqgap,hAC⟩ := source_explicit_parameter_bounds L hL
  have hLp : 0<L := by linarith
  have hZp : 0<Z (amp L) := lt_of_lt_of_le (by positivity) hZlo
  have hdiff : 0<q0 L-t L := lt_of_lt_of_le hLp hqgap
  have htq : t L<q0 L := sub_pos.mp hdiff
  let D := 1+(r L)^2
  have hD : 0<D := by dsimp [D]; positivity
  have hOdd := source_odd_one_upper L hLp htq So
  have hEven := source_even_one_upper L hLp Se
  have hAB := source_negWeight_rayleigh Sab (wAB (r L))
  rw [source_ab_rayleigh L hLp,norm_wAB] at hAB
  change -(-(q0 L+q1 L)*D-t L)≤negWeight Sab*D at hAB
  have hAB' : q0 L+q1 L+t L/D≤negWeight Sab := by
    apply (le_of_mul_le_mul_right ?_ hD)
    have htd : t L/D*D=t L := by field_simp
    rw [add_mul,htd]
    linarith
  have hRaw : negWeight So+negWeight Se-negWeight Sab≤(t L)^2/(q0 L-t L) := by
    change negWeight So≤q0 L+t L/D+(t L)^2/(q0 L-t L) at hOdd
    linarith
  have htSq : (t L)^2≤256 := by
    nlinarith only [mul_le_mul_of_nonneg_left ht16 ht0,mul_le_mul_of_nonneg_right ht16 (show 0≤(16:ℝ) by norm_num)]
  have hδ : (t L)^2/(q0 L-t L)≤256/L := by
    calc
      _ ≤ 256/(q0 L-t L) := div_le_div_of_nonneg_right htSq hdiff.le
      _ ≤ _ := (div_le_div_iff_of_pos_left (by norm_num) hdiff hLp).mpr hqgap
  have h1 : normalizedGap L So Se Sab≤16/L^5 := by
    unfold normalizedGap
    calc
      _ ≤ (256/L)/Z (amp L) := div_le_div_of_nonneg_right (hRaw.trans hδ) hZp.le
      _ ≤ (256/L)/(16*L^4) := (div_le_div_iff_of_pos_left (by positivity) hZp (by positivity)).mpr hZlo
      _ = _ := by field_simp; ring
  have hACray := source_negWeight_rayleigh Sac onesAC
  rw [norm_onesAC] at hACray
  have hACneg : L^2/2≤negWeight Sac := by linarith only [hAC,hACray]
  have h2 : 1/(128*L^2)≤normalizedAC L Sac := by
    unfold normalizedAC
    calc
      _ = (L^2/2)/(64*L^4) := by field_simp; ring
      _ ≤ (L^2/2)/Z (amp L) := (div_le_div_iff_of_pos_left (by positivity) (by positivity) hZp).mpr hZhi
      _ ≤ _ := div_le_div_of_nonneg_right hACneg hZp.le
  exact ⟨h1,h2⟩

theorem source_quadratic_gap_disproof (L C : ℝ) (hL : 16≤L) (hC : 0<C) (hlarge : 262144<C*L)
    (So : SpectralData (oddBlock (amp L))) (Se : SpectralData (evenBlock (amp L)))
    (Sab : SpectralData (trC (X (amp L)))) (Sac : SpectralData (trB (X (amp L)))) :
    0<normalizedAC L Sac ∧ normalizedGap L So Se Sab<C*(normalizedAC L Sac)^2 := by
  obtain ⟨h1,h2⟩ := source_quantitative_gap L hL So Se Sab Sac
  have hLp : 0<L := by linarith
  have hpos : 0<1/(128*L^2) := by positivity
  have hAC := hpos.trans_le h2
  refine ⟨hAC,h1.trans_lt ?_⟩
  calc
    _ < C*(1/(128*L^2))^2 := by
      have hh : 16/L^5<C*(1/(128*L^2))^2 := by
        field_simp
        nlinarith only [hlarge]
      exact hh
    _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hpos.le h2 2) hC.le

end Guo

#print axioms Guo.source_quantitative_gap
#print axioms Guo.source_quadratic_gap_disproof
