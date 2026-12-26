import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic

open BigOperators Matrix

namespace MBMPairs

noncomputable section
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def degree (W : Matrix ι ι ℝ) (i : ι) : ℝ := ∑ j, W i j

def pairWeight (W : Matrix ι ι ℝ) : Matrix (ι × Bool) (ι × Bool) ℝ :=
  fun u v => if u.1 = v.1 then
    if u.2 = v.2 then 0 else 1 - degree W u.1
  else W u.1 v.1 / 2

def plusLift (x : ι → ℝ) : ι × Bool → ℝ := fun u => x u.1
def minusLift (x : ι → ℝ) : ι × Bool → ℝ := fun u => if u.2 then x u.1 else -x u.1
def plusAct (W : Matrix ι ι ℝ) (x : ι → ℝ) : ι → ℝ :=
  fun i => (1 - degree W i) * x i + ∑ j, W i j * x j

def cellLaplacian (W : Matrix ι ι ℝ) (x : ι → ℝ) : ι → ℝ :=
  fun i => degree W i * x i - ∑ j, W i j * x j

theorem pair_diag_zero (W : Matrix ι ι ℝ) (u : ι × Bool) :
    pairWeight W u u = 0 := by simp [pairWeight]

theorem pair_symm (W : Matrix ι ι ℝ) (hW : ∀ i j, W i j = W j i)
    (u v : ι × Bool) : pairWeight W u v = pairWeight W v u := by
  by_cases h : u.1 = v.1
  · simp [pairWeight, h, eq_comm, hW]
  · simp [pairWeight, h, Ne.symm h, hW u.1 v.1]

theorem pair_nonneg (W : Matrix ι ι ℝ) (hW : ∀ i j, 0 ≤ W i j)
    (ht : ∀ i, degree W i ≤ 1) (u v : ι × Bool) :
    0 ≤ pairWeight W u v := by
  unfold pairWeight
  split_ifs
  · exact le_rfl
  · linarith [ht u.1]
  · exact div_nonneg (hW _ _) (by norm_num)

theorem pair_inner_plus (W : Matrix ι ι ℝ) (hdiag : ∀ i, W i i = 0)
    (x : ι → ℝ) (u : ι × Bool) (j : ι) :
    (∑ r : Bool, pairWeight W u (j,r) * plusLift x (j,r)) =
    (if u.1 = j then (1 - degree W u.1) * x u.1 else 0) + W u.1 j * x j := by
  by_cases h : u.1 = j
  · subst j
    rcases u with ⟨i, t⟩
    cases t <;> simp [Fintype.sum_bool, pairWeight, plusLift, hdiag]
  · simp [Fintype.sum_bool, pairWeight, plusLift, h]
    ring

theorem pair_plus (W : Matrix ι ι ℝ) (hdiag : ∀ i, W i i = 0) (x : ι → ℝ) :
    pairWeight W *ᵥ plusLift x = plusLift (plusAct W x) := by
  ext u
  rw [Matrix.mulVec, dotProduct, Fintype.sum_prod_type]
  simp_rw [pair_inner_plus W hdiag x u]
  rw [Finset.sum_add_distrib]
  simp [plusLift, plusAct]

theorem pair_row_sum (W : Matrix ι ι ℝ) (hdiag : ∀ i, W i i = 0) (u : ι × Bool) :
    ∑ v, pairWeight W u v = 1 := by
  have h := congrFun (pair_plus W hdiag (fun _ => (1 : ℝ))) u
  simpa [Matrix.mulVec, dotProduct, plusLift, plusAct, degree] using h

theorem pair_inner_minus (W : Matrix ι ι ℝ)
    (x : ι → ℝ) (u : ι × Bool) (j : ι) :
    (∑ r : Bool, pairWeight W u (j,r) * minusLift x (j,r)) =
    if u.1 = j then minusLift (fun i => -(1 - degree W i) * x i) u else 0 := by
  by_cases h : u.1 = j
  · subst j
    rcases u with ⟨i, t⟩
    cases t <;> simp [Fintype.sum_bool, pairWeight, minusLift] <;> ring
  · simp [Fintype.sum_bool, pairWeight, minusLift, h]

