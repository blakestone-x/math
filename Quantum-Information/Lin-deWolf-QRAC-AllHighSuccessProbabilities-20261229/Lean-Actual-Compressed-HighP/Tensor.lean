import Code
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder Kronecker BigOperators
variable {n m Y Z : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]

noncomputable def tensorDensity (ρ : Density n) (σ : Density m) : Density (n×m) where
  mat := ρ.mat ⊗ₖ σ.mat
  psd := ρ.psd.kronecker σ.psd
  trace_one := by rw [trace_kronecker,ρ.trace_one,σ.trace_one,mul_one]

omit [DecidableEq n] [DecidableEq m] in theorem tensor_prob (A C : Matrix n n ℂ) (B D : Matrix m m ℂ) :
    (A⊗ₖB)*(C⊗ₖD)=(A*C)⊗ₖ(B*D) := (mul_kronecker_mul A C B D).symm

omit [DecidableEq n] in theorem tensor_prob_left (A : Matrix n n ℂ) (ρ : Density n) (σ : Density m) :
    prob (A⊗ₖ(1:Matrix m m ℂ)) (tensorDensity ρ σ).mat=prob A ρ.mat := by
  unfold prob tensorDensity
  dsimp
  rw [tensor_prob,trace_kronecker,one_mul,σ.trace_one,mul_one]

omit [DecidableEq m] in theorem tensor_prob_right (B : Matrix m m ℂ) (ρ : Density n) (σ : Density m) :
    prob ((1:Matrix n n ℂ)⊗ₖB) (tensorDensity ρ σ).mat=prob B σ.mat := by
  unfold prob tensorDensity
  dsimp
  rw [tensor_prob,trace_kronecker,one_mul,ρ.trace_one,one_mul]

variable [Fintype Y] [Fintype Z]

def tensorLeftPOVM (Q : POVM n Y) : POVM (n×m) Y where
  effect y := Q.effect y⊗ₖ(1:Matrix m m ℂ)
  psd y := (Q.psd y).kronecker PosSemidef.one
  total := by
    rw [←one_kronecker_one (α:=ℂ) (m:=n) (n:=m)]
    ext i j
    have he:=congrArg (fun A:Matrix n n ℂ=>A i.1 j.1) Q.total
    simp only [Matrix.sum_apply,kroneckerMap_apply,←Finset.sum_mul]
    congr 1
    simpa [Matrix.sum_apply] using he

def tensorRightPOVM (Q : POVM m Y) : POVM (n×m) Y where
  effect y := (1:Matrix n n ℂ)⊗ₖQ.effect y
  psd y := PosSemidef.one.kronecker (Q.psd y)
  total := by
    rw [←one_kronecker_one (α:=ℂ) (m:=n) (n:=m)]
    ext i j
    have he:=congrArg (fun A:Matrix m m ℂ=>A i.2 j.2) Q.total
    simp only [Matrix.sum_apply,kroneckerMap_apply,←Finset.mul_sum]
    congr 1
    simpa [Matrix.sum_apply] using he

theorem tensor_left_error (Q : POVM n Y) (ρ : Density n) (σ : Density m)
    (bad : Y→Prop) [DecidablePred bad] :
    eventError (tensorLeftPOVM (m:=m) Q) (tensorDensity ρ σ) bad=eventError Q ρ bad := by
  unfold eventError tensorLeftPOVM
  apply Finset.sum_congr rfl
  intro y _
  exact tensor_prob_left (Q.effect y) ρ σ

theorem tensor_right_error (Q : POVM m Y) (ρ : Density n) (σ : Density m)
    (bad : Y→Prop) [DecidablePred bad] :
    eventError (tensorRightPOVM (n:=n) Q) (tensorDensity ρ σ) bad=eventError Q σ bad := by
  unfold eventError tensorRightPOVM
  apply Finset.sum_congr rfl
  intro y _
  exact tensor_prob_right (Q.effect y) ρ σ

