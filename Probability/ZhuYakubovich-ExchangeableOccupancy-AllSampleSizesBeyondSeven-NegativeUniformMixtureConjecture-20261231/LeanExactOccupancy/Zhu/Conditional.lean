import Zhu.Statistic
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def output (b : Fin n→Bool) (x : Fin n→Fin 3) : Fin n→Option (Fin 3) := fun i => if b i then none else some (x i)

def sole (i : Fin n) : Fin n→Bool := fun j => decide (j=i)

def conditionalStat (b : Fin n→Bool) : ℚ := (∑ x : Fin n→Fin 3, coef n (occupancy (output b x))) / 3^n

theorem conditional_bounds (n : ℕ) (hn : 8≤n) (b : Fin n→Bool) : -1≤conditionalStat b ∧ conditionalStat b≤1 := by
  unfold conditionalStat
  have hp : (0:ℚ)<3^n := by positivity
  constructor
  · apply (le_div_iff₀ hp).mpr
    calc
      _ = ∑ _x : Fin n→Fin 3, (-1:ℚ) := by simp [Fintype.card_fun,nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum (fun x _ => (coef_bounds n _ hn).1)
  · apply (div_le_iff₀ hp).mpr
    calc
      _ ≤ ∑ _x : Fin n→Fin 3, (1:ℚ) := Finset.sum_le_sum (fun x _ => (coef_bounds n _ hn).2)
      _ = _ := by simp [Fintype.card_fun,nsmul_eq_mul]

theorem no_rare_occupancy (x : Fin n→Fin 3) : occupancy (output (fun _=>false) x)=occupancy x := by
  have h : labels (output (fun _=>false) x) = (labels x).image some := by
    unfold labels
    rw [Finset.image_image]
    rfl
  rw [occupancy,h,Finset.card_image_of_injective _ (Option.some_injective _)]
  rfl

theorem conditional_no_rare (n : ℕ) (hn : 8≤n) : conditionalStat (fun _ : Fin n=>false)=0 := by
  unfold conditionalStat
  simp_rw [no_rare_occupancy]
  have H := expectation_stat n (fun _ : Fin 3 => 1/(3:ℚ))
  have hweight (x : Fin n→Fin 3) : weight (fun _=>1/(3:ℚ)) x=1/(3:ℚ)^n := by simp [weight,div_pow]
  simp_rw [hweight,←Finset.mul_sum] at H
  change linearStat n (uniformLaw n 3) = (1/3^n)*(∑ x : Fin n→Fin 3, coef n (occupancy x)) at H
  rw [uniformStat_three_zero n hn] at H
  linarith [show (∑ x : Fin n→Fin 3, coef n (occupancy x))/3^n = (1/3^n)*(∑ x : Fin n→Fin 3, coef n (occupancy x)) by ring]

theorem one_rare_labels (i : Fin (n+1)) (a : Fin 3) (x : Fin n→Fin 3) :
    labels (output (sole i) (i.insertNth a x)) = insert none ((labels x).image some) := by
  ext y
  simp only [labels,Finset.mem_image,Finset.mem_univ,true_and,Finset.mem_insert]
  constructor
  · rintro ⟨k,rfl⟩
    rcases Fin.eq_self_or_eq_succAbove i k with rfl|⟨j,rfl⟩
    · left; simp [output,sole]
    · right; exact ⟨x j,⟨j,rfl⟩,by simp [output,sole,Fin.succAbove_ne]⟩
  · rintro (rfl|⟨a',⟨j,rfl⟩,rfl⟩)
    · exact ⟨i,by simp [output,sole]⟩
    · exact ⟨i.succAbove j,by simp [output,sole,Fin.succAbove_ne]⟩

theorem one_rare_occupancy (i : Fin (n+1)) (a : Fin 3) (x : Fin n→Fin 3) :
    occupancy (output (sole i) (i.insertNth a x)) = occupancy x+1 := by
  unfold occupancy
  rw [one_rare_labels,Finset.card_insert_of_notMem (by simp),Finset.card_image_of_injective _ (Option.some_injective _)]

noncomputable def shiftedStat (n : ℕ) : ℚ := B n / 3^(n-1)

theorem shifted_sum (n : ℕ) (hn : 7≤n) :
    ∑ x : Fin n→Fin 3, coef (n+1) (occupancy x+1) = B (n+1) := by
  have hsum (r : ℕ) : (∑ x : Fin n→Fin 3, if occupancy x=r then (1:ℚ) else 0) = (count (Fin 3) n r:ℚ) := by simp [count]
  have hterm (x : Fin n→Fin 3) : coef (n+1) (occupancy x+1) =
      (-1/(S (n+1) 2:ℚ))*(if occupancy x=1 then 1 else 0) +
      (1/(2*(S (n+1) 3:ℚ)))*(if occupancy x=2 then 1 else 0) +
      (-1/(6*(S (n+1) 4:ℚ)))*(if occupancy x=3 then 1 else 0) := by
    have hA : occupancy x≤3 := Finset.card_le_univ _
    have h0 : occupancy x≠0 := by
      obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
      exact occupancy_zero x
    interval_cases h : occupancy x <;> simp_all [coef]
  simp_rw [hterm,Finset.sum_add_distrib,←Finset.mul_sum,hsum,count_formula,Fintype.card_fin]
  unfold B
  rw [Nat.add_sub_cancel]
  norm_num [Nat.descFactorial_succ]
  ring

theorem conditional_one_rare (n : ℕ) (hn : 7≤n) (i : Fin (n+1)) : conditionalStat (sole i) = shiftedStat (n+1) := by
  unfold conditionalStat shiftedStat
  let E := Fin.insertNthEquiv (fun _ : Fin (n+1) => Fin 3) i
  rw [←Fintype.sum_equiv E _ _ (fun _ => rfl),Fintype.sum_prod_type]
  have he (a : Fin 3) (x : Fin n→Fin 3) : E (a,x)=i.insertNth a x := rfl
  simp_rw [he,one_rare_occupancy,shifted_sum n hn]
  simp [nsmul_eq_mul,pow_succ]
  ring

theorem shifted_negative (n : ℕ) (hn : 8≤n) : shiftedStat n<0 := div_neg_of_neg_of_pos (B_negative n hn) (by positivity)

theorem shifted_abs_le (n : ℕ) (hn : 8≤n) : -1≤shiftedStat n := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  rw [←conditional_one_rare m (by omega) (0:Fin (m+1))]
  exact (conditional_bounds _ hn _).1

end Zhu

#print axioms Zhu.output
#print axioms Zhu.sole
#print axioms Zhu.conditionalStat
#print axioms Zhu.conditional_bounds
#print axioms Zhu.no_rare_occupancy
#print axioms Zhu.conditional_no_rare
#print axioms Zhu.one_rare_labels
#print axioms Zhu.one_rare_occupancy
#print axioms Zhu.shiftedStat
#print axioms Zhu.shifted_sum
#print axioms Zhu.conditional_one_rare
#print axioms Zhu.shifted_negative
#print axioms Zhu.shifted_abs_le
