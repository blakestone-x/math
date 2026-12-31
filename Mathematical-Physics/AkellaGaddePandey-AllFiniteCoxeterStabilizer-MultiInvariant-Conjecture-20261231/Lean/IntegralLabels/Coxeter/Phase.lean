import Coxeter.Labels
import Mathlib.Data.ZMod.Basic

open scoped BigOperators
namespace CoxeterLabels.Data
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {W I : Type*} [Group W] [Fintype W] [Fintype I] [DecidableEq I]
variable (C : Data W I)

def evenLen (x : W) : Prop := C.len x % 2 = 0

theorem parity_flip (x : W) (i : I) :
    C.evenLen (x*C.s i) ↔ ¬ C.evenLen x := by
  unfold evenLen
  rcases C.unitStep x i with h | h <;> omega

theorem shift_involutive (i : I) (x : W) : x*C.s i*C.s i = x := by
  rw [mul_assoc,C.involution,mul_one]

theorem shift_ne (i : I) (x : W) : x*C.s i ≠ x := by
  intro h
  have hp := C.parity_flip x i
  rw [h] at hp
  tauto

def signed {M : Type*} [AddCommGroup M] (x : W) (a : M) : M :=
  if C.evenLen x then a else -a

theorem signed_shift {M : Type*} [AddCommGroup M] (x : W) (i : I) (a : M) :
    C.signed (x*C.s i) a = -C.signed x a := by
  unfold signed
  rw [if_congr (C.parity_flip x i) rfl rfl]
  by_cases h : C.evenLen x <;> simp [h]

theorem signed_sum {M : Type*} [AddCommGroup M] {J : Type*}
    (x : W) (S : Finset J) (f : J → M) :
    C.signed x (∑ j ∈ S, f j) = ∑ j ∈ S, C.signed x (f j) := by
  by_cases h : C.evenLen x <;> simp [signed,h,Finset.sum_neg_distrib]

theorem support_signed_sum {M : Type*} [AddCommGroup M] (w : W) (i : I)
    (hi : i ∈ C.desc w) (a : M) :
    (∑ x : W, if C.support w x then C.signed x a else 0) = 0 := by
  classical
  apply Finset.sum_involution (g := fun x _ => x*C.s i)
  · intro x _
    rw [C.support_shift hi,C.signed_shift]
    by_cases h : C.support w x <;> simp [h]
  · intro x _ _
    exact C.shift_ne i x
  · simp
  · intro x _; exact C.shift_involutive i x

variable {L : Type*} [AddCommGroup L] {A : I → Type*} [∀ i, AddCommGroup (A i)]
variable (p : ∀ i, L →+ A i)
variable (joint : ∀ a : L, (∀ i, p i a = 0) → a = 0)
include joint

theorem empty_coeff {c : W → L} (hc : C.CoeffOk p c) (w : W)
    (hw : C.desc w = ∅) : c w = 0 := by
  apply joint
  intro i
  exact hc w i (by simp [hw])

theorem signed_linear_phase {M : Type*} [AddCommGroup M] (charMap : L →+ M)
    {c : W → L} (hc : C.CoeffOk p c) :
    ∑ x : W, C.signed x (charMap (C.expand c x)) = 0 := by
  classical
  calc
    _ = ∑ x : W, ∑ w : W, if C.support w x then C.signed x (charMap (c w)) else 0 := by
      apply Finset.sum_congr rfl
      intro x _
      rw [expand,map_sum,C.signed_sum]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hw : C.support w x <;> simp [hw,signed]
    _ = ∑ w : W, ∑ x : W, if C.support w x then C.signed x (charMap (c w)) else 0 := Finset.sum_comm
    _ = 0 := by
      apply Finset.sum_eq_zero
      intro w _
      by_cases hD : C.desc w = ∅
      · simp [C.empty_coeff p joint hc w hD,signed]
      · obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.2 hD
        exact C.support_signed_sum w i hi _

theorem compatible_signed_phase [Finite L] {M : Type*} [AddCommGroup M]
    (charMap : L →+ M) {v : W → L} (hv : C.Compatible p v) :
    ∑ x : W, C.signed x (charMap (v x)) = 0 := by
  let c := C.expansionEquiv.symm v
  have he : C.expand c = v := C.expansionEquiv.apply_symm_apply v
  have hc : C.CoeffOk p c := C.compatible_coeff p (by rwa [he])
  rw [← he]
  exact C.signed_linear_phase p joint charMap hc

end
end CoxeterLabels.Data

#print axioms CoxeterLabels.Data.parity_flip
#print axioms CoxeterLabels.Data.shift_involutive
#print axioms CoxeterLabels.Data.shift_ne
#print axioms CoxeterLabels.Data.signed_shift
#print axioms CoxeterLabels.Data.signed_sum
#print axioms CoxeterLabels.Data.support_signed_sum
#print axioms CoxeterLabels.Data.empty_coeff
#print axioms CoxeterLabels.Data.signed_linear_phase
#print axioms CoxeterLabels.Data.compatible_signed_phase
