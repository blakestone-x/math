import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic
open scoped BigOperators
open Matrix
namespace WF
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

abbrev Index (ι : Type*) (r : ℕ) := Fin r→ι

def tensor (r : ℕ) (A : Matrix ι ι ℝ) : Matrix (Index ι r) (Index ι r) ℝ :=
  fun i j=>∏ k : Fin r,A (i k) (j k)

omit [Fintype ι] in
theorem tensor_one (r : ℕ) : tensor r (1 : Matrix ι ι ℝ)=1 := by
  ext i j
  by_cases h : i=j
  · subst j
    simp [tensor]
  · obtain ⟨k,hk⟩ : ∃ k,i k≠j k := by
      by_contra! hn;exact h (funext hn)
    rw [Matrix.one_apply_ne h]
    unfold tensor
    apply Finset.prod_eq_zero (Finset.mem_univ k)
    exact Matrix.one_apply_ne hk

omit [DecidableEq ι] in
theorem tensor_mul (r : ℕ) (A B : Matrix ι ι ℝ) : tensor r (A*B)=tensor r A*tensor r B := by
  ext i j
  simp only [tensor,Matrix.mul_apply,←Finset.prod_mul_distrib]
  exact Fintype.prod_sum (fun k (x : ι)=>A (i k) x*B x (j k))

theorem tensor_pow (r m : ℕ) (A : Matrix ι ι ℝ) : tensor r (A^m)=(tensor r A)^m := by
  induction m with
  | zero => simp [tensor_one]
  | succ m ih => rw [pow_succ,pow_succ,tensor_mul,ih]

def dot (x y : ι→ℝ) : ℝ := ∑ i,x i*y i

def sqnorm (x : ι→ℝ) : ℝ := dot x x

def frobSq (A : Matrix ι ι ℝ) : ℝ := ∑ i,∑ j,A i j^2

omit [DecidableEq ι] in
theorem sqnorm_nonnegative (x : ι→ℝ) : 0≤sqnorm x := by
  unfold sqnorm dot
  exact Finset.sum_nonneg fun _ _=>mul_self_nonneg _

omit [DecidableEq ι] in
theorem frobSq_nonnegative (A : Matrix ι ι ℝ) : 0≤frobSq A := by
  unfold frobSq
  positivity

omit [DecidableEq ι] in
theorem tensor_frobSq (r : ℕ) (A : Matrix ι ι ℝ) : frobSq (tensor r A)=(frobSq A)^r := by
  unfold frobSq tensor
  simp only [←Finset.prod_pow]
  calc
    _ = ∑ i : Index ι r,∏ k : Fin r,∑ j : ι,A (i k) j^2 := by
      apply Finset.sum_congr rfl
      intro i _
      exact (Fintype.prod_sum (fun k j=>A (i k) j^2)).symm
    _ = ∏ k : Fin r,∑ i : ι,∑ j : ι,A i j^2 := by
      exact (Fintype.prod_sum (fun (_ : Fin r) i=>∑ j : ι,A i j^2)).symm
    _ = _ := by simp

def delta (i : Index ι 2) : ℝ := if i 0=i 1 then 1 else 0

omit [DecidableEq ι] in
theorem sum_fin_two_equiv (f : Index ι 2→ℝ) :
    (∑ i,f i)=∑ a : ι,∑ b : ι,f ((finTwoArrowEquiv ι).symm (a,b)) := by
  calc
    _ = ∑ p : ι×ι,f ((finTwoArrowEquiv ι).symm p) := Fintype.sum_equiv (finTwoArrowEquiv ι) f _ (fun i=>congrArg f ((finTwoArrowEquiv ι).symm_apply_apply i).symm)
    _ = _ := Fintype.sum_prod_type _

theorem delta_sqnorm : sqnorm (delta (ι:=ι))=Fintype.card ι := by
  unfold sqnorm dot
  rw [sum_fin_two_equiv]
  simp [delta,finTwoArrowEquiv,piFinTwoEquiv]

theorem omega_pairing (A : Matrix ι ι ℝ) :
    dot delta (Matrix.mulVec (tensor 2 A) delta)=frobSq A := by
  unfold dot Matrix.mulVec
  simp only [dotProduct]
  rw [sum_fin_two_equiv]
  simp_rw [sum_fin_two_equiv]
  simp only [tensor,Fin.prod_univ_two,delta,finTwoArrowEquiv,piFinTwoEquiv]
  simp [frobSq,pow_two]

end
end WF

#print axioms WF.Index
#print axioms WF.tensor
#print axioms WF.tensor_one
#print axioms WF.tensor_mul
#print axioms WF.tensor_pow
#print axioms WF.dot
#print axioms WF.sqnorm
#print axioms WF.frobSq
#print axioms WF.sqnorm_nonnegative
#print axioms WF.frobSq_nonnegative
#print axioms WF.tensor_frobSq
#print axioms WF.delta
#print axioms WF.sum_fin_two_equiv
#print axioms WF.delta_sqnorm
#print axioms WF.omega_pairing