theorem pair_minus (W : Matrix ι ι ℝ) (x : ι → ℝ) :
    pairWeight W *ᵥ minusLift x = minusLift (fun i => -(1 - degree W i)*x i) := by
  ext u
  rw [Matrix.mulVec, dotProduct, Fintype.sum_prod_type]
  simp_rw [pair_inner_minus W x u]
  simp

theorem pair_decomposition (y : ι × Bool → ℝ) :
    y = plusLift (fun i => (y (i,true)+y (i,false))/2) +
      minusLift (fun i => (y (i,true)-y (i,false))/2) := by
  ext u
  rcases u with ⟨i, t⟩
  cases t <;> simp [plusLift, minusLift, Pi.add_apply] <;> ring

theorem plus_laplacian (W : Matrix ι ι ℝ) (x : ι → ℝ) (i : ι) :
    plusAct W x i = x i - cellLaplacian W x i := by
  unfold plusAct cellLaplacian
  ring

#print axioms pair_diag_zero
#print axioms pair_symm
#print axioms pair_nonneg
#print axioms pair_plus
#print axioms pair_row_sum
#print axioms pair_minus
#print axioms pair_decomposition
#print axioms plus_laplacian


def markSum (b : ι → ℝ) : ℝ := ∑ i, b i
def weighted (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ) : Matrix ι ι ℝ :=
  fun i j => A i j * b i * b j / M
def completeWeight (b : ι → ℝ) : Matrix ι ι ℝ :=
  fun i j => b i * b j / markSum b

