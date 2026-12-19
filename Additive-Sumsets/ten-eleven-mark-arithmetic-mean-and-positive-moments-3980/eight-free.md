# The unrestricted eight-free cap bound

December 19, 2026. Independently internally audited.

For eight free marks between local endpoints \(0,n\), the sum over all tuples of products of simultaneous component-preserving caps is \(O_\varepsilon(n^{9+\varepsilon})\). Use the same oriented deficits, ordinary caps, and dyadic witness rectangles from [3979](../nine-mark-unrestricted-mean-convergence-3979/many-width-and-local-caps.md). The all-marks common gcd is normalized first; divisor losses are absorbed in \(n^\varepsilon\). Write \(U=n/\lambda_8\le n\), with \(\lambda_8\) the largest successive minimum of the unweighted local relation lattice. Rank-two factors are neutral \(O(n)\). All initial rank-one prefixes of length at most seven are bounded by the corresponding prefix proofs for dimension at most seven, not by re-choosing a shortest witness on an independent tuplet. Their supported moves operate on the same selected coordinates, and their estimates use the common \(U\le n\), with any smaller upper/lower \(U\)-conditions imposed by the case splits. Nonunit physical factors are covered by the supported-lattice congruences. Adding the neutral factors leaves budget \(n^{9+\varepsilon}\).

It remains to handle a full eight-prefix on one ray. For a generator with dyadic scales \(X,Y\), write \(M\ll U/X\) for maximum multiplier and \(K\ll n^2/(UY)\) for the ordinary harmonic cap factor. The weighted generator/unit count is \(O_\varepsilon(n^\varepsilon XY)\). Every side split of eight admits a same-side quartet, a disjoint same-side pair, and two singletons. If the smaller side has at least two marks use its pair and the larger side's quartet; otherwise the larger side has at least seven and supplies both groups. For \(U\le n^{3/4}\) use the supported quartet from [the preceding proof](quartet-and-seven-free.md), the same-side pair bound, and two harmonic sums:
\[
 XY(nM^4+n^{13/4}M)(nM^2)K^2
 \ll \frac{n^6U^4}{X^5Y}+\frac{n^{33/4}U}{X^2Y}
 \ll n^9.
\]
For \(U\ge n^{3/4}\), use the quartet and four harmonic sums:
\[
 XY(nM^4+n^{13/4}M)K^4
 \ll \frac{n^9}{X^3Y^3}+\frac{n^{45/4}}{U^3Y^3}
 \ll n^9.
\]
Here \(X,Y\ge1\). The two exponents meet at \(U=n^{3/4}\); using the weaker \(17/5\) quartet exponent would not establish this result. The only moves that may leave the total free exponent unchanged are the supported quartet's inner three-free moves: they strictly decrease the chosen first-three sum in that case. Fix its group before starting and use the same lexicographic potential as for the seven-free cap. Every other move strictly decreases the first coordinate of the potential or acts on disjoint coordinates as already counted. Thus all caps coexist.

The estimates are in a fixed dimension: finitely many side/label patterns, dyadic sums and divisors are absorbed in \(n^\varepsilon\). This is a local cap theorem, not by itself a statement about full endpoint-strip expectation. The [endpoint transfer](theorem.md) applies it in dimension nine. An independent check reconstructed both ranges and the exact side groupings.
