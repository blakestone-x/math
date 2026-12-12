# Short middle symmetric arc: one-plus-three one-contact reveals force at most eight points

**Theorem.** Let a planar set \(S\) have diameter one and at most eight distances. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors on a strict short arc with gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). If a true crossing has exactly one extreme contact, reveals exactly three distinct novel lengths, and has one novel incidence at one endpoint and three at the other, then \(|S|\le8\). In particular this ninety-row shared-one sector cannot occur at seventeen points. No diameter-cover assumption is needed.

A true crossing is a diameter edge between two points off the star. Novel labels are outside the four anchor chord lengths and the diameter. This result covers neither the shared-one \(2+2\) one-contact distribution nor the contactless \(1+3\) distribution. See the [separate double-contact result](../d4-symmetric-short-middle-shared-one-one-plus-three-double/README.md) for \(1+3\) and two contacts.

## 1. Uniform phase cover and transfer

Use the [primary short-middle ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) with old tags \(b,a,g=a+b,\delta,1\); the \(1\) denotes the unit diameter. Both endpoint lists are in their own near-to-far order. Exactly ninety of the primary three-reveal rows have these novelty and contact distributions. Their one shared novel level is the sole novel incidence at the \(1\)-novel endpoint.

Reflect the arc and swap lists if necessary to make \(P\) the lower endpoint with three known incidences and one novel one. Reverse the signed radius comparison if the lists were exchanged. Put \(A=a+b/2,\ B=b/2\), and \(u=\tan(A/2),v=\tan(B/2)\). The arc midpoint coordinates are
\[
 A_0=(C,-T),\ A_1=(c,-s),\ A_2=(c,s),\ A_3=(C,T)
\]
with \(C=\cos A,T=\sin A,c=\cos B,s=\sin B\). The domain \(1/12\le u\le9/32,\ 0\le v\le1/8\) covers all phases, with the strict aperture, chamber and projected ratio conditions. If \(P\) has the main contact, contraction from a known nonunit tag yields \(\pi/3<2\delta\). If \(Q\) has the contact, the shared tag is bounded above by \(2\delta\) from the contraction at \(P\), and the \(Q\)-contraction from that shared tag to unit gives \(\pi/3<3\delta\). Thus in both cases \(u>\pi/36>1/12\).

Reconstruct \(P\) from its first and last measured old radii by the [oriented negative two-circle formula](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions), checking the third independently. The two selected old anchor positions span at least an outer gap \(a\) because there are three known positions. Transfer \(P\)'s single derived novel square to the shared slot of \(Q\); together with \(Q\)'s known old radius this normally gives the same oriented two-anchor reconstruction for \(Q\).

## 2. A nonsingular replacement for the inner-only transfer pair

If both \(Q\)'s known slots are the two inner ones, the direct transfer denominator can collapse with \(b\). Instead let \(F\) be the inner anchor of \(Q\)'s actual old radius \(r^{1/2}\), and intersect its circle with the **unit circle centered at \(P\)**. Let \(V=P-F,\ m=|V|^2\). The candidates are
\[
 Q=F+\alpha V\ \pm\sqrt{r/m-\alpha^2}\,V^\perp,
 \qquad
 \alpha=(r+m-1)/(2m),\quad V^\perp=(-V_y,V_x).
\]
Keep both branches unless a necessary outward test excludes them. In this geometry \(F\)'s argument is at least \(a\) above the first anchor's ray, whereas \(P\)'s argument is strictly below that ray. Consequently \(|P-F|\ge\sin a>0\): for an angular separation at most \(\pi/2\) use the perpendicular projection onto the ray of \(P\), and for one at least \(\pi/2\) the distance is at least one. The anchor/endpoint argument interval furnished by the [degree-four structure](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) ensures these are the relevant principal separations and cannot wrap around zero. Also \(a>\delta/3>\pi/27\) in this phase cover. Thus this replacement denominator remains uniformly positive as \(b\to0\). Any coarse cell that cannot yet certify a denominator is retained for refinement.

For each support branch, check all assigned radii, the two outside sectors, unit \(PQ\) and the matching shared square. As in the [one-contact two-plus-three method](../d4-symmetric-short-middle-shared-two-two-plus-three-one/README.md), use the opposite-contact rotor inequality, the exact strict radius comparison and the full observed palette. In particular neither radial square is unit, and if a proposed radial tag is also an incidence to \(A_i\), check \(2X\cdot A_i=1\) for the corresponding endpoint. The two new unshared squares from \(Q\), the shared one and the five old values are all eight available labels. There is no additional free radial label.

## 3. The sole compact rectangle admits only one extra point

The exact phase cover leaves only row 1568, with near-to-far lists \((a,n_1,n_2,n_3)\), \((g,n_2,\delta,1)\) in original ledger order. Its passing phase cells are enclosed in the rectangle centered at \((20325834,3578818)/10^8\) with half-width \(5/10^8\). Reconstruct both endpoints and keep all eight measured squares throughout that closed rectangle. This does not assume an exact isolated solution exists.

Any point outside the seven references must have measured radii to all four anchors. Generate every intersection of two such anchor circles and filter by the seven reference distances and the complete palette. Of 484 generated assignments on the rectangular enclosure, precisely six still need bounding, all contained in the same certified tiny coordinate box. Its squared diameter is below \(1/1000\), and every measured square is above \(1/1000\). It therefore contains at most one point of \(S\), giving \(|S|\le7+1\). No exact identification of the six generated formulas with each other is assumed.

## Replay

Place the directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The unchanged primary checker at commit `52f35278303633fb0e8fd339b1848404e2673ec0` is digest checked and replayed before importing its angular profiler and directed integer arithmetic. The phase cover has both sides of each split boundary, and an unresolved cell or candidate hard-fails. The receipt reports **35,930** directed cells, maximum depth 49. Eighty-nine rows have no support, and 11 terminal cells in row 1568 finish by the compact bound. The outward tests retain both alternative roots at 242 intermediate cells; both branches are enclosed whenever this occurs.
