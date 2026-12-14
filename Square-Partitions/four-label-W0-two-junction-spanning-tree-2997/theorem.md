# Reducing the two-junction sector to one spanning tree at the four-block aspect (2997)

Let \(g=\pi/6+\sqrt3/4,\ W=6-4g,\ a=W/4\). In \(Q=(0,W)\times(0,1)\), prescribe four labels of area \(a\), allowing fragmented labels. Count internal interface length once and omit the rectangle walls.

**Theorem.** If a global BV minimizer at this aspect has exactly two interior triple junctions, both lie in a single tree component of the internal graph which reaches opposite sides of the original rectangle. In particular its marked incidence is two triples joined by an edge, each triple with two distinct wall tips. This theorem does not classify those marked spanning-tree words, the other junction counts, or the unrestricted four-label minimum.

## 1. Graphs, wall disks, and area charges

The strip competitor gives \(L\le3\). Use the regular finite stationary network of [2673] and the two-distinct-sides condition on every internal component of [2693]. An unbranched component is a perpendicular spanning straight segment or a corner quarter-circle: perpendicularity places the center of a circular arc on both supporting walls, leaving a corner as center for adjacent sides and no circle for opposite sides. Only the internal quarter-circle is admissible in the first case. Its radius is less than one because its endpoint on a vertical unit side is not the corner at its far end. A spanning segment has length at least one. All spans are parallel and disjoint, and form slabs. A one-edge loop at a triple is impossible: a straight segment cannot start and end there, and an embedded circle starting and ending there has opposite outgoing tangents, not an angle of \(120^\circ\). A whole-circle component is ruled out by [2693]. Consequently, if the two triples are in separate components, each is a Y with three wall tips. If they lie in one component, its wall-tip count is four or two by the trivalent edge count and the two-side requirement. Four gives the claimed two-triple tree; two gives two arcs in parallel between the triples and one wall stem at each triple.

We first make a common area ledger for components reaching just two adjacent sides, including both branched and unbranched. Call each of these a corner component. For one corner component \(K\), adjoin the full rectangle wall and subdivide it at the tips. This embedded graph has no bridge: any bridge in \(K\) after this addition would separate a portion having no wall connection, which remains a bridge even after every other disjoint component is added. But every actual internal edge has different geometric chambers on its two sides, which is impossible for a bridge. Wall edges lie on the wall cycle. Since the graph has maximum degree three, a cut vertex would force some incident edge to be a bridge (one component left after removal would have only one incident edge at that vertex). Hence this graph is 2-vertex-connected and all its faces have simple boundary cycles, as in [2693, §1].

Let its farthest two tips from the distinguished corner on the two adjacent sides be \(t_1,t_2\). The exterior \(K\)-only chamber incident to the long wall interval between them going around the other three corners meets no shorter wall interval between consecutive tips. In fact any two different consecutive-tip wall intervals are separated in the rectangle by a simple path of \(K\) between tips that separate the two intervals along the wall. This is a proper Jordan crosscut, since tips have degree one in \(K\). The boundary of that limit chamber is therefore this long wall interval and a simple \(K\)-path from \(t_1\) to \(t_2\). Its complement on the corner side is a proper corner disk enclosing all of \(K\), including that path: an edge outside would lie inside the face just described. Inside the disk, the \(K\)-only chamber containing the corner is the only chamber which can meet both sides in nontrivial wall intervals. To see this, join points of any such two intervals by a simple proper crosscut inside that chamber, choosing the endpoints strictly before the farthest tips. The whole connected graph \(K\) is on the opposite side of this crosscut from the corner, since its farthest tips are there and it does not cross the curve. The corner-side Jordan domain is therefore \(K\)-free, connected to the chamber of the chosen curve, so that chamber owns the corner.

