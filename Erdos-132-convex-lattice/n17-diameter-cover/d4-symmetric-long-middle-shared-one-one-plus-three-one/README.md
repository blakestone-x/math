# Long middle symmetric arc: single-contact one-plus-three full-palette sector has at most fifteen points

**Theorem.** Let \(S\) be a planar set of diameter one determining at most eight distances. Suppose a degree-four diameter vertex \(O\) has unit neighbors on a strict short arc of consecutive gaps \((a,b,a)\), with \(0<a<b\), \(\delta=2a+b<\pi/3\). If a true crossing has exactly one extreme contact and reveals three distinct novel lengths with one novel incidence at one endpoint and all three at the other, then \(|S|\le15\). Thus the sector is excluded at seventeen points without a diameter-cover assumption once the crossing is specified.

A true crossing is a diameter edge with both endpoints outside \(O\)'s star. A novel length lies outside the four anchor chord lengths and the diameter. The one-plus-three distribution has exactly one shared novel label and the full eight-distance palette. Contactless, two-contact, and other incidence distributions are not needed or asserted in this packet.

## 1. Primary angular ledger and reconstruction

Use the [long-middle order ledger](../d4-symmetric-long-middle/README.md) with its contraction, inverse-span radius, rotor, and triangle tests. Filtering its original signed generator to three revealed labels, one extreme contact, and the \(1+3\) distribution gives **103 signed rows on 51 list pairs**. The executable digests the unchanged primary file before inserting just that scope filter in its row selection; all feasibility tests on the selected rows are identical. We retain all allowed signs per pair without relying on an extra linear projection of the angle ratios.

Both endpoint lists are near-to-far. Reflect their labels with the arc if needed so \(P\), the endpoint having three known old radii, is below the midpoint. The other endpoint \(Q\) has one known old radius and all three novel labels. With \(A=a+b/2,\ B=b/2,\ u=\tan(A/2),v=\tan(B/2)\), the arc has midpoint coordinates \((C,-T),(c,-s),(c,s),(C,T)\), with \(C=\cos A,T=\sin A,c=\cos B,s=\sin B\). The long-middle chamber is \(A/3<B<A\); its tangent inequalities and \(T<1/2\) are imposed outwardly. The closed phase rectangle
\[
 1/12\le u\le9/32,\qquad 1/36\le v\le9/32
\]
covers all physical phases. Indeed if \(P\) has the contact, contraction from an old nonunit radius to unit yields \(\pi/3<2\delta\). If \(Q\) has the contact, the shared tag at \(P\) is below \(2\delta\), and contraction at \(Q\) from the same tag to unit yields \(\pi/3<3\delta\). Thus \(u>\pi/36>1/12\); also \(b>\delta/3\) implies \(v>\pi/108>1/36\). The upper bounds follow from \(B<A<\pi/6\).

Reconstruct \(P\) from the first and last known anchor radii with the [oriented negative-root construction](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions); independently compare the third known incidence. Transfer the measured shared novel square to \(Q\). Ordinarily the shared and old radii now determine \(Q\) by the reflected version of that same construction. Check \(PQ=1\), the outside sectors, the shared-square equality, strict novelty order and monotonicity along the lists, and the projected signs or equality of the radii. Both radial squares must be observed nonunit labels; for a radius sharing its own endpoint's anchor tag use the additional exact linear identity \(2X\cdot A_i=1\), if that incidence is to \(A_i\).

### Nonsingular radial charts at an outer-gap collapse

The transferred pair of anchors for \(Q\) can be separated only by the outer gap \(a\). To cover those cells without division by a potentially vanishing chord, use \(Q\)'s one old radius \(r^{1/2}\) at \(Y\) and branch over the **nonunit** labels of \(OQ^2\).

* If the radial square \(d\) is an old or transferred value, use the unit-length direction \(Y\) and its perpendicular. The projection of \(Q\) along \(Y\) is \(x=(1+d-r)/2\); its tangential coordinate is \(\pm\sqrt{d-x^2}\). The side beyond the entire arc fixes the sign (negative in the lower reflected coordinates). No variable circle denominator occurs.
* If the radial square is one of \(Q\)'s two still unmeasured novel values at \(X\), it equals \(|Q-X|^2\), so \(Q\cdot X=1/2\). In the orthonormal frame of \(X\) and \(X^\perp\), fix the first coordinate at \(1/2\) and intersect the circle at \(Y\) with squared radius \(r\). Both signs of the quadratic root are allowed until a strict required property excludes them.

All branches are subjected to the same old, transferred, and full-palette tests. These charts therefore cover every full-palette candidate even on cells approaching coincident anchor centers. The switch uses the lower interval bound of the transferred pair's squared center gap, and a coarse unresolved denominator elsewhere is retained for subdivision.

### Strong rotor guard for a small contact endpoint

