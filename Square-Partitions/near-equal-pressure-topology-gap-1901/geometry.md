# Compactness at a boundary corner, without a length bound

This is the geometric part of the [near-pressure theorem](theorem.md). All diagrams are finite, but the sequence may have arbitrarily many faces and the components need not be connected to each other. Dilate so that the bounded pressures lie in $[1,1+\delta]$ with $\delta\to0$. Assume the normalized face areas $B_i$ are uniformly bounded above. We establish four tools. They do not use stability or minimization.

## 1. Signed turning on few-sided faces

**Lemma 1.** Consider a sequence of positively oriented simple piecewise circular Jordan boundaries, enclosing bounded areas, with a bounded number of pieces. Segments are allowed. Label the pieces either *inner*, with absolute curvature tending uniformly to zero, or *outer*, with uniformly bounded lengths. Then the sum of the signed smooth turns on the inner pieces tends to zero.

Here and below bounded areas or lengths in a sequence means a common finite upper bound. There is no diameter bound in this lemma. A single almost-flat arc may be very long.

**Proof.** Pass to subsequences with a fixed number and ordering of pieces, and a fixed distinction between straight and circular inner pieces. Ignore straight pieces in the turn sum. For each circular inner piece $e$ let $R_e\to\infty$ be its radius, $C_e$ its center. By further subsequences all the radius ratios and all the quantities $|C_f-C_e|/R_e$ among these pieces have limits in $[0,\infty]$. Group the inner circular pieces by
$$
             R_f/R_e\longrightarrow 1,\qquad
             |C_f-C_e|/R_e\longrightarrow 0 .
$$
This is an equivalence relation. We show cancellation **within each class**. For one representative $e$ use the **same** change of variables $Z=(X-C_e)/R_e$ for the whole region, every piece included. In this frame the area tends to zero, so for every fixed smooth compactly supported vector field $F$, Green's formula gives
$$
       \left|\oint F\cdot dZ\right|
            \le \|\operatorname{curl} F\|_\infty\,B/R_e^2=o(1)
$$
with $B$ the original enclosed area. Use $F(Z)=JZ\,\chi_\epsilon(|Z|)$, where $J$ rotates by $+\pi/2$, $0\le\chi_\epsilon\le1$, equal to one on $\big||Z|-1\big|\le\epsilon/2$ and zero outside $\big||Z|-1\big|<\epsilon$, $0<\epsilon<1/4$. Keep $\epsilon$ fixed while taking the sequence limit.

Every piece of the chosen class lies in the inner annulus eventually. Writing it as $Z=c+r(\cos\theta,\sin\theta)$, where $c=o(1)$ and $r=1+o(1)$, its integral is $r^2\Delta\theta+O(|c|r)=\Delta\theta+o(1)$. Here $\Delta\theta$ is the signed turn, of magnitude at most $2\pi$ by simplicity. The outer pieces and pieces with $R_f/R_e\to0$ have vanishing rescaled length.

The remaining supporting circles and lines contribute, in absolute value, an amount whose upper limit tends to zero as $\epsilon\downarrow0$. Indeed, passing to subsequences **before** choosing $\epsilon$, a bounded positive limiting radius gives either escape from compact sets or convergence to a circle different from the unit circle. A line, or a circle whose radius tends to infinity, similarly escapes or converges locally to a line. For the latter assertion take the nearest point on the support to the origin, and a limiting normal there if this distance stays bounded. In a fixed disk containing the annulus the large circles are then single graphs over that limiting line with derivatives tending to zero: the other branch is outside the disk. Each limiting line or different circle meets the unit circle in at most two points. Consequently the length of the full support in the annulus has iterated upper limit zero. Equivalently, for any small neighborhoods of those at most two points the intersections eventually lie there for sufficiently small fixed annulus width, and local arclength in a ball of radius $b$ about such a point is $O(b)$ by the converging graphs. This bound also covers tangencies. The arc is used without repetitions.

Thus the sum of the signed turns in that class tends to zero by first taking the sequence limit, then shrinking the annulus. The frames can differ between classes because each class sum concerns the original dimensionless turns. There are boundedly many classes. This subsequence argument on every subsequence proves the lemma.

## 2. No nesting; the Euler budget

