# Anisotropic and component-cut certificates exclude four collapsed Cox interfaces (2632)

## Exact scope

Use the closed signed geometry of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md). The ten named Cox face walks in the closed unit square each have signed Green area \(1/10\), their prescribed virtual tangent incidence and signed turn defects, and common pressures with each arc turn equal to its length times the oriented pressure difference. Wall tips are weakly ordered, and wall subedges occur exactly once in total in counterclockwise order. The signed data may have overlapping, crossing, constant or coalesced arcs. Let \(L\) be the sum of the nineteen interior interface lengths, each counted once and with no wall length.

**Theorem.** If \(L\le106/25\), at least sixteen of the nineteen named interface lengths are positive.

The newly excluded case has **exactly four zero lengths**. Public [2618](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md) had already excluded five or more. No empirical interval search, turn box, or asymmetric stationary uniqueness result is used. This is a result for the named signed geometry, not a topology assertion or a global optimizer of the ten-cell square problem.

The full CCW reference words are
\[
\begin{aligned}
 I_+&=(A_{-0},A_{+0},B_{++},D_{++},D_{-+},B_{-+}),\\
 J_+&=(A_{+0},B_{+-},S_{+-},S_{++},B_{++}),\\
 H_+&=(D_{++},T_{++},T_{-+},D_{-+}),\\
 K_{++}&=(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{aligned}
\]
Use their axis-reflected copies, reversing traversal for a single reflection. These give ten labels. \(A,B,D\) are virtual triples, \(S,T\) vertical-side and horizontal-side tips, and \(W\) corners. In the numbered arc list use \(AA\) first; then, for signs \(++,+-,-+,--\), the four \(AB,BD,BS,DT\) arcs at those indices; finally \(DD\) for heights \(+,-\). A zero mask is the integer whose binary ones record exactly the vanishing edges.

## 1. Complete finite roster

Build masks of size four from scratch, beginning with \(\binom{19}{4}=3876\). The invariant discrete predicates are the ones derived in the [2587 cap proof](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/cap-proof.md) and used at sizes six and five in [2606 §1](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md) and [2618 §3](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md). Check each face's positive-arc minimum, the excluded \(J\) and \(I\) collapses, the requirement that an exactly one-arc corner retain \(BD\), the adjacent lone-\(BD\) obstruction, nonzero proper dual cuts, and the phase consistency of each zero component. Phase checks work in virtual \(30^\circ\) increments with the exact wall normals and reject outward rays, positive edges whose endpoints collapse together, and inconsistent zero directions, but never reject repeated valid tangent directions. This leaves 1,532 masks. The public lone-\(BD\) cap restriction leaves 1,274.

Finally, when both \(H\)'s have two surviving arcs and some non-\(H\) face must span opposite walls through its prescribed collapsed vertices or corners, that face pays full perimeter at least 2, each \(H\) pays \(>4/3\), and the other seven faces \(>28/25\), by the public 2606 argument. Since the sum of full labeled perimeters is \(4+2L\), this would give \(L>319/75>106/25\). Apply this same length-dependent test to obtain 1,268 surviving labeled masks. It is precisely because this test uses the budget that the present conclusion retains the \(106/25\) limit.

The verifier checks reflection closure and constructs the full sorted list of 330 minimum numeric orbit representatives. It compares that literal roster to the JSON and requires that it be partitioned by the two exact lanes below, with no overlap or omission.

## 2. The 308 signed cut packs

This lane uses only the independently public [2618 component-cut and sparse-face floor lemmas](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md), based on [2599 v3](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md) and 2606; none of those floor arguments depends on having five zero edges. For each of the 511 proper abstract cuts modulo complementation, reconstruct its edge-disjoint path/cycle components. Each component is checked to be its own proper whole cut. Apply the whole-cut signed floor and the sum of component floors (including opposite-wall chord length where appropriate) and keep the stronger. Project to the surviving interfaces; dropped arcs have length zero. Add the same public \(H,J,I\) sparse-face interior floors when their positive supports match. This gives nonnegative rational lower data \(b_D\) in inequalities \(\sum_{e\in D}\ell_e\ge b_D\), with rational square roots replaced by downward integer-grid endpoints.

A weight certificate consists of positive integer weights \(w_D\) and \(\tau=\max_e\sum_{D\ni e}w_D\). Nonnegative lengths give \(\tau L\ge\sum_D w_D b_D\). The verifier checks the strict comparison \(\sum_D w_D b_D>(106/25)\tau\) by integer arithmetic, reconstructing every support and floor from scratch. This excludes 308 representatives with 2,017 positive weight entries. The weakest certified floor in this lane is \(662811951/156250000\) on mask 17476, greater than \(106/25\). The weights need not be linear-program optima.

## 3. Signed anisotropic cost of a possibly non-simple walk

For a compact convex planar set \(C\), let \(h_C\) be its support function. Below \(C=c+Z\) is a translated centrally symmetric zonotope; it may be degenerate. On an oriented rectifiable walk with tangent \(v\), measure cost by \(h_C(-Jv)\), where \(J\) rotates by \(+\pi/2\). On a closed walk translation by \(c\) adds the zero integral of \(-c\cdot J\,dx\), so the whole cost is unchanged from the nonnegative, even cost for centered \(Z\).

We use the inequality, for a closed piecewise circular or polygonal walk with signed Green area \(A\),
\[
 \int h_C(-J\,dx)\ \ge\ 2\sqrt{|C|\,|A|}.                 \tag{1}
\]
Here is a direct justification even when the walk overlaps itself. For a simple polygon with interior \(P\), ordinary anisotropic isoperimetry gives \(P_{h_Z}(P)\ge2\sqrt{|Z||P|}\). One can obtain this from Brunn–Minkowski: the added area of \(P+\epsilon Z\) is at most \(\epsilon\sum_{\rm edges}|e|h_Z(n_e)+O(\epsilon^2)\), while the square root of its area is at least \(\sqrt{|P|}+\epsilon\sqrt{|Z|}\). To see the first-order bound for a reentrant polygon, a point in the outer fringe is reached from some point in \(P\) by an \(\epsilon Z\) displacement. Use the last point on the boundary along that segment. At an open edge this gives the prescribed exterior strip of normal depth at most \(\epsilon h_Z(n_e)\); projections within \(O(\epsilon)\) of an endpoint and exits at vertices are covered by finitely many \(O(\epsilon)\)-radius vertex neighborhoods. Overlapping exterior strips only reduce total area, so convexity of \(P\) is not required. The argument uses \(0\in Z\), and degenerate \(Z\) gives the trivial area-zero right side. Reversing the simple polygon does not affect the centered even cost.

For a general polygonal closed walk, subdivide at all crossings, vertices lying on other segments, and the endpoints of every collinear overlap, retaining each directed traversal separately. Zero segments can be omitted. This is a finite balanced directed multigraph. Successively taking a directed cycle up to its first repeated vertex and removing its traversals decomposes it into simple vertex cycles, including possible backtracking two-edge cycles. Subdivision ensures each nondegenerate cycle is a simple geometric polygon: a nonconsecutive geometric intersection would be a repeated subdividing vertex, or a repeated edge with those endpoints. The degenerate cycles have area zero. Costs and signed Green areas add exactly, with repeated/overlapping traversals still accounted for. If the individual signed areas are \(A_j\), then \(\sum_j\sqrt{|A_j|}\ge\sqrt{|\sum_j A_j|}\), proving (1) regardless of their orientations. Finally approximate each circular subarc by ordered chordal subdivisions. The piecewise linear velocities converge in \(L^1\) on each smooth subarc parametrized by arclength, the paths converge uniformly, and the support integrals and Green integrals converge. A constant subarc contributes zero throughout. This proves (1) for the actual finite signed face walks. No geometric union identity or simple face assumption was used.

## 4. Graph-dependent zonotope certificates

Assign one \(C_i\) to each label. Require that for each **surviving** interface between labels \(i,j\), all differences \(C_i-C_j\) lie in the Euclidean unit disk. For an orientation with label \(i\) on the left, its normal \(\nu=-Jv\) points to the right. The two occurrences of that interface in the face walks contribute at most its length because for every unit normal
\[
             h_{C_i}(\nu)+h_{C_j}(-\nu)
             =h_{C_i-C_j}(\nu)\le1 .
\]
If the interface is zero, both integrals are zero and no restriction is needed on that label pair; unrelated coincident interfaces still have their own distinct counted occurrences. On square side \(w\) with outward normal \(n_w\), charge at most \(q_w=\max_{i\in F_w}h_{C_i}(n_w)\), where \(F_w\) is the full nominal list of incident labels on that side. It is safe to keep labels whose wall intervals coalesce. Each side's nonnegative ordered wall intervals sum to one, with no wall multiplicity, so the summed wall cost is at most \(\sum_w q_w\), including when an individual maximum is negative. Applying (1) separately to each face's signed area \(1/10\) gives
\[
                  L \ \ge\ 2\sum_{i=1}^{10}\sqrt{|C_i|/10}
                      -\sum_{w=1}^4 q_w .                      \tag{2}
\]
All interface and wall estimates use the oriented input chain occurrences, not a picture of nonoverlapping sets. Thus (2) is valid for the full signed setting in §3.

The certificates use translated zonotopes
\[
 C_i=\frac{1}{Q}\left(c_i+\sum_{k=1}^d[-\lambda_{ik}u_k,\lambda_{ik}u_k]\right),
 \qquad Q=10^7,
\]
with integer \(c_i\in\mathbb Z^2,\lambda_{ik}\ge0\). In the four-direction family use
\((1,0),(1,1),(0,1),(-1,1)\); in the eight-direction family use
\((1,0),(2,1),(1,1),(1,2),(0,1),(-1,2),(-1,1),(-2,1)\).
The directions are in counterclockwise order in a half-plane. The exact area numerator of the centered Minkowski sum is
\(4\sum_{k<l}\lambda_{ik}\lambda_{il}\det(u_k,u_l)\), the standard parallelogram sum for a zonotope, also obtained successively by adding a segment and its swept strip. The area of \(C_i\) divides this numerator by \(Q^2\). On a side, support is computed exactly as
\(\big(c_i\cdot n_w+\sum_k\lambda_{ik}|u_k\cdot n_w|\big)/Q\).

To check each Minkowski difference constraint, its unscaled center is \(c_i-c_j\) and its generator lengths are \(\lambda_{ik}+\lambda_{jk}\). Starting at that center minus the sum of the generators, add twice each generator in the listed order, then subtract twice each again in the same order. This lists every polygon vertex, possible repetitions included: the support-maximizing signs flip once in that cyclic generator order on each half-turn of the outward support direction. Testing the squared norm of every listed vertex against \(Q^2\) suffices by convexity of the disk. There are no sampled-angle assumptions. Evaluate the ten square-root lower terms in (2) by integer downward rounding on denominator \(10^{10}\), subtracting the exact rational wall support sum on that denominator.

All 22 remaining representatives are excluded by (2) with exact rational data and 2,760 squared vertex tests. The weakest zonotope floor is mask 9284 with \(42432468242/10^{10}>106/25\), using the four-direction family. Mask 9282 uses the eight-direction family and gives \(42490110147/10^{10}>106/25\). Both explicit lists are in the certificate. For comparison the separate zero-mask (all-positive-support) zonotope control has valid cross-difference tests and gives only \(41595651062/10^{10}<106/25\); it is not a geometric competitor, not a certified best possible lower bound, and does not participate in exclusion.

## 5. Reproduction and scope recap

Run \(\texttt{sha256sum -c SHA256SUMS}\) then \(\texttt{python3 -IB verify.py}\) in this packet, and compare \(\texttt{replay.txt}\). Alternatively run \(\texttt{python3 -IB verify.py --stdin < certificates.json}\). Only the Python standard library is required. The packet proves inequalities using independently checkable integer data; no optimization program or exploratory interval code is needed.

The use of graph-specific convex bodies for partition lower bounds is related to the geometric support tests in the external [nine-square primary research draft, §7](https://github.com/aishvar/square-partition/blob/17450a039deaec61f5935451dff2e1f317875102/regular-polygons/source/square-nine.tex). That external draft's optimality claim is not audited or used as a premise here. The signed extension of the support argument is justified in §3 and uses the same polygon-cycle idea as the signed anisotropic inequality of [2607](https://github.com/blakestone-x/math/commit/d8f17cbfbbc0b5320ea9f563c318758571bf8b7c). The exact Cox incidence dependencies are the pinned public 2587, 2599 v3, 2606, and 2618, with no dependence on private work or on any separate proposed root or reflection argument. The result is neither an optimizer characterization nor a statement about arbitrary partition topologies.
