import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Exp

namespace ConditionalTrialsFormal
open Finset

def expect (p : ℕ→List Bool→ℝ) (f : List Bool→ℝ) : ℕ→List Bool→ℝ
  | 0,h => f h
  | n+1,h => (1-p n h)*expect p f n (false::h)+p n h*expect p f n (true::h)

def successes (h : List Bool) : ℕ := h.count true

def bounds (r : ℝ) (a : ℕ→ℝ) (n : ℕ) := ∏ j∈range n, (1-(1-r)*a j)

theorem expect_mono (p : ℕ→List Bool→ℝ) (f g : List Bool→ℝ)
    (hp : ∀ n h,0≤p n h∧p n h≤1) (hfg : ∀ h,f h≤g h) (n : ℕ) (h : List Bool) :
    expect p f n h≤expect p g n h := by
  induction n generalizing h with
  | zero => exact hfg h
  | succ n ih =>
    simp only [expect]
    exact add_le_add (mul_le_mul_of_nonneg_left (ih _) (sub_nonneg.mpr (hp n h).2))
      (mul_le_mul_of_nonneg_left (ih _) (hp n h).1)

theorem expect_scale (p : ℕ→List Bool→ℝ) (f : List Bool→ℝ) (c : ℝ)
    (n : ℕ) (h : List Bool) :
    expect p (fun u=>c*f u) n h=c*expect p f n h := by
  induction n generalizing h with
  | zero => rfl
  | succ n ih =>
    simp only [expect,ih]
    ring

theorem expect_one (p : ℕ→List Bool→ℝ) (n : ℕ) (h : List Bool) :
    expect p (fun _=>1) n h=1 := by
  induction n generalizing h with
  | zero => rfl
  | succ n ih => simp only [expect,ih]; ring

theorem bounds_nonneg (r : ℝ) (a : ℕ→ℝ) (hr : 0≤r) (hr1 : r≤1)
    (ha : ∀ j,0≤a j∧a j≤1) (n : ℕ) : 0≤bounds r a n := by
  unfold bounds
  apply prod_nonneg
  intro j hj
  nlinarith [mul_nonneg (sub_nonneg.mpr hr1) (sub_nonneg.mpr (ha j).2)]

theorem conditional_mgf (p : ℕ→List Bool→ℝ) (a : ℕ→ℝ) (r : ℝ)
    (hr : 0≤r) (hr1 : r≤1)
    (ha : ∀ j,0≤a j∧a j≤1)
    (hp : ∀ n h,a n≤p n h∧p n h≤1)
    (n : ℕ) (h : List Bool) :
    expect p (fun u=>r^successes u) n h≤r^successes h*bounds r a n := by
  induction n generalizing h with
  | zero => simp [expect,bounds]
  | succ n ih =>
    have hp0 : 0≤p n h := (ha n).1.trans (hp n h).1
    have hp1 : 0≤1-p n h := sub_nonneg.mpr (hp n h).2
    have hb := bounds_nonneg r a hr hr1 ha n
    have hcs : successes (false::h)=successes h := by simp [successes]
    have hct : successes (true::h)=successes h+1 := by simp [successes]
    simp only [expect]
    calc
      _ ≤ (1-p n h)*(r^successes (false::h)*bounds r a n)+
          p n h*(r^successes (true::h)*bounds r a n) :=
        add_le_add (mul_le_mul_of_nonneg_left (ih _) hp1)
          (mul_le_mul_of_nonneg_left (ih _) hp0)
      _ = r^successes h*bounds r a n*(1-(1-r)*p n h) := by rw [hcs,hct,pow_succ]; ring
      _ ≤ r^successes h*bounds r a n*(1-(1-r)*a n) :=
        mul_le_mul_of_nonneg_left (by nlinarith [mul_nonneg (sub_nonneg.mpr hr1) (sub_nonneg.mpr (hp n h).1)])
          (mul_nonneg (pow_nonneg hr _) hb)
      _ = _ := by unfold bounds; rw [prod_range_succ]; ring

theorem lower_tail (p : ℕ→List Bool→ℝ) (a : ℕ→ℝ) (r : ℝ)
    (hr : 0<r) (hr1 : r≤1)
    (ha : ∀ j,0≤a j∧a j≤1)
    (hp : ∀ n h,a n≤p n h∧p n h≤1)
    (n M : ℕ) :
    expect p (fun u=>if successes u≤M then 1 else 0) n [] ≤
      bounds r a n/r^M := by
  have H : ∀ h : List Bool, r^M*(if successes h≤M then 1 else 0)≤r^successes h := by
    intro h
    split_ifs with hM
    · simp only [mul_one]
      exact pow_le_pow_of_le_one hr.le hr1 hM
    · simpa using pow_nonneg hr.le (successes h)
  have HH := expect_mono p _ _ (fun j h=>⟨(ha j).1.trans (hp j h).1,(hp j h).2⟩) H n []
  rw [expect_scale] at HH
  have HHH := conditional_mgf p a r hr.le hr1 ha hp n []
  rw [show successes []=0 by rfl,pow_zero,one_mul] at HHH
  apply (le_div_iff₀ (pow_pos hr M)).2
  nlinarith [HH,HHH]

