import Mathlib.Probability.ProbabilityMassFunction.Constructions
import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
open scoped BigOperators ENNReal Matrix.Norms.Operator
open Matrix
namespace AldousUniform
variable {V : Type*} [Fintype V] [DecidableEq V]
def Stoch (P : Matrix V V ℝ) : Prop := (∀ i j, 0≤P i j) ∧ ∀ i, ∑j,P i j=1
noncomputable def rowLaw (P : Matrix V V ℝ) (h : Stoch P) (i : V) : PMF V :=
  PMF.ofFintype (fun j=>ENNReal.ofReal (P i j)) (by rw [← ENNReal.ofReal_sum_of_nonneg (fun j _=>h.1 i j),h.2,ENNReal.ofReal_one])
noncomputable def pathLaw (P : Matrix V V ℝ) (h : Stoch P) : ℕ→V→PMF (List V)
  | 0,i=>PMF.pure [i]
  | n+1,i=>(rowLaw P h i).bind (fun j => (pathLaw P h n j).map (List.cons i))
def avoids (D : V→Prop) [DecidablePred D] (l : List V) : Bool := l.all (fun i=>decide (¬D i))
noncomputable def pathAvoidLaw (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D]
    (n : ℕ) (i : V) : PMF Bool := (pathLaw P h n i).map (avoids D)
noncomputable def discreteSurv (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D]
    (n : ℕ) (i : V) : ℝ := (pathAvoidLaw P h D n i true).toReal
omit [DecidableEq V] in
theorem pathAvoidLaw_succ (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (n : ℕ) (i : V) :
    pathAvoidLaw P h D (n+1) i =
      if D i then PMF.pure false else (rowLaw P h i).bind (fun j=>pathAvoidLaw P h D n j) := by
  unfold pathAvoidLaw
  rw [pathLaw,PMF.map_bind]
  by_cases hi : D i
  · rw [if_pos hi]
    have he (j:V) : ((pathLaw P h n j).map (List.cons i)).map (avoids D)=PMF.pure false := by
      rw [PMF.map_comp]
      have hh : avoids D ∘ List.cons i = Function.const (List V) false := by ext l; simp [avoids,hi]
      rw [hh,PMF.map_const]
    simp_rw [he,PMF.bind_const]
  · rw [if_neg hi]
    congr 1
    funext j
    rw [PMF.map_comp]
    congr 1
    ext l
    simp [avoids,hi]
omit [DecidableEq V] in
theorem discreteSurv_initial (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (i : V) :
    discreteSurv P h D 0 i=if D i then 0 else 1 := by
  simp [discreteSurv,pathAvoidLaw,pathLaw,PMF.pure_map,avoids,PMF.pure_apply]
  split_ifs <;> simp_all
omit [DecidableEq V] in
theorem discreteSurv_succ (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (n : ℕ) (i : V) :
    discreteSurv P h D (n+1) i=if D i then 0 else ∑ j,P i j*discreteSurv P h D n j := by
  unfold discreteSurv
  rw [pathAvoidLaw_succ]
  by_cases hi : D i
  · simp [hi]
  · rw [if_neg hi,if_neg hi,PMF.bind_apply,tsum_fintype,ENNReal.toReal_sum]
    · apply Finset.sum_congr rfl
      intro j _
      rw [ENNReal.toReal_mul]
      simp [rowLaw,ENNReal.toReal_ofReal (h.1 i j)]
    · intro j _
      exact ENNReal.mul_ne_top (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _)
omit [DecidableEq V] in
theorem discreteSurv_zero (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (n : ℕ) (i : V) (hi : D i) :
    discreteSurv P h D n i=0 := by
  cases n with
  | zero => simp [discreteSurv_initial,hi]
  | succ n => simp [discreteSurv_succ,hi]
omit [DecidableEq V] in
theorem discreteSurv_bounds (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (n : ℕ) (i : V) :
    0≤discreteSurv P h D n i ∧ discreteSurv P h D n i≤1 := by
  unfold discreteSurv
  refine ⟨ENNReal.toReal_nonneg,?_⟩
  exact (ENNReal.toReal_le_toReal (PMF.apply_ne_top _ _) ENNReal.one_ne_top).mpr (PMF.coe_le_one _ _)
end AldousUniform
#print axioms AldousUniform.Stoch
#print axioms AldousUniform.rowLaw
#print axioms AldousUniform.pathLaw
#print axioms AldousUniform.avoids
#print axioms AldousUniform.pathAvoidLaw
#print axioms AldousUniform.discreteSurv
#print axioms AldousUniform.pathAvoidLaw_succ
#print axioms AldousUniform.discreteSurv_initial
#print axioms AldousUniform.discreteSurv_succ
#print axioms AldousUniform.discreteSurv_zero
#print axioms AldousUniform.discreteSurv_bounds
