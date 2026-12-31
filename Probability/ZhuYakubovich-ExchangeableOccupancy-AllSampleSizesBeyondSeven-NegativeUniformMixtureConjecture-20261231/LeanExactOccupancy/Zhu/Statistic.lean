import Zhu.Counts
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A : Type*} [Fintype A] [DecidableEq A]

def coef (n r : ℕ) : ℚ := if r=1 then 1/(S n 1:ℚ) else if r=2 then -1/(S n 2:ℚ) else if r=3 then 1/(2*(S n 3:ℚ)) else if r=4 then -1/(6*(S n 4:ℚ)) else 0

def linearStat (n : ℕ) (u : ℕ→ℚ) : ℚ := u 1/(S n 1:ℚ)-u 2/(S n 2:ℚ)+u 3/(2*(S n 3:ℚ))-u 4/(6*(S n 4:ℚ))

theorem coef_bounds (n r : ℕ) (hn : 8≤n) : -1≤coef n r ∧ coef n r≤1 := by
  have h1 : (1:ℚ)≤S n 1 := by exact_mod_cast S_pos n 1 (by omega) (by omega)
  have h2 : (1:ℚ)≤S n 2 := by exact_mod_cast S_pos n 2 (by omega) (by omega)
  have h3 : (1:ℚ)≤S n 3 := by exact_mod_cast S_pos n 3 (by omega) (by omega)
  have h4 : (1:ℚ)≤S n 4 := by exact_mod_cast S_pos n 4 (by omega) (by omega)
  have p1 : (0:ℚ)<S n 1 := by linarith
  have p2 : (0:ℚ)<S n 2 := by linarith
  have p3 : (0:ℚ)<2*(S n 3:ℚ) := by linarith
  have p4 : (0:ℚ)<6*(S n 4:ℚ) := by linarith
  unfold coef
  split
  · exact ⟨(le_div_iff₀ p1).mpr (by linarith),(div_le_iff₀ p1).mpr (by linarith)⟩
  split
  · exact ⟨(le_div_iff₀ p2).mpr (by linarith),(div_le_iff₀ p2).mpr (by linarith)⟩
  split
  · exact ⟨(le_div_iff₀ p3).mpr (by linarith),(div_le_iff₀ p3).mpr (by linarith)⟩
  split
  · exact ⟨(le_div_iff₀ p4).mpr (by linarith),(div_le_iff₀ p4).mpr (by linarith)⟩
  · norm_num

def weight (w : A→ℚ) (x : Fin n→A) : ℚ := ∏ i, w (x i)

def occupancyLaw (w : A→ℚ) (n r : ℕ) : ℚ := ∑ x : Fin n→A, if occupancy x=r then weight w x else 0

