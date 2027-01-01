import Join
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem rational_PSD_gram (M : Matrix ι ι ℚ) (hM : M.PosSemidef) :
    ∃ Y : Matrix ι (Fin (4*M.rank)) ℚ, Y*Yᵀ=M := by
  obtain ⟨a,_,hK,hMZ⟩ := arbitrary_psd_principal_compression M hM
  let K := M.submatrix a a
  let Z := M.submatrix a id
  change K.PosDef at hK
  change M=Zᵀ*K⁻¹*Z at hMZ
  obtain ⟨Y,hY⟩ := rational_PD_gram_fin M.rank K⁻¹ hK.inv
  refine ⟨Zᵀ*Y,?_⟩
  calc
    _=Zᵀ*(Y*Yᵀ)*Z := by simp [transpose_mul,Matrix.mul_assoc]
    _=M := by rw [hY,← hMZ]
theorem rational_real_psd_iff (M : Matrix ι ι ℚ) :
    M.PosSemidef ↔ (M.map (Rat.castHom ℝ)).PosSemidef := by
  constructor
  · intro h
    obtain ⟨Y,hY⟩ := rational_PSD_gram M h
    have hmap : (Y.map (Rat.castHom ℝ))*(Y.map (Rat.castHom ℝ))ᵀ=M.map (Rat.castHom ℝ) := by
      have hh := congrArg (fun X : Matrix ι ι ℚ => X.map (Rat.castHom ℝ)) hY
      change (Y*Yᵀ).map (Rat.castHom ℝ)=M.map (Rat.castHom ℝ) at hh
      rw [Matrix.map_mul] at hh
      exact hh
    rw [← hmap]
    simpa using (Matrix.posSemidef_self_mul_conjTranspose (Y.map (Rat.castHom ℝ)))
  · intro h
    refine Matrix.posSemidef_iff_dotProduct_mulVec.mpr ⟨?_,?_⟩
    · have hsym := h.isHermitian.eq
      ext i j
      have he := congrFun (congrFun hsym i) j
      change (↑(M j i):ℝ) = (↑(M i j):ℝ) at he
      change M j i=M i j
      exact_mod_cast he
    · intro x
      have hp := h.dotProduct_mulVec_nonneg ((Rat.castHom ℝ)∘x)
      have he := (Rat.castHom ℝ).map_dotProduct x (M*ᵥ x)
      have hmv : (Rat.castHom ℝ)∘(M*ᵥ x)=M.map (Rat.castHom ℝ)*ᵥ((Rat.castHom ℝ)∘x) := by
        ext i; exact (Rat.castHom ℝ).map_mulVec M x i
      rw [hmv] at he
      rw [star_trivial] at hp ⊢
      rw [← he] at hp
      change (0:ℝ) ≤ ((x⬝ᵥ(M*ᵥ x):ℚ):ℝ) at hp
      exact_mod_cast hp
end RationalProjection
namespace RationalProjection
theorem real_psd_rational_projection_join_iff {ι : Type*} [Fintype ι] [DecidableEq ι]
    (H : SimpleGraph ι) (hn : ∀ i, ∃ j, H.Adj i j) (r : ℕ) (hr : 0<r) (hsize : r≤Fintype.card ι) :
    (∃ M : Matrix ι ι ℚ, (M.map (Rat.castHom ℝ)).PosSemidef ∧ M.rank≤r ∧ exactGraph H M) ↔
    (∃ P : Matrix (ι⊕Fin (4*r)) (ι⊕Fin (4*r)) ℚ,
      Pᵀ=P ∧ P*P=P ∧ P.rank=r ∧ exactGraph (cliqueJoin H (4*r)) P) := by
  simpa only [← rational_real_psd_iff] using rational_projection_join_iff H hn r hr hsize
end RationalProjection
#print axioms RationalProjection.rational_PSD_gram
#print axioms RationalProjection.rational_real_psd_iff
#print axioms RationalProjection.real_psd_rational_projection_join_iff
