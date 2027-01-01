import PathEvents
import ClockScale
import ActualBound
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def endpointLaw (P : Matrix V V ℝ) (h : Stoch P) (n : ℕ) (i : V) : PMF (Option V) :=
  (pathLaw P h n i).map List.getLast?
theorem endpointLaw_succ (P : Matrix V V ℝ) (h : Stoch P) (n : ℕ) (i : V) :
    endpointLaw P h (n+1) i = (rowLaw P h i).bind (fun j=>endpointLaw P h n j) := by
  unfold endpointLaw
  rw [pathLaw,PMF.map_bind]
  congr 1
  funext j
  rw [PMF.map_comp]
  apply PMF.ext
  intro k
  simp only [PMF.map_apply]
  apply tsum_congr
  intro l
  by_cases hl : pathLaw P h n j l=0
  · simp [hl]
  · have hlen := (pathLaw_support_length_head P h n j l (show l∈(pathLaw P h n j).support from hl)).1
    cases l with
    | nil => simp at hlen
    | cons a l => simp
theorem endpointLaw_power (P : Matrix V V ℝ) (h : Stoch P) (n : ℕ) (i j : V) :
    (endpointLaw P h n i (some j)).toReal=(P^n) i j := by
  induction n generalizing i with
  | zero =>
    simp [endpointLaw,pathLaw,PMF.pure_map,PMF.pure_apply,Matrix.one_apply]
    split_ifs <;> simp_all [eq_comm]
  | succ n ih =>
    rw [endpointLaw_succ,PMF.bind_apply,tsum_fintype,ENNReal.toReal_sum]
    · rw [pow_succ',Matrix.mul_apply]
      apply Finset.sum_congr rfl
      intro k _
      rw [ENNReal.toReal_mul,ih]
      simp [rowLaw,ENNReal.toReal_ofReal (h.1 i k)]
    · intro k _
      exact ENNReal.mul_ne_top (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _)
theorem endpointLaw_none (P : Matrix V V ℝ) (h : Stoch P) (n : ℕ) (i : V) :
    endpointLaw P h n i none=0 := by
  induction n generalizing i with
  | zero => simp [endpointLaw,pathLaw,PMF.pure_map]
  | succ n ih => simp [endpointLaw_succ,PMF.bind_apply,ih]
end AldousUniform
namespace AldousUniform
open scoped NNReal
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def poissonEndpoint (P : Matrix V V ℝ) (h : Stoch P) (r : ℝ≥0) (i : V) : PMF (Option V) :=
  (poissonPathLaw P h r i).map List.getLast?
theorem poissonEndpoint_series (P : Matrix V V ℝ) (h : Stoch P) (r : ℝ≥0) (i j : V) :
    (poissonEndpoint P h r i (some j)).toReal=∑' n:ℕ, (Real.exp (-r)*r^n/(n.factorial:ℝ))*(P^n) i j := by
  unfold poissonEndpoint poissonPathLaw
  rw [PMF.map_bind,PMF.bind_apply,ENNReal.tsum_toReal_eq (fun n=>ENNReal.mul_ne_top (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _))]
  apply tsum_congr
  intro n
  rw [ENNReal.toReal_mul,clockLaw_real]
  have hpow := endpointLaw_power P h n i j
  exact congrArg (fun x : ℝ => (Real.exp (-r)*r^n/(n.factorial:ℝ))*x) hpow
theorem poissonEndpoint_none (P : Matrix V V ℝ) (h : Stoch P) (r : ℝ≥0) (i : V) :
    poissonEndpoint P h r i none=0 := by
  unfold poissonEndpoint poissonPathLaw
  rw [PMF.map_bind,PMF.bind_apply]
  change (∑' n, clockLaw r n*endpointLaw P h n i none)=0
  simp [endpointLaw_none]
theorem uniformization_endpoint (A : Matrix V V ℝ) (L t : ℝ) (hL : 0<L) (ht : 0≤t)
    (ha : ∀ i j,i≠j→0≤A i j) (hzero : ∀i,∑j,A i j=0) (hd : ∀i,-A i i≤L) (i j : V) :
    (poissonEndpoint (jump A L) (jump_stoch A L hL ha hzero hd) ⟨L*t,mul_nonneg hL.le ht⟩ i (some j)).toReal =
      exp (t•A) i j := by
  rw [poissonEndpoint_series,exp_shifted_jump A L t hL,Matrix.smul_apply,smul_eq_mul]
  have he := exp_mulVec_series (jump A L) (L*t) (Pi.single j (1:ℝ)) i
  simp only [Matrix.mulVec_single_one, Matrix.col_apply] at he
  rw [he,← tsum_mul_left]
  apply tsum_congr
  intro n
  change Real.exp (-(L*t))*(L*t)^n/(n.factorial:ℝ)*_ = _
  ring_nf
end AldousUniform
namespace AldousUniform
open scoped NNReal
open AldousSemigroup NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def finiteTimeEndpoint (A : Matrix V V ℝ) (ha : ∀ i j,i≠j→0≤A i j)
    (hzero : ∀i,∑j,A i j=0) (t : ℝ) (i : V) : PMF (Option V) :=
  let L:=clockScale A
  poissonEndpoint (jump A L) (jump_stoch A L (clockScale_pos A) ha hzero (clockScale_diag A))
    ⟨L*max t 0,mul_nonneg (clockScale_pos A).le (le_max_right t 0)⟩ i
theorem finiteTimeEndpoint_eq (A : Matrix V V ℝ) (ha : ∀i j,i≠j→0≤A i j)
    (hzero : ∀i,∑j,A i j=0) (t : ℝ) (ht : 0≤t) (i j : V) :
    (finiteTimeEndpoint A ha hzero t i (some j)).toReal=kernel A t i j := by
  unfold finiteTimeEndpoint
  simp only [max_eq_left ht]
  exact uniformization_endpoint A (clockScale A) t (clockScale_pos A) ht ha hzero (clockScale_diag A) i j
theorem pair_endpoints_factor (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (t : ℝ) (ht : 0≤t) (x y u v : V) :
    (finiteTimeEndpoint (productMatrix (rateMatrix q)) (productMatrix_metzler _ (rateMatrix_metzler q hq))
      (productMatrix_row_zero q) t (x,y) (some (u,v))).toReal =
      (finiteTimeEndpoint (rateMatrix q) (rateMatrix_metzler q hq) (rateMatrix_row_zero q) t x (some u)).toReal *
      (finiteTimeEndpoint (rateMatrix q) (rateMatrix_metzler q hq) (rateMatrix_row_zero q) t y (some v)).toReal := by
  simp only [finiteTimeEndpoint_eq _ _ _ t ht,product_kernel]
end AldousUniform
#print axioms AldousUniform.endpointLaw
#print axioms AldousUniform.endpointLaw_succ
#print axioms AldousUniform.endpointLaw_power
#print axioms AldousUniform.endpointLaw_none
#print axioms AldousUniform.poissonEndpoint
#print axioms AldousUniform.poissonEndpoint_series
#print axioms AldousUniform.poissonEndpoint_none
#print axioms AldousUniform.uniformization_endpoint
#print axioms AldousUniform.finiteTimeEndpoint
#print axioms AldousUniform.finiteTimeEndpoint_eq
#print axioms AldousUniform.pair_endpoints_factor
