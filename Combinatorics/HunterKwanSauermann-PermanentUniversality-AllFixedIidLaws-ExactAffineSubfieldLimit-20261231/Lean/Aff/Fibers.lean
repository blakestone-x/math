import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Support
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.CharP.Basic
import Mathlib.Tactic
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {I : Type*} [Fintype I] [DecidableEq I]

def restriction (S : Finset I) (σ : Perm I) : {i : I // i ∉ S} → I := fun i => σ i

theorem fixed_complement_preserves (S : Finset I) (σ : Perm I) (h : ∀ x ∉ S, σ x = x) :
    ∀ x, σ x ∈ S ↔ x ∈ S := by
  intro x
  constructor
  · intro hx
    by_contra hnx
    rw [h x hnx] at hx; contradiction
  · intro hx
    by_contra hn
    have hh := h (σ x) hn
    have he := σ.injective hh
    rw [he] at hn; exact hn hx

theorem ofSubtype_injective (S : Finset I) : Function.Injective (fun σ : Perm {i : I // i ∈ S} => (Equiv.Perm.ofSubtype σ : Perm I)) := by
  intro a b h
  ext x
  have hx := congrArg (fun σ : Perm I => σ x.val) h
  simpa [Equiv.Perm.ofSubtype_apply_of_mem _ x.property] using hx

noncomputable def fiberEquiv (S : Finset I) (f : {i : I // i ∉ S} → I) (σ₀ : Perm I) (h₀ : restriction S σ₀ = f) :
    Perm {i : I // i ∈ S} ≃ {σ : Perm I // restriction S σ = f} := by
  classical
  let g : Perm {i : I // i ∈ S} → {σ : Perm I // restriction S σ = f} := fun τ =>
    ⟨σ₀ * Equiv.Perm.ofSubtype τ,by
      funext x
      change σ₀ (Equiv.Perm.ofSubtype τ x.val) = f x
      rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ x.property]
      exact congrFun h₀ x⟩
  apply Equiv.ofBijective g
  constructor
  · intro a b hab
    apply ofSubtype_injective S
    exact mul_left_cancel (congrArg Subtype.val hab)
  · intro σ
    let τ : Perm I := σ₀⁻¹ * σ.val
    have hfix : ∀ x ∉ S, τ x = x := by
      intro x hx
      change σ₀.symm (σ.val x) = x
      apply σ₀.injective
      rw [σ₀.apply_symm_apply]
      exact (congrFun σ.property ⟨x,hx⟩).trans (congrFun h₀ ⟨x,hx⟩).symm
    have hpres := fixed_complement_preserves S τ hfix
    have hsub : Equiv.Perm.ofSubtype (τ.subtypePerm hpres) = τ := Equiv.Perm.ofSubtype_subtypePerm hpres (by intro x hx; by_contra hnx; exact hx (hfix x hnx))
    refine ⟨τ.subtypePerm hpres,Subtype.ext ?_⟩
    change σ₀ * Equiv.Perm.ofSubtype (τ.subtypePerm hpres) = σ.val
    rw [hsub]; simp [τ]

theorem fiber_card (S : Finset I) (f : {i : I // i ∉ S} → I) (σ₀ : Perm I) (h₀ : restriction S σ₀ = f) :
    (Finset.univ.filter (fun σ : Perm I => restriction S σ = f)).card = S.card.factorial := by
  classical
  rw [← Fintype.card_subtype]
  rw [← Fintype.card_congr (fiberEquiv S f σ₀ h₀),Fintype.card_perm,Fintype.card_coe]

end Aff

#print axioms Aff.restriction
#print axioms Aff.fixed_complement_preserves
#print axioms Aff.ofSubtype_injective
#print axioms Aff.fiberEquiv
#print axioms Aff.fiber_card
