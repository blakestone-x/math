import FourSquares
import LDLStep
import AugmentRank
open Matrix
open scoped BigOperators
namespace RationalProjection
theorem rational_PD_gram_fin (n : ℕ) (M : Matrix (Fin n) (Fin n) ℚ) (hM : M.PosDef) :
    ∃ Y : Matrix (Fin n) (Fin (4*n)) ℚ, Y*Yᵀ=M := by
  induction n with
  | zero => exact ⟨0,Subsingleton.elim _ _⟩
  | succ n ih =>
    let e : Unit ⊕ Fin n ≃ Fin (n+1) := Fintype.equivOfCardEq (by simp; omega)
    let N := M.submatrix e e
    have hN : N.PosDef := hM.submatrix e.injective
    let a := N (Sum.inl ()) (Sum.inl ())
    let b : Matrix (Fin n) Unit ℚ := fun i j => N (Sum.inr i) (Sum.inl j)
    let D : Matrix (Fin n) (Fin n) ℚ := N.submatrix Sum.inr Sum.inr
    have hs : ∀ i j, N i j=N j i := by
      intro i j
      have h := congrFun (congrFun hN.isHermitian.eq j) i
      simpa using h
    have hEq : N=fromBlocks (oneBlock a) bᵀ b D := by
      ext i j
      rcases i with i|i <;> rcases j with j|j
      · cases i; cases j; rfl
      · exact hs _ _
      · rfl
      · rfl
    rw [hEq] at hN
    have ha := ldl_top_pivot_positive a b D hN
    obtain ⟨Y,hY⟩ := ih (schur a b D) (ldl_schur_positive a ha.ne' b D hN)
    obtain ⟨u,hu⟩ := rat_four_array a ha.le
    let A : Matrix Unit (Fin 4) ℚ := fun _ => u
    have hA : A*Aᵀ=oneBlock a := by
      ext i j
      cases i; cases j
      simpa [A,Matrix.mul_apply,oneBlock,pow_two] using hu
    let F : Matrix (Unit⊕Fin n) (Fin 4⊕Fin (4*n)) ℚ := fromBlocks A 0 0 Y
    have hF : F*Fᵀ=fromBlocks (oneBlock a) 0 0 (schur a b D) := by
      simp [F,fromBlocks_multiply,fromBlocks_transpose,hA,hY]
    let L := ldlLower (a⁻¹•b)
    let G := L*F
    have hG : G*Gᵀ=N := by
      calc
        _=L*(F*Fᵀ)*Lᵀ := by simp [G,transpose_mul,Matrix.mul_assoc]
        _=N := by rw [hF,hEq,ldl_factor_step a ha.ne' b D]
    let f : Fin (4*(n+1)) ≃ Fin 4⊕Fin (4*n) := Fintype.equivOfCardEq (by simp; omega)
    refine ⟨G.submatrix e.symm f,?_⟩
    rw [transpose_submatrix,submatrix_mul_equiv,hG]
    ext i j
    simp [N,Matrix.submatrix_apply]
end RationalProjection
namespace RationalProjection
theorem rational_PD_gram {ι : Type*} [Fintype ι] (M : Matrix ι ι ℚ) (hM : M.PosDef) :
    ∃ Y : Matrix ι (Fin (4*Fintype.card ι)) ℚ, Y*Yᵀ=M := by
  let e := Fintype.equivFin ι
  obtain ⟨Y,hY⟩ := rational_PD_gram_fin (Fintype.card ι) (M.submatrix e.symm e.symm) (hM.submatrix e.symm.injective)
  refine ⟨Y.submatrix e id,?_⟩
  have h := submatrix_mul_equiv Y Yᵀ e (Equiv.refl _) e
  rw [hY] at h
  simpa [← transpose_submatrix,Matrix.submatrix_apply] using h
theorem rank_augmentation_to {ι : Type*} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (r : ℕ) (hlo : M.rank≤r) (hhi : r≤Fintype.card ι) :
    ∃ N : Matrix ι ι ℚ, N.PosSemidef ∧ N.rank=r ∧ ∀ i j, i≠j → N i j=M i j := by
  have aux : ∀ k (A : Matrix ι ι ℚ), A.PosSemidef → A.rank+k≤Fintype.card ι →
    ∃ N : Matrix ι ι ℚ, N.PosSemidef ∧ N.rank=A.rank+k ∧ ∀ i j, i≠j → N i j=A i j := by
    intro k
    induction k with
    | zero => intro A hA _; exact ⟨A,hA,by simp,fun _ _ _=>rfl⟩
    | succ k ih =>
      intro A hA hsize
      obtain ⟨i,hr,hp,hOff⟩ := rational_psd_rank_augmentation A hA (by omega)
      obtain ⟨N,hN,hR,hE⟩ := ih (A+single i i 1) hp (by omega)
      exact ⟨N,hN,by omega,fun a b hab => (hE a b hab).trans (hOff a b hab)⟩
  obtain ⟨N,hN,hR,hs⟩ := aux (r-M.rank) M hM (by omega)
  exact ⟨N,hN,by omega,hs⟩
end RationalProjection
#print axioms RationalProjection.rational_PD_gram_fin
#print axioms RationalProjection.rational_PD_gram
#print axioms RationalProjection.rank_augmentation_to
