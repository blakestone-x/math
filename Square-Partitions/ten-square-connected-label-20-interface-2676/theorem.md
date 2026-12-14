# A twenty-interface ceiling for connected-label ten-square stationary networks (2676)

Take an actual embedded regular stationary partition of the unit square \(Q=(0,1)^2\) into ten labeled open chambers of area \(1/10\). Each label is **one connected geometric chamber**. Use the usual finite positive-length circular/straight interfaces, \(120^\circ\) interior triple vertices, and perpendicular wall tips on open sides, with no other boundary contacts; closed interior circle components are allowed at the outset. The assigned label pressures satisfy the signed curvature equation on oriented interfaces. Let \(L\) be total internal interface length counted once, with no wall charge, and assume
\[
                         L\le106/25=4.24 .
\]

**Theorem.** The augmented network including the square wall is connected, all ten chambers are disks in the topological sense (their open Jordan regions), and their four corner labels are distinct. If \(q\) counts chambers not reaching the wall and \(W\) counts wall tips, then
\[
 q\le3,\qquad 10-q\le W\le14-2q .
\]
The number \(N\) of interior triples is at most eleven, and the number of internal interfaces is at most twenty. If \(N=11\) (equivalently, there are twenty interfaces), then \(q=3,W=7\): there are four corner chambers, three noncorner chambers reaching exactly one wall, and three interior chambers. Every boundary label occurs in exactly one maximal connected run along the cyclic square wall.

By [2673][regularity] actual equal-area BV minimizers are regular stationary networks of the stated geometric kind, but their ten labels have **not** been proved connected. Thus this theorem applies to every such minimizer *if* its labels are connected; it does not assert all minimizers are connected, rule out other stationary topologies with at most twenty edges, or prove that the Cox reference is globally optimal.

## 1. Crosscuts and rational incident-length floors

Write \(\ell_i=P(E_i;Q)\) for the incidence length of label \(i\), so \(\sum_i\ell_i=2L\). By [2543, theorem part 2][span] a connected regular chamber cannot have positive contact on opposite walls at this cap. To justify using its indecomposability formulation, an open connected regular chamber has zero relative variation of its indicator inside its open region; any perimeter-additive BV splitting has both pieces of zero variation there by equality of the perimeter measures. Their indicators are constant almost everywhere in that connected open region, so one piece has zero area. Hence the chambers are BV-indecomposable. Also a wall contact here occurs on an open wall interval: every tip is transverse and the chamber locally occupies one neighboring wall segment, and a regular corner has an open one-chamber neighborhood in the square. Consequently the four corner labels are distinct, since two different corners give positive contact on some opposite pair of walls. Each chamber meets at most two walls, adjacent if two.

A **wall run** is a maximal cyclic interval of one label along the wall, ignoring the finitely many transition points; an interval passing through a square corner in the same label is one run, not two. Choose one point from each of \(r\ge2\) runs of a chamber, away from wall tips and corners. Join these points by an embedded finite polygonal tree whose leaves are exactly the chosen wall points and whose other points lie inside the open chamber. To construct it, first take a simple polygonal crosscut between two chosen points, using short inward segments and a polygonal path in the connected chamber. For each remaining point join by such a path and stop at its first hit on the existing tree, erasing loops; subdivide at the attachment point. The existing tree has no interior leaves, and this remains true after attachment. Such a tree divides the square into \(r\) sectors, each containing one of the open wall intervals between consecutive leaves. One way to see this is to follow the unique tree path between consecutive leaves and close it by their intervening wall interval. The resulting Jordan curve bounds its sector: no other tree branch can end inside that sector because it has no interior leaves and no other wall leaf occurs on that interval. These sectors are disjoint and exhaust the complement of the tree, as also follows inductively by splitting the sector of each new boundary leaf along its attachment path.

Each intervening open wall interval contains a positive segment of a different label, by maximality of the runs. Each such label and every other label lies entirely in one sector because it is connected and disjoint from the tree. Group the labels by sector. The resulting \(r\) groups all have area at least \(1/10\) and each at most \(8/10\), since there are at least two nonempty groups and the chosen chamber has area \(1/10\). There is no regular interface between groups in different sectors: such an interface would be away from the tree (which is in the open chosen chamber except for wall ends), and a small neighborhood would allow both sides without crossing the tree. Thus the cut perimeters of these \(r\) groups add to \(\ell_i\). By [2599 v3, §A][cut] each group's relative perimeter is strictly greater than \(14/25\). Its oriented boundary walks are those of an actual embedded partition, with all wall subedges counted once in total before selection, and summing its Green areas gives its ordinary area. This checks the signed-cut theorem's hypotheses even for groups with holes or several components. Therefore
\[
                r_i\ge2\quad\Longrightarrow\quad \ell_i>(14/25)r_i .
\tag{2}
\]

