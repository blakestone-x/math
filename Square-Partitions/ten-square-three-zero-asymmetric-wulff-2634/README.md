# Asymmetric signed Wulff certificates exclude exactly three collapsed Cox interfaces (2634)

## Exact statement

Use the closed signed unit-square Cox geometry of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md): ten specified oriented face walks of signed Green area \(1/10\), the prescribed signed face turn defects and virtual tangent conditions, and constant-curvature or straight interfaces with common face pressures. Named wall tips are weakly ordered and the wall subedges occur in exactly one total CCW traversal. Each arc is in the closed square and may collapse. Physical overlap, crossing, and coincident named vertices are not excluded. Here \(L\) sums the nineteen named interior interface lengths once each and omits all wall length.

**Theorem.** There is no such realization with **exactly three** zero interface lengths and \(L\le106/25\).

This packet proves the raw three-zero exclusion, without assuming or claiming the separate four-zero result. No conclusions about the one- or two-zero cases, unrestricted topology, or optimality among arbitrary partitions follow. The Wulff part uses arbitrary translated convex polygons, which need not be centrally or axially symmetric.

The four reference CCW words are
\[
\begin{aligned}
 I_+&=(A_{-0},A_{+0},B_{++},D_{++},D_{-+},B_{-+}),\\
 J_+&=(A_{+0},B_{+-},S_{+-},S_{++},B_{++}),\\
 H_+&=(D_{++},T_{++},T_{-+},D_{-+}),\\
 K_{++}&=(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{aligned}
\]
Generate the other words by coordinate reflections, reversing the traversal for a single reflection. \(A,B,D\) are virtual triples, \(S,T\) vertical-side and horizontal-side tips, and \(W\) corners. Indices are the central \(AA\), the four \(AB,BD,BS,DT\) edges in each of the sign blocks \(++,+-,-+,--\), followed by the two \(DD\)'s for \(+,-\). The bit mask represents exactly the vanished lengths.

## 1. Exact three-zero roster and signed cut proofs

Use the discrete tests of the [2587 cap proof](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/cap-proof.md), [2606 §1](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md), and [2618 §3](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md). Rebuild the board from \(\binom{19}{3}=969\) masks, not from a four- or five-zero board. The discrete support and collapsed-angle checks retain 641. The public lone-\(BD\) cap restriction leaves 589; the budget-dependent two-\(H\)-and-span test of 2606 leaves that list unchanged here. Check reflection closure and keep the minimum numerical mask in each two-axis reflection orbit. The verifier recomputes all **155** representatives, compares them with the literal sorted roster, and demands disjoint exact coverage by the two lanes.

For 111 orbits, use the [2618 component-cut method and public sparse interior floors](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md), whose bounds do not require five zero arcs. This uses the generic [2599 v3 signed wall cut](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md), stronger signed floors from abstract individual cut components, and the already public sparse \(H,J,I\) inequalities of 2606. For each live-edge list \(D\) the checker generates a certified rational inequality \(\sum_{e\in D}\ell_e\ge b_D\); if lists agree after projection onto positive edges, use the strongest justified floor. Integer weights \(w_D>0\) with \(\tau=\max_e\sum_{D\ni e}w_D\) prove \(\tau L\ge\sum_D w_D b_D>(106/25)\tau\), all checked exactly. There are 714 positive weight entries. The weakest bound in this lane is \(1061749259/250000000>106/25\) on mask 2308.

## 2. Signed anisotropic isoperimetry for an arbitrary convex body

For any compact convex nonempty \(C\subset\mathbb R^2\), not assumed symmetric, let \(h_C\) be its support function. For an oriented closed walk \(\gamma\) define its cost by
\[
 E_C(\gamma)=\int h_C(-J\,d\gamma),\qquad J(x,y)=(-y,x).
\]
This is the length integral with the right-hand normal of the oriented tangent. Translating \(C\) changes the cost by a constant linear functional of \(-J\int d\gamma=0\), so the total for any closed walk is unchanged. In the following proof, and only in the proof of this one-walk inequality, translate the body to \(C_0\) with \(0\in C_0\). Its support is then nonnegative. Do not translate the actual bodies in the later pair or wall comparisons.

If a simple polygon \(P\) is traversed CCW, its right-hand normal is its exterior normal, and Brunn–Minkowski gives \(E_{C_0}(\partial P)\ge2\sqrt{|C_0||P|}\). In detail, the outer fringe of \(P+\epsilon C_0\) at an edge of outward normal \(n\) lies in the strip of normal depth at most \(\epsilon h_{C_0}(n)\), except for \(O(\epsilon)\)-radius vertex neighborhoods. For any point in the fringe choose a segment from a point of \(P\) to that point realizing the Minkowski displacement and use its last exit from \(P\). The remaining displacement belongs to \(\epsilon C_0\) since \(0\in C_0\). Exits in edge interiors give the local exterior strip, allowing longitudinal spill only within \(O(\epsilon)\) of the endpoints; exits at vertices lie in the vertex neighborhoods. Summing strip areas and vertex errors gives \(|P+\epsilon C_0|-|P|\le\epsilon E_{C_0}(\partial P)+O(\epsilon^2)\), also for reentrant polygons. Any overlaps of the strips only reduce the area. The opposite first-order bound follows by squaring \(\sqrt{|P+\epsilon C_0|}\ge\sqrt{|P|}+\epsilon\sqrt{|C_0|}\). For a **clockwise** traversal of the same polygon, the right-hand normal is inward, so its \(C_0\)-cost equals the outward cost with the **reflected body \(-C_0\)**, since \(h_{C_0}(-n)=h_{-C_0}(n)\). The same proof applies with \(|-C_0|=|C_0|=|C|\). This is essential for asymmetric bodies. If \(C\) has zero area the nonnegative translated cost already gives the required zero bound.

For a general polygonal closed walk, subdivide at crossing points, at endpoints lying on other edges, and at the endpoints of every collinear overlap. Keep each directed traversal as its own occurrence, including coincident or reversed copies; zero segments may be discarded. The resulting finite balanced directed multigraph decomposes into directed cycles with no repeated vertex before closing: follow outgoing edges until the first repeated vertex, remove that cycle, and repeat. After the subdivision each nondegenerate such cycle is a simple geometric polygon, since an intersection of nonconsecutive edges would now be a repeated vertex, or an overlap would repeat the same subdivided edge. A backtracking or other degenerate cycle has zero signed area and nonnegative translated cost. Costs and Green areas add under the decomposition. If the cycles have signed areas \(A_j\), the CCW and clockwise bounds and \(\sum_j\sqrt{|A_j|}\ge\sqrt{|\sum_j A_j|}\) give
\[
 E_C(\gamma)\ \ge\ 2\sqrt{|C|\,|A(\gamma)|}.                 \tag{1}
\]
This also holds for the finite circular and straight arcs in the Cox walks: approximate each by ordered inscribed chordal subdivisions, whose velocities converge in \(L^1\) on the smooth pieces and whose paths converge uniformly. Support functions are Lipschitz on tangent vectors, Green integrals converge, and constant pieces contribute zero. No geometric simplicity, no assumed Jordan interior for an entire face walk, and no geometric cancellation of different labeled edges are used.

## 3. Exact polygon certificates

Choose one convex body \(C_i\) for each label. Across every **positive-length** interface between \(i,j\), require \(C_i-C_j\) to lie in the Euclidean unit disk. For a unit normal \(n\) of the oriented path with \(i\) on its left, its two face occurrences cost jointly at most one per unit of length, because
\[
 h_{C_i}(n)+h_{C_j}(-n)=h_{C_i-C_j}(n)\le1 .
\]
The imposed inclusion also bounds the independently reversed orientation because the unit disk is centrally symmetric; it does not require either body to be symmetric. A vanished interface has no cost and no restriction on its body pair. Distinct interfaces whose images happen to overlap are still treated as separate named occurrences.

For each square side \(w\) with unit outward normal \(n_w\), take \(q_w=\max_{i\in F_w} h_{C_i}(n_w)\), where \(F_w\) is the **nominal** list of labels with a wall subedge there. Keeping a label whose subedge has collapsed only weakens the estimate. Each CCW wall segment has right-hand normal equal to the side's outward normal; its length is nonnegative under weak wall order, and lengths on that side sum to one. Thus its total weighted contribution is at most \(q_w\), even if a support value or the maximum is negative. From (1) on the ten signed walks,
\[
                   L\ \ge\ 2\sum_i\sqrt{|C_i|/10}-\sum_w q_w .   \tag{2}
\]

The integers in the polygon data give finite vertex lists on coordinate grid \(1/Q\), \(Q=10^8\). Compute each exact convex hull by monotone chains. For a surviving interface, checking the squared distance (in units \(Q^2\)) of **every pair of hull vertices** suffices, because a Minkowski difference of hulls is the convex hull of all pair differences. The support on a wall is the largest rational dot product over its named hull vertices. Use the shoelace formula for the exact hull area and round each of the ten terms \(2\sqrt{|C_i|/10}\) **down** on denominator \(10^{10}\) by integer square root. Negative wall support values are carried exactly; no floor or sign erasure is used for them.

All 44 remaining representatives pass (2) strictly, with 63,488 integer squared-distance tests. The weakest polygon floor is mask 578, at \(42406786030/10^{10}>106/25\). Masks 548, 580 and 1090 explicitly use some noncentrally symmetric bodies and give respectively \(42556623464,42576376080,42540663237\) on denominator \(10^{10}\). The exact noncentrality diagnostic uses the fact that the center of a central symmetry of a polygon must be the arithmetic mean of its hull vertices; reflection in that proposed center would permute those vertices. The all-positive-mask control gives the valid but non-excluding floor \(41727885936/10^{10}<106/25\), with 1,216 cross-distance tests. It is solely a control of the lower-bound calculation, not a physical realization or necessary-sharpness claim.

## 4. Reproduction and literature

Run \(\texttt{sha256sum -c SHA256SUMS}\), then \(\texttt{python3 -IB verify.py}\) with the packet's three JSON files; compare \(\texttt{replay.txt}\). The optional \(\texttt{--stdin}\) mode accepts the same JSON fields combined into one object, whose \(\texttt{polygons}\) array is the concatenation of the two polygon files. Everything at replay is standard-library integer/rational arithmetic; no search output is trusted unless the frozen inequalities verify, and no optimizer or angular interval solver is called.

Supporting convex bodies for contact-graph partition bounds are related to the external [nine-square primary draft, §7, exact commit 17450a0…](https://github.com/aishvar/square-partition/blob/17450a039deaec61f5935451dff2e1f317875102/regular-polygons/source/square-nine.tex). Its manuscript proofs are separate and not assumed here. The asymmetric, signed, nonembedding extension used here is proved directly in §§2–3; it does not assume that a centered-body special case automatically permits asymmetric supports. The only public Cox proof dependencies are 2587, 2599 v3, 2606 and 2618 precisely as pinned above. This is not a global ten-square minimum or a uniqueness certificate.
