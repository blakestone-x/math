import Weights.HyperWeight
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
open scoped BigOperators
namespace Weights
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]
variable (k : Type v) [Field k] [Fintype k] [Algebra k K]
variable (r : ℕ)

def pointLine (p : Fin r→K) : Submodule K (Fin r→K) := K ∙ p

def dotLinear (v : Fin r→K) : (Fin r→K)→ₗ[K]K where
  toFun a := dot K r v a
  map_add' := fun x y=>by simp [dot,mul_add,Finset.sum_add_distrib]
  map_smul' := fun c x=>by simp [dot,smul_eq_mul,Finset.mul_sum,mul_left_comm]

def hyperplane (v : Fin r→K) : Submodule K (Fin r→K) := LinearMap.ker (dotLinear K r v)

omit [Fintype K] [DecidableEq K] in
theorem parallel_iff_line (p a : Fin r→K) :
    parallel K r p a↔a∈pointLine K r p := by
  rw [pointLine,Submodule.mem_span_singleton]
  unfold parallel
  constructor
  · rintro ⟨c,h⟩;exact ⟨c,h.symm⟩
  · rintro ⟨c,h⟩;exact ⟨c,h.symm⟩

variable (A : Submodule k (Fin r→K))

local instance subspaceFintype : Fintype A := Fintype.ofFinite A
local instance subspaceDecEq : DecidableEq A := Classical.decEq A

def inclusion : A→+ (Fin r→K) := A.subtype.toAddMonoidHom

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem inclusion_injective : Function.Injective (inclusion K k r A) := Subtype.val_injective

omit [DecidableEq K] in
theorem subspace_card_eq (h : Module.finrank k A=Module.finrank k K) :
    Fintype.card A=Fintype.card K := by
  rw [Module.card_eq_pow_finrank (K:=k),Module.card_eq_pow_finrank (K:=k) (V:=K),h]

def subWeight (S : Submodule K (Fin r→K)) : ℕ :=
  Module.finrank k (A ⊓ S.restrictScalars k : Submodule k (Fin r→K))

def intersectionSet (S : Submodule K (Fin r→K)) : Finset A := by
  classical
  exact Finset.univ.filter (fun a=>a.val∈S)

omit [DecidableEq K] in
theorem intersectionSet_card (S : Submodule K (Fin r→K)) :
    (intersectionSet K k r A S).card=(Fintype.card k)^(subWeight K k r A S) := by
  classical
  letI : Fintype (A ⊓ S.restrictScalars k : Submodule k (Fin r→K)) := Fintype.ofFinite _
  let e : (intersectionSet K k r A S) ≃ (A ⊓ S.restrictScalars k : Submodule k (Fin r→K)) :=
    ⟨fun a=>⟨a.val.val,a.val.property,by
        have hh : a.val∈intersectionSet K k r A S := a.property
        unfold intersectionSet at hh
        exact (Finset.mem_filter.mp hh).2⟩,
      fun a=>⟨⟨a.val,a.property.1⟩,by simpa [intersectionSet] using a.property.2⟩,
      fun a=>Subtype.ext (Subtype.ext rfl),fun a=>Subtype.ext rfl⟩
  rw [←Fintype.card_coe,Fintype.card_congr e,Module.card_eq_pow_finrank (K:=k)]
  rfl

omit [DecidableEq K] in
theorem pointCount_dim (p : Fin r→K) :
    pointCount K r (inclusion K k r A) p+1=(Fintype.card k)^(subWeight K k r A (pointLine K r p)) := by
  classical
  have he : ((nzA : Finset A).filter (fun a=>parallel K r p (inclusion K k r A a))) =
      (intersectionSet K k r A (pointLine K r p)).erase 0 := by
    ext a
    simp only [nzA,intersectionSet,Finset.mem_filter,Finset.mem_erase,Finset.mem_univ,true_and,and_true,
      parallel_iff_line,inclusion]
    rfl
  unfold pointCount
  rw [he,Finset.card_erase_of_mem (by simp [intersectionSet])]
  have h : 0<(intersectionSet K k r A (pointLine K r p)).card := Finset.card_pos.mpr ⟨0,by simp [intersectionSet]⟩
  rw [Nat.sub_add_cancel h,intersectionSet_card]

