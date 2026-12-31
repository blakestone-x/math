import Annulus.Weight
open Real
open scoped BigOperators
namespace Annulus
noncomputable section
def coeff4 : ℕ→ℝ
| 0 => 1
| k+1 => coeff4 k * (((k:ℝ)-1/2)*((k:ℝ)-3/2))/(((k:ℝ)+2)*((k:ℝ)+1))

theorem coeff4_zero : coeff4 0=1 := rfl
theorem coeff4_one : coeff4 1=(3/8:ℝ) := by norm_num [coeff4]
theorem coeff4_two : coeff4 2=(-1/64:ℝ) := by norm_num [coeff4]

theorem coeff4_negative {k : ℕ} (hk : 2≤k) : coeff4 k<0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : 2≤k
    · have hkr : (2:ℝ)≤k := by exact_mod_cast h
      rw [coeff4]
      exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (ih h) (mul_pos (by linarith) (by linarith))) (by positivity)
    · have he : k=1 := by omega
      subst k
      rw [coeff4_two]
      norm_num

theorem truncate_three (f : ℕ→ℝ) (hs : Summable f) (hn : ∀ k,3≤k→f k≤0) :
    (∑' k,f k)≤∑ k∈Finset.range 3,f k := by
  let g (k : ℕ) := if k<3 then f k else 0
  have hgzero (k : ℕ) (hk : k∉Finset.range 3) : g k=0 := by
    simpa [g,Finset.mem_range] using (if_neg (show ¬ k<3 by simpa [Finset.mem_range] using hk) : (if k<3 then f k else 0)=0)
  have hg : Summable g := summable_of_ne_finset_zero hgzero
  have hle : ∀ k,f k≤g k := by
    intro k
    by_cases hk : k<3
    · simp [g,hk]
    · simpa [g,hk] using hn k (by omega)
  have h := Summable.tsum_le_tsum hle hs hg
  rw [tsum_eq_sum hgzero] at h
  apply h.trans_eq
  exact Finset.sum_congr rfl (fun k hk=>by simp [g,Finset.mem_range.mp hk])

def Fplus (s : ℝ) : ℝ := 1+3*s^2/8-s^4/64

theorem hypergeom_pointwise_upper (s : ℝ) (hs : Summable (fun k : ℕ=>coeff4 k*s^(2*k))) :
    (∑' k : ℕ,coeff4 k*s^(2*k))≤Fplus s := by
  have h := truncate_three _ hs (fun k hk=>mul_nonpos_of_nonpos_of_nonneg (coeff4_negative (by omega)).le
    (by rw [pow_mul];exact pow_nonneg (sq_nonneg s) _))
  apply h.trans_eq
  norm_num [Finset.sum_range_succ,coeff4_zero,coeff4_one,coeff4_two,Fplus]
  ring

theorem boundary_term_exact (h : ℝ) (hh : 0<h) (h1 : h≤1) (k : Fin 3) :
    coeff4 k.val*I (k.val:ℤ) h=boundaryTerm h k := by
  fin_cases k <;> rw [I_closed _ (by omega) h hh h1] <;>
    norm_num [boundaryTerm,coeff4_zero,coeff4_one,coeff4_two,zpow_natCast,zpow_ofNat]

theorem boundary_series_upper (h : ℝ) (hh : 0<h) (h1 : h≤1)
    (hs : Summable (fun k : ℕ=>coeff4 k*I (k:ℤ) h)) :
    (∑' k : ℕ,coeff4 k*I (k:ℤ) h)≤∑ k : Fin 3,boundaryTerm h k := by
  have he := truncate_three _ hs (fun k hk=>mul_nonpos_of_nonpos_of_nonneg (coeff4_negative (by omega)).le (I_nonnegative _ (by omega) h hh h1))
  calc
    _ ≤ ∑ k : Fin 3,coeff4 k.val*I (k.val:ℤ) h := by simpa only [Fin.sum_univ_eq_sum_range] using he
    _ = _ := Finset.sum_congr rfl (fun k _=>boundary_term_exact h hh h1 k)

theorem boundary_q_upper (h : ℝ) (hh : 0<h) (h1 : h<1)
    (hs : Summable (fun k : ℕ=>coeff4 k*I (k:ℤ) h)) :
    4/((1-h^4)*(1-h^2))*(∑' k : ℕ,coeff4 k*I (k:ℤ) h)≤qplus h := by
  rw [qplus_formula hh.le h1]
  have h4 : 0<1-h^4 := by linarith [pow_lt_pow_left₀ h1 hh.le (show 4≠0 by decide)]
  have h2 : 0<1-h^2 := by linarith [pow_lt_pow_left₀ h1 hh.le (show 2≠0 by decide)]
  exact mul_le_mul_of_nonneg_left (boundary_series_upper h hh h1.le hs) (by positivity)

end
end Annulus

#print axioms Annulus.coeff4
#print axioms Annulus.coeff4_zero
#print axioms Annulus.coeff4_one
#print axioms Annulus.coeff4_two
#print axioms Annulus.coeff4_negative
#print axioms Annulus.truncate_three
#print axioms Annulus.Fplus
#print axioms Annulus.hypergeom_pointwise_upper
#print axioms Annulus.boundary_term_exact
#print axioms Annulus.boundary_series_upper
#print axioms Annulus.boundary_q_upper
