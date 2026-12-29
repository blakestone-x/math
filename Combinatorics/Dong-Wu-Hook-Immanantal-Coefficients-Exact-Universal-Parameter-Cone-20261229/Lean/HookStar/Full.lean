import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Polynomial.Coeff

namespace HookStarFormal

def B (n r : ℕ) : ℝ := (n.choose r : ℝ)

def shiftB (n r k : ℕ) : ℝ := if k≤r then B n (r-k) else 0

def Q (n u r : ℝ) : ℝ := n+(n+u-2)*r-u*r^2

def coefficient (n r : ℕ) (u : ℝ) : ℝ :=
  B (n-2) r+(n:ℝ)*shiftB (n-2) r 1-((n:ℝ)-1)*(u-1)*shiftB (n-2) r 2

theorem choose_left (n r : ℕ) (hr : r≤n+1) :
    B n r*((n:ℝ)+1)=B (n+1) r*((n:ℝ)+1-r) := by
  have h := Nat.choose_mul_succ_eq n r
  have he : ((n+1-r:ℕ):ℝ)=(n:ℝ)+1-r := by rw [Nat.cast_sub hr]; push_cast; rfl
  unfold B
  have hc := congrArg (fun x : ℕ => (x:ℝ)) h
  push_cast at hc
  rw [he] at hc
  exact hc

theorem choose_right (n r : ℕ) :
    ((n:ℝ)+1)*B n r=B (n+1) (r+1)*((r:ℝ)+1) := by
  unfold B
  exact_mod_cast Nat.add_one_mul_choose_eq n r

theorem interior_coeff (d r : ℕ) (hr : 2≤r) (h : r≤d) (u : ℝ) :
    (d+2:ℝ)*coefficient (d+2) r u = B (d+2) r*Q (d+2) u r := by
  have h1 := choose_left d r (by omega)
  have h2 := choose_left (d+1) r (by omega)
  push_cast at h2
  norm_num [add_assoc] at h2
  have h3 : B d r*((d:ℝ)+1)*((d:ℝ)+2)=
      B (d+2) r*((d:ℝ)+2-r)*((d:ℝ)+1-r) := by
    calc
      _ = B (d+1) r*((d:ℝ)+1-r)*((d:ℝ)+2) := by rw [h1]
      _ = (B (d+1) r*((d:ℝ)+2))*((d:ℝ)+1-r) := by ring
      _ = _ := by rw [h2]
  have h4 := choose_right d (r-1)
  have hr1 : r-1+1=r := by omega
  rw [hr1] at h4
  rw [Nat.cast_sub (by omega : 1≤r)] at h4
  push_cast at h4
  have h5 : B d (r-1)*((d:ℝ)+1)*((d:ℝ)+2)=
    B (d+2) r*(r:ℝ)*((d:ℝ)+2-r) := by
    calc
      _ = (((d:ℝ)+1)*B d (r-1))*((d:ℝ)+2) := by ring
      _ = (B (d+1) r*((r:ℝ)-1+1))*((d:ℝ)+2) := by rw [h4]
      _ = (B (d+1) r*((d:ℝ)+2))*(r:ℝ) := by ring
      _ = _ := by rw [h2]; ring
  have h6 := choose_right d (r-2)
  have hr2 : r-2+1=r-1 := by omega
  rw [hr2] at h6
  rw [Nat.cast_sub hr] at h6
  push_cast at h6
  have h7 := choose_right (d+1) (r-1)
  rw [hr1,Nat.cast_sub (by omega : 1≤r)] at h7
  push_cast at h7
  norm_num [add_assoc] at h7
  have h8 : B d (r-2)*((d:ℝ)+1)*((d:ℝ)+2)=
    B (d+2) r*(r:ℝ)*((r:ℝ)-1) := by
    calc
      _ = (((d:ℝ)+1)*B d (r-2))*((d:ℝ)+2) := by ring
      _ = (B (d+1) (r-1)*((r:ℝ)-2+1))*((d:ℝ)+2) := by rw [h6]
      _ = (((d:ℝ)+2)*B (d+1) (r-1))*((r:ℝ)-1) := by ring
      _ = _ := by rw [h7]
  have hsub : d+2-2=d := by omega
  unfold coefficient shiftB Q
  rw [hsub,if_pos (by omega : 1≤r),if_pos hr]
  push_cast
  apply (mul_right_cancel₀ (by positivity : (d:ℝ)+1≠0))
  calc
    _ = B d r*((d:ℝ)+1)*((d:ℝ)+2)+(d+2:ℝ)*(B d (r-1)*((d:ℝ)+1)*((d:ℝ)+2))-
        ((d:ℝ)+1)*(u-1)*(B d (r-2)*((d:ℝ)+1)*((d:ℝ)+2)) := by ring
    _ = _ := by rw [h3,h5,h8]; ring

