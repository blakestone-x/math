# The exactly-seven fixed-palette phase \(H_-=D_0\) is impossible

Consider a planar set with at least 17 points, diameter one, and at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a nonregular symmetric diameter five-cycle in the maximum fixed-deficit half. Reflect its nonaxial fixed leaf \(L\) so that it has positive ordinate. If the trunk and \(L\) measure exactly seven distances, the equality \(H_-=D_0\) is impossible. In addition, the same near-regular interval result below excludes the exactly-seven phases \(S_-=D_c\) and \(S_-=H_-\) for \(T_*<T\le.30910\).

## 1. Forced support and finite angle chart

Use the trunk coordinates and labels of the [six functional phase charts](../c5-symmetric-maximum-eight-fixed-phase-charts.md). Thus \(H_-=|L-X_3|^2\), \(S_-=|L-X_4|^2\), \(D_0=4T^2\), \(D_c=h^2+1/4\) and \(B=1-2T\), with \(T_*=(\sqrt5-1)/4<T<1/2\). In the \(H_-=D_0\) chart, the angle of \(L\) is obtained from its explicit unit-circle intersection \(L\cdot X_3=(1+D_c-D_0)/2\). The two other claimed near-regular charts also use their exact characteristic linear constraint; they are tested separately. For any chart retain each solution on the physically open arc \(0<L_y<T,\ L_x>0\). Delete the repeated label specified by the phase equality; precisely seven distinct labels are left in the physical target.

The cover condition forces one of three pairs of supporting sites:
\[
 (X_1,X_4),\qquad (X_1,X_2),\qquad (X_4,X_3).
\]
Indeed at least one middle site must support a leaf, else \(X_0,X_2,X_3\) cover the diameter edges. If \(X_1\) supports a leaf but \(X_4,X_2\) do not, then \(X_0,X_1,X_3\) form a cover; reflection gives the other case. Here the odd-trunk lemma supplies that all exterior diameter edges are trunk leaves.

For either required leaf with positive interior gaps \(\eta,\delta-\eta\), where \(\delta\) is the host's deficit, there is room for only one new length. Thus either one gap is a known length, which determines the other, or both are equal and the leaf is axial. At a middle site known gap labels are drawn from \(B,S_+,S_-,H_+,H_-\), subject to being strictly below \(D_c\) and to the chart's exact deleted equality. At a minimum site they are drawn from \(S_+,S_-\) strictly below \(B\); neither \(H\)-label can be used because \(H_->B\). Each option is constructed by rotating the appropriate unit spoke into the arc. Rotation is counterclockwise at \(X_1\) from \(X_1X_0\) and at \(X_2\) from \(X_2X_1\); it is clockwise at \(X_4\) from \(X_4X_0\) and at \(X_3\) from \(X_3X_4\). Angles are implemented by their unit sine-cosine pairs, including the axial half angle.

Reject a pair if any squared distance is greater than one, or if two of its squares are distinct from each other and from all seven fixed labels. If a new label is certified, the palette is complete. The eight references (trunk, fixed leaf, and both additional leaves) must then allow at least nine additional points. Every additional point is a circle intersection about \(X_0,L\), at unit separation. Its local components for squares \(a,b\) are \(x=(1+a-b)/2,\ y=\pm\sqrt{a-x^2}\). Keep both signs and test all reference squares, with the same rectangle counts as the [complete-palette middle-site proof](../c5-symmetric-maximum-fixed-leaf-full-palette-middle/README.md): either each box can accommodate just one extra point, or with one separated short label each box can accommodate at most three points and the eight references are included in this box count. If neither bound succeeds the cell is retained, not assumed empty. On \([.30910,1/2]\) the exact interval cover of the \(H_-=D_0\) phase gives 237 cells at maximum depth 15, zero remaining.

## 2. Exact near-regular Taylor comparison

The common regular boundary is not disposed of by numerical equality tests. In each of the three claimed charts, select the branch of the unit-circle intersection specializing to \(L=X_1\) at \(T_*\). The other branch is outside the open physical arc throughout the certified box \(T_*\le T\le.30910\), as the verifier explicitly checks. Each relevant angle and point varies smoothly there. In particular the possibly vanishing gap \(S_+\) is represented using the signed unit product for \(\theta-\phi\), not by differentiating its square root; the same method gives \(\theta+\phi\) for \(S_-\). The other angle-radical bases occurring in these cells are separated from zero. The extra label \(H_+\) stays strictly above the middle deficit square \(D_c\), checked by the same comparison below, so it is not needed as a gap in these near-regular charts.

For an analytic function \(f\) in the chart, keep its Taylor jet \(f^{(j)}/j!\), \(0\le j\le3\). The verifier evaluates two jets: an exact jet at \(T_*\) and a directed interval jet enclosing the derivatives throughout the full interval. The exact coefficient field is represented in the basis \(1,c,c^2,c^3\) with \(c=\cos(\pi/10)>0\) and
\[
 16c^4-20c^2+5=0,\qquad T_*=2c^2-3/2,\qquad w_*=2cT_* .
\]
Rational reduction uses the displayed identity, and inversion is certified by a rational linear solve. A radical seed supplied at \(T_*\) is checked by exact squaring, with the positive choice (for the fixed-leaf intersection the sign is itself interval-certified). At every level higher than the constant coefficient, ordinary convolution gives the sum/product rules and formal division or the square identity gives the division/radical rule. The interval version applies these same recurrences with outward rounding and nonzero denominators.

If two levels have equal exact jets through order \(j-1\) at \(T_*\), and their \(j\)th interval-jet difference has fixed strictly positive or negative sign, their values are distinct for every \(T>T_*\) in this shell, by Taylor's theorem. Direct disjoint enclosures also prove distinction. The same rule tests whether either angular gap is necessarily nonpositive, and whether a square must exceed one. An uncertified distinction is never used. For each pair of leaves from Section 1, mark those squares certified different from **each** of the seven fixed labels. Two such squares certified to be different from each other exceed the one-new-label budget. The third-order check is needed to compare certain tiny squares which agree to lower order at the regular endpoint.

On \([T_*,.30910]\) the resulting numbers of individual potential leaf options at \(X_1,X_4,X_2,X_3\), followed by surviving required pairs, are:
\[
\begin{array}{c|c|c}
S_-=D_c &(7,7,3,3)&0\\
S_-=H_- &(7,7,3,3)&0\\
H_-=D_0 &(7,7,5,5)&0 .
\end{array}
\]
No point-count completion is required in these regular shells. This and the exact finite count above cover the entire \(H_-=D_0\) chart under the exactly-seven assumption.

## Replay and limits

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js`. Outward enclosures all have denominator \(2^{55}\), and exact jet coefficients use rational four-coordinate field arithmetic. The other parts of \(S_-=D_c\) and \(S_-=H_-\), all of \(H_+=D_0\), and the six-or-fewer initial-color strata are not settled here. The proof likewise does not address the opposite symmetric half or five distinct deficits.