For a component with junctions, its own complementary regions have simple boundary walks. The [collar and trivalence argument](../equal-area-equal-pressure-classification-1888/local.md#1-topology-normalization-and-supports) does not use the pressure values: distinct face sectors rule out a repeated vertex or a bridge. Isolated circles are treated separately.

There is eventually **no nesting**. Otherwise select an innermost nested component. If it is a circle, its enclosed face has area at least $\pi/\delta^2$, impossible (zero curvature cannot be a circle). If it has junctions, every edge has both sides bounded, and its bounded regions have no inserted components. A bounded region of that graph must have at most five sides. Indeed with $n$ bounded regions, $V=2(n-1)$ triple vertices, and $m$ edges on the outer cycle, the total number of sides of the bounded regions is $3V-m<6n$. On such a face the smooth signed turn must be at least $\pi/3$ because the corner turns are each $\pi/3$. This contradicts Lemma 1. The argument works even if the outermost components themselves become large.

Now each bounded face has no holes. Applying Lemma 1 once more, every interior face (one without an exterior arc) eventually has **at least** six sides. This is uniform over the diagram: any exceptions would let us choose one violating face along a subsequence. On any component with junctions write $(d,t)$ for the counts of bounded contacts and exterior arcs of an exposed face; these count edges even if a neighbor repeats. Always $1\le t\le d$ by distinct sectors. With $s_i$ the side counts on the interior faces, the same Euler calculation gives
$$
             \sum_{\rm exposed}(6-d-2t)
                  =6+\sum_{\rm interior}(s_i-6)\ge 6.              \tag{1}
$$
In particular there is a face of type $(1,1),(2,1)$ or $(3,1)$. No degree bound on the other faces has been assumed.

## 3. Noncollinear marks bound the diameter

**Lemma 2.** Take a sequence of closed bounded faces as above with no holes. Suppose three points on each face, possibly on the boundary, have mutual intrinsic distances bounded above and their Euclidean triangle areas bounded away from zero. Then the intrinsic diameters are bounded.

**Proof.** Intrinsic distance uses paths in the closed face. At all smooth boundary points the signed curvature is at least $-\delta$, and all corners have interior angle $120^\circ$. A unit-speed shortest path has tangent locally Lipschitz with constant $\delta$ on the interior of its time interval. Here are the details, allowing arbitrarily many boundary pieces.

Shortest paths exist by compactness, using a minimizing sequence of bounded-length constant-speed paths and lower semicontinuity of length. Any two points are joined by a finite-length path by the piecewise smooth Jordan geometry. A shortest path cannot go through a corner as an intermediate point. Indeed, take its entering and exiting points on a small circle of radius $r$ about the corner. The allowed angular interval on that circle is the tangent sector up to $O(r)$ endpoint errors. Move each point along the allowed interval into the tangent sector trimmed by $C r$ in angle at both ends, costing $O(r^2)$ in total for a sufficiently large fixed $C$ for this corner. The trimmed sector up to radius $r$ lies in the face by the one-sided tangents and the circular or straight sides. The chord between the adjusted points costs at most $2r\sin(\pi/3)<2r$, whereas going through the corner costs at least $2r$.

Locally in the interior or at a straight or convex side the path is straight. At a concave side it is a shortest path outside a disk of radius at least $1/\delta$. In a sufficiently small neighborhood it is straight up to first contact, follows the shorter circular subarc between first and last contact, and leaves along a straight segment. For the middle assertion radial projection onto the disk boundary does not increase exterior length, strictly decreasing the angular cost away from the circle; the short replacement arc is local. At an isolated contact the incident straight segments lie in the outer tangent half-plane and can be joined by a chord unless already straight. At the start of a positive subarc the incoming segment must be tangent, in the continuing direction: if the preceding point lies strictly outside the supporting line, it remains outside the supporting line at a slightly later contact and can be joined there by a shorter segment. The same shortcut holds for a tangent segment pointing the wrong way, since then the preceding point lies ahead along the tangent and is strictly outside the slightly later support. Reverse time for the exit. These replacements can be taken inside the local patch, where no other boundary is present.

The local tangent estimates therefore concatenate on every compact subinterval, and extend to one-sided limits at the path ends. A shortest path of length at most $R$ stays within $\delta R^2$ of its linearly parametrized chord: integrate the difference between its unit tangent and the average tangent.

For any three points of pairwise intrinsic distances at most $R$, the triangular loop of shortest paths is consequently within $\delta R^2$ of the straight triangle, pointwise in the three linear parametrizations. The area of the face is at least the Euclidean triangle area minus $O(\delta R^3+\delta^2 R^4)$. Indeed every interior point of the straight triangle farther than $\delta R^2$ from the three sides has nonzero winding number for the loop, by straight-line homotopy. No point outside the closed face has this property since the complement is connected and unbounded. The error is bounded by the areas of the three side neighborhoods. The loop need not be simple.

If intrinsic diameter is unbounded, pass to a subsequence with diameter tending to infinity. For any large **fixed** $R$ choose a point at intrinsic distance $R$ from the first mark, along a shortest path to a farther point. Its Euclidean distance is at least $R-O(\delta R^2)$ by the tangent estimate (or by integrating against the initial tangent). The marks have bounded separations and triangle area bounded below, so some triangle of this new point with two marks has area at least $c_1 R-O(1)$ for some $c_1>0$. For instance the two side vectors from the first mark have bounded norm and determinant bounded away from zero; the two determinants with the new displacement cannot both be small. Apply the preceding loop estimate with $R$ enlarged by the fixed mutual-distance bound of the marks. Taking the sequence limit first and then $R$ large contradicts the uniform face area bound.

**Two consequences.** Every exposed face with $d+t\le5$ has uniformly bounded intrinsic diameter. Indeed Lemma 1, with exterior lengths at most $2\pi$ per arc, gives total smooth exterior turn $(6-d-t)\pi/3+o(1)$. At least one of its boundedly many exterior arcs has turn bounded away from zero. Three marks on a fixed short angular portion give Lemma 2. Likewise two consecutive contacts of lengths bounded above and away from zero, of curvatures tending to zero, give the lemma by their $120^\circ$ junction and their other two endpoints. These applications, too, are uniform by selecting any violating sequence.

## 4. Local passage to straight contacts

Use the [integrated potentials](https://github.com/blakestone-x/math/blob/2fdf335121ecde42faf6ab5fafc8d10b380a579d/Square-Partitions/planar-cluster-depth-pressure-jump-1870/theorem.md#1-continuous-potential-and-a-local-criterion)
$$
 h_i(X)=\tfrac12 p_i |X-O_i|^2-D_i/(2p_i),\qquad
 g_i=p_i(X-O_i).
$$
Along a contact $h_i=h_j$ and $g_i-g_j=\nu_{ij}$, the unit right normal with $i$ on the left. Every exposed $D_i=1$. The continuous function $h$ equals the corresponding polynomial on each face and zero in the exterior.

A face of bounded Euclidean diameter has bounded side count: every internal side is short, as a major arc of radius at least $1/\delta$ cannot fit, and a minor arc has length at most $\pi/2$ times its chord. Each contributes $O(\delta)$ to smooth turning. Exterior turns are nonnegative, so the corner count is at most six eventually (use $2\pi\ge s(\pi/3-O(\delta))$). An interior face of bounded diameter therefore has exactly six sides. Upon taking a translated limit, its vertices give a possibly collapsed convex equiangular hexagon with nonnegative edge lengths. Indeed the directed tangents advance by $\pi/3$ at every marked corner and vary by $o(1)$ between marks. The limiting chain has every side supporting by the one-turn projection argument, valid also for zero step lengths. The enclosed area tends to the oriented polygon area by Green's formula or vanishing circular segments.

For an **exposed** face of bounded diameter, translate its $O_i$ to zero. Since some point of it is on its exterior circle, all its gradients are bounded. At every incident contact the neighboring gradient $g_j$ is bounded, hence $O_j$ and $D_j=|g_j|^2-2p_jh$ there are bounded as well. Along subsequences, the site and offset data at this face converge. The limits at a bounded contact satisfy precisely
$$
           \nu_{ij}=O_j-O_i,\qquad
           \nu_{ij}\cdot(X-O_i)=(1+D_i-D_j)/2.                    \tag{2}
$$
Here quantities on the right denote the limits. Since successive positive boundary turns span a full turn up to $o(1)$ with a $+\pi/3$ corner between any two straight-side marks in either traversal direction, their limiting normals are different. Thus no bounded neighbor can repeat on the selected face eventually. This assertion concerns the bounded face under analysis, not arbitrary distant neighbors.

Exterior arcs have radius tending to one, and on them $g_i$ is the outward unit normal. At each incident junction the tangent directions and all sector angles pass to the limit even when an edge length tends to zero. Hence formulas (4) and (5) of the [local calculation at equal pressure](../equal-area-equal-pressure-classification-1888/local.md#2-lengths-and-areas) hold in the limit with **nonnegative** straight lengths. More explicitly the opposite label at the end of a straight contact is itself a neighbor of the selected face or the exterior; (2) and the angular sign give its bounded triangle height or the exterior height $\sqrt3/2$ exactly as there. Green's formula for the selected face passes term by term, including a vanishing exterior arc. No assertion that the limiting diagram itself is trivalent or embedded is needed.
