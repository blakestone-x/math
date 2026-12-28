-- Exact finite Kac-Murdock-Szego Toeplitz inverse, Robin quadratic form, eigenvector transfer,
-- normalized concave positive eigenvector lower bound, and scalar branching variance recurrence.
-- Source growing-graph asymptotic, minmax limit, and graph coupling remain prose.
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Nat.Dist
import Mathlib.Tactic
open scoped BigOperators Matrix
noncomputable section
namespace GrowingToeplitz

def kernel (r : ℝ) (i j : ℕ) : ℝ := r ^ Nat.dist i j

theorem kernel_self (r : ℝ) (i : ℕ) : kernel r i i = 1 := by
  simp [kernel]

theorem kernel_symm (r : ℝ) (i j : ℕ) : kernel r i j = kernel r j i := by
  rw [kernel, kernel, Nat.dist_comm]

theorem kernel_step_right (r : ℝ) (i j : ℕ) (h : j ≤ i) :
    kernel r (i+1) j = kernel r i j * r := by
  unfold kernel
  rw [Nat.dist_eq_sub_of_le_right (by omega : j ≤ i+1),
      Nat.dist_eq_sub_of_le_right h]
  rw [show i+1-j = (i-j)+1 by omega, pow_succ]

theorem kernel_step_left (r : ℝ) (i j : ℕ) (h : i < j) :
    kernel r i j = kernel r (i+1) j * r := by
  unfold kernel
  rw [Nat.dist_eq_sub_of_le (by omega : i ≤ j),
      Nat.dist_eq_sub_of_le (by omega : i+1 ≤ j)]
  rw [show j-i = (j-(i+1))+1 by omega, pow_succ]

theorem kernel_adjacent (r : ℝ) (i : ℕ) : kernel r i (i+1) = r := by
  unfold kernel
  rw [Nat.dist_eq_sub_of_le (by omega : i ≤ i+1)]
  simp

theorem first_row (r : ℝ) (j : ℕ) :
    kernel r 0 j - r * kernel r 1 j = if j = 0 then 1-r^2 else 0 := by
  by_cases hj : j = 0
  · subst j
    rw [kernel_self, kernel_symm r 1 0]
    simp [kernel_adjacent, pow_two]
  · rw [if_neg hj, kernel_step_left r 0 j (by omega)]
    ring

theorem last_row (r : ℝ) (i j : ℕ) (hi : 0 < i) (hj : j ≤ i) :
    kernel r i j - r * kernel r (i-1) j = if j = i then 1-r^2 else 0 := by
  by_cases h : j = i
  · subst j
    rw [if_pos rfl, kernel_self]
    have ha : kernel r (i-1) i = r := by
      convert kernel_adjacent r (i-1) using 2; omega
    rw [ha]
    ring
  · rw [if_neg h]
    have ha := kernel_step_right r (i-1) j (by omega)
    rw [show i-1+1 = i by omega] at ha
    rw [ha]
    ring

