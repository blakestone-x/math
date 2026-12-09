# Short middle symmetric arc: no shared-two one-contact three-reveal crossing at seventeen points

**Theorem.** Let \(S\) be a planar set of at least seventeen points with at most eight distances and diameter one. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors on a strict short arc with successive gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). A true crossing cannot have exactly one extreme contact and reveal three distinct novel lengths with two shared between the endpoints. Equivalently its novel incidence distribution cannot be two at one endpoint and all three at the other. The theorem needs no diameter-cover assumption once such a crossing is specified.

A true crossing has both endpoints outside the star, and novel lengths are outside the four anchor chord lengths and the diameter. This excludes the 183 **one-contact** shared-two rows only. The [double-contact shared-two case](../d4-symmetric-short-middle-shared-two-two-plus-three-double/README.md) is separate. No contactless or shared-one result is asserted here.

## 1. Angular rows and transferred-radius phase reconstruction

The exact [primary four-anchor ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) gives 183 rows in this sector. Use the measured old labels \(b,a,g=a+b,\delta,1\), with the \(1\) denoting the unit contact. Both lists are in their own near-to-far order. By reflecting the arc and swapping the lists if necessary, take \(P\) to be the lower endpoint with two novel levels, and \(Q\) the upper endpoint with three. Reverse the declared radius branch when swapping lists.

Set \(A=a+b/2,\ B=b/2,\ u=\tan(A/2),v=\tan(B/2)\). In arc-midpoint coordinates the anchors are \((C,-T),(c,-s),(c,s),(C,T)\), where \(C=\cos A,T=\sin A,c=\cos B,s=\sin B\). Both possible contact placements have the same outward domain
\[
 1/12\le u\le9/32,\qquad 0\le v\le1/8,
\]
with strict \(v>0\), \(0<3B<A<\pi/6\), and the projected ratio/radius conditions. If the contact is on \(P\), its known nonunit tag and contraction to unit imply \(\pi/3<2\delta\). If it is on \(Q\), \(P\)'s old nonunit tag bounds the angle of each shared label from above by \(2\delta\) through strict contraction. Continuing along \(Q\)'s list to its unit contact gives \(\pi/3<3\delta\). Hence in both cases \(u>\pi/36>1/12\). The tangent upper guards are those in the [primary two-reveal phase cover](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions).

