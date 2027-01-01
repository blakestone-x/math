import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Notation



namespace Paone
def HasParity (q:ℚ) (p:ZMod 2) : Prop :=
    ∃ a b:ℤ,(a:ZMod 2)=p ∧ (b:ZMod 2)=1 ∧ q=(a:ℚ)/(b:ℚ)
theorem parity_int (a:ℤ) : HasParity (a:ℚ) (a:ZMod 2) := ⟨a,1,rfl,by norm_num,by norm_num⟩
theorem denominator_nonzero {b:ℤ} (h:(b:ZMod 2)=1) : (b:ℚ)≠0 := by
  intro e
  have eb:b=0:=by exact_mod_cast e
  rw [eb] at h
  norm_num at h
theorem parity_add {q r:ℚ} {p u:ZMod 2} (hq:HasParity q p) (hr:HasParity r u) :
    HasParity (q+r) (p+u) := by
  obtain ⟨a,b,ha,hb,rfl⟩:=hq
  obtain ⟨c,d,hc,hd,rfl⟩:=hr
  refine ⟨a*d+c*b,b*d,?_,?_,?_⟩
  · push_cast; simp [ha,hb,hc,hd]
  · push_cast; simp [hb,hd]
  · push_cast
    field_simp [denominator_nonzero hb,denominator_nonzero hd]
theorem parity_neg {q:ℚ} {p:ZMod 2} (hq:HasParity q p) : HasParity (-q) (-p) := by
  obtain ⟨a,b,ha,hb,rfl⟩:=hq
  exact ⟨-a,b,by simpa using congrArg Neg.neg ha,hb,by push_cast; ring⟩
theorem parity_sub {q r:ℚ} {p u:ZMod 2} (hq:HasParity q p) (hr:HasParity r u) :
    HasParity (q-r) (p-u) := by
  simpa [sub_eq_add_neg] using parity_add hq (parity_neg hr)
theorem parity_one_nonzero {q:ℚ} (hq:HasParity q 1) : q≠0 := by
  obtain ⟨a,b,ha,hb,rfl⟩:=hq
  exact div_ne_zero (denominator_nonzero ha) (denominator_nonzero hb)
theorem parity_one_inv {q:ℚ} (hq:HasParity q 1) : HasParity q⁻¹ 1 := by
  obtain ⟨a,b,ha,hb,rfl⟩:=hq
  exact ⟨b,a,hb,ha,by rw [inv_div]⟩
theorem parity_pivot (k:ℕ) (q:ℚ) (hq:HasParity q (k:ZMod 2)) :
    HasParity ((k:ℚ)-1-q) 1 := by
  have h:=parity_sub (parity_int ((k:ℤ)-1)) hq
  push_cast at h
  have hh : (k:ZMod 2)-1-k=1 := by
    calc
      (k:ZMod 2)-1-k = -1 := by abel
      _=1 := by decide
  simpa [hh] using h
end Paone

#print axioms Paone.HasParity
#print axioms Paone.parity_int
#print axioms Paone.denominator_nonzero
#print axioms Paone.parity_add
#print axioms Paone.parity_neg
#print axioms Paone.parity_sub
#print axioms Paone.parity_one_nonzero
#print axioms Paone.parity_one_inv
#print axioms Paone.parity_pivot