There is a related two-sector estimate when a chamber reaches two adjacent walls but owns no corner. Choose one contact point on each side and make a simple crosscut in the chamber as before. The two wall routes between these points each contain a square corner, owned by a different label from the crosscut chamber. Both sides therefore contain an entire other label (geometric connectedness is used again). The same group argument gives \(\ell_i>28/25\). This two-sector argument is not conditional on the chamber having two wall runs.

For any interior chamber, ordinary planar isoperimetry (zero wall trace) gives \(\ell_i\ge\sqrt{4\pi/10}>28/25\). For a noncorner chamber reaching exactly one wall, reflect in that wall to obtain area \(2/10\) and full perimeter \(2\ell_i\); hence \(\ell_i\ge\sqrt{2\pi/10}>79/100\). For a corner chamber use the single-label square cut floor. In summary the following strict floors apply:
\[
\begin{array}{c|ccc}
\text{category} & \text{interior} & \text{wall, no corner} & \text{corner}\\\hline
\text{floor } f_i & 28/25 & 79/100 & 14/25 .
\end{array}
\tag{3}
\]
All decimal versions below are exact terminating rationals. Summing (3) with the four distinct corner labels gives the overall baseline
\[
 B(q)=4(.56)+(6-q)(.79)+q(1.12)=6.98+.33q,\qquad 2L\le8.48.
\tag{4}
\]
It follows already that \(q\le4\).

## 2. No holes and no disconnected augmented graph

Include the cyclic square wall in the embedded graph. Every chamber boundary is a finite union of disjoint simple closed curves: each occurrence of a chamber at a triple, tip or corner is one single sector, so its boundary graph has exactly two incident boundary half-edges there, and no two boundary cycles can share a vertex. Regular closed components also fit this description. If the augmented graph had two or more connected components, choose two points of different components realizing the minimum intercomponent distance. This distance is positive because the finite components are disjoint compact sets. The open straight segment between the points lies in \(Q\) and misses the graph: a graph point inside it would decrease some intercomponent distance. (If an endpoint is on the wall, the other component is strictly interior.) Thus a single chamber meets two disconnected graph components in its boundary. Its boundary cycles, each contained in one graph component, cannot form just one cycle. Since the chamber is connected, it has a bounded hole enclosed by one inner Jordan cycle.

The hole and its bounding curve are strictly interior to \(Q\). An inner cycle cannot have a wall interval, since the complement side of such an interval continues to the exterior of the square. Nor can it meet the wall only at an isolated tip or corner, since in this regular network a boundary cycle through a wall tip or corner also contains an adjacent wall interval. The Jordan hole contains a whole other connected chamber (choose an open chamber point inside it; that chamber cannot cross the bounding cycle). Hence its area \(v\ge1/10\), and the label of an enclosed chamber is interior, so \(q\ge1\). Its cycle has planar perimeter at least \(\sqrt{4\pi v}>1.12\).

Fill this one Jordan hole to obtain the enclosing chamber \(E_i^+\) of area \(1/10+v\ge2/10\). Its relative perimeter is exactly \(\ell_i\) less the hole cycle length: outlying boundaries are unchanged, and the filled hole is compactly interior. Its wall trace is unchanged. If the enclosing chamber is interior, the perimeter of \(E_i^+\) is \(>1.58\) by plane isoperimetry. If it reaches one wall, the reflected inequality is \(>1.12\). If it is corner-bearing, it reaches just its two adjacent sides; double reflection in those lines gives \(P(E_i^+;Q)\ge\sqrt{\pi(2/10)}>.79\). If it reaches two adjacent sides but has no corner, use its original two-side crosscut. On each side there is still a whole corner label, since the filled compact hole cannot contain a corner label. Group all unfilled labels on the two sides: each remaining chamber is either wholly removed by filling the hole or wholly unfilled, by its connectedness and the separating cycle. Neither group intersects another across the crosscut, whose interior remains inside \(E_i^+\). Both unfilled groups have area at least \(1/10\) and at most \(8/10\), so here \(P(E_i^+;Q)>1.12\) by the same signed-cut argument.

