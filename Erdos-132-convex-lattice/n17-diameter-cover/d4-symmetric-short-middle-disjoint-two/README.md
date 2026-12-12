# Short middle symmetric arc: a shared novel label is necessary at two reveals

**Theorem.** Let \(S\) be a planar set of diameter one, with at most eight distances and at least seventeen points. Suppose a degree-four diameter vertex \(O\) has four unit neighbors on a strict short arc with successive angular gaps \((a,b,a)\), \(0<b<a,\ 2a+b<\pi/3\). If a true crossing \(PQ\) reveals exactly two distinct novel lengths in its incidences to the four anchors, then **at least one of those lengths occurs at both endpoints**. In particular at least one crossing endpoint reveals both novel lengths. A novel length is outside the four anchor chord lengths and the diameter. The theorem allows all four choices of extreme contact flags. Within the seventeen-point residual of Erdős–Pach #132, diameter cover number at least four supplies a true crossing by the [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support). This result does not settle the remaining shared-novel or three-reveal branches.

## 1. Fourteen disjoint-assignment profiles

Use the [primary short-middle ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) with angles \(0<b<a<g=a+b<d=2a+b<\pi/3\) and unit tag last. For each endpoint, read the incidences from its near extreme towards its far extreme. The \(Q\) list is therefore in reverse geometric anchor order. The primary ledger, which proves each endpoint requires at least one novel label, gives 144 two-reveal rows including the strict angle contraction, radius-comparison and equal-radius slices. Exactly fourteen have the two novel tags revealed at different endpoints with neither shared. Each such endpoint has exactly one novel incidence and three known ones, two or three of which are nonunit. The verifier imports the unchanged primary ledger at commit `52f35278303633fb0e8fd339b1848404e2673ec0`, checks its exact digest, and replays it.

For reference, the following counts also apply the reflected-offset guard. In bisector coordinates put \(A_0=(C,-T)\), \(A_3=(C,T)\) with \(T<1/2\). In a reflected crossing \(P=(h,-1/2)\), with \(h<C\) from the outward ray and radius below one. For any anchor \(X=(x,y)\) on this arc, \(x\ge C,y\ge-T\), so, setting \(w=C-h,\eta=1/2-T\), we have
\[
 |P-X|^2-|A_0-X|^2=w^2+\eta^2+2w(x-C)+2\eta(y+T)>0.
\]
Identical lists force equal radii (their inverse angle spans agree) and reflection. Thus for every identical-list profile the tags at offsets \(a,g,d\) must be strictly above these three old labels, whatever the declared novel order. Disjoint-assignment rows are never identical, so this guard does not affect their coverage.

| Contacts | No shared novel tag | Exactly one shared novel tag | Both shared |
|---|---:|---:|---:|
| 0 | 4 | 17 | 13 |
| 1 | 8 | 31 | 13 |
| 2 | 2 | 12 | 15 |
| Total | 14 | 60 | 41 |

## 2. Covering the phase domain without singular omissions

Let the centered anchor angles be \(-A,-B,B,A\), \(A=a+b/2,\ B=b/2\). With \(u=\tan(A/2),v=\tan(B/2)\), the coordinates of all four anchors are rational functions of \(u,v\). Their chord squares in increasing order are
\[
 4s^2,\quad 2-2(Cc+Ts),\quad 2-2(Cc-Ts),\quad 4T^2,
 \qquad (C,T,c,s)=(\cos A,\sin A,\cos B,\sin B).
\]
The strict chamber has \(T<1/2\) and satisfies \(u(1-3v^2)>3v-v^3\). The physical domain is covered by \(1/12\le u\le9/32,\ 0\le v\le1/8\), with lower \(u\) bound \(1/8\) if there is a contact. Indeed \(\delta=2A<\pi/3\) implies the tangent upper bounds as in the primary verifier. Each endpoint has a known nonunit tag of angle at most \(\delta\); by contraction every one of its tags has angle \(<2\delta\). A triangle through an anchor where the first endpoint has an old nonunit tag gives \(1<3\delta\), so \(u=\tan(\delta/4)>1/12\). At a contact the contraction from an old nonunit tag to the unit tag gives \(\pi/3<2\delta\), so \(u>\pi/24>1/8\). The short-middle ratio \(b/a=2B/(A-B)\) is checked against every permitted projected radius branch using alternating arctangent enclosures. If a cell cannot certify a positive ratio denominator, keep the whole ratio range \([0,1]\) for that cell. Exact equality radius slices are included.