Corner disks at one corner nest by disjoint proper crosscuts and the order of their wall tips. Corner disks at distinct corners are interior-disjoint: their boundary routes neither contain one another nor cover the whole wall, and partial overlap of the routes would alternate endpoints of disjoint proper crosscuts. This is the same wall order/Jordan test as in [2978, §1]; it uses the outer paths just constructed, not circular shape. A different component reaching opposite sides cannot lie inside any such disk or cross its outer path, so each corner disk stays in one region of the other components. A nested disk is inside the parent component's \(K\)-only corner chamber, since the parent graph is outside its proper crosscut. Removing a contained maximal corner disk splits off one Jordan corner subdomain and leaves that parent chamber connected. Iterate: each corner group can be analyzed by filling its immediate nested disk at the corner, charging the original actual chamber masses of the parent, and then charging the nested portion to its own component. This counts each captured geometric chamber once, with no assumption of connected labels. In particular, outside the maximal disks the remaining chambers are exactly those obtained from the spans and the spanning branched components alone.

For a corner component \(K\) with \(r\le2\) triples and \(w\) wall tips, the degree count gives \(w\le r+2\) by connectivity. Euler for \(K\) plus the wall gives \((r+w)/2\le3\) captured faces (subtract its outside face). Let their actual masses, before filling their descendants, be \(u_1,\ldots,u_j\), \(u_i\le a\). Fill the descendant disks into their host \(K\)-only chambers. The sum of the relative perimeters of the filled captured chambers and of their whole corner disk is twice the length \(L_K\): edges between captured chambers are counted twice and outer edges once in each term. Reflect a captured corner-owner chamber twice and a one-wall chamber once; a wall-free chamber needs no reflection. Reflection multiplies area by 4 or 2 and charges no gluing wall perimeter, so the planar isoperimetric inequality gives respective lower bounds \(\sqrt{\pi u_i}\), \(\sqrt{2\pi u_i}\), or \(2\sqrt{\pi u_i}\). Reflect the full disk twice for the lower bound \(\sqrt{\pi\sum_i u_i}\). For fixed \(j\le3\), test on the vertices of the cube \(u_i/a\in[0,1]\) by concavity after subtracting the proposed linear debit. If \(k\) coordinates equal one, the smallest coefficient per unit mass, allowing an owner, is \((1+(k-1)\sqrt2+\sqrt k)/(2k)>9/10\). Thus
\[
 L_K\ge \frac9{10}\sqrt{\pi/a}\sum_i u_i .
\]
After summing over corner components, let \(C\) be the total area in maximal disks and \(P\) their total component lengths, counting all nested components once. Then
\[
 P\ge \frac9{10}\sqrt{\pi/a}\,C,\qquad P\ge\sqrt{\pi C}.             \tag{1}
\]
The second comparison follows by reflecting each maximal full disk twice, using only its own outer path, and summing square roots of disjoint disk areas. When all remaining corner components are ordinary quarters, their maximal disk areas are individually at most \(\pi/4\); the additional bound of [2978, §1] is
\[
 P\ge\pi/2+\sqrt{\pi(C-\pi/4)}
       \quad(\pi/4\le C\le\pi/2).                                 \tag{2}
\]
Its value at a given total in this interval is also a lower bound at any larger total, by reducing the disk masses to that total before applying the concave-sum estimate.

## 2. No spanning branched component, or one spanning Y

If both triples belong only to corner components, let \(s\) be the number of spans. For \(s\ge3\) the positive branched length already loses. Otherwise at most \(s+1\) actual geometric chambers lie outside the maximal disks. Each has mass at most \(a\), so \(C\ge(3-s)a\). By (1),
\[
 L\ge s+(3-s)(9/10)\sqrt{\pi a}>3 .
\]
This includes a corner component with two triples whether it is a tree or contains a cycle.

If there is just one spanning Y, the other triple belongs to a corner Y. In the filled geometry the spanning Y has the same tips, curvature and orientations. We use the lower estimates of [2978, §3], independent of equal areas: an opposite-only Y facing two opposite walls at distance \(H\) has
\[
 L_Y\ge H+(7/5)\sqrt{b/.83}
\]
with filled one-wall cap area \(b\); a height-one Y touching the two horizontal walls and one vertical side has \(L_Y>T+.7\) for its two stem-side filled areas summing to \(T\); and if \(2a-1/\pi\le T\le2a+1/\pi\) it has \(L_Y\ge T+g-|\Delta|\), where \(\Delta\) is their difference. Every spanning Y spends strictly more than one (its crosscut plus its third arm). There is at most one span; if present it is vertical since a horizontal span has length \(W>2\). With a vertical span the Y cannot contact both vertical walls.

