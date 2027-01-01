import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Nat.Log
import PalDecay
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem geom_real (r:ℝ) (n:ℕ):∑i∈Finset.range n,(r-1)*r^i=r^n-1:=by
  induction n with
  | zero=>simp
  | succ n ih=>rw [Finset.sum_range_succ,ih,pow_succ]; ring

theorem geom_grow_bound (r:ℝ) (hr:1<r) (n:ℕ):
    ∑i∈Finset.range n,r^i  ≤  r^n/(r-1):=by
  apply (le_div_iff₀ (by linarith :0<r-1)).mpr
  rw [mul_comm,Finset.mul_sum,geom_real]
  linarith

theorem geom_decay_bound (r:ℝ) (hr:1<r) (n:ℕ):
    ∑i∈Finset.range n,(1/r)^i  ≤  1/(1-1/r):=by
  have hpos:0<1/r:=by positivity
  have h1:1/r<1:=by apply (div_lt_iff₀ (by linarith : 0<r)).mpr; linarith
  apply (le_div_iff₀ (by linarith :0<1-1/r)).mpr
  rw [mul_comm,Finset.mul_sum]
  have H:=geom_real (1/r) n
  have He:∑i∈Finset.range n,(1-1/r)*(1/r)^i=-(∑i∈Finset.range n,(1/r-1)*(1/r)^i):=by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [He,H]
  linarith [pow_nonneg hpos.le n]

theorem scale_sum_bound (g n:ℕ) (hg:2  ≤  g) (hn:0<n) (C:ℝ) (hC:0  ≤  C)
    (f:ℕ → ℝ) (h1:∀d<n,f d  ≤  (1/Real.sqrt g)^d)
    (h2:∀d<n,f d  ≤  C*(Real.sqrt g)^d/n):
    ∑d∈Finset.range n,f d  ≤  (C/(Real.sqrt g-1)+Real.sqrt g/(1-1/Real.sqrt g))/Real.sqrt n:=by
  let r:ℝ:=Real.sqrt g
  let D:=Nat.log g n
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0≤r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r≤1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr0:0<r:=by linarith
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  have hnR:0<(n:ℝ):=by exact_mod_cast hn
  have hs:0<Real.sqrt n:=Real.sqrt_pos.2 hnR
  have hD:D  ≤  n:=Nat.log_le_self g n
  have Hlow:(g:ℝ)^D  ≤  n:=by exact_mod_cast Nat.pow_log_le_self g (Nat.ne_of_gt hn)
  have Hhigh:(n:ℝ)<(g:ℝ)^(D+1):=by exact_mod_cast Nat.lt_pow_succ_log_self (show 1<g by omega) n
  have Hpow1:r^D  ≤  Real.sqrt n:=by
    have Hsq:(r^D)^2  ≤  n:=by rw [←pow_mul,Nat.mul_comm,pow_mul,hr2]; exact Hlow
    nlinarith [Real.sq_sqrt hnR.le,pow_nonneg hr0.le D]
  have Hpow2:Real.sqrt n  ≤  r*r^D:=by
    have Hsq:(n:ℝ)  ≤  (r*r^D)^2:=by
      rw [←pow_succ',←pow_mul,Nat.mul_comm,pow_mul,hr2]
      exact Hhigh.le
    nlinarith [Real.sq_sqrt hnR.le,pow_nonneg hr0.le D,mul_nonneg hr0.le (pow_nonneg hr0.le D)]
  have HD:∑d∈Finset.range n,f d=∑d∈Finset.range D,f d+∑d∈Finset.range (n-D),f (D+d):=by
    conv_lhs=>rw [←show D+(n-D)=n by omega,Finset.sum_range_add]
  rw [HD]
  have H1:∑d∈Finset.range D,f d  ≤  C*r^D/((r-1)*n):=by
    calc
      _   ≤   ∑d∈Finset.range D,C*r^d/n:=Finset.sum_le_sum (fun d hd=>h2 d (by have :=Finset.mem_range.mp hd; omega))
      _ = C*(∑d∈Finset.range D,r^d)/n:=by rw [←Finset.sum_div,Finset.mul_sum]
      _   ≤   C*(r^D/(r-1))/n:=div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (geom_grow_bound r hr D) hC) hnR.le
      _ = _ :=by rw [←mul_div_assoc,div_div]
  have H2:∑d∈Finset.range (n-D),f (D+d)  ≤  (1/r)^D/(1-1/r):=by
    calc
      _   ≤   ∑d∈Finset.range (n-D),(1/r)^(D+d):=Finset.sum_le_sum (fun d hd=>h1 (D+d) (by have :=Finset.mem_range.mp hd; omega))
      _ = (1/r)^D*(∑d∈Finset.range (n-D),(1/r)^d):=by simp_rw [pow_add,Finset.mul_sum]
      _   ≤   (1/r)^D*(1/(1-1/r)):=mul_le_mul_of_nonneg_left (geom_decay_bound r hr _) (pow_nonneg (by positivity) _)
      _ = _:=by ring
  have H3:C*r^D/((r-1)*n)  ≤  C/(r-1)/Real.sqrt n:=by
    have Hn:(n:ℝ)=Real.sqrt n*Real.sqrt n:=by nlinarith [Real.sq_sqrt hnR.le]
    rw [div_div]
    have Hp:0<r-1:=by linarith
    apply (div_le_div_iff₀ (mul_pos Hp hnR) (mul_pos Hp hs)).mpr
    have HM:=mul_le_mul_of_nonneg_left Hpow1 (show 0 ≤ C*(r-1)*Real.sqrt n by positivity)
    calc
      _ = C*(r-1)*Real.sqrt n*r^D:=by ring
      _ ≤ C*(r-1)*Real.sqrt n*Real.sqrt n:=HM
      _ = C*(r-1)*(Real.sqrt n*Real.sqrt n):=by ring
      _ = _:=by rw [←Hn]; ring
  have H4:(1/r)^D/(1-1/r) ≤ r/(1-1/r)/Real.sqrt n:=by
    have hden:0<1-1/r:=by
      have H:1/r<1:=(div_lt_iff₀ hr0).mpr (by linarith)
      linarith
    rw [div_pow,one_pow,div_div,div_div]
    apply (div_le_div_iff₀ (mul_pos (pow_pos hr0 _) hden) (mul_pos hden hs)).mpr
    have H:=mul_le_mul_of_nonneg_right Hpow2 hden.le
    nlinarith only [H]
  exact (add_le_add H1 H2).trans ((add_le_add H3 H4).trans_eq (by dsimp [r]; ring))

end
end Palindrome
#print axioms Palindrome.geom_grow_bound
#print axioms Palindrome.geom_decay_bound
#print axioms Palindrome.scale_sum_bound
