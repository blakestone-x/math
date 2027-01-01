import Core
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def oneBlock (a : ℚ) : Matrix Unit Unit ℚ := fun _ _ => a
def ldlLower (b : Matrix ι Unit ℚ) : Matrix (Unit⊕ι) (Unit⊕ι) ℚ := fromBlocks 1 0 b 1
def schur (a : ℚ) (b : Matrix ι Unit ℚ) (D : Matrix ι ι ℚ) : Matrix ι ι ℚ := D-a⁻¹ • (b*bᵀ)
theorem lower_mul_inv (b : Matrix ι Unit ℚ) : ldlLower b * ldlLower (-b)=1 := by
  simp [ldlLower,fromBlocks_multiply,fromBlocks_one]
theorem lower_vec_inj (b : Matrix ι Unit ℚ) : Function.Injective (ldlLower b).vecMul := by
  intro x y h
  have he := congrArg (fun z => z ᵥ* ldlLower (-b)) h
  change (x ᵥ* ldlLower b) ᵥ* ldlLower (-b) = (y ᵥ* ldlLower b) ᵥ* ldlLower (-b) at he
  simpa only [vecMul_vecMul,lower_mul_inv,vecMul_one] using he
theorem ldl_factor_step (a : ℚ) (ha : a≠0) (b : Matrix ι Unit ℚ) (D : Matrix ι ι ℚ) :
    fromBlocks (oneBlock a) bᵀ b D =
      ldlLower (a⁻¹•b) * fromBlocks (oneBlock a) 0 0 (schur a b D) * (ldlLower (a⁻¹•b))ᵀ := by
  have ha1 : oneBlock a = a • (1 : Matrix Unit Unit ℚ) := by ext i j; cases i; cases j; simp [oneBlock]
  rw [ha1]
  simp only [ldlLower,fromBlocks_transpose,fromBlocks_multiply,transpose_one,transpose_zero,
    transpose_smul,Matrix.mul_zero,Matrix.zero_mul,Matrix.mul_one,Matrix.one_mul,zero_add,add_zero,
    Matrix.mul_smul,Matrix.smul_mul,smul_smul,inv_mul_cancel₀ ha,mul_inv_cancel₀ ha,one_smul]
  simp [schur]
theorem ldl_schur_positive (a : ℚ) (ha : a≠0) (b : Matrix ι Unit ℚ) (D : Matrix ι ι ℚ)
    (hM : (fromBlocks (oneBlock a) bᵀ b D).PosDef) :
    (schur a b D).PosDef := by
  let L := ldlLower (a⁻¹•b)
  let U := ldlLower (-(a⁻¹•b))
  have hUL : U*L=1 := by
    dsimp [U,L]
    exact (by simpa using lower_mul_inv (-(a⁻¹•b)))
  have hLU : L*U=1 := lower_mul_inv _
  have hU : Function.Injective U.vecMul := lower_vec_inj _
  have hp := hM.mul_mul_conjTranspose_same hU
  have hEq : U * fromBlocks (oneBlock a) bᵀ b D * Uᴴ = fromBlocks (oneBlock a) 0 0 (schur a b D) := by
    rw [ldl_factor_step a ha b D]
    have htr : Uᴴ = Uᵀ := by ext i j; simp
    rw [htr]
    calc
      _ = (U*L)*fromBlocks (oneBlock a) 0 0 (schur a b D)*(Lᵀ*Uᵀ) := by simp [L,Matrix.mul_assoc]
      _ = _ := by rw [hUL,← transpose_mul,hUL,transpose_one,Matrix.one_mul,Matrix.mul_one]
  rw [hEq] at hp
  have h := hp.submatrix (e:=Sum.inr) Sum.inr_injective
  exact h
omit [Fintype ι] [DecidableEq ι] in
theorem ldl_top_pivot_positive (a : ℚ) (b : Matrix ι Unit ℚ) (D : Matrix ι ι ℚ)
    (hM : (fromBlocks (oneBlock a) bᵀ b D).PosDef) : 0<a := by
  have hp : (oneBlock a).PosDef := hM.submatrix (e:=Sum.inl) Sum.inl_injective
  have h := hp.dotProduct_mulVec_pos (x:=fun _ : Unit => (1:ℚ)) (by intro h; have := congrFun h (); norm_num at this)
  simpa [oneBlock,dotProduct,Matrix.mulVec] using h
end RationalProjection
#print axioms RationalProjection.oneBlock
#print axioms RationalProjection.ldlLower
#print axioms RationalProjection.schur
#print axioms RationalProjection.lower_mul_inv
#print axioms RationalProjection.lower_vec_inj
#print axioms RationalProjection.ldl_factor_step
#print axioms RationalProjection.ldl_schur_positive
#print axioms RationalProjection.ldl_top_pivot_positive
