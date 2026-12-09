# Aperiodic eight-circle size seventeen: noninjective rank-one geometry

**Proposition.** In the eight-circle aperiodic size-seventeen residual, if the universal difference group has free rank one and the anchor projection is not injective, the only possible point off the circle with all eight prescribed incidences is the center. In particular this subcase cannot occur in the seventeen-point configuration, which would need nine off-circle points. This conclusion does not cover rank zero or injective rank one.

By the [occupied-fiber classification](eight-circle-rank1-noninjective-fibers.md), rescale the circle to radius one and take the anchors
\[
  1,\quad z,z\omega,z\omega^2,\quad
  z^2,z^2\omega,z^2\omega^2,\quad z^3\omega^h,
  \qquad h=0,1,
\]
where \(|z|=1\), \(\omega^2+\omega+1=0\), and conjugation exchanges h=1 with h=2. For the present calculation set
\[
 d_0=3,\qquad
 (d_1,\ldots,d_6)=(2-z^j\omega^k-z^{-j}\omega^{-k})_{j=1,2;\ k=0,1,2},
 \qquad d_7=2-z^3\omega^h-z^{-3}\omega^{-h}.
\]
These are the eight old squared chord lengths, and they exhaust the allowed positive lengths. Their defining phase has no zero, no repeated \(d_i\), and no \(d_i=4\); the last condition holds because an odd symmetric set of angular differences has no antipodal difference. We only use these necessary conditions, so the algebraic check can include extra phases.

## Reconstructing a point from one equilateral triangle

Assign any ordered triple \(d_i,d_j,d_k\) to the squared distances from an unknown point \(p\) to \(z,z\omega,z\omega^2\). Repetitions are allowed. Set
\[
 W=d_i+d_j+d_k,\qquad V=d_i+\omega d_j+\omega^2d_k,\qquad
 V^*=d_i+\omega^{-1}d_j+\omega^{-2}d_k.
\]
Since the \(d_i\) are real on the unit circle, \(V^*=\overline V\) on that circle. The three distance equations recover \(p=-zV/3\) and require \(W=3(1+|p|^2)\). Thus
\[
                       VV^*-3W+9=0.
\]
This reconstruction uniquely determines the point for a fixed phase and assignment. It is the discrete Fourier transform on the three circle vertices: the sum of the distance equations gives W, and the sum weighted by \(1,\omega,\omega^2\) gives \(V=-3p/z\).

For one of the five other anchors \(a=z^b\omega^c\), use the recovered \(p\) and the norm equation to obtain
\[
 3|p-a|^2 = W + z^{1-b}\omega^{-c} V + z^{b-1}\omega^cV^*.
\]
Setting the right-hand side to one of \(3d_0,\ldots,3d_7\) gives a polynomial constraint on the phase. All polynomials are exact Laurent polynomials in z with coefficients in \(\mathbb Q(\omega)\), and multiplying or dividing by powers of \(z\ne0\) does not change any admissible phase.

## Exact exclusion

For each h there are 512 assignments. The [checker](eight-circle-rank1-noninjective-geometry.py) uses the exact algebraic field in SymPy. It starts with the nonzero norm polynomial, then removes factors whose roots have \(W=6\) (the recovered point has radius one), \(d_i=0\), \(d_i=4\), or \(d_i=d_j\) for distinct indices. Each removal is repeated division by the gcd with the forbidden polynomial until no nonconstant gcd remains; thus it cannot discard a legitimate phase. If the norm equation is identically zero, the checker verifies the recovered point is identically on the circle for all such assignments.

For each remaining anchor, multiply its eight membership polynomials and take their product's gcd with the current phase polynomial. The implementation reduces the product modulo the current polynomial after each multiplication; this does not change the gcd. A constant result has no admissible root. These steps are exact, and no enumeration of angles or assumption of their rationality or algebraicity enters the argument.

In both endpoint cases the exact results are the same except for the degree of the surviving phase polynomial:

| Endpoint \(h\) | Assignments | Norm identities, all on circle | Nonzero constant norm | Excluded phases | Failed a further old-length test | Surviving assignments |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 512 | 12 | 1 | 96 | 402 | 1 |
| 1 | 512 | 12 | 1 | 96 | 402 | 1 |

The only surviving assignment in each case is \((7,7,7)\), for which \(V=0\) and hence \(p=0\). The survivor polynomial is of degree six at h=0 and degree three at h=1; admissibility of some or all of its roots is immaterial for the upper bound. There is therefore at most one off-circle point, completing the noninjective rank-one case.

**Replay.** With Python 3 and SymPy (verified with 1.14.0), run `python eight-circle-rank1-noninjective-geometry.py | diff -u eight-circle-rank1-noninjective-geometry-replay.txt -`. The numeric columns are endpoint choice, assignments, norm identities, identically on-circle identities, nonzero constant norms, inadmissible phase exclusions, further old-length failures, surviving assignments, and maximum assignment overlap.
