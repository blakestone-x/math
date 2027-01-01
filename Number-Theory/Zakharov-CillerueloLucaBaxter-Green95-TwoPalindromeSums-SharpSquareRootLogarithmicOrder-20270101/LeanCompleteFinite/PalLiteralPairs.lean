import PalSampleProb
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem literal_pair_far (g m d j k:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hjk:j+d+2 ≤ k)
    (hwk:k+d+2 ≤ m/2):
    sampleProbability g m d (fun x=>SampleSuccess g m d j x  ∧  SampleSuccess g m d k x)=
      (((g:ℚ)-1)/g)^8/(g:ℚ)^(2*d):=by
  rw [literal_pair_mask g m d j k hg hj (by omega) (by omega) hwk]
  have H:=eligible_bounds m d k (by omega) hwk
  exact global_pair_far g _ _ d j k hg hj hjk H.1 H.2

theorem literal_pair_adjacent (g m d j:ℕ) (hg:2 ≤ g) (hd:0<d) (hj:1 ≤ j)
    (hw:j+d+1+d+2 ≤ m/2):
    sampleProbability g m d (fun x=>SampleSuccess g m d j x  ∧  SampleSuccess g m d (j+d+1) x)=
      (((g:ℚ)-1)/g)^7/(g:ℚ)^(2*d):=by
  rw [literal_pair_mask g m d j (j+d+1) hg hj (by omega) (by omega) (by omega)]
  have H:=eligible_bounds m d (j+d+1) (by omega) (by omega : j+d+1+d+2 ≤ m/2)
  exact global_pair_adjacent g _ _ d j hg hd hj H.1 (by omega)

theorem literal_pair_adjacent_zero (g m j:ℕ) (hg:2 ≤ g) (hj:1 ≤ j)
    (hw:j+3 ≤ m/2):
    sampleProbability g m 0 (fun x=>SampleSuccess g m 0 j x  ∧  SampleSuccess g m 0 (j+1) x)=
      (((g:ℚ)-1)/g)^6:=by
  rw [literal_pair_mask g m 0 j (j+1) hg hj (by omega) (by omega) (by omega)]
  have H:=eligible_bounds m 0 (j+1) (by omega) (by omega : j+1+0+2 ≤ m/2)
  exact global_pair_adjacent_zero g _ _ j hg hj (by omega) (by omega)

theorem literal_pair_impossible (g m d j k:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hjk:j<k) (hk:k ≤ j+d)
    (hw:k+d+2 ≤ m/2):
    sampleProbability g m d (fun x=>SampleSuccess g m d j x  ∧  SampleSuccess g m d k x)=0:=by
  rw [literal_pair_mask g m d j k hg hj (by omega) (by omega) hw]
  have H:=eligible_bounds m d k (by omega) hw
  exact global_pair_impossible g _ _ d j k hg hjk hk (by omega)

theorem literal_pair_upper (g m d j k:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hjk:j<k)
    (hw:k+d+2 ≤ m/2):
    sampleProbability g m d (fun x=>SampleSuccess g m d j x  ∧  SampleSuccess g m d k x) ≤ 
      ((g:ℚ)/((g:ℚ)-1))^2 * ((((g:ℚ)-1)/g)^4/(g:ℚ)^d)^2:=by
  let a:ℚ:=((g:ℚ)-1)/g
  have hg':(1:ℚ)<g:=by exact_mod_cast (show 1<g by omega)
  have ha:0<a:=by dsimp [a]; exact div_pos (sub_pos.mpr hg') (by linarith)
  have ha1:a ≤ 1:=by dsimp [a]; rw [div_le_iff₀ (by linarith : (0:ℚ)<g)]; linarith
  have h0:(g:ℚ) ≠ 0:=by linarith
  have h1:(g:ℚ)-1 ≠ 0:=by linarith
  have H:((g:ℚ)/((g:ℚ)-1))^2 * (a^4/(g:ℚ)^d)^2=a^6/(g:ℚ)^(2*d):=by
    rw [Nat.mul_comm 2 d,pow_mul,div_pow]
    dsimp [a]
    field_simp
  change _ ≤ ((g:ℚ)/((g:ℚ)-1))^2 * (a^4/(g:ℚ)^d)^2
  rw [H]
  by_cases h:k ≤ j+d
  · rw [literal_pair_impossible g m d j k hg hj hjk h hw]
    positivity
  · by_cases h':k=j+d+1
    · subst k
      by_cases hd:d=0
      · subst d
        rw [literal_pair_adjacent_zero g m j hg hj (by omega)]
        simp [a]
      · rw [literal_pair_adjacent g m d j hg (by omega) hj hw]
        apply div_le_div_of_nonneg_right _ (by positivity)
        change a^7 ≤ a^6
        exact pow_le_pow_of_le_one ha.le ha1 (by norm_num)
    · rw [literal_pair_far g m d j k hg hj (by omega) hw]
      apply div_le_div_of_nonneg_right _ (by positivity)
      change a^8 ≤ a^6
      exact pow_le_pow_of_le_one ha.le ha1 (by norm_num)

end
end Palindrome
#print axioms Palindrome.literal_pair_far
#print axioms Palindrome.literal_pair_adjacent
#print axioms Palindrome.literal_pair_adjacent_zero
#print axioms Palindrome.literal_pair_impossible
#print axioms Palindrome.literal_pair_upper
