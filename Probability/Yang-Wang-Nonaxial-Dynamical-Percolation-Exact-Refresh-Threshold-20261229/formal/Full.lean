import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Pow
namespace RefreshResolvent
open BigOperators Filter Topology
variable {I : Type*} [Fintype I]
noncomputable def qform (d x : I→ℝ) := ∑ i, d i*(x i)^2
noncomputable def pairform (d x y : I→ℝ) := ∑ i, d i*x i*y i
theorem resolvent_cancel (R : I→I→ℝ) (d x dx : I→ℝ) (a : ℝ) (o : I)
    (hsym : ∀ i j, R i j=R j i)
    (hx : ∀ i, x i=a*R i o)
    (hdx : ∀ i, dx i=-(∑ j, R i j*d j*x j)) :
    a*dx o= -qform d x := by
  rw [hdx,mul_neg,Finset.mul_sum]
  unfold qform
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  rw [hsym o j, hx j]
  ring
theorem inverse_derivative_negative (R : I→I→ℝ) (d x dx : I→ℝ) (o : I)
    (hR : ∀ i j, 0<R i j) (hd : ∀ i, 0<d i) (hx : ∀ i, 0<x i)
    (hdx : ∀ i, dx i=-(∑ j, R i j*d j*x j)) :
    ∀ i, dx i<0 := by
  intro i
  rw [hdx,neg_lt_zero]
  exact Finset.sum_pos (fun j _=>mul_pos (mul_pos (hR i j) (hd j)) (hx j)) ⟨o,Finset.mem_univ o⟩
theorem pairform_negative (d x dx : I→ℝ) (o : I)
    (hd : ∀ i, 0<d i) (hx : ∀ i, 0<x i) (hneg : ∀ i, dx i<0) :
    pairform d x dx<0 := by
  unfold pairform
  exact Finset.sum_neg (fun i _=>mul_neg_of_pos_of_neg (mul_pos (hd i) (hx i)) (hneg i)) ⟨o,Finset.mem_univ o⟩
theorem qform_derivative (d : I→ℝ) (x : ℝ→I→ℝ) (dx : I→ℝ) (μ : ℝ)
    (h : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ) :
  HasDerivAt (fun t=>qform d (x t)) (2*pairform d (x μ) dx) μ := by
  unfold qform pairform
  rw [Finset.mul_sum]
  have H : ∀ i ∈ (Finset.univ : Finset I), HasDerivAt
      (fun t=>d i*x t i^2) (2*(d i*x μ i*dx i)) μ := by
    intro i _
    convert ((h i).pow 2).const_mul (d i) using 1
    ring
  convert HasDerivAt.sum H using 1
  funext t
  rw [Finset.sum_apply]
