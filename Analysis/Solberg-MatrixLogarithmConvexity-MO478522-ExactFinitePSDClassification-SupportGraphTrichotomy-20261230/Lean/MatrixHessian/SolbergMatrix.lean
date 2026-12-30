import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Fintype.EquivFin

namespace SolbergMatrix
open Matrix Finset
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def Symm (M : Matrix ι ι ℝ) : Prop := ∀ i j, M i j=M j i
def Q (M : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ := x ⬝ᵥ (M *ᵥ x)
def PSD (M : Matrix ι ι ℝ) : Prop := Symm M ∧ ∀ x, 0≤Q M x
def PD (M : Matrix ι ι ℝ) : Prop := Symm M ∧ ∀ x, x≠0 → 0<Q M x

omit [DecidableEq ι] in
theorem bilinear_symm (M : Matrix ι ι ℝ) (hM : Symm M) (x y : ι → ℝ) :
    x ⬝ᵥ (M *ᵥ y) = y ⬝ᵥ (M *ᵥ x) := by
  unfold Matrix.mulVec dotProduct
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [hM j i]
  ring

omit [DecidableEq ι] in
theorem Q_add_smul (M : Matrix ι ι ℝ) (hM : Symm M) (x y : ι → ℝ) (t : ℝ) :
    Q M (x+t • y) = Q M x + 2*t*(x ⬝ᵥ (M *ᵥ y)) + t^2*Q M y := by
  unfold Q
  rw [mulVec_add,mulVec_smul,add_dotProduct,dotProduct_add,dotProduct_add,
      smul_dotProduct,smul_dotProduct,dotProduct_smul,dotProduct_smul,
      bilinear_symm M hM y x]
  simp only [smul_eq_mul]
  ring

theorem PSD_zero_kernel (M : Matrix ι ι ℝ) (hM : PSD M) (u : ι → ℝ) (hu : Q M u=0) :
    M *ᵥ u=0 := by
  have h : ∀ v : ι → ℝ, v ⬝ᵥ (M *ᵥ u)=0 := by
    intro v
    by_contra hn
    let d := v ⬝ᵥ (M *ᵥ u)
    let t := -(Q M v+1)/(2*d)
    have hd : d≠0 := hn
    have hneg := hM.2 (v+t • u)
    rw [Q_add_smul M hM.1,hu,mul_zero,add_zero] at hneg
    have he : 2*t*d = -(Q M v+1) := by
      dsimp [t]
      field_simp
    change 0 ≤ Q M v+2*t*d at hneg
    rw [he] at hneg
    linarith
  funext i
  have hh := h (Pi.single i 1)
  simpa [single_dotProduct] using hh

def Mform (B : Matrix ι ι ℝ) (y x : ι → ℝ) : Matrix ι ι ℝ :=
  diagonal y * B + B * diagonal y - diagonal x

def Column (C B : Matrix ι ι ℝ) (k : ι) : Matrix ι ι ℝ :=
  Mform B (fun i => C i k) (Pi.single k 1)

theorem Mform_entry (B : Matrix ι ι ℝ) (y x : ι → ℝ) (i j : ι) :
    Mform B y x i j = y i*B i j+B i j*y j-(if i=j then x i else 0) := by
  simp [Mform,Matrix.diagonal_apply]

theorem Mform_symm (B : Matrix ι ι ℝ) (hB : Symm B) (y x : ι → ℝ) :
    Symm (Mform B y x) := by
  intro i j
  rw [Mform_entry,Mform_entry,hB j i]
  by_cases h : i=j
  · subst j; rfl
  · simp [h,Ne.symm h]; ring

theorem Q_Mform (B : Matrix ι ι ℝ) (hB : Symm B) (y x u : ι → ℝ) :
    Q (Mform B y x) u =
      2*(u ⬝ᵥ (B *ᵥ (fun i => y i*u i))) - ∑ i, x i*(u i)^2 := by
  unfold Q Mform
  rw [sub_mulVec,add_mulVec,dotProduct_sub,dotProduct_add]
  rw [← mulVec_mulVec,← mulVec_mulVec]
  have hd (z v : ι → ℝ) : diagonal z *ᵥ v = fun i => z i*v i := funext (mulVec_diagonal z v)
  simp_rw [hd]
  rw [show (u ⬝ᵥ fun i => y i*(B *ᵥ u) i) =
    ((fun i => y i*u i) ⬝ᵥ (B *ᵥ u)) by
      unfold dotProduct; apply Finset.sum_congr rfl; intro i hi; ring]
  rw [bilinear_symm B hB]
  unfold dotProduct
  congr 1
  · ring
  · apply Finset.sum_congr rfl
    intro i hi
    ring

theorem Mform_column_sum (C B : Matrix ι ι ℝ) (x : ι → ℝ) :
    Mform B (C *ᵥ x) x = ∑ k, x k • Column C B k := by
  ext i j
  simp only [Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul,Column,Mform_entry,mulVec, dotProduct]
  simp only [mul_add,mul_sub]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib]
  have h1 : ∑ k, x k*(C i k*B i j) = (∑ k, C i k*x k)*B i j := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl; intro k hk; ring
  have h2 : ∑ k, x k*(B i j*C j k) = B i j*(∑ k, C j k*x k) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro k hk; ring
  rw [h1,h2]
  by_cases h : i=j
  · subst j
    simp only [if_true,sub_right_inj]
    rw [Finset.sum_eq_single i]
    · simp
    · intro k hk hn; simp [Ne.symm hn]
    · simp
  · simp [h]

