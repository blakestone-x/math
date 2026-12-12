# Formal counting-kernel roots and a denominator-free boundary

This is the next Lean step for [A202062](README.md), the 201-avoiding ascent-sequence counts. It builds on the [verified counting tree and functional equation](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/201-avoiding-ascent-sequences/formal-counting-kernel.md) and is separate from the [earlier verified scalar recurrence branch](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/201-avoiding-ascent-sequences/formal-scalar-branch.md).

| Module | Checked assertion |
| --- | --- |
| [GenericSeries.lean](GenericSeries.lean) | Ordinary formal power series over an arbitrary commutative coefficient ring, and existence and uniqueness of guarded coefficientwise fixed points. |
| [FormalSubstitution.lean](FormalSubstitution.lean) | The actual two-variable counting equation holds after arbitrary formal-series substitutions in both catalytic variables. The locally finite coefficient sum is formalized; no analytic convergence is invoked. |
| [KernelRoots.lean](KernelRoots.lean) | Over a coefficient field, at a fixed parameter y ≠ 1 the simple roots x(0)=1 and x(0)=y lift uniquely. The former has coefficient 1 in degree one. |
| [KernelRootBoundary.lean](KernelRootBoundary.lean) | At y ≠ 0,1 the actual generating function satisfies the checked boundary equation at **both** of those formal roots. All cancellations take place in the formal-series ring; no Laurent-series division is used. |
| [FormalCriticalSelection.lean](FormalCriticalSelection.lean) | Abstract critical-point lemmas: guarded lifting for a scaled derivative of shape 4−4s²+r·rem, and a square-identity implication at a critical point with unit derivative of the squared factor. |

[InvariantPeeling.lean](InvariantPeeling.lean) adds the constant-in-x theorem: any ordinary series with rational polynomial coefficients whose evaluations agree on both formal roots for every rational parameter other than 0 and 1 is independent of x. It proves polynomial separation by synthetic division within Lean; separation is not an extra assumption. A Laurent expression may use this criterion once a fixed shift in z puts it in the required coefficient form.

**Remaining gap.** The specific counting invariant must still be shown to have the required polynomial coefficients after normalization and to agree on both formal roots. The critical-point lemmas do not yet instantiate the actual rescaled expressions or identify the resulting counting branch with the scalar transform. This adds formal root and boundary stages, not a full formal derivation of the target recurrence from the counts.

## Replay

Use standard-library Lean 4.24.0 from this directory:

~~~sh
export LEAN_PATH=.
for module in CountingTree CountingKernel KernelBoundary GenericSeries FormalSubstitution KernelRoots KernelRootBoundary FormalCriticalSelection InvariantPeeling; do
  lean -o "$module.olean" "$module.lean" || exit 1
done
~~~

The unchanged CountingTree, CountingKernel, and KernelBoundary modules from the 09 UTC review branch are included to make the replay standalone. All nine modules were compiled independently; the reported theorem audits use only standard axioms, with no sorry.
