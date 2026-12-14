# A sharp component bound and independent label transfers in free-wall rectangles (3065)

## 1. Statement

Let \(Q=(0,a)\times(0,b)\) and \(k\ge2\). Prescribe any \(k\) positive label areas summing to \(ab\). Minimize \(L=\frac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions modulo null sets. Each true interface is counted once and walls cost nothing. No label connectivity hypothesis is made.

**Theorem.** The regular internal interface graph of every global minimizer has at most \(k-1\) connected components, sharply for every \(k\). Components include wall tips but **no wall segments**. More locally, any nonempty family of these components involves at least one more label than the number of components in the family, where a label is involved if incident to an edge.

There is a stronger independence result. Use [2673] for existence, the finite regular graph, and pressures \(p_i\) on labels, including their disconnected pieces. Each arc is circular or straight with curvature \(p_{\rm left}-p_{\rm right}\); wall tips are perpendicular on open sides, and interior vertices are \(120^\circ\) triples with three distinct labels. By [2693] every internal component contacts at least two different walls. A **span** is a straight segment component between opposite walls. For a fixed label \(i\), keep just the edges incident to \(i\). Call one connected component of this subgraph an **\(i\)-trace**. It is a path or cycle: at every triple it visits exactly two edges are incident to \(i\), and wall tips have degree one. A trace need not be the entire interior boundary of a chamber.

Write \(e_i\) for the coordinate vectors in \(\mathbb R^k\). For an \(i\)-trace \(\tau\), put
\[
 \begin{aligned}
 F_\tau&=\sum_{e\in\tau}\ell_e(e_i-e_{j(e)}),\\
 D_\tau&=\sum_{e\in\tau}
   \left((p_i-p_{j(e)})^2\ell_e+\frac{b_e}{\sqrt3}(p_i-p_{j(e)})\right),
 \end{aligned}                                                       \tag{1}
\]
where \(j(e)\) is the other label, \(\ell_e>0\) the length, and \(b_e\in\{0,1,2\}\) the number of triple ends of \(e\). For a span \(s\) between labels \(i,j\), use \(F_s=\ell_s(e_i-e_j)\) in either sign.

**Independence theorem.** Take any edge-disjoint family of traces with \(D_\tau>0\), together with all spans. Their columns \(F_\tau,F_s\) are linearly independent. In particular every nonempty subfamily has fewer columns than the number of labels in their combined support, and the multigraph of span incidences on labels is a forest. The same independence holds on omitting any spans.

In §6 we deduce a local exclusion: a one-wall terminal wedge cannot repeat its distinguished label and unordered pair of neighboring labels. This has consequences even for two triples in the same connected component. None of these results asserts that all labels are connected.

## 2. Flat components

An internal component with no curved edge is a span. To prove it, note that all its unoriented straight edge directions agree modulo \(\pi/3\) by the triple rule. Thus its perpendicular wall ends cannot use both horizontal and vertical walls. Let \(d\) be a unit vector parallel to its contacted walls. On each edge in arclength coordinates \(X\), the function \(f=X\cdot d\) is affine. We have
\[
                   \sum_e\int_e(f')^2=\sum_e[ff']_e=0 .
\]
The boundary terms cancel at triples by the sum of outgoing unit tangents, and vanish at wall ends by perpendicularity. Hence all edges are perpendicular to \(d\), ruling out triples. A single straight span remains.

In particular all spans in the rectangle are parallel, since transverse spans would cross. Their pressure jumps vanish. Their area-transfer columns correspond to translation normal to the spans, which has **zero**, not negative, second variation. We need a separate global argument.

## 3. Why the span columns alone are independent

Choose axes so spans are vertical at abscissae \(\xi_j\) with height \(b\), taking \(+b\) on their left label and \(-b\) on their right. Suppose \(\sum_j v_j F_j=0\) with some \(v_j\ne0\). Let \(R\) be the union of all other internal components, retaining wall tips. It is compact (possibly empty). Each \(\xi_j\) lies in a gap of \((0,a)\) with the horizontal projection of \(R\) deleted. The corresponding open vertical slab contains only spans. Move
\[
                         \xi_j(t)=\xi_j+t v_j
\]
within the respective gaps and preserving strict order. The labels on the successive substrips are unchanged in order. In each slab this can be realized by a piecewise linear increasing horizontal change of coordinates fixing the ends of the gap, and the partition elsewhere stays fixed. The whole-label area changes are exactly \(t\sum_j v_j F_j=0\); the interface length is fixed. Thus every precontact drawing is a global minimizer.

For increasing \(t\) there is a first event at finite \(t_*>0\), since the gaps are bounded and some velocity is nonzero. Either a span reaches a vertical outer wall or another span, or it encounters \(R\). For the last case note that the projection of \(R\) is closed, and the span includes its tips.

Here are details excluding cancellation or mere tangency at that event. As \(t\uparrow t_*\) the labeled sets converge in \(L^1\) by the substrip description, preserving their areas. On the closed rectangle the interface measures (extended by zero on the walls) converge weakly to the fixed length measure on \(R\) plus the length measures of the limiting closed spans, **with multiplicity**. Call this sum \(\mu\); its mass is the minimum \(L\). The relative interface measure of the limit, extended by zero on the walls, is bounded above by \(\mu\) by local perimeter lower semicontinuity applied to nonnegative compactly supported weights in \(Q\) and then extension by zero. Its mass is at least \(L\) by the area constraint. The two measures must therefore be equal and the limit is a minimizer.

No span can have landed on a wall, and no two spans or other interfaces can overlap in positive length: the regular representative [2673] has zero wall mass and multiplicity one. Nor can a limiting span merely touch \(R\). Both are contained in the support of the measure on the closed rectangle. At an interior point of the span this support contains a full straight line locally, which excludes a \(120^\circ\) triple; a single regular arc containing that line segment cannot also carry another incident branch. At an open wall tip there is only one perpendicular arc, again forbidding an extra contact. Local coincidence would already be positive-length overlap. These arguments concern the actual limiting measure, not just the formal edge list. They contradict every first event.

Thus the span columns are independent. Equivalently their label multigraph has no cycle, including a parallel pair: a cycle gives a signed dependence after rescaling columns, while a forest has independent incidence columns by removing leaves.

## 4. Negative trace variations and exact area correction

We give the argument for the stated trace supports; the full free-wall second-variation and correction framework appears in [2911, §2][2911], and the related chamber-offset test in [2909]. Use a left unit normal \(\nu\) to an oriented arc with unit tangent \(T\). Its signed curvature is \(\kappa=p_{\rm left}-p_{\rm right}\). Give each trace edge normal speed one **outward from its marked label**: in the left-normal convention \(f=-1\) when that label is on the left, \(f=1\) otherwise. Give all other edges \(f=0\). The resulting first label-area column is \(F_\tau\). On a span take the translation giving the chosen \(F_s\).

For clarity consider a triple on one trace. Orient the three incident edges outwards with initial tangent angles \(0,2\pi/3,4\pi/3\) after rotation and cyclic numbering, and let \(i\) occupy the sector between the first two. For the velocity \(V=f\nu+gT\), assign
\[
                f=(-1,1,0),\qquad g=(-1,-1,2)/\sqrt3
\]
at this end of the three edges. These are exactly the projections of one common vertex velocity. At wall tips give \(g=0\), so velocity is along the wall. Reverse both scalar signs when reversing an arc's orientation. Prescribe zero endpoint velocity elsewhere and interpolate \(g\) smoothly along each edge. An edge outside the trace may have nonzero tangential speeds at its ends; its normal speed stays zero. Two edge-disjoint traces cannot share a triple, since each would use two of its three edges there. Thus their normal data and endpoint prescriptions combine without conflict, including arbitrary real coefficients.

For these velocities, the second derivative of the fixed-pressure functional \(L-\sum_i p_i |E_i|\) is
\[
                   \sum_e\left(-\kappa_e^2 f_e^2\ell_e+
                                 [\kappa_e f_e g_e]_e\right).         \tag{2}
\]
Indeed each \(f_e\) is constant. Under the linear motion \(X+\epsilon V\) in original arclength,
\(V'=(g'-\kappa f)T+\kappa g\nu\).
The length second derivative is \(\int\kappa^2g^2\). The second derivative of the directed Green area integral is \(\int\det(V,V')=\int(\kappa(f^2+g^2)-fg')\), with coefficient \(\kappa\) in the pressure sum. Moving wall portions contribute no second derivative, since their ends move linearly along fixed lines. Subtraction gives (2). The functional's first derivative vanishes by curvature balance, vertex tangent sums and orthogonal wall ends, so an added compatible second acceleration leaves (2) unchanged.

