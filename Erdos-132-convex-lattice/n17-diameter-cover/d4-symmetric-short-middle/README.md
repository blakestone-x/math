# Short middle symmetric degree-four arc: two novel labels are necessary

**Theorem.** Normalize the diameter of a planar set \(S\) to one. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors \(A_0,A_1,A_2,A_3\) on an arc with successive angular gaps \((a,b,a)\), where \(0<b<a\) and \(2a+b<\pi/3\). A *true crossing* is a diameter edge \(P Q\) disjoint from the star at \(O\). If \(S\) has at most eight distances and at least eleven points, then the eight incidences from \(P,Q\) to the four anchors reveal **at least two distinct distances outside the four anchor chord lengths and the diameter**. The theorem allows zero, one or two extreme contacts. It excludes neither the two- nor the three-reveal branch.

For seventeen points and a diameter cover of size at least four, the [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) supplies the strict aperture and a true crossing. Thus the theorem applies to every true crossing in this short-middle chamber. The last section makes the remaining anchor-profile and fixed-phase support search finite; it does not assert a finite list of absolute anchor phases or rule out their extension to seventeen points.

## 1. Straight angle profiles

Use near-to-far order at **both** endpoints, so the actual \(Q\)-anchor indices are reversed. The four angleified old nonunit labels are \(b,a,a+b,2a+b\), in this order. The unit label is \(\pi/3\); a distance with angle \(t\) has squared length \(S_t=2-2\cos t\). For vertices of \(S\), all these angles are in \((0,\pi/3]\). The permitted near offsets are \(0,a,a+b,2a+b\). The structure lemma gives strict angular monotonicity, endpoint radii in \((0,1)\), and a unit contact possible only in the far position. The seven references \(O,A_0,A_1,A_2,A_3,P,Q\) are distinct and strictly convex, hence no three collinear.

For an endpoint with radius \(r\), let \(\lambda\) be its angleified distance to the unit anchor at deviation \(\theta\) from that endpoint's ray. On the relevant acute range the two identities
\[
 \cos\lambda=(1-r^2)/2+r\cos\theta,\qquad
 (\partial_\theta\lambda)^2=1-\frac{2J}{1+\cos\lambda}-\frac{J^2}{\sin^2\lambda},\qquad J=(1-r^2)/2
\]
show that the derivative is positive, strictly less than one, and at fixed \(\lambda\) strictly increases with \(r\). Thus all three successive label changes are strictly smaller than \(a,b,a\), respectively. In particular each endpoint needs at least one novel tag. With no contact, the all-old four-list has middle change \(b\). With a contact, selecting any three old nonunit tags either gives the middle change at least \(b\), or takes \(b,a+b\) as its first two tags and has first change \(a\). This is also verified by the zero-novel enumeration.

For \(k=0,1,2,3\) revealed novel tags, interleave \(k\) ordered novel tags among the four ordered old nonunit tags; the unit follows all seven or fewer tags. All novel tags in that declared order must occur among the two lists, but only those revealed on the eight anchor incidences are declared. Independently choose increasing four-lists or increasing three-lists with unit appended. Reverse symmetry of the anchors permits keeping the unordered pair of lists (retain repetitions). Require positive strict angle order and contraction. With variables \((a,b,D,n_1,\ldots,n_k)\) and \(D=\pi/3\), all of these are strict homogeneous linear inequalities, including \(a>b>0\). The certificate uses rational Fourier–Motzkin to remove \(n_k,\ldots,n_1,D\), then normalizes \(a=1\). This is exact for **angular profiles**, not a substitute for geometric testing. Strictness rules out false allowance at a collapsed endpoint; equality radius has its own exact slice.

For each shared pair of tags the two inverse integrals measure the intervening angular spans. By the derivative formula, the endpoint with smaller radius must have strictly larger angular span; equal radii give equal spans. Impose the sign on every shared span at each of the three radius comparisons. Also, if \(r_P\le r_Q\) and the far \(P\)-tag is larger, the \(P\)-curve dominates the \(Q\)-curve pointwise at equal offsets: otherwise, compare their inverse integrals from the current tags to their far tags at that offset. The \(P\)-range would contain the \(Q\)-range, and the former inverse derivative is at least as large, contradicting their common length. If \(r_P<r_Q\) and the far tags are equal, this domination holds except at the last slot. The reversed test from the near tags says a smaller \(P\)-near tag with \(r_P\le r_Q\) forces the \(P\)-curve strictly below \(Q\), with the analogous strict-radius refinement for equal near tags. The other radius relation is read by exchanging \(P,Q\). At equal radius equality at any one equal offset forces equality at all offsets, since the inverse function then has the same offset. As both lists share their offset progression \(0,a,a+b,2a+b\), dominance compares a tag against every weakly earlier tag from the other endpoint (allow the indicated equal boundary slot). These tests use no rotor or multiplicity cap.

The residue counts, after imposing at least one radius branch, are:

| Distinct revealed novel tags | Zero contacts | One contact | Two contacts | Total |
|---|---:|---:|---:|---:|
| 0 |0|0|0|0|
| 1 |4|0|3|7|
| 2 |63|52|29|144|
| 3 |839|707|122|1,668|

