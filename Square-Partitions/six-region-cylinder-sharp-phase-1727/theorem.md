# Six prescribed regions on a free-wall cylinder: the sharp strip transition

## 1. The theorem

Let $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ be a flat cylinder with two free walls. For a measurable partition into six labeled sets $E_i$ of prescribed positive areas $A_i$, $\sum A_i=H$, count the interior interfaces once:
$$
L=\tfrac12\sum_{i=1}^6 P(E_i;C_H).
$$
The sets need not be connected. Put $\alpha=\sqrt3/2$ and $a_*=1/\sqrt3$.

**Theorem.** If each $A_i\ge .574$, the minimum is
$$
m(H)=\min\{6,\ 3+\alpha H\}. \tag{1}
$$
For $H>6a_*$ the only minimizers are transverse strips. For $H<6a_*$ the only minimizers are straight alternating staircases. At $H=6a_*$ both families, and no others, minimize. The classifications are modulo null sets.

Strips are successive full-width intervals of the periodic coordinate of lengths $A_i$ in any cyclic order. For staircases, prescribe an alternating sequence of six walls, an arbitrary cyclic assignment of the six labels to the six opposite-wall cells and an initial height. Each choice gives exactly one such staircase by (9) below. Both families allow arbitrary common translation around the cylinder.

In particular **$a_*$ is sharp** as an area floor guaranteeing strip optimality for all six-label data. Taking any six equal areas slightly below $a_*$ violates strip optimality. At six equal critical areas all the staircase legs have length $1/3$. No assertion for an arbitrary larger number of labels is made. For wall separation $w$, divide lengths by $w$ and areas by $w^2$ before applying the theorem.

**Method.** We allow disconnected initial labels and backtracking paths. A small-component repair and [width-dependent projection tests](charges.md) reduce all competitors to strips, capped blocks or a single periodic cycle. We exclude a balanced capped block by the end estimate of [1722](../five-region-cylinder-strip-bounds-1722/caps.md). To distinguish the two possible cycle behaviors we use a strict four-marked-point estimate together with Hales's inequality for individual closed plane curves, not a rigidity assertion for all torus partitions.

## 2. Reduction with a budget for lost area

First take finite polygonal partitions of the exact areas, with distinct single tips on the walls, trivalent junctions apart from bends and no equal-label interfaces. For density see §6. A face is a connected open chamber. Wall contact means incidence to a positive-length wall interval. A **span** meets both walls. A face **winds** if it contains a simple essential loop. When forming a group of faces by edge adjacency, we suppress seams inside the group for its topology and boundary, but still count them in the partition length. Write
$$
a=.574,\qquad b=.479,\qquad d_0=a-b=.095,\qquad A_i\ge a,\qquad L\le6.001.
$$
Larger lengths need no lower bound. All scalar margins used below are checked in [check.py](check.py).

Write $p(v)=\sqrt{2\pi v}$. A nonwinding face or group of area $v$ meeting at most one wall has relative perimeter $P\ge p(v)$, improved to $2\sqrt{\pi v}$ if it meets no wall. Indeed it lifts injectively to a bounded copy in the plane: a closed walk of nonzero winding would contain an essential simple loop by resolving crossings, and a finite polygonal subdivision suffices to bound the lift. Use planar isoperimetry with reflection in the contacted wall if needed. A nonwinding span has $P\ge2$ by projection: every generic fiber $x=\mathrm{constant}$ meets it but is not wholly in it.

For a winding face with complementary area $V$,
$$
P\ge\min\{H,p(V)\}. \tag{2}
$$
Merge complementary faces across all shared edges. Each resulting group meets at most one wall by separation. If any group winds, it and the original face occur on every transverse row, so $P\ge H$. Otherwise add their one-wall estimates. Distinct complementary groups have no common edge.

