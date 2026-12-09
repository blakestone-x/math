# Short middle symmetric arc: double-contact one-plus-three reveals are impossible

**Theorem.** Let \(S\) be a planar set of diameter one with at most eight distances. Suppose a degree-four diameter vertex \(O\) has four unit neighbors on a strict short arc with angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). A true crossing cannot have two extreme contacts and reveal exactly three distinct novel lengths with one endpoint exhibiting all three novel lengths and the other exhibiting only one. Thus this fourteen-row double-contact sector is geometrically empty. It requires neither a lower bound on \(|S|\) nor a diameter-cover assumption once the specified crossing exists.

Here a true crossing is a diameter edge between two points off the star, and novel labels lie outside the star's four chord labels and the diameter. This theorem does not address one-contact or contactless one-plus-three reveals. For the complementary double-contact case where each endpoint exhibits two novel lengths, see the [two-plus-two theorem](../d4-symmetric-short-middle-shared-one-two-plus-two-double/README.md).

## 1. Phase cover and reconstruction of the endpoint with three known radii

Use the exact [short-middle primary ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles), with the old labels \(b,a,g=a+b,\delta,1\) in increasing order (the final \(1\) denotes the diameter). Each endpoint's list is in its own near-to-far order. Exactly fourteen three-reveal profiles have two contacts, one novel tag on one list, three on the other; the one tag is necessarily shared. Reflection of the symmetric anchor arc permits taking the endpoint \(P\) with only one novel tag to be the lower endpoint, even when its list occurs second in the canonical ledger pair. In that case swap the two lists and reverse the sign of the radius-comparison branch.

Use midpoint coordinates
\[
 A_0=(C,-T),\quad A_1=(c,-s),\quad A_2=(c,s),\quad A_3=(C,T),
 \qquad (C,T,c,s)=(\cos A,\sin A,\cos B,\sin B)
\]
with \(A=a+b/2,\ B=b/2\). Let \(u=\tan(A/2)\) and \(v=\tan(B/2)\). The contraction from an old nonunit tag to the unit contact at \(P\) gives \(\pi/3<2\delta\); hence \(u>1/8\). The full phase cover is \(1/8\le u\le9/32,\ 0\le v\le1/8\), with the strict chamber \(0<3B<A<\pi/6\) and the projected ratio/radius slices of each row. Use the [existing outward ratio and two-anchor formulas](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions). In particular, the two outermost chosen known radii of \(P\) give its projection and then its negative square-root branch, with the sign selected by its outside ray and radius \(<1\). Check its third known anchor incidence independently.

## 2. The endpoint with only one known incidence has a unique oriented reconstruction

The upper endpoint \(Q\) has its known contact \(Q A_0=1\) and the crossing distance \(PQ=1\). Thus it lies on two unit circles centered at \(A_0\) and the already reconstructed lower endpoint \(P\). Let \(V=P-A_0,\ m=|V|^2,\ M=(P+A_0)/2\). The centers are distinct (one is an anchor, the other is off the star), and their two possible intersections are \(M\pm\sqrt{1/m-1/4}\,V^\perp\), with \(V^\perp=(-V_y,V_x)\). Both centers have negative ordinate, and \(V_x=P_x-C<0\) by the outward ray and radius below one, so only the **minus** choice can have positive ordinate. The true upper endpoint is therefore
\[
 Q=M-\sqrt{1/m-1/4}\,V^\perp .
\]
This construction applies even when the known-incidence endpoint is second in the original pair. If its two centers cannot yet be certified distinct on a whole interval cell, retain and subdivide that cell. This avoids a hidden exceptional division at collapsing phases.

Check that \(Q\) lies beyond the upper extreme ray, has radius below one, and has the prescribed near-to-far label order. The two measurements of the common novel square must overlap; the other two novel squares are measured from \(Q\). All eight palette values have now been observed, so each radial square \(OP^2,OQ^2\) must lie in some measured label interval; there is no slot for a hidden additional length. Impose the declared strict order of all eight squared labels and the projected radius sign or equality. Each of these is a necessary outward interval test; none assumes the existence of a root or of any extra points.

## 3. Exact replay

The verifier uses integral outward arithmetic on the \(2^{55}\) grid, with both children covering a shared split boundary. The fourteen rows close with **11,182** directed visits, maximum depth 21. There are no completion or cluster gates, and no row survives the geometric tests. A still unresolved cell at the depth limit is a hard failure. The receipt lists the original zero-based primary row indices, both lists, cell totals and maximum depths.

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The verifier imports the immutable primary profiler and interval arithmetic at commit `52f35278303633fb0e8fd339b1848404e2673ec0` after digest verification. No floating-point rejection, external packages, or diameter-multiplicity cap are used.