-- For sigma=UᴴU, columns of K_j embed the first system with a vector
-- equal to the conjugate of row j of U on the second system.
noncomputable def sliceK (U : Matrix m m ℂ) (j : m) : Matrix (n×m) n ℂ :=
  fun a b=>if a.1=b then star (U j a.2) else 0

omit [Fintype m] [DecidableEq m] in theorem sliceK_mul_apply (U : Matrix m m ℂ) (A : Matrix n n ℂ) (j : m) (i : n×m) (b : n) :
    (sliceK (n:=n) U j * A) i b=star (U j i.2)*A i.1 b := by
  classical
  rw [Matrix.mul_apply]
  simp [sliceK,ite_mul]

omit [Fintype n] [Fintype m] [DecidableEq m] in
theorem sliceK_conj_apply (U : Matrix m m ℂ) (j : m) (i : n) (b : n×m) :
    ((sliceK (n:=n) U j)ᴴ) i b=if b.1=i then U j b.2 else 0 := by
  rw [conjTranspose_apply,sliceK]
  split_ifs <;> simp

omit [Fintype m] [DecidableEq m] in
theorem sliceK_mul_conj_apply (U : Matrix m m ℂ) (A : Matrix n n ℂ) (j : m) (i b : n×m) :
    (sliceK (n:=n) U j * A * (sliceK (n:=n) U j)ᴴ) i b=
      A i.1 b.1* (star (U j i.2)*U j b.2) := by
  classical
  rw [Matrix.mul_apply]
  simp_rw [sliceK_mul_apply,sliceK_conj_apply]
  rw [Finset.sum_eq_single b.1]
  · simp; ring
  · intro x _ hne
    rw [if_neg (Ne.symm hne),mul_zero]
  · simp

omit [DecidableEq m] in theorem sliceK_tensor_sum (U : Matrix m m ℂ) (A : Matrix n n ℂ) :
    (∑ j:m,sliceK (n:=n) U j*A*(sliceK (n:=n) U j)ᴴ)=A⊗ₖ(Uᴴ*U) := by
  ext i b
  simp only [Matrix.sum_apply,sliceK_mul_conj_apply,←Finset.mul_sum,kroneckerMap_apply]
  rw [Matrix.mul_apply]
  rfl

omit [DecidableEq m] in theorem sliceK_norm_apply (U : Matrix m m ℂ) (j : m) (i b : n) :
    ((sliceK (n:=n) U j)ᴴ*sliceK (n:=n) U j) i b =
      if i=b then ∑ z:m,U j z*star (U j z) else 0 := by
  classical
  rw [Matrix.mul_apply,Fintype.sum_prod_type]
  simp_rw [sliceK_conj_apply,sliceK]
  by_cases h:i=b
  · subst b
    rw [if_pos rfl,Finset.sum_eq_single i]
    · simp
    · intro x _ hne
      simp [hne]
    · simp
  · rw [if_neg h]
    apply Finset.sum_eq_zero
    intro x _
    apply Finset.sum_eq_zero
    intro z _
    by_cases hxi:x=i
    · subst x; simp [h]
    · simp [hxi]

omit [DecidableEq m] in theorem sliceK_total (U : Matrix m m ℂ) (hU : (Uᴴ*U).trace=1) :
    (∑ j:m,(sliceK (n:=n) U j)ᴴ*sliceK (n:=n) U j)=1 := by
  ext i b
  simp only [Matrix.sum_apply,sliceK_norm_apply]
  by_cases h:i=b
  · subst b
    simp only [if_true,Matrix.one_apply_eq]
    rw [Matrix.trace_mul_comm] at hU
    simpa [Matrix.trace,Matrix.mul_apply,conjTranspose_apply] using hU
  · simp [h]

noncomputable def sliceEffect (U : Matrix m m ℂ) (Q : Matrix (n×m) (n×m) ℂ) : Matrix n n ℂ :=
  ∑ j:m,(sliceK (n:=n) U j)ᴴ*Q*sliceK (n:=n) U j

