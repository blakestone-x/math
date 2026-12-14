# Two rare distances for every planar set of at least 1,500,000 points

**Theorem.** Let \(P\) consist of \(n\ge1{,}500{,}000\) distinct points in the Euclidean plane. Then two different realized positive distances in \(P\) each occur on at most \(n\) unordered pairs.

The proof synthesizes a new concentration [seed, 2776][seed] and a separate [terminal implication, 2777][end]. Both are exact analytic and reproducible arithmetic certificates. This lowers the previous explicit sufficient bound of [2,000,000, 2770][old]. It does not prove the all-orders conjecture or the stronger divergence of the number of rare distances.

**Proof.** Suppose fewer than two lengths are rare. The diameter is rare by the planar diameter-edge bound (see [2777 §1][end]). Therefore every lower length occurs on at least \(n+1\) pairs. In particular, if \(L\) is the number of realized positive distances, then
\[
1+(n+1)(L-1)\le\binom n2,\qquad L\le n/2 .
\]
There are at least two distinct lengths (for instance an equidistant planar set has at most three sites). Normalize the second-largest distance to one; it is rich.

Let \(U\) be the original union of all diameter endpoints and unit-pair endpoints, and \(B\) the unit-pair endpoints that are not diameter endpoints. Mark the mates in angular positions 3 through \(d-2\) on the short arc, counted from one, of every full diameter fan with \(d\ge5\) and the vertices of \(B\) having exactly one original unit neighbor. Write \(C\) for the number of unmarked points of \(U\) divided by \(n\), and \(H\) for the maximum number of points of the **original** \(U\) on a circle of positive radius. These are exactly the inputs of 2776 and 2777. In particular the initial retained numerator is not measured after any later deletions.

For a retained fraction in one of the half-open intervals below, the seed gives \(H/n>h\) throughout, and the terminal implication applies at \(H/n\ge h\).

| Applicable \(C\) | \(h\) |
|---|---:|
| \([0,.540)\) | .0275 |
| \([.540,.550)\) | .025 |
| \([.550,.560)\) | .0215 |
| \([.560,.570)\) | .020 |
| \([.570,.580)\) | .019 |
| \([.580,.590)\) | .0181 |
| \([.590,.600)\) | .0173 |
| \([.600,.606)\) | .0162 |
| \([.606,.610)\) | .0157 |
| \([.610,.615)\) | .0142 |
| \([.615,1]\) | .0125 |

Indeed, for each of the first ten rows the seed statement with \(C\) no greater than the right endpoint gives the corresponding strict lower bound. At a right endpoint, use the next row with its own threshold, and the seed still applies. For the last row use the seed at \(C\le.625\) when \(.615\le C\le.625\), and at \(C\ge.625\) for the rest, both with the strict threshold .0125. The terminal theorem now gives two rare distances, a contradiction. All constants are exact and all labels and multiplicities are on the original set. \(\square\)

## Relationship to the wider problem

The result is an explicit finite cutoff for the **two** rare distances question in [Erdős Problem #132][ep]. It does not assert the first qualitative large-order result, priority, optimality of the cutoff, external referee review, or a Lean verification. The literature comparison in [2770][old] discusses the distinct qualitative and quantitative large-order claims. The unresolved range below this threshold requires separate analysis; in particular 21 is not closed by this proof.

[seed]: https://github.com/blakestone-x/math/blob/c22054df83ecc8c34a8bed2d4c341b8e38449a4a/Erdos-132-convex-lattice/mixed-triple-profiles-2776/theorem.md
[end]: https://github.com/blakestone-x/math/blob/36e34fe1b504f738dfa0fadf10bc50247672688c/Erdos-132-convex-lattice/symmetric-two-list-terminal-2777/theorem.md
[old]: https://github.com/blakestone-x/math/blob/609563925f7f6bba983d69bab3e4455c0ad52451/Erdos-132-convex-lattice/two-million-cutoff-synthesis-2770/theorem.md
[ep]: https://www.erdosproblems.com/132