theorem coeff_zero (d : ℕ) (u : ℝ) :
    (d+2:ℝ)*coefficient (d+2) 0 u = B (d+2) 0*Q (d+2) u 0 := by
  simp [coefficient,shiftB,B,Q]

theorem coeff_one (d : ℕ) (u : ℝ) :
    (d+2:ℝ)*coefficient (d+2) 1 u = B (d+2) 1*Q (d+2) u 1 := by
  simp [coefficient,shiftB,B,Q]
  ring_nf
  simp

theorem coeff_last (d : ℕ) (u : ℝ) :
    (d+2:ℝ)*coefficient (d+2) (d+2) u = B (d+2) (d+2)*Q (d+2) u (d+2) := by
  have hs : d+2-2=d := by omega
  have h1 : 1≤d+2 := by omega
  have h2 : 2≤d+2 := by omega
  have hs1 : d+2-1=d+1 := by omega
  unfold coefficient shiftB Q
  rw [hs,if_pos h1,if_pos h2,hs1]
  unfold B
  rw [Nat.choose_eq_zero_of_lt (by omega : d<d+2),
    Nat.choose_eq_zero_of_lt (by omega : d<d+1)]
  simp
  ring

theorem coeff_penultimate (d : ℕ) (u : ℝ) (hd : 1≤d) :
    (d+2:ℝ)*coefficient (d+2) (d+1) u = B (d+2) (d+1)*Q (d+2) u (d+1) := by
  have hs : d+2-2=d := by omega
  have h1 : 1≤d+1 := by omega
  have h2 : 2≤d+1 := by omega
  have hs1 : d+1-1=d := by omega
  have hs2 : d+1-2=d-1 := by omega
  have hchoose : (d+2).choose (d+1)=d+2 := by
    calc
      _ = (d+2).choose 1 := Nat.choose_symm (show 1≤d+2 by omega)
      _ = _ := by simp
  unfold coefficient shiftB Q
  rw [hs,if_pos h1,if_pos h2,hs1,hs2]
  unfold B
  rw [Nat.choose_eq_zero_of_lt (by omega : d<d+1),Nat.choose_symm hd,hchoose]
  simp
  ring_nf
  simp

theorem all_coeff (n r : ℕ) (hn : 2≤n) (hr : r≤n) (u : ℝ) :
    (n:ℝ)*coefficient n r u = B n r*Q n u r := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 2 d] at hr ⊢
  by_cases h0 : r=0
  · subst r; simpa using coeff_zero d u
  by_cases h1 : r=1
  · subst r; simpa using coeff_one d u
  by_cases hl : r=d+2
  · subst r; simpa using coeff_last d u
  by_cases hp : r=d+1
  · subst r
    have hd : 1≤d := by omega
    simpa using coeff_penultimate d u hd
  · have hr2 : 2≤r := by omega
    have hrd : r≤d := by omega
    simpa using interior_coeff d r hr2 hrd u

theorem normalized_coefficient (n r : ℕ) (hn : 2≤n) (hr : r≤n) (u : ℝ) :
    coefficient n r u = B n r*Q n u r/n := by
  have hn0 : (n:ℝ)≠0 := by positivity
  apply (eq_div_iff hn0).mpr
  rw [mul_comm]
  exact all_coeff n r hn hr u

theorem choose_ratio (n r : ℕ) (hr : r<n) :
    B n r/B n (r+1) = ((r:ℝ)+1)/((n:ℝ)-r) := by
  have hc := Nat.choose_succ_right_eq n r
  have hc' := congrArg (fun x : ℕ => (x:ℝ)) hc
  push_cast at hc'
  rw [Nat.cast_sub hr.le] at hc'
  have hB : B n (r+1)≠0 := by
    unfold B
    exact_mod_cast (Nat.choose_pos (show r+1≤n by omega)).ne'
  have hN : (n:ℝ)-r≠0 := by
    have hh : (r:ℝ)<n := by exact_mod_cast hr
    linarith
  field_simp
  exact hc'.symm

noncomputable def scaledCoeff (n r : ℕ) (beta u : ℝ) : ℝ := beta^r*B n r*Q n u r/n

