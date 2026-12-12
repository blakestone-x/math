# Degree-four six-chord crossing: the novel length cannot occupy both near extremes in a double contact

**Proposition.** Suppose four diameter neighbors of a degree-four star give six distinct short chord lengths, and the true crossing \(P Q\) contacts both far extremes \(A_3,A_0\) respectively. It is impossible that both near incidences \(P A_0\) and \(Q A_3\) are the single novel, nonunit length. This is a separate refinement of [the all-old exclusion](diameter-degree-four-d6-all-old.md). In particular any such support must reveal the novel length, but not simultaneously at both near extremes. It does not rule out general novel-bearing supports.

Use the short-arc and crossing geometry of the preceding packets. Put \(P=0\), \(Q=1\), the anchors above the real axis, and let \(x,y,z>0\) be the arc gaps with \(x<z\) after orienting by reversal. Their span is \(\delta=x+y+z<\pi/3\). Put \(n\) for the angleified distance at both near extremes, so the squared novel label there is \(2-2\cos n\). The opposite unit contacts force \(A_0=1-e^{-in}\), \(A_3=e^{in}\). Thus \(A_0,A_3\) are reflected about the perpendicular bisector of \(P Q\), and their equidistant star center \(O\) is on that line. The star arc, viewed as a parametrized unit-circle arc from offset 0 to offset \(\delta\), reflects offsets \(s\mapsto\delta-s\). The equal near values are strictly below the old arc incidences in their increasing lists, so \(n<\delta\). The [double-contact chord bound](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates) therefore still gives \(\delta>\pi/5\) (its proof uses only the bound on the near angles, not that their labels are old).

For \(P\), reflect the two interior measurements of \(Q\) into the same parametrized arc. The four effective offsets are \(x,z,x+y,y+z\), ordered by their angular chamber; these are all distinct in the six-chord case. The four incidence values of \(P\) at these offsets are strictly increasing and all old, since its one possible novel value already occurs at the near extreme and is also used at \(Q\)'s near extreme. Use the [strict angular contraction](diameter-degree-four-d6-double-contact-old.md#1-strict-angular-contraction-leaves-sixteen-profiles) between each pair of consecutive effective offsets, and between the last effective offset \(y+z\) and the diameter at \(\delta\). As before the last inequality may replace \(\pi/3\) by the smaller \(\delta\). The associated exact rational polygon ledger leaves only one of the \(5\binom64\) choices:
\[
 (s_1,s_2,s_3,s_4)=(x,z,x+y,y+z),\qquad
 \text{labels}=(y,x+y,y+z,\delta).
\]
Its normalized ratio closure is the triangle with vertices \((0,1,0),(0,2/3,1/3),(1/5,2/5,2/5)\). These coordinates and the unique profile are recomputed by the checker, not entered as a search result.

In the diameter coordinates put \(d=2\sin(\delta/2)\), \(D=d^2=2-2\cos\delta\). Then the two extreme horizontal coordinates are \((1-d)/2,(1+d)/2\); their common positive vertical coordinate is \(\sqrt{1-((1+d)/2)^2}\) from the unit far incidences. Thus their complex difference \(\Delta\) is the real \(d\). Set \(V=e^{-i\delta}-1\). The four necessary squared incidence equations are
\[
 |A_0 V+\Delta(e^{-is_j}-1)|^2=D L_j,
\]
where \(L_j\) is the squared chord of the listed old label. We also use the order inequality \(|A_0|^2=1-d<L_1\). Finally for any mirrored offset pair \(s,\delta-s\), the difference of squared distances to \(P\), in the increasing direction, is \(2\sin(\delta/2-s)\): the horizontal coordinates are \(1/2\mp\sin(\delta/2-s)\) and the two vertical coordinates agree. Applied to the two reflected pairs of the surviving pattern this supplies
\[
 S_\delta-S_y=2\sin(\delta/2-x),\qquad
 S_{y+z}-S_{x+y}=2\sin(\delta/2-z),
\]
where \(S_a=2-2\cos a\).

Use the entire closed ratio triangle and the relaxed scale interval \([3/5,22/21]\). All inequalities and equations are checked by the same [integer-outward interval subdivision](diameter-degree-four-d6-all-old.md#4-exact-complete-replay), including integer square-root bounds. The unique row is completely discharged in 833 cells, maximum depth 26, with no unresolved cells. This excludes the two simultaneous novel near tags in the double-contact case without any floating-point assumption.

**Replay.** Standard Python 3:
`python diameter-degree-four-d6-duplicate-near-novel.py | diff -u diameter-degree-four-d6-duplicate-near-novel-replay.txt -`.
