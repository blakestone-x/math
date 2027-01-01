import Core
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem rational_quadratic_linear {a b : ℚ} (ha : 0≤a) (h : ∀ t : ℚ, 0≤a*t^2+b*t) : b=0 := by
  by_contra hb
  let t := -b/(2*(a+1))
  have ht := h t
  have hd : 0 < 2*(a+1) := by linarith
  have hb' : 2*(a+1)*t = -b := by dsimp [t]; field_simp
  have hn : t≠0 := div_ne_zero (neg_ne_zero.mpr hb) hd.ne'
  have hp : 0<t^2 := sq_pos_of_ne_zero hn
  have he : b= - (2*(a+1)*t) := by linarith
  rw [he] at ht
  nlinarith [mul_nonneg ha (sq_nonneg t)]
theorem rational_psd_radical (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (x : ι→ℚ) :
    x ⬝ᵥ (M *ᵥ x)=0 ↔ M *ᵥ x=0 := by
  constructor
  · intro hx
    have hs : Mᵀ=M := by simpa [Matrix.IsHermitian,Matrix.conjTranspose] using hM.isHermitian
    have hsym (y : ι→ℚ) : x ⬝ᵥ (M *ᵥ y) = y ⬝ᵥ (M *ᵥ x) := by
      rw [dotProduct_mulVec,← mulVec_transpose,hs,dotProduct_comm]
    ext i
    let y : ι→ℚ := Pi.single i 1
    have ha : 0 ≤ y ⬝ᵥ (M *ᵥ y) := by simpa using hM.dotProduct_mulVec_nonneg y
    have h : ∀ t : ℚ, 0 ≤ (y ⬝ᵥ (M *ᵥ y))*t^2 + (2*(y ⬝ᵥ (M *ᵥ x)))*t := by
      intro t
      have hh := hM.dotProduct_mulVec_nonneg (x+t•y)
      simp [Matrix.mulVec_add,Matrix.mulVec_smul,dotProduct_add,add_dotProduct,dotProduct_smul,smul_dotProduct,hx,hsym,smul_eq_mul] at hh
      nlinarith [hh]
    have hzero := rational_quadratic_linear ha h
    have hy : y ⬝ᵥ (M *ᵥ x)=0 := by linarith
    simpa [y] using hy
  · intro h; simp [h]
omit [Fintype ι] in
theorem rankone_psd (i : ι) : (single i i (1:ℚ)).PosSemidef := by
  have h : single i i (1:ℚ) = diagonal (Pi.single i 1) := by
    ext a b
    by_cases h : a=b
    · subst b; simp [Matrix.single_apply,Pi.single_apply,eq_comm]
    · simp [h,show ¬(i=a ∧ i=b) from fun h' => h (h'.1.symm.trans h'.2)]
  rw [h]
  apply Matrix.PosSemidef.diagonal
  intro j
  simp [Pi.single_apply]
  split <;> norm_num
theorem augmented_kernel (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (i : ι) (x : ι→ℚ) :
    (M+single i i 1)*ᵥx=0 ↔ M*ᵥx=0 ∧ x i=0 := by
  have hn : 0 ≤ x ⬝ᵥ (M*ᵥx) := by simpa using hM.dotProduct_mulVec_nonneg x
  have hs : x ⬝ᵥ (single i i 1 *ᵥ x) = (x i)^2 := by
    rw [single_mulVec]
    simp [dotProduct,Function.update_apply,pow_two]
  constructor
  · intro h
    have hh := congrArg (fun v => x ⬝ᵥ v) h
    simp only [Matrix.add_mulVec,dotProduct_add,dotProduct_zero,hs] at hh
    have hi : x i=0 := by nlinarith [sq_nonneg (x i)]
    exact ⟨(rational_psd_radical M hM x).mp (by simp [hi] at hh; exact hh),hi⟩
  · rintro ⟨h,hi⟩
    simp [Matrix.add_mulVec,h,single_mulVec,hi]
end RationalProjection
#print axioms RationalProjection.rational_quadratic_linear
#print axioms RationalProjection.rational_psd_radical
#print axioms RationalProjection.rankone_psd
#print axioms RationalProjection.augmented_kernel
