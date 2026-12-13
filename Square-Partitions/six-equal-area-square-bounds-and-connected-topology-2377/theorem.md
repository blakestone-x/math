# Six equal areas in a square: a graph-dependent isoperimetric bound

For six measurable subsets partitioning the open unit square $Q$ up to null sets, each of area $a=1/6$, count interfaces once by putting $L=\tfrac12\sum_i P(E_i;Q)$. Let $L_6$ be the infimum.

**Theorem (computer-assisted bounds).**

$$
\frac{57}{20}\le L_6 < \frac{147}{50}.
$$

For a finite network as specified below, if every label occupies a single face, $L\ge 2.89$. If additionally the interface graph is connected and exactly one face lies entirely off the walls, $L\ge 2.91$. Neither conditional statement is needed as an approximation hypothesis for the unrestricted bound.

The lower bound uses one auxiliary convex body for each face. Only bodies on opposite sides of an actual interface have to satisfy the pairwise constraint. This keeps the wall and contact information lost by averaging relative isoperimetric bounds over unions of a fixed number of cells. The upper bound uses an explicit rational polygonal partition. It is not a proof of optimality, uniqueness or stationarity.

## 1. Setting and inputs

[Cox and Flikkema (2010), Fig. 1, Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) exhibit a numerical six-cell square candidate, with a pentagonal interior cell. Their reported 16.999 counts the outside once, at unit area per cell, thus corresponds to $L\approx16.999/\sqrt6-4$. The table is rounded and not used for proof. We make no priority claim.

Work first with a finite embedded polygonal network relative to $Q$. Degree-two bends are allowed; all other interior vertices are trivalent. Tips on the boundary are distinct, of degree one and on open sides, with no other boundary contacts. Isolated closed polygonal curves are allowed. The faces are the connected open components in $Q$; each edge borders different labels. Multiple faces per label are allowed. Nothing is assumed about angles, curvature or minimizers. The same finite argument works for finite simple piecewise smooth rectifiable edges with these incidence conditions. All wall traces below are understood up to finitely many endpoints.

