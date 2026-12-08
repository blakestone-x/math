# A202062: the cubic now implies the recurrence in concrete Lean series

`A202062.Power.exact_characterization` proves that the primitive cubic is equivalent to the entire scalar recurrence (23) with initial coefficients `[1, 1, 2, 5, 15]` in the ring of integer formal power series. `algebraicBranch` is constructed by a guarded coefficientwise Picard iteration and proved to be the unique solution. The forward direction `cubic_implies_recurrence` holds for every coefficient index. There is no extra derivative, nonvanishing, or initial-value hypothesis. The derivative and its product rule are constructed on coefficient sequences with actual Cauchy multiplication. The cubic's derivative in its series variable has constant coefficient one automatically; explicit cancellation replaces the earlier assumption of an ambient differential field.

- [OrdinarySeries.lean](OrdinarySeries.lean): the concrete formal-series ring, coefficient derivative and cancellation.
- [CubicRecurrence.lean](CubicRecurrence.lean): verified differentiation of the primitive cubic, use of the earlier fraction-free eliminant, then extraction of the six terms of [Guttmann–Kotěšovec (23)](https://arxiv.org/html/2109.09928#S3).
- [AlgebraicBranch.lean](AlgebraicBranch.lean): construction, uniqueness, five initial coefficients, and the two-way characterization.
- [ScalarDifferential.lean](ScalarDifferential.lean) and [CoefficientBridge.lean](CoefficientBridge.lean): unchanged dependencies from the [previous review round](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/201-avoiding-ascent-sequences/lean-bridge.md).

Replay with standard Lean 4.24.0 (no Mathlib):

```sh
cd 201-avoiding-ascent-sequences
export LEAN_PATH=.
for f in CoefficientBridge ScalarDifferential OrdinarySeries CubicRecurrence AlgebraicBranch; do
  lean -j1 -o "$f.olean" "$f.lean" || exit
done
```

The final theorem prints only the usual Lean axioms. This closes the concrete cubic-to-recurrence step, **not** the full enumeration theorem: a Lean proof still has to identify the actual avoidance-counting series with this primitive cubic branch.