theorem product_exp_bound (r : ℝ) (a : ℕ→ℝ) (hr : 0≤r) (hr1 : r≤1)
    (ha : ∀ j,0≤a j∧a j≤1) (n : ℕ) :
    bounds r a n≤Real.exp (-(1-r)*(∑ j∈range n,a j)) := by
  unfold bounds
  calc
    _ ≤ ∏ j∈range n,Real.exp (-(1-r)*a j) := by
      apply prod_le_prod
      · intro j hj
        nlinarith [mul_nonneg (sub_nonneg.mpr hr1) (sub_nonneg.mpr (ha j).2)]
      · intro j hj
        linarith [Real.add_one_le_exp (-(1-r)*a j)]
    _ = _ := by rw [←Real.exp_sum,←mul_sum]

theorem harmonic_step (H : ℝ) (hH : 0≤H) (k : ℕ) :
    (1/(1+H))/(k+1:ℝ)≤1/(1+(k+1:ℝ)*H) := by
  have hk : 0<(k:ℝ)+1 := by positivity
  have hden : 0<1+((k:ℝ)+1)*H := by positivity
  rw [div_div]
  apply (div_le_div_iff₀ (mul_pos (by positivity) hk) hden).2
  nlinarith

theorem harmonic_block (N : ℕ) (hN : 0<N) :
    (1/2:ℝ)≤∑ j∈range N, 1/(N+j+1:ℝ) := by
  have hN0 : 0<(N:ℝ) := by exact_mod_cast hN
  calc
    (1/2:ℝ) = ∑ _j∈range N, 1/(2*(N:ℝ)) := by
      simp [Finset.sum_const,nsmul_eq_mul]
      field_simp
    _ ≤ _ := by
      apply sum_le_sum
      intro j hj
      have hj' : (j:ℝ)<(N:ℝ) := by exact_mod_cast mem_range.mp hj
      have hji : (j:ℝ)+1≤N := by exact_mod_cast Nat.succ_le_of_lt (mem_range.mp hj)
      apply one_div_le_one_div_of_le (by positivity)
      linarith

theorem harmonic_dyadic_lower (m : ℕ) :
    (m:ℝ)/2≤∑ j∈range (2^m),1/(j+1:ℝ) := by
  induction m with
  | zero => norm_num
  | succ m ih =>
    rw [pow_succ, mul_two, sum_range_add]
    push_cast
    have hb := harmonic_block (2^m) (by positivity)
    push_cast at hb
    linarith

theorem dyadic_trial_tail (p : ℕ→List Bool→ℝ) (H κ r : ℝ) (hH : 0≤H)
    (hκ : 0≤κ) (hκ1 : κ≤1) (hr : 0<r) (hr1 : r≤1)
    (hp : ∀ (j : ℕ) h, κ/(1+(j+1:ℝ)*H)≤p j h∧p j h≤1)
    (m M : ℕ) :
    expect p (fun u=>if successes u≤M then 1 else 0) (2^m) []≤
      Real.exp (-(1-r)*κ*((m:ℝ)/2)/(1+H))/r^M := by
  let a (j : ℕ) := κ/(1+(j+1:ℝ)*H)
  have ha : ∀ j,0≤a j∧a j≤1 := by
    intro j
    have hd : 0<1+(j+1:ℝ)*H := by positivity
    exact ⟨div_nonneg hκ hd.le,(div_le_iff₀ hd).2 (by nlinarith)⟩
  have hsum : κ*((m:ℝ)/2)/(1+H)≤∑ j∈range (2^m), a j := by
    calc
      _ ≤ (κ/(1+H))*(∑ j∈range (2^m),1/(j+1:ℝ)) := by
        have hh := mul_le_mul_of_nonneg_left (harmonic_dyadic_lower m) (div_nonneg hκ (by positivity : 0≤1+H))
        convert hh using 1 ; ring
      _ ≤ _ := by
        rw [mul_sum]
        apply sum_le_sum
        intro j hj
        have hh := mul_le_mul_of_nonneg_left (harmonic_step H hH j) hκ
        dsimp [a]
        convert hh using 1 <;> ring
  calc
    _ ≤ bounds r a (2^m)/r^M := lower_tail p a r hr hr1 ha hp _ _
    _ ≤ Real.exp (-(1-r)*(∑ j∈range (2^m),a j))/r^M :=
      div_le_div_of_nonneg_right (product_exp_bound r a hr.le hr1 ha _) (pow_nonneg hr.le _)
    _ ≤ _ := by
      apply div_le_div_of_nonneg_right _ (pow_nonneg hr.le _)
      apply Real.exp_le_exp.mpr
      have hh := mul_le_mul_of_nonpos_left hsum (show -(1-r)≤0 by linarith)
      convert hh using 1 ; ring

end ConditionalTrialsFormal
#print axioms ConditionalTrialsFormal.expect_mono
#print axioms ConditionalTrialsFormal.expect_scale
#print axioms ConditionalTrialsFormal.expect_one
#print axioms ConditionalTrialsFormal.bounds_nonneg
#print axioms ConditionalTrialsFormal.conditional_mgf
#print axioms ConditionalTrialsFormal.lower_tail
#print axioms ConditionalTrialsFormal.product_exp_bound
#print axioms ConditionalTrialsFormal.harmonic_step
#print axioms ConditionalTrialsFormal.harmonic_block
#print axioms ConditionalTrialsFormal.harmonic_dyadic_lower
#print axioms ConditionalTrialsFormal.dyadic_trial_tail
