import Aff.Expansion
import Mathlib.Algebra.Ring.Commute
import Mathlib.Data.Nat.Choose.Sum
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySimpa false
variable {I F : Type*} [Fintype I] [DecidableEq I] [Field F]

theorem powers_shift_le (E : Subfield F) (a : F) (e : E) (p : ℕ) :
    powerSpan E (a+e) p ≤ powerSpan E a p := by
  classical
  rw [powerSpan,Submodule.span_le]
  rintro _ ⟨m,rfl⟩
  change (a+e.val)^m.val ∈ powerSpan E a p
  rw [add_pow]
  apply Submodule.sum_mem
  intro k hk
  have hk' : k < p := by have := Finset.mem_range.mp hk; omega
  have hkpow : a^k ∈ powerSpan E a p := Submodule.subset_span ⟨⟨k,hk'⟩,rfl⟩
  have hc : (e.val^(m.val-k) * (m.val.choose k : F)) ∈ E := E.mul_mem (E.pow_mem e.property _) (by simpa using (m.val.choose k : E).property)
  rw [mul_assoc,mul_comm (a^k)]
  exact (powerSpan E a p).smul_mem (⟨_,hc⟩ : E) hkpow

theorem powers_shift (E : Subfield F) (a : F) (e : E) (p : ℕ) :
    powerSpan E (a+e) p = powerSpan E a p := by
  apply le_antisymm (powers_shift_le E a e p)
  simpa using powers_shift_le E (a+e) (-e) p

theorem powers_scale_le (E : Subfield F) (a : F) (e : E) (p : ℕ) :
    powerSpan E (e*a) p ≤ powerSpan E a p := by
  rw [powerSpan,Submodule.span_le]
  rintro _ ⟨m,rfl⟩
  change (e.val*a)^m.val ∈ powerSpan E a p
  rw [mul_pow]
  exact (powerSpan E a p).smul_mem (e^m.val) (Submodule.subset_span ⟨m,rfl⟩)

theorem powers_scale (E : Subfield F) (a : F) (e : E) (p : ℕ) (he : e ≠ 0) :
    powerSpan E (e*a) p = powerSpan E a p := by
  apply le_antisymm (powers_scale_le E a e p)
  have H := powers_scale_le E (e*a) e⁻¹ p
  have hh : e.val ≠ 0 := fun h => he (Subtype.ext h)
  simpa [← mul_assoc,hh] using H

theorem permanent_scale (c : F) (A : I → I → F) :
    permanent (fun i j => c*A i j) = c^Fintype.card I * permanent A := by
  simp [permanent,Finset.prod_mul_distrib,Finset.mul_sum]

theorem constant_permanent (a : F) : permanent (fun _ _ : I => a) = (Nat.factorial (Fintype.card I) : F) * a^Fintype.card I := by
  simp [permanent,Fintype.card_perm,nsmul_eq_mul]

theorem constant_vanishes (a : F) (p : ℕ) [CharP F p] (hp : 0 < p) (hn : p ≤ Fintype.card I) :
    permanent (fun _ _ : I => a) = 0 := by
  rw [constant_permanent,factorial_cast_zero p _ hp hn,zero_mul]

end Aff

#print axioms Aff.powers_shift_le
#print axioms Aff.powers_shift
#print axioms Aff.powers_scale_le
#print axioms Aff.powers_scale
#print axioms Aff.permanent_scale
#print axioms Aff.constant_permanent
#print axioms Aff.constant_vanishes
