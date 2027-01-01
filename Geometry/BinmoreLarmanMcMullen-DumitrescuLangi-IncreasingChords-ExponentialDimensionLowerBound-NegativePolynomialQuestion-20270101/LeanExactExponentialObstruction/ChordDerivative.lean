import SincBounds

open scoped BigOperators
namespace HelixChord
noncomputable def omega (j : ℕ) : ℝ := 2*Real.pi*200^(j+1)
noncomputable def b (j : ℕ) : ℝ := Real.sqrt (w j) / omega j
theorem omega_pos (j : ℕ) : 0 < omega j := by unfold omega; positivity
theorem w_nonneg (j : ℕ) : 0 ≤ w j := by unfold w; positivity
theorem b_sq (j : ℕ) : b j ^ 2 = w j / (omega j)^2 := by
  rw [b,div_pow,Real.sq_sqrt (w_nonneg j)]
theorem omega_scale (j : ℕ) : omega j = 200^j*omega 0 := by
  unfold omega
  rw [pow_succ]
  norm_num
  ring
noncomputable def chordD (m : ℕ) (h : ℝ) : ℝ :=
  h^2 + ∑ j ∈ Finset.range m, 2*(b j)^2*(1-Real.cos (omega j*h))
theorem chordD_deriv (m : ℕ) (h : ℝ) :
    HasDerivAt (chordD m) (2*h + ∑ j ∈ Finset.range m, 2*(b j)^2*omega j*Real.sin (omega j*h)) h := by
  unfold chordD
  have hbase : HasDerivAt (fun x : ℝ => x^2) (2*h) h := by
    convert (hasDerivAt_id h).pow 2 using 1; simp only [id_eq]; ring
  apply hbase.add
  have hd (j : ℕ) : HasDerivAt (fun x : ℝ => 2*(b j)^2*(1-Real.cos (omega j*x))) (2*(b j)^2*omega j*Real.sin (omega j*h)) h := by
    have hc : HasDerivAt (fun x : ℝ => Real.cos (omega j*x)) (-Real.sin (omega j*h)*omega j) h :=
      (Real.hasDerivAt_cos (omega j*h)).comp h (by simpa using ((hasDerivAt_id h).const_mul (omega j)))
    convert ((hasDerivAt_const h (1:ℝ)).sub hc).const_mul (2*(b j)^2) using 1; ring
  have hs := HasDerivAt.sum (u := Finset.range m) (fun j _ => hd j)
  have he : (∑ i ∈ Finset.range m, fun x : ℝ => 2*(b i)^2*(1-Real.cos (omega i*x))) = (fun x : ℝ => ∑ i ∈ Finset.range m, 2*(b i)^2*(1-Real.cos (omega i*x))) := by
    funext x
    simp only [Finset.sum_apply]
  rw [he] at hs
  exact hs
theorem chordD_deriv_sinc (m : ℕ) (h : ℝ) (hh : 0 < h) :
    deriv (chordD m) h = 2*h*(1+sumS m (omega 0*h)) := by
  rw [(chordD_deriv m h).deriv]
  unfold sumS
  rw [mul_add,mul_one,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  have hj := omega_pos j
  rw [show (200:ℝ)^j*(omega 0*h) = omega j*h by rw [omega_scale j]; ring, Real.sinc_of_ne_zero (mul_pos hj hh).ne',b_sq]
  field_simp
theorem chordD_deriv_margin (m : ℕ) (h : ℝ) (hh : 0 < h) :
    2*h*((37:ℝ)/196) ≤ deriv (chordD m) h := by
  rw [chordD_deriv_sinc m h hh]
  exact mul_le_mul_of_nonneg_left (sumS_positive m (omega 0*h) (mul_pos (omega_pos 0) hh)) (by positivity)
theorem chordD_strict_mono (m : ℕ) : StrictMonoOn (chordD m) (Set.Ici 0) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici 0)
  · exact fun x _ => (chordD_deriv m x).continuousAt.continuousWithinAt
  · intro h hh
    rw [interior_Ici] at hh
    have hh' : 0 < h := hh
    exact (by positivity : 0 < 2*h*((37:ℝ)/196)).trans_le (chordD_deriv_margin m h hh')
end HelixChord

#print axioms HelixChord.omega
#print axioms HelixChord.b
#print axioms HelixChord.omega_pos
#print axioms HelixChord.w_nonneg
#print axioms HelixChord.b_sq
#print axioms HelixChord.omega_scale
#print axioms HelixChord.chordD
#print axioms HelixChord.chordD_deriv
#print axioms HelixChord.chordD_deriv_sinc
#print axioms HelixChord.chordD_deriv_margin
#print axioms HelixChord.chordD_strict_mono