The receipt records the geometrically necessary one-novel rows and the sign of \(r_P-r_Q\) for the chosen order. All four zero-contact rows have identical lists; their far tags are old nonunit. In each, equal radius and equality at a pair of reflected slots imply that \(P,Q\) reflect across the arc bisector (the deviation angles are on opposite sides and strictly positive). Set the arc arguments to \(-A,-B,B,A\), with \(A=a+b/2,\ B=b/2\). Because \(P Q=1\), they have coordinates \((h,-1/2),(h,1/2)\). The outer squared distance difference at each endpoint is \(2\sin A=\ell_{2a+b}\), strictly larger than \(S_{2a+b}\), contradicting an old nonunit far tag.

With two contacts the only one-reveal profiles, up to exchange, are:
\[
\begin{array}{c|cc}
 \text{row}&P&Q\\ \hline
1&(a,a+b,n,1)&(a,a+b,n,1)\\
0&(a,a+b,n,1)&(a+b,n,2a+b,1)\\
2&(a+b,n,2a+b,1)&(a+b,n,2a+b,1).
\end{array}
\]
Here the final \(1\) denotes the diameter rather than an angle.

## 2. Exact support verification for the three contact rows

Use \(u=\tan(A/2),v=\tan(B/2)\), so \(C=\cos A,T=\sin A,c=\cos B,s=\sin B\) are rational functions. Geometrically \(0<3B<A<\pi/6\). Each double-contact list has an old nonunit near tag. Contraction implies its angle plus \(2A\) exceeds \(\pi/3\); the old near angle is at most \(2A\). Thus \(A>\pi/12\) and \(u>1/8\). The domain \(1/8\le u\le9/32,\ 0\le v\le1/8\) covers the angular ranges: \(\tan(\pi/12)=2-\sqrt3<9/32\), while \(\tan(\pi/36)<1/8\) follows from \(\sin x<x,\cos x\ge1-x^2/2\) and \(\pi<22/7\). Necessarily \(u(1-3v^2)>3v-v^3\) and \(T<1/2\). Write
\[
 U=S_a=2-2(Cc+Ts),\quad V=S_{a+b}=2-2(Cc-Ts),\quad W=S_{2a+b}=4T^2.
\]
In rows 1 and 2 the endpoints again reflect. Unit contact to the far anchor gives \(h=C-\sqrt{1-(1/2+T)^2}\), the negative branch because the endpoint is on an outward ray with radius less than one. The near square is exactly \(1-2T\), required to equal \(U\) or \(V\) respectively. The other known interior square is \(V\) at \(P A_1\) in row 1, or \(W\) at \(P A_2\) in row 2.

In the asymmetric row, the near squares \(r=U,V\) at \(P,Q\), together with unit far, give the magnitude \(y=(1-r)/(4T)\) of the endpoint's ordinate and its abscissa \(C-\sqrt{r-(y-T)^2}\). Again the negative root is forced since the projection of its radius on the bisector is strictly below \(C\). Impose \(P Q=1\), the two specified old interior squares \(P A_1^2=V,\ Q A_1^2=W\) (here indices are in the *actual* anchor order), and the equal novel square \(P A_2^2=Q A_2^2\). This row has no actual solution by the exact cover.

Each interval calculation uses integers scaled by \(2^{55}\), rounding every multiplication, division and square-root enclosure outward. An interval whose upper radicand is negative is impossible; if its radicand straddles zero keep the nonnegative part. Every accepted cell is contained in a declared small rational box, or else split its longest edge dyadically. Boundaries are covered on both sides. Section 2 checks 93, 303, and 297 cells for rows 0, 1, and 2, with respective maximum depths 10, 40, and 42; row 0 has no survivors and rows 1 and 2 each have two accepted dyadic cells. The replay reports their bounding coordinate hulls. They are only enclosures of all admissible phase points; no uniqueness or existence of a root is needed.

## 3. Completion bound despite two unrevealed labels

For each reflected root hull, let the six measured squared values be the four anchor chord squares, one, and the shared novel incidence square. A further point has at most two squared labels outside these six to the seven references. If it has two known incidences, generate it by intersecting two circles. If it has exactly one known incidence, the six remaining incidences force an equal pair; intersect that pair's perpendicular bisector with its known circle. If its seven incidences are all unknown, they force an equal triple; use its circumcenter. The generators are complete, including tangencies and coincidences of generator outputs; a triple always has a nonzero determinant. The code drops a generated box if any squared distance is certainly over one, or if three pairwise disjoint squared-incidence intervals are all disjoint from the six known value intervals. A maximal-size family of pairwise disjoint intervals is obtained by selecting the least right endpoint and repeating. Undecided boxes are not silently dropped.

All remaining generated boxes either lie within distance \(10^{-3}\) of a reference, or inside one of two (row 1) or three (row 2) fixed squares of side slightly over \(2/1000\). For each such nonreference box, two distinct squared distances outside the measured palette are forced, both greater than \(1/1000\); the six measured squares also exceed \(1/1000\). Thus any set using a candidate there has all distances at least \(\sqrt{1/1000}\) and can contain at most one point of that small square, whose squared diameter is strictly less than \(1/1000\).