With one span, \(C<1/\pi<a\), and there are four actual geometric chambers outside the disks, one of each label. Indeed an absent label would fit inside disks of area \(<a\). Filling redistributes at most \(C\) mass in total, so any individual filled area is between \(a-C\) and \(a+C\); a sum of any subset of exterior areas differs from \(a\) times its size by at most \(C\). If there is a three-side Y, its estimate gives \(L\ge1+2a+g-3C+\sqrt{\pi C}\ge4-g>3\), since \(\sqrt{\pi C}\ge\pi C\). If it is an opposite-only Y, use \(L\ge 2+(7/5)\sqrt{(a-C)/.83}+\sqrt{\pi C}>3\) by concavity and the two endpoints \(C=0,1/\pi\).

With no span the three outside chambers imply \(C\ge a\), and \(L_Y>1\) implies \(C\le4/\pi\). If the Y touches both vertical sides, \(L\ge W+\sqrt{\pi a}>3\). If it touches three sides with perpendicular height one, its non-stem filled chamber has mass at most \(a+C\), so \(L>3a-C+.7+\sqrt{\pi C}>3\) by the two endpoints \(a,4/\pi\) and concavity. Finally, for opposite horizontal walls only, \(b\ge(2a-C)_+\), since the two other actual chambers have mass at most \(2a\) and filling adds at most \(C\). Thus
\[
 L\ge1+(7/5)\sqrt{(2a-C)_+/.83}+(9/10)\sqrt{\pi/a}\,C>3 .
\]
On \([a,2a]\) check the two endpoints of this concave function. For \(C\ge2a\) its last term alone, plus one, gives an increasing lower bound already \(>3\) at \(2a\). This case need not assume an individual radius cap for the corner Y.

## 3. Two spanning Ys

The two Y lengths sum to \(>2\); no span can be present, and neither Y can contact both vertical sides (that would spend at least \(W>2\)). All residual corners are ordinary quarters. Each Y reaches the two horizontal walls and contacts either one of them twice or one vertical side as its third wall. The two Ys alone have five geometric chambers. If a Y has its two top or bottom tips on one side, its one-wall cap chamber contains no part of the other Y, which has a tip on the opposite wall and cannot cross its cap crosscut. If a Y has its third tip on the left or right vertical side, both of its stem-side chambers touch only that side and one horizontal side; the other Y must lie in its non-stem chamber because it reaches top and bottom. Thus two three-side Ys have opposite stem walls and disjoint stem-side pairs.

If both Ys are opposite-only, their two one-wall cap masses \(b_1,b_2\), together with \(C\), cover at least \(a\), since the three remaining actual chambers have total area at most \(3a\). With \((7/5)/\sqrt{.83}>1.5\), (1) and the opposite-only formulas give \(L\ge2+1.5\sqrt{b_1+b_2+C}\ge2+1.5\sqrt a>3\).

If both Ys have three sides, the middle filled chamber has area at most \(a+C\) so \(T_1+T_2\ge3a-C\). Thus \(L>3a+1.4-C+\sqrt{\pi C}>3\), since \(C<1/\pi\) from \(L_{Y_1}+L_{Y_2}>2\) and \(3a+1.4>3\).

For one of each type put \(q=b+C\), where \(b\) is the opposite-only filled cap and \(T,\Delta\) belong to the three-side Y. The other two filled chambers have total area at most \(2a+C\), hence \(T+b+C\ge2a\). If \(q\ge1/4\), the lower bound \(1.7+(2a-q)_++1.5\sqrt q\) is strictly below the actual length but above three, by concavity on \([1/4,2a]\) and then monotonicity. If \(q<1/4\), put aside the one-wall cap and the corner disks: the discarded union has area at most \(q<a\), so the other four main chambers have distinct labels. Their filled areas are individually in \([a-q,a+q]\), and for the stem-side pair \(2a-q\le T\le2a+q\) by the total mass loss/gain estimate on a subset. Also \(|\Delta|\le2q\). The estimate \(L_Y\ge T+g-|\Delta|\) applies since \(q<1/\pi\). Hence
\[
 L\ge1+2a+g-3q+1.5\sqrt q\ge4-g>3.
\]
Here \(-3q+1.5\sqrt q\ge0\) when \(q\le1/4\). The upper and lower filled mass bounds allow the cap and corner areas to overlap: \(q\) is only an upper bound on the mass set aside, and each geometric arc is still spent at most once.

