# Ranked deficit words for the five-angle seven-cycle

**Proposition.** An eight-distance planar set containing a diameter seven-cycle with five distinct turn deficits has, up to cyclic rotation and reversal, one of 544 ranked deficit words in the exact checker. The checker retains 4,941 necessary placements of offset-two distance labels. This is a finite rank filter, not an exclusion of the remaining continuous geometries.

Normalize diameter to one, and rank the distinct positive deficits \(a_1<\dots<a_5<\pi/3\). The [canonical star description](../diameter-odd-trunk-two-deficits.md) gives total deficit \(\pi\). The five boundary squared lengths are \(S_c=2-2\cos c\); a pair of successive star deficits \(a,b\) gives a chord of ordinary convex offset two with squared length
\[
 F(a,b)=3-2\cos a-2\cos b+2\cos(a+b).
\]
This function strictly decreases in either angle. The [offset-maxima theorem](../diameter-odd-trunk-offset-maxima.md) ensures that some offset-two length exceeds every boundary length. Denote the largest novel offset-two squared length by \(H\). With the unit and five known side levels, there is room for at most one additional distinct level besides \(H\). If that level \(X\) occurs on an offset-two chord, insert it into any of the six gaps among the ordered side levels, always below \(H\). In particular it is **not** assumed to exceed the largest known side. If \(X\) is not used, different gap placeholders are counted once.

For each canonical ranked deficit word, list its distinct unordered adjacent pairs, including repeated-rank pairs. Assign each to one of the ordered levels, requiring \(H\) to occur. If a sorted pair is coordinatewise no larger than a second pair with one strict inequality, its assigned squared value must be strictly larger, by strict monotonicity of \(F\).

A second exact rank condition uses contraction at a common argument. For fixed \(m\in(0,\pi/3)\), put \(\lambda_m(x)=2\arcsin(\sqrt{F(x,m)}/2)\). With \(s=\sin(m/2)\), \(y=\sin(x+m/2)\), we have \(F=1+4s^2-4sy\) and
\[
 \sin^2\lambda_m(x)-4s^2(1-y^2)
 = (1-4s^2)\bigl((3+4s^2)/4-2sy\bigr)>0.
\]
The last factor is at least \(3/4+s^2-2s=(s-1/2)(s-3/2)>0\). Since \(F=2-2\cos\lambda_m\), differentiating shows \(-1<\lambda'_m(x)<0\). For \(a<b\) it follows that \(a+\lambda_m(a)<b+\lambda_m(b)\). In particular it is impossible simultaneously to have \(F(a,m)\ge S_b\) and \(F(b,m)\le S_a\). The checker imposes this using the assigned positions in the ordered palette, including optional new levels, for every pair of adjacencies with a common argument.

## Half-integral feasibility

For a known value \(S_c\), or for a novel assignment below the next known value \(S_c\), the physical equality gives \(F(a,b)\le S_c\). Since \(F\) strictly decreases and
\[
 F(a,\pi/3)=2-2\cos(\pi/3-a),
\]
we necessarily have \(a+c>\pi/3\) and \(b+c>\pi/3\). Scale all unknown deficits by \(3/\pi\). With multiplicities \(m_i\), the physical ordered coordinates \(y_i\) satisfy \(0<y_1<\cdots<y_5<1\), the strict pair-sum constraints just derived, and \(\sum_i m_i y_i=3\). Multiplying the physical coordinates by a scalar just below one preserves all strict pair-sum constraints. Thus the weakly ordered closed polytope \(0\le y_1\le\cdots\le y_5\le1\) with each required sum at least one has a vertex with weighted sum less than three.

All vertices are half-integral: the active equalities only equate coordinates, pair coordinates to sum one, or anchor them at zero or one. An unanchored connected component has one free parameter unless a parity conflict forces all its coordinates to \(1/2\). Components anchored at zero or one give entries only zero and one. Thus it suffices to enumerate the nondecreasing five-tuples with entries \(0,1/2,1\), allowing equal artificial coordinates. The verifier works in doubled coordinates and performs all tests with integers.

## Exact counts

| Gate | Count |
| --- | ---: |
| Ranked words up to rotation and reversal | 1,200 |
| With a rank-and-contraction-compatible assignment | 1,194 |
| With an assignment passing the angular filter | 544 |
| Distinct surviving label placements, deduplicating unused \(X\) gaps | 4,941 |

The last count splits into 1,367 for multiplicities \(3,1,1,1,1\) and 3,574 for \(2,2,1,1,1\). These are necessary placements only; triangle closure and exact equality of the chord values are not imposed.

**Replay.** Run Node.js on the companion verifier and compare its stdout to the paired receipt.
