import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.FieldTheory.Finiteness
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Setoid.Basic
import Mathlib.Data.Fintype.Quotient
import Mathlib.Data.Finsupp.Fintype
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FinCases
open scoped BigOperators
open Module
namespace ForestRank
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
noncomputable def incidence {α : Type*} (p : Setoid α) : Submodule K (α →₀ K) :=
  Submodule.span K {x | ∃ i j : α, p i j ∧ x = Finsupp.single i 1 - Finsupp.single j 1}
noncomputable def quotientMap {α : Type*} (p : Setoid α) : (α →₀ K) →ₗ[K] (Quotient p →₀ K) :=
  Finsupp.lmapDomain K K (Quotient.mk p)
theorem incidence_le_ker {α : Type*} (p : Setoid α) : incidence (K:=K) p ≤ LinearMap.ker (quotientMap (K:=K) p) := by
  apply Submodule.span_le.mpr
  rintro x ⟨i,j,h,rfl⟩
  change (quotientMap (K:=K) p) (Finsupp.single i 1-Finsupp.single j 1)=0
  rw [map_sub]
  simp [quotientMap,Finsupp.mapDomain_single,Quotient.sound h]
theorem quotientMap_surj {α : Type*} (p : Setoid α) : Function.Surjective (quotientMap (K:=K) p) := by
  intro y
  refine ⟨Finsupp.lmapDomain K K (Quotient.out : Quotient p→α) y, ?_⟩
  rw [quotientMap,Finsupp.lmapDomain_apply,Finsupp.lmapDomain_apply,←Finsupp.mapDomain_comp]
  have h : (Quotient.mk p ∘ (Quotient.out : Quotient p→α))=id := funext Quotient.out_eq
  simp [h]
theorem incidence_eq_ker {α : Type*} (p : Setoid α) : incidence (K:=K) p = LinearMap.ker (quotientMap (K:=K) p) := by
  apply le_antisymm (incidence_le_ker p)
  intro x hx
  let L : (α →₀ K) →ₗ[K] (α →₀ K) := LinearMap.id -
      (Finsupp.lmapDomain K K (Quotient.out : Quotient p→α)).comp (quotientMap (K:=K) p)
  have hmem (z : α →₀ K) : L z∈incidence (K:=K) p := by
    classical
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | single i a =>
      have he : L (Finsupp.single i a)=a • (Finsupp.single i 1-Finsupp.single (Quotient.out (Quotient.mk p i)) 1) := by
        simp [L,quotientMap,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single,smul_sub,Finsupp.smul_single]
      rw [he]
      apply Submodule.smul_mem
      apply Submodule.subset_span
      refine ⟨i,_,?_,rfl⟩
      exact Quotient.exact (Quotient.out_eq (Quotient.mk p i)).symm
  have h0 : quotientMap (K:=K) p x=0 := hx
  simpa [L,h0] using hmem x
theorem incidence_finrank {α : Type*} [Fintype α] (p : Setoid α) [Fintype (Quotient p)] :
    finrank K (incidence (K:=K) p) + Fintype.card (Quotient p) = Fintype.card α := by
  have h := (quotientMap (K:=K) p).finrank_range_add_finrank_ker
  rw [← incidence_eq_ker p, LinearMap.range_eq_top.mpr (quotientMap_surj p),finrank_top] at h
  simpa [add_comm] using h
theorem incidence_mono {α : Type*} {p q : Setoid α} (h : p≤q) :
    (incidence (K:=K) p : Submodule K (α→₀ K)) ≤ incidence (K:=K) q := by
  apply Submodule.span_le.mpr
  rintro x ⟨i,j,hi,rfl⟩
  exact Submodule.subset_span ⟨i,j,h hi,rfl⟩
theorem incidence_sup {α : Type*} (p q : Setoid α) :
    incidence (K:=K) (p⊔q)=incidence (K:=K) p⊔incidence (K:=K) q := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro x ⟨i,j,hij,rfl⟩
    rw [Setoid.sup_eq_eqvGen] at hij
    change Relation.EqvGen (fun x y=>p x y∨q x y) i j at hij
    induction hij with
    | rel x y h =>
      rcases h with h|h
      · exact (show incidence (K:=K) p ≤ incidence (K:=K) p⊔incidence (K:=K) q from le_sup_left) (Submodule.subset_span ⟨x,y,h,rfl⟩)
      · exact (show incidence (K:=K) q ≤ incidence (K:=K) p⊔incidence (K:=K) q from le_sup_right) (Submodule.subset_span ⟨x,y,h,rfl⟩)
    | refl x => simp
    | symm x y _ ih =>
      simpa [neg_sub] using (incidence (K:=K) p⊔incidence (K:=K) q).neg_mem ih
    | trans x y z _ _ h1 h2 =>
      have h := (incidence (K:=K) p⊔incidence (K:=K) q).add_mem h1 h2
      simpa using h
  · exact sup_le (incidence_mono le_sup_left) (incidence_mono le_sup_right)
end ForestRank
#print axioms ForestRank.incidence_le_ker
#print axioms ForestRank.quotientMap_surj
#print axioms ForestRank.incidence_eq_ker
#print axioms ForestRank.incidence_finrank
#print axioms ForestRank.incidence_mono
#print axioms ForestRank.incidence_sup
