import Mathlib
open Matrix BigOperators
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace SimplexNormal
variable {m k : Type*} [Fintype m] [DecidableEq m] [Fintype k] [DecidableEq k]
def ones : Matrix k k ℝ := fun _ _ => 1
def mass (v : Matrix m k ℝ) (i:m) : ℝ := ∑ a : k, v i a
def squareSum {a b : Type*} [Fintype a] [Fintype b] (M : Matrix a b ℝ) : ℝ :=
  ∑ i, ∑ j, (M i j)^2
def L (C : Matrix k m ℝ) (V : Matrix m k ℝ) : Matrix m m ℝ :=
  V * C + (V * C)ᵀ
def Q (C : Matrix k m ℝ) (V : Matrix m k ℝ) (weight : ℝ) : ℝ :=
  weight * (∑ i, (mass V i)^2) + squareSum (L C V)
lemma squareSum_nonneg {a b : Type*} [Fintype a] [Fintype b] (M : Matrix a b ℝ) :
    0 ≤ squareSum M := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => sq_nonneg _))
lemma squareSum_eq_zero {a b : Type*} [Fintype a] [Fintype b] (M : Matrix a b ℝ) :
    squareSum M = 0 ↔ M = 0 := by
  constructor
  · intro h
    ext i j
    have e := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => sq_nonneg (M i j)))).mp h i (Finset.mem_univ i)
    have z := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (M i j))).mp e j (Finset.mem_univ j)
    simp only [Matrix.zero_apply]
    nlinarith
  · rintro rfl
    simp [squareSum]
lemma mass_nonneg (V : Matrix m k ℝ) : 0 ≤ ∑ i, (mass V i)^2 :=
  Finset.sum_nonneg (fun i _ => sq_nonneg _)
lemma mass_eq_zero (V : Matrix m k ℝ) :
    (∑ i, (mass V i)^2)=0 ↔ ∀ i, mass V i=0 := by
  constructor
  · intro h i
    have h' := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg (mass V i))).mp h i (Finset.mem_univ i)
    nlinarith
  · intro h
    simp [h]
lemma mass_mul_ones (V : Matrix m k ℝ) : (∀ i, mass V i=0) → V * (ones : Matrix k k ℝ) = 0 := by
  intro h
  ext i j
  simp [Matrix.mul_apply,ones,mass] at *
  exact h i
lemma Q_zero_iff_skew (C : Matrix k m ℝ) (V : Matrix m k ℝ) (r weight : ℝ)
    (hw : 0 < weight) (hCC : C * Cᵀ = 1 - r • ones)
    (hCT : Cᵀ * C = 1) (hC : ∀ i : m, ∑ a : k, C a i = 0) :
    Q C V weight = 0 ↔ ∃ A : Matrix m m ℝ, Aᵀ = -A ∧ V = A * Cᵀ := by
  constructor
  · intro hz
    have h1 := mass_nonneg V
    have h2 := squareSum_nonneg (L C V)
    unfold Q at hz
    have hz1 : (∑ i, (mass V i)^2)=0 := by nlinarith
    have hz2 : squareSum (L C V)=0 := by nlinarith
    have hL := (squareSum_eq_zero _).mp hz2
    have hm := mass_mul_ones V ((mass_eq_zero _).mp hz1)
    have hA : (V*C)ᵀ = -(V*C) := by
      unfold L at hL
      exact eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact hL)
    refine ⟨V*C,hA,?_⟩
    rw [Matrix.mul_assoc,hCC, Matrix.mul_sub, Matrix.mul_one, Matrix.mul_smul,hm,smul_zero,sub_zero]
  · rintro ⟨A,hA,rfl⟩
    have hAC : (A*Cᵀ)*C=A := by rw [Matrix.mul_assoc,hCT,Matrix.mul_one]
    have hmass : ∀ i, mass (A*Cᵀ) i = 0 := by
      intro i
      simp only [mass,Matrix.mul_apply,Matrix.transpose_apply]
      rw [Finset.sum_comm]
      simp [← Finset.mul_sum,hC]
    unfold Q L
    rw [hAC,hA,add_neg_cancel,(squareSum_eq_zero _).mpr rfl,(mass_eq_zero _).mpr hmass]
    ring
/-- Block-contrast form: P projects onto block-constant row vectors.
V has already absorbed the blockwise normalization weights. -/
def blockQ (C : Matrix k m ℝ) (P : Matrix k k ℝ) (V : Matrix m k ℝ) : ℝ :=
  squareSum (V*P) + squareSum (L C V)