At the above outgoing triple the endpoint contribution is
\(-(\kappa_1-\kappa_2)/\sqrt3\), namely the negative sum of the two jumps from \(i\) to its neighbors divided by \(\sqrt3\). This is the same contribution when a global edge orientation is reversed, since then \(\kappa,f,g\) all change sign and the endpoint switches from initial to final. Thus the trace has second form \(-D_\tau\). A span has zero form. Cross terms vanish: constant normal speeds have disjoint supports on edges, and no triple carries data of two traces. In particular a tangential interpolation on unused edges adds no terms.

Suppose now a linear combination of columns is zero. Its combined motion has zero first derivative of **every whole-label area**, including labels absent from some chosen components. Realize it with exactly fixed areas as follows. The edgewise linear displacement preserves the labeled incidences for both small signs, by disjoint edge tubes, separated outgoing cones at moving triples and transverse tips staying on their sides. Add independent smooth normal bumps in edge interiors, one per edge of a spanning tree of the **full** label adjacency graph. This graph is connected by generic paths across the rectangle avoiding vertices and meeting interfaces transversely. Each bump has nonzero integral and area derivative a multiple of the corresponding incidence column, giving rank \(k-1\). Dropping the redundant total area equation, the implicit function theorem provides smooth corrections of order \(O(\epsilon^2)\) in these bumps. The displacement and correction are made with the original wall contacts and edge orders, and do not need to preserve stationarity. See [2911, §2][2911] for this construction. Since the functional is stationary, (2) is unchanged; on the corrected family it equals the length second derivative.

