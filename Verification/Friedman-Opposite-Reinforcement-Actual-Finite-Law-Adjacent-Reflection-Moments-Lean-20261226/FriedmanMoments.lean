import FriedmanUrn
open Finset
namespace FriedmanUrn

theorem lower_support_zero (s j : ℤ) (n : ℕ) (r : ℤ) (hr : r<j) : law s j n r=0 := by
  induction n generalizing r with
  | zero => simp [law,ne_of_lt hr]
  | succ n ih =>
    simp only [law]
    rw [ih r hr,ih (r-1) (by omega)]
    ring
theorem law_nonnegative (s j : ℤ) (hj : 0 ≤ j) (hsj : j ≤ s) (n : ℕ) (r : ℤ) :
    0 ≤ law s j n r := by
  induction n generalizing r with
  | zero => simp [law]; split_ifs <;> norm_num
  | succ n ih =>
    by_cases hl:r<j
    · rw [lower_support_zero _ _ _ _ hl]
    by_cases hu:j+((n+1:ℕ):ℤ)<r
    · rw [upper_support_zero _ _ _ _ hu]
    rw [law]
    exact add_nonneg (mul_nonneg (by omega) (ih r)) (mul_nonneg (by omega) (ih (r-1)))

/-- Weighted one-step path-count identity on the actual finite support. -/
theorem weighted_step (s j : ℤ) (n : ℕ) (g : ℤ→ℤ) :
    (∑ k∈range (n+2),g (j+(k:ℤ))*law s j (n+1) (j+(k:ℤ)))=
    ∑ k∈range (n+1),(g (j+(k:ℤ))*(j+(k:ℤ))+g (j+(k:ℤ)+1)*(s+(n:ℤ)-(j+(k:ℤ))))*law s j n (j+(k:ℤ)) := by
  have h1 : (∑ k∈range (n+2),g (j+(k:ℤ))*((j+(k:ℤ))*law s j n (j+(k:ℤ))))=
      ∑ k∈range (n+1),g (j+(k:ℤ))*((j+(k:ℤ))*law s j n (j+(k:ℤ))) := by
    rw [Finset.sum_range_succ]
    rw [upper_support_zero _ _ _ _ (by omega)]
    simp
  have h2 : (∑ k∈range (n+2),g (j+(k:ℤ))*((s+(n:ℤ)-(j+(k:ℤ))+1)*law s j n (j+(k:ℤ)-1)))=
      ∑ k∈range (n+1),g (j+(k:ℤ)+1)*((s+(n:ℤ)-(j+(k:ℤ)))*law s j n (j+(k:ℤ))) := by
    rw [Finset.sum_range_succ']
    simp only [Nat.cast_zero,add_zero]
    rw [lower_support_zero _ _ _ _ (by omega)]
    simp only [mul_zero,add_zero]
    apply Finset.sum_congr rfl
    intro k hk
    simp only [Nat.cast_succ,←add_assoc,add_sub_cancel_right]
    ring
  simp only [law,mul_add]
  rw [Finset.sum_add_distrib,h1,h2,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem mass_count_sum (s j : ℤ) (n : ℕ) :
    (∑ k∈range (n+1),law s j n (j+(k:ℤ)))=denominator s n := by
  induction n with
  | zero => simp [law,denominator]
  | succ n ih =>
    have h := weighted_step s j n (fun _=>1)
    simp only [one_mul] at h
    rw [h,denominator]
    have he (k : ℕ) : j+(k:ℤ)+(s+(n:ℤ)-(j+(k:ℤ)))=s+(n:ℤ) := by ring
    simp_rw [he,←Finset.mul_sum,ih,mul_comm]

theorem probability_nonneg (s j : ℤ) (hs : 0<s) (hj : 0 ≤ j) (hsj : j ≤ s) (n : ℕ) (r : ℤ) :
    0 ≤ probability s j n r :=
  div_nonneg (by exact_mod_cast law_nonnegative s j hj hsj n r) (by exact_mod_cast (denominator_pos s hs n).le)
theorem probability_sum (s j : ℤ) (hs : 0<s) (n : ℕ) :
    (∑ k∈range (n+1),probability s j n (j+(k:ℤ)))=1 := by
  unfold probability
  rw [←Finset.sum_div]
  have h : (∑ k∈range (n+1),(law s j n (j+(k:ℤ)):ℝ))=(denominator s n:ℝ) := by exact_mod_cast mass_count_sum s j n
  rw [h,div_self]
  exact_mod_cast (denominator_pos s hs n).ne'
theorem probability_step (s j : ℤ) (hs : 0<s) (n : ℕ) (r : ℤ) :
    probability s j (n+1) r=
      (r:ℝ)/((s:ℝ)+(n:ℝ))*probability s j n r+
      ((s:ℝ)+(n:ℝ)-(r:ℝ)+1)/((s:ℝ)+(n:ℝ))*probability s j n (r-1) := by
  unfold probability
  rw [law,denominator]
  push_cast
  rw [div_mul_eq_div_div]
  ring
theorem killed_probability_step (s j : ℤ) (n : ℕ) (r : ℤ) :
    killedProbability s j (n+1) r=
      if 2*r>s+(n:ℤ)+1 then
        (r:ℝ)/((s:ℝ)+(n:ℝ))*killedProbability s j n r+
        ((s:ℝ)+(n:ℝ)-(r:ℝ)+1)/((s:ℝ)+(n:ℝ))*killedProbability s j n (r-1) else 0 := by
  unfold killedProbability
  rw [killed,denominator]
  split_ifs
  · push_cast; rw [div_mul_eq_div_div]; ring
  · simp

def momentCount (s j : ℤ) (n q : ℕ) : ℤ :=
  ∑ k∈range (n+1),(2*(j+(k:ℤ))-s-(n:ℤ))^q*law s j n (j+(k:ℤ))
theorem first_moment_count_step (s j : ℤ) (n : ℕ) :
    momentCount s j (n+1) 1=(s+(n:ℤ)-1)*momentCount s j n 1 := by
  unfold momentCount
  have h := weighted_step s j n (fun r=> (2*r-s-((n+1:ℕ):ℤ))^1)
  rw [h,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  push_cast
  ring
theorem second_moment_count_step (s j : ℤ) (n : ℕ) :
    momentCount s j (n+1) 2=(s+(n:ℤ)-2)*momentCount s j n 2+(s+(n:ℤ))*denominator s n := by
  unfold momentCount
  have h := weighted_step s j n (fun r=> (2*r-s-((n+1:ℕ):ℤ))^2)
  rw [h,←mass_count_sum s j n,Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k hk
  push_cast
  ring
noncomputable def moment (s j : ℤ) (n q : ℕ) : ℝ :=
  ∑ k∈range (n+1),(2*((j:ℝ)+(k:ℝ))-(s:ℝ)-(n:ℝ))^q*probability s j n (j+(k:ℤ))
theorem moment_normalized (s j : ℤ) (n q : ℕ) :
    moment s j n q=(momentCount s j n q:ℝ)/(denominator s n:ℝ) := by
  unfold moment momentCount probability
  push_cast
  simp_rw [←mul_div_assoc,←Finset.sum_div]
theorem first_moment_step (s j : ℤ) (n : ℕ) :
    moment s j (n+1) 1=(((s:ℝ)+(n:ℝ)-1)/((s:ℝ)+(n:ℝ)))*moment s j n 1 := by
  rw [moment_normalized,moment_normalized,first_moment_count_step,denominator]
  push_cast
  rw [div_mul_eq_div_div]
  ring
theorem second_moment_step (s j : ℤ) (hs : 0<s) (n : ℕ) :
    moment s j (n+1) 2= (1-2/((s:ℝ)+(n:ℝ)))*moment s j n 2+1 := by
  rw [moment_normalized,moment_normalized,second_moment_count_step,denominator]
  push_cast
  have h1 : (0:ℝ)<(denominator s n:ℝ) := by exact_mod_cast denominator_pos s hs n
  have h2 : (0:ℝ)<(s:ℝ)+(n:ℝ) := by exact_mod_cast (by omega : 0<s+(n:ℤ))
  field_simp [h1.ne',h2.ne']
  <;> ring
theorem moment_initial (s j : ℤ) (q : ℕ) :
    moment s j 0 q=(2*(j:ℝ)-(s:ℝ))^q := by
  simp [moment,probability,law,denominator]
theorem first_moment_closed (s j : ℤ) (hs : 1<s) (n : ℕ) :
    moment s j n 1=(2*(j:ℝ)-(s:ℝ))*((s:ℝ)-1)/((s:ℝ)+(n:ℝ)-1) := by
  have hS : (1:ℝ)<(s:ℝ) := by exact_mod_cast hs
  induction n with
  | zero =>
    rw [moment_initial]
    norm_num
    field_simp [show (s:ℝ)-1≠0 by linarith]
  | succ n ih =>
    rw [first_moment_step,ih]
    push_cast
    have hn : (0:ℝ)≤n := by positivity
    have h1 : (s:ℝ)+(n:ℝ)-1≠0 := by linarith
    have h2 : (s:ℝ)+(n:ℝ)≠0 := by linarith
    rw [show (s:ℝ)+((n:ℝ)+1)-1=(s:ℝ)+(n:ℝ) by ring]
    field_simp [h1,h2]
    <;> ring
theorem second_moment_closed (s j : ℤ) (hs : 2<s) (n : ℕ) :
    moment s j n 2=((s:ℝ)+(n:ℝ))/3+
      ((2*(j:ℝ)-(s:ℝ))^2-(s:ℝ)/3)*((s:ℝ)-1)*((s:ℝ)-2)/
        (((s:ℝ)+(n:ℝ)-1)*((s:ℝ)+(n:ℝ)-2)) := by
  have hS : (2:ℝ)<(s:ℝ) := by exact_mod_cast hs
  induction n with
  | zero =>
    rw [moment_initial]
    norm_num
    field_simp [show (s:ℝ)-1≠0 by linarith,show (s:ℝ)-2≠0 by linarith]
    <;> ring
  | succ n ih =>
    rw [second_moment_step s j (by omega),ih]
    push_cast
    have hn : (0:ℝ)≤n := by positivity
    have h0 : (s:ℝ)+(n:ℝ)≠0 := by linarith
    have h1 : (s:ℝ)+(n:ℝ)-1≠0 := by linarith
    have h2 : (s:ℝ)+(n:ℝ)-2≠0 := by linarith
    rw [show (s:ℝ)+((n:ℝ)+1)-1=(s:ℝ)+(n:ℝ) by ring,
      show (s:ℝ)+((n:ℝ)+1)-2=(s:ℝ)+(n:ℝ)-1 by ring]
    field_simp [h0,h1,h2]
    <;> ring
noncomputable def imbalanceVariance (s j : ℤ) (n : ℕ) : ℝ :=
  moment s j n 2-(moment s j n 1)^2
theorem imbalance_variance_closed (s j : ℤ) (hs : 2<s) (n : ℕ) :
    imbalanceVariance s j n=
      ((s:ℝ)+(n:ℝ))/3-(s:ℝ)*((s:ℝ)-1)*((s:ℝ)-2)/
        (3*((s:ℝ)+(n:ℝ)-1)*((s:ℝ)+(n:ℝ)-2))-
      (2*(j:ℝ)-(s:ℝ))^2*((s:ℝ)-1)*(n:ℝ)/
        (((s:ℝ)+(n:ℝ)-1)^2*((s:ℝ)+(n:ℝ)-2)) := by
  unfold imbalanceVariance
  rw [first_moment_closed s j (by omega),second_moment_closed s j hs]
  have hS : (2:ℝ)<(s:ℝ) := by exact_mod_cast hs
  have hn : (0:ℝ)≤n := by positivity
  have h1 : (s:ℝ)+(n:ℝ)-1≠0 := by linarith
  have h2 : (s:ℝ)+(n:ℝ)-2≠0 := by linarith
  field_simp [h1,h2]
  <;> ring
#print axioms first_moment_closed
#print axioms second_moment_closed
#print axioms imbalance_variance_closed
#print axioms weighted_step
#print axioms mass_count_sum
#print axioms probability_nonneg
#print axioms probability_sum
#print axioms probability_step
#print axioms killed_probability_step
#print axioms first_moment_count_step
#print axioms second_moment_count_step
#print axioms first_moment_step
#print axioms second_moment_step
end FriedmanUrn
