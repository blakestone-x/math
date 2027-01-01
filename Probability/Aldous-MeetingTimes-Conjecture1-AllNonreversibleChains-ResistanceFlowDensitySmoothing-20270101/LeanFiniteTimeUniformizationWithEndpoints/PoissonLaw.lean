import JumpLaw
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
open MeasureTheory ProbabilityTheory NormedSpace
open scoped NNReal
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def clockLaw (r : ℝ≥0) : PMF ℕ := (poissonMeasure r).toPMF
theorem clockLaw_real (r : ℝ≥0) (n : ℕ) :
    (clockLaw r n).toReal=Real.exp (-r)*r^n/(n.factorial:ℝ) := by
  exact poissonMeasure_real_singleton r n
noncomputable def poissonPathLaw (P : Matrix V V ℝ) (h : Stoch P) (r : ℝ≥0) (i : V) : PMF (List V) :=
  (clockLaw r).bind (fun n=>pathLaw P h n i)
noncomputable def poissonSurv (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D]
    (r : ℝ≥0) (i : V) : ℝ := (((poissonPathLaw P h r i).map (avoids D)) true).toReal
omit [DecidableEq V] in
theorem poissonSurv_series (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D]
    (r : ℝ≥0) (i : V) :
    poissonSurv P h D r i=∑' n:ℕ, (Real.exp (-r)*r^n/(n.factorial:ℝ))*discreteSurv P h D n i := by
  unfold poissonSurv poissonPathLaw
  rw [PMF.map_bind,PMF.bind_apply,ENNReal.tsum_toReal_eq (fun n=>ENNReal.mul_ne_top (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _))]
  apply tsum_congr
  intro n
  rw [ENNReal.toReal_mul,clockLaw_real]
  rfl
theorem exp_shifted_jump (A : Matrix V V ℝ) (L t : ℝ) (hL : 0<L) :
    exp (t•A)=Real.exp (-L*t)•exp ((L*t)•jump A L) := by
  have he : t•A=(L*t)•jump A L+(-L*t)•(1:Matrix V V ℝ) := by
    ext i j
    simp [jump,Matrix.smul_apply,Matrix.add_apply]
    field_simp
  rw [he,Matrix.exp_add_of_commute]
  have hs : exp ((-L*t)•(1:Matrix V V ℝ))=Real.exp (-L*t)•(1:Matrix V V ℝ) := by
    simpa only [Algebra.algebraMap_eq_smul_one,← Real.exp_eq_exp_ℝ] using
      (NormedSpace.algebraMap_exp_comm (𝔸:=Matrix V V ℝ) (-L*t)).symm
  · rw [hs,Matrix.mul_smul,mul_one]
  · unfold Commute SemiconjBy
    simp
theorem exp_mulVec_series (P : Matrix V V ℝ) (r : ℝ) (f : V→ℝ) (i : V) :
    (exp (r•P)*ᵥ f) i=∑' n:ℕ, (r^n/(n.factorial:ℝ))*((P^n)*ᵥ f) i := by
  have hs : Summable (fun n:ℕ=>((n.factorial:ℝ)⁻¹) • (r•P)^n) := by
    simpa only [NormedSpace.expSeries_apply_eq] using NormedSpace.expSeries_summable (𝕂:=ℝ) (r•P)
  have hexp (j:V) : exp (r•P) i j=∑' n:ℕ,(((n.factorial:ℝ)⁻¹) • (r•P)^n) i j := by
    rw [NormedSpace.exp_eq_tsum ℝ]
    let F : ℕ→V→V→ℝ := fun n=>((n.factorial:ℝ)⁻¹) • (r•P)^n
    change (∑' n,F n) i j=∑' n,F n i j
    rw [tsum_apply hs,tsum_apply (Pi.summable.mp hs i)]
  unfold Matrix.mulVec dotProduct
  simp_rw [hexp]
  have hh (j:V) : Summable (fun n:ℕ=>(((n.factorial:ℝ)⁻¹) • (r•P)^n) i j*f j) :=
    ((Pi.summable.mp (Pi.summable.mp hs i) j)).mul_right _
  simp_rw [← tsum_mul_right]
  rw [← Summable.tsum_finsetSum (fun j _=>hh j)]
  apply tsum_congr
  intro n
  simp only [smul_pow,Matrix.smul_apply,smul_eq_mul]
  simp_rw [mul_assoc,← Finset.mul_sum]
  ring
theorem uniformization_survival (A : Matrix V V ℝ) (L t : ℝ) (hL : 0<L) (ht : 0≤t)
    (ha : ∀ i j,i≠j→0≤A i j) (hzero : ∀i,∑j,A i j=0) (hd : ∀i,-A i i≤L)
    (D : V→Prop) [DecidablePred D] (i : V) :
    poissonSurv (jump A L) (jump_stoch A L hL ha hzero hd) D ⟨L*t,mul_nonneg hL.le ht⟩ i =
      (exp (t•kill A D)*ᵥ off D) i := by
  rw [poissonSurv_series,exp_shifted_jump _ L t hL,Matrix.smul_mulVec,Pi.smul_apply,smul_eq_mul,← kill_jump,exp_mulVec_series]
  simp_rw [discrete_surv_power]
  rw [← tsum_mul_left]
  apply tsum_congr
  intro n
  change Real.exp (-(L*t))*(L*t)^n/(n.factorial:ℝ)*_ = _
  ring_nf
end AldousUniform
#print axioms AldousUniform.clockLaw
#print axioms AldousUniform.clockLaw_real
#print axioms AldousUniform.poissonPathLaw
#print axioms AldousUniform.poissonSurv
#print axioms AldousUniform.poissonSurv_series
#print axioms AldousUniform.exp_shifted_jump
#print axioms AldousUniform.exp_mulVec_series
#print axioms AldousUniform.uniformization_survival
