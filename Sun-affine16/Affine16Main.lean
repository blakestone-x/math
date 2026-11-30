import Affine16Coverage
import Affine16CoordinateBridge

/-!
# Complete classification of affine Sun circles on four binary coordinates

The index successor is ordinary four-bit addition by one, so the bijective
listing is a literal sixteen-position circular ordering.  All additions of
vector labels are exclusive-or.  The final theorem quantifies over arbitrary
functions preserving that vector addition, and over every translation.
-/

namespace Affine16

/-- Every nonidentity binary matrix works, and the identity never works. -/
theorem matrix_classification (m : Mat) (t : V) :
    GoodAffineCircle m t ↔ m ≠ identity := by
  rw [affine_iff]
  constructor
  · intro h hi
    exact identity_obstruction (hi ▸ h)
  · intro hm
    have hc : encode m ≠ 33825 := by
      intro h
      apply hm
      calc
        m = decode (encode m) := (decode_encode m).symm
        _ = identity := by rw [h, decode_identity]
    simpa only [decode_encode] using encoded_good (encode m) (encode_lt m) hc

/-- Matrix-free classification of every additive function and every constant. -/
theorem affine_function_classification (f : V → V) (hf : XorAdditive f) (t : V) :
    GoodAffineFunction f t ↔ f ≠ id := by
  rw [goodAffineFunction_iff f hf t, matrix_classification]
  exact not_congr (matrixOf_eq_identity_iff f hf)

/-- The circular-ordering statement with its entire predicate expanded. -/
theorem affine_sun_circle_iff (f : V → V)
    (hf : ∀ x y : V, f (x ^^^ y) = f x ^^^ f y) (t : V) :
    (∃ c : V → V, Function.Bijective c ∧
      Function.Bijective (fun i => f (c i) ^^^ t ^^^ c (i + 1#4))) ↔ f ≠ id :=
  affine_function_classification f hf t

end Affine16

#print axioms Affine16.matrix_classification
#print axioms Affine16.affine_function_classification
#print axioms Affine16.affine_sun_circle_iff