Use the [shared-square transfer](../d4-symmetric-short-middle-shared-two-two-plus-three-double/README.md#2-transfer-both-shared-radii-rather-than-dividing-by-a-collapsing-crossing-center-gap). First reconstruct \(P\) from its two known anchor circles, choosing the negative branch forced by radius \(<1\) and its outside ray. Transfer the two measured shared-square intervals to \(Q\)'s two shared slots. This gives three known radii for \(Q\), including its one old slot, permitting the same reconstruction with the first and last known slots. The middle known slot supplies an independent compatibility check. Three distinct known slots ensure this pair spans at least an outer gap \(a\), so it cannot degenerate at \(b\to0\).

If \(P\)'s only old circles are its inner slots with labels \(a,g\), there is a useful **exact denominator cancellation**. Since \(S_g-S_a=4Ts\) and the two anchors have ordinates \(\mp s\), subtraction gives \(y_P=-T\) directly, and the projection is
\[
 x_P=c-\sqrt{S_a-(T-s)^2}.
\]
This is valid for every \(s>0\) and extends as an enclosure across the collapsed boundary. Other two-circle denominators, if not certified positive on the whole cell, cause the cell to be retained for further subdivision, not discarded.

In addition to unit \(PQ\), radius sign, shared-square checks and outside sectors, impose the strict order and complete-palette radial tests. A radial square must be a **nonunit** observed label, since the crossing endpoints are not among \(O\)'s four unit neighbors. If a radial candidate has the same tag as the endpoint's incidence to \(A_j\), impose \(2X\cdot A_j=1\) for that endpoint \(X\); this is the exact equality of \(|OX|^2\) and \(|X-A_j|^2\). These linear tests avoid false overlaps at a phase whose radii approach one.

We also impose the [opposite-contact rotor inequality](../diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning). If \(Q A_0=1\) and some \(P\)-tag at offset \(s\) is at most the corresponding chord \(\ell_s\), the angularized near label \(\lambda\) of \(P A_0\) must have \(\lambda+s>\delta\). The cited rotation proof gives the strict conclusion equally for a tag below the chord: if \(\lambda+s\le\delta\), its positive cross term forces the actual incidence to exceed \(\ell_s\). Apply the reflected form when the contact is at the other end. In the checker the two nontrivial offsets are \(a,g\), and the corresponding necessary lower bounds for \(PA_0\) are \(\ell_g,\ell_a\) respectively.

## 2. The unique small-gap boundary row

Only row 705 reaches the aperture-collapse guard, with near-to-far lists
\[
 P:(n_1,g,n_2,\delta),\qquad Q:(n_1,n_2,n_3,1).
\]
The verifier puts \(\ell_b<10^{-4}\), \(\ell_{n_1}<10^{-3}\), the four squares \(S_a,S_g,S_{n_2},S_{n_3}\) in \(0.267949\pm0.005\), and \(S_\delta\) in \(1\pm0.005\). The unit is already in the latter band. All eight distances are measured, so these lists account for the whole palette, including the two short lengths.

Here is an analytic short-ratio bound valid on every terminal cell. Write \(D=P-A_0,\ W=Q-A_0,\ U=A_1-A_0,\ \ell=|D|=\ell_{n_1}\). Unit \(Q A_0\) and \(PQ\) give \(|W|=1\) and \(D\cdot W=\ell^2/2\). Decomposing \(D\) along \(W\) and its perpendicular (of coefficient at most \(\ell\)) gives
\[
 S_g-S_a=|D|^2-2D\cdot U
 \le 2\ell^2+2\ell\,|\det(W,U)| .
\]
Here \(|U|\le1\) has been used, and the bound is independent of the sign of the perpendicular component. The exact cells verify \(|\det(W,U)|<4/25\) and \(\sin a>1/3\). Since \(S_t'=2\sin t\) and \(b=g-a\), the left side exceeds \(2b/3\), while the right side is below \(0.322\ell\). Thus \(\ell>2b>2\ell_b\).

The two short lengths therefore have ratio greater than two. Short adjacency partitions the set into equivalence classes, since a two-step short path has length below every long distance. By the [two-short-length class argument](../d4-symmetric-short-middle-requires-three/README.md#nearly-saturated-aperture-and-tiny-middle-gap), such a class has at most three points. The interclass representatives lie in the two specified long squared bands, and the independently replayed two-band Gram test leaves 28 local quadruple patterns and no six-point assignment (prefix counts \(4,13,1,0\)). There are at most five classes, hence at most fifteen points. The geometric inequality does not require deciding exact identities of any limiting labels.

## 3. The four compact phase rectangles

The other surviving rows have small tangent-phase rectangles centered at
\[
 (17470888,3715699),\quad(15283498,4036292),\quad
 (18445369,5584217),\quad(15932832,2664824),
\]
divided by \(10^8\), each with half-width \(5/10^8\). These correspond to original row IDs 1571, 1629, 1636 and 1643. Keep all eight measured levels, reconstruct both endpoints by the transfer method, and generate every possible extra point from its measured radii to any two anchors. Filter by all seven reference distances. The first, second, and fourth rectangles have no surviving point. The third has two tiny coordinate boxes; each has diameter squared below the minimum measured squared level, hence at most one point. The respective caps are \(7,7,9,7\). No assumption of uniqueness or existence of an exact phase root is needed, and the four checks cover the entire closed rectangles.

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The script checks and replays the immutable primary profiler and directed \(2^{55}\) arithmetic at commit `52f35278303633fb0e8fd339b1848404e2673ec0` before the one-contact tests. The exact receipt reports **127,529** directed cells, maximum depth 51. Of 183 rows, 178 are geometrically empty; row 705 has 21 two-band finishes, and the four compact rows have 61 completion finishes. It contains the two-band certificate, all phase rows, the four compact extension checks, and totals. Every unresolved cell or extra point generator is a hard failure, and no floating-point sampling contributes.