def quad (W : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ :=
  (∑ i, degree W i * (x i)^2) - ∑ i, ∑ j, W i j * x i * x j

def markQuad (b x : ι → ℝ) : ℝ := ∑ i, b i * (x i)^2

def centered (b x : ι → ℝ) : ι → ℝ :=
  fun i => x i - (∑ j, b j * x j) / markSum b

theorem weighted_symm (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ)
    (hs : ∀ i j, A i j = A j i) : ∀ i j, weighted A b M i j = weighted A b M j i := by
  intro i j
  simp [weighted, hs i j]
  ring

theorem weighted_diag (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ)
    (hd : ∀ i, A i i = 0) (i : ι) : weighted A b M i i = 0 := by simp [weighted,hd]

theorem weighted_nonneg (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hb : ∀ i, 0 ≤ b i) (hM : 0 < M)
    (i j : ι) : 0 ≤ weighted A b M i j := by
  unfold weighted
  exact div_nonneg (mul_nonneg (mul_nonneg (hA i j) (hb i)) (hb j)) hM.le

theorem degree_weighted (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ) (i : ι) :
    degree (weighted A b M) i = b i * (∑ j, A i j * b j) / M := by
  unfold degree weighted
  rw [Finset.mul_sum, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem degree_complete (b : ι → ℝ) (hS : markSum b ≠ 0) (i : ι) :
    degree (completeWeight b) i = b i := by
  unfold degree completeWeight
  rw [← Finset.sum_div, ← Finset.mul_sum]
  change b i * markSum b / markSum b = b i
  field_simp

theorem centered_sum (b x : ι → ℝ) (hS : markSum b ≠ 0) :
    ∑ i, b i * centered b x i = 0 := by
  simp only [centered, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
  change (∑ i, b i * x i) - markSum b * ((∑ i, b i * x i) / markSum b) = 0
  field_simp <;> ring

theorem quad_energy (W : Matrix ι ι ℝ) (hs : ∀ i j, W i j = W j i) (x : ι → ℝ) :
    quad W x = (∑ i, ∑ j, W i j * (x i - x j)^2) / 2 := by
  have hl : (∑ i, ∑ j, W i j * (x i)^2) = ∑ i, degree W i * (x i)^2 := by
    apply Finset.sum_congr rfl
    intro i _
    simp [degree, Finset.sum_mul]
  have hr : (∑ i, ∑ j, W i j * (x j)^2) = ∑ i, degree W i * (x i)^2 := by
    rw [Finset.sum_comm]
    simp_rw [hs]
    exact hl
  have he : (∑ i, ∑ j, W i j * (x i - x j)^2) =
      (∑ i, ∑ j, W i j * (x i)^2) +
      (∑ i, ∑ j, W i j * (x j)^2) -
      2 * (∑ i, ∑ j, W i j * x i * x j) := by
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he, hl, hr]
  unfold quad
  ring

theorem quad_shift (W : Matrix ι ι ℝ) (hs : ∀ i j, W i j = W j i)
    (x : ι → ℝ) (c : ℝ) :
    quad W (fun i => x i - c) = quad W x := by
  rw [quad_energy W hs, quad_energy W hs]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem quad_complete_centered (b x : ι → ℝ) (hS : markSum b ≠ 0)
    (hc : ∑ i, b i * x i = 0) : quad (completeWeight b) x = markQuad b x := by
  have hzero : (∑ i, ∑ j, completeWeight b i j * x i * x j) = 0 := by
    have hinner (i : ι) : (∑ j, completeWeight b i j * x i * x j) =
        (b i * x i / markSum b) * (∑ j, b j * x j) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      unfold completeWeight
      ring
    simp_rw [hinner, hc, mul_zero]
    simp
  unfold quad markQuad
  simp_rw [degree_complete b hS, hzero, sub_zero]

theorem complete_symm (b : ι → ℝ) : ∀ i j, completeWeight b i j = completeWeight b j i := by
  intro i j
  unfold completeWeight
  ring

theorem quad_complete (b x : ι → ℝ) (hS : markSum b ≠ 0) :
    quad (completeWeight b) x = markQuad b (centered b x) := by
  rw [← quad_complete_centered b (centered b x) hS (centered_sum b x hS)]
  exact (quad_shift _ (complete_symm b) x _).symm

#print axioms weighted_symm
#print axioms weighted_diag
#print axioms weighted_nonneg
#print axioms degree_weighted
#print axioms degree_complete
#print axioms centered_sum
#print axioms quad_energy
#print axioms quad_shift
#print axioms quad_complete_centered
#print axioms quad_complete


def cross (A : Matrix ι ι ℝ) (z : ι → ℝ) : ℝ := ∑ i, ∑ j, A i j * z i * z j

def markMultiply (b x : ι → ℝ) : ι → ℝ := fun i => b i * x i

theorem weighted_cross (A : Matrix ι ι ℝ) (b x : ι → ℝ) (M : ℝ) :
    cross (weighted A b M) x = cross A (markMultiply b x) / M := by
  unfold cross
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  unfold weighted markMultiply
  ring

theorem cross_split (A B : Matrix ι ι ℝ) (p : ℝ) (z : ι → ℝ)
    (hAB : ∀ i j, A i j = p - (if i = j then p else 0) + B i j) :
    cross A z = p * (∑ i, z i)^2 - p * (∑ i, (z i)^2) + cross B z := by
  have h1 : (∑ i, ∑ j, p * z i * z j) = p * (∑ i, z i)^2 := by
    simp only [pow_two, Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  have h2 : (∑ i, ∑ j, (if i = j then p else 0) * z i * z j) =
      p * (∑ i, (z i)^2) := by
    have hinner (i : ι) : (∑ j, (if i = j then p else 0) * z i * z j) = p * (z i)^2 := by
      simp [ite_mul, pow_two, eq_comm]
      ring
    simp_rw [hinner, Finset.mul_sum]
  calc
    cross A z = (∑ i, ∑ j, p * z i * z j) -
        (∑ i, ∑ j, (if i = j then p else 0) * z i * z j) + cross B z := by
      unfold cross
      simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [hAB i j]
      ring
    _ = _ := by rw [h1,h2]

theorem mark_square_bound (b x : ι → ℝ) (a : ℝ)
    (hb : ∀ i, 0 ≤ b i) (hba : ∀ i, b i ≤ a) :
    (∑ i, (markMultiply b x i)^2) ≤ a * markQuad b x := by
  unfold markQuad
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  calc
    (markMultiply b x i)^2 = b i * (b i * (x i)^2) := by unfold markMultiply; ring
    _ ≤ a * (b i * (x i)^2) := mul_le_mul_of_nonneg_right (hba i) (mul_nonneg (hb i) (sq_nonneg _))

theorem relative_centered (A B : Matrix ι ι ℝ) (b x : ι → ℝ) (M p a eps eta : ℝ)
    (hM : 0 < M) (hp : 0 ≤ p) (he : 0 ≤ eps) (hη : 0 ≤ eta)
    (hb : ∀ i, 0 ≤ b i) (hba : ∀ i, b i ≤ a)
    (hAB : ∀ i j, A i j = p - (if i = j then p else 0) + B i j)
    (hd : ∀ i, |degree (weighted A b M) i - b i| ≤ eps * b i)
    (hB : ∀ z : ι → ℝ, |cross B z| ≤ eta * (∑ i, (z i)^2))
    (hc : ∑ i, b i * x i = 0) :
    |quad (weighted A b M) x - markQuad b x| ≤
      (eps + a*(p+eta)/M) * markQuad b x := by
  let z := markMultiply b x
  have hz : ∑ i, z i = 0 := hc
  have hsplit := cross_split A B p z hAB
  rw [hz, zero_pow (by norm_num : (2:ℕ) ≠ 0), mul_zero, zero_sub] at hsplit
  have hq : quad (weighted A b M) x - markQuad b x =
      (∑ i, (degree (weighted A b M) i - b i) * (x i)^2) +
      (p * (∑ i, (z i)^2) - cross B z) / M := by
    unfold quad
    rw [show (∑ i, ∑ j, weighted A b M i j * x i * x j) = cross (weighted A b M) x by rfl,
      weighted_cross, show markMultiply b x = z by rfl, hsplit]
    unfold markQuad
    simp only [sub_mul, Finset.sum_sub_distrib]
    ring
  have hfirst : |∑ i, (degree (weighted A b M) i - b i) * (x i)^2| ≤ eps * markQuad b x := by
    calc
      _ ≤ ∑ i, |(degree (weighted A b M) i - b i) * (x i)^2| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ eps * markQuad b x := by
        unfold markQuad
        rw [Finset.mul_sum]
        apply Finset.sum_le_sum
        intro i _
        rw [abs_mul, abs_of_nonneg (sq_nonneg (x i))]
        calc
          _ ≤ (eps * b i) * (x i)^2 := mul_le_mul_of_nonneg_right (hd i) (sq_nonneg _)
          _ = _ := by ring
  have hzz : 0 ≤ ∑ i, (z i)^2 := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  have hsecond : |(p * (∑ i, (z i)^2) - cross B z) / M| ≤
      (p+eta) * (a * markQuad b x) / M := by
    rw [abs_div, abs_of_pos hM]
    apply div_le_div_of_nonneg_right _ hM.le
    calc
      _ ≤ |p * (∑ i, (z i)^2)| + |cross B z| := by
        rw [sub_eq_add_neg]
        simpa only [abs_neg] using abs_add_le (p*(∑ i, (z i)^2)) (-cross B z)
      _ ≤ p * (∑ i, (z i)^2) + eta * (∑ i, (z i)^2) := by
        rw [abs_of_nonneg (mul_nonneg hp hzz)]
        exact add_le_add_right (hB z) _
      _ = (p+eta) * (∑ i, (z i)^2) := by ring
      _ ≤ (p+eta) * (a * markQuad b x) := mul_le_mul_of_nonneg_left (mark_square_bound b x a hb hba) (add_nonneg hp hη)
  rw [hq]
  calc
    _ ≤ |∑ i, (degree (weighted A b M) i - b i) * (x i)^2| +
        |(p * (∑ i, (z i)^2) - cross B z) / M| := abs_add_le _ _
    _ ≤ eps * markQuad b x + (p+eta) * (a * markQuad b x) / M := add_le_add hfirst hsecond
    _ = _ := by ring

theorem relative_all (A B : Matrix ι ι ℝ) (b x : ι → ℝ) (M p a eps eta : ℝ)
    (hS : markSum b ≠ 0) (hM : 0 < M) (hp : 0 ≤ p) (he : 0 ≤ eps) (hη : 0 ≤ eta)
    (hb : ∀ i, 0 ≤ b i) (hba : ∀ i, b i ≤ a) (hs : ∀ i j, A i j = A j i)
    (hAB : ∀ i j, A i j = p - (if i = j then p else 0) + B i j)
    (hd : ∀ i, |degree (weighted A b M) i - b i| ≤ eps * b i)
    (hB : ∀ z : ι → ℝ, |cross B z| ≤ eta * (∑ i, (z i)^2)) :
    |quad (weighted A b M) x - quad (completeWeight b) x| ≤
      (eps + a*(p+eta)/M) * quad (completeWeight b) x := by
  have h := relative_centered A B b (centered b x) M p a eps eta hM hp he hη hb hba hAB hd hB (centered_sum b x hS)
  have hshift : quad (weighted A b M) (centered b x) = quad (weighted A b M) x :=
    quad_shift _ (weighted_symm A b M hs) x _
  rw [hshift, ← quad_complete b x hS] at h
  exact h

#print axioms weighted_cross
#print axioms cross_split
#print axioms mark_square_bound
#print axioms relative_centered
#print axioms relative_all


theorem degree_weighted_bound (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ)
    (hM : 0 < M) (hb : ∀ i, 0 ≤ b i)
    (hs : ∀ i, (∑ j, A i j * b j) ≤ M) (i : ι) :
    degree (weighted A b M) i ≤ b i := by
  rw [degree_weighted, div_le_iff₀ hM]
  exact mul_le_mul_of_nonneg_left (hs i) (hb i)

theorem actual_weighted_pair (A : Matrix ι ι ℝ) (b : ι → ℝ) (M : ℝ)
    (hM : 0 < M) (hb : ∀ i, 0 ≤ b i) (hba : ∀ i, b i ≤ 1/2)
    (hA : ∀ i j, 0 ≤ A i j) (hs : ∀ i j, A i j = A j i)
    (hd : ∀ i, A i i = 0) (hm : ∀ i, (∑ j, A i j*b j) ≤ M) :
    (∀ u, pairWeight (weighted A b M) u u = 0) ∧
    (∀ u v, pairWeight (weighted A b M) u v = pairWeight (weighted A b M) v u) ∧
    (∀ u v, 0 ≤ pairWeight (weighted A b M) u v) ∧
    (∀ u, ∑ v, pairWeight (weighted A b M) u v = 1) ∧
    (∀ x, pairWeight (weighted A b M) *ᵥ plusLift x = plusLift (plusAct (weighted A b M) x)) ∧
    (∀ x, pairWeight (weighted A b M) *ᵥ minusLift x =
      minusLift (fun i => -(1-degree (weighted A b M) i)*x i)) := by
  refine ⟨pair_diag_zero _, pair_symm _ (weighted_symm A b M hs), ?_,
    pair_row_sum _ (weighted_diag A b M hd), pair_plus _ (weighted_diag A b M hd), pair_minus _⟩
  apply pair_nonneg _ (weighted_nonneg A b M hA hb hM)
  intro i
  linarith [degree_weighted_bound A b M hM hb hm i, hba i]

theorem laplacian_quad_nonneg (W : Matrix ι ι ℝ) (hs : ∀ i j, W i j = W j i)
    (hW : ∀ i j, 0 ≤ W i j) (x : ι → ℝ) : 0 ≤ quad W x := by
  rw [quad_energy W hs]
  apply div_nonneg _ (by norm_num)
  exact Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => mul_nonneg (hW i j) (sq_nonneg _)))

theorem relative_loewner (A B : Matrix ι ι ℝ) (b x : ι → ℝ) (M p a eps eta : ℝ)
    (hS : markSum b ≠ 0) (hM : 0 < M) (hp : 0 ≤ p) (he : 0 ≤ eps) (hη : 0 ≤ eta)
    (hb : ∀ i, 0 ≤ b i) (hba : ∀ i, b i ≤ a) (hs : ∀ i j, A i j = A j i)
    (hAB : ∀ i j, A i j = p - (if i = j then p else 0) + B i j)
    (hd : ∀ i, |degree (weighted A b M) i - b i| ≤ eps * b i)
    (hB : ∀ z : ι → ℝ, |cross B z| ≤ eta * (∑ i, (z i)^2)) :
    (1-(eps+a*(p+eta)/M))*quad (completeWeight b) x ≤ quad (weighted A b M) x ∧
    quad (weighted A b M) x ≤ (1+(eps+a*(p+eta)/M))*quad (completeWeight b) x := by
  have h := abs_le.mp (relative_all A B b x M p a eps eta hS hM hp he hη hb hba hs hAB hd hB)
  constructor <;> linarith

#print axioms degree_weighted_bound
#print axioms actual_weighted_pair
#print axioms laplacian_quad_nonneg
#print axioms relative_loewner

end
end MBMPairs