omit [DecidableEq m] in theorem sliceEffect_psd (U : Matrix m m ℂ) (Q : Matrix (n×m) (n×m) ℂ) (hQ : Q.PosSemidef) :
    (sliceEffect U Q).PosSemidef :=
  posSemidef_sum _ (fun j _=>hQ.conjTranspose_mul_mul_same (sliceK U j))

theorem sliceEffect_one (U : Matrix m m ℂ) (hU : (Uᴴ*U).trace=1) :
    sliceEffect (n:=n) U 1=1 := by
  unfold sliceEffect
  have he : ∀ j:m,(sliceK (n:=n) U j)ᴴ*(1:Matrix (n×m) (n×m) ℂ)=(sliceK (n:=n) U j)ᴴ := fun _=>Matrix.mul_one _
  simp_rw [he]
  exact sliceK_total U hU

omit [DecidableEq m] in theorem sliceEffect_sum (U : Matrix m m ℂ) (Q : Y→Matrix (n×m) (n×m) ℂ) :
    sliceEffect U (∑ y,Q y)=∑ y,sliceEffect U (Q y) := by
  simp only [sliceEffect,Matrix.mul_sum,Matrix.sum_mul]
  exact Finset.sum_comm

omit [DecidableEq m] in theorem slice_trace (U : Matrix m m ℂ) (Q : Matrix (n×m) (n×m) ℂ) (A : Matrix n n ℂ) :
    (sliceEffect U Q*A).trace=(Q*(A⊗ₖ(Uᴴ*U))).trace := by
  rw [sliceEffect,Matrix.sum_mul,Matrix.trace_sum,←sliceK_tensor_sum U A,Matrix.mul_sum,Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [Matrix.mul_assoc (sliceK U j)ᴴ Q,Matrix.mul_assoc (sliceK U j)ᴴ (Q*sliceK U j),Matrix.trace_mul_comm]
  congr 1
  simp only [Matrix.mul_assoc]

noncomputable def slicePOVM (U : Matrix m m ℂ) (hU : (Uᴴ*U).trace=1) (Q : POVM (n×m) Y) : POVM n Y where
  effect y := sliceEffect U (Q.effect y)
  psd y := sliceEffect_psd U _ (Q.psd y)
  total := by rw [←sliceEffect_sum,Q.total,sliceEffect_one U hU]

omit [DecidableEq m] in theorem slice_prob (ρ : Density n) (σ : Density m) (U : Matrix m m ℂ) (hU : σ.mat=Uᴴ*U)
    (Q : Matrix (n×m) (n×m) ℂ) :
    prob (sliceEffect U Q) ρ.mat=prob Q (tensorDensity ρ σ).mat := by
  unfold prob tensorDensity
  dsimp
  rw [slice_trace,hU]

end QRAC

#print axioms QRAC.tensorDensity
#print axioms QRAC.tensor_prob
#print axioms QRAC.tensor_prob_left
#print axioms QRAC.tensor_prob_right
#print axioms QRAC.tensorLeftPOVM
#print axioms QRAC.tensorRightPOVM
#print axioms QRAC.tensor_left_error
#print axioms QRAC.tensor_right_error
#print axioms QRAC.sliceK
#print axioms QRAC.sliceK_mul_apply
#print axioms QRAC.sliceK_conj_apply
#print axioms QRAC.sliceK_mul_conj_apply
#print axioms QRAC.sliceK_tensor_sum
#print axioms QRAC.sliceK_norm_apply
#print axioms QRAC.sliceK_total
#print axioms QRAC.sliceEffect
#print axioms QRAC.sliceEffect_psd
#print axioms QRAC.sliceEffect_one
#print axioms QRAC.sliceEffect_sum
#print axioms QRAC.slice_trace
#print axioms QRAC.slicePOVM
#print axioms QRAC.slice_prob
