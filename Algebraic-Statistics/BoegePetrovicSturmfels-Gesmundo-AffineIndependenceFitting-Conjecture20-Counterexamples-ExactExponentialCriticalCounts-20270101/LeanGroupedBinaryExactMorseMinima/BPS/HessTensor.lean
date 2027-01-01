import BPS.HessOriginal
open scoped BigOperators
open Polynomial
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def tensorDirectionalQ (t : ℝ) (s : ι→ℝ) (p : Directions ι) :=
  deriv (fun u=>deriv (fun v=>tensorDistance t (fun i=>s i+v*p.1 i)
      (fun i=>s i+v*p.2.1 i) (fun i=>s i+v*p.2.2 i)) u) 0

theorem tensorDirectionalQ_scaling (t : ℝ) (s : ι→ℝ) (p : Directions ι) :
    tensorDirectionalQ t s p=originalQ t s p/(8:ℝ)^Fintype.card ι := by
  let P := directionP t s p.1 p.2.1 p.2.2
  let M := (8:ℝ)^Fintype.card ι
  let c := ∑ a : ι→Cell,(tensorData t a)^2
  have hM : 0<M := by unfold M; positivity
  have hfun : (fun v=>tensorDistance t (fun i=>s i+v*p.1 i) (fun i=>s i+v*p.2.1 i) (fun i=>s i+v*p.2.2 i))=
      fun v=>P.eval v/M+c := by
    funext v
    have h := actual_distance_affine t (fun i=>s i+v*p.1 i) (fun i=>s i+v*p.2.1 i) (fun i=>s i+v*p.2.2 i)
    rw [←directionP_eval] at h
    change M*(tensorDistance t (fun i=>s i+v*p.1 i) (fun i=>s i+v*p.2.1 i) (fun i=>s i+v*p.2.2 i)-c)=P.eval v at h
    field_simp [hM.ne']; nlinarith
  unfold tensorDirectionalQ
  rw [hfun]
  have hd : (fun u=>deriv (fun v=>P.eval v/M+c) u)=fun u=>P.derivative.eval u/M :=
    funext (fun u=>((P.hasDerivAt u).div_const M |>.add_const c).deriv)
  rw [hd,((P.derivative.hasDerivAt 0).div_const M).deriv]
  unfold originalQ
  rw [directional_Hessian_coeff]
  change P.derivative.derivative.eval 0/M=2*P.coeff 2/M
  rw [←Polynomial.coeff_zero_eq_eval_zero,Polynomial.coeff_derivative,Polynomial.coeff_derivative]
  norm_num; ring

def TensorNegativeDefiniteOn (t : ℝ) (s : ι→ℝ) (W : Submodule ℝ (Directions ι)) : Prop :=
  ∀p∈W,p≠0 → tensorDirectionalQ t s p<0

theorem tensor_negative_iff_original (t : ℝ) (s : ι→ℝ) (W : Submodule ℝ (Directions ι)) :
    TensorNegativeDefiniteOn t s W ↔ OriginalNegativeDefiniteOn t s W := by
  unfold TensorNegativeDefiniteOn OriginalNegativeDefiniteOn
  simp only [tensorDirectionalQ_scaling, (div_lt_iff₀ (show 0<(8:ℝ)^Fintype.card ι by positivity)),zero_mul]

theorem exact_tensor_Morse_index {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : tensorCritical t s s s) :
    (∀ W : Submodule ℝ (Directions ι),TensorNegativeDefiniteOn t s W →
         Module.finrank ℝ W≤Nat.card (inactive s)) ∧
    (∃ W : Submodule ℝ (Directions ι),TensorNegativeDefiniteOn t s W ∧
         Module.finrank ℝ W=Nat.card (inactive s)) := by
  have hs' := (group_critical_iff _ _ _ _).1 ((actual_critical_iff _ _ _ _).1 hs)
  simp only [tensor_negative_iff_original]
  exact exact_original_Morse_index ht ht2 s hs'

theorem nondegenerate_tensor_Hessian {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : tensorCritical t s s s) (p : Directions ι)
    (hrad : ∀v,tensorDirectionalQ t s (p+v)=tensorDirectionalQ t s p+tensorDirectionalQ t s v) :
    p=0 := by
  have hs' := (group_critical_iff _ _ _ _).1 ((actual_critical_iff _ _ _ _).1 hs)
  apply nondegenerate_original_Hessian ht ht2 s hs' p
  intro v
  have h := hrad v
  simp only [tensorDirectionalQ_scaling] at h
  field_simp [show (8:ℝ)^Fintype.card ι≠0 by positivity] at h
  linarith

end BPS

#print axioms BPS.tensorDirectionalQ_scaling
#print axioms BPS.tensor_negative_iff_original
#print axioms BPS.exact_tensor_Morse_index
#print axioms BPS.nondegenerate_tensor_Hessian
