import ChordDerivative

open scoped BigOperators
namespace HelixChord
abbrev Coord (m : ℕ) := Unit ⊕ (Fin m × Bool)
noncomputable def gRaw (m : ℕ) (t : ℝ) : Coord m → ℝ
  | Sum.inl _ => t
  | Sum.inr (j,false) => b j.val*(Real.cos (omega j.val*t)-1)
  | Sum.inr (j,true) => b j.val*Real.sin (omega j.val*t)
noncomputable def gamma (m : ℕ) (t : ℝ) : EuclideanSpace ℝ (Coord m) :=
  WithLp.toLp 2 (gRaw m t)
theorem gamma_apply (m : ℕ) (t : ℝ) (i : Coord m) : gamma m t i = gRaw m t i := rfl
theorem gamma_injective (m : ℕ) : Function.Injective (gamma m) := by
  intro s t h
  exact congrArg (fun x : EuclideanSpace ℝ (Coord m) => x (Sum.inl ())) h
theorem block_chord (a x y : ℝ) :
    (a*(Real.cos x-1)-a*(Real.cos y-1))^2+(a*Real.sin x-a*Real.sin y)^2 =
      2*a^2*(1-Real.cos (x-y)) := by
  rw [Real.cos_sub]
  linear_combination a^2*Real.sin_sq_add_cos_sq x + a^2*Real.sin_sq_add_cos_sq y
theorem gamma_dist_sq (m : ℕ) (s t : ℝ) :
    dist (gamma m t) (gamma m s)^2 = chordD m (t-s) := by
  rw [EuclideanSpace.dist_sq_eq,Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [Fintype.sum_unique, Fintype.sum_bool, gamma_apply,gRaw,Real.dist_eq, sq_abs]
  unfold chordD
  rw [← Fin.sum_univ_eq_sum_range]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  rw [show omega j.val*(t-s) = omega j.val*t-omega j.val*s by ring]
  first | exact block_chord _ _ _ | rw [add_comm]; exact block_chord _ _ _
theorem gamma_endpoint (m : ℕ) : dist (gamma m 1) (gamma m 0) = 1 := by
  have hh := gamma_dist_sq m 0 1
  rw [sub_zero] at hh
  have hz : chordD m 1 = 1 := by
    unfold chordD
    simp only [one_pow,mul_one]
    have hc (j : ℕ) : Real.cos (omega j) = 1 := by
      unfold omega
      rw [mul_comm]
      exact_mod_cast Real.cos_nat_mul_two_pi (200^(j+1))
    simp [hc]
  rw [hz] at hh
  nlinarith [dist_nonneg (x:=gamma m 1) (y:=gamma m 0)]
theorem gamma_chord_strict (m : ℕ) (s t u v : ℝ) (hst : s ≤ t) (huv : u ≤ v) (h : t-s < v-u) :
    dist (gamma m t) (gamma m s) < dist (gamma m v) (gamma m u) := by
  have hD := chordD_strict_mono m (show t-s ∈ Set.Ici 0 from sub_nonneg.mpr hst) (show v-u ∈ Set.Ici 0 from sub_nonneg.mpr huv) h
  rw [← gamma_dist_sq m s t,← gamma_dist_sq m u v] at hD
  nlinarith [dist_nonneg (x:=gamma m t) (y:=gamma m s),dist_nonneg (x:=gamma m v) (y:=gamma m u)]
theorem gamma_increasing_chords (m : ℕ) {t1 t2 t3 t4 : ℝ} (h12 : t1 ≤ t2) (h23 : t2 ≤ t3) (h34 : t3 ≤ t4) :
    dist (gamma m t3) (gamma m t2) ≤ dist (gamma m t4) (gamma m t1) := by
  rcases lt_or_eq_of_le (show t3-t2 ≤ t4-t1 by linarith) with h|h
  · exact (gamma_chord_strict m t2 t3 t1 t4 h23 (by linarith) h).le
  · have h1 := gamma_dist_sq m t2 t3
    have h2 := gamma_dist_sq m t1 t4
    rw [h] at h1
    nlinarith [dist_nonneg (x:=gamma m t3) (y:=gamma m t2),dist_nonneg (x:=gamma m t4) (y:=gamma m t1)]
theorem weight_sum (m : ℕ) : 1+(∑ j ∈ Finset.range m,w j) = (4:ℝ)^m := by
  induction m with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,pow_succ]
    unfold w at *
    linarith
end HelixChord

#print axioms HelixChord.Coord
#print axioms HelixChord.gRaw
#print axioms HelixChord.gamma
#print axioms HelixChord.gamma_apply
#print axioms HelixChord.gamma_injective
#print axioms HelixChord.block_chord
#print axioms HelixChord.gamma_dist_sq
#print axioms HelixChord.gamma_endpoint
#print axioms HelixChord.gamma_chord_strict
#print axioms HelixChord.gamma_increasing_chords
#print axioms HelixChord.weight_sum
