import Core
open Matrix
open scoped BigOperators
namespace RationalProjection
theorem rat_four_squares (q : ℚ) (hq : 0 ≤ q) : ∃ a b c d : ℚ, a^2+b^2+c^2+d^2=q := by
  obtain ⟨a,b,c,d,h⟩ := Nat.sum_four_squares (q.num.natAbs*q.den)
  have hn : 0 ≤ q.num := Rat.num_nonneg.mpr hq
  have hn' : (q.num.natAbs:ℤ)=q.num := Int.natAbs_of_nonneg hn
  have hd : (q.den:ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have hcast : (a:ℚ)^2+(b:ℚ)^2+(c:ℚ)^2+(d:ℚ)^2=(q.num:ℚ)*(q.den:ℚ) := by
    have hh : (a:ℚ)^2+(b:ℚ)^2+(c:ℚ)^2+(d:ℚ)^2=(q.num.natAbs:ℚ)*(q.den:ℚ) := by exact_mod_cast h
    have he := congrArg (fun z : ℤ => (z:ℚ)) hn'
    change ((q.num.natAbs:ℤ):ℚ) = (q.num:ℚ) at he
    simp only [Int.cast_natCast] at he
    rw [he] at hh
    exact hh
  refine ⟨a/q.den,b/q.den,c/q.den,d/q.den,?_⟩
  calc
    _ = ((a:ℚ)^2+(b:ℚ)^2+(c:ℚ)^2+(d:ℚ)^2)/(q.den:ℚ)^2 := by ring
    _ = (q.num:ℚ)/(q.den:ℚ) := by rw [hcast]; field_simp
    _ = q := Rat.num_div_den q
theorem rat_four_array (q : ℚ) (hq : 0 ≤ q) : ∃ v : Fin 4→ℚ, (∑ i, (v i)^2)=q := by
  obtain ⟨a,b,c,d,h⟩ := rat_four_squares q hq
  exact ⟨![a,b,c,d],by simpa [Fin.sum_univ_succ,add_assoc] using h⟩
variable {L : Type*} [Fintype L] [DecidableEq L]
noncomputable def fourMatrix (d : L→ℚ) (hd : ∀ i,0≤d i) : Matrix L (L×Fin 4) ℚ :=
  fun i j => if i=j.1 then Classical.choose (rat_four_array (d i) (hd i)) j.2 else 0
theorem fourMatrix_gram (d : L→ℚ) (hd : ∀ i,0≤d i) :
    fourMatrix d hd * (fourMatrix d hd)ᵀ = diagonal d := by
  ext i j
  by_cases hij : i=j
  · subst j
    simp only [Matrix.mul_apply,Matrix.transpose_apply,fourMatrix,Fintype.sum_prod_type,Matrix.diagonal_apply_eq]
    rw [Finset.sum_eq_single i]
    · simpa only [if_pos rfl,← pow_two] using Classical.choose_spec (rat_four_array (d i) (hd i))
    · intro k _ hk
      simp [Ne.symm hk]
    · simp
  · simp only [Matrix.mul_apply,Matrix.transpose_apply,fourMatrix,Fintype.sum_prod_type,Matrix.diagonal_apply_ne _ hij]
    apply Finset.sum_eq_zero
    intro k _
    apply Finset.sum_eq_zero
    intro l _
    by_cases e : i=k
    · subst k; simp [Ne.symm hij]
    · simp [e]
theorem rational_ldl_completion (D T : Matrix L L ℚ) (d : L→ℚ) (hd : ∀ i,0≤d i)
    (hD : D=T*diagonal d*Tᵀ) :
    ∃ Y : Matrix L (L×Fin 4) ℚ, Y*Yᵀ=D := by
  refine ⟨T*fourMatrix d hd,?_⟩
  rw [transpose_mul,← Matrix.mul_assoc,Matrix.mul_assoc T, fourMatrix_gram]
  rw [hD]
end RationalProjection
#print axioms RationalProjection.rat_four_squares
#print axioms RationalProjection.rat_four_array
#print axioms RationalProjection.fourMatrix
#print axioms RationalProjection.fourMatrix_gram
#print axioms RationalProjection.rational_ldl_completion
