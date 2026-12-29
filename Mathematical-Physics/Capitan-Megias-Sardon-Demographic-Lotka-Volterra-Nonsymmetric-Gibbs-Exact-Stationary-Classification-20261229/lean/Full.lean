import Mathlib.Tactic
open Finset
namespace LVCurrent
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def lin (a x : ι → ℝ) : ℝ := ∑ i, a i*x i
def applyB (B : ι → ι → ℝ) (x : ι → ℝ) : ι → ℝ := fun i => ∑ j, B i j*x j
def weightedQ (w : ι → ℝ) (B : ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, w i*B i j*x i*x j
def skew (w : ι → ℝ) (B : ι → ι → ℝ) : Prop :=
  ∀ i j, w i*B i j = -(w j*B j i)
def alphaB (α : ι → ℝ) (B : ι → ι → ℝ) (j : ι) : ℝ :=
  ∑ i, α i*B i j

omit [Fintype ι] [DecidableEq ι] in
theorem skew_diag (w : ι → ℝ) (B : ι → ι → ℝ) (hw : ∀ i, 0<w i)
    (h : skew w B) : ∀ i, B i i=0 := by
  intro i
  have hh := h i i
  have h0 : w i*B i i=0 := by linarith
  exact (mul_eq_zero.mp h0).resolve_left (ne_of_gt (hw i))

omit [DecidableEq ι] in
theorem skew_quadratic (w : ι → ℝ) (B : ι → ι → ℝ)
    (h : skew w B) (x : ι → ℝ) : weightedQ w B x=0 := by
  unfold weightedQ
  have he : (∑ i, ∑ j, w i*B i j*x i*x j) =
      -(∑ i, ∑ j, w i*B i j*x i*x j) := by
    calc
      _ = ∑ i, ∑ j, w j*B j i*x j*x i := Finset.sum_comm
      _ = _ := by
        simp only [← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro i _
        apply Finset.sum_congr rfl
        intro j _
        linear_combination x i*x j * h j i
  linarith

omit [DecidableEq ι] in
theorem alpha_transfer (α : ι → ℝ) (B : ι → ι → ℝ) (x : ι → ℝ) :
    lin α (applyB B x) = lin (alphaB α B) x := by
  simp only [lin,applyB,alphaB,Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

def residual (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ) (β c : ℝ) (x : ι → ℝ) : ℝ :=
  lin α u + lin α (applyB B x) + (∑ i, x i*B i i) -
    (β+c*lin w x)*(lin w (fun i => x i*u i)+weightedQ w B x)

omit [DecidableEq ι] in
theorem radial_cancel (α w : ι → ℝ) (B : ι → ι → ℝ) (β c : ℝ)
    (hw : ∀ i,0<w i) (hs : skew w B) (ha : ∀ j, alphaB α B j=0)
    (x : ι → ℝ) : residual α w B 0 β c x=0 := by
  unfold residual
  rw [alpha_transfer,skew_quadratic w B hs]
  simp [lin,ha,skew_diag w B hw hs]

omit [DecidableEq ι] in
theorem gamma_linear (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ) (β : ℝ)
    (hβ : β≠0) (hw : ∀ i,0<w i) (hs : skew w B)
    (h : ∀ j, alphaB α B j=β*w j*u j) :
    lin α u=0 := by
  let m := fun i => α i/(β*w i)
  have hm : ∀ i, β*w i*m i=α i := by
    intro i
    dsimp [m]
    field_simp [hβ,(hw i).ne']
  have q := skew_quadratic w B hs m
  have h1 : lin (alphaB α B) m=lin α u := by
    unfold lin
    apply Finset.sum_congr rfl
    intro i _
    rw [h i, ← hm i]
    ring
  have h2 : lin α (applyB B m)=β*weightedQ w B m := by
    unfold lin applyB weightedQ
    simp_rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [← hm i]
    ring
  rw [← h1, ← alpha_transfer,h2,q,mul_zero]

omit [DecidableEq ι] in
theorem gamma_cancel (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ) (β : ℝ)
    (hβ : β≠0) (hw : ∀ i,0<w i) (hs : skew w B)
    (h : ∀ j, alphaB α B j=β*w j*u j) (x : ι → ℝ) :
    residual α w B u β 0 x=0 := by
  unfold residual
  rw [gamma_linear α w B u β hβ hw hs h,alpha_transfer,skew_quadratic w B hs]
  simp only [zero_mul,add_zero,zero_add,lin,h,skew_diag w B hw hs,mul_zero,Finset.sum_const_zero,
    Finset.mul_sum]
  apply sub_eq_zero.mpr
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem quadratic_basis (w : ι → ℝ) (B : ι → ι → ℝ) (i : ι) :
    weightedQ w B (Pi.single i 1) = w i*B i i := by
  simp [weightedQ,Pi.single_apply,mul_ite,Finset.sum_ite_eq']

theorem quadratic_pair (w : ι → ℝ) (B : ι → ι → ℝ) (i j : ι) :
    weightedQ w B (Pi.single i 1+Pi.single j 1) =
      w i*B i i+w i*B i j+w j*B j i+w j*B j j := by
  simp only [weightedQ,Pi.add_apply,mul_add,add_mul,Finset.sum_add_distrib]
  simp [Pi.single_apply,mul_ite,Finset.sum_ite_eq']
  ring

theorem quadratic_skew (w : ι → ℝ) (B : ι → ι → ℝ) (h : ∀ x, weightedQ w B x=0) : skew w B := by
  intro i j
  have hi := h (Pi.single i 1)
  rw [quadratic_basis] at hi
  by_cases hij : i=j
  · subst j
    linarith
  · have hj := h (Pi.single j 1)
    rw [quadratic_basis] at hj
    have hp := h (Pi.single i 1+Pi.single j 1)
    rw [quadratic_pair w B i j] at hp
    linarith

omit [DecidableEq ι] in
theorem lin_scale (a x : ι → ℝ) (t : ℝ) :
    lin a (fun i => t*x i)=t*lin a x := by
  unfold lin
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun i _ => by ring)

omit [DecidableEq ι] in
theorem q_scale (w : ι → ℝ) (B : ι → ι → ℝ) (x : ι → ℝ) (t : ℝ) :
    weightedQ w B (fun i => t*x i)=t^2*weightedQ w B x := by
  unfold weightedQ
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

omit [DecidableEq ι] in
theorem polynomial_coefficients (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ)
    (β c : ℝ) (x : ι → ℝ) (h : ∀ y, residual α w B u β c y=0) :
    c*lin w x*weightedQ w B x=0 ∧
    β*weightedQ w B x+c*lin w x*lin w (fun i => x i*u i)=0 ∧
    lin (alphaB α B) x + (∑ i, x i*B i i) - β*lin w (fun i => x i*u i)=0 ∧
    lin α u=0 := by
  have he (t : ℝ) : residual α w B u β c (fun i => t*x i) =
      lin α u + t*(lin (alphaB α B) x + (∑ i,x i*B i i) - β*lin w (fun i => x i*u i)) -
      t^2*(β*weightedQ w B x+c*lin w x*lin w (fun i => x i*u i)) -
      t^3*(c*lin w x*weightedQ w B x) := by
    unfold residual
    rw [alpha_transfer,lin_scale,lin_scale,q_scale]
    have heq : lin w (fun i => t*x i*u i) = t*lin w (fun i => x i*u i) := by
      simp_rw [mul_assoc]
      exact lin_scale _ _ _
    rw [heq]
    have heq' : (∑ i, t*x i*B i i) = t*(∑ i,x i*B i i) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    rw [heq']
    ring
  have h0 := (he 0).symm.trans (h _)
  have h1 := (he 1).symm.trans (h _)
  have h2 := (he 2).symm.trans (h _)
  have hm := (he (-1)).symm.trans (h _)
  norm_num at h0 h1 h2 hm
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem lin_basis (a : ι → ℝ) (i : ι) : lin a (Pi.single i 1)=a i := by
  simp [lin,Pi.single_apply,mul_ite,Finset.sum_ite_eq']

theorem lin_pair (a : ι → ℝ) (i j : ι) :
    lin a (Pi.single i 1+Pi.single j 1)=a i+a j := by
  simp [lin,Pi.add_apply,mul_add,Finset.sum_add_distrib,Pi.single_apply,mul_ite,Finset.sum_ite_eq']

theorem weighted_lin_basis (a u : ι → ℝ) (i : ι) :
    lin a (fun j => (Pi.single i (1:ℝ) : ι → ℝ) j*u j)=a i*u i := by
  simp [lin,Pi.single_apply,ite_mul,mul_ite,Finset.sum_ite_eq']

theorem diagonal_basis (B : ι → ι → ℝ) (i : ι) :
    (∑ j, (Pi.single i (1:ℝ) : ι → ℝ) j*B j j)=B i i := by
  simp [Pi.single_apply,ite_mul,Finset.sum_ite_eq']

theorem radial_iff (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ)
    (β c : ℝ) (hc : 0<c) (hw : ∀ i,0<w i) :
    (∀ x, residual α w B u β c x=0) ↔
      skew w B ∧ (∀ i,u i=0) ∧ (∀ i,alphaB α B i=0) := by
  constructor
  · intro h
    have hb : ∀ i, w i*B i i=0 := by
      intro i
      have hi := (polynomial_coefficients α w B u β c (Pi.single i 1) h).1
      rw [lin_basis,quadratic_basis] at hi
      exact (mul_eq_zero.mp hi).resolve_left (mul_ne_zero hc.ne' (hw i).ne')
    have hs : skew w B := by
      intro i j
      have hp := (polynomial_coefficients α w B u β c (Pi.single i 1+Pi.single j 1) h).1
      rw [lin_pair,quadratic_pair,hb i,hb j] at hp
      have hzero := (mul_eq_zero.mp hp).resolve_left
        (mul_ne_zero hc.ne' (by have h1 := hw i; have h2 := hw j; linarith))
      linarith
    have hu : ∀ i,u i=0 := by
      intro i
      have h2 := (polynomial_coefficients α w B u β c (Pi.single i 1) h).2.1
      rw [skew_quadratic w B hs,mul_zero,zero_add,lin_basis,weighted_lin_basis] at h2
      exact (mul_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left
        (mul_ne_zero hc.ne' (hw i).ne'))).resolve_left (hw i).ne'
    refine ⟨hs,hu,?_⟩
    intro i
    have h3 := (polynomial_coefficients α w B u β c (Pi.single i 1) h).2.2.1
    rw [lin_basis,weighted_lin_basis,diagonal_basis,hu i,skew_diag w B hw hs i] at h3
    simpa using h3
  · rintro ⟨hs,hu,ha⟩ x
    have he : u=0 := funext hu
    rw [he]
    exact radial_cancel α w B β c hw hs ha x

theorem gamma_iff (α w : ι → ℝ) (B : ι → ι → ℝ) (u : ι → ℝ)
    (β : ℝ) (hβ : 0<β) (hw : ∀ i,0<w i) :
    (∀ x, residual α w B u β 0 x=0) ↔
      skew w B ∧ (∀ i,alphaB α B i=β*w i*u i) := by
  constructor
  · intro h
    have hs : skew w B := quadratic_skew w B (fun x => by
      have h2 := (polynomial_coefficients α w B u β 0 x h).2.1
      simp only [zero_mul,add_zero] at h2
      exact (mul_eq_zero.mp h2).resolve_left hβ.ne')
    refine ⟨hs,?_⟩
    intro i
    have h3 := (polynomial_coefficients α w B u β 0 (Pi.single i 1) h).2.2.1
    rw [lin_basis,weighted_lin_basis,diagonal_basis,skew_diag w B hw hs i] at h3
    linarith
  · rintro ⟨hs,ha⟩ x
    exact gamma_cancel α w B u β hβ.ne' hw hs ha x

def drift (α w T u x : ι → ℝ) (B : ι → ι → ℝ) (β c : ℝ) (i : ι) : ℝ :=
    T i*α i-T i*w i*x i*(β+c*lin w x)+x i*(u i+applyB B x i)

omit [DecidableEq ι] in
theorem radial_drift_identity (α w T u x : ι → ℝ) (B : ι → ι → ℝ) (β c : ℝ)
    (hs : skew w B) :
    lin w (drift α w T u x B β c) =
      lin w (fun i => T i*α i) -
        (β+c*lin w x)*(∑ i,T i*w i^2*x i) +
        lin w (fun i => x i*u i) := by
  unfold drift lin
  have he : ∀ i, w i*(T i*α i-T i*w i*x i*(β+c*∑ j,w j*x j)+x i*(u i+applyB B x i)) =
      w i*(T i*α i) - (β+c*∑ j,w j*x j)*(T i*w i^2*x i) + w i*(x i*u i) +
      (∑ j,w i*B i j*x i*x j) := by
    intro i
    unfold applyB
    have hsum : w i*x i*(∑ j,B i j*x j)=(∑ j,w i*B i j*x i*x j) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun j _ => by ring)
    linear_combination hsum
  simp_rw [he,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum]
  have h := skew_quadratic w B hs x
  unfold weightedQ at h
  rw [h,add_zero]

omit [DecidableEq ι] in
theorem radial_drift_upper (α w T u x : ι → ℝ) (B : ι → ι → ℝ) (β c U : ℝ)
    (hs : skew w B) (hw : ∀ i,0≤w i) (hx : ∀ i,0≤x i)
    (hT : ∀ i,0≤T i) (hβ : 0≤β) (hc : 0≤c) (hu : ∀ i,u i≤U) :
    lin w (drift α w T u x B β c) ≤ lin w (fun i => T i*α i)+U*lin w x := by
  rw [radial_drift_identity α w T u x B β c hs]
  have h1 : 0≤lin w x := Finset.sum_nonneg (fun i _ => mul_nonneg (hw i) (hx i))
  have h2 : 0≤(β+c*lin w x)*(∑ i,T i*w i^2*x i) :=
    mul_nonneg (add_nonneg hβ (mul_nonneg hc h1)) (Finset.sum_nonneg (fun i _ => mul_nonneg (mul_nonneg (hT i) (sq_nonneg (w i))) (hx i)))
  have h3 : lin w (fun i => x i*u i)≤U*lin w x := by
    unfold lin
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_assoc,mul_comm U]
    exact mul_le_mul_of_nonneg_left (hu i) (mul_nonneg (hw i) (hx i))
  linarith

end LVCurrent
#print axioms LVCurrent.skew_diag
#print axioms LVCurrent.skew_quadratic
#print axioms LVCurrent.alpha_transfer
#print axioms LVCurrent.radial_cancel
#print axioms LVCurrent.gamma_linear
#print axioms LVCurrent.gamma_cancel
#print axioms LVCurrent.quadratic_basis
#print axioms LVCurrent.quadratic_pair
#print axioms LVCurrent.quadratic_skew
#print axioms LVCurrent.lin_scale
#print axioms LVCurrent.q_scale
#print axioms LVCurrent.polynomial_coefficients
#print axioms LVCurrent.lin_basis
#print axioms LVCurrent.lin_pair
#print axioms LVCurrent.weighted_lin_basis
#print axioms LVCurrent.diagonal_basis
#print axioms LVCurrent.radial_iff
#print axioms LVCurrent.gamma_iff
#print axioms LVCurrent.radial_drift_identity
#print axioms LVCurrent.radial_drift_upper
