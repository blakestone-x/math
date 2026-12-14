# Sharp signed anisotropic cuts in rectangles (2607)

## Statement

Let \(Q=[0,a]\times[0,b]\), \(a,b>0\), with its counterclockwise wall. Let \(W\) be a compact convex body with nonempty interior invariant under both coordinate reflections. Write \(H(u)=h_W(u)=\max_{w\in W} w\cdot u\), \(\alpha=H(e_1)\), \(\beta=H(e_2)\), and \(J(x,y)=(-y,x)\). Thus \(H\) is an even norm. Measure an oriented rectifiable arc \(P\) by
\[
 \lambda_W(P)=\int H(J\dot P(t))\,dt ,
\]
using its arclength parametrization (or an equivalent absolutely continuous parametrization of the same traversal); \(H(Jv)\) is the tangent norm, not \(H(v)\). This length is unaffected by reversing traversal or reflecting across a horizontal or vertical line. In particular the horizontal and vertical unit lengths are \(\beta,\alpha\), respectively.

Use finite abstract labeled boundary walks with the signed incidence conventions of [2599 v3](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md), on \(Q\) instead of the unit square. For precision:

1. Every edge is a marked wall edge or an interface. Each interface is a rectifiable oriented arc in \(Q\) joining the physical positions of its abstract endpoints. It occurs exactly twice total, once in each of two distinct labels' walks which traverse that same geometric arc in opposite directions. Different nominal vertices, including wall vertices, can share a physical position.
2. The wall occurrences in the walks, counted with multiplicity, give exactly **one** counterclockwise traversal of the wall. Choose a finite listed cyclic subdivision containing all four corners, allowing consecutive coalesced nominal vertices, and mark one wall edge from each nominal vertex to its successor. Each occurs exactly once total in its prescribed direction, and there are no extra marked wall traversals. A coalesced interval can be constant. A wall vertex means a nominal vertex of this subdivision. An interface remains an interface if geometrically it touches or follows the wall.
3. Every boundary walk is closed as an abstract edge walk. Its signed area is its Green integral \(G(P)=\frac12\int\det(P,\dot P)\,dt\), in the ambient orientation. For any selected set of labels, let \(A\in\mathbb R\) be the sum of their signed areas, and let \(\Lambda\) be the sum of \(\lambda_W\) of the separating interfaces, each counted once.

**Theorem.** Put \(m=\min(\beta a,\alpha b)\). Then
\[
 \boxed{\quad\Lambda\;\ge\;\min\left(m,\ \sqrt{|W|\operatorname{dist}(A,\{0,ab\})}\right).\quad}
\]
For every \(0<A<ab\) this is the sharp universal lower bound, achieved by ordinary embedded two-label examples. The theorem itself allows arbitrary signed area, paths which cross or overlap, and coalescences; it does not require a partition embedding or a regularity assumption on \(W\). In particular \(W\) may be polygonal. No assertion of sharpness at every signed representative outside \([0,ab]\) is made.

## Signed anisotropic isoperimetry for a closed walk

For an arbitrary closed rectifiable walk \(C\) in the plane, the needed inequality is
\[
 |G(C)|\ \le\ \frac{\lambda_W(C)^2}{4|W|}. \tag{1}
\]
First take a closed polygonal walk. Discard its constant traversals, subdivide at all original endpoints, at transverse intersection points, and at the endpoints of every collinear overlap. Distinct geometric vertices now mean distinct physical positions, and the open subdivided segments are either disjoint or geometrically identical. Keep a directed edge for *each traversal*, including multiplicities on identical segments. The resulting finite directed multigraph is balanced at every vertex. Decompose it into directed cycles with no repeated vertex apart from closure: whenever a directed walk first repeats a vertex, remove that cycle; the remaining edge multiset is still balanced, so the process accounts for all edges. A two-edge cycle that retraces a segment has area zero. Every cycle with three or more edges has no segment overlap or crossing between its own nonconsecutive edges (any such point would be a repeated geometric vertex); after ignoring redundant collinear vertices, it is an oriented simple polygon. Repeated vertices and overlapping original segments do not require a perturbation. Length, with multiplicity, and signed Green integrals add over the cycles.

