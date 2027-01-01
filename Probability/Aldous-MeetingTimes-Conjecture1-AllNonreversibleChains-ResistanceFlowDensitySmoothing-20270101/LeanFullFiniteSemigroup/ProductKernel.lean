import DensityKernel
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]

def leftLift (A : Matrix V V ℝ) : Matrix (V×V) (V×V) ℝ :=
  fun i j=>if i.2=j.2 then A i.1 j.1 else 0

def rightLift (A : Matrix V V ℝ) : Matrix (V×V) (V×V) ℝ :=
  fun i j=>if i.1=j.1 then A i.2 j.2 else 0

noncomputable def productMatrix (A : Matrix V V ℝ) : Matrix (V×V) (V×V) ℝ :=
  leftLift A+rightLift A

omit [Fintype V] in
theorem leftLift_one : leftLift (1:Matrix V V ℝ)=1 := by
  ext i j
  obtain ⟨a,b⟩:=i
  obtain ⟨c,d⟩:=j
  simp only [leftLift,Matrix.one_apply,Prod.mk.injEq]
  split_ifs <;> simp_all

omit [Fintype V] in
theorem rightLift_one : rightLift (1:Matrix V V ℝ)=1 := by
  ext i j
  obtain ⟨a,b⟩:=i
  obtain ⟨c,d⟩:=j
  simp only [rightLift,Matrix.one_apply,Prod.mk.injEq]
  split_ifs <;> simp_all

theorem leftLift_mul (A B : Matrix V V ℝ) : leftLift (A*B)=leftLift A*leftLift B := by
  ext i j
  rw [Matrix.mul_apply,Fintype.sum_prod_type]
  unfold leftLift
  rw [Matrix.mul_apply]
  by_cases H : i.2=j.2
  · simp [H,ite_mul,mul_ite]
  · simp [H,ite_mul,mul_ite]

theorem rightLift_mul (A B : Matrix V V ℝ) : rightLift (A*B)=rightLift A*rightLift B := by
  ext i j
  rw [Matrix.mul_apply,Fintype.sum_prod_type_right]
  unfold rightLift
  rw [Matrix.mul_apply]
  by_cases H : i.1=j.1
  · simp [H,ite_mul,mul_ite]
  · simp [H,ite_mul,mul_ite]

theorem leftLift_pow (A : Matrix V V ℝ) (n : ℕ) : leftLift (A^n)=leftLift A^n := by
  induction n with
  | zero => simp [leftLift_one]
  | succ n ih => rw [pow_succ,pow_succ,leftLift_mul,ih]

theorem rightLift_pow (A : Matrix V V ℝ) (n : ℕ) : rightLift (A^n)=rightLift A^n := by
  induction n with
  | zero => simp [rightLift_one]
  | succ n ih => rw [pow_succ,pow_succ,rightLift_mul,ih]

theorem leftLift_exp (A : Matrix V V ℝ) : exp (leftLift A)=leftLift (exp A) := by
  ext i j
  rw [exp_entries]
  simp_rw [←leftLift_pow,leftLift]
  by_cases h : i.2=j.2
  · simp only [h,if_true]
    rw [exp_entries]
  · simp [h]

theorem rightLift_exp (A : Matrix V V ℝ) : exp (rightLift A)=rightLift (exp A) := by
  ext i j
  rw [exp_entries]
  simp_rw [←rightLift_pow,rightLift]
  by_cases h : i.1=j.1
  · simp only [h,if_true]
    rw [exp_entries]
  · simp [h]

theorem left_right_mul (A B : Matrix V V ℝ) (i j : V×V) :
    (leftLift A*rightLift B) i j=A i.1 j.1*B i.2 j.2 := by
  rw [Matrix.mul_apply,Fintype.sum_prod_type]
  simp [leftLift,rightLift,ite_mul,mul_ite]

theorem right_left_mul (A B : Matrix V V ℝ) (i j : V×V) :
    (rightLift B*leftLift A) i j=A i.1 j.1*B i.2 j.2 := by
  rw [Matrix.mul_apply,Fintype.sum_prod_type]
  simp [leftLift,rightLift,mul_ite,mul_comm]

theorem left_right_commute (A B : Matrix V V ℝ) : Commute (leftLift A) (rightLift B) := by
  ext i j
  rw [left_right_mul,right_left_mul]

omit [Fintype V] in
theorem leftLift_smul (A : Matrix V V ℝ) (t : ℝ) : t • leftLift A=leftLift (t • A) := by
  ext i j
  simp [leftLift]

omit [Fintype V] in
theorem rightLift_smul (A : Matrix V V ℝ) (t : ℝ) : t • rightLift A=rightLift (t • A) := by
  ext i j
  simp [rightLift]

theorem product_kernel (A : Matrix V V ℝ) (t : ℝ) (i j : V×V) :
    kernel (productMatrix A) t i j=kernel A t i.1 j.1*kernel A t i.2 j.2 := by
  unfold kernel productMatrix
  rw [smul_add,leftLift_smul,rightLift_smul,Matrix.exp_add_of_commute _ _ (left_right_commute _ _),
    leftLift_exp,rightLift_exp,left_right_mul]

omit [Fintype V] in
theorem productMatrix_metzler (A : Matrix V V ℝ) (h : metzler A) :
    metzler (productMatrix A) := by
  intro i j hij
  have H : ¬(i.1=j.1 ∧ i.2=j.2) := fun he=>hij (Prod.ext he.1 he.2)
  unfold productMatrix
  rw [Matrix.add_apply]
  unfold leftLift rightLift
  split_ifs with h1 h2 h3
  · exact False.elim (H ⟨h2,h1⟩)
  · simp [h i.1 j.1 h2]
  · simp [h i.2 j.2 h1]
  · norm_num

end AldousSemigroup

#print axioms AldousSemigroup.leftLift_one
#print axioms AldousSemigroup.rightLift_one
#print axioms AldousSemigroup.leftLift_mul
#print axioms AldousSemigroup.rightLift_mul
#print axioms AldousSemigroup.leftLift_pow
#print axioms AldousSemigroup.rightLift_pow
#print axioms AldousSemigroup.leftLift_exp
#print axioms AldousSemigroup.rightLift_exp
#print axioms AldousSemigroup.left_right_mul
#print axioms AldousSemigroup.right_left_mul
#print axioms AldousSemigroup.left_right_commute
#print axioms AldousSemigroup.leftLift_smul
#print axioms AldousSemigroup.rightLift_smul
#print axioms AldousSemigroup.product_kernel
#print axioms AldousSemigroup.productMatrix_metzler