theorem expectation_stat (n : ℕ) (w : A→ℚ) : linearStat n (occupancyLaw w n) = ∑ x : Fin n→A, weight w x * coef n (occupancy x) := by
  simp only [linearStat,occupancyLaw,div_eq_mul_inv,Finset.sum_mul,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  unfold coef
  by_cases h1 : occupancy x=1 <;> by_cases h2 : occupancy x=2 <;> by_cases h3 : occupancy x=3 <;> by_cases h4 : occupancy x=4 <;> simp_all <;> ring

theorem weights_nonneg (w : A→ℚ) (hw : ∀ i,0≤w i) (x : Fin n→A) : 0≤weight w x := Finset.prod_nonneg (fun i _ => hw (x i))

theorem weights_total (w : A→ℚ) (hw : ∑ i,w i=1) (n : ℕ) : ∑ x : Fin n→A, weight w x = 1 := by
  unfold weight
  rw [←Fintype.prod_sum (fun (_ : Fin n) (i : A) => w i)]; simp [hw]

theorem occupancy_nonneg (w : A→ℚ) (hw : ∀ i,0≤w i) (n r : ℕ) : 0≤occupancyLaw w n r := by
  apply Finset.sum_nonneg
  intro x _; split <;> first | exact weights_nonneg w hw x | norm_num

theorem occupancy_no_more (w : A→ℚ) (n r : ℕ) (hr : Fintype.card A<r) : occupancyLaw w n r=0 := by
  apply Finset.sum_eq_zero
  intro x _
  have hc : occupancy x≤Fintype.card A := Finset.card_le_univ _
  rw [if_neg (by omega)]

def uniformLaw (n m r : ℕ) : ℚ := occupancyLaw (fun _ : Fin m => 1/(m:ℚ)) n r

theorem uniform_formula (n m r : ℕ) : uniformLaw n m r = (S n r:ℚ)*(m.descFactorial r:ℚ)/(m:ℚ)^n := by
  unfold uniformLaw occupancyLaw
  have h (x : Fin n→Fin m) : weight (fun _=>1/(m:ℚ)) x=1/(m:ℚ)^n := by simp [weight,div_pow]
  have he (x : Fin n→Fin m) : (if occupancy x=r then weight (fun _=>1/(m:ℚ)) x else 0) = (if occupancy x=r then 1 else 0)* (1/(m:ℚ)^n) := by
    by_cases hx : occupancy x=r
    · rw [if_pos hx,if_pos hx,one_mul,h]
    · simp [hx]
  simp_rw [he]
  have H : (∑ x : Fin n→Fin m, if occupancy x=r then (1:ℚ) else 0) = (count (Fin m) n r : ℚ) := by simp [count]
  rw [←Finset.sum_mul,H,count_formula,Nat.cast_mul,Fintype.card_fin]
  ring

theorem uniformStat (n m : ℕ) (hn : 8≤n) (hm : 1≤m) (hm4 : m≤4) : 0≤linearStat n (uniformLaw n m) := by
  have h1 : (S n 1:ℚ)≠0 := by exact_mod_cast (S_pos n 1 (by omega) (by omega)).ne'
  have h2 : (S n 2:ℚ)≠0 := by exact_mod_cast (S_pos n 2 (by omega) (by omega)).ne'
  have h3 : (S n 3:ℚ)≠0 := by exact_mod_cast (S_pos n 3 (by omega) (by omega)).ne'
  have h4 : (S n 4:ℚ)≠0 := by exact_mod_cast (S_pos n 4 (by omega) (by omega)).ne'
  unfold linearStat
  simp_rw [uniform_formula]
  interval_cases m <;> norm_num [Nat.descFactorial_succ] <;> field_simp <;> ring_nf <;> norm_num

theorem uniformStat_three_zero (n : ℕ) (hn : 8≤n) : linearStat n (uniformLaw n 3)=0 := by
  have h1 : (S n 1:ℚ)≠0 := by exact_mod_cast (S_pos n 1 (by omega) (by omega)).ne'
  have h2 : (S n 2:ℚ)≠0 := by exact_mod_cast (S_pos n 2 (by omega) (by omega)).ne'
  have h3 : (S n 3:ℚ)≠0 := by exact_mod_cast (S_pos n 3 (by omega) (by omega)).ne'
  have h4 : (S n 4:ℚ)≠0 := by exact_mod_cast (S_pos n 4 (by omega) (by omega)).ne'
  unfold linearStat
  simp_rw [uniform_formula]
  norm_num [Nat.descFactorial_succ]
  field_simp
  ring

end Zhu

#print axioms Zhu.coef
#print axioms Zhu.linearStat
#print axioms Zhu.coef_bounds
#print axioms Zhu.weight
#print axioms Zhu.occupancyLaw
#print axioms Zhu.expectation_stat
#print axioms Zhu.weights_nonneg
#print axioms Zhu.weights_total
#print axioms Zhu.occupancy_nonneg
#print axioms Zhu.occupancy_no_more
#print axioms Zhu.uniformLaw
#print axioms Zhu.uniform_formula
#print axioms Zhu.uniformStat
#print axioms Zhu.uniformStat_three_zero