For each oriented simple cycle, Green's formula gives absolute signed area equal to its enclosed area; evenness of \(H\) makes its \(\lambda_W\) the anisotropic perimeter of this polygonal region in either orientation. The plane Wulff inequality \(P_W(E)\ge2\sqrt{|W||E|}\), e.g. [Figalli–Maggi–Pratelli, Eq. (1.4)](https://cvgmt.sns.it/document/456/), gives the bound for that cycle. Summing absolute errors and using \(\sum_i\lambda_i^2\le(\sum_i\lambda_i)^2\) proves (1) for the polygonal walk.

For a general closed rectifiable walk, use a periodic arclength parameter on a bounded interval \([0,T]\) and polygonal interpolation on partitions of mesh tending to zero. The interpolants \(C_n\) converge uniformly and have Euclidean lengths bounded by that of \(C\). Their anisotropic lengths are at most \(\lambda_W(C)\), by the triangle inequality for \(H(Jv)\) applied to each chord integral. The Green integrals converge: writing \(\Delta=C_n-C\), expanding the difference and integrating by parts with \(\Delta=0\) at the two endpoints bounds twice the error by
\[
 \|\Delta\|_\infty\big(\|C_n'\|_{L^1}+\|C'\|_{L^1}\big).
\]
Thus (1) follows without a Jordan condition. If \(T=0\), both sides are zero.

## Signed wall replacements and the weighted wall winding

Suppose \(\Lambda<m\), the only case requiring proof. The symmetric convex body contains \((\pm\alpha,0)\) and \((0,\pm\beta)\): reflect a support point of maximum first coordinate across the first axis and average, and use the other reflection for the analogous statement. Therefore for every \(v\),
\[
 H(Jv)\ \ge\ \max(\beta|v_x|,\alpha|v_y|). \tag{2}
\]
Sum the selected abstract walks and cancel the opposite occurrences of every interface with both labels selected. The remaining cut arcs, together with the originally selected wall edges, form a closed abstract chain. At every nominal nonwall vertex pair incoming and outgoing cut edges bijectively; do not pair edges at nominal wall vertices. Following these pairings partitions all cut edges into cycles and directed paths between nominal wall vertices. This pairs named edges even if the corresponding geometric vertices coincide, and accounts for every zero or repeated traversal. A path joining opposite walls would have \(\lambda_W\ge \beta a\) or \(\lambda_W\ge\alpha b\) by (2) and the net displacement, impossible since its length is at most \(\Lambda<m\).

Replace each directed cut path \(P\) by the directed shortest wall segment between its ends when they are on the same named wall; for adjacent walls join them via their common corner, preserving the direction. A corner endpoint may be assigned either incident wall for which the above case applies, and the replacement may be empty when the endpoints coincide. Drop the cut cycles. These replacements preserve the boundary of the chain. For a same-wall route, its length is at most \(\lambda_W(P)\) by the triangle inequality. For an adjacent-wall route, its two weighted coordinate displacements are each at most \(\lambda_W(P)\) by (2); its length is at most \(2\lambda_W(P)\).

The resulting wall-only chain is closed. Refine at all distinct geometric route endpoints and corners; after grouping coalesced marks, its integer coefficients on the successive nonzero counterclockwise segments are all equal by boundary cancellation. It equals \(j\) times the counterclockwise wall for some integer \(j\), so contributes signed area \(jab\). Denote by \(p_W=2(\beta a+\alpha b)\) the length of one whole wall traversal. Here the *oriented wall length functional* means the linear sum of the counterclockwise anisotropic segment lengths multiplied by their signed integer coefficients, not a total variation. Its value on the original selected wall pieces lies in \([0,p_W]\) by the one-traversal axiom. The replacement perturbation changes it by at most \(2\Lambda<2m\) in absolute value. Since the final value is \(jp_W\) and \(p_W\ge4m\), this forces \(j\in\{0,1\}\). Thus the nonperiodic distance to the two actual wall areas is available even for arbitrary signed \(A\).

## Reflected error bounds and sharpness

