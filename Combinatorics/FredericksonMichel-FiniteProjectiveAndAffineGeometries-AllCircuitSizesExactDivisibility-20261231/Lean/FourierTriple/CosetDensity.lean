import GaussBounds
import Mathlib.Tactic
namespace GaussBounds
open scoped BigOperators
open Finset
variable {F Q Ξ : Type*} [Field F] [Fintype F]
variable [AddCommGroup Q] [Fintype Q] [DecidableEq Q] [Fintype Ξ]
variable (D : FourierTriple.DualSystem (G := Q) (Ξ := Ξ))

noncomputable def fiber (π : F →+ Q) (b : Q) : Finset F :=
  Finset.univ.filter (fun x => π x = b)

noncomputable def cosetFiber (χ : MulChar F ℂ) (c : F) (π : F →+ Q) (b : Q) : Finset F := by
  classical
  exact (fiber π b).filter (fun x => x ≠ 0 ∧ χ x = χ c)

omit [Fintype Q] in
theorem fiber_avoids_zero (π : F →+ Q) (b : Q) (hb : b ≠ 0)
    (x : F) (hx : x ∈ fiber π b) : x ≠ 0 := by
  intro h
  subst x
  have hh : π 0 = b := (Finset.mem_filter.mp hx).2
  exact hb (by simpa using hh.symm)

