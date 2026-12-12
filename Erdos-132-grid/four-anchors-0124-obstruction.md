# An obstruction from the collinear pattern \(0,1,2,4\)

**Theorem (computer-assisted).** Let \(S\subset\mathbb R^2\) have at least 17 points and at most eight distinct positive distances. If \(S\) contains four collinear points similar to \(0,1,2,4\), then some line contains five points of \(S\). Consequently this four-point pattern is excluded from a hypothetical 17-point counterexample to Erdős #132, by the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md).

More precisely, fix the four anchors at \((0,0),(1,0),(2,0),(4,0)\), and require exactly four points on their line. Then there are exactly 16 anchored sets of size 17 and one of size 18, all with maximum collinearity 5. All have eight squared distances \(1,3,4,7,9,12,13,16\); their rare distances, those appearing on at most the number of points, have squares \(9,12,13,16\). There is no larger set with exactly those four points on the anchor line.

## Proof

If the anchor line already contains a fifth point there is nothing to prove for the obstruction. In the other case at least 13 points are off that line. Their distances can be tracked with the exact affine method from the [equally spaced four-anchor case](four-equally-spaced-eight-distance.md); here there is no reflection across a vertical bisector that permutes the four anchors.

Pad the squared distances to eight increasing positive entries if necessary. The anchors use squares \(1,4,9,16\), leaving four unknown entries in each of \(\binom84=70\) possible increasing positions for the known entries. For an off-line point with squared radius \(r_j\) to \((j,0)\), \(j=0,1,2,4\), the necessary and sufficient equations for its profile are
\[
r_2-2r_1+r_0=2,\qquad r_4-4r_1+3r_0=12,\qquad
x=(r_0-r_1+1)/2,\qquad h=r_0-x^2>0.
\]
The profile gives the two points \((x,\pm\sqrt h)\). Ordering the radii is equivalent to ordering \((x-j)^2\). Accordingly every tuple is enumerated by trying the intervals and tied orders cut out by the pairwise anchor midpoints and substituting all increasing palette subsequences into those ranks. Each viable profile defines an affine flat by the first two equations.

Intersect profile flats as in the four-equally-spaced replay, using exact rational reduced rows and Fourier–Motzkin elimination for strict palette order. A profile contributes a weight of two whenever it is identically compatible on the current flat. Any profile that can occur at the actual palette is either active already or cuts down the current flat by at least one independent equation. Following these cuts must reach a flat with active weight at least 13. Pruning happens only when even the compatible profiles have combined weight less than 13, and cannot remove that path. A fixed nonpositive \(h\) is always excluded.

The verifier obtains 3,978 viable tuple appearances and visits 13,675 order-specific flats. Of 80 critical flats with 13 or more signed candidates, 72 are full rank and eight have rank 3. **All active profiles on all 80 have constant geometry on their flat.** In particular no unresolved algebraic curve or sampling assumption is needed for the eight nonfinite flats. For each such flat enumerate signed vertex subsets. Their exact squared lengths, including lengths to the anchors, may only use as many colors outside the constant palette entries as there are nonconstant entries. This is a necessary upper bound, even if several of the nonconstant entries are linked. For rational \(x,h\), these pair lengths have exact form \(A\pm\sqrt B\) with rational \(A,B\), so distinctness is tested without approximations. This eliminates every critical flat but one of full rank, with the palette \(1,3,4,7,9,12,13,16\).

For that single palette, the verifier constructs every off-line vertex directly from the first two radii and tests the last two radii. There are 20 signed vertices. Join a pair only if its squared length is exactly in the palette and enumerate all cliques of at least 13 vertices. There are 16 cliques of size 13 and one of size 14. Checking exact integer determinants in the scaled coordinates \((2x,2y/\sqrt3)\) confirms a maximum collinear subset of size exactly 5 in every resulting set with the four anchors. The same enumeration gives the squared spectrum and rarity counts above.

**Replay:** Run [verify_four_anchors_0124.js](verify_four_anchors_0124.js) with Node.js 18 or newer. It has no dependencies. The finite affine and distance checks use guarded integer arithmetic and BigInt rationals. The verified result concerns only this four-point pattern, not general non-arithmetic four-tuples.

## Why this is the only nonsymmetric four-anchor pattern with four distances

Let the consecutive gaps be \(a,b,c>0\). If \(a=c\), the four distinct-distance condition becomes \(a\ne b\) and leaves a symmetric one-parameter family. If \(a\ne c\), reverse if necessary so \(a<c\). The two pair sums \(a+b<b+c\) and the total are three distinct distances, all greater than both \(a\) and \(b\) except that \(a+b\) can be smaller than \(c\). To have only four distances, \(a\) and \(b\) must therefore coincide. The distinct \(c\) is smaller than \(b+c\) and the total, so it must equal \(a+b=2a\), giving gaps \(1,1,2\) after scaling. The symmetric one-parameter family is not covered by this argument.
