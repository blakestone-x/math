# At most nine cocircular points in a 17-point Erdős–Pach counterexample

**Theorem.** Let X be a set of 17 distinct points in the Euclidean plane in which at most one realized distance occurs on 1 through 17 unordered pairs. Then no circle contains ten points of X. This is a restriction for [Erdős–Pach problem #132](https://www.erdosproblems.com/132), not a solution of the n=17 problem.

Call a distance *common* if it occurs on at least 18 pairs. By Hopf–Pannwitz the diameter occurs on at most 17 pairs, so is the unique noncommon distance. There are at most seven common distances, since there are \(\binom{17}{2}=136\) pairs. In particular X has at most eight different distances. We use the [preceding eleven-cocircular exclusion](cocircular-obstruction.md) as an input: if ten points B lie on a circle, every one of the other seven points is off the circle. That exclusion does not use the present argument.

## 1. Kneser's dichotomy for ten circle points

Normalize the circle to radius one and let A be the ten normalized angles in \(\mathbb R/\mathbb Z\). Each squared chord determines its angle difference up to sign, whence \(|A-A|\le17\). Let H be the stabilizer of \(A-A\), let \(h=|H|\), and write \(\ell=|A+H|/h\). The group H is finite, and [Kneser's addition theorem](https://arxiv.org/abs/1303.3539) gives
\[
   17\ge |A-A|\ge(2\ell-1)h,\qquad \ell h\ge10.
\]
Thus \(h\ge3\). If \(\ell\ge4\), then \((2\ell-1)h\ge(2-1/\ell)10\ge17.5\), a contradiction. If \(\ell=3\), then \(h\ge4\), again a contradiction. If \(\ell=2\), the inequalities force \(h=5\), and A fills its two cosets. Otherwise \(\ell=1\) and \(10\le h\le17\). A finite subgroup of the circle group of order h consists of the multiples of \(1/h\).

We treat the single-coset and two-pentagon-coset cases separately. Both checks evaluate exact cyclotomic polynomial identities for a single outside point. They do not enumerate planar sets or use floating-point or finite-prime evidence.

## 2. One coset: ten vertices of a regular h-gon

Each of the \(\lfloor h/2\rfloor\) polygon chord lengths already occurs among the ten vertices, since B and every vertex-step translate of B have nonempty intersection (\(20>h\)). Let \(q=8-\lfloor h/2\rfloor\), the upper bound on the number of new lengths. A noncentral candidate P has at most two vertices at any given distance, so at least \(10-2q\ge4\) of its incidences to B are old. This implies at least two distinct old distance levels. Also, some distance to B occurs at least twice, since \(10>8\). Their perpendicular bisector is a polygon reflection axis and contains P.

Rotating the polygon, label the axis by angle \(a\pi/h\), with \(a=0\) always allowed and \(a=1\) needed only when h is even. Indeed, an axis direction has index equal to the sum of the two vertex indices modulo h, and rotation changes that index by an even residue. For a signed coordinate t on the chosen axis the squared distance levels are
\[
   1+t^2-t s_j,\qquad s_j=2\cos((2j-a)\pi/h).
\]
Two distinct levels \(s_i,s_j\) with respective distinct old values u,v give \(t=\alpha/\beta\), where \(\alpha=v-u\) and \(\beta=s_i-s_j\ne0\). At each level s, old value w occurs exactly when
\[
    \beta^2w=\beta^2+\alpha^2-\alpha\beta s.
\]
Evaluate these equalities in \(\mathbb Z[Z]/(\Phi_{2h}(Z))\) with \(Z=\exp(i\pi/h)\). Equal projections are grouped with their exact vertex masks. Each remaining (new) projection contributes a distinct new squared length, since \(t\ne0\). The check tries every candidate slope from two old levels, discards \(t=\pm1\) by the preceding eleven-cocircular exclusion, and enumerates only ten-bit vertex subsets of the one polygon, requiring at most q represented new levels. A generating pair need not itself pass the absolute equation: the exterior candidate passes only by having sufficiently few new levels under the displayed equation for all projections, so omitting that extra prefilter cannot lose solutions.

The exact verifier finds no candidate except \(h=12,a=1\). Its six signed radii are
\[
    t\in\{\pm2\cos(\pi/12),\;\pm2\cos(3\pi/12),\;\pm2\cos(5\pi/12)\}.
\]
For each signed radius on the representative edge axis, three ten-subsets pass. To reassemble all rotated axes for a *fixed* ten-subset, rotate so one missing vertex is 0 and write the other missing index as \(j=1,\ldots,11\). Repeat the masks under all twelve rotations and identify reflected signed radii on the same ray. The exact upper counts for noncentral off-circle points are
\[
    (3,0,3,0,3,0,3,0,3,0,3).
\]
Counting the center as another possible point therefore gives at most four outside points, not seven. In this paragraph the finite set checks are in the companion source [cocircular-ten-regular.js](cocircular-ten-regular.js), including the exact test for all six specified signed radii and the rotation counts.

## 3. Two full pentagon cosets

After rotation, reflection, and change of the representative of one coset, the two vertex sets have angles \(\{2\pi j/5\}\) and \(\{\theta+2\pi j/5\}\), with \(0<\theta<\pi/5\). The endpoints are excluded: at \(\theta=0\) the cosets coincide, and at \(\theta=\pi/5\) the stabilizer has order ten, not five. There are exactly seven old chord lengths: two within-pentagon lengths and five distinct mixed lengths. For example \(A-A\) is the disjoint union of the three five-element angle cosets \(H,H+\theta/(2\pi),H-\theta/(2\pi)\); none of these contains \(1/2\) for this open angle range. Negation therefore pairs all fourteen nonzero differences.

A noncentral P again lies on a perpendicular bisector of two of the ten points. The axes of such bisectors, considered as lines through the center, are:
- **Own-pentagon axis.** After rotating by a fifth-turn and possibly reflecting in an inter-pentagon axis, use axis 0 of the first pentagon. On it there are three distinct projection levels from that pentagon and five further distinct levels from the second. Equality of projections on the unit circle requires opposite angles about the axis or identical vertices. Consequently within the second pentagon, or across pentagons, an equality would force an excluded endpoint. The eight levels are all realized by P, at most one new and hence all seven old.
- **Between-pentagon axis.** Up to a fifth-turn, use axis \(\theta/2\). Relative angular lists are \(-\theta/2+2\pi j/5\) and \(+\theta/2+2\pi j/5\). There are five distinct levels, each of multiplicity two, so at least four old levels must be realized.

Rotations by a fifth-turn act transitively on each type of line (directions are modulo \(\pi\)); reflecting in the inter-pentagon axis swaps the own-pentagon types. These cases cover every possible bisector, so we need not suppose that P lies on any particular ray, only on the representative line with a signed radius t.

### Exact variable-phase check

Put \(e=\exp(2\pi i/5)\), \(Y=\exp(i\theta/2)\), and
\[
 C_{j,r}=e^jY^r+e^{-j}Y^{-r}.
\]
For the between-pentagon axis the projection values are \(C_{j,1}\) for \(j=0,\ldots,4\). For the own-pentagon axis they are \(C_{j,0}\) for \(j=0,1,2\) and \(C_{j,2}\) for \(j=0,\ldots,4\). The old squared chord lengths in both cases are \(2-C_{1,0},2-C_{2,0}\) and \(2-C_{j,2}\) for \(j=0,\ldots,4\).

Choose two distinct proposed old assignments \(s_i\mapsto u,s_j\mapsto v\), and put \(\alpha=v-u,\ \beta=s_i-s_j\). They give \(t=\alpha/\beta\), since \(\beta\) is never zero on the open phase range. The constraints for a third and fourth assignment and the first assignment are the three polynomial conditions obtained by clearing denominators in
\[
 E_{k,w}=\beta^2(1-w)+\alpha^2-\alpha\beta s_k=0 .
\]
The second assignment then follows by subtraction. To clear denominators multiply every projection or chord expression by \(Y^2\) and every cubic expression by \(Y^6\); discard any remaining powers of Y. This is harmless since \(Y\ne0\).

The between-axis audit chooses four of five levels and injects them into the seven old values, giving \(\binom54(7\cdot6\cdot5\cdot4)=4200\) rows. The own-axis audit first assigns both fixed within-pentagon values to two ordered distinct levels and then chooses any two other levels assigned to distinct mixed chords. That is a necessary condition for all seven assignments and gives \(8\cdot7\binom62(5\cdot4)=16800\) rows.

For each row, use a fraction-free Euclidean algorithm in \(\mathbb Q(e)[Y]\) (the integer power basis for e modulo \(1+e+e^2+e^3+e^4\)). A degree-zero gcd of the third and fourth constraints already rules the row out. Otherwise take the gcd with the first-assignment condition, and remove common factors with \(Y^d-1\) for every \(1\le d\le20\). These removals cannot lose a real geometric phase: \(0<\arg Y<\pi/10\) and thus \(0<d\,\arg Y<2\pi\). For every remaining nonconstant gcd the check verifies that it divides the cleared \(\alpha^2-\beta^2\), or that the latter polynomial is identically zero. This makes \(t=\pm1\), a point on the original circle. If all three constraints vanish identically for a row, the row is closed only by the identically-zero alternative for \(\alpha^2-\beta^2\). We use exact divisibility, so isolated algebraic phases, repeated roots, and roots at other field conjugates do not require separate numerical tests.

The companion source [cocircular-ten-pentagons.js](cocircular-ten-pentagons.js) gives the following all-exact replay:

| Axis type | Rows | Third/fourth gcd constant | Constant after first assignment and removing forbidden phases | Forces point on circle | Unresolved |
|---|---:|---:|---:|---:|---:|
| Between | 4,200 | 2,709 | 1,471 | 20 | 0 |
| Own | 16,800 | 14,890 | 1,900 | 10 | 0 |

It follows that no noncentral off-circle P is possible. At most the center is available, not seven points. Both Kneser branches are now eliminated, proving the theorem.

## Scope and replay

Run each of the two companion .js files with Node.js 16 or later. The arithmetic uses BigInt only; compare with [cocircular-ten-replay.txt](cocircular-ten-replay.txt). The geometry classification and both finite row counts are independent of any unknown planar distance graph realization. The current result does not exclude nine cocircular points and does not decide the case with diameter vertex-cover number at least four.
