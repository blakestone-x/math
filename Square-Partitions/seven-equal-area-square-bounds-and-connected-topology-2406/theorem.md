# Seven equal areas in the square: lower bounds and a topology gap

For a measurable partition $(E_1,\ldots,E_7)$ of $Q=(0,1)^2$ up to null sets write
$$
 L=\frac12\sum_{i=1}^7P(E_i;Q),\qquad a=1/7,\qquad
 e=\tfrac12\sum_i\big||E_i|-a\big|.
$$
Interfaces count once and the outside boundary is free. Let $L_7$ be the infimum at $e=0$.

**Theorem (computer-assisted).**

1. **Unrestricted.** For every such partition with $e<10^{-5}$ one has $L\ge3.18$. In particular
$$
 3.18\ \le\ L_7\ <\ 3.280726464272935999978910 .
$$
2. **Connected chambers, finite network.** Assume $e=0$ and that each label occupies exactly one face of a finite network as defined below. Then $L\ge3.2735$. If $L<3.2808$, the network is a hexagonal wheel: a single six-edge cycle with one unbranched arm at each of its six vertices. Two opposite sides of the square have two tips each and the other two sides have one each. Degree-two bends are suppressed in this description. No connectedness assumption is imposed on the interface graph.

These are separate conclusions. In particular the stronger bound and topology are **not** asserted for an arbitrary minimizing partition. The [two constructions](construction.md) include an admissible wheel below the cutoff; one of them is pressure-balanced. This does **not** prove optimality or uniqueness, even among wheels.

