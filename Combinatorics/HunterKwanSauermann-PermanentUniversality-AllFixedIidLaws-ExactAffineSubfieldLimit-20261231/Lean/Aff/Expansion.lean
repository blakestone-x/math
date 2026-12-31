import Aff.Fibers
import Mathlib.Algebra.Field.Subfield.Basic
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySimpa false
variable {I F : Type*} [Fintype I] [DecidableEq I] [Field F]

noncomputable def permanent (A : I → I → F) : F := ∑ σ : Perm I, ∏ i, A i (σ i)

noncomputable def partialWeight (S : Finset I) (Z : I → I → F) (f : {i : I // i ∉ S} → I) : F := ∏ i, Z i.val (f i)

noncomputable def partialImages (S : Finset I) : Finset ({i : I // i ∉ S} → I) :=
  Finset.univ.image (restriction S)

theorem partial_eq_prod (S : Finset I) (Z : I → I → F) (σ : Perm I) :
    partialWeight S Z (restriction S σ) = ∏ i ∈ Sᶜ, Z i (σ i) := by
  exact (Finset.prod_subtype (p:=fun i : I => i ∉ S) Sᶜ (by simp) (fun i => Z i (σ i))).symm

theorem factorial_factor (S : Finset I) (Z : I → I → F) :
    (∑ σ : Perm I, ∏ i ∈ Sᶜ, Z i (σ i)) = (S.card.factorial : F) * ∑ f ∈ partialImages S, partialWeight S Z f := by
  classical
  simp_rw [← partial_eq_prod]
  rw [← Finset.sum_fiberwise_of_maps_to (t:=partialImages S) (g:=restriction S) (by intro i hi; exact Finset.mem_image.mpr ⟨i,hi,rfl⟩)]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro f hf
  obtain ⟨σ₀,_,h₀⟩ := Finset.mem_image.mp hf
  have H := fiber_card S f σ₀ h₀
  rw [← H]
  have he : ∑ σ ∈ Finset.univ.filter (fun σ : Perm I => restriction S σ = f), partialWeight S Z (restriction S σ) =
      ∑ _σ ∈ Finset.univ.filter (fun σ : Perm I => restriction S σ = f), partialWeight S Z f := by
    apply Finset.sum_congr rfl
    intro σ hσ
    rw [(Finset.mem_filter.mp hσ).2]
  rw [he,Finset.sum_const,nsmul_eq_mul]

theorem exact_expansion (a : F) (Z : I → I → F) :
    permanent (fun i j => a + Z i j) = ∑ S : Finset I, a^S.card * (S.card.factorial : F) *
        ∑ f ∈ partialImages S, partialWeight S Z f := by
  classical
  unfold permanent
  simp_rw [Finset.prod_add,Finset.prod_const,← Finset.compl_eq_univ_sdiff,Finset.powerset_univ]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro S _
  rw [← Finset.mul_sum,factorial_factor,mul_assoc]

theorem factorial_cast_zero (p m : ℕ) [CharP F p] (hp : 0 < p) (hm : p ≤ m) : (m.factorial : F) = 0 := by
  rw [CharP.cast_eq_zero_iff F p]
  exact dvd_trans (Nat.dvd_factorial hp le_rfl) (Nat.factorial_dvd_factorial hm)

def powerSpan (E : Subfield F) (a : F) (p : ℕ) : Submodule E F :=
  Submodule.span E (Set.range (fun k : Fin p => a^k.val))

theorem partial_mem (E : Subfield F) (Z : I → I → F) (hz : ∀ i j, Z i j ∈ E) (S : Finset I)
    (f : {i : I // i ∉ S} → I) : partialWeight S Z f ∈ E := by
  exact E.prod_mem (fun i _ => hz _ _)

theorem affine_support (E : Subfield F) (a : F) (p : ℕ) [CharP F p] (hp : 0 < p) (Z : I → I → F)
    (hz : ∀ i j, Z i j ∈ E) : permanent (fun i j => a + Z i j) ∈ powerSpan E a p := by
  classical
  rw [exact_expansion]
  apply Submodule.sum_mem
  intro S _
  by_cases hs : S.card < p
  · have hcoef : (S.card.factorial : F) * ∑ f ∈ partialImages S, partialWeight S Z f ∈ E :=
      E.mul_mem (show (S.card.factorial : F) ∈ E from by simpa using (S.card.factorial : E).property) (E.sum_mem (fun f _ => partial_mem E Z hz S f))
    have hpow : a^S.card ∈ powerSpan E a p := Submodule.subset_span ⟨⟨S.card,hs⟩,rfl⟩
    rw [mul_assoc,mul_comm (a^S.card)]
    exact (powerSpan E a p).smul_mem (⟨_,hcoef⟩ : E) hpow
  · rw [factorial_cast_zero p _ hp (by omega),mul_zero,zero_mul]
    exact Submodule.zero_mem _

end Aff

#print axioms Aff.permanent
#print axioms Aff.partialWeight
#print axioms Aff.partialImages
#print axioms Aff.partial_eq_prod
#print axioms Aff.factorial_factor
#print axioms Aff.exact_expansion
#print axioms Aff.factorial_cast_zero
#print axioms Aff.powerSpan
#print axioms Aff.partial_mem
#print axioms Aff.affine_support
