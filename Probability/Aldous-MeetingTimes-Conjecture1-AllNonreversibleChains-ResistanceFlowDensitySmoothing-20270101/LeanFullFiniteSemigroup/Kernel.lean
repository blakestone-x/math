import MatrixPositive
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def kernel (A : Matrix V V ℝ) (t : ℝ) : Matrix V V ℝ := exp (t • A)

def metzler (A : Matrix V V ℝ) : Prop := ∀i j,i≠j→0≤A i j

theorem shift_exists (A : Matrix V V ℝ) (h : metzler A) :
    ∃ L : ℝ,0≤L ∧ entryNonneg (A+L • 1) := by
  let L:ℝ:=∑ i,|A i i|
  have hL:0≤L:=Finset.sum_nonneg fun _ _=>abs_nonneg _
  refine ⟨L,hL,?_⟩
  intro i j
  rw [Matrix.add_apply,Matrix.smul_apply,Matrix.one_apply]
  by_cases hij : i=j
  · subst j
    simp only [ite_true,smul_eq_mul,mul_one]
    have H : |A i i|≤L:=Finset.single_le_sum (fun k _=>abs_nonneg (A k k)) (Finset.mem_univ i)
    have H': -A i i≤|A i i|:=neg_le_abs _
    linarith
  · simp [hij,h i j hij]

theorem scalar_exp (r : ℝ) :
    exp (r • (1 : Matrix V V ℝ))=Real.exp r • (1 : Matrix V V ℝ) := by
  simpa only [Algebra.algebraMap_eq_smul_one,←Real.exp_eq_exp_ℝ] using
    (NormedSpace.algebraMap_exp_comm (𝔸:=Matrix V V ℝ) r).symm

theorem kernel_shift (A : Matrix V V ℝ) (L t : ℝ) :
    kernel A t=Real.exp (-L*t) • exp (t • (A+L • 1)) := by
  unfold kernel
  have H : t • A=t • (A+L • 1)+(-L*t) • 1 := by
    ext i j
    simp only [Matrix.smul_apply,Matrix.add_apply,smul_eq_mul]
    ring
  rw [H, Matrix.exp_add_of_commute,scalar_exp,Matrix.mul_smul,mul_one]
  unfold Commute SemiconjBy
  simp

omit [Fintype V] [DecidableEq V] in
theorem matrix_smul_nonneg {A : Matrix V V ℝ} {t : ℝ} (ha : entryNonneg A) (ht : 0≤t) :
    entryNonneg (t • A) := fun i j=>mul_nonneg ht (ha i j)

theorem kernel_nonneg (A : Matrix V V ℝ) (ha : metzler A) (t : ℝ) (ht : 0≤t) :
    entryNonneg (kernel A t) := by
  obtain ⟨L,hL,h⟩:=shift_exists A ha
  rw [kernel_shift A L t]
  exact matrix_smul_nonneg (matrix_exp_nonneg _ (matrix_smul_nonneg h ht)) (Real.exp_nonneg _)

theorem kernel_mono (A B : Matrix V V ℝ) (ha : metzler A) (hab : entryLE A B)
    (t : ℝ) (ht : 0≤t) :
    entryLE (kernel A t) (kernel B t) := by
  obtain ⟨L,hL,h⟩:=shift_exists A ha
  rw [kernel_shift A L t,kernel_shift B L t]
  have H : entryLE (t • (A+L • 1)) (t • (B+L • 1)) := by
    intro i j
    simp only [Matrix.smul_apply,Matrix.add_apply,smul_eq_mul]
    exact mul_le_mul_of_nonneg_left (by linarith [hab i j]) ht
  intro i j
  exact mul_le_mul_of_nonneg_left (matrix_exp_mono _ _ (matrix_smul_nonneg h ht) H i j) (Real.exp_nonneg _)

theorem rowMass_pow (A : Matrix V V ℝ) (r : ℝ) (h : ∀i,rowMass A i=r) (n : ℕ) (i : V) :
    rowMass (A^n) i=r^n := by
  induction n with
  | zero => simp [rowMass,Matrix.one_apply]
  | succ n ih =>
    rw [pow_succ,pow_succ,rowMass_mul]
    simp_rw [h,←Finset.sum_mul]
    change rowMass (A^n) i*r=_
    rw [ih]

theorem rowMass_exp (A : Matrix V V ℝ) (r : ℝ) (h : ∀i,rowMass A i=r) (i : V) :
    rowMass (exp A) i=Real.exp r := by
  unfold rowMass
  simp_rw [exp_entries]
  have hs (j : V) : Summable (fun n : ℕ=>((Nat.factorial n:ℝ)⁻¹)*(A^n) i j) :=
    Pi.summable.mp (Pi.summable.mp (exp_series_summable A) i) j
  rw [←Summable.tsum_finsetSum (fun j _=>hs j)]
  simp_rw [←Finset.mul_sum]
  change (∑' n : ℕ,((Nat.factorial n:ℝ)⁻¹)*rowMass (A^n) i)=_
  simp_rw [rowMass_pow A r h]
  rw [Real.exp_eq_exp_ℝ,NormedSpace.exp_eq_tsum ℝ]
  rfl

omit [DecidableEq V] in
theorem rowMass_smul (A : Matrix V V ℝ) (a : ℝ) (i : V) :
    rowMass (a • A) i=a*rowMass A i := by
  simp [rowMass,Matrix.smul_apply,smul_eq_mul,Finset.mul_sum]

omit [DecidableEq V] in
theorem rowMass_add (A B : Matrix V V ℝ) (i : V) :
    rowMass (A+B) i=rowMass A i+rowMass B i := by
  simp [rowMass,Matrix.add_apply,Finset.sum_add_distrib]

theorem rowMass_one (i : V) : rowMass (1:Matrix V V ℝ) i=1 := by simp [rowMass,Matrix.one_apply]

theorem kernel_stochastic (A : Matrix V V ℝ) (ha : metzler A) (hzero : ∀i,rowMass A i=0)
    (t : ℝ) (ht : 0≤t) : stochastic (kernel A t) := by
  refine ⟨kernel_nonneg A ha t ht,?_⟩
  intro i
  unfold kernel
  have H (i : V) : rowMass (t • A) i=0 := by rw [rowMass_smul,hzero,mul_zero]
  rw [rowMass_exp _ 0 H,Real.exp_zero]

theorem kernel_zero (A : Matrix V V ℝ) : kernel A 0=1 := by simp [kernel]

theorem kernel_add (A : Matrix V V ℝ) (t s : ℝ) :
    kernel A (t+s)=kernel A t*kernel A s := by
  unfold kernel
  rw [add_smul,Matrix.exp_add_of_commute]
  exact ((Commute.refl A).smul_left t).smul_right s

end AldousSemigroup

#print axioms AldousSemigroup.shift_exists
#print axioms AldousSemigroup.scalar_exp
#print axioms AldousSemigroup.kernel_shift
#print axioms AldousSemigroup.matrix_smul_nonneg
#print axioms AldousSemigroup.kernel_nonneg
#print axioms AldousSemigroup.kernel_mono
#print axioms AldousSemigroup.rowMass_pow
#print axioms AldousSemigroup.rowMass_exp
#print axioms AldousSemigroup.rowMass_smul
#print axioms AldousSemigroup.rowMass_add
#print axioms AldousSemigroup.rowMass_one
#print axioms AldousSemigroup.kernel_stochastic
#print axioms AldousSemigroup.kernel_zero
#print axioms AldousSemigroup.kernel_add
