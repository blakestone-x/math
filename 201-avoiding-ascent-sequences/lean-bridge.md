# Lean bridge for the 201-avoiding ascent sequence recurrence

These three modules compile independently with the official **Lean 4.24.0** release, using only `import Lean`. No Mathlib checkout is needed:

```sh
cd 201-avoiding-ascent-sequences
lean CoefficientBridge.lean
lean CubicTransform.lean
lean ScalarDifferential.lean
```

- [CoefficientBridge.lean](CoefficientBridge.lean) formally identifies the coefficients of the truncated Euler-operator certificate with [Guttmann and Kotěšovec's six-term recurrence (23)](https://arxiv.org/html/2109.09928#S3), and proves uniqueness among integer coefficient sequences once the first five terms are fixed. This works for arbitrary coefficient sequences, not just a computed prefix.
- [CubicTransform.lean](CubicTransform.lean) proves an explicit polynomial divisibility identity over any commutative ring. The auxiliary cubic from the [classical argument](full-proof.md) implies the homogeneous cubic for the transformed variable (the cleared version of equation (26)); the proof checks the cofactor in Lean rather than testing values or requesting an external algebra certificate.

- [ScalarDifferential.lean](ScalarDifferential.lean) proves that the nonsingular primitive cubic implies the differential equation and then the exact truncated Euler-operator certificate in any field with the stated derivation rules. Lean checks the implicit differentiations, fraction-free eliminant and operator expansion.

The printed theorem axioms are the usual Lean axioms only (`propext`, `Quot.sound`, and additionally `Classical.choice` for the scalar algebra). These are formal pieces of the existing classical draft, **not** a Lean proof of the full conjecture. The formal development still needs to instantiate the calculus in the formal Laurent series setting and identify the actual counting series with the appropriate nonsingular branch.
