# A sharp three-region strip threshold on a finite flat cylinder

## 1. Statement

On the flat cylinder
$$
C_H=(0,1)\times(\mathbb R/H\mathbb Z)
$$
both walls $x=0,1$ are free. Prescribe three positive labeled areas $A_1,A_2,A_3$ with sum $H$, and write $a=\min_i A_i$. For measurable partitions set $L=\tfrac12\sum_i P(E_i;C_H)$, counting internal interfaces once. No connectivity or regularity is required. Write
$$
c=\frac{\pi}{6}+\frac{\sqrt3}{4},\qquad
g=\frac{\pi}{6}-\frac{\sqrt3}{4},\qquad
\Phi(H,a)=cH+\frac{4a}{H},\qquad
a_*=\frac5{9c}=0.5807535960\ldots .
$$

**Theorem.** If $a\ge1/\sqrt3$, then
$$
L\ \ge\ \min\{3,\Phi(H,a)\}. \tag{1}
$$
All equality cases, modulo null sets, are the following. Both entries apply at a tie whenever their area conditions hold.

* If $3\le\Phi$, there are transverse strips in any cyclic order: each label occupies its prescribed interval in the periodic coordinate across the full width.
* If $\Phi\le3$ and at least two prescribed areas equal $a$, there are the half-chains below. Choose either wall and either ordering of the two $a$ labels, and translate around the cylinder. If all three areas are equal, any label may be the remaining one.

In particular (1) gives the exact minimum for **all** such areas when $\Phi\ge3$, and also for every triple $a,a,H-2a$ with $H\ge3a$ in this range. When $\Phi<3$ and the two smallest areas are unequal, (1) is strict and the exact minimum is not asserted.

For equal areas $H=3a$, the minimum for $a\ge1/\sqrt3$ is
$$
\min\{3,\ 4/3+3ca\}.
$$
Consequently $a_*$ is the **sharp minimum-area guarantee** for transverse strips for three labels. If all three areas are at least $a_*$, strips minimize, and they are the only minimizers except at the equal-area tie $a=a_*$. Indeed $\partial_H\Phi=c-4a/H^2>0$ for $H\ge3a,\ a\ge1/\sqrt3$. For any smaller proposed universal guarantee, equal areas below $a_*$ give a strict counterexample. For wall separation $w$, divide lengths by $w$ and areas by $w^2$ before applying the statement.

### The half-chain

Put $p=H/2$, $b=a/p-gp$. For the wall $x=0$, give the two $a$ labels consecutive $y$ intervals of length $p$ in which, measured from each midpoint by $u\in[-p/2,p/2]$, they occupy
$$
0<x<b+\sqrt{p^2-u^2}-\frac{\sqrt3}2p .
$$
The remaining label fills the complement. The two seam segments have length $b$, and the two outer arcs have radius $p$ and angle $\pi/3$. The two areas are $bp+gp^2=a$ and the length is $2b+2\pi p/3=\Phi$. If $\Phi\le3$ in the stated range, then $p<1.6$, $a>0.577$, $a/p\le2/3$, $0<g<0.1$, $1-\sqrt3/2<0.14$. These imply $b>0$ and $b+(1-\sqrt3/2)p<1$. See also the [separate upper comparison](obstruction.md) and [scope and references](sources.md). The pattern itself is the half of a known standard chain; the question here is the global comparison on this finite cylinder.

## 2. Polygonal reduction and topology

First work with a finite polygonal network with trivalent interior vertices (besides ordinary bends), distinct single wall tips, and no interfaces between equal labels. We will use only $a\ge0.577$ here, so the return to arbitrary partitions will not need exact-area approximation. We may assume
$$
L\le3.001,\qquad H\ge3a\ge1.731;
$$
otherwise the desired lower bound is immediate in the area range. Call a connected face a **span** if it touches both walls; all wall contacts are through nontrivial intervals. If a span exists, the [transverse crossing lemma](bands.md) gives $L\ge3$ and strip limits as $L\to3$. It remains to consider partitions with no span.