Write $r(u)=\sqrt{\pi u}$. [Brezis and Bruckstein](https://doi.org/10.5802/crmath.243) give the square relative perimeter bound $\min(1,r(u),r(1-u))$. The planar perimeter bound is $2r(u)$. We use the anisotropic version in the form
$$
\int_{\partial^* F}h_K(\nu_F)\,d\mathcal H^1\ \ge\ 2\sqrt{|K||F|},\qquad
h_K(v)=\max_{x\in K}x\cdot v. \tag{1}
$$
Here $F$ is extended by zero to the plane, $\nu_F$ is the outer unit normal, and $K$ is compact convex. See [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). A translation of $K$ contributes zero by the flux identity for a constant vector. Thus we can translate an interior point to the origin when applying (1). For a segment or point, translate any point to the origin and use nonnegativity.

## 2. Satellite control and repair

This section adapts [the five-label argument, §§1–3](https://github.com/blakestone-x/math/blob/f4c164de8ec51327ea0df2be2e212ed376883b88/Square-Partitions/five-equal-areas-global-minimum-1481/theorem.md). For a face $F$ write $W$ for its wall length, $P$ for its relative perimeter and $J=P+W/2$. Set
$$
 c=2\sqrt{5\pi/12+\sqrt3/4+1/4},\qquad
 w=2\sqrt{2\pi/3+\sqrt3/4}.
$$
We need the aggregate bound
$$
 2L+2=\sum_F J(F)\ \ge\ w\sum_F\sqrt{|F|}-4(w-c)\sqrt a. \tag{2}
$$

Here are the details of its topology dependence. With contacts on just one wall, place the face in the matching half-plane $x>0$; in (1) take the unit disk centered at $(1/2,0)$ clipped by $x\ge0$. With contacts on just two adjacent walls, use the quadrant and the disk centered at $(1/2,1/2)$ clipped to that quadrant. The two areas, by integrating circular caps, are $w^2/4,c^2/4$. In either placement the wall supports vanish; on the remaining boundary the support is at most one plus the center dotted with the normal. Its integral is at most $P+W/2$ by flux. Off the walls ordinary isoperimetry gives the stronger coefficient $2\sqrt\pi$.

A connected face touching opposite walls, say left and right, meets every vertical slice. Its full planar perimeter is at least 2 by slicing. If the set of vertical slices filled up to null sets has measure zero, the relative perimeter is at least 1. Otherwise almost every horizontal slice meets the face too. Full slices in either direction have measure at most $a$, so the two integrals of the absolute normal components on the relative boundary are both at least $1-a$, giving $P\ge\sqrt2(1-a)>1$. Thus $J\ge1.5>w\sqrt a$.

For each pair of adjacent walls, order faces meeting just that pair by choosing disjoint simple crosscuts within them between their wall intervals. Jordan separation gives the same order on both rays from the corner. For successive inner and outer faces $G,H$, all of $G$ is on the bounded side of the cut of $H$, by connectivity. In the open quadrant let $U$ be the bounded component of the complement of the relative closure of $H$ containing $G$. Its interior boundary arcs all border $H$. It meets no distant walls, since the crosscut and both endpoints stay away from them. Filling $U$ adds its wall traces and removes its free boundary. Thus
$$
 J(H)=J(H\cup U)+P(U)-W(U)/2
 \ge c\sqrt{|H|}+(1-1/\sqrt2)\sqrt{\pi|G|}
 \ge c\sqrt{|H|}+(w-c)\sqrt{|G|}.
$$
Indeed $W(U)\le\sqrt2 P(U)$ by flux of $(1,1)$, and reflection in both axes gives $P(U)\ge r(|U|)$. The innermost face pays its own $c$ bound. The upgrade in each subsequent bound is charged only to its immediate predecessor. Thus only the outermost in each of the four classes can miss its upgrade to $w$, proving (2). This does not assume a unique face touching any corner pair.

Keep a largest face of each label as its core. Let $\delta_i$ be the area outside that core in its label, $\delta=\sum\delta_i$, and $d=1/20$. For
$$
 h(x)=\sqrt{a-x}+\sqrt x-\sqrt a,\qquad 0\le x\le a/2,
$$
the root sum of label $i$ is at least $\sqrt a+h(\min(\delta_i,a/2))$. Combine all other faces when $\delta_i\le a/2$; otherwise every piece has area at most $a/2$ and $\sqrt u\ge u/\sqrt{a/2}$. Since $h$ is increasing and concave with $h(0)=0$, if $\delta\ge d$ we can decrease the truncated arguments to total $d$ and sum the chords from 0 to $d$. Equation (2) gives
$$
 2L+2\ge (4c+2w)\sqrt a+w h(d)>7.7.
$$
Consequently any strict improvement on $2.85$ has $\delta<d$.

**Repair lemma.** There is a connected-face partition of length $L'$ and six areas $A_i=a+\epsilon_i$ with
$$
 L\ge L'+s(\delta),\quad s(x)=r(x)/5,\qquad
 \sum\epsilon_i=0,\quad \sum(\epsilon_i)_+\le\delta. \tag{3}
$$
In fact each satellite sharing edges with cores is first assigned to a core sharing greatest total length with it. Its original label cannot be among those core neighbors, so there are at most five choices and at least one fifth of its core-edge length disappears. Assign other satellites successively to neighbors already assigned, which is possible since the face-adjacency graph is connected. Each repaired label is joined through edges to its core. Remove all edges between equal new labels. At a trivalent vertex zero, two or three edges survive, so the class is preserved. The original union of satellites has relative perimeter exactly the total core-satellite length, which is at least $r(\delta)$ by the square bound. This proves the saving, even with multiple satellites sharing edges. Total deficits are at most $\sum\delta_i$, since every core stays, and total surpluses equal total deficits. In general this step does **not** preserve equal areas. No minimizer hypothesis is used.

The same error bound in (3) holds on summing any disjoint groups that partition the labels. If their nominal areas are $a_i^0\ge a$, errors at any $x\in[0,d]$ lie in
$$
 \mathcal P_x=\{e:\sum e_i=0,\ \sum(e_i)_+\le x\}
 =\operatorname{conv}\{x(\mathbf e_i-\mathbf e_j): i,j\}. \tag{4}
$$
Here $\mathbf e_i$ are coordinate vectors; including $i=j$ includes zero. To see the equality, couple positive and negative error masses by nonnegative transfers, for instance by the product of the two mass lists divided by their common nonzero total. Normalize transfers by $x$ and put unused weight on zero. The zero cases are immediate. For $x>0$, each distinct-index vector is exposed by the functional $e_i-e_j$. No nonnegativity facet cuts this hull since all nominal areas exceed $d$. This is a relaxation: no assumption is made that every transfer can occur in an actual repair.

## 3. Component reduction

Put $p=r(a)$ and $q(x)=r(a-x)$. Work on the repaired six-face network at $x=\delta$, or on a network with one face per label at $x=0$, for which no repair is needed. A component is a connected component of the *interface graph*, excluding the walls. For component $C$ taken alone, let $f_C$ be the number of open faces it cuts out in $Q$. Each is a union of repaired chambers up to null sets, called a group. Every component has $f_C\ge2$ (a tree joins at least two wall tips, and a cycle encloses a region). Euler's formula with the square boundary adjoined gives
$$
 \sum_C(f_C-1)=5.
$$
Indeed a component of cycle rank $g$ and $b$ tips contributes $g+\max(b-1,0)$ to this sum, including an isolated loop with $g=1$. A component has at least $g$ groups off the walls by its bounded planar faces. If it meets the boundary then each wall interval between successive tips belongs to a different group: any two distinct intervals can be separated by a simple path in the component between appropriate tips. Thus in that case there are exactly $b$ wall groups and $g$ interior groups.

**Coarse cases.** If there are at least three components, two components with at least one cyclic, or one component with cycle rank at least two, then
$$
 2L'\ge8p-2(p-q(x)). \tag{5}
$$
To check this count, a group in a component with $f_C\ge3$ is given one unit of $p$, doubled if off the walls. Nonsingletons can pay this: they and their complements have area at least $2a-d>a$; use square or planar isoperimetry as appropriate. A singleton may lose $p-r(a-y)$ per unit for its deficit $y$. For $f_C=2$ with both groups on the wall, give two units in total, losing twice the singleton loss if one of the two is a singleton. If neither is, both have area at least $2a-d$. When $f_C=2$ with an off-wall group the perimeter sum is at least $4q(d)>3p$ by planar isoperimetry and equality of complementary relative perimeters. Count three units in this case, without loss.

Singleton groups in different components cannot represent the same chamber: a singleton has its entire nonempty relative boundary on that component, since a second component inside its group would split it further. Thus any chamber's deficit is charged at most twice. The sum of losses is at most $2(p-q(x))$ by convexity of $p-r(a-y)$ and (3). The base number of units is $\sum_C f_C=5+\#\{C\}$, with at least one extra for a cyclic component, and two extra in the single-component higher-rank case. This proves (5). Consequently $L\ge3p+q(x)+s(x)$. This concave function exceeds 2.85 at both endpoints $0,d$; at zero it exceeds 2.89.

**Remaining cases.** With two trees the face counts are $(2,5)$ or $(3,4)$. In each tree taken alone only one group contains the other tree; the other groups are singletons. Thus for $b$ faces one group has nominal mass $(7-b)/6$, the others $1/6$. A two-face tree has length at least $q(d)$, or $p$ without repair. With one component the remaining alternatives are a six-tip tree or a five-tip unicyclic graph, the latter with one interior group. In both alternatives all nominal areas are $1/6$.

## 4. Contact graphs and the convex-body bound

For one of these components taken alone, assign to each group $i$ a nonempty compact convex set $K_i$ in the plane. Let $G$ contain the pairs sharing arcs, and require
$$
 |u-v|\le1\quad(u\in K_i,\ v\in K_j,\ ij\in G). \tag{6}
$$
For each wall of outer normal $n$, let $z_n$ be the maximum of $h_{K_i}(n)$ over all groups meeting that wall. If the component has length $\ell$ and the groups have areas $A_i$, then
$$
 \ell\ge B(A)=2\sum_i\sqrt{|K_i| A_i}-\sum_n z_n. \tag{7}
$$
To prove it, sum (1). On an interface between $i$ and $j$, support contributions in opposite normals are bounded by 1 by (6). Each wall contributes at most $z_n$ since its length is 1. This proves (7) with any extra graph edges one wishes to impose. Individual supports and the wall charges may be negative. For convex hulls, (6) follows by checking all generating vertex pairs, by convexity of the norm.

**Exhaustion of incidences.** Number the $b$ wall groups in cyclic order. Their wall intervals contain nonnegative numbers $c_i$ of corners with $\sum c_i=4$. All weak compositions occur in the check, regardless of feasibility. Put the starting tip of interval zero on the bottom side by a rotation. Number sides bottom, right, top, left. Group $i$ has contacts on sides
$$
 \sum_{j<i}c_j+u\pmod4,\qquad 0\le u\le c_i,
$$
including the possibility of several tips on one wall. Thus every side contact for (7) is accounted for. A change of starting label or reversal is harmless by a square isometry, with the same permutation applied to masses and graph.

The simple adjacency graph can be drawn in a disk with those vertices on its boundary in the given cyclic order and the possible interior vertex inside. To see this, mark a point on the wall trace in each wall group, and mark an interior point in the remaining group if present. For each adjacent pair choose just one regular point of a common edge. Within each connected open group, run a noncrossing fan from its marked point to the selected points on its boundary. For an elementary construction, take disjoint short terminal stubs into the group, join their inner ends to an interior hub by paths in the group, and extract a tree from their finite polygonal union after subdivision. The stub lengths can be reduced near the endpoints so that they are leaves. In a thin disk neighborhood of the tree draw radial spokes to the distinct leaves and extend along those stubs. For a wall hub include its own terminal stub and draw the fan from that leaf of the disk. This works also for a multiply connected group because the tree neighborhood is a disk. Concatenating the two half-edges at each selected point gives the drawing. Parallel contacts need no further graph edges in (6).

Add the boundary polygon edges if missing. With no interior vertex the diagonals have no interlacing endpoints, and can be completed to a triangulation. Check all sets of $b-3$ noninterlacing diagonals. With a single interior vertex, the outer diagonals divide the disk into polygons, one containing the vertex. Add spokes from that vertex to all corners of its polygon and triangulate each other polygon. If there are $k$ diagonals after completion, there are $b-k$ spokes, by triangulation or Euler. Here $b=5$, so $k\in\{0,1,2\}$. The check includes every set of $k$ noninterlacing diagonals and every set of $5-k$ distinct spokes for which no diagonal has spokes to both open sides. This includes the completion of every actual adjacency graph, even where an edge of the original network contacts the same pair repeatedly. We never require the maximum graph itself to be physically realizable.

## 5. Exact certificates

[verify.py](verify.py) regenerates all profiles and graphs just described, including every choice of the large group when applicable. It quotients by the cyclic and reversing permutations of the boundary groups. It checks that each record of [polygons.json](polygons.json) has the specified corner word, graph and large-group index in the canonical list. Then it takes the convex hull of each supplied list of integer points divided by $D=10^6$. It checks (6) with squared integers and evaluates the support maxima on the four walls. For twice the unscaled shoelace area $R_i$ and mass $m_i/60$, the lower bound on the $i$th summand of $D B$ before wall charges is
$$
 \left\lfloor\sqrt{2 R_i m_i/60}\right\rfloor.
$$
All roots are rounded down by integer square root. The denominators 60 cover both nominal masses and transfers of $d=3/60$. Segment and point hulls are allowed.

| Component | Corner words | Completed graphs | Raw cases incl. large group | Symmetry classes | $B$ nominal, at least | $B$ at all transfers of $d$, at least |
|:--|--:|--:|--:|--:|--:|--:|
| 3-tip tree | 15 | 1 | 45 | 9 | 1.21 | 1.21 |
| 4-tip tree | 35 | 2 | 280 | 44 | 1.74 | 1.74 |
| 5-tip tree | 70 | 5 | 1750 | 178 | 2.27 | 2.27 |
| 6-tip tree | 126 | 14 | 1764 | 164 | 2.89 | 2.775 |
| 5 tips, one interior group | 70 | 21 | 1470 | 156 | 2.91 | 2.775 |

The first three rows hold throughout the mass polytope (4) by concavity of $B$. Thus with two trees their lengths sum to at least $1.21+1.74$ or $2.27+q(d)$, both exceeding 2.85; in the unperturbed case $2.27+p>2.89$ too. In either last row, for fixed $i,j$ use concavity of
$$
 x\longmapsto B(A^0+x(\mathbf e_i-\mathbf e_j))+s(x).
$$
It exceeds 2.85 at zero and also at $d$ since $2.775+s(d)>2.85$. Thus it does so throughout the interval. At a given $x$, (4) and concavity in the error vector give the same conclusion for every admissible error at that $x$. Equations (3) and (7) finish the finite proof, including the two stronger nominal claims. In particular the price of assignment to cores has been accounted for simultaneously with its length saving.

**Passage to arbitrary partitions.** A strict improvement by finite-perimeter labels would give a strict improvement by finite polygonal networks with exact areas, by the [finite-label density and area repair argument](https://github.com/blakestone-x/math/blob/f4c164de8ec51327ea0df2be2e212ed376883b88/Square-Partitions/four-equal-areas-minimum-perimeter-1453/density.md), with six positive targets $1/6$ in place of four quarters. The input is [Braides, Conti and Garroni, Theorem 2.1 and Corollaries 2.4–2.5](https://arxiv.org/abs/2105.14530). Specifically, take strict polyhedral approximants, restore volumes by small donor-to-recipient squares, then resolve nongeneric junctions, corner hits and coincident wall tips in disjoint small disks. Reserve clean straight segments for a spanning tree of the adjacency graph of labels. Small signed triangular bumps on these segments restore the volumes after the resolution, with vanishing extra length. Only finitely many transfers and tree edges are needed for each approximant; the resolution radii may be taken arbitrarily small after reserving the segments. No connectedness information is transferred through density. Infinite perimeter cannot improve the bound.

## 6. A rational competitor

In the lower half of the square let
$$
 A=(u,1/2),\quad B=(414,227)/1000,\quad C=(620,341)/1000,\quad H=(614,500)/1000,
 \quad V=(v,0),\quad R=(1,w_0)
$$
where
$$
 u=3702259/22296300,\quad v=5866087/14528000,\quad w_0=9439298/37119375.
$$
Join $(0,1/2)$ to $A$ by a segment. For $(U,V')$ in the ordered list $AB,BC,CH,CR,BV$, use the broken line with vertices
$$
 (1-t)U+tV'+4t(1-t)z/1000,\qquad t=0,1/32,\ldots,1,
$$
where the respective $z$ vectors are $(-15,-13),(2,-4),(-1,0),(-5,-22),(-3,0)$. Reflect about the midline, counting the first segment only once. Do not add any other midline segments.

[upper.py](upper.py) verifies the three endpoint parameters, shoelaces and strict coordinate separations by rational arithmetic. In particular $AB$ increases in horizontal coordinate and decreases in height, $BC$ increases in both, $CH$ increases in height and stays right of $B$ and no farther right than $C$, $CR$ increases horizontally with all following heights between those of $B$ and $C$, and $BV$ decreases in height. This excludes crossings or extra wall contacts. The bottom-left and bottom-right chambers each have area $1/6$; the two remaining lower portions each have area $1/12$ and join their reflections. Adding segment lengths with outward rounding gives
$$
 L < 40969231951101781/13935187500000000 < 2.94.
$$

## 7. Reproduction and limitations

Run in this directory with Python 3.10+ and assertions enabled. The checker uses only the standard library. The certificate search used numerical convex optimization to suggest polygons; neither a solver status nor a floating-point comparison is a proof input.

```sh
python3 verify.py > actual.txt && diff -u replay.txt actual.txt
python3 scalars.py
python3 upper.py
```

The graph search covers 5,309 raw cases and 551 symmetry classes. [Replay](replay.txt) checks 3,013 bodies, 16,755 transfer tests and 186,545 vertex pairs. [scalars.py](scalars.py) checks the scalar inequalities using elementary rational bounds on $\pi$ and integer roots.

The pure weighted charge (2) without the graph argument gives only $L\ge(2c+w)/\sqrt6-1\approx2.60284$. Averaging the ordinary square isoperimetric profile over equal-cardinality unions gives no more than $3\sqrt{\pi/6}$. The stronger result still leaves a gap. No sharp value, uniqueness theorem, gap to a second best configuration or proof of the numerical candidate is asserted.

