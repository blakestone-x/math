# Eight cocircular points: regular polygons of orders 8 through 11

**Proposition.** Let B consist of eight vertices of a regular h-gon for \(8\le h\le11\), and suppose B is contained in a planar set with at most eight distinct positive distances. Then the respective upper bounds on the number of points off the circle of B are \(8,3,3,1\) for \(h=8,9,10,11\).

A 17-point Erdős–Pach #132 counterexample has at most eight points on any circle by the [preceding nine-circle exclusion](../nine-circle-bound.md), so eight such anchors would require nine off-circle points. This proposition, together with the [h=12 through 17 result](../eight-circle-regular-upper/README.md), closes **all single-coset cases** for eight cocircular points. It does not cover the multiple-coset or the aperiodic cases for eight points.

## 1. Old distances and the complete bisector reduction

Normalize the circle to radius 1. Every chord length of the polygon is realized within B, since B meets every step translate of itself (\(2\cdot8>h\)). Denote the old squared lengths by
\[
     D=\{2-2\cos(2\pi j/h):1\le j\le\lfloor h/2\rfloor\},
     \qquad q=8-|D|.
\]
Thus \(q=4\) for h=8,9 and \(q=3\) for h=10,11. A noncentral point P sees any distance at most twice among circle vertices. We distinguish its anchor incidences that have old lengths:
1. **At least three old incidences.** Choose three such anchors \(i<j<k\) and their old squared lengths \(u,v,w\in D\). For \(\zeta=\exp(2\pi i/h)\), write the candidate coordinates as \(x=P,y=\overline P\), so the squared distance to anchor i is \((x-\zeta^i)(y-\zeta^{-i})\). The difference equations between i and j, and i and k, form a nonsingular linear system (Cramer's determinant is nonzero for distinct circle vertices). Retain only the rows satisfying the original absolute equation. As in the adjacent upper-order proof, the assignment list can first be reduced modulo a prime, sending \(\zeta\) to a root of order h, checking all determinants nonzero and the old residues distinct, and using only necessary one-point conditions. This retains every true row. Each survivor is then reconstructed exactly with cyclotomic BigInt polynomials and tested against the first prescribed old square. Discard the center and on-circle points. If the exact Cramer numerators of \(x,y\) are \(X,Y\), a point on the line of angle \(b\pi/h\) satisfies \(X=\zeta^bY\). Every remaining exact row satisfies this identity for some \(b=0,\ldots,h-1\); the verifier would fail for any nonaxis noncentral survivor. Consequently this case also lies on polygon axes.
2. **One or two old incidences.** There are at least six novel incidences, and at most q novel lengths. Some two circle anchors are equidistant from P. Their perpendicular bisector passes through P and the center and is a polygon reflection axis.
3. **No old incidences.** This is impossible for \(h=10,11\), since eight new incidences cannot arise from three values occurring at most twice. For h=8,9 it forces exactly four novel levels paired twice. Reflection in the line through P and the center pairs the corresponding anchors, fixes none of them, and leaves B invariant. For the full octagon this is an edge-bisector axis. For the nine-gon with one omitted vertex it must be the unique axis fixing the omitted vertex.

The modular prime and root used in case 1 are, respectively, \((193,9),(181,39),(191,7),(331,74)\) for \(h=8,9,10,11\). An exact ring element equals zero only when its reduced coefficient vector is zero; there is no claim that residue equality alone identifies an actual point.

## 2. Exhaustive axis candidates with an old incidence

Every polygon axis is a rotation of the line of angle \(a\pi/h\), with \(a=0\) always or \(a=1\) also for even h. For signed coordinate t on the representative axis define
\[
      s_j=2\cos((2j-a)\pi/h),\qquad
      d_j(t)=1+t^2-ts_j .
\]
At least one old incidence means \(d_j(t)=w\) for some projection \(s_j\) and \(w\in D\). Enumerate both roots of \(t^2-s_jt+1-w\) whenever real. Discard \(t=0,\pm1\) when it is the exact root of the selected branch (center and points on the original circle), rotate every other root to the possible ray locations, and include the center separately.

Here is how the checker uses rigorous intervals without assuming floating-point equality:
- Put \(c=2\cos(\pi/h)\) and use the second-kind Chebyshev recurrence \(U_0=1,U_1=c,U_{\ell+1}=cU_\ell-U_{\ell-1}\). It satisfies \(U_{h-1}(2\cos\phi)=\sin(h\phi)/\sin\phi\). The largest root \(c\) is the only root in \((9/5,2)\): it is at least \(2\cos(\pi/8)>9/5\), whereas the next is at most \(2\cos(2\pi/11)<\sqrt3<9/5\). The polynomial has opposite signs at the endpoints, tested exactly. Integer bisection thus encloses c rigorously.
- BigInt interval endpoints scaled by \(10^{30}\) use outward-rounded arithmetic (integer floor and ceiling, and integer square-root bracketing). From \(c/2\) obtain the positive sine by a square root, then obtain all direction intervals by complex multiplication. Every root interval, position interval, and squared-distance interval contains the actual value.
- Exact field comparisons use \(\mathbb Q(Z)\) with \(Z=\exp(i\pi/h)\). In particular, \(\pm1,0\) are recognized via exact evaluation of the defining quadratic. Distinct quadratic branches are isolated by disjoint intervals. To merge overlapping positive-radius candidates on the same ray, compare the two quadratics exactly. If they differ, subtracting them gives the only possible common root as an explicit quotient in \(\mathbb Q(Z)\). Verify that quotient in both quadratics by exact substitution and select the correct root of each by its interval, excluding the other branch. If they are identical, the matching isolated branch suffices. An unresolved overlap or sign ambiguity fails the audit. Different rays at positive radius are always different points.

An eight-vertex mask may be rotated to omit vertex 0 whenever \(h>8\); \(h=8\) has just one full mask. For any fixed mask, a candidate with at least one actual old incidence is in this pool by Sections 1–2. Some axis profiles need not actually have an old incidence to the particular selected mask; retaining any ambiguous ones only enlarges the tested pool.

## 3. Packing when no zero-old point is selected

We assign interval records to connected components of their overlap graph: sort lower endpoints and join all intervals connected by overlap, retaining the hull of each component. Records in different components cannot have equal real values. Conversely, treating all records in one component as one squared-length label is an overcount for purposes of finding an extension. Mark components containing an old value as old.

The first grouping consists of the old intervals and all point-to-anchor intervals. For each mask retain only points with at most q non-old labels and, except the center, at least one old label. This is necessary for a true nonzero-old point. Next group also the pairwise distance intervals of candidates that occur together in a retained mask. Recompute the labels and count the union of all non-old labels on both anchor incidences and candidate pairs when backtracking over subsets. A partial set using more than q distinct non-old components cannot extend. Coalescence of distinct real lengths into one interval label is harmless (it only weakens the necessary test). Pair intervals are recomputed by outward-rounded squared distances in the same plane.

The maximum sizes of these conservative fixed-pool packings are respectively \(4,3,3,1\).

## 4. The zero-old radius in orders 8 and 9

With a zero-old point, its entire four-value spectrum to B consists of new values, so these are **all four** possible new values globally. Moreover that spectrum fixes the absolute signed radius \(|t|\): its range is \(|t|\) times the positive difference between the largest and smallest of the four projections on the zero-old axis. For \(h=8\) the projections are identical up to polygon rotation for all edge axes and either sign, and for \(h=9\) there is only the line through the omitted vertex, with two signs. Consequently if every off-circle point is zero-old and noncentral, there are at most eight of them in the octagon case (one common radius on eight rays), and at most two in the nine-gon case (one radius on a single line).

For a mixed extension with at least one zero-old point and at least one fixed-pool point, choose any selected fixed-pool point, including the center if selected. The first interval grouping in Section 3 certifies that every retained fixed-pool point in orders 8 and 9 has at least one genuinely novel anchor distance: an interval in a component disjoint from every old interval. Choose one such component per fixed-pool candidate. If its value is w, it must equal one of the four levels of the selected zero-old point. For each such component hull, substitute its interval for w, use each of the four possible projections s, and solve by interval enclosure
\[
                  t^2-st+1-w=0 .
\]
If the discriminant interval intersects the nonnegative reals, retain both directed root enclosures (with its lower endpoint truncated to zero before taking the square root). This gives finite seed branches for t. For the octagon we take the absolute radius, since the two signs permute its four levels; for the nine-gon we retain the chosen sign, since the spectra of the two signs need not agree.

In each seed branch the four proposed zero-old levels together with the old D are the complete allowed spectrum, represented by intervals. Include the fixed pool and all possible zero-old positions at that common radius (eight or two). Filter points by whether each of their anchor squared-distance intervals meets some allowed interval. Join two candidates if their squared-distance interval meets an allowed interval. Any actual extension is a clique in this graph: no interval separation can discard an exact equality. The graph may include extra positions or merge distinct allowed values, which is safe for an upper bound. The maximum clique over these mixed seed branches has size at most 3 for \(h=8\) and at most 2 for \(h=9\).

## 5. Replay

The exact modular reconstruction and the intervals are combined in the package-free Node.js 16+ checker erdos132-n17-eight-cocircular-regular-lower.js, with the companion replay text. The finite prime is used only as a sound prefilter; interval overlaps are treated as possible compatibility, never as exact equality of distinct geometric points. Leading counts:

| h | Exact prescribed-triple rows | Such rows on original circle | Such remaining rows on axes | Distinct axis profiles (global) | Fixed packing max | Mixed zero-old branches / max | Zero-old-only bound | Overall outside bound |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 296 | 280 | 16 | 216 | 4 | 564 / 3 | 8 | 8 |
| 9 | 612 | 504 | 108 | 261 | 3 | 728 / 2 | 2 | 3 |
| 10 | 880 | 840 | 40 | 410 | 3 | not applicable | 0 | 3 |
| 11 | 1,320 | 1,320 | 0 | 539 | 1 | not applicable | 0 | 1 |

The distinct axis-profile and packing columns count points **off** the circle; the packing counts include the center whenever feasible. The companion replay reports additional assignment, radius, and mask counts. In particular none of the four cases permits nine off-circle points.
