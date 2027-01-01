import Tensor
noncomputable section
namespace Orthoscheme
open scoped TensorProduct
theorem singleton_coordinate {a : ℝ} (ha : a≠0) : ∃ f : ℝ →ₗ[ℚ] ℚ, f a=1 := by
  have hi : LinearIndependent ℚ ![a] := linearIndependent_unique_iff.mpr (by simpa using ha)
  obtain ⟨f,hf⟩ := exists_coordinate ![a] hi (0:Fin 1)
  exact ⟨f,by simpa using hf 0⟩
theorem commensurable_dehn_iff {a c d A C D : ℝ} {r s : ℚ}
    (ha : a≠0) (hc : c=(r:ℝ)*a) (hd : d=(s:ℝ)*a) :
    dehnTensor a c d A C D=0 ↔ rationalPi (A+(r:ℝ)*C+(s:ℝ)*D) := by
  have hc' : c=r•a := by simpa [Rat.smul_def] using hc
  have hd' : d=s•a := by simpa [Rat.smul_def] using hd
  have h : dehnTensor a c d A C D =
      a ⊗ₜ[ℚ] angleClass (A+(r:ℝ)*C+(s:ℝ)*D) := by
    rw [dehnTensor,hc',hd',← Rat.smul_def,← Rat.smul_def,map_add,map_add,map_smul,map_smul]
    simp only [TensorProduct.tmul_add,TensorProduct.smul_tmul,TensorProduct.tmul_smul]
  rw [h,← angleClass_zero_iff]
  constructor
  · intro hz
    obtain ⟨f,hf⟩ := singleton_coordinate ha
    have t := congrArg (contract f) hz
    simpa [contract,hf] using t
  · rintro h0
    simp [h0]
theorem integer_dehn_iff {a c d : ℕ} {A C D : ℝ} (ha : 0<a) :
    dehnTensor a c d A C D=0 ↔ rationalPi ((a:ℝ)*A+(c:ℝ)*C+(d:ℝ)*D) := by
  have ha' : (a:ℝ) ≠ 0 := by exact_mod_cast ha.ne'
  let r : ℚ := (c:ℚ)/a
  let s : ℚ := (d:ℚ)/a
  have hr : (c:ℝ)=(r:ℝ)*a := by dsimp [r]; push_cast; field_simp
  have hs : (d:ℝ)=(s:ℝ)*a := by dsimp [s]; push_cast; field_simp
  rw [commensurable_dehn_iff ha' hr hs]
  have hsc : (a:ℝ)*(A+(r:ℝ)*C+(s:ℝ)*D) = (a:ℝ)*A+(c:ℝ)*C+(d:ℝ)*D := by
    rw [hr,hs]; ring
  rw [← hsc]
  constructor
  · rintro ⟨q,hq⟩
    refine ⟨a*q,?_⟩
    rw [hq]
    push_cast
    ring
  · rintro ⟨q,hq⟩
    refine ⟨q/a,?_⟩
    push_cast
    apply (mul_left_inj' ha').mp
    rw [mul_comm _ (a:ℝ),hq]
    field_simp

theorem integer_dehn_root_phase {a c d : ℕ} {A C D : ℝ} (ha : 0<a) :
    dehnTensor a c d A C D=0 ↔
      ∃ n : ℕ, 0<n ∧
      (Complex.exp ((2:ℂ)*(A:ℂ)*Complex.I)^a *
       Complex.exp ((2:ℂ)*(C:ℂ)*Complex.I)^c *
       Complex.exp ((2:ℂ)*(D:ℂ)*Complex.I)^d)^n=1 := by
  rw [integer_dehn_iff ha]
  have he : Complex.exp ((2:ℂ)*(A:ℂ)*Complex.I)^a *
      Complex.exp ((2:ℂ)*(C:ℂ)*Complex.I)^c *
      Complex.exp ((2:ℂ)*(D:ℂ)*Complex.I)^d =
      Complex.exp (((2*((a:ℝ)*A+(c:ℝ)*C+(d:ℝ)*D):ℝ):ℂ)*Complex.I) := by
    rw [← Complex.exp_nat_mul,← Complex.exp_nat_mul,← Complex.exp_nat_mul,← Complex.exp_add,← Complex.exp_add]
    congr 1
    push_cast
    ring
  rw [he]
  constructor
  · rintro ⟨q,hq⟩
    apply rationalPi_phase
    refine ⟨2*q,?_⟩
    rw [hq]
    push_cast
    ring
  · intro h
    obtain ⟨q,hq⟩ := phase_rationalPi _ h
    refine ⟨q/2,?_⟩
    push_cast
    linarith
end Orthoscheme

#print axioms Orthoscheme.singleton_coordinate
#print axioms Orthoscheme.commensurable_dehn_iff
#print axioms Orthoscheme.integer_dehn_iff
#print axioms Orthoscheme.integer_dehn_root_phase
