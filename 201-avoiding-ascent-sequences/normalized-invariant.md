# The normalized A202062 invariant is constant in Lean

This continues the [formal kernel-root results](formal-kernel-roots.md) and the [direct pole reduction](direct-pole-reduction.md). Write \(t=1-z\), \(a=-4z^2/t\), and \(M=x^2(1-tx)\) as in those notes. The actual counting boundary is used throughout, rather than an arbitrary series assumed to satisfy the desired scalar identity.

- [CrossInvariant.lean](CrossInvariant.lean) verifies the denominator-cleared \(J,D,H\) equalities on the two kernel roots, and the reduction to their canceled product.
- [PolynomialFamily.lean](PolynomialFamily.lean) proves the required closure under products for locally finite series of rational polynomials in the catalytic argument.
- [NormalizedInvariant.lean](NormalizedInvariant.lean) proves that the normalized expression \(zt^2D(J-aD-b)\) is independent of every formal catalytic argument. It proves its exact value after specializing that argument to zero and its leading coefficient \(-4\). The theorem \(\texttt{cleared\_square\_identity}\) also gives the genuine, denominator-cleared quadratic counting identity for the two explicit numerators of \(J-b\) and \(J-b-2aD\).

Thus polynomial-family membership and agreement at the two kernel roots are both discharged for the concrete expression. No Laurent-series inverse is needed to state the counting identity. The remaining Lean work is to rescale the actual critical values, select the two small branches, and link that selection to the earlier scalar transform and recurrence.

Replay with standard-library Lean 4.24.0, building local modules in order:

~~~sh
export LEAN_PATH=.
for module in CountingTree CountingKernel KernelBoundary GenericSeries FormalSubstitution KernelRoots KernelRootBoundary InvariantPeeling CountingPoleAtZero MovingPoleDivision CountingBoundaryAtOne PoleReduction BoundaryJetIntegration CrossInvariant PolynomialFamily NormalizedInvariant; do
  lean -o "$module.olean" "$module.lean" || exit 1
done
~~~

The new modules replayed independently; the reported named theorems use only standard Lean axioms.
