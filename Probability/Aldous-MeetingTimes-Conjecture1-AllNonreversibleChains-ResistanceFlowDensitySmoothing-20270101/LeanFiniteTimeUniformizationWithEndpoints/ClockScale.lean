import PoissonLaw
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
open scoped NNReal
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def clockScale (A : Matrix V V ℝ) : ℝ := 1+∑i,|A i i|
omit [DecidableEq V] in
theorem clockScale_pos (A : Matrix V V ℝ) : 0<clockScale A := by
  unfold clockScale
  have h : 0≤∑i,|A i i| := Finset.sum_nonneg fun i _=>abs_nonneg _
  linarith
omit [DecidableEq V] in
theorem clockScale_diag (A : Matrix V V ℝ) (i : V) : -A i i≤clockScale A := by
  have h : |A i i|≤∑j,|A j j| := Finset.single_le_sum (f:=fun j=>|A j j|) (fun j _=>abs_nonneg _) (Finset.mem_univ i)
  unfold clockScale
  linarith [neg_le_abs (A i i)]
noncomputable def finiteTimeSurv (A : Matrix V V ℝ) (ha : ∀ i j,i≠j→0≤A i j)
    (hzero : ∀i,∑j,A i j=0) (D : V→Prop) [DecidablePred D] (t : ℝ) (i : V) : ℝ :=
  let L:=clockScale A
  poissonSurv (jump A L) (jump_stoch A L (clockScale_pos A) ha hzero (clockScale_diag A)) D
    ⟨L*max t 0,mul_nonneg (clockScale_pos A).le (le_max_right t 0)⟩ i
theorem finiteTimeSurv_eq (A : Matrix V V ℝ) (ha : ∀ i j,i≠j→0≤A i j)
    (hzero : ∀i,∑j,A i j=0) (D : V→Prop) [DecidablePred D] (t : ℝ) (ht : 0≤t) (i : V) :
    finiteTimeSurv A ha hzero D t i=(NormedSpace.exp (t•kill A D)*ᵥ off D) i := by
  unfold finiteTimeSurv
  simp only [max_eq_left ht]
  exact uniformization_survival A (clockScale A) t (clockScale_pos A) ht ha hzero (clockScale_diag A) D i
end AldousUniform
#print axioms AldousUniform.clockScale
#print axioms AldousUniform.clockScale_pos
#print axioms AldousUniform.clockScale_diag
#print axioms AldousUniform.finiteTimeSurv
#print axioms AldousUniform.finiteTimeSurv_eq