[Cox and Flikkema (2010), Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) give the numerical seven-cell candidate; [Cox's table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4) lists it without the optimality markers explained on p. 1. Their value is rounded and is not used as a rigorous bound. The method develops the [five-label weighted wall estimate](https://github.com/blakestone-x/math/blob/f4c164de8ec51327ea0df2be2e212ed376883b88/Square-Partitions/five-equal-areas-global-minimum-1481/theorem.md) and [six-label graph-dependent argument](https://github.com/blakestone-x/math/blob/b510b94f3bb04dd499bd3ef3a3e51ca7d043a601/Square-Partitions/six-equal-area-square-bounds-and-connected-topology-2377/theorem.md). The geometric reductions needed here are proved below. The numbers and graph lists are new calculations for seven labels; no stability or topology classification for other chamber counts is used.

## 1. A graph estimate on one component

The finite class is an embedded finite planar interface network with simple polygonal or regular piecewise smooth rectifiable edges, trivalent interior vertices apart from degree-two bends, and distinct degree-one tips on open sides. There are no other contacts with the boundary and no contacts between edge interiors. Isolated simple closed curves are allowed. The faces are the connected open complementary regions in $Q$. Each face has one label, with different labels across each edge. We allow several faces of one label until a reduction explicitly gives single faces.

A component means a connected component of the interface graph, **not** including the square boundary. Take a component alone. Call its complementary regions in $Q$ the groups, of areas $A_i$. Extend each group by zero to the whole plane. The anisotropic isoperimetric inequality for a nonempty compact convex body $K$ reads
$$
 \int_{\partial^*F} h_K(\nu_F)\,d\mathcal H^1
 \ \ge\ 2\sqrt{|K|\,|F|},\qquad
 h_K(n)=\max_{z\in K} z\cdot n.
 \tag{1}
$$
Here $\nu_F$ is outward; see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translating $K$ does not change the integral by the constant-vector flux identity; lower-dimensional bodies give the trivial nonnegative inequality after translating a point to the origin.

Assign a body $K_i$ to each group. If $G$ contains all unordered pairs of groups sharing interface arcs, require
$$
 |z-w|\le1\quad\text{for all }z\in K_i,\ w\in K_j,\ ij\in G.
 \tag{2}
$$
For a square wall with outward normal $n$ let $Z_n$ be the largest $h_{K_i}(n)$ over groups meeting that wall in a boundary interval. Then the component length $\ell$ satisfies
$$
 \ell\ \ge\ B(A)=2\sum_i\sqrt{|K_i| A_i}-\sum_n Z_n .
 \tag{3}
$$
Indeed across an interface with normals $v,-v$ the two supports sum to at most 1 by (2), and each length-one wall costs at most $Z_n$. Each edge still has two different incident groups when the component is isolated: in the graph with the square boundary adjoined each edge separates distinct faces, hence is on a cycle. Any part of a return path in other components enters and leaves them on the square boundary, and can be replaced by a wall path. The edge therefore still has a return path after isolating its component and retaining the walls. Formula (3) follows by summing (1). Extra edges of $G$ are harmless.

## 2. Uniform component bounds with mass error

Consider a finite network with exactly seven faces, one per label, whose areas $A'_i$ obey
$$
 \tfrac12\sum_i|A'_i-a|\le x,\qquad 0\le x\le d=7/125.
$$
For the moment call its length $L'$. Write
$$
 p=\sqrt{\pi a},\quad q(x)=\sqrt{\pi(a-x)},\quad s(x)=\sqrt{\pi x}/6.
$$
We prove
$$
 L'+s(x)\ge 3.181,
 \tag{4}
$$
and the stronger nominal statements in part 2 of the theorem when $x=0$. The small slack in (4) will accommodate a nonzero approximation error.

For each component $C$ let $m_C$ denote the number of groups and $h_C$ the number of those not meeting the walls in intervals. Every group consists up to null sets of one or more of the seven faces. Euler's formula gives
$$
 m_C\ge2,\qquad
 \sum_C(m_C-1)=6,\qquad
 \sum_C(m_C+h_C)=6+t+H,
 \tag{5}
$$
where $t$ is the component count and $H=\sum_C h_C$. For clarity, a connected graph of cycle rank $g$ with $k$ tips contributes $g+\max(k-1,0)$ to the middle sum: add the boundary cycle and count the new faces, with one extra graph component if $k=0$. These contributions add since the components are disjoint, including at their tips. A tree has at least two tips; other components have at least one cycle. If $k>0$, every interval between successive tips belongs to a different group. Two such intervals can be separated by a simple path in the connected component joining two appropriate tips, by Jordan separation. Thus there are $k$ wall groups, $h_C=g$ interior groups and $m_C=k+g$. The case $k=1$ is impossible since a single tip edge would have no return path. For $k=0$ there is one wall group and $h_C=g$.

### 2.1 Many components or interior groups

Use the square relative perimeter inequality
$$
 P(F;Q)\ge\min(1,\sqrt{\pi |F|},\sqrt{\pi(1-|F|)})
$$
of [Brezis and Bruckstein](https://doi.org/10.5802/crmath.243). An off-wall group pays at least $2\sqrt{\pi|F|}$ by planar isoperimetry. Assign every group one unit $p$ in the sum $2L'$, and an extra unit to every off-wall group. A union of at least two faces has area at least $2a-x>a$. Thus a loss in a unit is possible only for a singleton group in deficit or, for the relative inequality, its complement when the complement is a singleton. In the latter case the component has two groups. The loss for a face with deficit $y$ is bounded per unit by
$$
 D(y)=p-\sqrt{\pi(a-y)}.
$$
A singleton group cannot occur for the same face in two components: its entire nonempty relative boundary is on the component in question, as no further subdivision occurs in that group. Consequently each deficit costs at most three units of loss (a doubled singleton and possibly its complement). The increasing convex function $D$ has $D(0)=0$ and the deficits sum to at most $x$, so the sum of losses is at most $3D(x)$.

When $t+H\ge4$, (5) now gives
$$
 2L'+2s(x)\ \ge\ 7p+3q(x)+2s(x).
$$
The right hand side exceeds $2(3.181)$ at $x=0,d$ and is concave. At zero it exceeds $2(3.2808)$ as well. These and the scalar checks below are performed by [scalars.py](scalars.py).

### 2.2 The remaining components

Suppose $t+H\le3$. For each component let $m=m_C$, $h=h_C$. If $m=2$, each group and its complement have area at least $a-x$, so $\ell\ge q(x)$. If $m=3,h=1$, the interior group's entire perimeter is on the component, so $\ell\ge2q(x)$. For every other component with $m\ge3$ one has $k=m-h\ge3$ wall groups. The possible $(m,h)$ are covered by the following table. Each row gives lower bounds at **both** endpoints of the error range; interpolation is explained below.

| $m$ | $h$ | labeled disk triangulations | orbits | nominal floor | floor at $d$ |
|--:|--:|--:|--:|--:|--:|
|3|0|1|42|1.10|1.04|
|4|0|2|202|1.65|1.56|
|4|1|1|59|1.65|1.56|
|5|0|5|534|2.20|2.13|
|5|1|5|379|2.20|2.13|
|6|0|14|910|2.62|2.59|
|6|1|21|900|2.62|2.59|
|7|0|42|640|3.2808|3.12|
|7|1|84|922|3.2808 except one orbit|3.12|
|7|2|210|756|3.2808|3.12|

The exceptional orbit has nominal floor $3.2735$. The direct bound $2q$ for $(3,1)$ gives at least the floors of $(3,0)$ at the two endpoints.

For a fixed component with $m$ groups the nominal area list has entries $p_i/7$, where the positive integers $p_i$ sum to 7. The error vector after grouping still has sum zero and sum of positive entries at most $x$. Its allowed relaxation is
$$
 \{e:\sum e_i=0,\ \sum(e_i)_+\le x\}
 =\operatorname{conv}\{x(\mathbf e_i-\mathbf e_j):1\le i,j\le m\}.
 \tag{6}
$$
Indeed couple the positive and negative errors by transfers of their common total (e.g. product coupling), divide the transfers by $x$ and assign any unused weight to zero. Zero total or $x=0$ is immediate. No nonnegativity facet cuts this hull since $d<a$. For each directed transfer, $B(A^0+x(\mathbf e_i-\mathbf e_j))$ in (3) is concave in $x$. The same **one** body list certifies all transfers at $d$ and the nominal value. Hence the linearly interpolated floor between the two endpoints applies along every such direction and then on the full hull by concavity in the masses. The graph list and certificates proving the table are in §3.

When $t=1$, necessarily $m=7$; both nominal floors exceed $3.181$ and $3.12+s(d)>3.181$. For $t=2$ the possibilities for the sorted list of group counts are $(2,6),(3,5),(4,4)$; for $t=3$ they are $(2,2,5),(2,3,4),(3,3,3)$. In every such row the sum of nominal floors exceeds $3.2808$ and the sum of endpoint floors plus **one** $s(d)$ exceeds $3.181$. For instance the $(2,6)$ checks are $p+2.62>3.2808$ and $q(d)+2.59+s(d)>3.181$. These are the complete possibilities by (5). Interpolation and concavity of $s$ prove (4) in every case. At zero this proves the claimed nominal bounds subject only to reading the exceptional orbit.

## 3. Why the planar list is exhaustive

### 3.1 Dual graphs and walls

Take a component in the table, in isolation. Consecutive wall groups share an arc at their common tip, so the group contact graph contains the boundary cycle, or rim. Draw the simple graph in the closed disk with the $k$ wall groups in that cyclic order and the $h$ other vertices in the interior. Here is one construction. Choose one crossing point on an interface for each pair of neighboring groups, using an interior point of an edge. Connect the incident half-crossings within each connected group by an embedded tree, including one chosen point in its wall interval for wall groups. Finite disjoint choices can be made group by group: use short transverse stubs, paths in the open group, trim extra crossings inside a group to obtain a tree and thicken that tree slightly. Within the resulting small disks or half-disks the paths can fan out from one representative vertex in their cyclic order. This gives disjoint edge interiors. The rim edges can be redrawn on the boundary of the disk, deleting their previous drawings. Connectivity of the groups and of the group adjacency graph follows from the planar subdivision; a generic interior path between any two groups crosses a sequence of edges.

Complete this drawing to a simple triangulation in the disk without adding vertices. First add as many noncrossing edges as possible inside the rim. There can be no cut vertex: at one, consecutive incident edges leading to different components after its removal have nonadjacent other endpoints, which could be joined in that sector. The exterior sector of a rim vertex does not obstruct this, since its two rim neighbors remain connected through the rest of the rim. Thus faces are simple polygons in the topological sense. If an interior face is not triangular, its existing nonboundary chords outside the face are noncrossing diagonals in the complementary disk on the sphere. Complete that auxiliary set combinatorially to a polygon triangulation and take an ear vertex, incident to no auxiliary diagonal. A fan from this vertex inside the face introduces no duplicate edge. This contradicts maximality. The ear fact follows, for example, from a leaf of the tree dual to any polygon triangulation. This argument also covers faces with edges on the rim.

Record the number of square corners in each wall interval by $c_i\ge0$ in cyclic order; $\sum_i c_i=4$. Every weak composition is allowed. If the initial tip is on the bottom and the traversal counterclockwise, group $i$ meets the consecutive walls
$$
 \sum_{j<i}c_j+u\pmod4,\qquad 0\le u\le c_i,
$$
where walls are bottom, right, top, left. A cyclic shift changes only the choice of the initial tip and a rotation needed to put it on the bottom. Reversal uses a reflection as well. Thus one can quotient simultaneously by the dihedral symmetries of the rim and by all permutations of the $h$ interior names. Body lists transport by the corresponding square isometries on normals. This does not postulate symmetry of the actual partition.

### 3.2 Generating the triangulations

[graphs.py](graphs.py) uses labels $0,\ldots,k-1$ on the rim and $k,\ldots,k+h-1$ in the disk. With no interior vertex, split the polygon at the third vertex of the triangle incident to its first-last edge and recurse on the two smaller polygons, allowing two-vertex empty pieces. For an additional interior vertex $v$, insert it into any triangular face of a previously generated triangulation, then close the list under the following operation: whenever $vab$ and $abc$ are two incident triangles and $vc$ is not yet an edge, replace the diagonal $ab$ by $vc$. This is a legal local flip in their topological quadrilateral, increasing the degree of $v$ by one.

To see completeness, take a desired triangulation and delete its last interior vertex. Its neighbors, in cyclic order, bound a simple polygonal hole: the graph is simple, adjacent neighbors span the intervening triangle and an interior vertex has at least three distinct neighbors. Triangulate this hole without duplicating any exterior edge by the same complementary-disk ear argument. This is a triangulation with one fewer interior vertex. Now insert the deleted vertex into any one of the hole triangles. Grow its star through the tree of the remaining hole triangles, flipping each shared boundary diagonal in turn. Across such a frontier diagonal the opposite vertex of the next triangle has not yet been reached: it is strictly on the other side of the diagonal in the hole polygon from the already grown region. Thus the flip is allowed, and after all hole triangles are reached this reconstructs the desired triangulation. This proves the recurrence without an assumption of a particular initial interior degree. All face lists are stored as sorted triples; taking their edge sets gives the supergraphs needed in (2).

The enumeration pairs **every** such graph with every corner word and every positive integer composition of 7 into $m$ parts, then canonically minimizes over the symmetries just described. Thus no assumption about where another component lies, or which groups absorb satellite area, is needed. The counts in §2.2 refer to the resulting orbits, with the triangulation column counting the distinct labeled edge sets before these pairings.

### 3.3 Exact polygon tests

The files named `cert-*.jsonl` are plain text. Each line stores the orbit key (corner word, sorted edges and multiplicities) and a list of bodies specified by integer points. The checker [check.py](check.py) regenerates and matches every key and forms each convex hull, scaled by $D=10^6$. It verifies (2) on every pair of hull vertices by integer squared distances; this suffices by convexity. It computes the four wall charges using the indicated corner word. Writing $R_i$ for twice the integer shoelace area of a hull before division by $D$, and $b_i/875$ for a tested group area, the contribution of that body to $D B$ before the wall charges is rounded down to
$$
 \left\lfloor\sqrt{2R_i b_i/875}\right\rfloor .
$$
Nominal numerators are $125p_i$, and a transfer at $d$ changes two entries by $+49,-49$. All $m^2$ directed tests include the zero transfer. There are 5,344 graph orbits and 206,121 directed tests. The smallest nominal bound for a nonexceptional seven-group orbit is $3.280855$, and the exceptional one has $3.273545$; the table deliberately rounds down further. Numerical optimization suggested polygons only. No optimization objective value, feasibility flag, convergence tolerance or floating-point comparison is used for the lower bound.

### 3.4 The exception is the stated wheel

The only exception has $m=7,h=1$, rim word $(0,1,1,0,1,1)$, and completed edges just the six rim edges and six spokes to the sole interior group. In particular the **actual** contact graph has no rim diagonal. The interface graph is connected with cycle rank one, so there is one cycle, with rooted trees leading to tips. Each cycle vertex after suppressing bends has exactly one outgoing tree. If a tree had a fork, a last fork farthest from the cycle would have two terminal tips. They are consecutive on the boundary: their path cuts off a sector free of the stem and all other branches. The stem separates the two different rim groups just before and after that sector, giving a diagonal, because there are six distinct rim groups. This is impossible. Thus all branches are unbranched, with one tip at each of six distinct cycle vertices. The two zeros in the word are the two no-corner intervals; they are separated by two one-corner intervals on either side, giving the two opposite double-tip walls. This proves part 2 of the theorem.

## 4. Several faces with the same label

We now prove the unrestricted lower bound. First assume the finite conventions of §1, but with arbitrary numbers of faces per label. Put $E=10^{-5}$ and suppose $e\le E$ and $L<3.18$. Write $a_i$ for the actual label areas, so $a-E\le a_i\le a+E$. For a face $F$ let $W(F)$ be the total wall length, $P(F)$ the relative perimeter and $J(F)=P(F)+W(F)/2$. Define
$$
 c=2\sqrt{5\pi/12+\sqrt3/4+1/4},\qquad
 w=2\sqrt{2\pi/3+\sqrt3/4}.
$$
The letter $c$ here is a scalar, not a corner word. We claim
$$
 2L+2=\sum_F J(F)\ \ge\
 w\sum_F\sqrt{|F|}-4(w-c)\sqrt{a+E}.
 \tag{7}
$$

For contacts on just one wall, place it at $x=0$ with the square in $x>0$. Use the unit disk centered at $(1/2,0)$ clipped to $x\ge0$ in (1). For contacts on just two adjacent walls use the disk centered at $(1/2,1/2)$ clipped to the positive quadrant. Their areas are respectively $w^2/4,c^2/4$ by circular segment integration. Wall supports vanish and the remaining support is at most one plus the center dotted with the normal. Its integral is at most $P+W/2$ by constant flux. Thus the bounds are $w\sqrt{|F|}$ and $c\sqrt{|F|}$ respectively. For no contacts the planar coefficient $2\sqrt\pi$ is larger than $w$.

A connected face meeting opposite walls, say left and right, meets every vertical slice in the open square, so its full planar perimeter is at least two by slicing. If almost no such slice is full up to null sets, relative perimeter is at least one. If a positive-measure set of them is full, then almost every horizontal slice meets the face too. In each direction the measure of full slices is at most $a+E$, so each integral of the absolute normal component along the relative boundary is at least $1-a-E$. The triangle inequality gives $P\ge\sqrt2(1-a-E)>1$. Hence in either case $J\ge1.5>w\sqrt{a+E}$.

There may be several disjoint connected faces meeting the same adjacent pair of walls. Within each choose a simple crosscut joining wall intervals on those two walls. Jordan separation orders the crosscuts from the corner outwards, with the same order on both walls. For consecutive inner and outer faces $G,F$, all of $G$ lies on the corner side of the cut in $F$ by connectivity. Let $U$ be the component of the complement of the relative closure of $F$ in the open quadrant that contains $G$. It lies in the bounded corner-side region, away from the other two walls; all its free boundary arcs border $F$. Filling $U$ removes those arcs and adds its wall traces. Therefore
$$
 \begin{aligned}
 J(F)&=J(F\cup U)+P(U)-W(U)/2\\
 &\ge c\sqrt{|F|}+(1-1/\sqrt2)\sqrt{\pi |G|}\\
 &\ge c\sqrt{|F|}+(w-c)\sqrt{|G|}.
 \end{aligned}
$$
Here $W(U)\le\sqrt2 P(U)$ follows by flux of $(1,1)$ and $P(U)\ge\sqrt{\pi|U|}$ by reflecting in both walls. The coefficient comparison is checked in the scalar script. Thus every preceding face in this order receives its upgrade to $w$ from its immediate successor. Only the outermost can miss it, at most one per adjacent wall pair, proving (7). No unique owner of a pair of walls was assumed.

### 4.1 Mass outside the largest faces

Keep a largest face of each label as its core. Let the other faces be satellites with total area $\delta=\sum_i\delta_i$, grouped by original label. For label $i$ the sum of square roots of face areas is at least
$$
 \sqrt{a_i}+h_i(\min(\delta_i,a_i/2)),\qquad
 h_i(y)=\sqrt{a_i-y}+\sqrt y-\sqrt{a_i}.
$$
For $\delta_i\le a_i/2$ combine the noncore pieces. Otherwise each face has area at most $a_i/2$, so $\sqrt u\ge u/\sqrt{a_i/2}$ for each piece. The functions $h_i$ are increasing and concave up to $a_i/2$. Put $d_0=d-E<(a-E)/2$. If $\delta\ge d_0$, the sum of the truncated arguments is at least $d_0$. Decrease them to total $d_0$ and apply the chords from 0 to $d_0$. Since $h_i(d_0)$ is increasing in $a_i$, (7) yields
$$
 2L+2\ge 7w\sqrt{a-E}-4(w-c)\sqrt{a+E}
       +w\big(\sqrt{a-E-d_0}+\sqrt{d_0}-\sqrt{a-E}\big)>8.36 .
 \tag{8}
$$
The final strict bound is rationally checked. This contradicts $L<3.18$. Hence $\delta<d-E$.

### 4.2 Repair and the price of its mass errors

For each satellite sharing edges with cores choose the adjacent core with which it shares the most total length and give it that label. The original label cannot be such a neighbor, so there are at most six choices. Thus at least one sixth of all core-satellite length disappears. Assign other satellites successively to already assigned neighbors; connectivity of face adjacency ensures this exhausts them. Each repaired label is connected to its core through shared edges. Delete all edges now separating identical labels. At trivalent vertices zero, two or three edges survive; any remaining degree-two vertices can be counted as bends. The new network has one face per label.

The original union of satellites has perimeter relative to the square exactly the core-satellite length. Since $\delta<d$ the square bound gives at least $\sqrt{\pi\delta}$. Thus, with $L'$ the repaired length,
$$
 L\ge L'+s(\delta),\qquad
 \tfrac12\sum_i|A'_i-a|\le\delta+e=:x\le d .
$$
The second statement is an **error bound**, not preservation of the seven masses. Changing labels on area $\delta$ changes the area vector by at most $\delta$ in half the $\ell^1$ norm. Formula (4) applies and $s(x)-s(\delta)\le s(e)\le s(E)<.001$. We obtain
$$
 L\ge3.181-.001=3.18,
$$
the desired contradiction. The gap between this result and the connected-chamber threshold is not removed by the repair: the latter threshold concerns nominal areas only. One would need, for instance, tighter control of satellites and of the cost of correcting the induced area errors up to the relevant higher lengths.

## 5. Passage to finite-perimeter partitions

For an arbitrary competitor with finite $L$, use [Braides, Conti and Garroni, Theorem 2.1 and Corollaries 2.4–2.5](https://arxiv.org/pdf/2105.14530) on the Lipschitz open square with a finite set of seven labels. This gives polyhedral approximations with convergence of the areas and of total interior interface length. The jump sets can be represented by finite straight networks by subdividing intersections and deleting noninterfaces.

For each network resolve nongeneric vertices in arbitrarily small disjoint neighborhoods. At an interior vertex, to reduce the number of incident rays, take two consecutive rays with surrounding sectors labeled $A,B,C$. When $A=C$ join the two rays to cut off the $B$ sector. When $A\ne C$ meet them at a trivalent vertex and replace the pair towards the center by one ray between $A$ and $C$. This is done in the sector in a thin annulus, preserving cyclic order at the next smaller circle. Repeat until at most three rays remain; two can simply be joined and three meet in a single junction. A single ray cannot occur with a cyclic list of distinct adjacent colors. At a wall or corner, take a small half-disk or quadrant and connect the incoming rays in order to distinct new tips on one open wall segment, by disjoint polygonal paths with the same ordered sector labels. This can be done by noncrossing chords in the convex neighborhood, matching points in reverse boundary order along the two arcs. In particular the corner itself is not an endpoint. For any fixed network these changes cost vanishing length and area as the radii shrink. They do not need to preserve the number of faces of a label.

If $e<E$ and $L<3.18$ originally, the finite approximations eventually have $e\le E$ and still $L<3.18$, contrary to §4. Thus no exact-volume gluing assumption is needed, and no connectedness is passed through the approximation. Infinite perimeter cannot improve the bound. This completes the unrestricted assertion.

## 6. Reproduction

All numerical proof checks use the Python standard library with integers and rational intervals. Run from this directory:

```bash
set -e -o pipefail
python3 -B upper.py | diff -u upper.txt -
python3 -B scalars.py | diff -u scalars.txt -
python3 -B check.py | diff -u check.txt -
```