In every category the enclosing chamber consumes more than \(1.35\) above its baseline \(f_i\), after adding back the hole perimeter (the smallest excess is \(1.12+.79-.56=1.35\) for the corner case). But \(q\ge1\) and (4) leave at most \(8.48-B(1)=1.17\). This is impossible. Thus the augmented graph is connected and there are no holes: a bounded hole of any chamber would admit the same contradiction. In particular no full circular component remains as a separate loop.

## 3. Counts, then a pressure-free squared-length bound

Because the augmented graph is connected, it has \(N+W+4\) vertices, \(E+W+4\) edges (with \(E\) the number of interior interfaces), and eleven faces including the exterior. Euler's formula gives \(E=N+9\). The incident half-edge count for internal interfaces is \(2E=3N+W\), so
\[
                              N+W=18 .
\tag{5}
\]

With all four corner labels distinct, the number of wall transitions equals the total number of runs, and \(W\ge10-q\). For \(r_i\ge2\), (2) implies that a corner chamber consumes at least \(.33(r_i-1)\) above its floor in (3), since the excess is at least \(.56(r_i-1)\). A noncorner wall chamber also consumes at least \(.33(r_i-1)\): indeed \(.56 r_i-.79\ge.33(r_i-1)\) for \(r_i\ge2\). Summing and using (4),
\[
 B(q)+.33\bigl(W-(10-q)\bigr)<2L\le8.48 .
\]
Equivalently \(.33(W-10+2q)<1.50\); the integer \(W-10+2q\) is at most four. This proves \(W\le14-2q\) and in particular \(W=6\) when \(q=4\).

To rule out \(q=4\), use the [gradient-rectangle identity, 2671][gradient] on this actual stationary network. With \(A_i=1/10\), \(r_i'=p_i-\bar p\) (unrelated to wall run counts), and \(X,Y\) there, it states
\[
 XY=\sum_i A_i(r_i')^2-\tfrac12\sum_i r_i'\ell_i+N\sqrt3/4,
 \qquad X+Y=L.
\]
Because \(\sum A_i r_i'=0\) and \(\sum\ell_i=2L\), replace \(\ell_i\) in the linear term by \(\ell_i-2LA_i\), then complete squares:
\[
 \sum_i A_i(r_i')^2-\tfrac12\sum_i r_i'\ell_i
 \ge-\frac1{16}\sum_i\frac{(\ell_i-2LA_i)^2}{A_i}
 =-\frac1{16}\sum_i\frac{\ell_i^2}{A_i}+\frac{L^2}{4}.
\]
Together with \(XY\le L^2/4\) this gives the pressure-free necessary inequality
\[
                     10\sum_i\ell_i^2\ \ge\ 4N\sqrt3 .
\tag{6}
\]

If \(q=4\), equation (5) and \(W=6\) give \(N=12\). There are four floors \(1.12\), two floors \(.79\), and four floors \(.56\), of total \(8.30\). Put \(\ell_i=f_i+z_i\) with \(z_i\ge0\) and \(\sum z_i\le.18\). Then
\[
 \sum_i\ell_i^2 \le \sum_i f_i^2 +2(1.12)(.18)+(.18)^2
                         = 7.9558 .
\]
Indeed the linear added term is maximized by using the largest floor, and \(\sum z_i^2\le(\sum z_i)^2\). This contradicts (6), since \(4(12)\sqrt3/10>8.304\). Thus \(q\le3\).

Now (5) with \(W\ge10-q\) gives \(N\le8+q\le11\), and \(E\le20\). Equality forces \(q=3,W=7\), hence one wall run per each of the seven boundary labels. Each noncorner boundary label in just one run reaches exactly one wall: a single cyclic run passing between two different sides would include some square corner. This proves the asserted extremal topology constraints.

There is no claim that the extremal class is nonempty at this length, and no classification of the graphs within it. The small arithmetic replay verifies the exact constants; the crosscut, hole, Euler and stationary identity arguments are analytic. Reproduce with `sha256sum -c SHA256SUMS` and `python3 -IB verify.py | diff -u replay.txt -`.

[span]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[gradient]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[regularity]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
