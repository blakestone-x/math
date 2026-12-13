# Five regions of a finite cylinder: strip bounds and the balanced-block obstruction

## 1. Scope

Let $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ have the two free walls $x=0,1$. For a measurable partition with prescribed positive labeled areas $A_i$, $1\le i\le5$, $\sum_i A_i=H$, let
$$
L=\frac12\sum_i P(E_i;C_H).
$$
Labels may be disconnected. Count internal interfaces once. A **strip** partition uses successive full-width intervals of the periodic coordinate, in any cyclic order, at any common translation. Write $d$ for the minimum summed label symmetric difference to such partitions with the prescribed areas.

**Theorem.** If $\min_i A_i\ge0.57$, then $L\ge5$, with equality only for strips modulo null sets. Moreover, for $0\le L-5\le.001$,
$$
d\le32\sqrt{L-5}. \tag{1}
$$
Conversely at five equal areas $109/200=0.545$ there is a [rational polygonal competitor](obstruction.md) of length at most $4.9999470103$. Thus, if $b_5$ is the infimum of the area cutoffs guaranteeing strip optimality for all five-label data, then
$$
0.545<b_5\le0.57 .
$$
The strict lower endpoint follows by an arbitrarily small vertical enlargement of the strict competitor. We do **not** determine $b_5$ exactly. For wall separation $w$ divide lengths by $w$ and areas, including $d$, by $w^2$.

This improves the sufficient coefficient $0.5806$ in [1677](../sharp-universal-cylinder-strip-threshold-1677/theorem.md). In particular, the sharp four-label guarantee $1/\sqrt3$ of [1708](../four-region-cylinder-sharp-phase-1708/theorem.md) is **not** the sharp five-label guarantee. The obstruction here is a single spanning strip around a four-cell block, not the periodic even-cell staircase.

### Proof plan

We work first with exact-area finite polygonal partitions having trivalent interior vertices apart from bends, single distinct tips at the walls and no interfaces between equal labels. A face is one connected open chamber, incident to a wall only through an interval. Call it a **span** if it meets both walls. It **winds** if it contains a simple essential loop. A connected group of faces is joined across shared edges, suppressing internal seams when speaking of its topology and relative perimeter, but counting them in $L$.

Throughout assume
$$
a=.57,\quad b=.50,\quad A_i\ge a,\quad H\ge5a,\quad L\le5.001 .
$$
We remove small components with a length saving. With five connected faces, unequal numbers of one-wall cells on opposite sides allow [asymmetric projection tests](charges.md). A balanced block of two cells on each wall between two transverse boundaries requires a separate [signed area estimate at its ends](caps.md). The proof does not suppose the interfaces are graphs or stationary.

## 2. A loss-tolerant reduction

For a nonwinding face or group of area $v$ meeting at most one wall the relative perimeter $P$ is at least $\sqrt{2\pi v}$, or $2\sqrt{\pi v}$ if it meets neither. Such a group lifts to a bounded planar copy: a closed walk of nonzero winding would contain a simple essential loop by resolving crossings, so path lifting from a base point defines an inverse to projection. Boundedness follows from finite polygonal subdivision. Use planar isoperimetry, reflecting in the wall when necessary. A nonwinding span has $P\ge2$ since almost every $x$-fiber meets it but cannot be wholly inside it.

For a winding face of complementary area $V$,
$$
P\ge\min\{H,\sqrt{2\pi V}\}. \tag{2}
$$
Complementary groups formed by merging across all shared edges meet at most one wall by separation. If any such group winds, both it and the original face occur on every transverse row, giving $P\ge H$. Otherwise sum the one-wall bounds on the complementary groups; distinct groups have no common edge.

**Winding exclusion.** This applies twice, initially and after the repair below. At either stage write $\delta_i$ for the positive part of the loss of area of label $i$ from its prescribed amount, and $\delta=\sum\delta_i$. We will have $\delta\le.07$, all current labels of area at least $b$, and
$$
2L_{\rm stage}\le10.002-4.6\delta .
$$
Initially $\delta=0$. By (2) a winding face costs perimeter at least $5a$ since $V\ge4b$. Every label has perimeter at least $\sqrt{2\pi b}$, including one with a span. Thus two winding faces are impossible since $2(5a)+3\sqrt{2\pi b}>10.002$; take any three labels outside their label set.