The area difference consists of the dropped cycles and the closed paths \(P-D\) formed by a cut path and its replacement wall route \(D\) with reversed traversal. Translate coordinates to the supporting wall line or to the common corner. This does not affect the Green integral on the closed path. The replacement route then has zero Green integral since its segments are on lines through the origin. Euclidean reflection in a wall negates the Green integral, and a traversal reversal negates it again. Anisotropic length is preserved: for a coordinate reflection \(R\), \(JR=-RJ\), and \(H(-Ru)=H(u)\). For the half-turn both length and the signed integral are unchanged, up to the trivial translation of origin already made.

* A dropped closed cycle of length \(\lambda\) costs signed area at most \(\lambda^2/(4|W|)\) by (1).
* A same-wall path followed by its reflected and reversed copy is closed, because both endpoints are fixed by reflection. Its length is \(2\lambda\), and its signed area equals \(2G(P-D)\). By (1) the absolute error is at most \(\lambda^2/(2|W|)\).
* For adjacent walls put the common corner at the origin, and let \(R_1,R_2\) reflect in the starting and ending wall lines. If \(P\) goes from \(u\) to \(v\), use \(P\), reverse \(R_2P\), the half-turn image \(-P\) **without** reversal, and reverse \(R_1P\). The endpoints follow \(u,v,-u,-v,u\); this remains true at the shared corner or for zero-length paths. Each traversal has the same signed integral. The closed walk has length \(4\lambda\) and area \(4G(P-D)\), giving error at most \(\lambda^2/|W|\).

All these reflected walks are permitted to have crossings or overlaps and need not lie in \(Q\). Summing gives
\[
 |A-jab|\ \le\ |W|^{-1}\sum_i\lambda_i^2\ \le\ \Lambda^2/|W|.
\]
This proves the claim when \(\Lambda<m\); the minimum expression is already at most \(\Lambda\) otherwise.

For \(0<A<ab\), write \(\delta=\min(A,ab-A)\) and \(\delta_* =m^2/|W|\). The convex hull of the four axis points in (2) is a diamond of area \(2\alpha\beta\) contained in \(W\). Thus \(|W|\ge2\alpha\beta\), and \(\delta_*\le ab/2\) since \(m^2\le\alpha\beta ab\). If \(0<\delta<\delta_*\), place the first-quadrant portion of \(rW\) at the lower-left corner with \(r=2\sqrt{\delta/|W|}\). It fits strictly short of the other two sides: \(r\alpha\le 2m\alpha/|W|\le m/\beta\le a\) and \(r\beta\le m/\alpha\le b\), strictly in the first inequalities for \(\delta<\delta_*\). Its area is \(\delta\); its sole internal boundary has one quarter of the anisotropic perimeter of \(rW\), by reflections. Since \(P_W(W)=2|W|\), its length is \(\sqrt{|W|\delta}\). For \(\delta_*\le\delta\le ab/2\), a straight side-parallel cut of the cheaper direction \(m\) yields a strip of area \(\delta\). Use the small part or its complement as selected label to obtain the desired \(A\). At \(\delta=\delta_*\) the two formulas agree; the strip suffices for attainment. No nontrivial equality classification for nonembedded signed data is asserted.

## Relation to earlier results

For the Euclidean unit disk \(W\) and \(a=b=1\), this is the sharp signed square estimate of 2599 v3. The Wulff inequality for embedded sets is classical; the proof explicitly derives the particular signed-curve form it uses instead of applying that theorem to a self-crossing region. [Della Pietra–Gavitone](https://arxiv.org/abs/1209.0917) study relative anisotropic isoperimetry and give a crystalline square example (Example 4.4), comparing embedded competitors for a normalized perimeter/area ratio. The embedded Euclidean square reflection argument also occurs in the [four-area research note, Section 2](https://github.com/aishvar/square-partition/blob/0efbf8065d4fa27acd7cf1801918a9e73d418827/source/square-partition.tex). The scope here is the full signed wall-chain bound and its physical sharpness examples, not a priority claim about those embedded results. Literature checked Dec 14, 2026; no novelty assertion.

The optional `examples.py` replays rational arithmetic for two crystalline sharpness examples and a self-crossing reflected walk. It is a diagnostic only; the proof above is analytic.
