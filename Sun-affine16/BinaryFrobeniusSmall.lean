import Mathlib.Data.BitVec
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Basic

/-!
# Explicit circles for binary Frobenius in dimensions five and six

In a normal basis of a binary field, Frobenius is the left rotation of
the coordinate bits by one. The finite theorems here concern that literal
coordinate operation. The normal-basis theorem and the transport to fields
are explained separately in the accompanying human proof.
-/

namespace BinaryFrobeniusSmall

instance vectorFintype (d : ℕ) : Fintype (BitVec d) :=
  Fintype.ofEquiv (Fin (2 ^ d)) (BitVec.equivFin (m := d)).toEquiv.symm

def cycleOfCode (d code : ℕ) (i : BitVec d) : BitVec d :=
  BitVec.ofNat d (code / 2 ^ (d * i.toNat))

/-- The position successor is addition modulo `2^d`; vector addition in
the labels is exclusive-or. Thus this is one full circular ordering. -/
def GoodFrobeniusCircle (d : ℕ) (t : BitVec d) : Prop :=
  ∃ c : BitVec d → BitVec d, Function.Bijective c ∧
    Function.Bijective (fun i => (c i).rotateLeft 1 ^^^ t ^^^ c (i + 1))

theorem xor_translation_bijective {d : ℕ} (t : BitVec d) :
    Function.Bijective (fun x : BitVec d => x ^^^ t) := by
  have h : Function.Involutive (fun x : BitVec d => x ^^^ t) := by
    intro x
    simp [BitVec.xor_assoc]
  exact h.bijective

theorem good_of_witness {d : ℕ} (c : BitVec d → BitVec d)
    (hc : Function.Bijective c)
    (hl : Function.Bijective (fun i => (c i).rotateLeft 1 ^^^ c (i + 1)))
    (t : BitVec d) : GoodFrobeniusCircle d t := by
  refine ⟨c, hc, ?_⟩
  have he : (fun i => (c i).rotateLeft 1 ^^^ t ^^^ c (i + 1)) =
      (fun x : BitVec d => x ^^^ t) ∘
        (fun i => (c i).rotateLeft 1 ^^^ c (i + 1)) := by
    funext i
    simp only [Function.comp_apply]
    ac_rfl
  rw [he]
  exact (xor_translation_bijective t).comp hl

def circle32 : BitVec 5 → BitVec 5 :=
  cycleOfCode 5 723110528541118310554353282634170342646850697632

def circle64 : BitVec 6 → BitVec 6 :=
  cycleOfCode 6
    7457310235862565654782353217728917011024218445432084422684348733177427373760064717584156519638697026152084823370496

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem circle32_checked : Function.Bijective circle32 ∧
    Function.Bijective (fun i => (circle32 i).rotateLeft 1 ^^^ circle32 (i + 1)) := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
set_option exponentiation.threshold 1024 in
theorem circle64_checked : Function.Bijective circle64 ∧
    Function.Bijective (fun i => (circle64 i).rotateLeft 1 ^^^ circle64 (i + 1)) := by
  decide

theorem exists_circle32 (t : BitVec 5) : GoodFrobeniusCircle 5 t :=
  good_of_witness circle32 circle32_checked.1 circle32_checked.2 t

theorem exists_circle64 (t : BitVec 6) : GoodFrobeniusCircle 6 t :=
  good_of_witness circle64 circle64_checked.1 circle64_checked.2 t

end BinaryFrobeniusSmall

#print axioms BinaryFrobeniusSmall.exists_circle32
#print axioms BinaryFrobeniusSmall.exists_circle64