If a positive-load trace had nonzero coefficient in the combination, this derivative would be strictly negative, contradicting minimality. A relation with spans alone was already excluded in §3. This proves the independence theorem. Every column sums to zero, so a family supported on \(m\) labels has at most \(m-1\) members.

## 5. Selecting one trace per curved component

For any curved component form the graph on its incident labels by using its true interfaces as adjacencies. This graph is connected: along the component, consecutive edges at a triple have label pairs sharing a label. A single edge also gives a connected graph. Some pressures differ since an edge is curved. Therefore a label of highest pressure among these **incident labels** has an edge to a lower-pressure neighbor. Choose that label and the trace containing that edge. Every pressure jump in (1) is nonnegative, with at least one positive, so \(D_\tau>0\). This argument does not require the globally highest pressure to occur in the component.

The choices on different components are edge-disjoint. Include the flat components as spans by §2. Independence gives the claimed bound \(k-1\) and the stronger support restriction for any family of components.

For sharpness take the rectangle \((0,k^2)\times(0,1)\) with all \(k\) areas equal to \(k\). The vertical strips cost \(k-1\). In a minimizer, the horizontal projection of the interface graph has length at most \(L\le k-1\); the portion of the rectangle above those abscissae has area at most \(k-1\). Hence every label occurs on a complete open vertical line outside the projection, by regularity and its area \(k\). Choose one such line for each label. Almost every horizontal line experiences at least \(k-1\) interface crossings, one between each successive pair of chosen vertical lines. Integrating that count gives \(L\ge k-1\) by projection of the edges onto the vertical axis. Thus the strips realize the minimum with \(k-1\) internal components. This easy wide example suffices here; [1645] treats much shorter strip regimes.

## 6. Terminal wedges with two wall arms

Call a triple with two arms directly ending on the same open wall a **one-wall terminal wedge**. Its distinguished label \(i\) lies between the two arms on the side not containing the third arm. The other labels are \(j,h\). No two such wedges can have the same \(i\) and unordered pair \(\{j,h\}\), even on different walls.