theorem Q_column_sum (C B : Matrix ι ι ℝ) (x u : ι → ℝ) :
    Q (Mform B (C *ᵥ x) x) u = ∑ k, x k * Q (Column C B k) u := by
  rw [Mform_column_sum]
  unfold Q
  rw [sum_mulVec]
  rw [dotProduct_sum]
  apply Finset.sum_congr rfl
  intro k hk
  rw [smul_mulVec,dotProduct_smul]
  rfl

theorem finite_column_test (C B : Matrix ι ι ℝ) (hB : Symm B) :
    (∀ x : ι → ℝ, (∀ i, 0<x i) → ∀ u, 0≤Q (Mform B (C *ᵥ x) x) u) ↔
      ∀ k, PSD (Column C B k) := by
  constructor
  · intro h k
    refine ⟨Mform_symm B hB _ _,?_⟩
    intro u
    by_contra hn
    have hk : Q (Column C B k) u <0 := lt_of_not_ge hn
    let a := ∑ j, Q (Column C B j) u
    let t := (|a|+1)/(-Q (Column C B k) u)
    have ht : 0<t := div_pos (by linarith [abs_nonneg a]) (by linarith)
    let x : ι → ℝ := fun j => 1+ if j=k then t else 0
    have hx : ∀ i, 0<x i := by
      intro i
      by_cases he : i=k
      · simp [x,he]; linarith
      · simp [x,he]
    have hh := h x hx u
    rw [Q_column_sum] at hh
    have he : (∑ j, x j*Q (Column C B j) u) = a+t*Q (Column C B k) u := by
      simp only [x,add_mul,one_mul,Finset.sum_add_distrib,a]
      congr 1
      rw [Finset.sum_eq_single k]
      · simp
      · intro j hj hne; simp [hne]
      · simp
    rw [he] at hh
    have he' : t*Q (Column C B k) u = -(|a|+1) := by
      dsimp [t]
      field_simp [ne_of_lt hk]
    rw [he'] at hh
    linarith [le_abs_self a]
  · intro h x hx u
    rw [Q_column_sum]
    exact Finset.sum_nonneg (fun k hk => mul_nonneg (hx k).le ((h k).2 u))

noncomputable def HQuad (C : Matrix ι ι ℝ) (x w : ι → ℝ) : ℝ :=
  2*(w ⬝ᵥ (fun i => (C *ᵥ w) i/(C *ᵥ x) i)) - ∑ i, x i*((C *ᵥ w) i/(C *ᵥ x) i)^2

theorem congruence (C B : Matrix ι ι ℝ) (hB : Symm B) (hCB : C*B=1)
    (x u : ι → ℝ) (hy : ∀ i, (C *ᵥ x) i≠0) :
    HQuad C x (B *ᵥ (fun i => (C *ᵥ x) i*u i)) = Q (Mform B (C *ᵥ x) x) u := by
  unfold HQuad
  rw [mulVec_mulVec,hCB,one_mulVec]
  have hr : (fun i => ((C *ᵥ x) i*u i)/(C *ᵥ x) i) = u := by
    funext i
    field_simp [hy i]
  rw [hr,Q_Mform B hB,dotProduct_comm (B *ᵥ (fun i => (C *ᵥ x) i*u i)) u]
  simp_rw [show ∀ i, (C *ᵥ x) i*u i/(C *ᵥ x) i=u i from congrFun hr]

theorem congruence_surjective (C B : Matrix ι ι ℝ) (hBC : B*C=1)
    (x w : ι → ℝ) (hy : ∀ i, (C *ᵥ x) i≠0) :
    ∃ u : ι → ℝ, B *ᵥ (fun i => (C *ᵥ x) i*u i) = w := by
  refine ⟨fun i => (C *ᵥ w) i/(C *ᵥ x) i,?_⟩
  have he : (fun i => (C *ᵥ x) i*((C *ᵥ w) i/(C *ᵥ x) i)) = C *ᵥ w := by
    funext i
    field_simp [hy i]
  rw [he,mulVec_mulVec,hBC,one_mulVec]

omit [DecidableEq ι] in
theorem positive_y (C : Matrix ι ι ℝ) (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (x : ι → ℝ) (hx : ∀ i, 0<x i) (i : ι) : 0<(C *ᵥ x) i := by
  unfold mulVec dotProduct
  have hh : C i i*x i ≤ ∑ j, C i j*x j :=
    Finset.single_le_sum (fun j _ => mul_nonneg (hC i j) (hx j).le) (Finset.mem_univ i)
  exact (mul_pos (hd i) (hx i)).trans_le hh

theorem hessian_test_iff (C B : Matrix ι ι ℝ) (hB : Symm B)
    (hCB : C*B=1) (hBC : B*C=1) (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i) :
    (∀ x : ι → ℝ, (∀ i, 0<x i) → ∀ w, 0≤HQuad C x w) ↔
      ∀ k, PSD (Column C B k) := by
  rw [← finite_column_test C B hB]
  constructor
  · intro h x hx u
    rw [← congruence C B hB hCB x u (fun i => (positive_y C hC hd x hx i).ne')]
    exact h x hx _
  · intro h x hx w
    have hy := fun i => (positive_y C hC hd x hx i).ne'
    obtain ⟨u,hu⟩ := congruence_surjective C B hBC x w hy
    rw [← hu,congruence C B hB hCB x u hy]
    exact h x hx u

theorem Mform_mulVec (B : Matrix ι ι ℝ) (y x u : ι → ℝ) (i : ι) :
    (Mform B y x *ᵥ u) i =
      y i*(B *ᵥ u) i+(B *ᵥ (fun j => y j*u j)) i-x i*u i := by
  unfold Mform
  rw [sub_mulVec,add_mulVec]
  rw [← mulVec_mulVec,← mulVec_mulVec]
  have he (z v : ι → ℝ) : diagonal z *ᵥ v = fun j => z j*v j := funext (mulVec_diagonal z v)
  simp_rw [he]
  rfl

theorem single_diag_kernel_coordinate (B : Matrix ι ι ℝ) (u : ι → ℝ) (i : ι) :
    (Mform B (Pi.single i 1) (B *ᵥ Pi.single i 1) *ᵥ u) i = (B *ᵥ u) i := by
  rw [Mform_mulVec]
  have he : (fun j => (Pi.single i (1:ℝ) : ι → ℝ) j*u j) = Pi.single i (u i) := by
    funext j
    by_cases h : j=i <;> simp [Pi.single_apply,h]
  rw [he,mulVec_single,mulVec_single_one]
  simp

theorem common_column_kernel (C B : Matrix ι ι ℝ) (hCB : C*B=1) (u : ι → ℝ)
    (h : ∀ k, Column C B k *ᵥ u=0) :
    B *ᵥ u=0 := by
  have hall : ∀ y : ι → ℝ, Mform B y (B *ᵥ y) *ᵥ u=0 := by
    intro y
    have he : C *ᵥ B *ᵥ y=y := by rw [mulVec_mulVec,hCB,one_mulVec]
    calc
      _ = Mform B (C *ᵥ B *ᵥ y) (B *ᵥ y) *ᵥ u := by rw [he]
      _ = 0 := by
        rw [Mform_column_sum,sum_mulVec]
        simp_rw [smul_mulVec,h]
        simp
  funext i
  have hh := congrFun (hall (Pi.single i 1)) i
  rw [single_diag_kernel_coordinate] at hh
  exact hh

theorem strict_transformed (C B : Matrix ι ι ℝ) (hB : Symm B) (hCB : C*B=1)
    (h : ∀ k, PSD (Column C B k)) (x : ι → ℝ) (hx : ∀ i, 0<x i) :
    PD (Mform B (C *ᵥ x) x) := by
  refine ⟨Mform_symm B hB _ _,?_⟩
  intro u hu
  by_contra hn
  have hsum : (∑ k, x k*Q (Column C B k) u)≤0 := by
    rw [← Q_column_sum]
    exact le_of_not_gt hn
  have hzero : ∀ k, Q (Column C B k) u=0 := by
    intro k
    have hnon := (h k).2 u
    by_contra hne
    have hpos : 0<Q (Column C B k) u := lt_of_le_of_ne hnon (Ne.symm hne)
    have hh : x k*Q (Column C B k) u ≤ ∑ j, x j*Q (Column C B j) u :=
      Finset.single_le_sum (fun j _ => mul_nonneg (hx j).le ((h j).2 u)) (mem_univ k)
    linarith [mul_pos (hx k) hpos]
  have hk := common_column_kernel C B hCB u (fun k => PSD_zero_kernel _ (h k) u (hzero k))
  apply hu
  calc
    u = C *ᵥ B *ᵥ u := by rw [mulVec_mulVec,hCB,one_mulVec]
    _ = 0 := by simp [hk]

theorem strict_hessian (C B : Matrix ι ι ℝ) (hB : Symm B)
    (hCB : C*B=1) (hBC : B*C=1) (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (h : ∀ k, PSD (Column C B k)) (x : ι → ℝ) (hx : ∀ i, 0<x i) (w : ι → ℝ) (hw : w≠0) :
    0<HQuad C x w := by
  have hy := fun i => (positive_y C hC hd x hx i).ne'
  obtain ⟨u,hu⟩ := congruence_surjective C B hBC x w hy
  have hnu : u≠0 := by
    intro he
    subst u
    apply hw
    have he : (fun i => (C *ᵥ x) i*(0 : ι → ℝ) i) = 0 := by funext i; simp
    rw [he,mulVec_zero] at hu
    exact hu.symm
  rw [← hu,congruence C B hB hCB x u hy]
  exact (strict_transformed C B hB hCB h x hx).2 u hnu

theorem PSD_zero_diag_col (M : Matrix ι ι ℝ) (hM : PSD M) (i : ι) (hi : M i i=0) :
    ∀ j, M j i=0 := by
  have hq : Q M (Pi.single i 1)=0 := by
    unfold Q
    rw [single_dotProduct,mulVec_single_one,one_mul]
    exact hi
  have hh := PSD_zero_kernel M hM _ hq
  intro j
  have h := congrFun hh j
  rw [mulVec_single_one] at h
  exact h

theorem block_zero_inverse (C B : Matrix ι ι ℝ) (hB : Symm B)
    (hd : ∀ i, 0<C i i) (h : ∀ k, PSD (Column C B k))
    (k i j : ι) (hi : C i k=0) (hj : 0<C j k) : B i j=0 := by
  have hik : i≠k := fun he => by subst i; linarith [hd k]
  have hz : Column C B k i i=0 := by
    unfold Column
    rw [Mform_entry]
    simp [hi,hik]
  have hh := PSD_zero_diag_col (Column C B k) (h k) i hz j
  have hij : j≠i := fun he => by subst j; linarith
  unfold Column at hh
  rw [Mform_entry] at hh
  simp [hi,hij] at hh
  have h0 : B j i=0 := hh.resolve_left hj.ne'
  rw [hB,h0]

noncomputable def proj (C : Matrix ι ι ℝ) (k : ι) : Matrix ι ι ℝ :=
  diagonal (fun i => if 0<C i k then 1 else 0)

theorem inverse_comm_proj (C B : Matrix ι ι ℝ) (hB : Symm B)
    (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i) (h : ∀ k, PSD (Column C B k)) (k : ι) :
    proj C k * B = B * proj C k := by
  ext i j
  simp only [proj,diagonal_mul,mul_diagonal]
  by_cases hi : 0<C i k <;> by_cases hj : 0<C j k
  · simp [hi,hj]
  · have hz : C j k=0 := le_antisymm (le_of_not_gt hj) (hC j k)
    have hB0 := block_zero_inverse C B hB hd h k j i hz hi
    simp [hi,hj,hB i j,hB0]
  · have hz : C i k=0 := le_antisymm (le_of_not_gt hi) (hC i k)
    have hB0 := block_zero_inverse C B hB hd h k i j hz hj
    simp [hi,hj,hB0]
  · simp [hi,hj]

theorem matrix_comm_proj (C B : Matrix ι ι ℝ) (hCB : C*B=1) (hBC : B*C=1)
    (hB : Symm B) (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (h : ∀ k, PSD (Column C B k)) (k : ι) :
    C * proj C k = proj C k * C := by
  calc
    _ = C * proj C k * (B*C) := by rw [hBC,mul_one]
    _ = C * (proj C k * B) * C := by simp [Matrix.mul_assoc]
    _ = C * (B * proj C k) * C := by rw [inverse_comm_proj C B hB hC hd h]
    _ = _ := by rw [← Matrix.mul_assoc C B (proj C k),hCB,one_mul]

theorem support_transitive (C B : Matrix ι ι ℝ) (hCB : C*B=1) (hBC : B*C=1)
    (hB : Symm B) (hC : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (h : ∀ k, PSD (Column C B k)) (i j k : ι) (hij : 0<C i j) (hjk : 0<C j k) :
    0<C i k := by
  by_contra hi
  have hh := congrArg (fun M : Matrix ι ι ℝ => M i j) (matrix_comm_proj C B hCB hBC hB hC hd h k)
  simp [proj,mul_diagonal,diagonal_mul,hi,hjk] at hh
  linarith

noncomputable def C3 : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i j => (![![1,1/100,3/5],![1/100,1,4/5],![3/5,4/5,1]] : Fin 3 → Fin 3 → ℝ) i j
noncomputable def x3 : Fin 3 → ℝ := ![1/3,1/3,1/3]
noncomputable def w3 : Fin 3 → ℝ := ![-7,-10,17]

theorem C3_symm : Symm C3 := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [C3]

theorem C3_entry (i j : Fin 3) : 0<C3 i j ∧ C3 i j≤1 := by
  fin_cases i <;> fin_cases j <;> norm_num [C3]

theorem C3_diag (i : Fin 3) : C3 i i=1 := by fin_cases i <;> norm_num [C3]

theorem C3_squares (w : Fin 3 → ℝ) :
    Q C3 w = (w 0+(1/100)*w 1+(3/5)*w 2)^2 +
      (9999/10000)*(w 1+(7940/9999)*w 2)^2 + (95/9999)*(w 2)^2 := by
  simp [Q,C3,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
  ring

theorem C3_PD : PD C3 := by
  refine ⟨C3_symm,?_⟩
  intro w hw
  rw [C3_squares]
  by_contra hn
  have hnon : (w 0+(1/100)*w 1+(3/5)*w 2)^2 ≥ 0 := sq_nonneg _
  have hnon' : 0 ≤ (9999/10000 : ℝ)*(w 1+(7940/9999)*w 2)^2 := mul_nonneg (by norm_num) (sq_nonneg _)
  have hnon'' : 0 ≤ (95/9999 : ℝ)*(w 2)^2 := mul_nonneg (by norm_num) (sq_nonneg _)
  have h2 : w 2=0 := by
    by_contra he
    have hh : 0<(95/9999 : ℝ)*(w 2)^2 := mul_pos (by norm_num) (sq_pos_of_ne_zero he)
    linarith
  have h1 : w 1=0 := by
    by_contra he
    have hh : 0<(9999/10000 : ℝ)*(w 1+(7940/9999)*w 2)^2 := by rw [h2,mul_zero,add_zero]; exact mul_pos (by norm_num) (sq_pos_of_ne_zero he)
    linarith
  have h0 : w 0=0 := by
    by_contra he
    have hh : 0<(w 0+(1/100)*w 1+(3/5)*w 2)^2 := by simp [h1,h2,sq_pos_of_ne_zero he]
    linarith
  apply hw
  funext i
  fin_cases i <;> assumption

theorem x3_positive (i : Fin 3) : 0<x3 i := by fin_cases i <;> norm_num [x3]
theorem x3_simplex : ∑ i, x3 i=1 := by norm_num [x3,Fin.sum_univ_succ]
theorem w3_tangent : ∑ i, w3 i=0 := by norm_num [w3,Fin.sum_univ_succ]

theorem C3_negative_hessian :
    HQuad C3 x3 w3 = -(24133463415/849197881 : ℝ) := by
  norm_num [HQuad,C3,x3,w3,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
theorem C3_counterexample :
    PD C3 ∧ (∀ i j, 0<C3 i j ∧ C3 i j≤1) ∧ (∀ i, C3 i i=1) ∧
      (∀ i, 0<x3 i) ∧ (∑ i, x3 i=1) ∧ (∑ i, w3 i=0) ∧ HQuad C3 x3 w3<0 := by
  exact ⟨C3_PD,C3_entry,C3_diag,x3_positive,x3_simplex,w3_tangent,by rw [C3_negative_hessian]; norm_num⟩

noncomputable def HMatrix (C : Matrix ι ι ℝ) (x : ι → ℝ) : Matrix ι ι ℝ :=
  let y := C *ᵥ x
  diagonal (fun i => 1/y i)*C + C*diagonal (fun i => 1/y i) -
    C*diagonal (fun i => x i/(y i)^2)*C

theorem HMatrix_mulVec (C : Matrix ι ι ℝ) (x w : ι → ℝ) :
    HMatrix C x *ᵥ w =
      (fun i => (C *ᵥ w) i/(C *ᵥ x) i) + C *ᵥ (fun i => w i/(C *ᵥ x) i) -
      C *ᵥ (fun i => x i/(C *ᵥ x) i^2*(C *ᵥ w) i) := by
  unfold HMatrix
  rw [sub_mulVec,add_mulVec]
  simp only [← mulVec_mulVec]
  have he (z v : ι → ℝ) : diagonal z *ᵥ v = fun j => z j*v j := funext (mulVec_diagonal z v)
  simp_rw [he,one_div,inv_mul_eq_div]

theorem HMatrix_Q (C : Matrix ι ι ℝ) (hC : Symm C) (x w : ι → ℝ) :
    Q (HMatrix C x) w = HQuad C x w := by
  unfold Q HQuad
  rw [HMatrix_mulVec,dotProduct_sub,dotProduct_add,
      bilinear_symm C hC w (fun i => w i/(C *ᵥ x) i),
      bilinear_symm C hC w (fun i => x i/(C *ᵥ x) i^2*(C *ᵥ w) i)]
  have h1 : ((fun i => w i/(C *ᵥ x) i) ⬝ᵥ (C *ᵥ w)) =
      w ⬝ᵥ (fun i => (C *ᵥ w) i/(C *ᵥ x) i) := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have h2 : ((fun i => x i/(C *ᵥ x) i^2*(C *ᵥ w) i) ⬝ᵥ (C *ᵥ w)) =
      ∑ i, x i*((C *ᵥ w) i/(C *ᵥ x) i)^2 := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [h1,h2]
  ring

omit [Fintype ι] [DecidableEq ι] in
theorem Symm_transpose (C : Matrix ι ι ℝ) (hC : Symm C) : Cᵀ=C := by
  ext i j
  exact hC j i
omit [Fintype ι] [DecidableEq ι] in
theorem transpose_Symm (C : Matrix ι ι ℝ) (hC : Cᵀ=C) : Symm C := by
  intro i j
  exact (congrArg (fun M : Matrix ι ι ℝ => M j i) hC)

theorem HMatrix_symm (C : Matrix ι ι ℝ) (hC : Symm C) (x : ι → ℝ) :
    Symm (HMatrix C x) := by
  apply transpose_Symm
  unfold HMatrix
  have hd (d : ι → ℝ) : (diagonal d)ᵀ=diagonal d := by
    apply Symm_transpose
    intro i j
    by_cases h : i=j
    · subst j; rfl
    · simp [h,Ne.symm h]
  simp only [transpose_sub,transpose_add,transpose_mul,hd,Symm_transpose C hC,Matrix.mul_assoc]
  rw [add_comm]

theorem HMatrix_x (C : Matrix ι ι ℝ) (x : ι → ℝ) (hy : ∀ i,(C *ᵥ x) i≠0) :
    HMatrix C x *ᵥ x = fun _ => 1 := by
  rw [HMatrix_mulVec]
  have h1 : (fun i => (C *ᵥ x) i/(C *ᵥ x) i) = (fun _ : ι => (1:ℝ)) := by
    funext i; field_simp [hy i]
  have h2 : (fun i => x i/(C *ᵥ x) i^2*(C *ᵥ x) i) = (fun i => x i/(C *ᵥ x) i) := by
    funext i; field_simp [hy i]
  rw [h1,h2,add_sub_cancel_right]

theorem simplex_tangent_iff (C : Matrix ι ι ℝ) (hC : Symm C) (x : ι → ℝ)
    (hy : ∀ i,(C *ᵥ x) i≠0) (hx : ∑ i,x i=1) :
    (∀ w : ι → ℝ, (∑ i,w i=0) → 0≤HQuad C x w) ↔
      ∀ w, 0≤HQuad C x w := by
  constructor
  · intro h w
    let s := ∑ i,w i
    let v := w-s • x
    have hv : ∑ i,v i=0 := by
      simp only [v,Pi.sub_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_sub_distrib,← Finset.mul_sum,hx,mul_one,s,sub_self]
    have hw : w=v+s • x := by dsimp [v]; abel
    have hq := Q_add_smul (HMatrix C x) (HMatrix_symm C hC x) v x s
    have hHx := HMatrix_x C x hy
    have hd : v ⬝ᵥ (HMatrix C x *ᵥ x)=0 := by
      rw [hHx]; simp [dotProduct,hv]
    have hq' : Q (HMatrix C x) x=1 := by
      unfold Q; rw [hHx]; simp [dotProduct,hx]
    rw [hd,mul_zero,add_zero,hq',mul_one] at hq
    rw [← HMatrix_Q C hC,hw,hq,HMatrix_Q C hC]
    exact add_nonneg (h v hv) (sq_nonneg s)
  · intro h w _
    exact h w

theorem kernel_invariant (C : Matrix ι ι ℝ) (hC : Symm C) (x : ι → ℝ)
    (_hy : ∀ i,(C *ᵥ x) i≠0) (hH : ∀ w, 0≤HQuad C x w) (v : ι → ℝ)
    (hv : C *ᵥ v=0) :
    C *ᵥ (fun i => v i/(C *ᵥ x) i)=0 := by
  have hPSD : PSD (HMatrix C x) := ⟨HMatrix_symm C hC x,fun w => by rw [HMatrix_Q C hC]; exact hH w⟩
  have hzero : Q (HMatrix C x) v=0 := by
    rw [HMatrix_Q C hC]
    unfold HQuad
    rw [hv]
    have he : (fun i => (0 : ι → ℝ) i/(C *ᵥ x) i)=0 := by funext i; simp
    rw [he]
    simp [dotProduct]
  have hh := PSD_zero_kernel _ hPSD v hzero
  rw [HMatrix_mulVec,hv] at hh
  have he : (fun i => (0 : ι → ℝ) i/(C *ᵥ x) i)=0 := by funext i; simp
  have he' : (fun i => x i/(C *ᵥ x) i^2*(0 : ι → ℝ) i)=0 := by funext i; simp
  rwa [he,he',mulVec_zero,zero_add,sub_zero] at hh

theorem kernel_polynomial_product (C : Matrix ι ι ℝ) (D : ι → ℝ)
    (hinv : ∀ v : ι → ℝ, C *ᵥ v=0 → C *ᵥ (fun i => D i*v i)=0)
    (S : Finset ι) (v : ι → ℝ) (hv : C *ᵥ v=0) :
    C *ᵥ (fun i => (∏ j ∈ S, (D i-D j))*v i)=0 := by
  induction S using Finset.induction_on with
  | empty => simpa using hv
  | @insert j S hj ih =>
    let w : ι → ℝ := fun i => (∏ j ∈ S, (D i-D j))*v i
    have he : (fun i => (∏ k ∈ insert j S, (D i-D k))*v i) =
        (fun i => D i*w i) - D j • w := by
      funext i
      simp [Finset.prod_insert hj,w,Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
      ring
    rw [he,mulVec_sub,mulVec_smul,hinv w ih,ih,smul_zero,sub_zero]

noncomputable def classProj (D : ι → ℝ) (k : ι) (v : ι → ℝ) : ι → ℝ :=
  fun i => if D i=D k then v i else 0

theorem kernel_class_projection (C : Matrix ι ι ℝ) (D : ι → ℝ)
    (hinv : ∀ v : ι → ℝ, C *ᵥ v=0 → C *ᵥ (fun i => D i*v i)=0)
    (k : ι) (v : ι → ℝ) (hv : C *ᵥ v=0) :
    C *ᵥ classProj D k v=0 := by
  classical
  let S := univ.filter (fun j => D j≠D k)
  let scale := ∏ j ∈ S, (D k-D j)
  have hscale : scale≠0 := Finset.prod_ne_zero_iff.mpr (fun j hj => sub_ne_zero.mpr
    (Ne.symm (mem_filter.mp hj).2))
  have hh := kernel_polynomial_product C D hinv S v hv
  have he : (fun i => (∏ j ∈ S,(D i-D j))*v i) = scale • classProj D k v := by
    funext i
    by_cases he : D i=D k
    · simp [classProj,he,scale]
    · have hi : i ∈ S := by simp [S,he]
      have hz : ∏ j ∈ S,(D i-D j)=0 := by
        rw [← Finset.mul_prod_erase _ _ hi,sub_self,zero_mul]
      simp [classProj,he,hz]
  rw [he,mulVec_smul] at hh
  exact (smul_eq_zero.mp hh).resolve_left hscale

theorem kernel_class_sum (C : Matrix ι ι ℝ) (D : ι → ℝ)
    (hd : ∀ i, C i i≠0)
    (hclass : ∀ i k, D i=D k → C k i=C k k)
    (hinv : ∀ v : ι → ℝ, C *ᵥ v=0 → C *ᵥ (fun i => D i*v i)=0)
    (k : ι) (v : ι → ℝ) (hv : C *ᵥ v=0) :
    ∑ i ∈ univ.filter (fun i => D i=D k), v i=0 := by
  classical
  have hh := congrFun (kernel_class_projection C D hinv k v hv) k
  unfold mulVec dotProduct at hh
  have he : (∑ i, C k i * classProj D k v i) =
      C k k * ∑ i ∈ univ.filter (fun i => D i=D k), v i := by
    rw [Finset.mul_sum,Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases h : D i=D k
    · simp [classProj,h,hclass i k h]
    · simp [classProj,h]
  rw [he] at hh
  exact (mul_eq_zero.mp hh).resolve_left (hd k)

theorem distinct_rows_no_kernel (C : Matrix ι ι ℝ) (hC : Symm C) (hd : ∀ i, C i i≠0)
    (x : ι → ℝ) (hy : ∀ i,(C *ᵥ x) i≠0) (hDistinct : Function.Injective (C *ᵥ x))
    (hH : ∀ w, 0≤HQuad C x w) (v : ι → ℝ) (hv : C *ᵥ v=0) : v=0 := by
  let D : ι → ℝ := fun i => 1/(C *ᵥ x) i
  have hD : Function.Injective D := by
    intro i j h
    apply hDistinct
    dsimp [D] at h
    exact inv_injective (by simpa [one_div] using h)
  have hinv : ∀ w : ι → ℝ, C *ᵥ w=0 → C *ᵥ (fun i => D i*w i)=0 := by
    intro w hw
    simpa [D,one_div,inv_mul_eq_div] using kernel_invariant C hC x hy hH w hw
  have hclass : ∀ i k, D i=D k → C k i=C k k := by
    intro i k he; rw [hD he]
  funext i
  have hh := kernel_class_sum C D hd hclass hinv i v hv
  have he : univ.filter (fun j => D j=D i) = {i} := by
    ext j
    simp only [mem_filter,mem_univ,true_and,mem_singleton]
    exact ⟨fun e => hD e,fun e => congrArg D e⟩
  rw [he,Finset.sum_singleton] at hh
  exact hh

omit [DecidableEq ι] in
theorem positive_separating_vector (C : Matrix ι ι ℝ) :
    ∃ x : ι → ℝ, (∀ i,0<x i) ∧
      ∀ i j, (C *ᵥ x) i=(C *ᵥ x) j → ∀ k,C i k=C j k := by
  classical
  let e := Fintype.equivFin ι
  let p : ι × ι → Polynomial ℝ := fun ij =>
    ∑ k : ι, Polynomial.monomial (e k).val (C ij.1 k-C ij.2 k)
  have hc (i j k : ι) : (p (i,j)).coeff (e k).val=C i k-C j k := by
    unfold p
    rw [Polynomial.finset_sum_coeff]
    rw [Finset.sum_eq_single k]
    · simp
    · intro l hl hne
      have he : (e k).val ≠ (e l).val := fun h => hne (e.injective (Fin.ext h.symm))
      simp [Polynomial.coeff_monomial,Ne.symm he]
    · simp
  let bad : Finset ℝ := univ.biUnion (fun ij : ι × ι => (p ij).roots.toFinset)
  let t : ℝ := 1+∑ a ∈ bad, |a|
  have ht : 0<t := by
    have hh : 0≤∑ a ∈ bad, |a| := Finset.sum_nonneg (fun a ha => abs_nonneg a)
    dsimp [t]; linarith
  have htbad : t∉bad := by
    intro h
    have hh : |t|≤∑ a ∈ bad, |a| := Finset.single_le_sum (fun a _ => abs_nonneg a) h
    rw [abs_of_pos ht] at hh
    dsimp [t] at hh
    linarith
  let x : ι → ℝ := fun k => t^(e k).val
  refine ⟨x,fun i => pow_pos ht _,?_⟩
  intro i j h k
  have hpzero : (p (i,j)).eval t=0 := by
    unfold p
    rw [Polynomial.eval_finset_sum]
    simp only [Polynomial.eval_monomial,sub_mul,Finset.sum_sub_distrib]
    change (C *ᵥ x) i-(C *ᵥ x) j=0
    linarith
  by_contra hn
  have hp : p (i,j)≠0 := by
    intro he
    have hh := hc i j k
    rw [he,Polynomial.coeff_zero] at hh
    exact hn (sub_eq_zero.mp hh.symm)
  apply htbad
  apply Finset.mem_biUnion.mpr
  refine ⟨(i,j),mem_univ _,?_⟩
  rw [Multiset.mem_toFinset,Polynomial.mem_roots hp]
  exact hpzero

noncomputable def rowClass (C : Matrix ι ι ℝ) (k : ι) : Finset ι :=
  univ.filter (fun i => ∀ j, C i j=C k j)

theorem kernel_iff_class_sums_given_D (C : Matrix ι ι ℝ) (hC : Symm C)
    (hd : ∀ i, C i i≠0) (D : ι → ℝ)
    (hclass : ∀ i k, D i=D k ↔ ∀ j,C i j=C k j)
    (hinv : ∀ v : ι → ℝ, C *ᵥ v=0 → C *ᵥ (fun i => D i*v i)=0)
    (v : ι → ℝ) :
    C *ᵥ v=0 ↔ ∀ k, ∑ i ∈ rowClass C k,v i=0 := by
  classical
  have hset (k : ι) : rowClass C k=univ.filter (fun i => D i=D k) := by
    ext i
    simp [rowClass,hclass]
  constructor
  · intro hv k
    rw [hset]
    apply kernel_class_sum C D hd _ hinv k v hv
    intro i k he
    rw [hC k i,(hclass i k).mp he k]
  · intro h
    funext k
    unfold mulVec dotProduct
    let T := univ.image D
    have hmap : ∀ i ∈ (univ : Finset ι), D i ∈ T := fun i hi => mem_image.mpr ⟨i,hi,rfl⟩
    rw [← Finset.sum_fiberwise_of_maps_to hmap (fun i => C k i*v i)]
    apply Finset.sum_eq_zero
    intro a ha
    obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
    have he : (∑ i ∈ univ.filter (fun i => D i=D j), C k i*v i) =
        C k j * ∑ i ∈ rowClass C j,v i := by
      rw [hset,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      have hrow := (hclass i j).mp (mem_filter.mp hi).2
      rw [hC k i,hrow k,hC j k]
    rw [he,h j,mul_zero]

theorem exact_kernel_classes (C : Matrix ι ι ℝ) (hC : Symm C)
    (hn : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (hH : ∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w)
    (v : ι → ℝ) :
    C *ᵥ v=0 ↔ ∀ k, ∑ i ∈ rowClass C k,v i=0 := by
  obtain ⟨x,hx,hsep⟩ := positive_separating_vector C
  let D : ι → ℝ := fun i => 1/(C *ᵥ x) i
  have hclass : ∀ i k, D i=D k ↔ ∀ j,C i j=C k j := by
    intro i k
    constructor
    · intro he
      apply hsep i k
      exact inv_injective (by simpa [D,one_div] using he)
    · intro he
      unfold D
      congr 1
      unfold mulVec dotProduct
      simp_rw [he]
  have hinv : ∀ w : ι → ℝ, C *ᵥ w=0 → C *ᵥ (fun i => D i*w i)=0 := by
    intro w hw
    simpa [D,one_div,inv_mul_eq_div] using kernel_invariant C hC x
      (fun i => (positive_y C hn hd x hx i).ne') (hH x hx) w hw
  exact kernel_iff_class_sums_given_D C hC (fun i => (hd i).ne') D hclass hinv v

theorem distinct_rows_nonsingular (C : Matrix ι ι ℝ) (hC : Symm C)
    (hn : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (hDistinct : ∀ i j, (∀ k,C i k=C j k) → i=j)
    (hH : ∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w)
    (v : ι → ℝ) (hv : C *ᵥ v=0) : v=0 := by
  funext i
  have hh := (exact_kernel_classes C hC hn hd hH v).mp hv i
  have he : rowClass C i={i} := by
    ext j
    simp only [rowClass,mem_filter,mem_univ,true_and,mem_singleton]
    exact ⟨fun h => hDistinct j i h,fun h => by subst j; intro k; rfl⟩
  rw [he,Finset.sum_singleton] at hh
  exact hh

theorem distinct_rows_isUnit (C : Matrix ι ι ℝ) (hC : Symm C)
    (hn : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (hDistinct : ∀ i j, (∀ k,C i k=C j k) → i=j)
    (hH : ∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w) : IsUnit C := by
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro u v h
  have hz : C *ᵥ (u-v)=0 := by rw [mulVec_sub,h,sub_self]
  exact sub_eq_zero.mp (distinct_rows_nonsingular C hC hn hd hDistinct hH (u-v) hz)

theorem symmetric_inverse (C B : Matrix ι ι ℝ) (hC : Symm C) (hCB : C*B=1) (_hBC : B*C=1) :
    Symm B := by
  apply transpose_Symm
  have hBt : Bᵀ*C=1 := by
    have hh := congrArg Matrix.transpose hCB
    simpa [transpose_mul,Symm_transpose C hC] using hh
  calc
    Bᵀ = Bᵀ*(C*B) := by rw [hCB,mul_one]
    _ = _ := by rw [← Matrix.mul_assoc,hBt,one_mul]

theorem exact_distinct_row_hessian (C : Matrix ι ι ℝ) (hC : Symm C)
    (hn : ∀ i j, 0≤C i j) (hd : ∀ i, 0<C i i)
    (hDistinct : ∀ i j, (∀ k,C i k=C j k) → i=j) :
    (∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w) ↔
      ∃ B, C*B=1 ∧ B*C=1 ∧ ∀ k,PSD (Column C B k) := by
  constructor
  · intro hH
    obtain ⟨q,hq⟩ := distinct_rows_isUnit C hC hn hd hDistinct hH
    let B : Matrix ι ι ℝ := ↑(q⁻¹ : Units (Matrix ι ι ℝ))
    have hCB : C*B=1 := by rw [← hq]; exact Units.mul_inv q
    have hBC : B*C=1 := by rw [← hq]; exact Units.inv_mul q
    exact ⟨B,hCB,hBC,(hessian_test_iff C B (symmetric_inverse C B hC hCB hBC) hCB hBC hn hd).mp hH⟩
  · rintro ⟨B,hCB,hBC,h⟩
    exact (hessian_test_iff C B (symmetric_inverse C B hC hCB hBC) hCB hBC hn hd).mpr h

end SolbergMatrix










#print axioms SolbergMatrix.bilinear_symm
#print axioms SolbergMatrix.Q_add_smul
#print axioms SolbergMatrix.PSD_zero_kernel
#print axioms SolbergMatrix.Mform_entry
#print axioms SolbergMatrix.Mform_symm
#print axioms SolbergMatrix.Q_Mform
#print axioms SolbergMatrix.Mform_column_sum
#print axioms SolbergMatrix.Q_column_sum
#print axioms SolbergMatrix.finite_column_test
#print axioms SolbergMatrix.congruence
#print axioms SolbergMatrix.congruence_surjective
#print axioms SolbergMatrix.positive_y
#print axioms SolbergMatrix.hessian_test_iff
#print axioms SolbergMatrix.Mform_mulVec
#print axioms SolbergMatrix.single_diag_kernel_coordinate
#print axioms SolbergMatrix.common_column_kernel
#print axioms SolbergMatrix.strict_transformed
#print axioms SolbergMatrix.strict_hessian
#print axioms SolbergMatrix.PSD_zero_diag_col
#print axioms SolbergMatrix.block_zero_inverse
#print axioms SolbergMatrix.inverse_comm_proj
#print axioms SolbergMatrix.matrix_comm_proj
#print axioms SolbergMatrix.support_transitive
#print axioms SolbergMatrix.C3_symm
#print axioms SolbergMatrix.C3_entry
#print axioms SolbergMatrix.C3_diag
#print axioms SolbergMatrix.C3_squares
#print axioms SolbergMatrix.C3_PD
#print axioms SolbergMatrix.x3_positive
#print axioms SolbergMatrix.x3_simplex
#print axioms SolbergMatrix.w3_tangent
#print axioms SolbergMatrix.C3_negative_hessian
#print axioms SolbergMatrix.C3_counterexample
#print axioms SolbergMatrix.HMatrix_mulVec
#print axioms SolbergMatrix.HMatrix_Q
#print axioms SolbergMatrix.Symm_transpose
#print axioms SolbergMatrix.transpose_Symm
#print axioms SolbergMatrix.HMatrix_symm
#print axioms SolbergMatrix.HMatrix_x
#print axioms SolbergMatrix.simplex_tangent_iff
#print axioms SolbergMatrix.kernel_invariant
#print axioms SolbergMatrix.kernel_polynomial_product
#print axioms SolbergMatrix.kernel_class_projection
#print axioms SolbergMatrix.kernel_class_sum
#print axioms SolbergMatrix.distinct_rows_no_kernel
#print axioms SolbergMatrix.positive_separating_vector
#print axioms SolbergMatrix.kernel_iff_class_sums_given_D
#print axioms SolbergMatrix.exact_kernel_classes
#print axioms SolbergMatrix.distinct_rows_nonsingular
#print axioms SolbergMatrix.distinct_rows_isUnit
#print axioms SolbergMatrix.symmetric_inverse
#print axioms SolbergMatrix.exact_distinct_row_hessian
