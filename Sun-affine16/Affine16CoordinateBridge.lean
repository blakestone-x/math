import Affine16Core

/-!
# The four-column model covers every binary additive function

This bridge avoids assuming that the function in the problem statement has
already been presented as a matrix. On the four-bit vector space, a function
preserving exclusive-or is precisely a binary linear function. It is recovered
from its values on the four standard basis vectors.
-/

namespace Affine16

def XorAdditive (f : V → V) : Prop :=
  ∀ x y : V, f (x ^^^ y) = f x ^^^ f y

def matrixOf (f : V → V) : Mat :=
  ⟨f 1#4, f 2#4, f 4#4, f 8#4⟩

theorem xorAdditive_zero (f : V → V) (hf : XorAdditive f) : f 0#4 = 0#4 := by
  simpa only [BitVec.xor_self] using hf 0#4 0#4

theorem xorAdditive_select (f : V → V) (hf : XorAdditive f)
    (b : Bool) (x : V) : f (select b x) = select b (f x) := by
  cases b <;> simp [select, xorAdditive_zero f hf]

theorem basis_decomposition : ∀ x : V,
    select (x.getLsbD 0) 1#4 ^^^ select (x.getLsbD 1) 2#4 ^^^
      select (x.getLsbD 2) 4#4 ^^^ select (x.getLsbD 3) 8#4 = x := by
  decide

theorem act_matrixOf (f : V → V) (hf : XorAdditive f) (x : V) :
    act (matrixOf f) x = f x := by
  have hf' : ∀ a b : V, f (a ^^^ b) = f a ^^^ f b := hf
  unfold act matrixOf
  simp only [← xorAdditive_select f hf, ← hf', basis_decomposition]

@[simp] theorem act_basis0 (m : Mat) : act m 1#4 = m.c0 := by
  simp [act, select]

@[simp] theorem act_basis1 (m : Mat) : act m 2#4 = m.c1 := by
  simp [act, select]

@[simp] theorem act_basis2 (m : Mat) : act m 4#4 = m.c2 := by
  simp [act, select]

@[simp] theorem act_basis3 (m : Mat) : act m 8#4 = m.c3 := by
  simp [act, select]

@[simp] theorem matrixOf_act (m : Mat) : matrixOf (act m) = m := by
  cases m
  simp [matrixOf]

theorem act_injective : Function.Injective (fun m : Mat => act m) := by
  intro m n h
  have hm := congrArg matrixOf h
  simpa only [matrixOf_act] using hm

theorem act_xorAdditive (m : Mat) : XorAdditive (act m) :=
  act_xor m

theorem matrixOf_eq_identity_iff (f : V → V) (hf : XorAdditive f) :
    matrixOf f = identity ↔ f = id := by
  constructor
  · intro hm
    funext x
    have hx := act_matrixOf f hf x
    rw [hm, act_identity] at hx
    exact hx.symm
  · intro hf
    subst f
    rfl

/-- Literal affine labels for a function, without assuming a matrix input. -/
def GoodAffineFunction (f : V → V) (t : V) : Prop :=
  ∃ c : V → V, Function.Bijective c ∧
    Function.Bijective (fun i => f (c i) ^^^ t ^^^ c (i + 1#4))

theorem goodAffineFunction_iff (f : V → V) (hf : XorAdditive f) (t : V) :
    GoodAffineFunction f t ↔ GoodAffineCircle (matrixOf f) t := by
  simp only [GoodAffineFunction, GoodAffineCircle, act_matrixOf f hf]

end Affine16

#print axioms Affine16.act_matrixOf
#print axioms Affine16.act_injective
#print axioms Affine16.matrixOf_eq_identity_iff
#print axioms Affine16.goodAffineFunction_iff
