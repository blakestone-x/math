import Weights.Slope
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
open scoped BigOperators Polynomial
namespace Weights
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]

def kernelSet (L : K→+K) (a : K) : Finset K := Finset.univ.filter (fun x=>a*x=L x)

theorem slopeWeight_ker (L : K→+K) (a : K) :
    slopeWeight K L a+1=(kernelSet K L a).card := by
  have he : (nonzero K).filter (fun x=>slope K L x=a)=(kernelSet K L a).erase 0 := by
    ext x
    simp only [nonzero,kernelSet,Finset.mem_filter,Finset.mem_erase,Finset.mem_univ,true_and,and_true]
    constructor
    · rintro ⟨hx,h⟩
      exact ⟨hx,sub_eq_zero.mp ((slope_iff K L x a hx).mp h)⟩
    · rintro ⟨hx,h⟩
      exact ⟨hx,(slope_iff K L x a hx).mpr (sub_eq_zero.mpr h)⟩
  unfold slopeWeight
  rw [he,Finset.card_erase_of_mem (by simp [kernelSet])]
  have h : 0<(kernelSet K L a).card := Finset.card_pos.mpr ⟨0,by simp [kernelSet]⟩
  omega

variable (k : Type v) [Field k] [Fintype k] [Algebra k K]

def mulLin (a : K) : K→ₗ[k]K where
  toFun := fun x=>a*x
  map_add' := fun x y=>by ring
  map_smul' := fun t x=>by simp [Algebra.smul_def];ring

def eigenspace (L : K→ₗ[k]K) (a : K) : Submodule k K :=
  LinearMap.ker (mulLin K k a-L)

omit [Fintype k] in
theorem kernelSet_card (L : K→ₗ[k]K) (a : K) :
    (kernelSet K L.toAddMonoidHom a).card=Nat.card (eigenspace K k L a) := by
  classical
  let f : (kernelSet K L.toAddMonoidHom a) ≃ (eigenspace K k L a) :=
    ⟨fun x=>⟨x.val,by
        change a*x.val-L x.val=0
        exact sub_eq_zero.mpr (Finset.mem_filter.mp x.property).2⟩,
      fun x=>⟨x.val,by
        simp only [kernelSet,Finset.mem_filter,Finset.mem_univ,true_and]
        exact sub_eq_zero.mp x.property⟩,
      fun x=>Subtype.ext rfl,fun x=>Subtype.ext rfl⟩
  rw [←Fintype.card_coe,Nat.card_eq_fintype_card]
  exact Fintype.card_congr f

theorem eigenspace_card_power (L : K→ₗ[k]K) (a : K) :
    (kernelSet K L.toAddMonoidHom a).card=(Fintype.card k)^(Module.finrank k (eigenspace K k L a)) := by
  rw [kernelSet_card]
  classical
  rw [Nat.card_eq_fintype_card,Module.card_eq_pow_finrank (K:=k)]

theorem exact_slope_multiplicity (L : K→ₗ[k]K) (a : K) :
    slopeWeight K L.toAddMonoidHom a+1=(Fintype.card k)^(Module.finrank k (eigenspace K k L a)) := by
  rw [slopeWeight_ker,eigenspace_card_power]

theorem same_slope_same_kernel_dim (L M : K→ₗ[k]K)
    (h : slopeSet K L.toAddMonoidHom=slopeSet K M.toAddMonoidHom) :
    ∀ a : K,Module.finrank k (eigenspace K k L a)=Module.finrank k (eigenspace K k M a) := by
  intro a
  have he := slope_weights_equal K L.toAddMonoidHom M.toAddMonoidHom h a
  have hpow : (Fintype.card k)^(Module.finrank k (eigenspace K k L a))=
      (Fintype.card k)^(Module.finrank k (eigenspace K k M a)) := by
    rw [←exact_slope_multiplicity K k L a,←exact_slope_multiplicity K k M a,he]
  exact (Nat.pow_right_injective Fintype.one_lt_card) hpow

end
end Weights

#print axioms Weights.kernelSet
#print axioms Weights.slopeWeight_ker
#print axioms Weights.mulLin
#print axioms Weights.eigenspace
#print axioms Weights.kernelSet_card
#print axioms Weights.eigenspace_card_power
#print axioms Weights.exact_slope_multiplicity
#print axioms Weights.same_slope_same_kernel_dim
