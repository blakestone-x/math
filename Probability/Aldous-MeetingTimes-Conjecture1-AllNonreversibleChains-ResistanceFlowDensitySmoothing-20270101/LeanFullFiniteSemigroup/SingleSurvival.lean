import Green
import KilledKernel
import Primitive
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator Topology
open MeasureTheory Set Filter
variable {V : Type*} [Fintype V] [DecidableEq V]

def singletonPred (y : V) (i : V) : Prop := i=y
instance (y i : V) : Decidable (singletonPred y i) := inferInstanceAs (Decidable (i=y))

noncomputable def singleSurvival (q : V→V→ℝ) (y : V) (t : ℝ) (x : V) : ℝ :=
  survival (rateMatrix q) (singletonPred y) t x

noncomputable def singleEvolution (q : V→V→ℝ) (y : V) (f : V→ℝ) (t : ℝ) (x : V) : ℝ :=
  ∑j,kernel (killedMatrix (rateMatrix q) (singletonPred y)) t x j*f j

theorem singleEvolution_initial (q : V→V→ℝ) (y : V) (f : V→ℝ) (x : V) :
    singleEvolution q y f 0 x=f x := by simp [singleEvolution,kernel_zero,Matrix.one_apply]

theorem singleEvolution_deriv (q : V→V→ℝ) (y : V) (f : V→ℝ) (t : ℝ) (x : V) :
    HasDerivAt (fun u=>singleEvolution q y f u x)
      (∑ k,kernel (killedMatrix (rateMatrix q) (singletonPred y)) t x k*
        (∑j,killedMatrix (rateMatrix q) (singletonPred y) k j*f j)) t := by
  have H:=HasDerivAt.fun_sum (u:=(Finset.univ : Finset V)) (fun j _=>
    (kernel_entry_deriv_right (killedMatrix (rateMatrix q) (singletonPred y)) t x j).mul_const (f j))
  convert H using 1
  simp_rw [Matrix.mul_apply,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [mul_assoc]

theorem singleSurvival_mono (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (y x : V) :
    AntitoneOn (fun t=>singleSurvival q y t x) (Ici 0) := by
  intro a ha b hb hab
  have H:=survival_add (rateMatrix q) (singletonPred y) a (b-a) x
  rw [show a+(b-a)=b by ring] at H
  change survival (rateMatrix q) (singletonPred y) b x≤survival (rateMatrix q) (singletonPred y) a x
  rw [H]
  unfold survival
  apply Finset.sum_le_sum
  intro j _
  apply mul_le_mul_of_nonneg_left _ (kernel_nonneg _ (killed_metzler _ _ (rateMatrix_metzler q hq)) a ha x j)
  by_cases hj : singletonPred y j
  · rw [show (∑j₁,kernel (killedMatrix (rateMatrix q) (singletonPred y)) (b-a) j j₁*indicatorOff (singletonPred y) j₁)=0
      from survival_zero_diag _ _ _ j hj]
    simp [indicatorOff,hj]
  · rw [indicatorOff,if_neg hj]
    exact survival_le_one (rateMatrix q) (singletonPred y) (rateMatrix_metzler q hq)
      (rateMatrix_row_zero q) (b-a) (sub_nonneg.mpr hab) j

theorem singleEvolution_bounds (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (y x : V) (f : V→ℝ)
    (hf : ∀i,0≤f i) (hfy : f y=0) (M : ℝ) (hM : ∀i,f i≤M)
    (t : ℝ) (ht : 0≤t) :
    0≤singleEvolution q y f t x ∧ singleEvolution q y f t x≤M*singleSurvival q y t x := by
  have HK:=kernel_nonneg _ (killed_metzler (rateMatrix q) (singletonPred y) (rateMatrix_metzler q hq)) t ht
  unfold singleEvolution singleSurvival survival
  refine ⟨Finset.sum_nonneg (fun j _=>mul_nonneg (HK x j) (hf j)),?_⟩
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  rw [show M*(kernel (killedMatrix (rateMatrix q) (singletonPred y)) t x j*indicatorOff (singletonPred y) j)=
    kernel (killedMatrix (rateMatrix q) (singletonPred y)) t x j*(M*indicatorOff (singletonPred y) j) by ring]
  apply mul_le_mul_of_nonneg_left _ (HK x j)
  by_cases hj : j=y
  · subst j; simp [hfy,indicatorOff,singletonPred]
  · simp [indicatorOff,singletonPred,hj,hM j]

theorem single_hitting_derivative (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hc : irreducible q)
    (y x : V) (t : ℝ) :
    HasDerivAt (fun u=>singleEvolution q y (fun i=>hittingMean q hq hc i y) u x)
      (-singleSurvival q y t x) t := by
  let f:=fun i=>hittingMean q hq hc i y
  have H:=singleEvolution_deriv q y f t x
  have hact (k : V) : (∑j,killedMatrix (rateMatrix q) (singletonPred y) k j*f j)=
      -indicatorOff (singletonPred y) k := by
    rw [killed_action _ _ f (fun i hi=>by
      change i=y at hi; subst i; exact hitting_diag q hq hc y)]
    unfold indicatorOff
    by_cases hk : k=y
    · simp [singletonPred,hk]
    · simp only [singletonPred,hk,if_false]
      rw [rateMatrix_apply]
      exact hitting_offtarget q hq hc k y hk
  simp_rw [hact,mul_neg,Finset.sum_neg_distrib] at H
  exact H

theorem single_hitting_integral (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hc : irreducible q)
    (x y : V) :
    IntegrableOn (fun t=>singleSurvival q y t x) (Ioi 0) ∧
    Tendsto (fun t=>singleSurvival q y t x) atTop (𝓝 0) ∧
    (∫ t in Ioi 0,singleSurvival q y t x)=hittingMean q hq hc x y := by
  let S:=fun t=>singleSurvival q y t x
  let f:=fun i=>hittingMean q hq hc i y
  let U:=fun t=>singleEvolution q y f t x
  let M:=∑ i,f i
  have hf : ∀i,0≤f i := fun i=>hitting_nonneg q hq hc i y
  have hM : 0≤M := Finset.sum_nonneg fun i _=>hf i
  have hMf : ∀i,f i≤M := fun i=>Finset.single_le_sum (fun k _=>hf k) (Finset.mem_univ i)
  have hB (t : ℝ) (ht : 0≤t) := singleEvolution_bounds q hq y x f hf (hitting_diag q hq hc y) M hMf t ht
  have hS : Continuous S := continuous_iff_continuousAt.mpr (fun t=>
      (survival_derivative (rateMatrix q) (singletonPred y) t x).continuousAt)
  have hs (t : ℝ) (ht : 0≤t) : 0≤S t := survival_nonneg _ _ (rateMatrix_metzler q hq) t ht x
  have H:=primitive_positive_integral S U M hS (fun t=>single_hitting_derivative q hq hc y x t) hs
      (fun t ht=>(hB t ht).1) hM (fun t ht=>(hB t ht).2) (singleSurvival_mono q hq y x)
  refine ⟨H.1,H.2.1,?_⟩
  change (∫ t in Ioi 0,S t)=_
  rw [H.2.2.2]
  exact singleEvolution_initial q y f x

end AldousSemigroup

#print axioms AldousSemigroup.singleEvolution_initial
#print axioms AldousSemigroup.singleEvolution_deriv
#print axioms AldousSemigroup.singleSurvival_mono
#print axioms AldousSemigroup.singleEvolution_bounds
#print axioms AldousSemigroup.single_hitting_derivative
#print axioms AldousSemigroup.single_hitting_integral
