# Two rare distances from one million planar points

**Theorem.** Every set of \(n\ge1{,}000{,}000\) distinct points in the Euclidean plane determines two distinct positive distances that each occur on at most \(n\) unordered pairs.

This is an evaluated cutoff for [Erdős Problem #132][ep], improving the [previous bound of 1,500,000][previous]. It does not settle all orders or the stronger divergence question.

**Proof.** Suppose fewer than two lengths are rare. The planar diameter-edge bound (as used at the start of [2792][terminal]) makes the diameter rare; every lower length therefore occurs on at least \(n+1\) pairs. Consequently for the number \(L\) of actual distinct lengths,
\[
    1+(n+1)(L-1)\le \binom n2,\qquad L\le n/2.
\]
There is a second length since even four planar points cannot be equidistant. Normalize that second length to one; it occurs on more than \(n\) pairs.

On the original set let \(A\) be the diameter endpoints, \(B\) the non-diameter endpoints of unit pairs, and \(U=A\cup B\). Mark the mates in positions \(3,\ldots,d-2\), counted from one on the original short arc of every full diameter fan of size \(d\ge5\), and mark each site of \(B\) with exactly one original unit neighbor. Let \(C\) be the number of unmarked sites of \(U\) divided by \(n\), and \(H\) the maximum population of all original \(U\) on a positive-radius circle. The definitions are identical in [2791][seed] and [2792][terminal]. Neither the numerator nor denominator is reset after internal anchor restrictions.

By [2791][seed], \(H/n\) is strictly greater than the value in its applicable row. Apply [2792][terminal], which uses the identical retained fraction, circle population and row with the corresponding weak lower bound.

| Retained fraction \(C\) | Threshold for \(H/n\) |
|---|---:|
| \([0,.50)\) | .0330 |
| \([.50,.52)\) | .0275 |
| \([.52,.54)\) | .0250 |
| \([.54,.55)\) | .0225 |
| \([.55,.56)\) | .0215 |
| \([.56,1]\) | .0205 |

All endpoints are covered by the same half-open conventions. The terminal implication gives two rare distances, a contradiction. \(\square\)

**Scope.** The circle estimate, terminal implication and their join were independently checked. The theorem says nothing about the unresolved smaller orders, including 21, the optimal cutoff, chronological priority, external review or formal verification.

[seed]: https://github.com/blakestone-x/math/blob/ee71ccd6b4c62df0a682991334749e8a3a0f8198/Erdos-132-convex-lattice/twin-bisectors-supported-seed-2791/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/f616b7193137ad5c47ffe1858df8cc49b26efaa3/Erdos-132-convex-lattice/refilled-pin-shells-terminal-2792/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/86bc7c16d996b832c2b0ca6432ffbd3cd47f1869/Erdos-132-convex-lattice/one-and-half-million-cutoff-2781/theorem.md
[ep]: https://www.erdosproblems.com/132
