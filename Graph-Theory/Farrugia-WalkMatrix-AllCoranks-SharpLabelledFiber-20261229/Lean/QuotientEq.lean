import Recurrence
import Mathlib.Algebra.BigOperators.Ring.Finset
namespace WalkFiber
open Finset
open scoped BigOperators

noncomputable def tail (k:ℕ) (x:ℕ→ℝ) (j:ℕ):ℝ:=
  ∑ i∈range k,if j ≤ i then x i else 0
noncomputable def total (k:ℕ) (x:ℕ→ℝ):ℝ:=∑ i∈range k,x i

theorem tail_zero (k:ℕ) (x:ℕ→ℝ):tail k x 0=total k x:=by simp [tail,total]
theorem tail_end (k:ℕ) (x:ℕ→ℝ):tail k x k=0:=by
  unfold tail
  apply sum_eq_zero
  intro i hi
  rw [if_neg (by have hh:=mem_range.mp hi; omega : ¬ k ≤ i)]

theorem tail_diff (k:ℕ) (x:ℕ→ℝ) (j:ℕ) (hj:j<k):
    tail k x j-tail k x (j+1)=x j:=by
  unfold tail
  rw [←Finset.sum_sub_distrib]
  calc
    _=∑ i∈range k,if i=j then x i else 0:=by
      apply sum_congr rfl
      intro i hi
      by_cases he:i=j
      · subst i; simp
      · by_cases hh:j ≤ i
        · have hh':j+1 ≤ i:=by omega
          simp [hh,hh',he]
        · have hh':¬ j+1 ≤ i:=by omega
          simp [hh,hh',he]
    _=x j:=by simp [hj]

def EigenEq (k:ℕ) (c lam:ℝ) (x y:ℕ→ℝ):Prop:=
  (∀ i<k,(lam-c)*x i=total k x+total (i+1) y) ∧
  (∀ j<k,lam*y j=2*tail k x j) ∧
  2*total k x+total k y=0

theorem tail_zero_implies_x (k:ℕ) (x:ℕ→ℝ) (h:∀ j<k,tail k x j=0):
    ∀ j<k,x j=0:=by
  intro j hj
  have h0:=h j hj
  have h1:tail k x (j+1)=0:=by
    by_cases he:j+1=k
    · rw [he,tail_end]
    · exact h (j+1) (by omega)
  linarith [tail_diff k x j hj]

theorem total_zero_of_terms (k:ℕ) (x:ℕ→ℝ) (h:∀ i<k,x i=0):total k x=0:=by
  unfold total
  apply sum_eq_zero
  intro i hi
  exact h i (mem_range.mp hi)

theorem prefix_step (y:ℕ→ℝ) (i:ℕ):total (i+1) y=total i y+y i:=by simp [total,sum_range_succ]

theorem zero_eigenvalue (k:ℕ) (c:ℝ) (x y:ℕ→ℝ) (h:EigenEq k c 0 x y):
    (∀ i<k,x i=0)∧(∀ i<k,y i=0):=by
  have hx:∀ i<k,x i=0:=tail_zero_implies_x k x (fun j hj=>by linarith [h.2.1 j hj])
  have hS:=total_zero_of_terms k x hx
  have hpre:∀ i<k,total (i+1) y=0:=by intro i hi; have hh:=h.1 i hi; rw [hx i hi,hS] at hh; linarith
  refine ⟨hx,?_⟩
  intro i hi
  have h0:total i y=0:=by
    cases i with
    | zero=>simp [total]
    | succ i=>exact hpre i (by omega)
  linarith [hpre i hi,prefix_step y i]

theorem c_eigenvalue (k:ℕ) (hk:0<k) (x y:ℕ→ℝ) (h:EigenEq k (-1) (-1) x y):
    (∀ i<k,x i=0)∧(∀ i<k,y i=0):=by
  have hpre:∀ i<k,total (i+1) y= -total k x:=by intro i hi; linarith [h.1 i hi]
  have hy0:y 0= -total k x:=by simpa [total] using hpre 0 hk
  have h1:=h.2.1 0 hk
  rw [tail_zero,hy0] at h1
  have hS:total k x=0:=by linarith
  have hy:∀ i<k,y i=0:=by
    intro i hi
    have h0:total i y=0:=by
      cases i with
      | zero=>simp [total]
      | succ i=>rw [hpre i (by omega),hS,neg_zero]
    linarith [hpre i hi,prefix_step y i]
  have hx:∀ i<k,x i=0:=tail_zero_implies_x k x (fun j hj=>by have hh:=h.2.1 j hj;rw [hy j hj] at hh; linarith)
  exact ⟨hx,hy⟩

theorem extend_eigen (k:ℕ) (hk:0<k) (c lam:ℝ) (x y:ℕ→ℝ) (h:EigenEq k c lam x y)
    (hlam:lam≠0) (hlc:lam-c≠0):
    ∃ X:ℕ→ℝ,
      X 0=total k x/(lam-c) ∧
      (∀ i<k,X (i+1)=x i) ∧
      (∀ i<k,(lam-c)*(X (i+1)-X i)=y i) ∧
      (∀ i<k,X (i+2)=2*(1-1/(lam*(lam-c)))*X (i+1)-X i) ∧
      X 1=(1+2/lam)*X 0 ∧ X k= -X 0 ∧ X (k+1)= -X 0:=by
  let S:=total k x
  let X (i:ℕ):ℝ:=if i=0 then S/(lam-c) else if i=k+1 then x (k-1) else x (i-1)
  let Y (i:ℕ):ℝ:=if i<k then y i else 0
  have hX0:X 0=S/(lam-c):=by simp [X]
  have hX (i:ℕ) (hi:i<k):X (i+1)=x i:=by simp [X,show i≠k by omega]
  have hXk:X k=x (k-1):=by simp [X,show k≠0 by omega]
  have hXend:X (k+1)=X k:=by rw [hXk]; simp [X]
  have hdiff (i:ℕ) (hi:i<k):(lam-c)*(X (i+1)-X i)=y i:=by
    rw [hX i hi]
    cases i with
    | zero=>
      rw [hX0,mul_sub,mul_div_cancel₀ S hlc]
      have hh:=h.1 0 hi
      simpa [total,S] using (sub_eq_iff_eq_add.mpr (by simpa [total,S,add_comm] using hh))
    | succ i=>
      rw [hX i (by omega),mul_sub]
      have h1:=h.1 (i+1) hi
      have h2:=h.1 i (by omega)
      have h3:=prefix_step y (i+1)
      linarith
  have hdiff' (i:ℕ) (hi:i≤k):(lam-c)*(X (i+1)-X i)=Y i:=by
    by_cases he:i=k
    · subst i; rw [hXend,sub_self,mul_zero]; simp [Y]
    · have hi':i<k:=by omega
      rw [hdiff i hi']; simp [Y,hi']
  have hY (i:ℕ) (hi:i≤k):lam*Y i=2*tail k x i:=by
    by_cases he:i=k
    · subst i; simp [Y,tail_end]
    · have hi':i<k:=by omega
      simpa [Y,hi'] using h.2.1 i hi'
  have hrec (i:ℕ) (hi:i<k):X (i+2)=2*(1-1/(lam*(lam-c)))*X (i+1)-X i:=by
    have h1:=hdiff' i hi.le
    have h2:=hdiff' (i+1) (by omega)
    have h3:=hY i hi.le
    have h4:=hY (i+1) (by omega)
    have ht:=tail_diff k x i hi
    rw [←hX i hi] at ht
    have hp:lam*(lam-c)*(X (i+2)-2*X (i+1)+X i)= -2*X (i+1):=by
      linear_combination lam*h2-lam*h1-h3+h4-2*ht
    -- Rearranging the discrete second derivative.
    have hh: X (i+2)-2*X (i+1)+X i=(-2*X (i+1))/(lam*(lam-c)):=by
      apply (eq_div_iff (mul_ne_zero hlam hlc)).2
      linarith [hp]
    field_simp [hlam,hlc] at hh ⊢
    linarith
  have hfirst:X 1=(1+2/lam)*X 0:=by
    have h1:=hdiff 0 hk
    have h2:=h.2.1 0 hk
    rw [tail_zero] at h2
    have hS:total k x=(lam-c)*X 0:=by rw [hX0]; field_simp [hlc]; rfl
    rw [hS] at h2
    have hf:lam*(lam-c)*(X 1-X 0)=2*(lam-c)*X 0:=by linear_combination lam*h1+h2
    have hcancel:(lam-c)*(lam*(X 1-X 0)-2*X 0)=0:=by linear_combination hf
    have hfin:lam*(X 1-X 0)-2*X 0=0:=(mul_eq_zero.mp hcancel).resolve_left hlc
    field_simp [hlam]
    linarith
  have hlast:X k= -X 0:=by
    have h1:=h.1 (k-1) (by omega)
    rw [show k-1+1=k by omega,←hXk] at h1
    have h2:=h.2.2
    have h3:total k x=(lam-c)*X 0:=by rw [hX0]; field_simp [hlc]; rfl
    have he:(lam-c)*(X k+X 0)=0:=by linarith
    have he':X k+X 0=0:=(mul_eq_zero.mp he).resolve_left hlc
    linarith
  exact ⟨X,hX0,hX,hdiff,hrec,hfirst,hlast,hXend.trans hlast⟩

end WalkFiber

#print axioms WalkFiber.tail_zero
#print axioms WalkFiber.tail_end
#print axioms WalkFiber.tail_diff
#print axioms WalkFiber.tail_zero_implies_x
#print axioms WalkFiber.total_zero_of_terms
#print axioms WalkFiber.prefix_step
#print axioms WalkFiber.zero_eigenvalue
#print axioms WalkFiber.c_eigenvalue
#print axioms WalkFiber.extend_eigen