theorem plus_ratio (n r : ℕ) (hr : r<n) (beta u rho tau : ℝ)
    (hb : 0<beta) (hu : 0<u) (ht : tau<0)
    (hQ : ∀ x : ℝ, Q n u x = -u*(x-rho)*(x-tau))
    (hR : (r:ℝ)+1≠rho) :
    |scaledCoeff n r beta u|/|scaledCoeff n (r+1) beta u| =
      ((r:ℝ)+1)/(beta*((n:ℝ)-r))*
      (|(r:ℝ)-rho|/|(r:ℝ)+1-rho|)*
      (((r:ℝ)-tau)/((r:ℝ)+1-tau)) := by
  have hn : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have hB : 0 < B n r := by
    unfold B; exact_mod_cast Nat.choose_pos hr.le
  have hB1 : 0 < B n (r+1) := by
    unfold B; exact_mod_cast Nat.choose_pos (show r+1≤n by omega)
  have ht0 : 0 < (r:ℝ)-tau := by linarith [Nat.cast_nonneg (α:=ℝ) r]
  have ht1 : 0 < (r:ℝ)+1-tau := by linarith [Nat.cast_nonneg (α:=ℝ) r]
  have hnr : 0 < (n:ℝ)-r := by
    have hh : (r:ℝ)<n := by exact_mod_cast hr
    linarith
  unfold scaledCoeff
  rw [hQ,hQ]
  push_cast
  simp only [abs_div,abs_mul,abs_pow,abs_neg,abs_of_pos hb,abs_of_pos hB,
    abs_of_pos hB1,abs_of_pos hu,abs_of_pos ht0,abs_of_pos ht1,abs_of_pos hn,pow_succ]
  have hrat := choose_ratio n r hr
  have hchoose : B n r*((n:ℝ)-r)=((r:ℝ)+1)*B n (r+1) := by
    field_simp at hrat
    simpa [mul_comm] using hrat
  have hR0 : |(r:ℝ)+1-rho|≠0 := abs_ne_zero.mpr (sub_ne_zero.mpr hR)
  field_simp [hb.ne',hu.ne',ht1.ne',hn.ne',hB1.ne',hnr.ne',hR0]
  linear_combination (abs ((r:ℝ)-rho))*hchoose

open Polynomial in
theorem shifted_polynomial_coeff (d r k : ℕ) (a : ℝ) :
    ((((1+X)^d : Polynomial ℝ)*C a)*X^k).coeff r = a*shiftB d r k := by
  rw [coeff_mul_X_pow']
  unfold shiftB
  split
  · rw [coeff_mul_C,coeff_one_add_X_pow]
    unfold B
    ring
  · simp

open Polynomial in
noncomputable def normalizedPolynomial (n : ℕ) (u : ℝ) : Polynomial ℝ :=
  (1+X)^(n-2)*(1+C (n:ℝ)*X^1-C (((n:ℝ)-1)*(u-1))*X^2)

open Polynomial in
theorem polynomial_coeff (n r : ℕ) (u : ℝ) :
    (normalizedPolynomial n u).coeff r=coefficient n r u := by
  unfold normalizedPolynomial coefficient
  rw [mul_sub,mul_add,mul_one,←mul_assoc,←mul_assoc,coeff_sub,coeff_add,
      coeff_one_add_X_pow,shifted_polynomial_coeff,shifted_polynomial_coeff]
  rfl

theorem exact_polynomial_Q (n r : ℕ) (hn : 2≤n) (hr : r≤n) (u : ℝ) :
    (normalizedPolynomial n u).coeff r = B n r*Q n u r/n := by
  rw [polynomial_coeff]
  exact normalized_coefficient n r hn hr u

end HookStarFormal

#print axioms HookStarFormal.choose_left
#print axioms HookStarFormal.choose_right
#print axioms HookStarFormal.interior_coeff
#print axioms HookStarFormal.coeff_zero
#print axioms HookStarFormal.coeff_one
#print axioms HookStarFormal.coeff_last
#print axioms HookStarFormal.coeff_penultimate
#print axioms HookStarFormal.all_coeff
#print axioms HookStarFormal.normalized_coefficient
#print axioms HookStarFormal.choose_ratio
#print axioms HookStarFormal.plus_ratio
#print axioms HookStarFormal.shifted_polynomial_coeff
#print axioms HookStarFormal.polynomial_coeff
#print axioms HookStarFormal.exact_polynomial_Q