By a group of faces we mean a connected component joined across shared edges of a specified collection, keeping intervening seams for the original length but suppressing them for the group's perimeter. Faces and groups are regarded as open on those seams after merging. Let $P$ denote relative perimeter. A face or group **winds** if it contains a simple essential closed curve. We use the following elementary facts.

* A nonwinding group lifts to a bounded planar copy in the universal covering strip, with its area and boundary lengths preserved. Indeed a closed polygonal path of nonzero winding would contain a simple essential loop after resolving crossings and decomposing the walk. Thus lifts of paths from one base point define a single-valued inverse to projection on the group. Boundedness and length preservation follow by lifting its finitely many polygonal pieces. For a group of area $v$ meeting at most one wall this gives $P\ge\sqrt{2\pi v}$ by reflection in that wall and planar isoperimetry, and $P\ge2\sqrt{\pi v}$ if it touches neither. A nonwinding span has $P\ge2$ by projecting onto $x$: every generic fiber is nonempty but cannot be the entire $y$-circle.
* An essential loop separates the walls. Thus every connected complementary group to a winding face meets at most one wall. If a complementary group also winds, the face has $P\ge H$ by projection onto $y$, since both meet every transverse row. Otherwise summing the preceding one-wall estimates over the complementary groups gives $P\ge\sqrt{2\pi V}$ for total complementary area $V$. Distinct complementary groups have no shared edge. We will use
$$
P\ge\min\{H,\sqrt{2\pi V}\}. \tag{2}
$$

### Two winding faces

If two distinct faces $F,G$ wind, group all other faces by edge adjacency and let $M$ be their total area. We claim $L>3.001$ whenever $M\ge0.527$. If one of the groups also winds, almost every transverse row meets three disjoint open faces or groups, requiring at least two cuts; $L\ge2H$ suffices.

Otherwise the groups lift. Choose disjoint essential loops in $F,G$, ordered from the left wall. At a generic $y$, go from the left wall to the first hit on the right loop, and use the last hit of the left loop before it. The intervening segment lies in the annulus between the two loops. Groups meeting a wall cannot reach there. Thus except on the projections of the interior groups, these segments must cross a direct $F,G$ interface. An interior group has $y$-projection length at most half its perimeter by slicing transversely. Since the group perimeters count distinct edges and no direct $F,G$ edges, we obtain
$$
L\ge H+\sum_{\rm wall} P+\frac12\sum_{\rm interior}P
\ \ge\ H+\sqrt{\pi M}>3.001 . \tag{3}
$$
The argument also works if $F$ and $G$ have the same label. In the initial network at least one entire label remains outside these two faces, so this excludes two winding faces.

## 3. Eliminating disconnected pieces without assuming connectivity

Suppose first that exactly one face $F$ winds. Keep this face as the representative of its label. Its complementary area is at least $2a$, so $P(F)\ge1.731$ by (2). Every face of either other label lifts and meets at most one wall. For each of these other labels retain a largest face. Its label's remaining area is less than $0.05$. Otherwise summing the perimeter bounds would give
$$
2L\ge1.731+\sqrt{2\pi}\big(\sqrt{a-0.05}+\sqrt{0.05}+\sqrt a\big)>6.002 .
$$
Indeed if the largest face has area at least $0.05$, group the others in the square-root bound and minimize the concave sum at an endpoint. If all its faces have area below $0.05$, the sum of their square roots is at least $a/\sqrt{0.05}$, more than sufficient.

If no face winds, keep a largest face of each label. For each label its remaining area is less than $0.02$ by the identical argument with
$$
\sqrt{2\pi}\big(\sqrt{a-0.02}+\sqrt{0.02}+2\sqrt a\big)>6.002 .
$$
We never assert that an original winding face contains almost all its label.

