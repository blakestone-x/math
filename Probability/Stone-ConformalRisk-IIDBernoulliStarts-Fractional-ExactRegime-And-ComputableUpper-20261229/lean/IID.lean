import Deficit
import Mathlib.Algebra.BigOperators.Ring.Finset
namespace Conformal
open Finset
open scoped BigOperators
variable {I A:Type*} [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]

noncomputable def weight (μ:A→ℝ) (x:I→A):ℝ:=∏ i,μ (x i)

omit [DecidableEq A] in theorem sum_prod_full (w:I→A→ℝ):
    (∑ x:I→A,∏ i,w i (x i))=∏ i,∑ a,w i a:=by
  classical
  have h:Fintype.piFinset (fun _ : I=> (univ:Finset A))=(univ:Finset (I→A)):=by ext x; simp
  have hh:=Finset.prod_univ_sum (fun _ : I=>(univ:Finset A)) w
  rw [h] at hh
  exact hh.symm

omit [DecidableEq A] in theorem normalized_weight (μ:A→ℝ) (hμ:∑ a,μ a=1):
    ∑ x:I→A,weight μ x=1:=by
  unfold weight
  rw [sum_prod_full]
  simp [hμ]

omit [DecidableEq I] [Fintype A] [DecidableEq A] in theorem weight_nonnegative (μ:A→ℝ) (hμ:∀ a,0≤μ a) (x:I→A):0≤weight μ x:=
  Finset.prod_nonneg (fun i _hi=>hμ (x i))

noncomputable def restricted (μ:A→ℝ) (i j:I) (a b:A) (k:I) (v:A):ℝ:=
  if k=i then if v=a then μ v else 0
  else if k=j then if v=b then μ v else 0
  else μ v

omit [Fintype A] in theorem restricted_product (μ:A→ℝ) (i j:I) (hij:i≠j) (a b:A) (x:I→A):
    (∏ k,restricted μ i j a b k (x k))=
      if x i=a ∧ x j=b then weight μ x else 0:=by
  classical
  by_cases h:x i=a∧x j=b
  · rw [if_pos h]
    unfold weight
    apply prod_congr rfl
    intro k hk
    by_cases he:k=i
    · subst k; simp [restricted,h.1]
    · by_cases he':k=j
      · subst k; simp [restricted,Ne.symm hij,h.2]
      · simp [restricted,he,he']
  · rw [if_neg h]
    by_cases hi:x i=a
    · have hj:x j≠b:=fun h' =>h ⟨hi,h'⟩
      apply Finset.prod_eq_zero (mem_univ j)
      simp [restricted,Ne.symm hij,hj]
    · apply Finset.prod_eq_zero (mem_univ i)
      simp [restricted,hi]

omit [Fintype I] in theorem restricted_sum (μ:A→ℝ) (hμ:∑ a,μ a=1) (i j:I) (hij:i≠j) (a b:A) (k:I):
    (∑ v,restricted μ i j a b k v)=(if k=i then μ a else 1)*(if k=j then μ b else 1):=by
  classical
  by_cases h:k=i
  · subst k
    simp [restricted,hij]
  · by_cases h':k=j
    · subst k
      simp [restricted,Ne.symm hij]
    · simp [restricted,h,h',hμ]

theorem pair_marginal (μ:A→ℝ) (hμ:∑ a,μ a=1) (i j:I) (hij:i≠j) (a b:A):
    (∑ x:I→A,if x i=a ∧ x j=b then weight μ x else 0)=μ a*μ b:=by
  classical
  simp_rw [←restricted_product μ i j hij a b]
  rw [sum_prod_full]
  simp_rw [restricted_sum μ hμ i j hij a b]
  rw [Finset.prod_mul_distrib]
  simp

noncomputable def expected (μ:A→ℝ) (f:(I→A)→ℝ):ℝ:=∑ x,weight μ x*f x
noncomputable def pairExpected (μ:A→ℝ) (f:A→A→ℝ):ℝ:=∑ a,∑ b,μ a*μ b*f a b

theorem iid_pair_expected (μ:A→ℝ) (hμ:∑ a,μ a=1) (i j:I) (hij:i≠j)
    (f:A→A→ℝ):expected μ (fun x:I→A=>f (x i) (x j))=pairExpected μ f:=by
  classical
  unfold expected pairExpected
  calc
    _=∑ x:I→A,∑ a:A,∑ b:A,if x i=a ∧ x j=b then weight μ x*f a b else 0:=by
      apply sum_congr rfl
      intro x hx
      symm
      rw [Finset.sum_eq_single (x i)]
      · rw [Finset.sum_eq_single (x j)]
        · simp
        · intro b hb hne
          simp [Ne.symm hne]
        · simp
      · intro a ha hne
        simp [Ne.symm hne]
      · simp
    _=∑ a:A,∑ b:A,∑ x:I→A,if x i=a ∧ x j=b then weight μ x*f a b else 0:=by
      rw [Finset.sum_comm]
      apply sum_congr rfl
      intro a ha
      rw [Finset.sum_comm]
    _=∑ a:A,∑ b:A,μ a*μ b*f a b:=by
      apply sum_congr rfl
      intro a ha
      apply sum_congr rfl
      intro b hb
      have he:(∑ x:I→A,if x i=a ∧ x j=b then weight μ x*f a b else 0)=
          (∑ x:I→A,if x i=a ∧ x j=b then weight μ x else 0)*f a b:=by
        rw [Finset.sum_mul]
        apply sum_congr rfl
        intro x hx
        split <;> simp_all
      rw [he,pair_marginal μ hμ i j hij a b]

omit [DecidableEq A] in theorem expected_mono (μ:A→ℝ) (hμ:∀ a,0≤μ a) (f g:(I→A)→ℝ) (h:∀ x,f x≤g x):
    expected μ f≤expected μ g:=by
  unfold expected
  exact Finset.sum_le_sum (fun x hx=>mul_le_mul_of_nonneg_left (h x) (weight_nonnegative μ hμ x))

omit [DecidableEq A] in theorem expected_add (μ:A→ℝ) (f g:(I→A)→ℝ):
    expected μ (fun x=>f x+g x)=expected μ f+expected μ g:=by
  unfold expected
  simp_rw [mul_add,Finset.sum_add_distrib]

omit [DecidableEq A] in theorem expected_div (μ:A→ℝ) (f:(I→A)→ℝ) (d:ℝ):
    expected μ (fun x=>f x/d)=expected μ f/d:=by
  unfold expected
  rw [Finset.sum_div]
  apply sum_congr rfl
  intro x hx
  ring

omit [DecidableEq A] in theorem expected_const (μ:A→ℝ) (hμ:∑ a,μ a=1) (c:ℝ):expected (I:=I) μ (fun _=>c)=c:=by
  unfold expected
  rw [←Finset.sum_mul,normalized_weight μ hμ,one_mul]

end Conformal

#print axioms Conformal.sum_prod_full
#print axioms Conformal.normalized_weight
#print axioms Conformal.weight_nonnegative
#print axioms Conformal.restricted_product
#print axioms Conformal.restricted_sum
#print axioms Conformal.pair_marginal
#print axioms Conformal.iid_pair_expected
#print axioms Conformal.expected_mono
#print axioms Conformal.expected_add
#print axioms Conformal.expected_div
#print axioms Conformal.expected_const
