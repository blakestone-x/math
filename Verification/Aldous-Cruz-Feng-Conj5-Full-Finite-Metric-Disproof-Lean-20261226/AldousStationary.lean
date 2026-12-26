import AldousFourPoint
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Tactic.FunProp
open scoped BigOperators Topology
open Filter Matrix
namespace AldousStationary
open AldousFourPoint
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

abbrev Coords := Fin 3 → ℝ
def coeff (i : Fin 3) (x : Vec) : ℝ := ![aCoeff x,bCoeff x,cCoeff x] i
def basisVec (i : Fin 3) : Vec := ![A,B,C] i
def linComb (z : Coords) : Vec := fun t => z 0*A t+z 1*B t+z 2*C t

@[simp] theorem coeff0 (x : Vec) : coeff 0 x = aCoeff x := rfl
@[simp] theorem coeff1 (x : Vec) : coeff 1 x = bCoeff x := rfl
@[simp] theorem coeff2 (x : Vec) : coeff 2 x = cCoeff x := rfl
@[simp] theorem basis0 : basisVec 0 = A := rfl
@[simp] theorem basis1 : basisVec 1 = B := rfl
@[simp] theorem basis2 : basisVec 2 = C := rfl
theorem coeff_sub (i : Fin 3) (x y : Vec) : coeff i (x-y)=coeff i x-coeff i y := by
  fin_cases i
  · change aCoeff (x-y)=aCoeff x-aCoeff y
    unfold aCoeff; simp only [Pi.sub_apply]; ring
  · change bCoeff (x-y)=bCoeff x-bCoeff y
    unfold bCoeff; simp only [Pi.sub_apply]; ring
  · change cCoeff (x-y)=cCoeff x-cCoeff y
    unfold cCoeff; simp only [Pi.sub_apply]; ring
theorem coeff_add (i : Fin 3) (x y : Vec) : coeff i (x+y)=coeff i x+coeff i y := by
  fin_cases i
  · change aCoeff (x+y)=aCoeff x+aCoeff y
    unfold aCoeff; simp only [Pi.add_apply]; ring
  · change bCoeff (x+y)=bCoeff x+bCoeff y
    unfold bCoeff; simp only [Pi.add_apply]; ring
  · change cCoeff (x+y)=cCoeff x+cCoeff y
    unfold cCoeff; simp only [Pi.add_apply]; ring
theorem coeff_smul (i : Fin 3) (a : ℝ) (x : Vec) : coeff i (a • x)=a*coeff i x := by
  fin_cases i
  · change aCoeff (a • x)=a*aCoeff x
    unfold aCoeff; simp only [Pi.smul_apply,smul_eq_mul]; ring
  · change bCoeff (a • x)=a*bCoeff x
    unfold bCoeff; simp only [Pi.smul_apply,smul_eq_mul]; ring
  · change cCoeff (a • x)=a*cCoeff x
    unfold cCoeff; simp only [Pi.smul_apply,smul_eq_mul]; ring