theorem interior_row (r : ℝ) (i j : ℕ) (hi : 0 < i) :
    (1+r^2)*kernel r i j - r*kernel r (i-1) j - r*kernel r (i+1) j =
      if j = i then 1-r^2 else 0 := by
  rcases lt_trichotomy j i with h | h | h
  · rw [if_neg h.ne]
    have h₁ := kernel_step_right r (i-1) j (by omega)
    rw [show i-1+1=i by omega] at h₁
    rw [kernel_step_right r i j (by omega), h₁]
    ring
  · subst j
    rw [if_pos rfl, kernel_self]
    have ha : kernel r (i-1) i = r := by
      convert kernel_adjacent r (i-1) using 2; omega
    rw [ha, kernel_symm r (i+1) i, kernel_adjacent]
    ring
  · rw [if_neg h.ne']
    have h₁ := kernel_step_left r (i-1) j (by omega)
    rw [show i-1+1=i by omega] at h₁
    rw [h₁, kernel_step_left r i j h]
    ring

def toeplitz (n : ℕ) (r : ℝ) : Matrix (Fin (n+2)) (Fin (n+2)) ℝ :=
  fun i j => kernel r i.val j.val

def prev {n : ℕ} (i : Fin (n+2)) : Fin (n+2) := ⟨i.val-1, by omega⟩
def next {n : ℕ} (i : Fin (n+2)) : Fin (n+2) :=
  ⟨min (i.val+1) (n+1), by omega⟩

def diag {n : ℕ} (r : ℝ) (i : Fin (n+2)) : ℝ :=
  if i.val = 0 ∨ i.val = n+1 then 1 else 1+r^2

def prec (n : ℕ) (r : ℝ) : Matrix (Fin (n+2)) (Fin (n+2)) ℝ :=
  fun i j =>
    (if j=i then diag r i else 0) -
    (if j=prev i then if i.val=0 then 0 else r else 0) -
    (if j=next i then if i.val=n+1 then 0 else r else 0)

theorem prec_mul_apply (n : ℕ) (r : ℝ) (i j : Fin (n+2)) :
    (prec n r * toeplitz n r) i j =
      diag r i * kernel r i.val j.val -
      (if i.val=0 then 0 else r) * kernel r (prev i).val j.val -
      (if i.val=n+1 then 0 else r) * kernel r (next i).val j.val := by
  rw [Matrix.mul_apply]
  simp only [prec, toeplitz, sub_mul, Finset.sum_sub_distrib, ite_mul,
    zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem prec_mul_toeplitz (n : ℕ) (r : ℝ) :
    prec n r * toeplitz n r = (1-r^2) • (1 : Matrix (Fin (n+2)) (Fin (n+2)) ℝ) := by
  ext i j
  rw [prec_mul_apply]
  simp only [Matrix.smul_apply, smul_eq_mul, Matrix.one_apply, mul_ite, mul_one, mul_zero]
  have hei : (i = j) ↔ (j.val = i.val) := by rw [eq_comm, Fin.ext_iff]
  simp only [hei]
  by_cases h0 : i.val=0
  · have hn : i.val ≠ n+1 := by omega
    have hnxt : (next i).val = 1 := by simp [next, h0]
    simp [diag, h0, hnxt, first_row]
  · by_cases hn : i.val=n+1
    · simpa [diag, hn, prev] using last_row r (n+1) j.val (by omega) (by omega)
    · have hnext : (next i).val = i.val+1 := by simp [next]; omega
      simp only [diag, h0, hn, or_false, if_false, prev, hnext]
      exact interior_row r i.val j.val (by omega)

theorem toeplitz_inverse (n : ℕ) (r : ℝ) (hr : 1-r^2 ≠ 0) :
    (toeplitz n r)⁻¹ = (1-r^2)⁻¹ • prec n r := by
  apply Matrix.inv_eq_left_inv
  rw [Matrix.smul_mul, prec_mul_toeplitz, smul_smul, inv_mul_cancel₀ hr, one_smul]

theorem prev_succ (n : ℕ) (i : Fin (n+1)) :
    prev i.succ = i.castSucc := by ext; simp [prev]

theorem next_castSucc (n : ℕ) (i : Fin (n+1)) :
    next i.castSucc = i.succ := by
  ext
  simp only [next, Fin.val_castSucc, Fin.val_succ]
  omega

theorem prec_mulVec_apply (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) (i : Fin (n+2)) :
    (prec n r *ᵥ v) i = diag r i * v i -
      (if i.val=0 then 0 else r) * v (prev i) -
      (if i.val=n+1 then 0 else r) * v (next i) := by
  rw [Matrix.mulVec, dotProduct]
  simp only [prec, sub_mul, Finset.sum_sub_distrib, ite_mul,
    zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

def normSquare {n : ℕ} (v : Fin (n+2) → ℝ) : ℝ := ∑ i, (v i)^2
def endpoints {n : ℕ} (v : Fin (n+2) → ℝ) : ℝ := (v 0)^2 + (v (Fin.last (n+1)))^2
def edgeEnergy {n : ℕ} (v : Fin (n+2) → ℝ) : ℝ :=
  ∑ j : Fin (n+1), (v j.succ - v j.castSucc)^2
def crossEnergy {n : ℕ} (v : Fin (n+2) → ℝ) : ℝ :=
  ∑ j : Fin (n+1), v j.castSucc * v j.succ

theorem diag_expand (n : ℕ) (r : ℝ) (i : Fin (n+2)) :
    diag r i = 1+r^2 -
      (if i = 0 then r^2 else 0) -
      (if i = Fin.last (n+1) then r^2 else 0) := by
  have h0 : i=0 ↔ i.val=0 := by rw [Fin.ext_iff]; rfl
  have hlast : i=Fin.last (n+1) ↔ i.val=n+1 := by rw [Fin.ext_iff]; rfl
  simp only [h0, hlast]
  by_cases h : i.val=0
  · have h' : i.val ≠ n+1 := by omega
    simp [diag, h]
  · by_cases h' : i.val=n+1 <;> simp [diag, h, h']

theorem diag_energy (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) :
    (∑ i, diag r i * (v i)^2) = (1+r^2)*normSquare v - r^2*endpoints v := by
  simp_rw [diag_expand n r, sub_mul, ite_mul, zero_mul]
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  simp [normSquare, endpoints, Finset.sum_ite_eq', Finset.mem_univ]
  ring

theorem prev_energy (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) :
    (∑ i, v i * ((if i.val=0 then 0 else r) * v (prev i))) = r*crossEnergy v := by
  rw [Fin.sum_univ_succ]
  simp only [Fin.val_zero, if_true, zero_mul, mul_zero, zero_add, Fin.val_succ, Nat.succ_ne_zero,
    if_false, prev_succ, crossEnergy, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem next_energy (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) :
    (∑ i, v i * ((if i.val=n+1 then 0 else r) * v (next i))) = r*crossEnergy v := by
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.val_last, if_true, zero_mul, mul_zero, add_zero, next_castSucc, crossEnergy, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have h : (i.castSucc : Fin (n+2)).val ≠ n+1 := by simp; omega
  rw [if_neg h]
  ring

theorem edge_energy_expand (n : ℕ) (v : Fin (n+2) → ℝ) :
    edgeEnergy v = 2*normSquare v - endpoints v - 2*crossEnergy v := by
  have h1 : (∑ j : Fin (n+1), (v j.succ)^2) = normSquare v - (v 0)^2 := by
    conv_rhs => rw [normSquare, Fin.sum_univ_succ]
    ring
  have h2 : (∑ j : Fin (n+1), (v j.castSucc)^2) =
      normSquare v - (v (Fin.last (n+1)))^2 := by
    conv_rhs => rw [normSquare, Fin.sum_univ_castSucc]
    ring
  unfold edgeEnergy crossEnergy endpoints
  calc
    _ = ∑ j : Fin (n+1), ((v j.succ)^2 + (v j.castSucc)^2 - 2*(v j.castSucc * v j.succ)) := by
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, h1, h2, ← Finset.mul_sum]
      ring

def robinEnergy {n : ℕ} (r : ℝ) (v : Fin (n+2) → ℝ) : ℝ :=
  edgeEnergy v + (1-r)*endpoints v

theorem precision_robin_energy (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) :
    dotProduct v (prec n r *ᵥ v) =
      (1-r)^2*normSquare v + r*robinEnergy r v := by
  unfold dotProduct
  simp_rw [prec_mulVec_apply, mul_sub]
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, prev_energy, next_energy]
  have h : (∑ i, v i * (diag r i * v i)) = ∑ i, diag r i * (v i)^2 := by
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [h, diag_energy, robinEnergy, edge_energy_expand]
  ring

theorem inverse_robin_energy (n : ℕ) (r : ℝ) (hr : 1-r^2 ≠ 0) (v : Fin (n+2) → ℝ) :
    dotProduct v ((toeplitz n r)⁻¹ *ᵥ v) =
      ((1-r)^2*normSquare v + r*robinEnergy r v)/(1-r^2) := by
  rw [toeplitz_inverse n r hr, Matrix.smul_mulVec, dotProduct_smul,
      precision_robin_energy, div_eq_mul_inv, smul_eq_mul]
  ring

def robin (n : ℕ) (r : ℝ) : Matrix (Fin (n+2)) (Fin (n+2)) ℝ :=
  fun i j =>
    (if j=i then if i.val=0 ∨ i.val=n+1 then 2-r else 2 else 0) -
    (if j=prev i then if i.val=0 then 0 else 1 else 0) -
    (if j=next i then if i.val=n+1 then 0 else 1 else 0)

theorem prec_eq_robin (n : ℕ) (r : ℝ) :
    prec n r = (1-r)^2 • (1 : Matrix (Fin (n+2)) (Fin (n+2)) ℝ) + r • robin n r := by
  ext i j
  by_cases he : i=j
  · subst j
    simp only [prec, robin, diag, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
    split_ifs <;> ring
  · have he' : j ≠ i := Ne.symm he
    simp only [prec, robin, diag, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply, if_neg he, if_neg he']
    split_ifs <;> ring

theorem toeplitz_mul_prec (n : ℕ) (r : ℝ) (hr : 1-r^2 ≠ 0) :
    toeplitz n r * prec n r = (1-r^2) • (1 : Matrix (Fin (n+2)) (Fin (n+2)) ℝ) := by
  have h : ((1-r^2)⁻¹ • prec n r) * toeplitz n r = 1 := by
    rw [Matrix.smul_mul, prec_mul_toeplitz, smul_smul, inv_mul_cancel₀ hr, one_smul]
  have hh := mul_eq_one_comm.mp h
  rw [Matrix.mul_smul] at hh
  calc
    _ = (1-r^2) • ((1-r^2)⁻¹ • (toeplitz n r * prec n r)) := by
      rw [smul_smul, mul_inv_cancel₀ hr, one_smul]
    _ = _ := by rw [hh]

theorem robin_eigenvalue_transfer (n : ℕ) (r b h μ : ℝ) (hr : 1-r^2 ≠ 0)
    (v : Fin (n+2) → ℝ) (hv : robin n r *ᵥ v = μ • v)
    (hd : (1-r)^2+r*μ ≠ 0) :
    ((b*h) • toeplitz n r) *ᵥ v =
      (b*h*(1-r^2)/((1-r)^2+r*μ)) • v := by
  have ht : prec n r *ᵥ v = ((1-r)^2+r*μ) • v := by
    rw [prec_eq_robin, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.one_mulVec, hv, smul_smul, add_smul]
  have he : toeplitz n r *ᵥ (prec n r *ᵥ v) = (1-r^2) • v := by
    rw [Matrix.mulVec_mulVec, toeplitz_mul_prec n r hr, Matrix.smul_mulVec, Matrix.one_mulVec]
  rw [ht, Matrix.mulVec_smul] at he
  have hvv :=
    congrArg (fun u : Fin (n+2) → ℝ => ((1-r)^2+r*μ)⁻¹ • u) he
  simp only [smul_smul, inv_mul_cancel₀ hd, one_smul] at hvv
  rw [Matrix.smul_mulVec, hvv, smul_smul, div_eq_mul_inv]
  congr 1
  ring

theorem robin_matrix_energy (n : ℕ) (r : ℝ) (hr : r ≠ 0) (v : Fin (n+2) → ℝ) :
    dotProduct v (robin n r *ᵥ v) = robinEnergy r v := by
  have hh := precision_robin_energy n r v
  rw [prec_eq_robin, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
    Matrix.one_mulVec, dotProduct_add, dotProduct_smul, dotProduct_smul, smul_eq_mul, smul_eq_mul] at hh
  have he : dotProduct v v = normSquare v := by
    unfold dotProduct normSquare
    simp [pow_two]
  rw [he] at hh
  have hcancel : r * dotProduct v (robin n r *ᵥ v) = r * robinEnergy r v := by linarith
  exact mul_left_cancel₀ hr hcancel

theorem robinEnergy_nonneg (n : ℕ) (r : ℝ) (hr : r ≤ 1) (v : Fin (n+2) → ℝ) :
    0 ≤ robinEnergy r v := by
  unfold robinEnergy edgeEnergy endpoints
  exact add_nonneg (Finset.sum_nonneg (fun i _ => sq_nonneg _))
    (mul_nonneg (sub_nonneg.mpr hr) (add_nonneg (sq_nonneg _) (sq_nonneg _)))

theorem normSquare_pos (n : ℕ) (v : Fin (n+2) → ℝ) (hv : v ≠ 0) : 0 < normSquare v := by
  by_contra! h
  apply hv
  funext i
  have h₁ : (v i)^2 ≤ normSquare v := by
    unfold normSquare
    exact Finset.single_le_sum (fun j _ => sq_nonneg (v j)) (Finset.mem_univ i)
  change v i = 0
  nlinarith [sq_nonneg (v i)]

theorem inverse_robin_positive (n : ℕ) (r : ℝ) (hr₀ : 0 ≤ r) (hr₁ : r < 1)
    (v : Fin (n+2) → ℝ) (hv : v ≠ 0) :
    0 < dotProduct v ((toeplitz n r)⁻¹ *ᵥ v) := by
  have hd : 0 < 1-r^2 := by nlinarith
  rw [inverse_robin_energy n r hd.ne']
  apply div_pos _ hd
  have hp : 0 < (1-r)^2 := pow_pos (sub_pos.mpr hr₁) _
  exact add_pos_of_pos_of_nonneg (mul_pos hp (normSquare_pos n v hv))
    (mul_nonneg hr₀ (robinEnergy_nonneg n r hr₁.le v))

theorem robin_eigenvalue_nonnegative (n : ℕ) (r : ℝ) (hr₀ : r ≠ 0) (hr₁ : r ≤ 1)
    (μ : ℝ) (v : Fin (n+2) → ℝ) (hv : v ≠ 0) (he : robin n r *ᵥ v = μ • v) :
    0 ≤ μ := by
  have h := robinEnergy_nonneg n r hr₁ v
  rw [← robin_matrix_energy n r hr₀, he, dotProduct_smul, smul_eq_mul] at h
  have hnorm : dotProduct v v = normSquare v := by unfold dotProduct normSquare; simp [pow_two]
  rw [hnorm] at h
  exact nonneg_of_mul_nonneg_left h (normSquare_pos n v hv)

theorem robin_mulVec_apply (n : ℕ) (r : ℝ) (v : Fin (n+2) → ℝ) (i : Fin (n+2)) :
    (robin n r *ᵥ v) i =
      (if i.val=0 ∨ i.val=n+1 then 2-r else 2)*v i -
      (if i.val=0 then 0 else 1)*v (prev i) -
      (if i.val=n+1 then 0 else 1)*v (next i) := by
  rw [Matrix.mulVec, dotProduct]
  simp only [robin, sub_mul, Finset.sum_sub_distrib, ite_mul,
    zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

def boundedSeq {n : ℕ} (v : Fin (n+2) → ℝ) (k : ℕ) : ℝ :=
  v ⟨min k (n+1), by omega⟩

theorem boundedSeq_at {n : ℕ} (v : Fin (n+2) → ℝ) (i : Fin (n+2)) :
    boundedSeq v i.val = v i := by
  unfold boundedSeq
  congr 1
  ext
  simp
  omega

theorem robin_endpoint_slope (n : ℕ) (r μ : ℝ) (v : Fin (n+2) → ℝ)
    (hv : robin n r *ᵥ v = μ • v) :
    boundedSeq v 1 - boundedSeq v 0 = (1-r-μ) * boundedSeq v 0 := by
  have hh := congrFun hv (0 : Fin (n+2))
  rw [robin_mulVec_apply] at hh
  simp [next, boundedSeq] at hh ⊢
  linarith

theorem robin_interior_slope (n : ℕ) (r μ : ℝ) (v : Fin (n+2) → ℝ)
    (hv : robin n r *ᵥ v = μ • v) (i : ℕ) (hi : 0 < i) (h' : i < n+1) :
    boundedSeq v (i+1) - 2*boundedSeq v i + boundedSeq v (i-1) =
      -μ * boundedSeq v i := by
  have hh := congrFun hv (⟨i, by omega⟩ : Fin (n+2))
  rw [robin_mulVec_apply] at hh
  have hn : i ≠ n+1 := by omega
  have hn0 : i ≠ 0 := by omega
  have hmin := boundedSeq_at v (⟨i, by omega⟩ : Fin (n+2))
  have hmin' := boundedSeq_at v (⟨i-1, by omega⟩ : Fin (n+2))
  simp only [hn, hn0, or_self, if_false, one_mul, prev, next, Pi.smul_apply, smul_eq_mul] at hh
  rw [hmin, hmin']
  unfold boundedSeq
  linarith

theorem discrete_slope_bound (N : ℕ) (f : ℕ → ℝ)
    (hc : ∀ i : ℕ, i+1 < N → f (i+2)-f (i+1) ≤ f (i+1)-f i) :
    ∀ k : ℕ, k < N → f (k+1)-f k ≤ f 1-f 0 := by
  intro k
  induction k with
  | zero => intro hk; rfl
  | succ k ih =>
    intro hk
    exact (hc k (by omega)).trans (ih (by omega))

theorem discrete_tangent_bound (N : ℕ) (f : ℕ → ℝ)
    (hc : ∀ i : ℕ, i+1 < N → f (i+2)-f (i+1) ≤ f (i+1)-f i) :
    ∀ k : ℕ, k ≤ N → f k ≤ f 0 + (k:ℝ)*(f 1-f 0) := by
  intro k
  induction k with
  | zero => intro hk; simp
  | succ k ih =>
    intro hk
    have h := discrete_slope_bound N f hc k (by omega)
    have h' := ih (by omega)
    push_cast
    linarith

theorem robin_positive_tangent_bound (n : ℕ) (r μ : ℝ) (hm : 0 ≤ μ)
    (v : Fin (n+2) → ℝ) (hpos : ∀ i, 0 ≤ v i)
    (hv : robin n r *ᵥ v = μ • v) (i : Fin (n+2)) :
    v i ≤ (1+(i.val:ℝ)*(1-r)) * v 0 := by
  let f := boundedSeq v
  have hnon : ∀ k, 0 ≤ f k := by intro k; exact hpos _
  have hc : ∀ k : ℕ, k+1 < n+1 → f (k+2)-f (k+1) ≤ f (k+1)-f k := by
    intro k hk
    have hh := robin_interior_slope n r μ v hv (k+1) (by omega) hk
    have hmul := mul_nonneg hm (hnon (k+1))
    change f (k+1+1) - 2*f (k+1) + f (k+1-1) = -μ*f (k+1) at hh
    rw [show k+1-1=k by omega] at hh
    linarith
  have hb := discrete_tangent_bound (n+1) f hc i.val (by omega)
  have he := robin_endpoint_slope n r μ v hv
  change f 1-f 0=(1-r-μ)*f 0 at he
  rw [he] at hb
  have hm' := mul_nonneg hm (hnon 0)
  have hm'' := mul_nonneg (Nat.cast_nonneg i.val : (0:ℝ) ≤ (i.val:ℝ)) hm'
  have hv0 : f 0 = v 0 := by rfl
  have hvi : f i.val = v i := boundedSeq_at v i
  rw [hv0, hvi] at hb
  rw [hv0] at hm''
  nlinarith

theorem discrete_endpoint_min (N : ℕ) (f : ℕ → ℝ)
    (hc : ∀ i : ℕ, i+1 < N → f (i+2)-f (i+1) ≤ f (i+1)-f i)
    (hends : f N = f 0) :
    ∀ k : ℕ, k ≤ N → f 0 ≤ f k := by
  classical
  let P : ℕ → Prop := fun m => m ≤ N ∧ ∀ i ≤ N, f m ≤ f i
  have hex : ∃ m, P m := by
    obtain ⟨m, hm, hmin⟩ := Finset.exists_min_image (Finset.range (N+1)) f
      (⟨0, Finset.mem_range.mpr (by omega)⟩)
    refine ⟨m, ?_, ?_⟩
    · exact Nat.le_of_lt_succ (Finset.mem_range.mp hm)
    · intro i hi
      exact hmin i (Finset.mem_range.mpr (by omega))
  let m := Nat.find hex
  have hm : P m := Nat.find_spec hex
  have hm₀ : m = 0 ∨ m = N := by
    by_contra! hh
    have hconc := hc (m-1) (by omega)
    rw [show m-1+1=m by omega, show m-1+2=m+1 by omega] at hconc
    have hpred := hm.2 (m-1) (by omega)
    have hsucc := hm.2 (m+1) (by omega)
    have he : f (m-1) = f m := by linarith
    have hp : P (m-1) := ⟨by omega, by intro i hi; rw [he]; exact hm.2 i hi⟩
    have hmin := Nat.find_min' hex hp
    change m ≤ m-1 at hmin
    omega
  intro k hk
  have h := hm.2 k hk
  rcases hm₀ with h0 | hN
  · simpa [h0] using h
  · simpa [hN, hends] using h

theorem robin_normalized_lower (n : ℕ) (r μ : ℝ) (hr : r ≤ 1) (hm : 0 ≤ μ)
    (v : Fin (n+2) → ℝ) (hpos : ∀ i, 0 ≤ v i)
    (hv : robin n r *ᵥ v = μ • v) (hsym : v (Fin.last (n+1)) = v 0)
    (hmax : ∃ j, v j = 1) (i : Fin (n+2)) :
    1/(1+(n+1:ℕ)*(1-r)) ≤ v i := by
  obtain ⟨j, hj⟩ := hmax
  have h := robin_positive_tangent_bound n r μ hm v hpos hv j
  rw [hj] at h
  have hcj : (j.val:ℝ) ≤ (n+1:ℕ) := by exact_mod_cast (show j.val ≤ n+1 by omega)
  have hh : 1 ≤ (1+(n+1:ℕ)*(1-r))*v 0 :=
    h.trans (mul_le_mul_of_nonneg_right (add_le_add_right
      (mul_le_mul_of_nonneg_right hcj (sub_nonneg.mpr hr)) 1) (hpos 0))
  have hd : 0 < 1+(n+1:ℕ)*(1-r) := by
    exact add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hr))
  have hv0 : 1/(1+(n+1:ℕ)*(1-r)) ≤ v 0 := by
    apply (div_le_iff₀ hd).2
    linarith
  let f := boundedSeq v
  have hnon : ∀ k, 0 ≤ f k := by intro k; exact hpos _
  have hc : ∀ k : ℕ, k+1 < n+1 → f (k+2)-f (k+1) ≤ f (k+1)-f k := by
    intro k hk
    have hh' := robin_interior_slope n r μ v hv (k+1) (by omega) hk
    have hmul := mul_nonneg hm (hnon (k+1))
    change f (k+1+1) - 2*f (k+1) + f (k+1-1) = -μ*f (k+1) at hh'
    rw [show k+1-1=k by omega] at hh'
    linarith
  have hends : f (n+1) = f 0 := by
    change v ⟨min (n+1) (n+1), _⟩ = v 0
    simpa only [min_self] using hsym
  have hmin := discrete_endpoint_min (n+1) f hc hends i.val (by omega)
  have hvi : f i.val = v i := boundedSeq_at v i
  have hf0 : f 0 = v 0 := rfl
  rw [hf0, hvi] at hmin
  exact hv0.trans hmin

theorem branching_variance_geometric (lam C w₀ : ℝ) (hlam : 1 < lam)
    (V : ℕ → ℝ) (hV₀ : V 0 ≤ 0)
    (hrec : ∀ t, V (t+1) ≤ lam^2*V t + C*w₀*lam^(t+1)) :
    ∀ t, V t ≤ C*w₀*lam^t*(lam^t-1)/(lam-1) := by
  intro t
  induction t with
  | zero => simpa using hV₀
  | succ t ih =>
    have h := hrec t
    have hh := mul_le_mul_of_nonneg_left ih (sq_nonneg lam)
    calc
      V (t+1) ≤ lam^2*V t + C*w₀*lam^(t+1) := h
      _ ≤ lam^2*(C*w₀*lam^t*(lam^t-1)/(lam-1)) + C*w₀*lam^(t+1) := add_le_add_left hh _
      _ = C*w₀*lam^(t+1)*(lam^(t+1)-1)/(lam-1) := by
        rw [pow_succ]
        field_simp [ne_of_gt (sub_pos.mpr hlam)]
        ring

theorem branching_variance_upper (lam C w₀ : ℝ) (hlam : 1 < lam) (hC : 0 ≤ C) (hw₀ : 0 ≤ w₀)
    (V : ℕ → ℝ) (hV₀ : V 0 ≤ 0)
    (hrec : ∀ t, V (t+1) ≤ lam^2*V t + C*w₀*lam^(t+1)) (t : ℕ) :
    V t ≤ C*w₀*lam^(2*t)/(lam-1) := by
  have h := branching_variance_geometric lam C w₀ hlam V hV₀ hrec t
  refine h.trans ?_
  rw [Nat.mul_comm 2 t, pow_mul, pow_two]
  apply (div_le_div_iff_of_pos_right (sub_pos.mpr hlam)).2
  have hp := pow_nonneg (show 0 ≤ lam by linarith) t
  have hc := mul_nonneg (mul_nonneg hC hw₀) hp
  nlinarith

theorem toeplitz_symmetric (n : ℕ) (r : ℝ) : (toeplitz n r)ᵀ = toeplitz n r := by
  ext i j
  exact kernel_symm r j.val i.val

theorem toeplitz_positive (n : ℕ) (r : ℝ) (hr₀ : 0 ≤ r) (hr₁ : r < 1)
    (v : Fin (n+2) → ℝ) (hv : v ≠ 0) : 0 < dotProduct v (toeplitz n r *ᵥ v) := by
  have hd : 0 < 1-r^2 := by nlinarith
  have hi : (toeplitz n r)⁻¹ * toeplitz n r = 1 := by
    rw [toeplitz_inverse n r hd.ne', Matrix.smul_mul, prec_mul_toeplitz,
      smul_smul, inv_mul_cancel₀ hd.ne', one_smul]
  let w := toeplitz n r *ᵥ v
  have hw : (toeplitz n r)⁻¹ *ᵥ w = v := by
    rw [show w = toeplitz n r *ᵥ v by rfl, Matrix.mulVec_mulVec, hi, Matrix.one_mulVec]
  have hne : w ≠ 0 := by
    intro he
    rw [he, Matrix.mulVec_zero] at hw
    exact hv hw.symm
  have hp := inverse_robin_positive n r hr₀ hr₁ w hne
  rw [hw, dotProduct_comm] at hp
  exact hp

end GrowingToeplitz

#print axioms GrowingToeplitz.kernel
#print axioms GrowingToeplitz.kernel_self
#print axioms GrowingToeplitz.kernel_symm
#print axioms GrowingToeplitz.kernel_step_right
#print axioms GrowingToeplitz.kernel_step_left
#print axioms GrowingToeplitz.kernel_adjacent
#print axioms GrowingToeplitz.first_row
#print axioms GrowingToeplitz.last_row
#print axioms GrowingToeplitz.interior_row
#print axioms GrowingToeplitz.toeplitz
#print axioms GrowingToeplitz.prev
#print axioms GrowingToeplitz.next
#print axioms GrowingToeplitz.diag
#print axioms GrowingToeplitz.prec
#print axioms GrowingToeplitz.prec_mul_apply
#print axioms GrowingToeplitz.prec_mul_toeplitz
#print axioms GrowingToeplitz.toeplitz_inverse
#print axioms GrowingToeplitz.prev_succ
#print axioms GrowingToeplitz.next_castSucc
#print axioms GrowingToeplitz.prec_mulVec_apply
#print axioms GrowingToeplitz.normSquare
#print axioms GrowingToeplitz.endpoints
#print axioms GrowingToeplitz.edgeEnergy
#print axioms GrowingToeplitz.crossEnergy
#print axioms GrowingToeplitz.diag_expand
#print axioms GrowingToeplitz.diag_energy
#print axioms GrowingToeplitz.prev_energy
#print axioms GrowingToeplitz.next_energy
#print axioms GrowingToeplitz.edge_energy_expand
#print axioms GrowingToeplitz.robinEnergy
#print axioms GrowingToeplitz.precision_robin_energy
#print axioms GrowingToeplitz.inverse_robin_energy
#print axioms GrowingToeplitz.robin
#print axioms GrowingToeplitz.prec_eq_robin
#print axioms GrowingToeplitz.toeplitz_mul_prec
#print axioms GrowingToeplitz.robin_eigenvalue_transfer
#print axioms GrowingToeplitz.robin_matrix_energy
#print axioms GrowingToeplitz.robinEnergy_nonneg
#print axioms GrowingToeplitz.normSquare_pos
#print axioms GrowingToeplitz.inverse_robin_positive
#print axioms GrowingToeplitz.robin_eigenvalue_nonnegative
#print axioms GrowingToeplitz.robin_mulVec_apply
#print axioms GrowingToeplitz.boundedSeq
#print axioms GrowingToeplitz.boundedSeq_at
#print axioms GrowingToeplitz.robin_endpoint_slope
#print axioms GrowingToeplitz.robin_interior_slope
#print axioms GrowingToeplitz.discrete_slope_bound
#print axioms GrowingToeplitz.discrete_tangent_bound
#print axioms GrowingToeplitz.robin_positive_tangent_bound
#print axioms GrowingToeplitz.discrete_endpoint_min
#print axioms GrowingToeplitz.robin_normalized_lower
#print axioms GrowingToeplitz.branching_variance_geometric
#print axioms GrowingToeplitz.branching_variance_upper
#print axioms GrowingToeplitz.toeplitz_symmetric
#print axioms GrowingToeplitz.toeplitz_positive