Keep the three chosen faces. While any face without a chosen representative remains, recolor that face to the neighboring label with which it has greatest total contact length. There are at most two such labels, so at least half its relative perimeter disappears. Merge across the deleted edges. No chosen face changes label, the number of faces decreases, and no new edges are introduced. At the end there are three connected faces. Write $L'$ for the resulting length and $S=L-L'$. Let $\delta$ be the largest **actual area loss** $(A_i-A_i')_+$, excluding the label of the original winding face if there was one. Because the chosen faces survive, $\delta<0.05$ if there was such a face, and $\delta<0.02$ otherwise. In particular unchanged small pieces absorbed into a chosen face need not be charged. Then
$$
S\ge\sqrt{\pi\delta/2}. \tag{4}
$$
To see this, if a recolored face is a nonwinding span it saves at least one unit. If it winds, its complement contains a preserved face of area at least $0.527$, so by (2) it saves at least $1.731/2$. Either saving implies (4) by itself. All other recolorings of area $v$ save at least $\sqrt{\pi v/2}$. If all recolorings are of this last kind, their areas sum to at least $\delta$, proving (4). Moreover as $S\to0$ only this last kind can occur and the sum of all recolored areas is at most $2S^2/\pi$. Thus the recoloring changes the partition by vanishing area in that limit.

### The surviving topology

If there was no original winding face and a span now exists, every new area is at least $a-0.02>11/20$. The transverse crossing lemma gives $L'\ge3$ and the strip-limit conclusion. In the absence of a span, at least one wall is owned by a single face: otherwise there would be at least four distinct wall faces. Such a face has a collar of that wall and winds. An original winding face, if present, has kept its loop whether or not it now spans.

Thus in the remaining case choose a winding face $F$, taking the original one if present; denote the other faces by $X,Y$. Both have area at least $a-\delta\ge0.527$. Neither can wind by (3), since the third face would have area at least $0.527$. Neither can span. If the union of $X,Y$ has no winding component after merging, (2)'s proof and the one-wall estimates give
$$
2L'\ge(2+\sqrt2)\sqrt{2\pi\cdot0.527}>6.002 .
$$
Thus they are edge-adjacent and together wind. In particular $F$ cannot span. Both $X,Y$ must touch a wall, since otherwise a no-wall estimate for one and $P(F)\ge H$ give
$$
2L'\ge1.731+(1+\sqrt2)\sqrt{2\pi\cdot0.527}>6.002 .
$$
They touch the same wall by separation, say the left one after reflection. The winding union of $X,Y$ excludes $F$ from that wall; $F$ alone owns the right wall.

The interface of $F$ with the merged pair is one simple essential polygonal loop. Indeed it has no wall endpoint and is locally a polygonal arc, since merging removes the third edge at a trivalent vertex. Disjoint simple closed curves in an annulus separate it into one more component than their number. Both sides here are connected, so there is one curve; it separates the two walls. In the annulus between this loop and the left wall, the $X,Y$ interface consists of disjoint simple circles or proper arcs. There is no triple vertex in its interior. A circle or an arc with both endpoints on one boundary is separating. If present, the two connected labels would occupy opposite sides, with an entire winding side forced into one label, which is impossible. Thus all arcs join the two boundary components. A positive number of disjoint such arcs splits the annulus into as many disks as arcs, by cutting along the first and then along the others. Hence there are exactly two arcs. We call these the seams. In particular this reduction did not require the outer loop to be a graph.

## 4. A signed area comparison for two seams

Let the two junctions on the outer loop be $0,1$ with horizontal coordinates $x_0,x_1$. Orient the outer loop in the positive periodic direction, with the two-cell region on the left. Name the arc from junction $0$ to $1$ the $X$ arc and the other the $Y$ arc. In a lift their signed $y$ increments are $t,s$ with $t+s=H$, and their lengths are $e_X,e_Y$. Write $\ell_j$ for the length of seam $\gamma_j$, oriented from the wall to junction $j$.

Since $L'=e_X+P(Y)=e_Y+P(X)$, both arc lengths are at most
$$
3.001-S-\sqrt{2\pi(a-\delta)}
\ \le\ 3.001-\sqrt{2\pi a}<1.10 .
$$
Indeed $\sqrt a-\sqrt{a-\delta}\le\sqrt\delta/2$ by rationalizing the difference and using $\sqrt a+\sqrt{a-\delta}\ge2\sqrt\delta$. Use (4). Consequently
$$
0.63<t,s<1.10,\qquad x_0+x_1\le\ell_0+\ell_1\le 3.001-H\le1.27 .
$$
The increments are positive by the sum and the individual upper bounds regardless of backtracking. Put $\mu=1/t-1/s$. Then
$$
|\mu|<0.68,\qquad \frac{ts}{H}>0.4,
$$
where for the second bound, $ts/(t+s)$ is minimized at fixed sum when a variable is most extreme, and $t+s\ge1.731$. For example $1/t+1/s\le1/0.63+1/1.10<2.5$ by convexity at a sum of at least $1.73$.

With $b_j=\int_{\gamma_j} x\,dy$ and $J_X,J_Y$ the same integrals on the two outer arcs, Green's formula on the lifted disks gives
$$
A'_X=J_X+b_0-b_1,\qquad A'_Y=J_Y+b_1-b_0 .
$$
The remaining wall integrals vanish. The notation $b_j$ denotes signed integrals, not the width $b$ in §1.

On the $X$ arc put $\phi=(y-y_{\rm mid})/t$ using the midpoint of the two endpoint ordinates in the lift. Even with backtracking $|\phi|\le e_X/(2t)<0.88$, by the sum of the two distances in $y$ to the endpoints. Integrate the unit tangent test vector $(-\phi,\sqrt{1-\phi^2})$ along the arc. Integration by parts of $-\phi\,dx$ and a primitive for the $dy$ term yield
$$
e_X\ge ct+\frac{J_X}{t}-\frac{x_0+x_1}{2},
\qquad c=\int_{-1/2}^{1/2}\sqrt{1-z^2}\,dz .
$$
The same proof gives the $Y$ bound with $s$ and $J_Y$. On the seams use test vectors $(\sqrt{1-\mu^2x^2},\mu x)$ on $\gamma_0$ and $(\sqrt{1-\mu^2x^2},-\mu x)$ on $\gamma_1$. Thus
$$
\ell_0-\mu b_0\ge\int_0^{x_0}\sqrt{1-\mu^2x^2}\,dx,\qquad
\ell_1+\mu b_1\ge\int_0^{x_1}\sqrt{1-\mu^2x^2}\,dx .
$$
In the sum the two signed seam terms cancel the discrepancy between the $J$ integrals and actual areas. Let $Q\ge0$ be the sum of the four length-minus-test-integral errors. The remaining loss against $x_0+x_1$ from the two square roots is at most
$$
\frac{\mu^2(x_0^3+x_1^3)}{3(1+\sqrt{1-0.68^2})}
\ \le\ \frac{\mu^2(1+0.27^3)}{3(1+\sqrt{1-0.68^2})}\le0.20\mu^2 .
$$
Here each $x_j\in[0,1]$ and their sum is at most $1.27$. The available gain from the imbalance is
$$
(a-\delta)\left(\frac1t+\frac1s-\frac4H\right)
=(a-\delta)\frac{ts}{H}\mu^2\ge0.21\mu^2 .
$$
Finally $4\delta/H\le S/2$ by (4), $\delta<0.05$ and $H\ge1.731$. The result, including the nonnegative errors, is
$$
L\ge\Phi(H,a)+\frac S2+0.01\mu^2+Q+
\frac{A'_X-a+\delta}{t}+\frac{A'_Y-a+\delta}{s}. \tag{5}
$$
This completes (1) for the polygonal networks.

## 5. Limits and all equality cases

For clarity, a finite-perimeter partition on the cylinder has polygonal approximants converging in measure and in relative interface length. Here is one way to handle periodicity. Extend the labels periodically to $(0,1)\times(-H,2H)$ and use [Braides–Conti–Garroni, Theorem 2.1 and Corollary 2.4](https://arxiv.org/abs/2105.14530) for that rectangle with unit interface cost. Bounded finite labels make local $L^1$ convergence global. Pass to a fast subsequence and choose a generic $y_0\in(-H,0)$ such that at both $y_0,y_0+H$ the traces of the approximations converge in $L^1$ on the width interval, by Fubini. We can also avoid original perimeter mass and all polygonal edges parallel to these seams. The original slices there agree by periodicity. On the open period between them, relative length converges: use lower semicontinuity both there and on the two complementary strips, and total length convergence. Identify the seams; the added mismatch length tends to zero. Resolve high vertices locally by trivalent trees respecting the cyclic order, spread wall endpoints apart, and suppress edges between identical labels, as in the [polygonal reduction of batch 1453](../four-equal-areas-minimum-perimeter-1453/density.md). These last changes can have vanishing area and length cost since each network is finite. The resulting areas need only converge: their minima eventually exceed $0.577$ because $1/\sqrt3>0.577$. This proves (1) by continuity. Infinite length is irrelevant. Existence of a minimizer for fixed positive areas also follows from compactness and lower semicontinuity for finite-perimeter partitions on this bounded cylinder.

Suppose now that equality holds and apply the polygonal argument to such an approximating sequence. Pass to a subsequence with fixed branch, wall and label roles. In either transverse crossing branch the limit must have length $3$, with $S\to0$ if recoloring was needed. The convergence conclusion in [the crossing lemma](bands.md) and the vanishing recolored area in §3 then give exactly the strip cases.

In the remaining branch (5) forces $L=\Phi(H,a)$ in the limit, with $S,\delta,\mu,Q$ tending to zero and both $A'_X,A'_Y$ tending to $a$. Thus $t,s\to p=H/2$. The recoloring again changes vanishing area. We spell out why no other shapes survive this limiting argument.

Choose lifts with junction $0$ at a bounded ordinate. The two arcs and seams have bounded lengths and lie in a common bounded region, using the appropriate translate by $H$ for the last endpoint. After a subsequence their lengths converge and their constant-speed parametrizations on $[0,1]$ converge uniformly. For any of the four curves $\gamma$ of length $\ell$ with its unit test vector $V$, one has
$$
\int_0^1|\gamma'-\ell V|^2
=2\ell\left(\ell-\int_\gamma V\cdot d\gamma\right).
$$
The right side tends to zero, and the test vectors converge uniformly along the curves by the bounds in §4. Integrating therefore gives the limiting tangent equations. The seams are horizontal segments directed away from the wall, possibly of length zero at this stage. The outer arcs have strictly increasing ordinate since their lengths are nonzero and the vertical component of the test vector stays positive. They satisfy
$$
\frac{dx}{dy}=-\frac{y-y_{\rm mid}}{\sqrt{p^2-(y-y_{\rm mid})^2}},
$$
so both endpoints of each have the same horizontal coordinate. This common coordinate on the two arcs is $b=a/p-gp$ by the limiting area integrals, which converge by the displayed squared-error identity and uniform convergence. It is strictly positive, with the outer arcs strictly inside the far wall by §1.

The lifted disk boundaries, closed by their wall intervals, now converge to the two simple half-chain boundaries. The wall intervals converge as well: in each disk lift the appropriate copies of the seams are fixed by the outer arc endpoints, and the interval on the lifted wall is the segment between their starting points. Winding numbers of the closed curves are unchanged eventually at every point off the limiting boundaries by uniform convergence. This gives convergence of the two disks in area on a bounded region, and projection modulo $H$ preserves convergence. Hence only the stated half-chains occur in this branch. Conversely the constructed partitions realize equality under their listed conditions. This concludes the classification at the bound.

All decimal guards here are rational inequalities. Run the rational checker [check.py](check.py) without disabling assertions and compare [replay.txt](replay.txt). It checks constants, not the topological, measure-theoretic or geometric proofs.

