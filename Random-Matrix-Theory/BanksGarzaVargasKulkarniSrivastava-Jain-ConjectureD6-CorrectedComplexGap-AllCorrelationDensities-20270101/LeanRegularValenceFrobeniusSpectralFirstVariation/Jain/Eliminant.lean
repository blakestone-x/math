import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Algebra.Polynomial.Degree.SmallDegree
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic
open Polynomial
namespace Jain
variable {K : Type*} [Field K]

noncomputable def shiftDiff (w : K) (p : K[X]) := taylor w p-p
noncomputable def eliminant (w : K) (p q : K[X]) := taylor w p*q-p*taylor w q

theorem shiftDiff_degree (p : K[X]) (w : K) :
    (shiftDiff w p).natDegree ≤ p.natDegree-1 := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro N hN
  unfold shiftDiff
  rw [coeff_sub]
  have hn : p.natDegree ≤ N := by omega
  rcases hn.lt_or_eq with h|h
  · rw [coeff_eq_zero_of_natDegree_lt (by simpa using h),
      coeff_eq_zero_of_natDegree_lt h,sub_self]
  · rw [←h,coeff_taylor_natDegree,coeff_natDegree,sub_self]

theorem shifted_leading (p : K[X]) (w : K) (n : ℕ) (hp : p.natDegree=n+1) :
    (shiftDiff w p).coeff n=((n+1:ℕ):K)*p.leadingCoeff*w := by
  have hD : (p.hasseDeriv n).natDegree ≤ 1 := by
    have := natDegree_hasseDeriv_le p n
    omega
  have h0 : (p.hasseDeriv n).coeff 0=p.coeff n := by simp [hasseDeriv_coeff]
  have h1 : (p.hasseDeriv n).coeff 1=((n+1:ℕ):K)*p.leadingCoeff := by
    rw [hasseDeriv_coeff,show 1+n=n+1 by omega,Nat.choose_succ_self_right,←hp,coeff_natDegree]
  unfold shiftDiff
  rw [coeff_sub,taylor_coeff,eq_X_add_C_of_natDegree_le_one hD,h0,h1]
  simp

theorem shiftDiff_zero_degree (p : K[X]) (w : K) (hp : p.natDegree=0) :
    shiftDiff w p=0 := by
  have h := eq_C_of_natDegree_le_zero (show p.natDegree ≤ 0 by omega)
  rw [h]; simp [shiftDiff]

theorem eliminant_rewrite (p q : K[X]) (w : K) :
    eliminant w p q = shiftDiff w p*q-p*shiftDiff w q := by
  unfold eliminant shiftDiff; ring

theorem eliminant_degree_le (p q : K[X]) (w : K) (h : q.natDegree<p.natDegree) :
    (eliminant w p q).natDegree ≤ p.natDegree+q.natDegree-1 := by
  rw [eliminant_rewrite]
  by_cases hq : q.natDegree=0
  · rw [shiftDiff_zero_degree q w hq,mul_zero,sub_zero]
    have h1 := shiftDiff_degree p w
    have h2 : (shiftDiff w p*q).natDegree  ≤  (shiftDiff w p).natDegree+q.natDegree := natDegree_mul_le
    omega
  · have hp' := shiftDiff_degree p w
    have hq' := shiftDiff_degree q w
    have h1 : (shiftDiff w p*q).natDegree ≤ (shiftDiff w p).natDegree+q.natDegree := natDegree_mul_le
    have h2 : (p*shiftDiff w q).natDegree ≤ p.natDegree+(shiftDiff w q).natDegree := natDegree_mul_le
    have h3 : (shiftDiff w p*q-p*shiftDiff w q).natDegree ≤ max (shiftDiff w p*q).natDegree (p*shiftDiff w q).natDegree := natDegree_sub_le _ _
    omega

theorem eliminant_coeff (p q : K[X]) (w : K) (h : q.natDegree<p.natDegree) :
    (eliminant w p q).coeff (p.natDegree+q.natDegree-1) =
      ((p.natDegree:K)-(q.natDegree:K))*p.leadingCoeff*q.leadingCoeff*w := by
  let n := p.natDegree
  let m := q.natDegree
  have hp : n=n-1+1 := by dsimp [n,m] at *; omega
  have hP : (shiftDiff w p).coeff (n-1)=(n:K)*p.leadingCoeff*w := by
    have H := shifted_leading p w (n-1) hp
    rwa [←hp] at H
  rw [eliminant_rewrite]
  by_cases hm : m=0
  · rw [shiftDiff_zero_degree q w hm,mul_zero,sub_zero]
    change (shiftDiff w p*q).coeff (n+m-1)=_
    rw [show n+m-1=(n-1)+m by omega,
      coeff_mul_add_eq_of_natDegree_le (shiftDiff_degree p w) (show q.natDegree ≤ m from le_rfl),hP]
    change (n:K)*p.leadingCoeff*w*q.coeff q.natDegree=_
    rw [coeff_natDegree,show q.natDegree=0 from hm]
    push_cast
    ring
  · have hq : m=m-1+1 := by omega
    have hQ : (shiftDiff w q).coeff (m-1)=(m:K)*q.leadingCoeff*w := by
      have H := shifted_leading q w (m-1) hq
      rwa [←hq] at H
    rw [coeff_sub]
    change (shiftDiff w p*q).coeff (n+m-1)-(p*shiftDiff w q).coeff (n+m-1)=_
    rw [show n+m-1=(n-1)+m by omega,
      coeff_mul_add_eq_of_natDegree_le (shiftDiff_degree p w) (show q.natDegree ≤ m from le_rfl),hP]
    rw [show n-1+m=n+(m-1) by omega,
      coeff_mul_add_eq_of_natDegree_le (show p.natDegree ≤ n from le_rfl) (shiftDiff_degree q w),hQ]
    change (n:K)*p.leadingCoeff*w*q.coeff q.natDegree-p.coeff p.natDegree*((m:K)*q.leadingCoeff*w)=_
    rw [coeff_natDegree,coeff_natDegree]
    ring

variable [CharZero K]
theorem eliminant_exact_degree (p q : K[X]) (w : K) (hq : q ≠ 0) (hw : w ≠ 0)
    (h : q.natDegree<p.natDegree) :
    eliminant w p q ≠ 0 ∧ (eliminant w p q).natDegree=p.natDegree+q.natDegree-1 := by
  have hp : p ≠ 0 := by intro hp; simp [hp] at h
  have hdiff : (p.natDegree:K)-(q.natDegree:K) ≠ 0 := by
    apply sub_ne_zero.mpr
    exact_mod_cast h.ne.symm
  have hC : (eliminant w p q).coeff (p.natDegree+q.natDegree-1) ≠ 0 := by
    rw [eliminant_coeff p q w h]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero hdiff (leadingCoeff_ne_zero.mpr hp))
      (leadingCoeff_ne_zero.mpr hq)) hw
  exact ⟨by intro H; simp [H] at hC,
    natDegree_eq_of_le_of_coeff_ne_zero (eliminant_degree_le p q w h) hC⟩

end Jain

#print axioms Jain.shiftDiff_degree
#print axioms Jain.shifted_leading
#print axioms Jain.shiftDiff_zero_degree
#print axioms Jain.eliminant_rewrite
#print axioms Jain.eliminant_degree_le
#print axioms Jain.eliminant_coeff
#print axioms Jain.eliminant_exact_degree