Let \(Q A_0=1\) in the usual orientation with \(A_0=1\), and put \(q=Q\) in the complex plane and \(\lambda\) the near angle of \(PA_0\). The [opposite-contact rotation formula](../diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning) writes
\[
 P-A(s)=-i\bigl(\ell_{\lambda}e^{-i\lambda/2}(1-q)+\ell_s e^{is/2}\bigr)
\]
for the anchor of offset \(s>0\). Even without its usual inequality \(\lambda+s\le\delta\), the inner cross term is positive whenever \(|q|<1/2\): since \(\lambda,s\le\pi/3\),
\[
 \Re\bigl(e^{-i(\lambda+s)/2}(1-q)\bigr)
 \ge\cos((\lambda+s)/2)-|q|\ge1/2-|q|>0 .
\]
Thus every non-near incidence of \(P\) exceeds its corresponding old chord whenever the contact endpoint is this small. The reflected rule holds for the other contact placement. This discards apparent high-aperture degeneracies in the pair with the opposite lists \((n_1,n_2,b,n_3)\), \((n_3,g,\delta,1)\): the old \(b\) incidence is below its offset chord \(g\). The checker uses this guard only with a certified radial upper bound below \(1/2\). It also uses the ordinary rotor inequality \( \lambda+s>\delta\) for a slot assigned a level at or below its offset chord; the same positive-cross-term proof excludes all lesser values too.

## 2. Two collapsed outer-gap pairs admit at most fifteen points

The only boundary finishes have the three-novel endpoint's list \((a,n_1,n_2,n_3)\). Its near radius to the extreme \(F\) equals \(\ell_a\). The checked phase inequalities give \(\ell_a<1/100\) and put the three old long squares \(S_b,S_g,S_\delta\) in \([0.97,1.03]\). Hence the incidence to the next anchor (tag \(n_1\)) is at most \(2\ell_a<0.02\) by triangle. The other two novel squares differ by at most \(2\ell_a\) from \(F\)'s long squares to their corresponding anchors: both original distances are at most one. Thus the full observed palette has just two short lengths, both below \(0.02\), and all other squared levels in \([0.95,1.05]\). No extra unobserved length is allowed. This guard depends only on the old phase bounds and that near-order list, not on the existence of an exact support.

Equality or adjacency at either short length is an equivalence relation by the triangle inequality, since two short edges have sum below every long edge. A class comprises a planar set with at most two distances, hence has at most five points by the independent finite determinant check below. There can be at most three classes. Indeed four representatives would have all six squared distances in \([0.95,1.05]\). The doubled Gram matrix at any representative is \(I+J+E\), with each diagonal error at most \(0.1\) and each off-diagonal error at most \(0.15\). The maximum absolute row sum of \(E\) is at most \(0.4\), so this symmetric matrix is positive definite of rank three, impossible for three planar vectors. Consequently the set has at most \(5\cdot3=15\) points.

### Independent exact planar two-distance cap

Normalize the smaller squared level to \(1\), and write the other as \(t>1\). For every assignment of the six squared edges on four vertices to \(1,t\), form the doubled Gram determinant at the first vertex: if its diagonal is \(x,y,z\) and its off-diagonal is \(p,q,r\), the determinant is \(xyz+2pqr-xr^2-yq^2-zp^2\). Evaluating the 64 choices as polynomials in \(t\) gives eleven coefficient vectors, checked explicitly in the verifier. Factoring this short table, every possible root above one belongs to one of
\[
 t-2,\quad t-3,\quad t^2-3t+1,\quad t^2-4t+1.
\]
(The quadratics are irreducible over the rationals, with nonsquare discriminants.) For each factor keep the quadruple labelings whose determinant polynomial is divisible by it. This admits 3, 10, 12, 24 local quadruple patterns respectively. Starting from the four sorted two-color triangle types, append vertices whose new edge tags complete only permissible quadruples. The counts at orders 3, 4, 5, 6 are respectively \((4,1,0,0)\), \((4,6,6,0)\), \((4,4,4,0)\), and \((4,12,0,0)\). Thus no six-point assignment exists for any squared ratio. The argument also covers a class using only one of its two allowed lengths.

## 3. Sole compact rectangle and replay

The only other terminal pair has near-to-far lists \((a,n_1,n_2,n_3)\) and \((n_1,b,\delta,1)\) (using \(n_i\) for the three novel labels in increasing order). All 12 terminal cells lie in the rectangle centered at \((22508587,12329182)/10^8\) with half-width \(6/10^8\). Its eight measured levels stay available throughout the conditional reconstructed support. Each extra point has measured radii to the four anchors: generate their two-circle intersections and filter by all seven reference distances and the full measured palette. The exact rectangle check yields **546 generated assignments and no extra point**. It does not assume an exact support exists or is unique.

The certificate counts **43,595 directed cells**, maximum depth 49, for the 51 pairs. Two pairs finish in 1,450 two-short high-band cells; the sole compact pair has 12 completions. The other 48 pairs have no support. There is no unresolved numerical box. Place this directory beside `d4-symmetric-long-middle` and `d4-symmetric-short-middle`, and run `node verify.js | diff -u replay.txt -`. Both immutable primary files are checked against their digests (commit `52f35278303633fb0e8fd339b1848404e2673ec0`). The short-middle file contributes only the general directed integer arithmetic and circle helpers; no short-middle geometry or rank inequality is assumed for this chamber.
