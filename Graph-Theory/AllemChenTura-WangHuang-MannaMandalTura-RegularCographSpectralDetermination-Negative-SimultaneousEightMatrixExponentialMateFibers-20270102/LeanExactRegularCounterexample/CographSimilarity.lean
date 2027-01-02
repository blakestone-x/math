import CographMarked
open scoped Matrix
namespace RegularCograph
def v (x : V) : ℚ := if x.1 = 1 then 1 else if x.1 = 2 then -1 else 0
def w (x : V) : ℚ := if x.1 = 0 then 12 else if x.1 = 1 then 2 else if x.1 = 2 then -2 else -12
def K : Matrix V V ℚ := Matrix.vecMulVec v v
def U : Matrix V V ℚ := 1 - (1/12:ℚ) • K
def A (r : Bool) : Matrix V V ℚ := (graph r).adjMatrix ℚ
theorem A_apply (r : Bool) (x y : V) : A r x y = if adj r x y then 1 else 0 := by
  rfl
theorem v_dot_v : dotProduct v v = 24 := by
  unfold dotProduct
  rw [Fintype.sum_prod_type, sum4]
  norm_num [v, Fin.ext_iff]
theorem v_dot_w : dotProduct v w = 48 := by
  unfold dotProduct
  rw [Fintype.sum_prod_type, sum4]
  norm_num [v,w, Fin.ext_iff]
theorem v_sum : ∑ x : V, v x = 0 := by
  rw [Fintype.sum_prod_type,sum4]
  norm_num [v, Fin.ext_iff]
theorem local_sum_rat (b : Fin 4) (i : Fin 12) :
    (∑ j : Fin 12, if localAdj b i j then (1:ℚ) else 0) = 2 := by
  exact_mod_cast local_sum b i
theorem AP_mul_v : A false *ᵥ v = w := by
  funext x
  rcases x with ⟨b,i⟩
  change (∑ y : V, A false (b,i) y * v y) = w (b,i)
  rw [Fintype.sum_prod_type,sum4]
  fin_cases b <;> norm_num [A_apply, adj, mateP, v, w, Fin.ext_iff, -Finset.sum_boole, Finset.sum_neg_distrib, local_sum_rat]
theorem AP_sym : (A false)ᵀ = A false := by
  ext i j
  simp [A_apply, Matrix.transpose_apply, adj_sym]
theorem K_mul_K : K*K = (24:ℚ) • K := by
  unfold K
  rw [Matrix.vecMulVec_mul_vecMulVec, v_dot_v, Matrix.vecMulVec_smul]
theorem U_sq : U * U = 1 := by
  simp only [U, Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, Matrix.mul_one,
    Matrix.smul_mul, Matrix.mul_smul, K_mul_K]
  ext i j
  simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
  ring
theorem v_mul_AP : v ᵥ* A false = w := by
  funext x
  rw [← AP_mul_v]
  simp only [Matrix.vecMul, Matrix.mulVec, dotProduct]
  apply Finset.sum_congr rfl
  intro y hy
  rw [mul_comm]
  congr 1
  exact congrArg (fun M : Matrix V V ℚ => M x y) AP_sym
theorem U_sym : Uᵀ = U := by
  ext i j
  simp [U,K,Matrix.transpose_apply,Matrix.vecMulVec_apply,Matrix.one_apply,eq_comm,mul_comm]
theorem K_AP : K * A false = Matrix.vecMulVec v w := by
  rw [K,Matrix.vecMulVec_mul,v_mul_AP]
theorem AP_K : A false * K = Matrix.vecMulVec w v := by
  rw [K,Matrix.mul_vecMulVec,AP_mul_v]
theorem K_AP_K : K * A false * K = (48:ℚ) • K := by
  rw [K_AP,K,Matrix.vecMulVec_mul_vecMulVec]
  have hw : dotProduct w v = 48 := by rw [dotProduct_comm, v_dot_w]
  rw [hw]
  ext i j
  simp [Matrix.vecMulVec_apply, mul_left_comm]
theorem conjugate_expand :
    U * A false * U =
      A false - (1/12:ℚ) • Matrix.vecMulVec v w -
      (1/12:ℚ) • Matrix.vecMulVec w v + (1/3:ℚ) • K := by
  simp only [U,Matrix.sub_mul,Matrix.mul_sub,Matrix.one_mul,Matrix.mul_one,
    Matrix.smul_mul,Matrix.mul_smul,K_AP,AP_K]
  have hk : Matrix.vecMulVec v w * K = (48:ℚ) • K := by rw [←K_AP,K_AP_K]
  rw [hk]
  ext i j
  simp only [Matrix.sub_apply,Matrix.add_apply,Matrix.smul_apply,smul_eq_mul]
  ring
theorem conjugate_PR : U * A false * U = A true := by
  rw [conjugate_expand]
  ext x y
  rcases x with ⟨b,i⟩
  rcases y with ⟨c,j⟩
  fin_cases b <;> fin_cases c <;>
    norm_num [A_apply, adj, mateP,mateR, v,w,K,Fin.ext_iff,Matrix.vecMulVec_apply,
      Matrix.add_apply, Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul] <;> ring
end RegularCograph
#print axioms RegularCograph.A_apply
#print axioms RegularCograph.v_dot_v
#print axioms RegularCograph.v_dot_w
#print axioms RegularCograph.v_sum
#print axioms RegularCograph.local_sum_rat
#print axioms RegularCograph.AP_mul_v
#print axioms RegularCograph.AP_sym
#print axioms RegularCograph.K_mul_K
#print axioms RegularCograph.U_sq
#print axioms RegularCograph.v_mul_AP
#print axioms RegularCograph.U_sym
#print axioms RegularCograph.K_AP
#print axioms RegularCograph.AP_K
#print axioms RegularCograph.K_AP_K
#print axioms RegularCograph.conjugate_expand
#print axioms RegularCograph.conjugate_PR