**Excluding winding, twice.** Apply this argument initially and after repair. At either stage let $\delta_i$ be the positive part of the loss of label area from its prescribed value, and $\delta=\sum_i\delta_i$. Initially $\delta=0$. We shall have
$$
\delta\le d_0,\qquad 2L_{\rm stage}\le12.002-3.24\delta.
$$
Thus all labels have area at least $b$. By (2) each winding face has $P\ge6a$, since $V\ge5b$. Each label has perimeter at least $p(b)$, also for labels containing spans. Two winding faces would give $2L_{\rm stage}\ge2(6a)+4p(b)>12.002$, using four labels outside their label set.

For exactly one winding face use the local charge of [1708, §2](../four-region-cylinder-sharp-phase-1708/theorem.md). Charge $4/5$ of the perimeter of the winding face and of each no-wall face. No other face spans, and two nonwinding faces at opposite walls cannot be adjacent since that would give a crossing avoiding the essential loop. For a remaining face use inward distance $u$ from its wall, width $B$ in this coordinate, and outward normal components $\nu_u,\nu_y$. Charge on the relative boundary per unit length
$$
q\nu_u+D(q)|\nu_y|,\qquad q=6u/(5B),
$$
where $D$ is linear between $(0,1),(.6,.90),(.9,.78),(1.1,.47),(1.2,0)$. One has $0\le D\le1$, $q^2+D^2\le(6/5)^2$ and $q^2+(D+1)^2\le4$ by convexity and the node tests. The first norm bound fits against an isotropic $4/5$ charge. The second fits against a same-wall charge, since for $q\ge q'$ one has $(q-q')^2+(D+D')^2\le q^2+(D+1)^2$; it also fits against $|\nu_y|$ on a span when used later. Thus charges on an edge sum to at most twice its length.

Divergence with zero omitted-wall flux, and at least two boundary hits on almost every occupied $x$-fiber, give for a nonwinding one-wall face of area $v$ the award
$$
\frac{6v}{5B}+\frac{5B}{3}\int_0^{6/5}D(q)\,dq
\ \ge\ \sqrt{8(.9705)v}\ \ge\ 2.78\sqrt v .
$$
Horizontal fields descend to the cylinder. The same final bound holds for an isotropically charged no-wall face by planar isoperimetry. Summing square roots, each label other than the winding label earns at least $2.78\sqrt a-2.1\delta_i$ using the derivative on $[b,a]$. Hence $2L_{\rm stage}\ge(4/5)(6a)+5(2.78)\sqrt a-2.1\delta>12.002-2.1\delta$, a contradiction.

**Small faces.** Initially every label has perimeter at least $p(a)$, and two spans in one label are impossible since $4+5p(a)>12.002$. Preserve one face of each label: its span if present, otherwise its largest. Let $d_i$ be the remaining area of that label. Then
$$
\sum_i d_i<d_0 . \tag{3}
$$
Indeed an unspanned label with largest face smaller than $d_0$ costs at least $\sqrt{2\pi}\,a/\sqrt{d_0}>4$. For any $d_i\ge d_0$ the preserved and remaining masses together give at least $p(b)+p(d_0)$: for an unspanned label both masses are at least $d_0$ with total at least $a$, so use concavity, and for a span use $2>p(b)$. But
$$
5p(a)+p(b)+p(d_0)>12.002 .
$$
Thus all $d_i<d_0$. Each label now costs at least $p(a-d_i)+p(d_i)$. If their surplus totaled at least $d_0$, decrease the surpluses to that total and minimize these increasing concave bounds on the resulting simplex at an extreme point, giving the same contradiction.

**Repair.** Recolor any face containing no preserved representative to the neighboring label of greatest total contact and merge across the removed edges. At least a fifth of its relative perimeter disappears. Representatives stay unchanged, and the number of faces falls. A recolored face lies inside the original surplus and has area $v<d_0$, so even if it becomes winding or spanning its perimeter is at least $p(v)$ by (2) or projection. Continue until we have six connected faces, with areas $A'_i$ and length $L'$. Let $R$ be the sum of recolored areas with repetitions and $\sigma=L-L'$. Then
$$
\delta=\sum_i(A_i-A'_i)_+\le\sum_i d_i<d_0,\quad
R\ge\delta,\quad
\sigma\ge\sqrt{2\pi R}/5\ge1.62\delta,\qquad
\sum_i|E_i\triangle E'_i|\le25\sigma^2/\pi. \tag{4}
$$
This proves the budget for the second winding exclusion. No repaired face can miss both walls: otherwise $2L'\ge2\sqrt{\pi a}+5p(a)-3\delta>12.002-3\delta$. Here each comparison uses mass $a-\delta_i$, also as a lower bound for the remaining spans, and the square-root derivatives on $[b,a]$ are below three.

**Width floor.** Every repaired one-wall face satisfies
$$
B\ge\frac b{12.002-5p(a)}>.19 . \tag{5}
$$
Indeed each other face costs $p(a)-2\delta_j$ or more since $p'(b)<2$. By (4) this leaves perimeter at most $12.002-5p(a)$. The given face has projected $y$-measure at least $A'_i/B$, and almost every occupied row has an interior boundary point since the face does not meet the opposite wall. This proves (5).

## 3. Complete count of repaired wall types

Let $s$ count spans. Each other repaired face meets exactly one wall. In [the profile ledger](charges.md), every row used on $k$ faces gives at least
$$
2k+.01-3.2\sum_{\rm row}\delta_i
$$
in the budget $2L'$; the required widths and areas follow from §2. Charges from spans on the other side of group boundaries will be counted separately.

**No span.** Each wall has at least two labels, else a collar of the wall would wind inside a single face. Up to reflection the counts are $4+2$ or $3+3$. In the first case apply table 32 with counts $(4,2)$. For $3+3$, if some face lacks all opposite-wall adjacencies, call its wall right and use table triple with that face as type 2, the other two right faces as type 1 and the three left faces as type 0. Both tests exclude the partition by (4). Thus only $3+3$ with every face having an opposite-wall neighbor remains; it is treated in §4.

**At least one span.** Form groups of the one-wall faces by edge adjacency, ignoring labels. Call a group meeting both walls full and all other groups local. Distinct groups share no edge. Use the local one-wall charge of §2 on local groups, earning at least $2.01-2.1\delta_i$ per face. Use $|\nu_y|$ on spans except against full groups. If there is no full group then spans earn at least two each, so (4) leaves only $s=6$.

If there are two or more full groups then $s\ge2$. Indeed for $s=1$ take simple disjoint wall-to-wall paths through two groups. These divide the cylinder into two corridors. The entire span lies in only one by connectivity; through the other a generic path joining the two group paths and avoiding vertices would connect them by one-wall faces only. Each full group uses at least two faces, so only $s=2$ and two groups, each $1+1$, are possible in this case.

**Projection on spans.** For a full group using a table, charge a span against the group by $r(x)|\nu_y|$, with the nonnegative weight from that table in the chosen physical orientation and $\int_0^1 r\ge1$. For two groups use table 11 in the same orientation for both. On a generic $x$-fiber let $N$ count separate span intervals (including adjacent distinct spans separately) and $C$ count runs of the full groups with their internal seams suppressed. Each run is bordered by spans on both ends. The summed projected charge on this fiber is
$$
2N+2(r-1)C=2(N-C)+2rC .
$$
In the two-group case, $N\ge C\ge2$ since both groups cross and cannot touch one another. Integrating gives at least four for the spans. With the two profile awards this is impossible by (4).

For one full group $G$ we have $C\ge1$ since $G$ crosses, and $N-C\ge s-1$. Here are details of the latter inequality. The $C$ complementary blocks between successive runs each contain a span interval; this suffices for $s=1$. If $s\ge2$, draw disjoint simple wall-to-wall paths inside the spans and list them in cyclic order so $G$ lies between the last and the first. This is possible since the paths divide the cylinder into corridors and $G$ is connected. In each of the other $s-1$ corridors the fiber has a segment joining the two bordering paths: each path intersects it an odd number of times by its endpoints on opposite walls, and each intersection is an endpoint on the corridor's side. Pairing same-type endpoints cannot exhaust an odd count. This segment joins different spans without touching $G$. In the word of span intervals within its block, ignoring intervening local faces, it therefore uses at least one transition. The $s-1$ segments have disjoint interiors in distinct corridors, so these transitions are distinct. Across all blocks there are just $N-C$ transitions. Thus on edges **not** touching $G$, the spans alone earn at least $2(s-1)$ after integration. With a table they earn at least $2s$ in total.

This exhausts the table cases for one full group:

* $1+1$: table 11.
* $2+1,\ 3+1,\ 4+1$: table 21, more numerous side designated left.
* $3+2$: table mix, again the more numerous side left.
* $2+2$ with a face lacking opposite-wall neighbors: table star, using that face as right type 2.

The local and span awards together with the table give $2L'\ge12.01-3.2\delta$ in every listed case, contradicting (4).

**One balanced capped block.** Only $2+2$ with all four faces adjacent across to the opposite side remains among mixed cases. Denote this group by $G$ and let $L_G$ count every seam in $G$ and every interior edge between $G$ and its complement, once. The complementary faces, merged across their shared edges, make one connected spanning group. In fact each complementary component borders $G$ on some edge and thus contains an actual span, since a one-wall neighbor would belong to $G$. If two components existed, choose a crossing in each. The connected $G$ lies in just one corridor between those crossings. A path through the other corridor joins the two complementary components without $G$, a contradiction.

Consequently $G$ and its merged complement give exactly the topology of [1722, §4](../five-region-cylinder-strip-bounds-1722/theorem.md). To recall why: on each wall two interlacing pairs of contacts are forbidden by separation by a simple same-wall arc, so each group has one interval. No contractible circle or same-wall arc can bound a component cut off from the opposite wall, and no essential circle separates two spans. There are just two wall-to-wall caps, bounding a disk $G$ with its wall intervals. Merging the two left cells and likewise the two right cells inside gives two connected side disks separated by one arc joining the caps. In each side disk the two cells are separated by a single leg from that wall to the central arc, since both meet the wall and have opposite-wall adjacencies. These conclusions follow from trivalence and separation by each proper arc or closed curve in a disk. Erasing complementary seams may leave ordinary bends on the caps, which the estimate allows.

Write $\delta_G=\sum_{i\in G}\delta_i$ and $\delta_o=\delta-\delta_G$. By the [two-end estimate of 1722, equations (2.2)–(2.4)](../five-region-cylinder-strip-bounds-1722/caps.md),
$$
L_G\ge\tfrac12+\alpha(4a-\delta_G)+2(1.27)-.69\delta_G .
$$
Specifically, the two distinct narrow cells there have width equal to the maximum attained on their cap arm, central boundary and leg. Hence by (5) the pressure used in that proof is either zero or $.13/B\le.13/.19<.69$. Its scalar bound at area $.57$ remains valid at $a\ge.57$ by nonnegative pressure. The actual two areas therefore lose at most $.69\delta_G$ in the two end estimates together. The area of $G$ is at least $4a-\delta_G$.

On the remaining edges the span projection gives $2(s-1)$ and the $2-s$ local faces earn their local awards; none of their edges touch $G$. Thus
$$
L'-L_G\ge s-1+(2-s)-1.05\delta_o=1-1.05\delta_o .
$$
The zero-loss lower bound for $L'$ exceeds $6.001$, and $\alpha+.69<1.62$. Adding the repair saving (4) excludes this last mixed case.

## 4. A strict gap for every nonalternating cycle

Suppose $s=0$ and each of three faces at each wall has a neighbor at the other wall. Merging each side across its own seams gives two connected regions, by following adjacent contacts along the wall. Their interface is a single essential simple cycle $\Gamma$: it has no wall tips and does not branch, every contractible component would cut a face off from its wall, and two essential components would leave a region between them reaching neither wall. Thus the two side regions are annuli.

In each annulus choose three disjoint simple paths from the given wall to $\Gamma$, one inside each face joining the relative interiors of its contacts, otherwise away from all seams. In each of the three corridors between consecutive paths, only the two path labels can occur. Indeed any other face would have to cross a bounding path to reach its own. Each of the two labels is connected within this corridor up to its path: join any interior point inside its face to its path and stop at the first path hit, necessarily its own; a collar along that path belongs to the label. A two-label interface has no triple junction, and each simple arc or circle in this disk separates. Hence there is precisely one interface in the corridor. Both the wall and $\Gamma$ switch between the two path labels, so this **leg** joins the wall to $\Gamma$. It follows that all six faces are disks, each incident to one wall interval and bounded by two legs and an intervening subarc of $\Gamma$. The six attachment points along $\Gamma$ give a cyclic word with three L's and three R's, according to the walls.

### 4.1 A four-mark improvement

We use [Hales, *The Honeycomb Conjecture*, §4, Theorem 4](https://arxiv.org/pdf/math/9906042#page=10). For a closed piecewise simple rectifiable plane curve of positive signed area $A$ with $N$ marked points in order, let $x_e$ be the signed area of the loop consisting of the edge between consecutive marks and the reversed chord. Put $T=\sum_e\max(-1/2,\min(1/2,x_e))$, $z=\min(A,1)$ and $\rho=12^{1/4}$. Hales's bound is
$$
P\ge2\rho z-\rho T-.0505(N-6),\qquad
A\ge\min\{2\pi\sqrt3/(3N^2),1\} . \tag{6}
$$

For the polygonal curves used here with $N=4$ and $A\ge.82$ we have the stronger inequality
$$
P\ge 2\rho z-\rho T+.201 . \tag{7}
$$
Thus each such cell gains $.100$ over (6). The elementary proof is included to give the explicit gap. Algebraic area $A'>0$ of a possibly self-intersecting closed polygonal curve still gives length at least $2\sqrt{\pi A'}$: split at crossings into simple loops, add absolute areas and apply planar isoperimetry, with coincident edges handled by approximation. Reflecting an edge about its chord preserves length and reverses its signed excess. Reflect all negative-excess edges to increase area by $2\sum_{x_e<0}|x_e|$.

* For $T\ge.21$, use $P\ge2\sqrt{\pi z}$ directly.
* For $-2\le T\le-.4$, reflection gives $P\ge2\sqrt{\pi(z-2T)}$.
* For $-.4\le T\le.21$ and some $x_e>1/2$, the sum of positive truncated excesses is at least $1/2$. Reflection gives $P\ge2\sqrt{\pi(z+1-2T)}$.
* In the remaining middle interval, $\sum x_e\le T$, so the signed area of the chord quadrilateral is at least $z-T$. It is at most $P^2/16$. Indeed for side lengths $a_1,\ldots,a_4$ the two diagonal decompositions bound the signed area above by $(a_1a_2+a_3a_4)/2$ and $(a_2a_3+a_4a_1)/2$. Their average is at most $(\sum a_i)^2/16$, and $\sum a_i\le P$. Thus $P\ge4\sqrt{z-T}$.

For each comparison the difference from the right side of (7) decreases in $z$ for $.82\le z\le1$, by differentiation. At $z=1$ its minimum occurs at the stated endpoints in $T$ by concavity, using just $.21$ in the first case by monotonicity. All endpoint margins are positive even with $\pi>333/106$ and $1.861<\rho<1.862$; see [check.py](check.py). This proves (7).

### 4.2 Doubling and the wall count

Reflect the cylinder at $x=1$ and identify $x=0$ with $x=2$ to obtain a torus. A face joins its own mirror along exactly one wall interval, and the two copies do not meet the other wall. Therefore each doubled face is one disk, not two different tiles or an annulus. Lift each disk to the plane, orient its boundary positively and divide lengths by $\sqrt{2a_*}$. Its normalized area is $A=\sqrt3 A'_i\ge\sqrt3 b>.82$. Mark only the vertices on $\Gamma$ and their reflected copies. The feet of the legs become ordinary bends: a leg and its mirror are a single edge between two marks. Other polygonal bends also need not be marked.

If $k$ opposite-wall legs attach between the two legs of a given face, that doubled face has $N=2(2+k)$ marks. Each of the six attachments is counted as an opposite one in exactly one face, so $\sum k=6$ and $\sum N=36$. The area guard of (6) holds even at $N=4$. Each edge occurs in opposite orientations on adjacent disks, with lifted representatives differing only by lattice translation and direction. Signed excesses cancel after odd truncation, including the edges reflected across the walls. The sum of normalized perimeters is $4L'/\sqrt{2a_*}$ since both copies of each interface are each counted twice.

If the word is nonalternating it contains both LL and RR, because its two letters are equally numerous. This gives at least two $k=0$ faces. Summing (6), with (7) for those faces, now gives
$$
\frac{4L'}{\sqrt{2a_*}}\ge 2\rho\sum_i\min(1,\sqrt3 A'_i)+.20 .
$$
Since $\rho\sqrt{2a_*}=2$, each minimum is at least $\sqrt3(a-\delta_i)$, and (4) pays for most of the volume error, we obtain
$$
L\ge6\sqrt3 a-(\sqrt3-1.62)d_0+.05\sqrt{2a_*}>6.008 .
$$
This contradicts the working upper bound. The argument only uses Hales's **plane curve** estimate after excluding winding and determining the doubled disks, not an assumed classification of arbitrary torus tilings.

## 5. Surviving branches and realization

If $s=6$ then projection gives $L'\ge6$. Otherwise §4 leaves an alternating word. Orient $\Gamma$ to wind once in the positive $y$-direction; the left-wall union lies on its left. At each marked point $j$ use $x_j$ for the inward distance from the wall of its leg, and put $q_j=1-x_j-x_{j+1}$, with indices modulo six. The leg costs at least $x_j$. The displacement of the central arc from $j$ to $j+1$ in a lift is $(\epsilon_j q_j,\Delta y_j)$, where $\epsilon_j=1$ for a left leg at $j$ and $-1$ otherwise. Use the unit vector $(\epsilon_j/2,\alpha)$ on this arc. The signed increments, even with backtracking, give
$$
L'\ge\sum_j x_j+\tfrac12\sum_j q_j+\alpha\sum_j\Delta y_j=3+\alpha H. \tag{8}
$$
In both cases $L\ge L'\ge m(H)$.

Transverse strips have cost six. To construct the staircase for $H\le6a_*$, assign the areas $A_j$ in any order to the cells **opposite** the legs at $j$: cell $j$ lies at the wall of legs $j-1,j+1$, and runs from $j-1$ through $j$ to $j+1$ along the central cycle. Solve
$$
\frac{A_j}{\sqrt3}=(1-x_j)^2-\frac{x_{j-1}^2+x_{j+1}^2}{2},
\qquad j\bmod 6. \tag{9}
$$
We have $a\le A_j\le6/\sqrt3-5a<.60$. Every solution with $0\le x_j\le1$ satisfies $x_j\le1-\sqrt{a/\sqrt3}<.43$. On $[0,.43]^6$ the map
$$
F_j(x)=1-\sqrt{A_j/\sqrt3+(x_{j-1}^2+x_{j+1}^2)/2}
$$
takes values strictly in the interior since $.60/\sqrt3+.43^2<1$. It is a contraction in sup norm with constant at most $.43/\sqrt{a/\sqrt3}<1$ by summing absolute partial derivatives. Thus the solution is unique and every $x_j$ and $q_j$ is strictly positive.

Set heights of successive marked points to increase by $\sqrt3 q_j$ from an arbitrary start, at the prescribed distances $x_j$ from alternating walls. Indeed summing (9) gives $H/\sqrt3=6-2\sum_jx_j=\sum_j q_j$. Join consecutive points by straight segments and join each to its assigned wall horizontally. This graph cannot self-intersect since heights increase over exactly one period. The area of cell $j$ is $\sqrt3$ times the right side of (9) by two trapezoids. Each leg and central edge saturates (8). This proves the construction and the claimed minimum among finite partitions. For equal areas $A$ the solution is $x_j=(1-A/\sqrt3)/2$, giving the critical and sharpness statements of §1.

## 6. Equality and measurable partitions

Consider any sequence of exact-area finite networks converging in measure by label with $L\to m(H)$. By (4) and $L'\ge m(H)$, $\sigma\to0$ and the repaired partitions have the same limit. Take a subsequence with one of the two surviving branches and fixed label roles.

**Six spans.** This requires $m(H)=6$. The total horizontal variation of the interfaces is at least six by projection, so total vertical variation is at most $\sqrt{(L')^2-36}\to0$ by the vector triangle inequality. Some generic $x$-fiber has exactly six cuts, since almost every one has at least six and their integral is at most $L'<7$. It contains one interval of each label. Extend these intervals across the width. The result agrees with the repaired labeling outside the heights in the vertical projections of interfaces, of measure tending to zero. Its areas therefore approach the prescribed ones, and compactness of the choices of cyclic order and starting height shows that the limit is a strip partition.

**Alternating cycle.** This requires $m(H)=3+\alpha H$. Lift starting at a marked point of height in $[0,H]$. All lifted paths stay bounded. Pass to a subsequence with converging $x_j$, initial height and individual lengths. The nonnegative defects in (8) tend individually to zero. Indeed on a path of length $\ell$, tangent $\tau$ in arclength, displacement $\Delta$ and unit comparison vector $u$, one has
$$
\int |\tau-u|^2\,ds=2(\ell-u\cdot\Delta).
$$
Integration gives uniform convergence to straight paths after parametrization on a common interval. The legs become horizontal; each central arc tends to a segment in direction $(\epsilon_j/2,\alpha)$ or a point. In particular $q_j\ge0$ in the limit and $\Delta y_j=\sqrt3 q_j$.

To recover (9) even before excluding collapsed portions, lift each repaired disk. Integrate inward distance from its wall against $dy$ along the central boundary and legs, the wall contributing zero. This gives its area by Green's formula. The central traversal is the chosen positive one: on the right side reflection of the inward coordinate cancels reversal of the boundary orientation. The integrals pass to the limit by uniform convergence and bounded lengths (integrate by parts against the limiting linear functions). The legs contribute zero there. The central step from inward distance $x_{j-1}$ to $1-x_j$ contributes $\sqrt3((1-x_j)^2-x_{j-1}^2)/2$; the other step gives the analogous term. Since $A'_j\to A_j$, this is (9).

By the contraction argument no leg or step has collapsed. Closing each lifted cell along its own wall gives uniformly converging boundary curves: the limiting wall feet differ in height by the sum of two strictly positive consecutive height increments, less than a period. The limiting curves are the simple polygons of §5. Membership converges away from those curves by the winding number. Projection of the bounded lifts therefore gives exactly the claimed staircase in measure.

**Density.** Every finite-perimeter partition here admits the exact-area finite approximation of [1677, §4](../sharp-universal-cylinder-strip-threshold-1677/theorem.md); see also the [periodic seam argument](../sharp-three-region-cylinder-transition-1671/theorem.md). Briefly, approximate on several periods by polyhedral partitions, choose good slices one period apart with vanishing mismatch and identify. Recolor shrinking squares about interior donor density points to correct the areas. Resolve high junctions and separate tips on smaller scales, reserving segments along a spanning tree of label adjacencies for final signed triangular area adjustments. The approximants converge in measure by label and in length. The finite lower bound and the limiting classification apply, and infinite length cannot give equality. This proves the theorem.

[Profile certificate](charges.md) · [exact checker](check.py) · [replay](replay.txt) · [dependencies and scope](sources.md).
