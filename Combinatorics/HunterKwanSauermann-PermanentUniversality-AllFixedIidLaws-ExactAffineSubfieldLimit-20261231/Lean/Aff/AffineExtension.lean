import Aff.Bootstrap
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {I F K J : Type*} [Fintype I] [DecidableEq I] [Field F] [Field K]

noncomputable def updateCoeff (A : I × I → F) (i j : I) : F :=
  ∑ σ : Perm I, if σ i = j then ∏ r ∈ Finset.univ.erase i, A (r,σ r) else 0

noncomputable def updateConst (A : I × I → F) (i j : I) : F :=
  ∑ σ : Perm I, if σ i = j then 0 else ∏ r, A (r,σ r)

theorem permanent_update (A : I × I → F) (i j : I) (x : F) :
    permanent (fun r c => Function.update A (i,j) x (r,c)) = x*updateCoeff A i j + updateConst A i j := by
  classical
  simp only [permanent,updateCoeff,updateConst,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro σ _
  by_cases h : σ i = j
  · simp only [h,if_true,mul_zero,add_zero]
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i),h,Function.update_self]
    congr 1
    apply Finset.prod_congr rfl
    intro r hr
    simp [Function.update,Finset.ne_of_mem_erase hr]
  · simp only [h,if_false,mul_zero,zero_add]
    apply Finset.prod_congr rfl
    intro r _
    by_cases he : r = i
    · subst r; simp [Function.update,h]
    · simp [Function.update,he]

theorem permanent_separately_affine [Algebra K F] (ℓ : F →ₗ[K] K) (A : I × I → F) (v : I × I) :
    ∃ f : F →ᵃ[K] K, ∀ x, f x = ℓ (permanent (fun r c => Function.update A v x (r,c))) := by
  obtain ⟨i,j⟩ := v
  let L := ℓ.comp (LinearMap.mulRight K (updateCoeff A i j))
  let c := ℓ (updateConst A i j)
  let f : F →ᵃ[K] K :=
    { toFun := fun x => L x + c
      linear := L
      map_vadd' := by
        intro p d
        simp [map_add]; abel }
  refine ⟨f,fun x => ?_⟩
  rw [permanent_update,map_add]
  rfl

theorem affine_zero_on_span {V : Type*} [AddCommGroup V] [Module K V] (f : V →ᵃ[K] K) (S : Set V)
    (hf : ∀ x ∈ S, f x = 0) (x : V) (hx : x ∈ affineSpan K S) : f x = 0 := by
  have hsub : S ⊆ ↑((affineSpan K ({0} : Set K)).comap f) := by
    intro y hy
    rw [SetLike.mem_coe,AffineSubspace.mem_comap,hf y hy]
    exact subset_affineSpan K _ (Set.mem_singleton 0)
  have hh := (affineSpan_le.mpr hsub) hx
  rw [AffineSubspace.mem_comap] at hh
  simpa using hh

theorem separately_affine_extend [Fintype J] [DecidableEq J] [Module K F]
    (f : (J → F) → K) (S : J → Set F)
    (ha : ∀ A j, ∃ g : F →ᵃ[K] K, ∀ x, g x = f (Function.update A j x))
    (hz : ∀ A, (∀ j, A j ∈ S j) → f A = 0) :
    ∀ A, (∀ j, A j ∈ affineSpan K (S j)) → f A = 0 := by
  classical
  have H (T : Finset J) : ∀ A, (∀ j, j ∈ T → A j ∈ affineSpan K (S j)) →
      (∀ j, j ∉ T → A j ∈ S j) → f A = 0 := by
    induction T using Finset.induction_on with
    | empty => intro A _ h; exact hz A (fun j => h j (by simp))
    | insert j T hj ih =>
      intro A hA hB
      obtain ⟨g,hg⟩ := ha A j
      have hh : ∀ x ∈ S j, g x = 0 := by
        intro x hx
        rw [hg]
        apply ih
        · intro k hk
          have hkj : k ≠ j := fun h => hj (h ▸ hk)
          simpa [Function.update,hkj] using hA k (Finset.mem_insert_of_mem hk)
        · intro k hk
          by_cases he : k = j
          · subst k; simpa using hx
          · simpa [Function.update,he] using hB k (by simp [he,hk])
      have H0 := affine_zero_on_span g (S j) hh (A j) (hA j (Finset.mem_insert_self _ _))
      rw [hg] at H0
      simpa using H0
  intro A hA
  exact H Finset.univ A (by simpa) (by simp)

theorem projected_permanent_extend [Algebra K F] (ℓ : F →ₗ[K] K) (S : I × I → Set F)
    (hz : ∀ A : I × I → F, (∀ j, A j ∈ S j) → ℓ (permanent (fun i j => A (i,j))) = 0) :
    ∀ A : I × I → F, (∀ j, A j ∈ affineSpan K (S j)) → ℓ (permanent (fun i j => A (i,j))) = 0 :=
  separately_affine_extend _ S (permanent_separately_affine ℓ) hz

end Aff

#print axioms Aff.updateCoeff
#print axioms Aff.updateConst
#print axioms Aff.permanent_update
#print axioms Aff.permanent_separately_affine
#print axioms Aff.affine_zero_on_span
#print axioms Aff.separately_affine_extend
#print axioms Aff.projected_permanent_extend
