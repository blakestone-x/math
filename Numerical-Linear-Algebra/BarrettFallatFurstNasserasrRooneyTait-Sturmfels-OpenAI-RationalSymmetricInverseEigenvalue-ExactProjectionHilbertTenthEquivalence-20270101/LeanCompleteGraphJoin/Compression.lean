import Augment
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι J : Type*} [Fintype ι] [DecidableEq ι] [Fintype J] [DecidableEq J]
def selector (a : J→ι) : Matrix ι J ℚ := fun i j=> if i=a j then 1 else 0
omit [Fintype ι] [Fintype J] [DecidableEq J] in
theorem selector_col (a : J→ι) (j : J) : (selector a).col j = Pi.single (a j) 1 := by
  ext i
  simp [selector,Matrix.col_apply,Pi.single_apply]
omit [Fintype J] [DecidableEq J] in
theorem mul_selector (M : Matrix ι ι ℚ) (a : J→ι) :
    M*selector a=M.submatrix id a := by
  ext i j
  simp [Matrix.mul_apply,selector,Matrix.submatrix_apply]
omit [DecidableEq J] [Fintype J] in
theorem selector_transpose_mul (a : J→ι) (Y : Matrix ι J ℚ) :
    (selector a)ᵀ*Y=Y.submatrix a id := by
  ext i j
  simp [Matrix.mul_apply,selector,Matrix.submatrix_apply]