Indeed the wall interval between the tips and the two arms bound a Jordan disk. The third arm lies outside it: if inside, the connected component could not reach any other wall without crossing these arms or meeting them at an extra vertex, contrary to [2693]. This is a statement about the component containing the triple; other components inside the disk would not affect the following calculation. Compare the cap geometry of [2799, §1][2799], without invoking its deletion estimate. Orient the two arms as part of the positively oriented boundary of the filled disk, with label \(i\) locally on the left. Let \(\theta_j,\theta_h\) be their signed turns. Each belongs to \((-\pi,\pi)\): a simple circular arm has turn of magnitude less than \(2\pi\), and the normal displacement to its wall, in magnitude with the appropriate direction of travel, is its length times \(\sin\theta/\theta>0\). This holds with the straight limit. Accounting for two right-angle wall turns and one \(\pi/3\) turn at the triple gives
\[
              \theta_j+\theta_h=2\pi/3,\qquad
              \sin\theta_q=d(p_i-p_q),\quad q=j,h,                  \tag{3}
\]
where \(d>0\) is the junction distance from the wall. In particular
\[
         \cos\theta_j=d\big(2(p_i-p_h)-(p_i-p_j)\big)/\sqrt3.
\]
The last equation and the sine in (3) determine \(d\) uniquely by the unit-circle identity. They determine \(\theta_j\) uniquely in its interval and hence \(\theta_h\). The two lengths \(d\theta_q/\sin\theta_q\), including the straight limit \(d\), are therefore fixed by the labeled pressure differences.

This pair of arms forms an entire \(i\)-trace with
\[
                 dD_\tau=\sum_{q=j,h}
                          \sin\theta_q\,(\theta_q+1/\sqrt3)>0.      \tag{4}
\]
For nonnegative turns positivity is immediate. If one turn is \(-t<0\), then \(0<t<\pi/3\) and the other is \(2\pi/3+t\). For \(t\ge1/\sqrt3\) the negative turn contributes nonnegatively. For \(0<t<1/\sqrt3\) it contributes at least \(-t(1/\sqrt3-t)\ge-1/12\), while \(2\pi/3+t<11\pi/12\) so the other term exceeds \((2\pi/3)/4>1/12\) by \(\sin(\pi/12)>1/4\). This proves (4). Two repeated wedges would give edge-disjoint positive-load traces with identical columns, impossible.

For example, take the five-edge tree from [3058] for three labels, with repeated end-sector label \(i\) and remaining labels \(j,h\). The two paired leaf sets cannot both be one-wall terminal wedges. More generally if \(2p_i\ge p_j+p_h\), both end traces have \(D_\tau>0\): their endpoint sums in (1) are nonnegative and the pressure differences cannot both vanish, since two straight wall arms in a rectangle cannot meet at \(120^\circ\). Their area-transfer columns must then be independent. Thus the ratios of the two arm lengths, ordered by neighbors \(j,h\), must differ at the two ends, and there can be no extra component: it would supply one further independent column in a plane. This is not an exclusion of the tree in general.

## 7. Scope and related work

Global minimality, not just linear stability, is used for the span argument. For example in a square a stationary three-strip pattern with both outer strips carrying the same label can have dependent span columns, as noted in [2909, §4][2909]. The theorem counts connected components of the **interface graph**, not the number of chambers or the number of triple points. The unique role of the rectangular wall directions in §2 should not be presumed for other containers.

[Wichiramala, 2002 thesis, Theorem 4.24 and Remark 4.27][thesis] develops the negative area-character method for planar bubbles; [Cañete and Ritoré, Lemma 2.1][disk] uses highest-pressure component variations for disk partitions. For the free-wall rectangle, [2875] treats independent area columns of sealed laminar corner modules, [2909] gives the simultaneous chamber-offset Hessian and negative-chamber tests, and [2911] gives the full finite second variation. Here the selections are individual label traces supported in graph components, including components spanning the rectangle, combined with the global independence of translating flat spans. The cited results are comparisons or explicit inputs as indicated, not an exhaustive priority search. No historical priority or external review is claimed.

The proof is analytic; the short companion checks the local velocity and endpoint signs in exact arithmetic and the elementary constants in (4), not the global arguments. Run `python3 -IB verify.py | diff -u replay.txt -`. Repository sources are pinned in [sources.tsv](sources.tsv); the literature comparison was checked 2026-12-14.

[thesis]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf
[disk]: https://arxiv.org/pdf/math/0307207

[1645]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/weighted-projection-rectangle-strips-1645/theorem.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2799]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/rectangle-single-wall-two-arc-cap-deletion-2799/theorem.md
[2875]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/rectangle-sealed-laminar-modules-2875/theorem.md
[2909]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/rectangle-chamber-offset-hessian-2909/theorem.md
[2911]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/rectangle-full-finite-second-variation-2911/theorem.md
[3058]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/equal-area-square-partitions/three-label-two-triple-bound-3058/theorem.md
