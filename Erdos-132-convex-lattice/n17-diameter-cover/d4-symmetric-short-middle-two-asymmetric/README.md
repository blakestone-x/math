# Short middle symmetric arc: every two-reveal crossing must reflect

**Theorem.** Let a planar set have diameter one, at least seventeen points, at most eight distances, and a degree-four diameter vertex \(O\) with four unit neighbors on a strict short arc of angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). If a true crossing \(PQ\) reveals exactly two distinct novel lengths in its eight anchor incidences, then \(P,Q\) are reflections across the arc's midpoint line. Both novel lengths occur at both endpoints. There are thirteen remaining reflected angular rows after the reflected-offset guard, two with no contacts and eleven with two contacts; none has one contact. This does not exclude the thirteen reflected rows or any three-reveal case.

For Erdős–Pach #132, the [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) supplies a true crossing if the diameter vertex-cover number is at least four. The theorem applies separately to every true crossing. The case of novel lengths at different endpoints with neither shared was excluded in the [disjoint two-reveal theorem](../d4-symmetric-short-middle-disjoint-two/README.md).

## 1. The 88 shared asymmetric profiles

Use the [primary short-middle ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) at commit `52f35278303633fb0e8fd339b1848404e2673ec0`. The old angle labels are \(b,a,g=a+b,\delta,1\) in increasing order, where \(1\) refers to the diameter. The new labels are \(n_1<n_2\) in their declared order among these old ones. Lists are near-to-far for both endpoints. In a reflected geometry the two lists coincide; if the lists coincide, equal inverse angular spans imply equal radii, and equal radii with any matched reversed anchor distance force the endpoints to reflect across the arc midpoint. Thus nonreflection is equivalent here to distinct lists.

Among the 144 primary two-reveal rows, there are 14 with neither label shared, 88 with at least one label shared and distinct lists, and 42 with identical lists. The [disjoint two-reveal verifier](../d4-symmetric-short-middle-disjoint-two/README.md#1-fourteen-disjoint-assignment-profiles) proves the reflected-offset guard, removing 29 of the 42 identical-list rows. The 88 distinct-list shared rows (60 with one shared label and 28 with both) are checked here.

## 2. Reconstructed endpoints and exact directed phase cells

Reuse the [phase cover and negative-root method](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions). In this slice each endpoint has at most two novel incidences and hence at least two known anchor incidences. Each has at least one **nonunit** known incidence because only the far slot can be unit. Thus the lower scale bounds in the cited cover still hold: \(u=\tan(\delta/4)>1/12\), and \(u>1/8\) with a contact. With \(v=\tan(b/4)\), the domain is \(u\le9/32,\ 0\le v\le1/8\) together with the same strict angular and projected ratio conditions. For either endpoint its first and last known anchor squares reconstruct it by the two-circle negative-root formula. If the only known positions were the two inner ones, the denominator can tend to zero as \(b\to0\); a cell with uncertified division is retained, not dropped. A necessary triangle bound \(|f_L-f_R|\le2|L-R|\) rejects such cells when the old squared difference cannot collapse. Any unresolved division or cell at the depth limit is a hard failure.

Intersect the intervals for a shared novel measurement from *both* endpoints. This intersection is made regardless of which endpoint uses that tag in an earlier slot; unshared tags are measured just once. Check the square ordering, known anchor incidences, the selected radius sign or equality, \(PQ=1\), and the necessary condition that two different radial labels cannot both be unseen outside the seven measured labels. All geometric enclosures and the projected ratio test use directed integer arithmetic (fixed grid \(2^{55}\)); boundaries occur in both closed children.

This replay examines 27,154 cells, with maximum depth 33. Exactly four rows can reach the boundary guard; all other 84 are geometrically empty. The four rows have respectively 9, 18, 10 and 7 passing guard cells. They all have only one extreme contact and share one of the two following forms for \(P\):
\[
 (b,a,n_1,n_2)\quad\text{or}\quad(b,n_1,g,n_2).
\]
Thus \(P A_0=\ell_b=2\sin(b/2)\), the first novel incidence lies at an inner anchor, and the second lies at \(A_3\). No single phase point in the guard cells is presumed to be physically attainable.

## 3. Where the middle gap collapses, the radial label forces at most fifteen points

The boundary guard checks \(\ell_b<10^{-4}\) and, in squared distance units, bases \(S_a,S_g\) in the band \(0.12061\pm0.001\) even after a margin \(2\ell_b\), and \(S_\delta\) in \(0.46791\pm0.001\) with the same margin. These checks hold on each passing interval cell. This forces the first novel square into the first band and the second novel square into the second band: changing the center of a distance from \(A_0\) to \(P\) changes the corresponding squared distance to an anchor by at most \(2P A_0=2\ell_b\), since both original distances are at most one.

This is still only a seven-label palette, so the eighth label must be accounted for. Since \(O A_0=1\) and \(P A_0=\ell_b\), we have \(OP\ge1-\ell_b\). Also \(OP<1\) because \(P\) is not one of the four diameter neighbors of \(O\). Its square is therefore in the third band \(1\pm0.001\), distinct from one and from all the other six measured squares. Consequently \(OP\) is exactly the last permitted label. No arbitrary eighth label remains. Every non-\(\ell_b\) distance lies in one of the three bands, and \(\ell_b\) is the unique short length.

Equality or adjacency at distance \(\ell_b\) is an equivalence relation: a two-step chain lifts to a distance at most \(2\ell_b\), strictly below all long labels. Each equivalence class is equilateral and has at most three points. The class representatives are pairwise in the three long squared bands. The exact three-band Gram check below allows at most five representatives. Hence there are at most \(3\cdot5=15\) points, contradicting seventeen.

### Exact three-band Gram check

For a four-point set let its six squared edge values in lexicographic edge order be \(a,b,c,d,e,f\). The doubled Gram determinant at the first point has diagonal \(x=2a,y=2b,z=2c\) and off-diagonal \(u=a+b-d,\ v=a+c-e,\ w=b+c-f\). Its determinant
\(xyz+2uvw-xw^2-yv^2-zu^2\) must vanish in the plane. Evaluate this by integer interval arithmetic on the three bands scaled by \(10^5\) (determinant sign unaffected). The 729 local assignments leave 127 whose intervals meet zero. Start with each of the ten sorted assignments of labels to a triangle; any ordering of its three edges is realizable by permuting those vertices. Append the next vertex with all its new edge tags, requiring each newly completed quadruple to have one of the 127 locally permitted patterns. The surviving prefix totals at 3, 4, 5, 6 vertices are \(10,41,57,0\). Thus no six planar points can realize only these three bands. This is a direct independent replay of the three-band mechanism in the [earlier adjacent-equal short proof](../d5-equal-short/all-contacts.md#2-cluster-and-small-distance-principles-used-at-boundaries).

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The script verifies the immutable primary checker digest and reruns its order ledger; no packages or floating-point rejection tests are used. The replay lists the Gram totals, each original zero-based order-ledger row's interval visits, maximum depth, guard finishes, and the combined totals. The structural conclusion uses the disjoint theorem separately, not as an executable dependency of this new certificate.
