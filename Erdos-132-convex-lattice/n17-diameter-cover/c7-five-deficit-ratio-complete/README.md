# No five-deficit diameter seven-cycle in an Erdős–Pach N17 counterexample

**Conclusion.** A 17-point counterexample to Erdős–Pach #132 cannot contain a diameter seven-cycle with exactly five distinct turn deficits. The earlier exact reductions are replayable through the authenticated 20-row [angular-identity ledger](../c7-five-deficit-angular-identities/README.md). The final test eliminates all 20 in 624 integer-rational boxes of maximum depth 16. This is an exclusion under the whole 17-point distance-frequency hypothesis, not a statement about every eight-distance seven-point core.

## A universal distance-ratio obstruction at seventeen points

Let \(0<d_1<\cdots<d_8\) be the eight distances in a plane set of 17 points, with each of \(d_1,\ldots,d_7\) occurring at least 18 times. Its diameter occurs at most \(136-7\cdot18=10\) times. This is the frequency situation in the N17 reduction of Erdős–Pach #132. Then every consecutive pair satisfies
\[
 d_{j+1}\le2d_j,\qquad 1\le j\le7.
\]

Indeed, if \(d_{j+1}>2d_j\), being equal or at distance at most \(d_j\) is an equivalence relation: a two-step short path has endpoint distance at most \(2d_j<d_{j+1}\). Thus the short-distance edges are exactly the within-cluster pairs. There must be at least two clusters because \(d_{j+1}\) occurs.

For \(j=1,\ldots,4\) each cluster has size at most \(2j+1\); the planar bounds for at most one through four distances are \(3,5,7,9\). Every vertex is incident to at most \(2j\) short pairs, so there are at most \(17j<18j\) short pairs, a contradiction. For \(j=5\) the planar bound is 12 and the maximum within-cluster pair count is \(\binom{12}{2}+\binom5{2}=76<90\). For \(j=6\) the planar bound is 13 and the maximum is \(\binom{13}{2}+\binom4{2}=84<108\). For \(j=7\), the nontrivial partition has at least 16 cross-cluster pairs, all necessarily diameters, exceeding the maximum 10. The convex pair bounds in the middle two cases follow by moving a point from a smaller cluster to a bigger one not already at capacity. The bounds for at most \(j\) distances follow from the monotone list \(3,5,7,9,12,13\), the trivial one-distance bound, [Erdős–Fishburn, Theorem 1](https://doi.org/10.1016/0012-365X(95)00153-N), and [Wei, Theorem 19](https://doi.org/10.37236/2917).

In particular after normalizing \(d_8=1\), \(d_1\ge1/128\). The consecutive ratio itself applies independently of diameter cycles, collinearity, or any angular limit.

## Final exact boxes

The standalone standard-library Python checker starts from the twenty necessary N17 keys, authenticates the exact sorted input SHA-256 \(\texttt{df09f7626d7401b5a6b9d1e3f4f08fcf3088791053449eb65e29a0228fc2843f}\), and repeats only the basic rank, angle-sum, chord-equality, and closure interval gates. It does **not** repeat or rely inside this pass on the earlier special cone, quantitative anchor, candidate-extension, or frequency-profile tests. Those are dependencies only for the authenticated twenty-key input.

At any box let \(L_j\) and \(U_j\) be outward bounds on squared distance level \(j\), in exact sorted palette order (the eight levels are the five old side lengths, the two new levels and the diameter). Reject if \(4U_j<L_{j+1}\) for any \(j\) or if \(16384U_1<1\). Bounds on the virtual-angle squared lengths are computed as \(2-2\cos t\) using exact integer enclosures. In particular the first gate uses a strict separation of two **squared** levels and never silently applies its inequality to raw distances.

The angle variables are normalized by \(\pi\), with grid denominator \(15\cdot2^{24}\); the trigonometric scale is \(2^{52}\). Machin's identity and alternating arctangent sums bracket \(\pi\), and each Taylor term is evaluated with outward integer rounding, the remainder bounded by \(4^{42}/42!<2^{-52}\). Weighted sums use outward rational rounding. Optional approximate inverse evaluations only choose trial split endpoints; every actual truncation is checked with the exact bounds. The equations \(F(a,b)=2-2\cos t\) use simultaneous endpoint bounds from strict coordinate monotonicity of \(F\). Closure is enclosed over all seven rotations using the alternating unit-vector sum, with each prefix bounded also by its complement to the exact full angle sum.

Every split retains both closed halves; a work/depth stop would return an inconclusive row and fail the terminal assertion. All 20 profiles instead close, with the listed exact counts. The companion receipt records each row's boxes and maximal depth. No ambient enumeration of real planar point sets is claimed.