For exactly one winding face use the following local charges, as in [1708, §2](../four-region-cylinder-sharp-phase-1708/theorem.md). Charge $4/5$ of its perimeter and $4/5$ of each no-wall face's perimeter. No other face spans, and two nonwinding faces touching opposite walls cannot be adjacent: either would give a crossing disjoint from the essential loop. For a remaining face use inward coordinate $u$ from its wall, outward normal components $\nu_u,\nu_y$, and projected width $B$. Charge per unit boundary
$$
p\nu_u+D(p)|\nu_y|,\qquad p=6u/(5B),
$$
where $D$ is linear between $(0,1),(.6,.90),(.9,.78),(1.1,.47),(1.2,0)$. We have $0\le D\le1$, $p^2+D^2\le(6/5)^2$ and $p^2+(D+1)^2\le4$ at the nodes and hence on each interval by convexity. The first norm bound fits against an isotropic $4/5$ charge. The second handles two same-wall faces since for $p\ge p'$ we have $(p-p')^2+(D+D')^2\le p^2+(D+1)^2$. It also fits against $|\nu_y|$ on a span, used later. Each edge thus costs at most two in all.

By divergence, zero omitted-wall flux and two or more counted endpoints on almost every occupied $x$-fiber, a one-wall face of area $v$ earns
$$
\frac{6v}{5B}+\frac{5B}{3}\int_0^{6/5}D(p)\,dp
\ \ge\ \sqrt{8(.9705)v}\ \ge\ 2.78\sqrt v .
$$
The horizontal flux is intrinsic to the cylinder. The same last bound holds for a no-wall nonwinding face by planar isoperimetry. Each other label therefore earns at least $2.78\sqrt a-2\delta_i$ by summing square roots and bounding the derivative on $[b,a]$. Hence $2L_{\rm stage}\ge(4/5)(5a)+4(2.78)\sqrt a-2\delta>10.002-2\delta$, a contradiction.

**Small faces.** In the initial partition each label has perimeter at least $\sqrt{2\pi a}$, including any with a span. Two spans in one label are impossible since $4+4\sqrt{2\pi a}>10.002$. Preserve the span of each label with one, and otherwise its largest face. Let $d_i$ denote the remaining area of label $i$. Then
$$
\sum d_i<.07 . \tag{3}
$$
Indeed, if an unspanned label has largest face below $.07$, the sum of its perimeter bounds is at least $\sqrt{2\pi}\,a/\sqrt{.07}$, impossible with the other four. If any $d_i\ge.07$, the preserved and remaining masses for that label give perimeter at least $\sqrt{2\pi}(\sqrt b+\sqrt{.07})$ by concavity, using the stronger lower bound two in case of a span. This contradicts
$$
\sqrt{2\pi}(4\sqrt a+\sqrt b+\sqrt{.07})>10.002.
$$
Thus all $d_i<.07$. Each label's perimeter is at least $\sqrt{2\pi}(\sqrt{a-d_i}+\sqrt{d_i})$. Were the sum of the $d_i$ at least $.07$, decrease them to total $.07$ and minimize the sum of these increasing concave bounds on that simplex at an extreme point. This gives the same contradiction.

**Repair.** Recolor each face containing no preserved representative, one at a time, to the neighboring label of greatest total contact and merge across the lost edges. At least a quarter of that face's perimeter disappears. Representatives are unchanged, the number of faces decreases and no edges are added. Each recolored face lies in the original surplus so its area $v<.07$; even if it becomes spanning or winding it costs $P\ge\sqrt{2\pi v}$ by projection or (2). The end state has five connected labels of areas $A'_i$. If $R$ is the sum of areas recolored with repetitions, $L'$ the new length and $\sigma=L-L'$, then
$$
\delta=\sum (A_i-A'_i)_+\le\sum d_i<.07,\quad R\ge\delta,\qquad
\sigma\ge\sqrt{2\pi R}/4\ge2.3\delta,\qquad
\sum_i |E_i\triangle E'_i|\le 16\sigma^2/\pi. \tag{4}
$$
This proves the budget for the second winding exclusion. No repaired face can miss both walls: if one does, twice length is at least $2\sqrt{\pi a}+4\sqrt{2\pi a}-3\delta>10.002-3\delta$. Here each square-root estimate is used at mass $a-\delta_i$ (valid also as a weaker comparison for the remaining spans), and both derivatives are bounded by three on $[b,a]$.

## 3. The complete count of wall types

Let $s$ count repaired spans. All remaining faces touch just one wall.

**No span.** Each wall has at least two incident labels, or a collar would wind in a single face. Thus the only counts, up to reflection, are three left and two right. [Table 32](charges.md) applies with no external edge, giving
$$
2L'\ge3(2.39)+2(1.43)-4.5\delta=10.03-4.5\delta ,
$$
impossible by (4).

**At least one span.** Form groups of the one-wall faces by edge adjacency, ignoring labels. A group that meets both walls is called full; all others are local. Distinct groups cannot share an edge. Charge the local ones by the one-wall rule in §2 and spans by $|\nu_y|$ except on edges incident to a full group. Each local face earns at least $2.01-2\delta_i$. If there is no full group, spans earn at least two each by projection, so the only possibility is $s=5$.

There is at most one full group. Two would use at least four faces and force $s=1$. Take disjoint simple wall-to-wall paths through both groups and the span. The two group paths split the cylinder into two corridors; the entire span lies in only one, by connectivity. A generic path joining the group paths through the other corridor without hitting vertices would join them through one-wall faces only, contrary to grouping.

When a full group $G$ exists, use an external weight $r(x)\ge0$ with $\int_0^1r\ge1$ on the $x$-coordinate from the side designated left for the table. Charge the span side of each edge against $G$ by $r(x)|\nu_y|$. We claim that the total earned by all spans is at least $2s$.

On a generic $x$-fiber count the number $N$ of separate span intervals, counting adjacent distinct spans separately, and the number $C$ of runs of $G$ with its internal seams suppressed. We have $C\ge1$ since $G$ crosses, and $G$ cannot occupy the whole circle since a span also crosses. Every endpoint of a $G$ run borders a span. The projected charge on this fiber is therefore $2N+2(r-1)C$. We show $N-C\ge s-1$. Each of the $C$ blocks between successive runs contains a span interval, so this holds for $s=1$. For $s\ge2$ take a simple wall-to-wall path inside each span. List them in cyclic order so $G$ lies between the last and the first. This is possible since these disjoint arcs divide the cylinder into corridors and $G$ is connected. In each of the other $s-1$ corridors the fiber contains a segment joining the two bordering paths: that path on one side intersects the fiber an odd number of times by its endpoints on opposite walls, and each intersection is an endpoint on this corridor's side. Pairing endpoints of the same type cannot exhaust an odd count. The segment thus joins two different spans without $G$. In the word of span intervals within the corresponding block, ignoring local faces, it uses at least one transition between span intervals. The $s-1$ chosen segments have disjoint interiors in distinct corridors, so these transitions are distinct; each transition crosses an interface or an intervening local gap inside its corridor. The total available transitions are $N-C$. This proves the claim since $2N+2(r-1)C\ge2(s-1)+2r$.

The count possibilities for the single full group are now exhaustive:

* **$1+1$:** table 11 gives $4.01$ before losses.
* **$2+1$ or $3+1$:** table 21 gives $2.35$ per face on the more numerous side, $1.33$ on the singleton side, hence $6.03$ or $8.38$.
* **$2+2$ with a face missing all opposite-side adjacencies:** call its wall right. The star table gives $2(2.35)+1.33+2.30=8.33$.

Each table loses at most $4.5\delta_i$ per face, and the local faces have the stronger awards above. The combined budgets give $2L'\ge10.01-4.5\delta$, impossible by (4). This leaves only $2+2$ with all four faces adjacent across to the other side, treated next.

## 4. The balanced block and its two ends

In the remaining case one span $S$ and one full group $G$ partition the cylinder after suppression of the four cells' mutual seams. Each touches each wall in one interval. Indeed, their intervals alternate; four or more on one wall would give interlaced contacts of two disjoint connected sets, impossible by joining two alternating contacts through one set. A simple proper arc with both endpoints on the same wall separates the intervening wall intervals in an annulus.

The boundary between $G$ and $S$ is a disjoint union of arcs and circles. There is no essential circle since both sets span, and no contractible circle or same-wall arc since one side would contain a component cut off from the opposite wall. With two tips per wall there are exactly two wall-to-wall arcs, so $G$ is a disk in the opened cylinder, bounded by wall intervals and these two arcs. We call them the bottom and top caps, using the order of lifts in the covering strip, not assuming horizontal graphs.

Merge the two left cells and likewise the two right cells within $G$. Each pair is connected through adjacency at the wall. Their separating interface is one proper simple arc $\Gamma$ from the bottom cap to the top. Indeed trivalence gives no branching of this two-color interface; each cap must switch sides between its two wall endpoints. Every proper arc or circle in the disk separates, and more than one would yield more than two connected faces. In each resulting side disk the two labels are themselves separated by one proper arc, by the same argument. It must have one endpoint on its own wall and one on $\Gamma$, since **both** labels on that side meet the wall and both have an opposite-side adjacency. No such endpoint can be a corner of the disk: the wall tips are single and the cap-to-$\Gamma$ vertices already have their three incident sectors.

Call these last two arcs legs. After reflection if needed, the first leg met from bottom to top on $\Gamma$ is left and the second right. Thus one narrow cell at each end is bounded by one cap arm, the first (respectively last) part of $\Gamma$, one leg and its wall. The word “narrow” describes this incidence pattern only; no width order is assumed. All arcs, including the caps, are allowed to backtrack.

By [the signed two-end estimate](caps.md), for this entire network, with $\alpha=\sqrt3/2$,
$$
L'\ge \tfrac12+\alpha(4a-\delta)+2(1.27)-1.3\delta .
$$
The zero-loss part exceeds $5.001$, and $\alpha+1.3<2.3$, contradicting (4). This excludes the last mixed topology.

## 5. Stability and measurable partitions

Only $s=5$ remains. Hence $L'\ge5$ by projection. For $\varepsilon=L-5\le.001$, $\sigma\le\varepsilon$ and the sum of vertical variations of the repaired interfaces is at most $Y=\sqrt{10\varepsilon+\varepsilon^2}$, by total horizontal variation at least five and the vector triangle inequality. A generic $x$-fiber sees at least five cuts since every repaired face spans. Some such fiber has exactly five by the length bound; each label appears once.

Extend these five intervals around the circle across the width. They agree with the repaired labeling off the heights in the vertical projections of the repaired interfaces, of measure at most $Y$, so the summed label difference is at most $2Y$. Open at one chosen cut and adjust all five areas to the prescribed values. Each of the other four target cuts moves by at most $Y+\delta$ by comparing the corresponding prefix areas before and after repair. Thus
$$
d\le 10Y+8\delta+16\sigma^2/\pi\le32\sqrt{\varepsilon}.
$$
The exclusions and argument also work for all sufficiently close upper bounds in place of $5.001$: each scalar exclusion has strict slack (including the satellite inequality), and the displayed final constant has strict slack for $\varepsilon=.001$.

For arbitrary finite-perimeter partitions take exact-area approximations as in [1677, §4](../sharp-universal-cylinder-strip-threshold-1677/theorem.md). Briefly, approximate on several periods by polyhedral partitions and choose good slices one period apart with vanishing mismatch, then identify. Correct volumes by recoloring in shrinking interior squares around donor density points. Reserve segments on a spanning tree of label adjacencies, resolve high junctions and separate wall tips on still smaller scales, and remove the resulting arbitrarily small area errors by signed triangular bumps on the reserved segments. Length and label measures converge. The finite lower bound and (1) pass to the limit by continuity of distance in measure, including the upper endpoint by the strict slack just noted. Infinite length is immaterial. At zero excess compactness of the finite choices of cyclic order and the translation circle forces an actual strip partition. This proves the theorem.

[Profile proof](charges.md) · [end estimate](caps.md) · [strict competitor](obstruction.md) · [sources and reproduction](sources.md).