theorem fiber_sum_expansion (α : MulChar F ℂ) (π : F →+ Q) (b : Q) :
    (Fintype.card Q : ℂ) * (∑ x ∈ fiber π b, α x) =
      ∑ t : Ξ, addCoeff D b t * gaussSum α (pullChar D π t) := by
  classical
  calc
    _ = (Fintype.card Q : ℂ) * (∑ x : F, α x * affIndicator π b x) := by
      simp only [fiber,Finset.sum_filter,affIndicator]
      simp_rw [mul_ite,mul_one,mul_zero]
    _ = ∑ x : F, α x * (∑ t : Ξ, addCoeff D b t * pullChar D π t x) := by
      simp_rw [affine_indicator_expansion D π b,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro x hx
      ring
    _ = _ := by
      simp only [gaussSum,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x hx
      apply Finset.sum_congr rfl
      intro t ht
      ring

include D in
theorem fiber_sum_norm_bound (α : MulChar F ℂ) (hα : α ≠ 1)
    (π : F →+ Q) (b : Q) :
    ‖∑ x ∈ fiber π b, α x‖ ≤ Real.sqrt (Fintype.card F) := by
  classical
  have hnorm : ‖(Fintype.card Q:ℂ) * (∑ x ∈ fiber π b, α x)‖ ≤
      (Fintype.card Q:ℝ) * Real.sqrt (Fintype.card F) := by
    rw [fiber_sum_expansion D α π b]
    calc
      _ ≤ ∑ t : Ξ, ‖addCoeff D b t * gaussSum α (pullChar D π t)‖ := norm_sum_le _ _
      _ ≤ ∑ _ : Ξ, Real.sqrt (Fintype.card F) := by
        apply Finset.sum_le_sum
        intro t ht
        simp only [norm_mul,addCoeff,D.unit,one_mul]
        exact gauss_norm_bound _ _ (Or.inl hα)
      _ = _ := by simp [nsmul_eq_mul,card_dual D]
  simp only [norm_mul,Complex.norm_natCast] at hnorm
  by_contra! hh
  have hpos : (0:ℝ) < (Fintype.card Q:ℝ) := by positivity
  exact (not_lt_of_ge hnorm) (mul_lt_mul_of_pos_left hh hpos)

omit [Fintype Q] in
theorem coset_fiber_expansion
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (b : Q) :
    (k : ℂ) * ((cosetFiber χ c π b).card : ℂ) =
      ∑ j : Fin k, mulCoeff χ c j * (∑ x ∈ fiber π b, (χ^(j:ℕ)) x) := by
  classical
  calc
    _ = (k:ℂ) * ∑ x ∈ fiber π b, mulIndicator χ c x := by
      congr 1
      have hsum : (∑ x ∈ cosetFiber χ c π b, (1:ℂ)) = ((cosetFiber χ c π b).card:ℂ) := by simp
      rw [←hsum]
      simp only [cosetFiber,Finset.sum_filter,mulIndicator]
    _ = ∑ x ∈ fiber π b, ∑ j : Fin k, mulCoeff χ c j * (χ^(j:ℕ)) x := by
      simp_rw [multiplicative_indicator_expansion χ k hk hχ c hc,Finset.mul_sum]
    _ = _ := by
      rw [Finset.sum_comm]
      simp_rw [Finset.mul_sum]

include D in
/-- Exact density main-term estimate on any nonzero affine quotient fiber.
    All nontrivial powers of the multiplicative character are required to
    be nontrivial, i.e. it has exact order k. -/
theorem coset_density_bound
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (b : Q) (hb : b ≠ 0) :
    |(k:ℝ)*((cosetFiber χ c π b).card:ℝ) - ((fiber π b).card:ℝ)| ≤
      ((k-1:ℕ):ℝ) * Real.sqrt (Fintype.card F) := by
  classical
  letI : NeZero k := ⟨hk.ne'⟩
  let z : Fin k := 0
  let f : Fin k → ℂ := fun j => mulCoeff χ c j * ∑ x ∈ fiber π b, (χ^(j:ℕ)) x
  have hz : f z = ((fiber π b).card : ℂ) := by
    change mulCoeff χ c (0:ℕ) * ∑ x ∈ fiber π b, (χ ^ (0:ℕ)) x = _
    simp only [mulCoeff,pow_zero,one_mul]
    calc
      _ = ∑ x ∈ fiber π b, (1:ℂ) := by
        apply Finset.sum_congr rfl
        intro x hx
        exact MulChar.one_apply (isUnit_iff_ne_zero.mpr (fiber_avoids_zero π b hb x hx))
      _ = _ := by simp
  have htotal : ∑ j, f j = (k : ℂ) * ((cosetFiber χ c π b).card : ℂ) :=
    (coset_fiber_expansion χ k hk hχ c hc π b).symm
  have hsep : (∑ j ∈ Finset.univ.erase z, f j) + ((fiber π b).card : ℂ) =
      (k:ℂ)*((cosetFiber χ c π b).card:ℂ) := by
    rw [←hz,←htotal]
    exact Finset.sum_erase_add Finset.univ f (Finset.mem_univ z)
  have herr : ‖(k:ℂ)*((cosetFiber χ c π b).card:ℂ) - ((fiber π b).card:ℂ)‖ ≤
      ((k-1:ℕ):ℝ) * Real.sqrt (Fintype.card F) := by
    rw [←hsep,add_sub_cancel_right]
    calc
      _ ≤ ∑ j ∈ Finset.univ.erase z, ‖f j‖ := norm_sum_le _ _
      _ ≤ ∑ j ∈ Finset.univ.erase z, Real.sqrt (Fintype.card F) := by
        apply Finset.sum_le_sum
        intro j hj
        have hne : (j:ℕ) ≠ 0 := by
          intro hh
          exact (Finset.mem_erase.mp hj).1 (Fin.ext hh)
        simp only [f,norm_mul,mulCoeff_norm χ c hc,one_mul]
        exact fiber_sum_norm_bound D _ (horder j hne) π b
      _ = _ := by simp [Finset.card_erase_of_mem (Finset.mem_univ z), nsmul_eq_mul]
  exact_mod_cast herr


omit [Fintype Q] in
theorem cosetWeight_eq_sum (χ : MulChar F ℂ) (c : F) (π : F →+ Q) (b : Q)
    (ψ : AddChar F ℂ) :
    cosetWeight χ c π b ψ = ∑ x ∈ cosetFiber χ c π b, ψ x := by
  classical
  unfold cosetWeight cosetFiber fiber
  rw [Finset.filter_filter]
  simp only [Finset.sum_filter,affIndicator,mulIndicator]
  apply Finset.sum_congr rfl
  intro x hx
  split_ifs <;> simp_all

omit [Fintype Q] in
/-- An affine fiber of a surjective additive map is exactly a translate of
    its kernel, hence has the same finite cardinality. -/
theorem fiber_card_eq_kernel (π : F →+ Q) (hπ : Function.Surjective π) (b : Q) :
    (fiber π b).card = Fintype.card π.ker := by
  classical
  obtain ⟨z,hz⟩ := hπ b
  let e : (fiber π b) ≃ π.ker :=
    { toFun := fun x => ⟨(x:F)-z, by
        have hx : π (x:F) = b := (Finset.mem_filter.mp x.2).2
        simp [map_sub,hx,hz]⟩
      invFun := fun y => ⟨(y:F)+z, by
        have hy : π (y:F) = 0 := y.2
        simp [fiber,map_add,hy,hz]⟩
      left_inv := fun x => by ext; simp
      right_inv := fun y => by ext; simp }
  simpa using Fintype.card_congr e

include D in
theorem coset_density_near_uniform
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (hπ : Function.Surjective π) (b : Q) (hb : b ≠ 0) :
    |((cosetFiber χ c π b).card:ℝ) - (Fintype.card π.ker:ℝ)/(k:ℝ)| ≤
      Real.sqrt (Fintype.card F) := by
  have hh := coset_density_bound D χ k hk hχ horder c hc π b hb
  rw [fiber_card_eq_kernel π hπ b] at hh
  have hk' : 0 < (k:ℝ) := by positivity
  have hle : ((k-1:ℕ):ℝ) ≤ (k:ℝ) := by exact_mod_cast Nat.sub_le k 1
  have hh' := hh.trans (mul_le_mul_of_nonneg_right hle (Real.sqrt_nonneg _))
  have he : (k:ℝ)*(((cosetFiber χ c π b).card:ℝ) -
      (Fintype.card π.ker:ℝ)/(k:ℝ)) =
      (k:ℝ)*((cosetFiber χ c π b).card:ℝ)-(Fintype.card π.ker:ℝ) := by
    field_simp
  rw [←he,abs_mul,abs_of_pos hk'] at hh'
  by_contra! hbad
  exact (not_lt_of_ge hh') (mul_lt_mul_of_pos_left hbad hk')

include D in
theorem coset_dense_threshold
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (hπ : Function.Surjective π) (b : Q) (hb : b ≠ 0)
    (hsize : Real.sqrt (Fintype.card F) < (Fintype.card π.ker:ℝ)/(2*(k:ℝ))) :
    (Fintype.card π.ker:ℝ)/(2*(k:ℝ)) < ((cosetFiber χ c π b).card:ℝ) := by
  have h := coset_density_near_uniform D χ k hk hχ horder c hc π hπ b hb
  have hl := (abs_le.mp h).1
  have hk' : (k:ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have he : (Fintype.card π.ker:ℝ)/(k:ℝ) =
      2*((Fintype.card π.ker:ℝ)/(2*(k:ℝ))) := by field_simp
  linarith

end GaussBounds

#print axioms GaussBounds.fiber
#print axioms GaussBounds.cosetFiber
#print axioms GaussBounds.fiber_avoids_zero
#print axioms GaussBounds.fiber_sum_expansion
#print axioms GaussBounds.fiber_sum_norm_bound
#print axioms GaussBounds.coset_fiber_expansion
#print axioms GaussBounds.coset_density_bound
#print axioms GaussBounds.cosetWeight_eq_sum
#print axioms GaussBounds.fiber_card_eq_kernel
#print axioms GaussBounds.coset_density_near_uniform
#print axioms GaussBounds.coset_dense_threshold
