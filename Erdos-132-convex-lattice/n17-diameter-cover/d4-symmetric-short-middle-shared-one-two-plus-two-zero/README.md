# No contactless short-middle crossing with one shared novel label and counts 2+2

**Theorem.** Let a planar set with at most eight distances have diameter vertex-cover number at least four and a degree-four diameter vertex with short-arc gaps \((a,b,a)\), \(0<b<a\). A true crossing with zero extreme contacts cannot reveal both two novel arc labels at each endpoint and three distinct novel labels across the two lists. Equivalently, the zero-contact \(2+2\) full-palette case, in which exactly one novel label is shared, is impossible. The one-contact and double-contact cases are outside this theorem.

## Profiles, exact radius choices, and full rank

Apply the [degree-four lens geometry](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), the [exact short-middle profiler](../d4-symmetric-short-middle/README.md), and the [short-middle shared-two projection](../d4-symmetric-short-middle-shared-two-two-plus-three-zero/README.md). Select the zero-contact crossing profiles with two novel labels at both ends and all three novel labels in the union. There are 297 projected rows, of which 38 are forced equal-radius rows. Grouping identical directed incidence pairs gives 232 pairs. Every projected global palette order and allowed radius comparison sign is retained, including profiles for which more than one sign survives. Omission of the profiled angular-ratio subinterval later only enlarges the overcount. In each retained order, the two chosen radial labels must compare in the same way as the allowed radii. Thus there are 5,284 ordered choices across the list pairs, including 385 equal-radius choices.

For the midpoint anchor arguments \((-c,-d,d,c)\), put \(c=a+b/2>3d\), \(d=b/2\), \(\lambda=\sin c/\sin d\), \(\mu=\cos c/\cos d\), \(D=\lambda^2-\mu^2\), \(H=(1-\mu^2)/D\). Physically
\[
 0<\mu<1,\qquad \lambda^2H<1/4,\qquad \lambda>3-4H,\qquad
 \lambda>23/8,\qquad \mu>\sqrt3/2.
\]
The penultimate inequality follows from \(d<\pi/18<11/63\) and \(H<1/32\). The last follows from \(c<\pi/6\) and \(\cos d\le1\). Let \(T=1-\mu^2\), \(J=\lambda^2-1\). The old chord squares are ordered by \(b,a,a+b,2a+b\), with respective numerators \(4T,2(D-\mu J-\lambda T),2(D-\mu J+\lambda T),4\lambda^2T\) over \(D\); the unit numerator is \(D\).

The affine incidence row is \((1,-\lambda,\lambda,-1)\) and the radius row is \((1,-\mu,-\mu,1)\) with right side \(2(1-\mu)(1+\rho)\), as in the linked toolkit. Each endpoint owns a private novel label, so the two affine rows are independent: take the two private columns. The two radial additions give two competing \(3\times3\) minors on the three novel values, linear in \(\mu\). The rank verifier checks 84 arc placements and 994 ordered radial coefficient types. It divides out only the same nonvanishing common factors justified in the toolkit, isolates all remaining common phase roots with \(\lambda>1\), and specializes the linear equations in the exact fields. There are 78 common determinant-root occurrences, 32 in the coarse \(\lambda,\mu\) box, and none passes the short-chamber signs. There is no vertical exceptional curve. Thus the two charts cover every geometric phase and allowed label choice.

## Projection, forbidden common curve, and exact specialization

In a chart with minor \(\Delta\ne0\), solve the three novel values by Cramer's rule, with denominator \(K=D\Delta\). Use the unused fourth linear equation as a consistency check, and both radius norms and the unit crossing norm as in the [preceding zero-contact packet](../d4-symmetric-short-middle-shared-two-two-plus-three-zero/README.md#projection-and-exact-specialization). In each of the 10,568 charts the code strips only the known nonzero factors from \(\lambda\mu DTJ\Delta\). It projects a phase-only equation if available; otherwise factor an equation of least \(\mu\)-degree and take its nonzero \(\mu\)-resultants with the other equations, retaining the gcd of necessary \(\lambda\)-conditions for each factor. Resultants remain necessary at degree drops. A factor lacking any nonzero projection is reported separately as a common curve.

There is just one common-curve factor across six charts (both minors of projected row numbers 648, 952, 961 in the upstream zero-based order):
\[
 2\lambda\mu-\lambda+\mu-2.
\]
Its zero has \(\mu=(\lambda+2)/(2\lambda+1)<4/5\) for \(\lambda>2\), whereas the physical arc has \(\mu>\sqrt3/2>4/5\). This exact inequality rejects every point of the residual curve. No other unresolved curve occurs.

Specialize every surviving irreducible phase factor at every real root above \(23/8\). In each exact phase field form the common gcd in \(\mu\) of all original stripped equations; only linear or quadratic cases appear. Use both real quadratic branches where appropriate and Sturm-refined sign tests for every equality and strict inequality, as in the preceding packet. The final physical checks include the two strict angular inequalities, minor nonvanishing, both open unit-radius constraints, positivity and distinctness of novel levels, proper arc order and extreme-ray directions, and compatibility with a single retained global order and radius sign. No candidate passes.

| List-pair index range | Radius pairs | Charts | Charts with phase factors | Exact scalar specializations | Distinct factors in shard | Forbidden curve charts |
|---|---:|---:|---:|---:|---:|---:|
| \([0,58)\) | 1192 | 2384 | 211 | 211 | 33 | 0 |
| \([58,116)\) | 1412 | 2824 | 176 | 176 | 29 | 0 |
| \([116,174)\) | 1427 | 2854 | 92 | 92 | 17 | 2 |
| \([174,232)\) | 1253 | 2506 | 161 | 161 | 22 | 4 |
| Total | 5284 | 10568 | 640 | 640 | not summed | 6 |

There is no surviving seven-reference support in this subcase; no extension test is needed.

**Replay.** Run the paired Node profile generator, then the Python 3 / SymPy 1.14 rank and phase verifiers. The phase verifier accepts the start and stop indices for each listed shard, or no arguments for all shards in order. Both Python programs regenerate the same digest-checked profile stream from Node. Compare their concatenated output to the paired receipt.

**Consequence for 17 points.** Combining the [required full palette](../d4-symmetric-short-middle-requires-three/README.md), the [shared-label restrictions](../d4-symmetric-short-middle-shared-two-two-plus-three-zero/README.md) and the [exclusion of all double contacts](../d4-symmetric-short-middle-shared-two-two-plus-three-double/README.md#corollary-no-diameter-five-cycle-in-the-strict-short-middle-residual), any remaining short-middle configuration must have a full-palette crossing with exactly one contact and two novel incidences at each endpoint, with exactly one novel label shared. That last class is not excluded here.