## 4. One cyclic component spanning opposite sides

It remains to exclude a spanning component with two parallel arcs between the triples \(U,V\), bounding a lens chamber \(A\), and two wall stems. The two filled geometric exterior chambers on the sides of the lens and stems are \(B,C\). The lens is a Jordan disk with only its two regular triple corners. All added ordinary corner disks are exterior to it since they reach the wall. Its two stems end on opposite sides by the spanning assumption and the two wall-tip count.

We show both stems on a **single straight line**, not just arcs with the same curvature. For an oriented edge with left/right labels \(i,j\), right normal \(n\) and curvature \(k=p_i-p_j\), the Frenet equation gives \(n'=k\gamma'\). Thus its normalized support function
\[
 \Phi_{ij}(x)=\tfrac12 k |x|^2+c\cdot x+c_0,\qquad
 c=n-kx\ \text{on the edge},
\]
has zero value on the edge upon choosing \(c_0\), and \(\nabla\Phi=n\) there. This works for a line as well as a circle. Orient both lens edges with \(A\) on the left; their support functions vanish at both \(U,V\). The difference \(\Phi_{AB}-\Phi_{AC}\) has curvature coefficient \(p_C-p_B\); at both triples its gradient is the right normal of the \(CB\)-oriented stem, by the \(120^\circ\) normal sum in the corresponding cyclic order. It vanishes there, so the curvature coefficient, gradient and value uniquely identify the normalized stem support function at each triple. Both stems follow this same support. A circle perpendicular to opposite walls cannot have its center on both lines, so the common support is straight, with \(p_B=p_C\). Both triples lie on the support line, perpendicular to the two walls. The stems attach in linear order, since otherwise a stem would meet the other triple in its open part.

Let \(H\in\{1,W\}\) be the opposite wall distance and \(d_0\in(0,H)\) the junction spacing. The two directed lens curvatures are equal. The lens has two exterior turns \(\pi/3\), so the sum of its two signed arc turns is \(4\pi/3\), making both positive. For equal curvature and chord length the two turns are either equal or complementary with sum \(2\pi\), so both are \(2\pi/3\). Direct circular-segment area and arc length now give
\[
 A_{\rm lens}=\beta d_0^2,\quad
 L_{\rm cyc}=H+\gamma d_0,\qquad
 \beta=2\pi/9-1/(2\sqrt3),\quad \gamma=4\pi/(3\sqrt3)-1 .
\]
Here the two stem lengths sum to \(H-d_0\). The lens area is not inflated by filling: no other component lies wholly inside an interior lens by [2693].

If \(H=W\), no span can be present, and \(C\ge a\) since the three chambers outside the disks each have mass \(\le a\). Then \(L\ge W+\sqrt{\pi a}>3\). For \(H=1\) at most one span is allowed, necessarily vertical. If one exists, its additional chamber and the two geometric exterior chambers apart from the lens have combined actual area \(\le3a\), giving \(C\ge a-\beta d_0^2\). The concave lower bound
\[
 L\ge 2+\gamma d_0+\sqrt{\pi(a-\beta d_0^2)}
\]
exceeds three at \(d_0=0,1\) and hence throughout. Without a span, \(C\ge2a-\beta d_0^2\). At \(d_0\le1/4\) this forces \(C>1\), for which (2) gives \(P>2\). For \(1/4\le d_0\le1\), use \(L\ge1+\gamma d_0+\sqrt{\pi(2a-\beta d_0^2)}\), again strictly above three at the endpoints and concave between them. This excludes the cyclic case and completes the reduction.

The arithmetic companion certifies all strict endpoint comparisons by rational interval arithmetic; the topological and stationary arguments are analytical. Run **python3 -IB verify.py** and compare [replay.txt](replay.txt).

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2978]: https://github.com/blakestone-x/math/blob/fb991416a6e46c95f2140d4962540b443049130e/Square-Partitions/four-label-W0-no-one-junction-2978/theorem.md