theorem block_Q_zero_iff_skew (C : Matrix k m ℝ) (P : Matrix k k ℝ)
    (V : Matrix m k ℝ) (hCC : C*Cᵀ = 1-P) (hCT : Cᵀ*C=1)
    (hP : Cᵀ * P = 0) :
    blockQ C P V=0 ↔ ∃ A : Matrix m m ℝ, Aᵀ = -A ∧ V = A*Cᵀ := by
  constructor
  · intro hz
    have h1:=squareSum_nonneg (V*P)
    have h2:=squareSum_nonneg (L C V)
    unfold blockQ at hz
    have hVP : V*P=0 := (squareSum_eq_zero _).mp (by linarith)
    have hL : L C V=0 := (squareSum_eq_zero _).mp (by linarith)
    unfold L at hL
    refine ⟨V*C,eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact hL),?_⟩
    rw [Matrix.mul_assoc,hCC, Matrix.mul_sub, Matrix.mul_one,hVP,sub_zero]
  · rintro ⟨A,hA,rfl⟩
    have hAC : (A*Cᵀ)*C=A := by rw [Matrix.mul_assoc,hCT,Matrix.mul_one]
    have hVP : (A*Cᵀ)*P=0 := by rw [Matrix.mul_assoc,hP,Matrix.mul_zero]
    unfold blockQ L
    rw [hVP,hAC,hA,add_neg_cancel,(squareSum_eq_zero _).mpr rfl,zero_add]
    exact (squareSum_eq_zero _).mpr rfl

def rowDot (C : Matrix k m ℝ) (i j:k) : ℝ := ∑ a:m, C i a * C j a
def T (C : Matrix k m ℝ) (E : Matrix m m ℝ) (i:k) : ℝ :=
  ∑ a:m, ∑ b:m, C i a * E a b * C i b
def adjT (C : Matrix k m ℝ) (z:k→ℝ) : Matrix m m ℝ :=
  fun a b => ∑ j:k, z j * C j a * C j b
theorem T_adjT (C : Matrix k m ℝ) (z : k→ℝ) (i:k) :
    T C (adjT C z) i = ∑ j:k, z j*(rowDot C i j)^2 := by
  unfold T adjT rowDot
  calc
    (∑ a:m, ∑ b:m, C i a * (∑ j:k, z j*C j a*C j b)*C i b)
        = ∑ a:m, ∑ b:m, ∑ j:k, C i a * (z j*C j a*C j b)*C i b := by
          simp_rw [Finset.mul_sum,Finset.sum_mul]
    _ = ∑ a:m, ∑ j:k, ∑ b:m, C i a * (z j*C j a*C j b)*C i b := by
          apply Finset.sum_congr rfl
          intro a _
          exact Finset.sum_comm
    _ = ∑ j:k, ∑ a:m, ∑ b:m, C i a * (z j*C j a*C j b)*C i b := Finset.sum_comm
    _ = ∑ j:k, z j*(∑ a:m,C i a*C j a)^2 := by
          apply Finset.sum_congr rfl
          intro j _
          simp only [pow_two, Finset.sum_mul, Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro a _
          apply Finset.sum_congr rfl
          intro b _
          ring

theorem centered_T_adjT (C : Matrix k m ℝ) (z:k→ℝ) (r:ℝ)
    (hC : ∀ i j:k, rowDot C i j = (if i=j then 1 else 0)-r)
    (hz : ∑ j:k,z j=0) (i:k) :
    T C (adjT C z) i=(1-2*r)*z i := by
  rw [T_adjT]
  simp_rw [hC]
  calc
    (∑ j:k, z j*((if i=j then 1 else 0)-r)^2)
        = ∑ j:k, ((if i=j then (1-2*r)*z j else 0)+r^2*z j) := by
          apply Finset.sum_congr rfl
          intro j _
          split <;> simp_all <;> ring
    _ = (1-2*r)*z i := by
          rw [Finset.sum_add_distrib, ← Finset.mul_sum, hz, mul_zero,add_zero]
          simp

end SimplexNormal
#print axioms SimplexNormal.block_Q_zero_iff_skew
#print axioms SimplexNormal.T_adjT
#print axioms SimplexNormal.centered_T_adjT
#print axioms SimplexNormal.Q_zero_iff_skew
