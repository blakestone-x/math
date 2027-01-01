import ComplexBridge
noncomputable section
namespace Orthoscheme
theorem positive_sorted_critical {p q : ℝ} {A C D : ℂ}
    (hv : 0 < D.im) (hq : 0 < q) (hpq : q ≤ p) (hs : 1 < p+q)
    (hA : A.im = -p*D.im) (hC : C.im = -q*D.im)
    (hcos : Complex.cos D = Complex.sin A * Complex.sin C)
    (hsin : Complex.sin D = (p:ℂ)*Complex.cos A * Complex.sin C + (q:ℂ)*Complex.sin A*Complex.cos C) : False := by
  apply positive_cosine_critical (U:=A-C) (V:=A+C) hv (show 0 ≤ p-q by linarith)
    (show p-q < p+q by linarith) hs
  · rw [Complex.sub_im,hA,hC]; ring
  · rw [Complex.add_im,hA,hC]; ring
  · rw [hcos,Complex.cos_sub,Complex.cos_add]; ring
  · rw [hsin,Complex.sin_add,Complex.sin_sub,Complex.ofReal_add,Complex.ofReal_sub]; ring
theorem positive_critical {p q : ℝ} {A C D : ℂ}
    (hv : 0 < D.im) (hp : 0 < p) (hq : 0 < q) (hs : 1 < p+q)
    (hA : A.im = -p*D.im) (hC : C.im = -q*D.im)
    (hcos : Complex.cos D = Complex.sin A * Complex.sin C)
    (hsin : Complex.sin D = (p:ℂ)*Complex.cos A * Complex.sin C + (q:ℂ)*Complex.sin A*Complex.cos C) : False := by
  rcases le_total q p with h|h
  · exact positive_sorted_critical hv hq h hs hA hC hcos hsin
  · exact positive_sorted_critical (A:=C) (C:=A) hv hp h (by linarith) hC hA
      (by rw [hcos,mul_comm])
      (by rw [hsin]; ring)
theorem upward_critical {p q : ℝ} {A C D : ℂ}
    (hv : 0 < D.im) (hp : p ≠ 0) (hq : q ≠ 0) (hs : 1 < |p|+|q|)
    (hA : A.im = -p*D.im) (hC : C.im = -q*D.im)
    (hcos : Complex.cos D = Complex.sin A * Complex.sin C)
    (hsin : Complex.sin D = (p:ℂ)*Complex.cos A * Complex.sin C + (q:ℂ)*Complex.sin A*Complex.cos C) : False := by
  rcases lt_or_gt_of_ne hp with hp'|hp'
  <;> rcases lt_or_gt_of_ne hq with hq'|hq'
  · apply positive_critical (A := -A) (C := -C) (D:=D) hv (neg_pos.mpr hp') (neg_pos.mpr hq')
    · simpa [abs_of_neg hp',abs_of_neg hq'] using hs
    · rw [Complex.neg_im,hA]; ring
    · rw [Complex.neg_im,hC]; ring
    · simp [Complex.sin_neg,hcos]
    · rw [hsin,Complex.ofReal_neg,Complex.ofReal_neg,Complex.sin_neg,Complex.sin_neg,Complex.cos_neg,Complex.cos_neg]; ring
  · have hD : (D+(Real.pi:ℂ)).im = D.im := by simp
    apply positive_critical (A := -A) (C := C) (D:=D+(Real.pi:ℂ)) (hD ▸ hv)
      (neg_pos.mpr hp') hq'
    · simpa [abs_of_neg hp',abs_of_pos hq'] using hs
    · rw [Complex.neg_im,hA,hD]; ring
    · rw [hD,hC]
    · rw [Complex.cos_add_pi,Complex.sin_neg,hcos]; ring
    · rw [Complex.sin_add_pi,hsin,Complex.ofReal_neg,Complex.sin_neg,Complex.cos_neg]; ring
  · have hD : (D+(Real.pi:ℂ)).im = D.im := by simp
    apply positive_critical (A := A) (C := -C) (D:=D+(Real.pi:ℂ)) (hD ▸ hv)
      hp' (neg_pos.mpr hq')
    · simpa [abs_of_pos hp',abs_of_neg hq'] using hs
    · rw [hD,hA]
    · rw [Complex.neg_im,hC,hD]; ring
    · rw [Complex.cos_add_pi,Complex.sin_neg,hcos]; ring
    · rw [Complex.sin_add_pi,hsin,Complex.ofReal_neg,Complex.sin_neg,Complex.cos_neg]; ring
  · exact positive_critical hv hp' hq' (by simpa [abs_of_pos hp',abs_of_pos hq'] using hs) hA hC hcos hsin
theorem no_nonreal_critical_trigonometric_solution {p q : ℝ} {A C D : ℂ}
    (hp : p ≠ 0) (hq : q ≠ 0) (hs : 1 < |p|+|q|) (hD : D.im ≠ 0)
    (hA : A.im = -p*D.im) (hC : C.im = -q*D.im)
    (hcos : Complex.cos D = Complex.sin A * Complex.sin C)
    (hsin : Complex.sin D = (p:ℂ)*Complex.cos A * Complex.sin C + (q:ℂ)*Complex.sin A*Complex.cos C) : False := by
  rcases lt_or_gt_of_ne hD with h|h
  · apply upward_critical (A:=star A) (C:=star C) (D:=star D) (by simpa using neg_pos.mpr h) hp hq hs
    · simp [hA]
    · simp [hC]
    · change Complex.cos (starRingEnd ℂ D) = Complex.sin (starRingEnd ℂ A) * Complex.sin (starRingEnd ℂ C)
      rw [Complex.cos_conj,Complex.sin_conj,Complex.sin_conj,← map_mul,hcos]
    · change Complex.sin (starRingEnd ℂ D) = (p:ℂ)*Complex.cos (starRingEnd ℂ A)*Complex.sin (starRingEnd ℂ C) +
          (q:ℂ)*Complex.sin (starRingEnd ℂ A)*Complex.cos (starRingEnd ℂ C)
      rw [Complex.sin_conj,Complex.cos_conj,Complex.sin_conj,Complex.sin_conj,Complex.cos_conj,hsin]
      simp
  · exact upward_critical h hp hq hs hA hC hcos hsin
end Orthoscheme

#print axioms Orthoscheme.positive_sorted_critical
#print axioms Orthoscheme.positive_critical
#print axioms Orthoscheme.upward_critical
#print axioms Orthoscheme.no_nonreal_critical_trigonometric_solution