For one endpoint with a declared near-to-far list, use its first and last assigned known radii, to anchors \(L,R\) with required squares \(f_L,f_R\). In orthonormal coordinates along
\[
 M=\frac{L+R}{|L+R|},\qquad N=\frac{R-L}{|R-L|},
\]
its \(N\)-component is \(t=(f_L-f_R)/(2|R-L|)\). Its \(M\)-component is
\[
 M\mathbin{\cdot}L-\sqrt{f_L-(t-N\mathbin{\cdot}L)^2}.
\]
The minus root is forced: the ray of the endpoint is strictly beyond the whole arc, on the same side in angle as the near extreme, and its radius is \(<1\). Its projection on the bisector of any two anchors is therefore strictly below those anchors' common projection. The \(Q\) list can be reconstructed using the same oriented lower half-plane formula and then reflected. These chosen known positions have span at least \(a\) because there are three known positions, so no physically valid phase has a zero reconstruction denominator. Even where an interval division cannot yet be performed, its cell is retained and subdivided.

Necessary interval tests include all assigned old squares, angle monotonicity and global tag order, the correct strict side and radius, the chosen radius comparison, and \(PQ=1\). The two novel measurements are bounded directly from the reconstructed endpoints. The two radial distances may both lie outside the seven measured labels only if they agree, since there is room for at most one additional label. This is used as a necessary interval test, not as a claim that the roots have given radial labels.

Outward arithmetic is integral on the \(2^{55}\) grid. The alternating arctangent series is valid on the entire stated domain \([0,9/32]\); eight signed terms through \(-x^{15}/15\), with the upper bound obtained by adding \(x^{17}/17\), suffice. Square-root intervals use computed integer square roots of nonnegative radicands; an interval straddling zero is clipped to its nonnegative part, not dropped. Cells rejected by no test are bisected dyadically. The boundary is checked from both sides, and any unresolved cell at the limit hard-fails. This leaves no geometric supports in thirteen rows. The sole retained row is double-contact and has the two near-to-far lists
\[
 P:(a,g,n_2,1),\qquad Q:(g,n_1,d,1),\qquad g<n_1<n_2<d
\]
where \(1\) denotes the diameter. Its four passing cells are enclosed in one rational rectangle (the hull is reported in the replay). This is an inclusion certificate, not a claim about the existence or number of exact supports in that hull.

## 3. Every support in the retained hull has at most nine extensions

The seven reference points are \(O,A_0,A_1,A_2,A_3,P,Q\). The anchor chords, unit, and the two respective novel measurements give seven known squared labels. A new point \(Z\ne O\) can have the one still unmeasured label to at most two of the four anchors: those four lie on the unit circle about \(O\), and a circle around \(Z\) intersects it in at most two points. Therefore \(Z\) has **two measured anchor radii**. Generate the intersections of the measured-radius circles for each of the six pairs of anchors. This also covers tangencies. Reject a generator if one of its seven squared incidence intervals is certainly greater than one, or two of its squared incidence intervals are disjoint from each other and from all seven measured intervals. This second failure would require two unmeasured labels. All other generators are checked as follows.

* **Near a reference.** If a possible \(Z\) lies less than \(10^{-3}\) from a reference \(X\), then \(ZX^2<10^{-6}\), below all seven measured squared levels. If \(Z\ne X\), this uses the one unmeasured label, which is not possible at any other incidence of \(X\) or \(Z\) to the remaining six references: all those squares are bounded away from the short level. The directed bands of radius \(1/250\) around the individual measured squared intervals are disjoint. The squared incidence changes by less than \(2\cdot10^{-3}\) across the move from \(X\) to \(Z\), since both endpoints have all reference distances at most one. The interval certificate verifies that such perturbations of every reference square remain in its original band. Thus the six old labels are unchanged. Distances to any three of those references, which are noncollinear, fix \(Z\) uniquely to \(X\). No genuinely new near-reference point is possible. This argument does not require determining whether a radial square in the hull actually equals a measured old label.
* **Outside the reference neighborhoods.** Every other retained generator belongs to one of nine certified coordinate squares. For each square its diameter squared is \(<1/1000\), all seven measured squared levels are \(>1/1000\), and the square's squared distance to each reference is \(>1/1000\). Two different points in the square would use the sole unmeasured label on their mutual short distance. Then all their other distances to the references are measured. Their reference squared distances differ by at most twice their separation; the certificate checks that this is below the minimum separation between the seven measured squares. Therefore they have identical distances to all references and coincide by three noncollinear references. There is at most one possible point per square. The checker bounds the noncollinearity by certifying every one of the 35 reference triple altitudes \(>10^{-3}\).

This is a bound of \(7+9=16\) points, regardless of what exact labels a valid support in the hull might have. It excludes the four remaining phase enclosures at seventeen and proves the claimed disjoint two-reveal exclusion.

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. No third-party packages are used. The receipt indexes the fourteen rows in the original order of the full 144-row primary ledger (zero-based), then records integer phase-cell totals, exact hull endpoints and extension counters. No floating-point filter contributes to the result. The proof uses no upper bound on diameter multiplicity and does not require existence of any exact phase root.