theorem coeff_basis (i j : Fin 3) : coeff i (basisVec j) = if i=j then 1 else 0 := by
  fin_cases i <;> fin_cases j
  · change ((1:ℝ)+-(-1:ℝ)+(1:ℝ)+-(-1:ℝ))/4 = 1
    norm_num
  · change ((1:ℝ)+-(1:ℝ)+(-1:ℝ)+-(-1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+-(-1:ℝ)+(-1:ℝ)+-(1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+(-1:ℝ)+-(1:ℝ)+-(-1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+(1:ℝ)+-(-1:ℝ)+-(-1:ℝ))/4 = 1
    norm_num
  · change ((1:ℝ)+(-1:ℝ)+-(-1:ℝ)+-(1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+-(-1:ℝ)+-(1:ℝ)+(-1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+-(1:ℝ)+-(-1:ℝ)+(-1:ℝ))/4 = 0
    norm_num
  · change ((1:ℝ)+-(-1:ℝ)+-(-1:ℝ)+(1:ℝ))/4 = 1
    norm_num
theorem coeff_U (i : Fin 3) : coeff i U=0 := by
  fin_cases i <;> norm_num [coeff,aCoeff,bCoeff,cCoeff,U]
theorem coeff_linComb (i : Fin 3) (z : Coords) : coeff i (linComb z)=z i := by
  have he : linComb z = z 0 • A+z 1 • B+z 2 • C := rfl
  rw [he,coeff_add,coeff_add,coeff_smul,coeff_smul,coeff_smul,← basis0,← basis1,← basis2]
  simp only [coeff_basis]
  fin_cases i
  · change z 0*1+z 1*0+z 2*0=z 0; ring
  · change z 0*0+z 1*1+z 2*0=z 1; ring
  · change z 0*0+z 1*0+z 2*1=z 2; ring
theorem sum4_linComb (z : Coords) : sum4 (linComb z)=0 := by
  change (z 0*1+z 1*1+z 2*1)+(z 0*(-1)+z 1*1+z 2*(-1))+
    (z 0*1+z 1*(-1)+z 2*(-1))+(z 0*(-1)+z 1*(-1)+z 2*1)=0
  ring
theorem sum4_add (x y : Vec) : sum4 (x+y)=sum4 x+sum4 y := by
  unfold sum4; simp only [Pi.add_apply]; ring
theorem sum4_sub (x y : Vec) : sum4 (x-y)=sum4 x-sum4 y := by
  unfold sum4; simp only [Pi.sub_apply]; ring

theorem reconstruct_zero (x : Vec) (hx : sum4 x=0) : linComb (fun i => coeff i x)=x := by
  funext t
  symm
  exact reconstruction x hx t

theorem rowAction_add (x y : Vec) (P : Mat) : rowAction (x+y) P = rowAction x P+rowAction y P := by
  funext t
  simp only [rowAction,Pi.add_apply,add_mul,Finset.sum_add_distrib]
theorem rowAction_smul (a : ℝ) (x : Vec) (P : Mat) : rowAction (a • x) P = a • rowAction x P := by
  funext t
  simp only [rowAction,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]
theorem rowAction_sum (x : Vec) (P : Mat) (hp : ∀ s, ∑ t,P s t=1) :
    sum4 (rowAction x P)=sum4 x := by
  rw [← sum_univ4,← sum_univ4]
  unfold rowAction
  rw [Finset.sum_comm]
  simp only [← Finset.mul_sum,hp,mul_one]

def residual (P : Mat) (x : Vec) : Vec := x-rowAction x P

theorem residual_add (P : Mat) (x y : Vec) : residual P (x+y)=residual P x+residual P y := by
  unfold residual
  rw [rowAction_add]
  abel
theorem residual_smul (P : Mat) (a : ℝ) (x : Vec) : residual P (a • x)=a • residual P x := by
  unfold residual
  rw [rowAction_smul,smul_sub]

def M (x : Vec) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i j => coeff i (residual (transition F66 x) (basisVec j))
def rhs (x : Vec) : Coords :=
  fun i => -coeff i (residual (transition F66 x) U)

def solution (x : Vec) : Coords := (M x).det⁻¹ • (M x).cramer (rhs x)

def stationaryMap (x : Vec) : Vec := U + linComb (solution x)

theorem solution_eq (x : Vec) (hx : (M x).det≠0) : (M x).mulVec (solution x)=rhs x := by
  unfold solution
  rw [Matrix.mulVec_smul,Matrix.mulVec_cramer,smul_smul,inv_mul_cancel₀ hx,one_smul]

theorem sum4_stationaryMap (x : Vec) : sum4 (stationaryMap x)=1 := by
  simp [stationaryMap,sum4_add,sum4_U,sum4_linComb]

theorem residual_coeff (x : Vec) (z : Coords) (i : Fin 3) :
    coeff i (residual (transition F66 x) (U+linComb z)) =
      (M x).mulVec z i-rhs x i := by
  have he : linComb z = z 0 • A+z 1 • B+z 2 • C := rfl
  rw [he,residual_add,residual_add,residual_add,residual_smul,residual_smul,residual_smul,
    coeff_add,coeff_add,coeff_add,coeff_smul,coeff_smul,coeff_smul]
  unfold Matrix.mulVec dotProduct M rhs
  simp only [Fin.sum_univ_succ,Fin.sum_univ_zero,add_zero]
  change coeff i (residual (transition F66 x) U)+
    (z 0*coeff i (residual (transition F66 x) A)+z 1*coeff i (residual (transition F66 x) B)+
    z 2*coeff i (residual (transition F66 x) C)) =
    coeff i (residual (transition F66 x) A)*z 0+(
    coeff i (residual (transition F66 x) B)*z 1+
    coeff i (residual (transition F66 x) C)*z 2)-
    (-coeff i (residual (transition F66 x) U))
  ring

theorem stationaryMap_stationary (x : Vec) (hx : (M x).det≠0) (hn : sum4 x=1) :
    rowAction (stationaryMap x) (transition F66 x)=stationaryMap x := by
  let R := residual (transition F66 x) (stationaryMap x)
  have hz : sum4 R=0 := by
    unfold R residual
    rw [sum4_sub,rowAction_sum (stationaryMap x) (transition F66 x) (fun s => transition_row_sum F66 x s hn F66_zero F66_one),sub_self]
  have hc : ∀ i, coeff i R=0 := by
    intro i
    unfold R stationaryMap
    rw [residual_coeff,solution_eq x hx,sub_self]
  have hh := reconstruct_zero R hz
  have hcz : (fun i => coeff i R) = (0:Coords) := by funext i; exact hc i
  rw [hcz] at hh
  have hl : linComb (0:Coords) = 0 := by funext t; simp [linComb]
  rw [hl] at hh
  exact sub_eq_zero.mp hh.symm |>.symm

def eVec (i : Fin 3) : ℝ := ![eA F66,eB F66,eC F66] i
theorem coeff_uniform_transition (i : Fin 3) (x : Vec) :
    coeff i (rowAction x (transition F66 U)) = eVec i*coeff i x := by
  fin_cases i
  · exact aCoeff_transition F66 x F66_zero F66_one
  · exact bCoeff_transition F66 x F66_zero F66_one
  · exact cCoeff_transition F66 x F66_zero F66_one

theorem M_U : M U = Matrix.diagonal (fun i => 1-eVec i) := by
  ext i j
  unfold M residual
  rw [coeff_sub,coeff_uniform_transition,coeff_basis]
  by_cases h : i=j
  · subst j; simp
  · simp [h]

theorem M_U_det_ne : (M U).det≠0 := by
  rw [M_U,Matrix.det_diagonal,Fin.prod_univ_succ,Fin.prod_univ_succ,Fin.prod_univ_succ]
  rcases exact_e_denoms with ⟨ha,hb,hc⟩
  change (1-eA F66)*((1-eB F66)*((1-eC F66)*1))≠0
  positivity

theorem rhs_U : rhs U = 0 := by
  funext i
  unfold rhs residual
  have hu : rowAction U (transition F66 U)=U := funext (uniform_fixed F66 F66_zero F66_one)
  rw [hu,sub_self]
  have h : coeff i (0:Vec)=0 := by
    rw [← sub_self U, coeff_sub,sub_self]
  simp [h]

theorem stationaryMap_U : stationaryMap U=U := by
  unfold stationaryMap solution
  rw [rhs_U,map_zero,smul_zero]
  have hl : linComb (0:Coords)=0 := by funext t; simp [linComb]
  rw [hl,add_zero]

theorem F66_differentiable : Differentiable ℝ F66 := by
  intro t
  exact (F66_hasDerivAt t).differentiableAt

theorem pref_differentiable (s : Fin 4) (i : Fin 5) : Differentiable ℝ (fun x : Vec => pref x s i) := by
  fin_cases i
  · change Differentiable ℝ (fun _ : Vec => (0:ℝ)); fun_prop
  · change Differentiable ℝ (fun x : Vec => x (rankXor s 0)); fun_prop
  · change Differentiable ℝ (fun x : Vec => x (rankXor s 0)+x (rankXor s 1)); fun_prop
  · change Differentiable ℝ (fun x : Vec => x (rankXor s 0)+x (rankXor s 1)+x (rankXor s 2)); fun_prop
  · change Differentiable ℝ (fun x : Vec => x (rankXor s 0)+x (rankXor s 1)+x (rankXor s 2)+x (rankXor s 3)); fun_prop

theorem transition_differentiable (s t : Fin 4) : Differentiable ℝ (fun x : Vec => transition F66 x s t) := by
  unfold transition
  exact (F66_differentiable.comp (pref_differentiable s _)).sub (F66_differentiable.comp (pref_differentiable s _))

theorem rowAction_differentiable (v : Vec) (t : Fin 4) :
    Differentiable ℝ (fun x : Vec => rowAction v (transition F66 x) t) := by
  simp only [rowAction,sum_univ4,sum4]
  exact (((transition_differentiable 0 t).const_mul (v 0)).add
    ((transition_differentiable 1 t).const_mul (v 1))).add
    ((transition_differentiable 2 t).const_mul (v 2)) |>.add
    ((transition_differentiable 3 t).const_mul (v 3))

theorem residual_differentiable (v : Vec) (t : Fin 4) :
    Differentiable ℝ (fun x : Vec => residual (transition F66 x) v t) := by
  unfold residual
  simp only [Pi.sub_apply]
  exact (differentiable_const (v t) : Differentiable ℝ (fun _ : Vec => v t)).sub (rowAction_differentiable v t)

theorem coeff_residual_differentiable (v : Vec) (i : Fin 3) :
    Differentiable ℝ (fun x : Vec => coeff i (residual (transition F66 x) v)) := by
  fin_cases i
  · change Differentiable ℝ (fun x : Vec => aCoeff (residual (transition F66 x) v))
    unfold aCoeff
    simpa only [div_eq_mul_inv,Pi.add_apply,Pi.sub_apply] using ((((residual_differentiable v 0).sub (residual_differentiable v 1)).add
      (residual_differentiable v 2)).sub (residual_differentiable v 3)).mul_const ((4:ℝ)⁻¹)
  · change Differentiable ℝ (fun x : Vec => bCoeff (residual (transition F66 x) v))
    unfold bCoeff
    simpa only [div_eq_mul_inv,Pi.add_apply,Pi.sub_apply] using ((((residual_differentiable v 0).add (residual_differentiable v 1)).sub
      (residual_differentiable v 2)).sub (residual_differentiable v 3)).mul_const ((4:ℝ)⁻¹)
  · change Differentiable ℝ (fun x : Vec => cCoeff (residual (transition F66 x) v))
    unfold cCoeff
    simpa only [div_eq_mul_inv,Pi.add_apply,Pi.sub_apply] using ((((residual_differentiable v 0).sub (residual_differentiable v 1)).sub
      (residual_differentiable v 2)).add (residual_differentiable v 3)).mul_const ((4:ℝ)⁻¹)

theorem M_entry_differentiable (i j : Fin 3) :
    Differentiable ℝ (fun x : Vec => M x i j) := coeff_residual_differentiable (basisVec j) i

theorem rhs_entry_differentiable (i : Fin 3) :
    Differentiable ℝ (fun x : Vec => rhs x i) := (coeff_residual_differentiable U i).neg

theorem det_differentiable (N : Vec → Matrix (Fin 3) (Fin 3) ℝ)
    (hN : ∀ i j, Differentiable ℝ (fun x : Vec => N x i j)) :
    Differentiable ℝ (fun x : Vec => (N x).det) := by
  simp_rw [Matrix.det_fin_three]
  have d000 := (hN 0 0).mul (hN 1 1) |>.mul (hN 2 2)
  have d001 := (hN 0 0).mul (hN 1 2) |>.mul (hN 2 1)
  have d002 := (hN 0 1).mul (hN 1 0) |>.mul (hN 2 2)
  have d003 := (hN 0 1).mul (hN 1 2) |>.mul (hN 2 0)
  have d004 := (hN 0 2).mul (hN 1 0) |>.mul (hN 2 1)
  have d005 := (hN 0 2).mul (hN 1 1) |>.mul (hN 2 0)
  exact (((((d000.sub d001).sub d002).add d003).add d004).sub d005)

theorem M_det_differentiable : Differentiable ℝ (fun x : Vec => (M x).det) :=
  det_differentiable M M_entry_differentiable

theorem updated_entry_differentiable (i j k : Fin 3) :
    Differentiable ℝ (fun x : Vec => ((M x).updateCol k (rhs x)) i j) := by
  by_cases h : j=k
  · subst j
    simp only [Matrix.updateCol_self]
    exact rhs_entry_differentiable i
  · simp only [Matrix.updateCol_ne h]
    exact M_entry_differentiable i j

theorem cramer_entry_differentiable (i : Fin 3) :
    Differentiable ℝ (fun x : Vec => (M x).cramer (rhs x) i) := by
  simp_rw [Matrix.cramer_apply]
  exact det_differentiable _ (fun a b => updated_entry_differentiable a b i)

theorem solution_entry_differentiableAt_U (i : Fin 3) :
    DifferentiableAt ℝ (fun x : Vec => solution x i) U := by
  unfold solution
  simp only [Pi.smul_apply,smul_eq_mul]
  exact (M_det_differentiable.differentiableAt.inv M_U_det_ne).mul (cramer_entry_differentiable i).differentiableAt

theorem stationaryMap_differentiableAt_U :
    DifferentiableAt ℝ stationaryMap U := by
  apply differentiableAt_pi.mpr
  intro t
  unfold stationaryMap linComb
  simp only [Pi.add_apply]
  have d0 := (solution_entry_differentiableAt_U 0).mul_const (A t)
  have d1 := (solution_entry_differentiableAt_U 1).mul_const (B t)
  have d2 := (solution_entry_differentiableAt_U 2).mul_const (C t)
  exact (differentiableAt_const (U t) : DifferentiableAt ℝ (fun _ : Vec => U t) U).add ((d0.add d1).add d2)

theorem stationaryMap_local_stationary :
    ∀ᶠ x in nhds U, sum4 x=1 → ∀ t,
      rowAction (stationaryMap x) (transition F66 x) t = stationaryMap x t := by
  have hd := M_det_differentiable.continuous.continuousAt.eventually_ne M_U_det_ne
  filter_upwards [hd] with x hx hn t
  exact congrFun (stationaryMap_stationary x hx hn) t

theorem stationaryMap_local_normalization :
    ∀ᶠ x in nhds U, sum4 x=1 → ∑ t, stationaryMap x t=1 := by
  exact Eventually.of_forall (fun x _ => by rw [sum_univ4,sum4_stationaryMap])

theorem stationaryMap_attraction :
    ∃ r : ℝ, 0<r ∧ r≤1/8 ∧
      ∀ x : Vec, sum4 x=1 → sqNorm (x-U)<r^2 →
      (∀ n : ℕ, sum4 (stationaryMap^[n] x)=1 ∧
        (∀ t, 0<(stationaryMap^[n] x) t) ∧
        sqNorm (stationaryMap^[n] x-U) ≤ ((98/100:ℝ)^2)^n*sqNorm (x-U)) ∧
      Tendsto (fun n : ℕ => stationaryMap^[n] x) atTop (nhds U) :=
  local_attracting_ball stationaryMap _ stationaryMap_U stationaryMap_differentiableAt_U.hasFDerivAt
    stationaryMap_local_stationary stationaryMap_local_normalization

theorem normalized_repr (y : Vec) (hy : sum4 y=1) :
    y=U+linComb (fun i => coeff i (y-U)) := by
  have hz : sum4 (y-U)=0 := by rw [sum4_sub,hy,sum4_U,sub_self]
  rw [reconstruct_zero (y-U) hz]
  abel

theorem normalized_stationary_unique (x y : Vec) (hx : (M x).det≠0)
    (hy : sum4 y=1) (hstat : rowAction y (transition F66 x)=y) :
    y=stationaryMap x := by
  let z : Coords := fun i => coeff i (y-U)
  have hr : residual (transition F66 x) y = 0 := by unfold residual; rw [hstat,sub_self]
  have he : y=U+linComb z := normalized_repr y hy
  have hm : (M x).mulVec z = rhs x := by
    funext i
    have hz : coeff i (residual (transition F66 x) (U+linComb z))=0 := by
      rw [← he,hr,← sub_self U,coeff_sub,sub_self]
    rw [residual_coeff] at hz
    exact sub_eq_zero.mp hz
  have hm' := hm.trans (solution_eq x hx).symm
  have hinv : (M x)⁻¹ * M x = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hx)
  have h := congrArg (fun v => (M x)⁻¹.mulVec v) hm'
  change (M x)⁻¹ *ᵥ (M x *ᵥ z) = (M x)⁻¹ *ᵥ (M x *ᵥ solution x) at h
  rw [Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,hinv,Matrix.one_mulVec,Matrix.one_mulVec] at h
  rw [he,h]
  rfl

theorem actual_unique_attracting_ball :
    ∃ r : ℝ, 0<r ∧ r≤1/8 ∧
      (∀ x : Vec, sum4 x=1 → sqNorm (x-U)<r^2 →
        (∀ t, 0<x t) ∧
        (∀ t, 0<stationaryMap x t) ∧
        sum4 (stationaryMap x)=1 ∧
        rowAction (stationaryMap x) (transition F66 x)=stationaryMap x ∧
        (∀ y : Vec, sum4 y=1 → rowAction y (transition F66 x)=y → y=stationaryMap x)) ∧
      ∀ x : Vec, sum4 x=1 → sqNorm (x-U)<r^2 →
      (∀ n : ℕ, sum4 (stationaryMap^[n] x)=1 ∧
        (∀ t, 0<(stationaryMap^[n] x) t) ∧
        sqNorm (stationaryMap^[n] x-U) ≤ ((98/100:ℝ)^2)^n*sqNorm (x-U) ∧
        rowAction (stationaryMap (stationaryMap^[n] x))
          (transition F66 (stationaryMap^[n] x)) = stationaryMap (stationaryMap^[n] x) ∧
        (∀ y : Vec, sum4 y=1 →
          rowAction y (transition F66 (stationaryMap^[n] x))=y → y=stationaryMap (stationaryMap^[n] x))) ∧
      Tendsto (fun n : ℕ => stationaryMap^[n] x) atTop (nhds U) := by
  obtain ⟨r0,hr0,hr0',hball⟩ := stationaryMap_attraction
  have hdet := M_det_differentiable.continuous.continuousAt.eventually_ne M_U_det_ne
  obtain ⟨ε,hε,hεprop⟩ := Metric.eventually_nhds_iff.mp hdet
  let r := min r0 ε
  have hr : 0<r := lt_min hr0 hε
  have hr0le : r≤r0 := min_le_left _ _
  have hεle : r≤ε := min_le_right _ _
  have hr' : r≤1/8 := hr0le.trans hr0'
  have hsmall : ∀ x : Vec, sqNorm (x-U)<r^2 → sqNorm (x-U)<r0^2 := by
    intro x hx
    have hh : r^2≤r0^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hr0le) (show 0≤r+r0 by linarith)]
    exact hx.trans_le hh
  have hdetball : ∀ x : Vec, sqNorm (x-U)<r^2 → (M x).det≠0 := by
    intro x hx
    have hnorm := norm_sq_le_sqNorm (x-U)
    have hn : ‖x-U‖<r := by nlinarith [norm_nonneg (x-U)]
    apply hεprop
    rw [dist_eq_norm]
    exact hn.trans_le hεle
  refine ⟨r,hr,hr',?_,?_⟩
  · intro x hx hxs
    have hb := (hball x hx (hsmall x hxs)).1 1
    have hd := hdetball x hxs
    exact ⟨positive_of_small_sqNorm x r hr hr' hxs,by simpa using hb.2.1,
      sum4_stationaryMap x,stationaryMap_stationary x hd hx,
      fun y hy hs => normalized_stationary_unique x y hd hy hs⟩
  · intro x hx hxs
    obtain ⟨hb,hl⟩ := hball x hx (hsmall x hxs)
    refine ⟨?_,hl⟩
    intro n
    obtain ⟨hn,hpos,hbound⟩ := hb n
    have hq : ((98/100:ℝ)^2)^n≤1 := pow_le_one₀ (by norm_num) (by norm_num)
    have hh : sqNorm (stationaryMap^[n] x-U)≤sqNorm (x-U) :=
      hbound.trans (mul_le_of_le_one_left (sqNorm_nonneg _) hq)
    have hd := hdetball (stationaryMap^[n] x) (hh.trans_lt hxs)
    exact ⟨hn,hpos,hbound,stationaryMap_stationary _ hd hn,
      fun y hy hs => normalized_stationary_unique _ y hd hy hs⟩

end
end AldousStationary

#print axioms AldousStationary.coeff0
#print axioms AldousStationary.coeff1
#print axioms AldousStationary.coeff2
#print axioms AldousStationary.basis0
#print axioms AldousStationary.basis1
#print axioms AldousStationary.basis2
#print axioms AldousStationary.coeff_sub
#print axioms AldousStationary.coeff_add
#print axioms AldousStationary.coeff_smul
#print axioms AldousStationary.coeff_basis
#print axioms AldousStationary.coeff_U
#print axioms AldousStationary.coeff_linComb
#print axioms AldousStationary.sum4_linComb
#print axioms AldousStationary.sum4_add
#print axioms AldousStationary.sum4_sub
#print axioms AldousStationary.reconstruct_zero
#print axioms AldousStationary.rowAction_add
#print axioms AldousStationary.rowAction_smul
#print axioms AldousStationary.rowAction_sum
#print axioms AldousStationary.residual_add
#print axioms AldousStationary.residual_smul
#print axioms AldousStationary.solution_eq
#print axioms AldousStationary.sum4_stationaryMap
#print axioms AldousStationary.residual_coeff
#print axioms AldousStationary.stationaryMap_stationary
#print axioms AldousStationary.coeff_uniform_transition
#print axioms AldousStationary.M_U
#print axioms AldousStationary.M_U_det_ne
#print axioms AldousStationary.rhs_U
#print axioms AldousStationary.stationaryMap_U
#print axioms AldousStationary.F66_differentiable
#print axioms AldousStationary.pref_differentiable
#print axioms AldousStationary.transition_differentiable
#print axioms AldousStationary.rowAction_differentiable
#print axioms AldousStationary.residual_differentiable
#print axioms AldousStationary.coeff_residual_differentiable
#print axioms AldousStationary.M_entry_differentiable
#print axioms AldousStationary.rhs_entry_differentiable
#print axioms AldousStationary.det_differentiable
#print axioms AldousStationary.M_det_differentiable
#print axioms AldousStationary.updated_entry_differentiable
#print axioms AldousStationary.cramer_entry_differentiable
#print axioms AldousStationary.solution_entry_differentiableAt_U
#print axioms AldousStationary.stationaryMap_differentiableAt_U
#print axioms AldousStationary.stationaryMap_local_stationary
#print axioms AldousStationary.stationaryMap_local_normalization
#print axioms AldousStationary.stationaryMap_attraction
#print axioms AldousStationary.normalized_repr
#print axioms AldousStationary.normalized_stationary_unique
#print axioms AldousStationary.actual_unique_attracting_ball
