# Eight connected faces in a square: a mass-tolerant three-incidence gate

In the open unit square take a finite planar interface network as follows. After suppressing degree-two bends its interior vertices are trivalent. Edges, subdivided by harmless degree-two marks if necessary, are simple regular piecewise $C^1$ rectifiable arcs of positive length, without unintended contacts. Isolated simple closed curves are allowed. The only wall contacts are distinct degree-one tips on **open** sides. Faces are the connected open complementary regions. There are exactly eight faces, one per label, with different labels across each edge. The interface graph itself may be disconnected.

Count relative interface length $L$ once, without the walls, and write
$$
 e=\tfrac12\sum_{i=1}^8\big||F_i|-1/8\big|.
$$

**Theorem (computer-assisted).** If $e\le .042$ then
$$
 L+6e\ge3.581574 .
$$
If in addition $L+6e<3.598109$, then the interface graph is connected and has, up to square symmetries and relabeling, one of the following three incidences.

1. **Cox tree.** There are two tips per wall. The two nearest tips at each corner connect to a common vertex. The two resulting right corner vertices connect to one middle vertex and the two left ones to another; these two middle vertices are joined.
2. **One fork.** There are two tips each on bottom, right and top, one on left. The pair of tips nearest the bottom-right corner meets at a fork with one stem to a six-edge cycle. The other five tips join the other five cycle vertices singly, in cyclic order.
3. **Two forks.** The same wall counts, with a fork for each of the two right corners and a stem from each fork to a five-edge cycle. The three remaining tips join the three remaining cycle vertices singly, again in cyclic order.

No curvature, junction-angle, convexity or symmetry condition is used beyond the stated graph hypotheses. The theorem does **not** apply to a label occupying several faces. Empty or coinciding edges, multiple branches at a wall point, and tips at square corners are not among the hypotheses.

At exact masses the theorem applies at the **inclusive** lower cutoff $L\le3.598$. If one also imposes pressure balance, the independent [forked-wheel exclusions](../eight-equal-area-square-forked-wheel-exclusions-2458/theorem.md) then leave just the first incidence and the independent [Cox-tree uniqueness calculation](../eight-equal-area-square-cox-tree-uniqueness-2443/theorem.md) applies. These implications need the other proofs; this topology gate alone does not prove equilibrium, or that its hypotheses hold for an unrestricted optimizer. The numerical tree is credited to [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf).

## 1. Component bookkeeping

Take each connected component of the interface graph in isolation, **without** adding the square perimeter. Call the regions it separates in the open square its groups. Each is a union, up to null sets, of one or more original faces. For a component let $m$ count groups, $h$ the groups without a wall interval, $k=m-h$ the wall groups. Let $t$ be the number of components, $H$ the sum of $h$ over them. Then
$$
 m\ge2,\qquad\sum(m-1)=7,\qquad\sum(m+h)=7+t+H. \tag{1}
$$

Here are details that allow repeated contacts and components nested inside one another. For a connected component with cycle rank $g$ and $b$ tips, adding the square boundary gives $g+\max(b-1,0)$ extra regions beyond one, by Euler's formula. These increments add over the components: adjoining one with $b>0$ to the boundary increases the edge-minus-vertex count by $g+b-1$ without changing the number of graph components, while a wall-free one increases it by $g-1$ and adds one graph component. Mark an isolated circle by a degree-two vertex if needed. A tree has at least two tips and every other component has a cycle.

Every interface edge separates different groups even in isolation. In the original full graph with the square boundary adjoined it has different faces on its sides, hence lies on a cycle. On a return path avoiding the edge, excursions through other components can be replaced by paths along the square boundary between their wall attachments. This proves the edge is not a bridge even after the other components are deleted. In particular a single tip is impossible. For $b\ge2$, the $b$ open intervals between successive tips belong to distinct groups. Any two intervals can be separated by a simple path in the component between two tips, one chosen in each of the two intervening parts of the boundary circle. Its interior is off the wall, so it is a crosscut. Thus $k=b$ if $b>0$, otherwise $k=1$; in either case $h=g$. These arguments prove (1).

## 2. Direct estimates and graph-dependent bounds

Write $a=1/8$, $d=.042$, $p=\sqrt{\pi a}>.6266$, $q(x)=\sqrt{\pi(a-x)}$ with $q(d)>.510$. Throughout $x=e\in[0,d]$. The relative perimeter of a group of area $A$ is at least
$$
 \min(1,\sqrt{\pi A},\sqrt{\pi(1-A)})
