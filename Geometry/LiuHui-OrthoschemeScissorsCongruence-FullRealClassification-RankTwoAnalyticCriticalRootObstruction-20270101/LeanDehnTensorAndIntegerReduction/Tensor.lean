import Geometry
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
noncomputable section
namespace Orthoscheme
open scoped TensorProduct
def piSpan : Submodule ℚ ℝ := Submodule.span ℚ ({Real.pi} : Set ℝ)
abbrev AngleQuotient := ℝ ⧸ piSpan
def angleClass : ℝ →ₗ[ℚ] AngleQuotient := piSpan.mkQ
theorem angleClass_zero_iff (a : ℝ) : angleClass a = 0 ↔ rationalPi a := by
  rw [angleClass,Submodule.mkQ_apply,Submodule.Quotient.mk_eq_zero,piSpan,Submodule.mem_span_singleton]
  simp only [rationalPi,Rat.smul_def,eq_comm]
def dehnTensor (a c d A C D : ℝ) : ℝ ⊗[ℚ] AngleQuotient :=
  a ⊗ₜ[ℚ] angleClass A + c ⊗ₜ[ℚ] angleClass C + d ⊗ₜ[ℚ] angleClass D
theorem exists_coordinate {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V] [DecidableEq ι]
    (v : ι → V) (hv : LinearIndependent K v) (i : ι) :
    ∃ f : V →ₗ[K] K, ∀ j : ι, f (v j) = if j=i then 1 else 0 := by
  let u := Finsupp.linearCombination K v
  obtain ⟨g,hg⟩ := u.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hv.finsuppLinearCombination_injective)
  refine ⟨(Finsupp.lapply i).comp g,?_⟩
  intro j
  have h := DFunLike.congr_fun hg (Finsupp.single j (1:K))
  simp only [LinearMap.comp_apply,LinearMap.id_apply,u,Finsupp.linearCombination_single,one_smul] at h
  simp [h,Finsupp.single_apply]
def contract (f : ℝ →ₗ[ℚ] ℚ) : ℝ ⊗[ℚ] AngleQuotient →ₗ[ℚ] AngleQuotient :=
  (TensorProduct.lid ℚ AngleQuotient).toLinearMap.comp (TensorProduct.map f LinearMap.id)
theorem contract_dehn (f : ℝ →ₗ[ℚ] ℚ) (a c d A C D : ℝ) :
    contract f (dehnTensor a c d A C D) =
      f a • angleClass A + f c • angleClass C + f d • angleClass D := by
  simp [contract,dehnTensor]
theorem independent_three_rational {a c d A C D : ℝ}
    (hi : LinearIndependent ℚ ![a,c,d]) (hz : dehnTensor a c d A C D=0) :
    rationalPi A ∧ rationalPi C ∧ rationalPi D := by
  obtain ⟨f,hf⟩ := exists_coordinate ![a,c,d] hi (0:Fin 3)
  obtain ⟨g,hg⟩ := exists_coordinate ![a,c,d] hi (1:Fin 3)
  obtain ⟨h,hh⟩ := exists_coordinate ![a,c,d] hi (2:Fin 3)
  have h1 := congrArg (contract f) hz
  have h2 := congrArg (contract g) hz
  have h3 := congrArg (contract h) hz
  rw [contract_dehn,map_zero] at h1 h2 h3
  have hf0 := hf 0; have hf1 := hf 1; have hf2 := hf 2
  have hg0 := hg 0; have hg1 := hg 1; have hg2 := hg 2
  have hh0 := hh 0; have hh1 := hh 1; have hh2 := hh 2
  change f d = if (2:Fin 3)=0 then 1 else 0 at hf2
  change g d = if (2:Fin 3)=1 then 1 else 0 at hg2
  change h d = if (2:Fin 3)=2 then 1 else 0 at hh2
  norm_num at hf0 hf1 hf2 hg0 hg1 hg2 hh0 hh1 hh2
  simp [hf0,hf1,hf2] at h1
  simp [hg0,hg1,hg2] at h2
  simp [hh0,hh1,hh2] at h3
  exact ⟨(angleClass_zero_iff A).mp h1,(angleClass_zero_iff C).mp h2,(angleClass_zero_iff D).mp h3⟩
theorem rank_two_angles {a c d A C D : ℝ} {p q : ℚ}
    (hi : LinearIndependent ℚ ![a,c]) (hd : d=(p:ℝ)*a+(q:ℝ)*c)
    (hz : dehnTensor a c d A C D=0) :
    rationalPi (A+(p:ℝ)*D) ∧ rationalPi (C+(q:ℝ)*D) := by
  obtain ⟨f,hf⟩ := exists_coordinate ![a,c] hi (0:Fin 2)
  obtain ⟨g,hg⟩ := exists_coordinate ![a,c] hi (1:Fin 2)
  have hf0 := hf 0; have hf1 := hf 1
  have hg0 := hg 0; have hg1 := hg 1
  norm_num at hf0 hf1 hg0 hg1
  have hd' : d=p•a+q•c := by simpa [Rat.smul_def] using hd
  have hfd : f d=p := by rw [hd',map_add,map_smul,map_smul,hf0,hf1]; simp
  have hgd : g d=q := by rw [hd',map_add,map_smul,map_smul,hg0,hg1]; simp
  have h1 := congrArg (contract f) hz
  have h2 := congrArg (contract g) hz
  rw [contract_dehn,map_zero] at h1 h2
  simp [hf0,hf1,hfd] at h1
  simp [hg0,hg1,hgd] at h2
  constructor
  · apply (angleClass_zero_iff _).mp
    rw [← Rat.smul_def,map_add,map_smul,h1]
  · apply (angleClass_zero_iff _).mp
    rw [← Rat.smul_def,map_add,map_smul,h2]
theorem dependent_outer_diagonal_rational {a c d A C D : ℝ} {r : ℚ}
    (hi : LinearIndependent ℚ ![a,d]) (hc : c=(r:ℝ)*a)
    (hz : dehnTensor a c d A C D=0) : rationalPi D := by
  obtain ⟨g,hg⟩ := exists_coordinate ![a,d] hi (1:Fin 2)
  have hg0 := hg 0; have hg1 := hg 1
  norm_num at hg0 hg1
  have hc' : c=r•a := by simpa [Rat.smul_def] using hc
  have hgc : g c=0 := by rw [hc',map_smul,hg0]; simp
  have h := congrArg (contract g) hz
  rw [contract_dehn,map_zero] at h
  simp [hg0,hg1,hgc] at h
  exact (angleClass_zero_iff D).mp h
end Orthoscheme

#print axioms Orthoscheme.piSpan
#print axioms Orthoscheme.AngleQuotient
#print axioms Orthoscheme.angleClass
#print axioms Orthoscheme.angleClass_zero_iff
#print axioms Orthoscheme.dehnTensor
#print axioms Orthoscheme.exists_coordinate
#print axioms Orthoscheme.contract
#print axioms Orthoscheme.contract_dehn
#print axioms Orthoscheme.independent_three_rational
#print axioms Orthoscheme.rank_two_angles
#print axioms Orthoscheme.dependent_outer_diagonal_rational