Here is the separate exact exclusion for a candidate \(Z\ne X\) within \(10^{-3}\) of a reference \(X\). The six measured values have disjoint enlarged squared bands, each obtained by adding a margin of \(1/250\) to its uncertainty interval. Every reference distance lies in its assigned band, and its perturbed squared value is in the same band (perturbation at most \(2\cdot10^{-3}\), by the diameter constraint). Only the two radial incidences \(OP,OQ\) can have a value outside the six measured labels, and even they lie strictly inside the band of the shared novel label. They are exactly equal by reflection. Each reference sees at most four others within a single band. All six far incidences of \(Z\) lie in bands separated from the tiny square \(Z X^2<10^{-6}\), which uses one of the two unmeasured labels. If the radial square is distinct from the six, it already uses the other unmeasured label, so only the radial band can change. If it is not distinct, at most one far band can change, since a single new label cannot lie in disjoint bands and each band has only one measured label. Accordingly at least two of the six reference incidences remain exactly equal to the corresponding \(X\)-incidences. Two circles through \(X\) centered at those two references have at most one other intersection, its reflection across their line. The replay gives **all 35 reference triple altitudes** greater than \(10^{-3}\) at every enclosed phase, using the squared determinant against each side. Thus the reflected intersection is over \(2\cdot10^{-3}\) away. This contradicts the near reference hypothesis. The argument does not require deciding the exact algebraic equality of the radial square with the shared measured novel square.

The two reflected supports therefore extend to at most nine and ten points respectively. Along with the zero-contact and asymmetric exclusions this proves the theorem.

## 4. Remaining profiles have finite support for each fixed anchor phase

This works independently of the directed check above. In either remaining ledger every crossing endpoint has at least one old measured anchor incidence, counting the unit label, because there are four slots and at most three novel labels. With at least two old anchor tags at one endpoint, it is determined uniquely: two circles about its two anchors have at most two solutions, and the outside-ray condition and radius \(<1\) put it on the side of their chord strictly closer to \(O\)'s half-plane. The other endpoint is one of at most two intersections of its known old anchor circle with the diameter-one circle about this first endpoint. The centers are distinct because the first endpoint is off the star.

If each has exactly one old label, each has the same three distinct novel labels. Subtract two pairs of equations of the form \(\lvert P-A_i\rvert^2=\lvert Q-A_j\rvert^2\) to cancel the squares of the radii and use \(\lvert A_i\rvert=\lvert A_j\rvert=1\). Because each three-anchor subset is noncollinear, the resulting two linear equalities express \(Q=M P\) with an invertible real linear map \(M\) in \(O\)-centered signed coordinates. Now \(P\) lies on its one old circle, and the equation \(\lvert(I-M)P\rvert^2=1\) is a centered conic. At most four points can satisfy both equations: the nonzero centered quadratic cannot be a multiple of the old circle's irreducible polynomial, whose nonzero linear term comes from its unit anchor center. This is the basic two-conic intersection bound (equivalently substitute the rational parametrization of the old circle and compare a polynomial of degree at most four, with the point at infinity of the parameter counted). No novel length needs to be guessed.

There is a simpler split of the both-one-old branch. Let \(k=0,1,2,3\) be the insertion slot of the sole old tag in an endpoint's near-order list. The spans between its two successive pairs of novel tags are
\((b,a),(a+b,a),(a,a+b),(a,b)\) respectively. Comparing the two shared spans by the inverse derivative formula leaves only equal slots or the unordered pairs \((0,2),(1,3)\): every other distinct pair either gives opposite strict signs, or gives equal radius by one shared span but a strict inequality at the other. Equal slots force reflection, and then the one old circle determines \(h\) uniquely by the outward-ray condition for \(P=(h,-1/2)\). Out of 1,668 projected three-reveal rows, 103 have one old tag at each endpoint: 76 equal-slot, 9 of type \((0,2)\), and 18 of type \((1,3)\). For any fixed phase pair, the two- and three-reveal lists have at most
\[
 2\cdot144+2(1668-103)+76+4(9+18)=3,602
\]
crossing support candidates, and duplicate support candidates can only reduce this count. Given an exact support, at most three labels are unknown outside the old palindrome arc and unit, so the [seven-reference finite extension pool](../diameter-degree-four-structure.md#4-finite-extra-point-pool-without-choosing-the-novel-lengths) applies. Remaining work is to rule out sufficient-cardinality extensions across the continuous phase domain in the two- and three-reveal branches.

## Replay

Run `node verify.js | diff -u replay.txt -`. The verifier has no external dependencies. Its strict inequality arithmetic is safe exact integer arithmetic with checked integer operations; its geometric arithmetic is outward BigInt interval arithmetic. A nonresolved phase cell or remaining point generator hard-fails; no stochastic or float check contributes to the certificate. This section imports only the convex crossing setup and matching existence from `diameter-degree-four-structure.md` at commit `5230ba7a7ee6a10327b65ed1ae344f1d33e9ceab`.
