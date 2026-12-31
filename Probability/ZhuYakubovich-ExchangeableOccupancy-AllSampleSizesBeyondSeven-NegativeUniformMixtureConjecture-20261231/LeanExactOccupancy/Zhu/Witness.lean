import Zhu.RareMass
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

theorem statistic_bound (n : ℕ) (hn : 8≤n) (e : ℚ) (he : 0≤e) (he1 : e≤1) :
    linearStat n (occupancyLaw (atomWeight e) n) ≤ shiftedStat n*((n:ℚ)*e*(1-e)^(n-1)) + ((n:ℚ)*((n:ℚ)-1)/2)*e^2 := by
  classical
  rw [actual_stat_conditional]
  have hpoint (b : Fin n→Bool) : conditionalStat b ≤
      shiftedStat n*(if rareCount b=1 then 1 else 0) + (if 2≤rareCount b then 1 else 0) := by
    by_cases h0 : rareCount b=0
    · rw [rare_zero b h0,conditional_no_rare n hn]
      simp [rareCount,rareSet]
    · by_cases h1 : rareCount b=1
      · obtain ⟨i,rfl⟩ := (rare_one b).mp h1
        obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
        rw [conditional_one_rare m (by omega) i]
        simp [h1]
      · have h₂ : 2≤rareCount b := by omega
        simpa [h1,h₂] using (conditional_bounds n hn b).2
  have H := Finset.sum_le_sum (fun b (_ : b∈Finset.univ) => mul_le_mul_of_nonneg_left (hpoint b) (flag_nonneg e he he1 b))
  refine le_trans H ?_
  have heq (b : Fin n→Bool) : flagWeight e b*(shiftedStat n*(if rareCount b=1 then 1 else 0)+(if 2≤rareCount b then 1 else 0)) =
      shiftedStat n*(if rareCount b=1 then flagWeight e b else 0)+(if 2≤rareCount b then flagWeight e b else 0) := by
    by_cases h1 : rareCount b=1 <;> by_cases h2 : 2≤rareCount b <;> simp [h1,h2] <;> ring
  simp_rw [heq,Finset.sum_add_distrib,←Finset.mul_sum,rare_one_mass]
  gcongr
  exact rare_two_mass_sharp e he he1 n

theorem bernoulli_lower (e : ℚ) (_he : 0≤e) (he1 : e≤1) (m : ℕ) : 1-(m:ℚ)*e ≤ (1-e)^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ,Nat.cast_succ]
    have hh := mul_le_mul_of_nonneg_right ih (sub_nonneg.mpr he1)
    nlinarith [mul_nonneg (by positivity : 0<=(m:ℚ)) (sq_nonneg e)]

noncomputable def epsilon (n : ℕ) : ℚ := -shiftedStat n/(2*((n:ℚ)-1))

theorem epsilon_pos (n : ℕ) (hn : 8≤n) : 0<epsilon n := by
  unfold epsilon
  exact div_pos (neg_pos.mpr (shifted_negative n hn)) (by
    have h : (8:ℚ)≤n := by exact_mod_cast hn
    linarith)

theorem epsilon_le (n : ℕ) (hn : 8≤n) : epsilon n≤1/(2*((n:ℚ)-1)) := by
  unfold epsilon
  exact div_le_div_of_nonneg_right (by linarith [shifted_abs_le n hn]) (by
    have h : (8:ℚ)≤n := by exact_mod_cast hn
    linarith)

theorem actual_negative (n : ℕ) (hn : 8≤n) (e : ℚ) (he : 0<e) (heps : e≤epsilon n) :
    linearStat n (occupancyLaw (atomWeight e) n)<0 := by
  let a := -shiftedStat n
  have ha : 0<a := neg_pos.mpr (shifted_negative n hn)
  have ha1 : a≤1 := by dsimp [a]; linarith [shifted_abs_le n hn]
  have hn' : (8:ℚ)≤n := by exact_mod_cast hn
  have hn0 : 0<(n:ℚ) := by linarith
  have hden : 0<2*((n:ℚ)-1) := by linarith
  have he' : e*(2*((n:ℚ)-1))≤a := (le_div_iff₀ hden).mp heps
  have he1 : e≤1 := by nlinarith [mul_nonneg he.le (show 0≤(n:ℚ)-8 by linarith)]
  have hm : 1≤n := by omega
  have hp : (1/2:ℚ)≤(1-e)^(n-1) := by
    have H := bernoulli_lower e he.le he1 (n-1)
    rw [Nat.cast_sub hm,Nat.cast_one] at H
    linarith
  have H := statistic_bound n hn e he.le he1
  rw [show shiftedStat n = -a by simp [a]] at H
  have hmul := mul_le_mul_of_nonneg_left hp (show 0≤a*(n:ℚ)*e by positivity)
  have hsq := mul_le_mul_of_nonneg_right he' (show 0≤(n:ℚ)*e by positivity)
  have hpos : 0<a*(n:ℚ)*e:=by positivity
  nlinarith

theorem atomWeight_positive (n : ℕ) (hn : 8≤n) (e : ℚ) (he : 0<e) (heps : e≤epsilon n) : ∀ i,0<atomWeight e i := by
  have hden : (1:ℚ)<2*((n:ℚ)-1) := by
    have h : (8:ℚ)≤n := by exact_mod_cast hn
    linarith
  have hlt : e<1 := lt_of_le_of_lt (le_trans heps (epsilon_le n hn)) ((div_lt_iff₀ (by linarith : 0<2*((n:ℚ)-1))).mpr (by linarith))
  intro i; cases i <;> simp [atomWeight,he,sub_pos.mpr hlt]

theorem atomWeight_total (e : ℚ) : ∑ i : Option (Fin 3), atomWeight e i=1 := by
  simp [atomWeight,Fintype.sum_option,nsmul_eq_mul]
  ring

end Zhu

#print axioms Zhu.statistic_bound
#print axioms Zhu.bernoulli_lower
#print axioms Zhu.epsilon
#print axioms Zhu.epsilon_pos
#print axioms Zhu.epsilon_le
#print axioms Zhu.actual_negative
#print axioms Zhu.atomWeight_positive
#print axioms Zhu.atomWeight_total
