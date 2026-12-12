# Short middle symmetric arc: double-contact shared-two reveals are impossible

**Theorem.** Let \(S\) be a planar set of diameter one with at most eight distances. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors on a strict short arc with angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). No true crossing with **two extreme contacts** can reveal three distinct novel lengths if one endpoint reveals two of them and the other reveals all three. This sixteen-row sector is geometrically empty. Once the specified crossing exists, no size or diameter-cover assumption is needed.

A true crossing is a diameter edge between points off the star. Novel lengths are outside the four chord lengths and the diameter. This packet covers the shared-two double-contact case. The contactless and single-contact versions are not asserted here.

## 1. Exact angular partition and phase cover

Use the [primary short-middle ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) with measured old labels \(b,a,g=a+b,\delta,1\), where \(1\) denotes the diameter. Read both endpoint lists in their own near-to-far order. In the whole three-reveal ledger there are 122 double-contact rows. The independently replayed partition is:

| Shared novel labels | Distribution of total novel incidences | Rows |
|---|---|---:|
| 0 | \(1+2\) | 26 |
| 1 | \(2+2\) | 56 |
| 1 | \(1+3\) | 14 |
| 2 | \(2+3\) | 16 |
| 3 | \(3+3\), necessarily reflected | 10 |

Here the distributions count one occurrence per endpoint of a shared label. In particular the last ten rows have identical lists in the actual ledger. The proof below addresses only the sixteen shared-two rows. The [disjoint three-reveal theorem](../d4-symmetric-short-middle-disjoint-three/README.md), [shared-one two-plus-two theorem](../d4-symmetric-short-middle-shared-one-two-plus-two-double/README.md), and [shared-one one-plus-three theorem](../d4-symmetric-short-middle-shared-one-one-plus-three-double/README.md) address the preceding three groups.

Reflect the symmetric arc if needed so the endpoint \(P\) with two novel incidences is the lower endpoint; reverse the radius comparison when swapping the two original lists. Put \(A=a+b/2,\ B=b/2,\ u=\tan(A/2),v=\tan(B/2)\). The midpoint coordinates are \((C,-T),(c,-s),(c,s),(C,T)\) with \(C=\cos A,T=\sin A,c=\cos B,s=\sin B\). The old chord squares are encoded rationally in \(u,v\). The contraction between \(P\)'s old nonunit tag and its unit tag gives \(\pi/3<2\delta\). Thus the phase rectangle \(1/8\le u\le9/32,\ 0\le v\le1/8\) covers the physical domain, with all strict chamber and projected ratio/radius conditions imposed by the [outward two-reveal method](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions).

## 2. Transfer both shared radii rather than dividing by a collapsing crossing-center gap

The far incidence of \(P\) is a measured unit and its one other measured old incidence is nonunit. Their two anchor circles reconstruct \(P\) by the oriented negative square-root branch of the cited method: in the midpoint coordinates of the chosen anchor pair, the outside ray and radius below one force \(P\)'s projection below the common anchor projection. The remaining two anchor squares of \(P\) are exactly the two shared novel values; measure them by directed intervals from the reconstructed \(P\).

**Transfer both** of these intervals to the indicated slots of \(Q\), together with \(Q\)'s known unit far slot. In \(Q\)'s near-to-far order use the *first* transferred radius and the unit far radius to reconstruct it by the same oriented formula, reflecting coordinates for the upper endpoint. Its second transferred radius supplies an independent necessary test. This transfer avoids the alternative method of intersecting the two unit circles centered at \(P\) and at \(A_0\); the latter centers can come arbitrarily close at an allowed boundary, whereas the transfer centers cannot.

Indeed in each of the two actual anchor reconstructions the far anchor is paired with a different anchor whose gap from it is at least \(a\). In the \(Q\) pair its first transferred radius lies in slot 0 or 1, since there are two transferred values with distinct slots and the unit is slot 3. Since \(b<a\) and \(\delta>\pi/6\), we have \(a>\delta/3>\pi/18\). The physical anchor-center separations are therefore uniformly positive throughout the possible range. A coarse interval that still cannot certify a denominator is retained for subdivision, not silently discarded. The collapsing row 1253 is checked by this same scheme and requires no point-extension, threshold boundary, or cluster exception.

Then impose \(PQ=1\), the correct outside sectors, all known incidences, the projected radius branch and both shared equalities. Match each radial square \(OP^2,OQ^2\) to one of the observed eight labels: the remaining novel level is supplied by the third novel incidence from \(Q\), so there is no additional label. The order and all matching tests use directed intervals.

## Corollary: no diameter five-cycle in the strict short-middle residual

At seventeen points with diameter cover at least four, the above chamber has **no diameter \(C_5\)**. For any candidate double-contact true crossing, zero or one novel reveal is impossible by the [primary theorem](../d4-symmetric-short-middle/README.md). If it has two novel reveals, then the [two-reveal symmetry theorem](../d4-symmetric-short-middle-two-asymmetric/README.md) and [reflected double-contact exclusion](../d4-symmetric-short-middle-requires-three/README.md) prohibit it under the cover assumption. If it has three novel reveals, the 122-row partition above is completely covered: the [disjoint theorem](../d4-symmetric-short-middle-disjoint-three/README.md), the [shared-one \(2+2\) theorem](../d4-symmetric-short-middle-shared-one-two-plus-two-double/README.md), the [shared-one \(1+3\) theorem](../d4-symmetric-short-middle-shared-one-one-plus-three-double/README.md), the sixteen rows proved here, and the [reflected shared-three double-contact theorem](../d4-symmetric-short-reflected-three-double/README.md) cover 26, 56, 14, 16 and 10 rows respectively. Thus a double-contact true crossing is impossible whatever its reveal count.

By the [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), \(G-O\) is bipartite, so any diameter \(C_5\) contains \(O\). Its two neighbors on that cycle would be the extreme anchors \(A_0,A_3\), since the interior anchors have degree one in the diameter graph. Its remaining path is \(A_0QPA_3\), necessarily a true crossing \(QP\) with a unit contact to each extreme. This contradicts the preceding exhaustiveness. No claim about a longer odd trunk or the full short-middle chamber follows from this corollary.

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The unchanged primary checker at commit `52f35278303633fb0e8fd339b1848404e2673ec0` is digest checked and replayed before importing its exact profile generator and \(2^{55}\)-grid directed arithmetic. The sixteen rows close with **15,658** directed cells, maximum depth 21; row 1253 uses 1,463 cells, depth 20. All split boundaries are covered; an unresolved cell at the depth limit hard-fails. No sampling, diameter multiplicity cutoff, or support extension is used.
