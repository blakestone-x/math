import KilledKernel
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem productMatrix_action (q : V→V→ℝ) (f : V×V→ℝ) (i j : V) :
    ∑ k,productMatrix (rateMatrix q) (i,j) k*f k =
      (∑k,q i k*(f (k,j)-f (i,j)))+(∑k,q j k*(f (i,k)-f (i,j))) := by
  unfold productMatrix
  simp_rw [Matrix.add_apply,add_mul,Finset.sum_add_distrib]
  congr 1
  · rw [←rateMatrix_apply q (fun k=>f (k,j)) i,Fintype.sum_prod_type]
    simp [leftLift,ite_mul]
  · rw [←rateMatrix_apply q (fun k=>f (i,k)) j,Fintype.sum_prod_type_right]
    simp [rightLift,ite_mul]

theorem productMatrix_row_zero (q : V→V→ℝ) (i : V×V) :
    rowMass (productMatrix (rateMatrix q)) i=0 := by
  obtain ⟨i,j⟩:=i
  have H:=productMatrix_action q (fun _:V×V=>(1:ℝ)) i j
  simp at H
  exact H

def diagonal (z : V×V) : Prop := z.1=z.2

instance (z : V×V) : Decidable (diagonal z) := inferInstanceAs (Decidable (z.1=z.2))

noncomputable def productSurvival (q : V→V→ℝ) (t : ℝ) (i j : V) : ℝ :=
  survival (productMatrix (rateMatrix q)) diagonal t (i,j)

theorem productSurvival_diagonal (q : V→V→ℝ) (t : ℝ) (i : V) :
    productSurvival q t i i=0 :=
  survival_zero_diag _ diagonal t (i,i) rfl

theorem productSurvival_initial (q : V→V→ℝ) (i j : V) :
    productSurvival q 0 i j=if i=j then 0 else 1 := survival_initial _ diagonal (i,j)

theorem productSurvival_nonneg (q : V→V→ℝ) (hq : ∀i j,0≤q i j)
    (t : ℝ) (ht : 0≤t) (i j : V) : 0≤productSurvival q t i j :=
  survival_nonneg _ diagonal (productMatrix_metzler _ (rateMatrix_metzler q hq)) t ht (i,j)

theorem productSurvival_le_one (q : V→V→ℝ) (hq : ∀i j,0≤q i j)
    (t : ℝ) (ht : 0≤t) (i j : V) : productSurvival q t i j≤1 :=
  survival_le_one _ diagonal (productMatrix_metzler _ (rateMatrix_metzler q hq))
    (productMatrix_row_zero q) t ht (i,j)

theorem productSurvival_ODE (q : V→V→ℝ) (t : ℝ) (i j : V) :
    HasDerivAt (fun u=>productSurvival q u i j)
      (if i=j then 0 else
        (∑ k,q i k*(productSurvival q t k j-productSurvival q t i j))+
        (∑ k,q j k*(productSurvival q t i k-productSurvival q t i j))) t := by
  have H:=survival_derivative (productMatrix (rateMatrix q)) diagonal t (i,j)
  rw [killed_action _ diagonal _ (fun z hz=>survival_zero_diag _ diagonal t z hz)] at H
  rw [productMatrix_action] at H
  exact H

theorem productSurvival_markov (q : V→V→ℝ) (hq : ∀i j,0≤q i j)
    (b s : ℝ) (hb : 0≤b) (hs : 0≤s) (x y : V) :
    productSurvival q (b+s) x y≤
      ∑ i,∑ j,kernel (rateMatrix q) b x i*kernel (rateMatrix q) b y j*productSurvival q s i j := by
  have H:=survival_markov_bound (productMatrix (rateMatrix q)) diagonal
    (productMatrix_metzler _ (rateMatrix_metzler q hq)) b s hb hs (x,y)
  rw [Fintype.sum_prod_type] at H
  simp_rw [product_kernel] at H
  exact H

theorem density_cancel (q : V→V→ℝ) (π : V→ℝ) (hπ : ∀ i,0<π i)
    (x i : V) (b : ℝ) :
    π i*density q π x b i=kernel (rateMatrix q) b x i := by
  unfold density
  field_simp [(hπ i).ne']

theorem productSurvival_weighted_markov (q : V→V→ℝ) (π : V→ℝ) (hq : ∀i j,0≤q i j)
    (hπ : ∀i,0<π i) (b s : ℝ) (hb : 0≤b) (hs : 0≤s) (x y : V) :
    productSurvival q (b+s) x y≤
      ∑i,∑j,π i*π j*(density q π x b i*density q π y b j)*productSurvival q s i j := by
  apply (productSurvival_markov q hq b s hb hs x y).trans_eq
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [←density_cancel q π hπ x i b,←density_cancel q π hπ y j b]
  ring

end AldousSemigroup

#print axioms AldousSemigroup.productMatrix_action
#print axioms AldousSemigroup.productMatrix_row_zero
#print axioms AldousSemigroup.productSurvival_diagonal
#print axioms AldousSemigroup.productSurvival_initial
#print axioms AldousSemigroup.productSurvival_nonneg
#print axioms AldousSemigroup.productSurvival_le_one
#print axioms AldousSemigroup.productSurvival_ODE
#print axioms AldousSemigroup.productSurvival_markov
#print axioms AldousSemigroup.density_cancel
#print axioms AldousSemigroup.productSurvival_weighted_markov