$$
by [Brezis and Bruckstein](https://doi.org/10.5802/crmath.243). An off-wall group pays at least $2\sqrt{\pi A}$ by plane isoperimetry. Each group and its complement contain at least one original face, hence have area at least $a-x$.

### Many components or off-wall regions

If $t+H\ge5$, assign one unit of $p$ to each group and an extra unit to each off-wall group, in the sum $2L$ of group relative perimeters. A union of at least two faces has area at least $2a-x>a$. Hence a loss is possible only from a singleton face in deficit, or for the relative bound when its complement is such a singleton. In the latter case $m=2$. A singleton group of a given face occurs in at most one component: the whole nonempty relative boundary of that face, up to length zero, lies on that component as nothing subdivides the group. Thus a deficit $v$ can cost at most three copies of $p-q(v)$, counting a doubled group and possibly its complement. The function $p-q(v)$ is increasing and convex, zero at zero, so its sum over deficits is at most $p-q(x)$. By (1),
$$
 2L\ge12p-3(p-q(x))=9p+3q(x).
$$
The desired exclusion $L+6x>3.598109$ follows by checking $x=0,d$ and concavity. We can henceforth take $t+H\le4$.

### One body per group

On a component, prescribe a convex polygon $K_i$ for each group, possibly a point or segment. Write $D=10^6$. Call a pair compatible if every cross-distance between vertices of its two bodies is at most $D$. The same is then true of the whole bodies by convexity. If every contacting pair is compatible, its length $\ell$ obeys
$$
 D\ell\ \ge\ 2\sum_i\sqrt{A_i |K_i|}-\sum_n Z_n,\qquad
 Z_n=\max_{i\text{ incident to wall }n}h_{K_i}(n), \tag{2}
$$
where $h$ denotes support and $n$ runs through the four unit wall normals. In fact apply the planar anisotropic isoperimetric inequality to each group extended by zero outside the square; see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation preserves the full support integral by constant flux. For degenerate bodies translate to contain zero for the trivial bound. The two opposite supports along each interface sum to at most $D$, even for multiple arcs of the same contacting pair, and each unit wall costs at most $Z_n$ regardless of its sign. Summing gives (2).

### A simultaneous lower endpoint for all multiplicities

The following observation avoids enumerating where the other components subdivide a group. Sort group areas increasingly. The sum of the $j$ smallest is at least $ja-x$ for $j<m$, since these groups together contain at least $j$ original faces and the total deficit is $x$. The least permitted prefix sums are attained simultaneously by the sorted list
$$
 u(x)=(a-x,\ \underbrace{a,\ldots,a}_{m-2},\ (9-m)a+x).
$$
This is a relaxed list, not necessarily realized by the network. The sums of the first $j$ **square roots** obey the same comparison to those of $u$. Indeed for every $s\ge0$ and sorted vector $A$,
$$
 \sum_{i=1}^j\min(A_i,s)=\min_{0\le r\le j}
 \left(\sum_{i=1}^r A_i+(j-r)s\right).
$$
All prefix inequalities including the total hold on the right. Now integrate using $\sqrt v=\frac14\int_0^\infty \min(v,s)s^{-3/2}\,ds$.

The dot product of the area square roots and body square roots is minimized over permutations by pairing the increasing areas with decreasing body sizes, by the two-entry swap inequality. A decreasing nonnegative weight vector is a nonnegative combination of prefix indicators. Therefore after sorting **only in the numerical sum**, not changing the assignment of bodies in any adjacency or wall test, we may replace the increasing areas in (2) by $u(x)$. The right side is concave in $x$ for the fixed body list. A single list giving the stated two endpoint bounds proves their linear interpolation for the full error range.

## 3. Coverage of the disk graphs

When $t+H\le4$, a single component has $m=8$ and $h\le3$. With $t\ge2$ one has $m\le7$ and $h\le2$. For $m=2$ use $\ell\ge q(x)$. If $m=3$ and $h\ge1$, an off-wall group has its whole perimeter on the component, giving $\ell\ge2q(x)$. For $(m,h)=(4,2)$ the four group perimeters give $\ell\ge3q(x)$. Every other case has $k\ge3$.

Index the $k$ wall groups in cyclic order, then the interior groups. The **rim** consists of all consecutive pairs modulo $k$ and is present in the actual contact graph: the two groups on either side of a tip share a positive-length initial edge. Record the number of corners on each wall interval by a word $c$ with nonnegative entries summing to four. Put the starting wall at the bottom. Group $i$ meets walls numbered
$$
 \sum_{j<i} c_j+v\pmod4,\qquad 0\le v\le c_i,
$$
in the order bottom, right, top, left. Every such word is allowed in the enumeration. The initial tip can be changed, then its wall put at the bottom by a square rotation. Reversal is implemented by reflection. Thus use the least shift of the word or its reverse. For that word use the permutations $i\mapsto r\pm i\pmod k$ preserving the word, together with all permutations of interior names. All normal and compatibility tests transport under the corresponding square symmetry; these operations impose no symmetry on the physical network.

For most rows a body list compatible with the **complete graph** works for each word, so no planarity reduction is necessary. The remaining four rows are
$$
 (m,h)=(7,0),(8,0),(8,1),(8,2).
$$
Here we use simple disk triangulations as **supergraphs**. For completeness, the following is the precise generation argument, also used for related graph counts in [the seven-face comparison, §3](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md).

* Draw one edge per contacting pair, not per arc. At one interior crossing point on a contact for each pair make short transverse stubs. Inside each connected group join its stubs by a tree, also joining a wall point for a wall group. One may take polygonal paths, subdivide crossings inside the group and trim to a tree. A small thickening gives a disk, or a half-disk against the wall, in which the stubs can fan out from one representative point in cyclic order. This gives a simple disk drawing. Redraw the rim on the boundary, deleting previous drawings of its edges. Adjacency is connected by paths crossing edges away from vertices.
* Complete the simple drawing without new vertices. A maximal such graph cannot have a cut vertex: at that vertex consecutive edges leading to different components after deletion have nonadjacent other endpoints that could be joined in their sector. The outside sector of a rim vertex is not needed, as its two rim neighbors remain connected along the rest of the rim. Thus each face has a simple polygonal boundary in the topological sense. In the complement on the sphere of a nontriangular inner face, existing nonboundary chords between its vertices form a noncrossing set. Complete these chords combinatorially in the complementary polygon and choose an ear vertex, which has no such chord incident to it. A fan inside the original face from this vertex introduces no duplicate, contradicting maximality. The ear exists by taking a leaf of the tree dual to a polygon triangulation.
* Generate polygons without interior vertices by splitting at the triangle incident to the first-last side, recursively triangulating the two remaining intervals. For each extra interior vertex $v$, insert it in each old triangle and close under flips of $vab,abc$ to $vac,vbc$ whenever $vc$ is absent. To see completeness, delete $v$ in the desired triangulation. Its cyclic neighbors bound a simple polygonal hole, which can be triangulated without duplicating exterior chords by the ear argument. Insert $v$ in one of the hole triangles. Grow its star through the dual tree of the hole triangulation, flipping across frontier diagonals. The third vertex on the far side has not yet been reached, since that diagonal separates the polygon. Each flip is therefore legal and this recovers the desired drawing. The code records sorted triangular faces and then their edge sets.

The [checker](verify.py) generates the following counts before and after the simultaneous word and graph quotients. For each representative it tests edge inclusion in some compatible graph from the body lists, allowing the stated word stabilizer.

| $m,h$ | labeled triangulation edge sets | joint types | exceptional completions | single nonrim omissions tested |
|:--|--:|--:|--:|--:|
| 7,0 | 42 | 640 | 0 | 0 |
| 8,0 | 132 | 2,785 | 1 | 5 |
| 8,1 | 330 | 4,990 | 2 | 14 |
| 8,2 | 1,008 | 5,418 | 0 | 0 |

The three exceptions are given by these representatives, where $ij$ is an unordered edge, and the listed edges are **in addition to the entire rim**:

| case | word | added edges |
|:--|:--|:--|
| tree | 01010101 | 02,04,06,24,46 |
| one fork | 0101011 | 02,07,27,37,47,57,67 |
| two forks | 0101011 | 02,24,07,27,47,57,67 |

An actual graph completed to an exception need not have all the added edges. This is why the checker also deletes **each** nonrim edge from each exception and requires a nonexceptional certificate for the rest. Every proper subgraph containing the rim is included in at least one such test. Missing rim edges cannot occur by the tip argument. Only the full three actual simple graphs remain exceptional.

## 4. Endpoint comparisons

The following are lower bounds on $\ell$ at the two endpoints, to be linearly interpolated as in §2. For $m=8$ this first table concerns the nonexceptional graphs, including the tested proper subgraphs.

| $m$ | $0$ | $.042$ |
|--:|--:|--:|
|2|.6266|.510|
|3|1.140|1.020|
|4|1.560|1.485|
|5|2.040|1.970|
|6|2.470|2.397|
|7|2.973|2.846|
|8|3.598109|3.448|

The direct bounds of §3 cover the indicated small cases by concavity of $q$. In all other cases the integer point lists are checked in (2) at **both** endpoints. Their convex hulls have twice-areas $R_i$ by shoelace, sorted decreasingly in the numerical sum. With $b_i=1000u_i(x)$, the integer score
$$
 \sum_i\left\lfloor\sqrt{2R_i b_i/1000}\right\rfloor-\sum_n Z_n
$$
is a lower bound for the corresponding endpoint expression in units of $1/D$. All pair tests use squared integer distances, all wall maxima use $-y,x,y,-x$, and all radicals are rounded down by integer square root. The checker recomputes coverage, not a claimed mapping from shapes to lists.

If $t\ge2$ and $t+H\le4$, sort the group counts $m_j\ge2$ with $\sum m_j=7+t$. The minima over these finite lists of the sums of the table entries are:

| $t$ | patterns | at 0 | at .042 |
|--:|--:|--:|--:|
|2|3|3.599600|3.356000|
|3|4|3.723200|3.417000|
|4|3|3.919800|3.500000|

Add $6x$ **once**, not per component. The endpoint increment at $.042$ is $.252$. Thus in every disconnected case $L+6x>3.598109$ throughout by interpolation. For the single nonexceptional component the same argument gives $L+6x\ge3.598109$. Finally the [three exceptional lists](exceptions.json) give:

| case | at 0 | at .042 |
|:--|--:|--:|
| tree | 3.581574 | 3.532366 |
| one fork | 3.592011 | 3.522516 |
| two forks | 3.589991 | 3.534111 |

These are support bounds, not measured lengths or claimed optima. Again adding $6x$ at the two endpoints proves the general lower bound of the theorem.

## 5. From simple contacts to the actual incidence

It remains to identify the actual networks represented by the full exceptional graphs. They have a single component, $k$ tips and cycle rank $h=8-k$. If $j$ is the number of interior triple vertices after suppressing bends, then $j+k=14$ by Euler's formula and the degree sum. There are $(3j+k)/2$ interface edges: thirteen in the tree, fourteen in either cyclic case. These equal the respective counts of **distinct** contacting pairs in the exceptional graphs. Along each edge the two incident faces are fixed. Consequently there can be no repeated contacting pair across different edges, including in the cyclic cases.

For the alternating word with eight tips the interface is a tree. Each odd face, at a corner, has only its two rim contacts. Its boundary path between the corresponding tips consists precisely of their two arms, so they meet at a common vertex. The four resulting vertices are distinct since degrees are three. Each has one additional link, not directly to another of the four, as that would already be an isolated subtree with all degrees used. The remaining two vertices are joined to each other and receive two links each. Their separating edge $04$ cuts between the two groups of four tips, $T_1,\ldots,T_4$ on the right and the rest on the left. This is the Cox incidence.

In the cyclic cases a connected graph of cycle rank one has a single cycle, with trees leaving it. Every such branch outside the cycle must lead to a wall tip, since a finite tree has leaves and there are no interior leaves. None can lie inside the Jordan cycle. Thus its inside is the sole off-wall face 7 and the number of cycle vertices is the degree of 7 in the actual simple contact graph: six or five respectively. More explicitly, the center has at least five different edge contacts, ruling out a one-edge or two-edge cycle. The other side of the cycle is an annulus subdivided by the trees. Each wall interval bounds the region between the adjacent routes from its tips to the cycle, or between the two routes to their common branch point if they belong to the same tree. This follows by cutting along the routes: any additional branch on the side of that interval would have to end at a further tip there. In particular the branches retain cyclic order.

Face 1 in the first case, and faces 1 and 3 in the second, have only their two rim contacts. Their tip arms therefore meet directly at a fork: their two-edge path is their entire nonwall boundary. These forks cannot lie on the cycle, where a vertex already uses two edges. They are distinct and exhaust the $7-6=1$ or $7-5=2$ interior vertices off the cycle. Each has exactly one stem left to the cycle; in the two-fork case a direct link between them would disconnect them from the cycle. All other tips have direct arms. This proves the stated incidences without assuming any geometry of a completed edge that did not actually exist.

## Reproduction and dependencies

From this directory in Bash with Python 3 and assertions enabled:

~~~
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

The new point lists are the plain-text files named **groups-xx.json**, in entries $[c,(K_0,\ldots,K_{m-1})]$, and **exceptions.json** in the three displayed orders. The checker also reads the seven **polygons-0.json** through **polygons-6.json** from the sibling [2447 tree packet](../eight-equal-area-square-all-tree-topology-2447/theorem.md), checking each against the [manifest](2447.sha256) whose SHA-256 is **af0e1e696a61e4844d5eb4a55c52fc0a7de3e8ae5f26628ce7faa6ad45e5edee**. No program or theorem from 2447 is imported. The same point lists are rechecked here, including their new error-endpoint tests. The [replay](verify.txt) gives counts and exact minima for all rows. Numerical searches proposed point lists only.

For the separate pressure-balanced implication in the introduction, the manifests of 2458 and 2443 have respective digests **13a16b98ce3a25bdf7fa96b3513375109a89190acf4258e2300e9f8666e8b03d** and **f47934f1d29ad2409ef776dce71afddc307573f5d04ecfae2e0ee7201adc5c99**. Neither is required to replay or prove the topology theorem.