theorem hyperCount_dim (v : Fin r→K) :
    hyperCount K r (inclusion K k r A) v+1=(Fintype.card k)^(subWeight K k r A (hyperplane K r v)) := by
  classical
  have he : ((nzA : Finset A).filter (fun a=>dot K r v (inclusion K k r A a)=0)) =
      (intersectionSet K k r A (hyperplane K r v)).erase 0 := by
    ext a
    simp only [nzA,intersectionSet,Finset.mem_filter,Finset.mem_erase,Finset.mem_univ,true_and,and_true,
      hyperplane,LinearMap.mem_ker,inclusion,dotLinear]
    rfl
  unfold hyperCount
  rw [he,Finset.card_erase_of_mem (by simp [intersectionSet])]
  have h : 0<(intersectionSet K k r A (hyperplane K r v)).card := Finset.card_pos.mpr ⟨0,by simp [intersectionSet]⟩
  rw [Nat.sub_add_cancel h,intersectionSet_card]

theorem incidence_iff_positive (v : Fin r→K) :
    incidence K r (inclusion K k r A) v ↔ 0<subWeight K k r A (hyperplane K r v) := by
  classical
  have he : incidence K r (inclusion K k r A) v ↔ 0<hyperCount K r (inclusion K k r A) v := by
    unfold incidence hyperCount
    rw [Finset.card_pos]
    constructor
    · rintro ⟨a,ha,hz⟩
      exact ⟨a,Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨ha,Finset.mem_univ _⟩,hz⟩⟩
    · rintro ⟨a,ha⟩
      exact ⟨a,Finset.ne_of_mem_erase (Finset.mem_filter.mp ha).1,(Finset.mem_filter.mp ha).2⟩
  rw [he]
  have h := hyperCount_dim K k r A v
  by_cases hn : subWeight K k r A (hyperplane K r v)=0
  · rw [hn,pow_zero] at h
    omega
  · have hp : 1<(Fintype.card k)^(subWeight K k r A (hyperplane K r v)) := one_lt_pow₀ Fintype.one_lt_card hn
    omega

theorem weight_reconstruction_subspaces (B : Submodule k (Fin r→K))
    (hA : Module.finrank k A=Module.finrank k K) (hB : Module.finrank k B=Module.finrank k K)
    (hinc : ∀ v : Fin r→K,0<subWeight K k r A (hyperplane K r v) ↔ 0<subWeight K k r B (hyperplane K r v)) :
    (∀ p : Fin r→K,p≠0→subWeight K k r A (pointLine K r p)=subWeight K k r B (pointLine K r p)) ∧
    (∀ v : Fin r→K,subWeight K k r A (hyperplane K r v)=subWeight K k r B (hyperplane K r v)) := by
  have hinc' (v : Fin r→K) : incidence K r (inclusion K k r A) v↔incidence K r (inclusion K k r B) v := by
    rw [incidence_iff_positive K k r A v,incidence_iff_positive K k r B v]
    exact hinc v
  have he := point_reconstruction_equal K r (inclusion K k r A) (inclusion K k r B)
    (inclusion_injective K k r A) (inclusion_injective K k r B) (subspace_card_eq K k r A hA) (subspace_card_eq K k r B hB) hinc'
  have hf := hyper_reconstruction_equal K r (inclusion K k r A) (inclusion K k r B)
    (inclusion_injective K k r A) (subspace_card_eq K k r A hA) (subspace_card_eq K k r B hB) hinc'
  constructor
  · intro p hp
    apply Nat.pow_right_injective (show 1<Fintype.card k from Fintype.one_lt_card)
    change (Fintype.card k)^subWeight K k r A (pointLine K r p)=(Fintype.card k)^subWeight K k r B (pointLine K r p)
    rw [←pointCount_dim K k r A p,←pointCount_dim K k r B p,he p hp]
  · intro v
    apply Nat.pow_right_injective (show 1<Fintype.card k from Fintype.one_lt_card)
    change (Fintype.card k)^subWeight K k r A (hyperplane K r v)=(Fintype.card k)^subWeight K k r B (hyperplane K r v)
    rw [←hyperCount_dim K k r A v,←hyperCount_dim K k r B v,hf v]

end
end Weights

#print axioms Weights.pointLine
#print axioms Weights.dotLinear
#print axioms Weights.hyperplane
#print axioms Weights.parallel_iff_line
#print axioms Weights.inclusion
#print axioms Weights.inclusion_injective
#print axioms Weights.subspace_card_eq
#print axioms Weights.subWeight
#print axioms Weights.intersectionSet
#print axioms Weights.intersectionSet_card
#print axioms Weights.pointCount_dim
#print axioms Weights.hyperCount_dim
#print axioms Weights.incidence_iff_positive
#print axioms Weights.weight_reconstruction_subspaces
