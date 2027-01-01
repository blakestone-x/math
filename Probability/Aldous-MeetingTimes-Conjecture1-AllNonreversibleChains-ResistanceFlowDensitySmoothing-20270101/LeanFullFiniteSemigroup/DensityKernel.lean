import Kernel
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def entryCLM (i j : V) : Matrix V V ℝ →L[ℝ] ℝ := by
  change (V→V→ℝ) →L[ℝ] ℝ
  exact (ContinuousLinearMap.proj (R:=ℝ) (φ:=fun _ : V=>ℝ) j).comp
    (ContinuousLinearMap.proj (R:=ℝ) (φ:=fun _ : V=>V→ℝ) i)

theorem kernel_entry_deriv_left (A : Matrix V V ℝ) (t : ℝ) (i j : V) :
    HasDerivAt (fun u=>kernel A u i j) ((A*kernel A t) i j) t := by
  have H:=hasDerivAt_exp_smul_const' A t
  simpa [entryCLM,kernel,Function.comp_def] using (entryCLM i j).hasFDerivAt.comp_hasDerivAt t H

theorem kernel_entry_deriv_right (A : Matrix V V ℝ) (t : ℝ) (i j : V) :
    HasDerivAt (fun u=>kernel A u i j) ((kernel A t*A) i j) t := by
  have H:=hasDerivAt_exp_smul_const A t
  simpa [entryCLM,kernel,Function.comp_def] using (entryCLM i j).hasFDerivAt.comp_hasDerivAt t H

noncomputable def rateMatrix (q : V→V→ℝ) : Matrix V V ℝ :=
  fun i j=>q i j-(if i=j then ∑ k,q i k else 0)

theorem rateMatrix_metzler (q : V→V→ℝ) (hq : ∀i j,0≤q i j) :
    metzler (rateMatrix q) := by
  intro i j h
  simpa [rateMatrix,h] using hq i j

theorem rateMatrix_row_zero (q : V→V→ℝ) (i : V) : rowMass (rateMatrix q) i=0 := by
  unfold rowMass rateMatrix
  simp [Finset.sum_sub_distrib]

theorem rateMatrix_apply (q : V→V→ℝ) (f : V→ℝ) (i : V) :
    ∑ j,rateMatrix q i j*f j=∑j,q i j*(f j-f i) := by
  unfold rateMatrix
  simp_rw [sub_mul,mul_sub,Finset.sum_sub_distrib]
  simp only [ite_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true,Finset.sum_mul]

theorem mass_forward_equation (q : V→V→ℝ) (π : V→ℝ) (hπ : ∀i,0<π i)
    (hstat : ∀i, (∑ j,π j*q j i)=π i*(∑ j,q i j))
    (p : V→ℝ) (i : V) :
    (∑ j,p j*rateMatrix q j i)/π i =
      ∑ j,(π j*q j i/π i)*(p j/π j-p i/π i) := by
  unfold rateMatrix
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  simp only [mul_ite,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  have H (j : V) :
      π j*q j i/π i*(p j/π j)=p j*q j i/π i := by
    field_simp [(hπ j).ne',(hπ i).ne']
  rw [show (∑ j,π j*q j i/π i*(p i/π i))=(∑j,π j*q j i)/π i*(p i/π i) by
    simp only [Finset.sum_mul,Finset.sum_div]]
  simp_rw [H,←Finset.sum_div,hstat i]
  field_simp [(hπ i).ne']

noncomputable def density (q : V→V→ℝ) (π : V→ℝ) (x : V) (t : ℝ) (i : V) : ℝ :=
  kernel (rateMatrix q) t x i/π i

theorem density_nonneg (q : V→V→ℝ) (π : V→ℝ) (x i : V) (t : ℝ)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (ht : 0≤t) :
    0≤density q π x t i :=
  div_nonneg (kernel_nonneg _ (rateMatrix_metzler q hq) t ht x i) (hπ i).le

theorem density_mean (q : V→V→ℝ) (π : V→ℝ) (x : V) (t : ℝ)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (ht : 0≤t) :
    ∑i,π i*density q π x t i=1 := by
  have H:=kernel_stochastic (rateMatrix q) (rateMatrix_metzler q hq) (rateMatrix_row_zero q) t ht
  convert H.2 x using 1
  unfold density rowMass
  apply Finset.sum_congr rfl
  intro i _
  field_simp [(hπ i).ne']

theorem density_forward_ODE (q : V→V→ℝ) (π : V→ℝ) (x i : V) (t : ℝ)
    (hπ : ∀i,0<π i) (hstat : ∀i, (∑ j,π j*q j i)=π i*(∑ j,q i j)) :
    HasDerivAt (fun u=>density q π x u i)
      (∑ j,(π j*q j i/π i)*(density q π x t j-density q π x t i)) t := by
  have H:=(kernel_entry_deriv_right (rateMatrix q) t x i).div_const (π i)
  unfold density
  rw [Matrix.mul_apply] at H
  rw [mass_forward_equation q π hπ hstat] at H
  exact H

end AldousSemigroup

#print axioms AldousSemigroup.kernel_entry_deriv_left
#print axioms AldousSemigroup.kernel_entry_deriv_right
#print axioms AldousSemigroup.rateMatrix_metzler
#print axioms AldousSemigroup.rateMatrix_row_zero
#print axioms AldousSemigroup.rateMatrix_apply
#print axioms AldousSemigroup.mass_forward_equation
#print axioms AldousSemigroup.density_nonneg
#print axioms AldousSemigroup.density_mean
#print axioms AldousSemigroup.density_forward_ODE