theorem refresh_derivative (R : I→I→ℝ) (d : I→ℝ) (x : ℝ→I→ℝ) (dx : I→ℝ)
    (a p μ : ℝ) (o : I)
    (h : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (hsym : ∀ i j, R i j=R j i)
    (hx : ∀ i, x μ i=a*R i o)
    (hdx : ∀ i, dx i=-(∑ j, R i j*d j*x μ j)) :
    HasDerivAt (fun t=>a*x t o+t*qform d (x t)+p*qform (fun _=>1) (x t))
      (2*μ*pairform d (x μ) dx+2*p*pairform (fun _=>1) (x μ) dx) μ := by
  have H := ((h o).const_mul a).add ((hasDerivAt_id μ).mul (qform_derivative d x dx μ h))
  have H' := H.add ((qform_derivative (fun _=>1) x dx μ h).const_mul p)
  have hc := resolvent_cancel R d (x μ) dx a o hsym hx hdx
  convert H' using 1
  rw [hc]
  simp only [id_eq]
  ring
theorem refresh_derivative_strict (R : I→I→ℝ) (d : I→ℝ) (x : ℝ→I→ℝ) (dx : I→ℝ)
    (a p μ : ℝ) (o : I)
    (h : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (hsym : ∀ i j, R i j=R j i)
    (hx : ∀ i, x μ i=a*R i o)
    (hdx : ∀ i, dx i=-(∑ j, R i j*d j*x μ j))
    (hR : ∀ i j, 0<R i j) (hd : ∀ i, 0<d i) (ha : 0<a) (hp : 0<p) (hμ : 0<μ) :
    ∃ v<0, HasDerivAt (fun t=>a*x t o+t*qform d (x t)+p*qform (fun _=>1) (x t)) v μ := by
  have hx' (i : I) : 0<x μ i := by rw [hx]; exact mul_pos ha (hR i o)
  have hneg := inverse_derivative_negative R d (x μ) dx o hR hd hx' hdx
  have h1 := pairform_negative d (x μ) dx o hd hx' hneg
  have h2 := pairform_negative (fun _=>1) (x μ) dx o (fun _=>by norm_num) hx' hneg
  exact ⟨_, add_neg (mul_neg_of_pos_of_neg (by positivity) h1)
    (mul_neg_of_pos_of_neg (by positivity) h2),refresh_derivative R d x dx a p μ o h hsym hx hdx⟩
noncomputable def matrixQuad (B : I→I→ℝ) (x : I→ℝ) : ℝ :=
 ∑ i, ∑ j, x i*B i j*x j
theorem trailing_system [DecidableEq I] (B : I→I→ℝ) (d x : I→ℝ) (a μ : ℝ) (o : I)
    (h : ∀ i, (∑ j, B i j*x j)+μ*d i*x i = if i=o then a else 0) :
    matrixQuad B x+μ*qform d x=a*x o := by
  classical
  have H (i : I) : (∑ j, x i*B i j*x j)+μ*(d i*x i^2)=if i=o then a*x i else 0 := by
    have hh := congrArg (fun z=>x i*z) (h i)
    dsimp at hh
    rw [mul_add,Finset.mul_sum] at hh
    simp_rw [mul_assoc] at hh ⊢
    by_cases he : i=o
    · subst i; simp at hh ⊢; convert hh using 1 <;> ring
    · simp [he] at hh ⊢; convert hh using 1; ring
  unfold matrixQuad qform
  rw [Finset.mul_sum,← Finset.sum_add_distrib]
  simp_rw [H]
  simp
theorem normalized_identity [DecidableEq I] (B : I→I→ℝ) (d x : I→ℝ) (a p μ : ℝ) (o : I)
    (h : ∀ i, (∑ j, B i j*x j)+μ*d i*x i = if i=o then a else 0)
    (hp : p≠0) :
    p*(1-(1+(p-2*a*x o+matrixQuad B x-p*(1+qform (fun _=>1) x))/p)) =
    a*x o+μ*qform d x+p*qform (fun _=>1) x := by
  have H := trailing_system B d x a μ o h
  field_simp
  linear_combination -H
theorem rho_strict (R : I→I→ℝ) (d : I→ℝ) (x : ℝ→I→ℝ) (dx : I→ℝ)
    (a p μ : ℝ) (o : I)
    (h : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (hsym : ∀ i j, R i j=R j i)
    (hx : ∀ i, x μ i=a*R i o)
    (hdx : ∀ i, dx i=-(∑ j, R i j*d j*x μ j))
    (hR : ∀ i j, 0<R i j) (hd : ∀ i, 0<d i) (ha : 0<a) (hp : 0<p) (hμ : 0<μ) :
    ∃ v>0, HasDerivAt (fun t=>1-(a*x t o+t*qform d (x t)+p*qform (fun _=>1) (x t))/p) v μ := by
  obtain ⟨v,hv,hD⟩ := refresh_derivative_strict R d x dx a p μ o h hsym hx hdx hR hd ha hp hμ
  have H := (hasDerivAt_const μ (1:ℝ)).sub (hD.div_const p)
  have hp' : 0< -(v/p) := neg_pos.mpr (div_neg_of_neg_of_pos hv hp)
  refine ⟨-(v/p),hp',?_⟩
  simpa only [zero_sub] using H
theorem derivative_system [DecidableEq I] (B : I→I→ℝ) (d : I→ℝ)
    (x : ℝ→I→ℝ) (dx : I→ℝ) (a μ : ℝ) (o : I)
    (hder : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (h : ∀ᶠ t in 𝓝 μ, ∀ i, (∑ j, B i j*x t j)+t*d i*x t i = if i=o then a else 0) :
    ∀ i, (∑ j, B i j*dx j)+μ*d i*dx i= -d i*x μ i := by
  intro i
  have H : ∀ j ∈ (Finset.univ : Finset I), HasDerivAt
    (fun t=>B i j*x t j) (B i j*dx j) μ := fun j _=> (hder j).const_mul _
  have Hsum : HasDerivAt (fun t=>∑ j, B i j*x t j) (∑ j, B i j*dx j) μ := by
    convert HasDerivAt.sum H using 1
    funext t
    rw [Finset.sum_apply]
  have H' := Hsum.add ((hasDerivAt_id μ).mul ((hder i).const_mul (d i)))
  have he : ((fun t=>∑ j, B i j*x t j)+id*(fun t=>d i*x t i)) =ᶠ[𝓝 μ]
    fun _ : ℝ=> if i=o then a else 0 := by
      filter_upwards [h] with t ht
      simp only [Pi.add_apply, Pi.mul_apply, id_eq]
      rw [← mul_assoc]
      exact ht i
  have HH := (hasDerivAt_const μ (if i=o then a else 0)).congr_of_eventuallyEq he
  have hh := H'.unique HH
  simp only [one_mul,id_eq] at hh
  linear_combination hh
theorem inverse_system [DecidableEq I] (B R : I→I→ℝ) (d : I→ℝ)
    (x : ℝ→I→ℝ) (dx : I→ℝ) (a μ : ℝ) (o : I)
    (hder : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (h : ∀ᶠ t in 𝓝 μ, ∀ i, (∑ j, B i j*x t j)+t*d i*x t i = if i=o then a else 0)
    (hInv : ∀ v : I→ℝ, ∀ i, (∑ j, R i j*((∑ l, B j l*v l)+μ*d j*v j))=v i) :
    (∀ i, x μ i=a*R i o) ∧ (∀ i, dx i=-(∑ j, R i j*d j*x μ j)) := by
  have hd := derivative_system B d x dx a μ o hder h
  constructor
  · intro i
    rw [← hInv (x μ) i]
    simp_rw [h.self_of_nhds]
    simp only [mul_ite,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    ring
  · intro i
    rw [← hInv dx i]
    simp_rw [hd]
    simp only [neg_mul,mul_neg,Finset.sum_neg_distrib,mul_assoc]
theorem source_system_rho [DecidableEq I] (B R : I→I→ℝ) (d : I→ℝ)
    (x : ℝ→I→ℝ) (dx : I→ℝ) (a p μ : ℝ) (o : I)
    (hder : ∀ i, HasDerivAt (fun t=>x t i) (dx i) μ)
    (h : ∀ᶠ t in 𝓝 μ, ∀ i, (∑ j, B i j*x t j)+t*d i*x t i = if i=o then a else 0)
    (hInv : ∀ v : I→ℝ, ∀ i, (∑ j, R i j*((∑ l, B j l*v l)+μ*d j*v j))=v i)
    (hsym : ∀ i j, R i j=R j i) (hR : ∀ i j, 0<R i j) (hd : ∀ i, 0<d i)
    (ha : 0<a) (hp : 0<p) (hμ : 0<μ) :
    ∃ v>0, HasDerivAt (fun t=>1+(p-2*a*x t o+matrixQuad B (x t)-p*(1+qform (fun _=>1) (x t)))/p) v μ := by
  obtain ⟨hx,hdx⟩ := inverse_system B R d x dx a μ o hder h hInv
  obtain ⟨v,hv,hD⟩ := rho_strict R d x dx a p μ o hder hsym hx hdx hR hd ha hp hμ
  refine ⟨v,hv,?_⟩
  have he : (fun t=>1+(p-2*a*x t o+matrixQuad B (x t)-p*(1+qform (fun _=>1) (x t)))/p) =ᶠ[𝓝 μ]
    fun t=>1-(a*x t o+t*qform d (x t)+p*qform (fun _=>1) (x t))/p := by
      filter_upwards [h] with t ht
      have H := trailing_system B d (x t) a t o ht
      field_simp
      linear_combination H
  exact hD.congr_of_eventuallyEq he
theorem k1_formula (a p μ : ℝ) (ha : a^2=p*(1-p))
    (hp : 0<p) (hp1 : p<1) (hμ : 0<μ) :
  1-(a*(a/(μ+1-p))+μ*(a/(μ+1-p))^2+p*(a/(μ+1-p))^2)/p =
    (μ^2-p*(1-p))/(μ+1-p)^2 := by
  have H : 0<μ+1-p := by linarith
  field_simp
  linear_combination (2*μ+1)*-ha
end RefreshResolvent

#print axioms RefreshResolvent.resolvent_cancel
#print axioms RefreshResolvent.inverse_derivative_negative
#print axioms RefreshResolvent.pairform_negative
#print axioms RefreshResolvent.qform_derivative
#print axioms RefreshResolvent.refresh_derivative
#print axioms RefreshResolvent.refresh_derivative_strict
#print axioms RefreshResolvent.trailing_system
#print axioms RefreshResolvent.normalized_identity
#print axioms RefreshResolvent.rho_strict
#print axioms RefreshResolvent.derivative_system
#print axioms RefreshResolvent.inverse_system
#print axioms RefreshResolvent.source_system_rho
#print axioms RefreshResolvent.k1_formula