omit [DecidableEq J] in
theorem principal_positive (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (a : J→ι)
    (hY : LinearIndependent ℚ (M.col ∘ a)) :
    (M.submatrix a a).PosDef := by
  let E := selector a
  let Y := M*E
  have hY' : Function.Injective Y.mulVec := Matrix.mulVec_injective_iff.mpr (by simpa [Y,E,mul_selector,Matrix.col] using hY)
  have hK : Eᵀ*Y=M.submatrix a a := by dsimp [Y,E]; rw [mul_selector,selector_transpose_mul]; rfl
  have hsym : (M.submatrix a a).IsHermitian := (hM.submatrix a).isHermitian
  refine Matrix.posDef_iff_dotProduct_mulVec.mpr ⟨hsym,?_⟩
  intro x hx
  have h : x ⬝ᵥ ((M.submatrix a a)*ᵥ x)=(E*ᵥ x) ⬝ᵥ (M*ᵥ (E*ᵥ x)) := by
    rw [← hK,← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,← Matrix.mulVec_transpose,transpose_transpose]; dsimp [Y]; rw [← Matrix.mulVec_mulVec]
  have hz : M*ᵥ (E*ᵥ x) ≠ 0 := by
    rw [Matrix.mulVec_mulVec]
    intro hz
    exact hx (hY' (by simpa [Y] using hz))
  have hp := hM.dotProduct_mulVec_nonneg (E*ᵥ x)
  have hp' : 0 < (E*ᵥ x) ⬝ᵥ (M*ᵥ (E*ᵥ x)) := by
    apply lt_of_le_of_ne (by simpa using hp)
    intro he
    exact hz ((rational_psd_radical M hM (E*ᵥ x)).mp he.symm)
  simpa only [star_trivial,h] using hp'
theorem principal_compression (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (a : J→ι)
    (hY : LinearIndependent ℚ (M.col ∘ a))
    (hspan : Submodule.span ℚ (Set.range (M.col∘a))=Submodule.span ℚ (Set.range M.col)) :
    let K := M.submatrix a a
    let Z := M.submatrix a id
    K.PosDef ∧ M=Zᵀ*K⁻¹*Z := by
  let E := selector a
  let Y : Matrix ι J ℚ := M*E
  let K := M.submatrix a a
  let Z : Matrix J ι ℚ := M.submatrix a id
  have hK : K.PosDef := principal_positive M hM a hY
  have hsy : Mᵀ=M := by simpa using hM.isHermitian.eq
  have hYcol : Y.col=M.col∘a := by ext j i; simp [Y,E,mul_selector,Matrix.col,Matrix.submatrix_apply]
  have hZ : Zᵀ=Y := by
    ext i j
    rw [show Y=M*selector a from rfl,mul_selector]
    change M (a j) i=M i (a j)
    exact congrFun (congrFun hsy i) (a j)

  have hKY : Eᵀ*Y=K := by dsimp [Y,E]; rw [mul_selector,selector_transpose_mul]; rfl
  have hr : LinearMap.range Y.mulVecLin = LinearMap.range M.mulVecLin := by
    rw [Matrix.range_mulVecLin,Matrix.range_mulVecLin,hYcol,hspan]
  have hx : ∀ j, ∃ x : J→ℚ, Y*ᵥ x=M.col j := by
    intro j
    have hm : M.col j ∈ LinearMap.range M.mulVecLin := by rw [Matrix.range_mulVecLin]; exact Submodule.subset_span ⟨j,rfl⟩
    rw [← hr] at hm
    exact hm
  choose x hx using hx
  let C : Matrix J ι ℚ := fun i j=>x j i
  have hMC : Y*C=M := by
    ext i j
    exact congrFun (hx j) i
  have hEM : Eᵀ*M=Z := by
    ext i j
    simp [E,selector,Z,Matrix.submatrix_apply,Matrix.mul_apply]
  have hKC : K*C=Z := by rw [← hKY,Matrix.mul_assoc,hMC,hEM]
  have hu := (Matrix.isUnit_iff_isUnit_det K).mp hK.isUnit
  have hC : C=K⁻¹*Z := by rw [← hKC,← Matrix.mul_assoc,Matrix.nonsing_inv_mul K hu,Matrix.one_mul]
  change K.PosDef ∧ M=Zᵀ*K⁻¹*Z
  exact ⟨hK,by rw [hZ,Matrix.mul_assoc,← hC,hMC]⟩
end RationalProjection
namespace RationalProjection
theorem arbitrary_psd_principal_compression {ι : Type*} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι ℚ) (hM : M.PosSemidef) :
    ∃ a : Fin M.rank→ι, Function.Injective a ∧
      let K := M.submatrix a a
      let Z := M.submatrix a id
      K.PosDef ∧ M=Zᵀ*K⁻¹*Z := by
  classical
  obtain ⟨J,a,ha,hspan,hli⟩ := exists_linearIndependent' ℚ M.col
  letI : Finite J := Finite.of_injective a ha
  letI : Fintype J := Fintype.ofFinite J
  have hcard : Fintype.card J=M.rank := by
    rw [Matrix.rank_eq_finrank_span_cols,← hspan,finrank_span_eq_card hli]
  let e : Fin M.rank ≃ J := Fintype.equivOfCardEq (by simp [hcard])
  let b := a∘e
  have hspan' : Submodule.span ℚ (Set.range (M.col∘b))=Submodule.span ℚ (Set.range M.col) := by
    have hr : Set.range (M.col∘b)=Set.range (M.col∘a) := by
      ext v; constructor
      · rintro ⟨i,rfl⟩; exact ⟨e i,rfl⟩
      · rintro ⟨j,rfl⟩; obtain ⟨i,rfl⟩ := e.surjective j; exact ⟨i,rfl⟩
    rw [hr,hspan]
  have hli' : LinearIndependent ℚ (M.col∘b) := hli.comp e e.injective
  exact ⟨b,ha.comp e.injective,principal_compression M hM b hli' hspan'⟩
end RationalProjection
#print axioms RationalProjection.selector
#print axioms RationalProjection.selector_col
#print axioms RationalProjection.mul_selector
#print axioms RationalProjection.selector_transpose_mul
#print axioms RationalProjection.principal_positive
#print axioms RationalProjection.principal_compression
#print axioms RationalProjection.arbitrary_psd_principal_compression
