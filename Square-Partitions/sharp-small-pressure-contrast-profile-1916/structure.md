# Gate I. The boundary geometry of near-extremizers

This part proves a compactness and structure assertion for the [area-spread problem](theorem.md). No area derivative or sharp positive-pressure-width formula is used in this gate.

In the finite free planar unit-tension setting stated there, take any sequence of networks with
$$
      p_+/p_-\longrightarrow1,\qquad
      W=p_-^2(\max A_i-\min A_i)\le W_*+o(1),\qquad
      W_*=\frac\pi6-\frac1{4\sqrt3}.
$$
The number of faces, component count and relative locations may all be unbounded. Normalize lengths by multiplying by $p_-$ so that the rescaled bounded pressures, again denoted by $p_i$, lie in $[1,1+\delta]$ with $\delta\to0$. Write
$$
 B_i=p_-^2 A_i,\qquad b_i=\sqrt3 B_i,\qquad
 Z=\frac{\sqrt3\pi}6,\qquad \omega=\sqrt3 W_*=Z-\frac14 .
$$
Here $p_-$ in the area formula refers to the original minimum. Thus the range of the $b_i$ is at most $\omega+o(1)$. We use $9/10<Z<1$.

**Structural conclusion.** Eventually there is no nesting. If we select a connected component in each network, after taking a subsequence one of the following holds.

1. The component has a standard incidence type (disk, double, triple or six-petal flower). Up to rigid motions and relabelling it converges with the same incidences to a nondegenerate symmetric model. The flower may have a central offset $D$ anywhere consistent with its area bound.
2. It has the four-face rhombus topology, converging in the same sense to the common-pressure rhombus of [1904 §4](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md#4-sharpness-at-four-faces-and-on-arbitrarily-long-chains).
3. It has two consecutive exposed faces of types $(3,1)$ and $(4,1)$ as defined below. Their common middle neighbor $a$ is interior. The other middle neighbor of the $(4,1)$ is exposed. Their limiting contact data are the pair in (2) below with
$$
                      \frac1{10}<x<\frac12,\qquad y=0.              \tag{1}
$$
All contacts on this pair have **positive limiting length**, and the difference of their limiting areas in $b$-units is $\omega$. We make no compactness assertion about the entire component in this last case.

## 1. Inputs and notation

The [normalization estimate in 1901, §2, formula (2)](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#2-normalization-and-degree-control) gives $\sum B_i\le\pi N/(1-\delta^2)$ for $N$ bounded faces. This estimate, obtained from the linear and quadratic virial identities, does not require a small spread. Hence every $B_i$ is bounded above. We use the [geometric lemmas of 1901](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/geometry.md) with just this bound and $\delta\to0$, not the smaller spread assumed in its topology theorem. We recall their specific consequences:

* Eventually components are nonnested, every interior face has at least six sides, and any component with junctions has a cyclic exterior word (one letter per exterior arc). Bounded faces are joined by edge adjacency. For an exposed face let $d$ count edges against bounded faces and $t$ exterior arcs. Thus $1\le t\le d$, with multiplicities, and
$$
                     \sum_{\text{exposed faces}}(6-d-2t)\ge6 .
$$
A letter occurs $t$ times, but this sum counts a face once. At a seam between consecutive letters the other endpoint is exterior exactly when that seam is a one-edge run on each incident face. A run on a face is a maximal string of consecutive edges against bounded faces between exterior arcs.
* A face with three marks at bounded mutual intrinsic distances and enclosing a triangle of area bounded below has bounded intrinsic diameter. In particular this holds with two consecutive bounded, nonvanishing side lengths of curvature tending to zero, or for an exposed face with $d+t\le5$. We call a selected sequence of faces **bounded** when their Euclidean diameters are bounded above. Such faces have at most six sides eventually; a bounded interior face tends, after translation and subselection, to a supported convex equiangular hexagon with possibly zero step lengths. Area passes to the limit.
* The continuous potential is zero outside and equals $h_i=p_i|X-O_i|^2/2-D_i/(2p_i)$ on each face. On an interface with outward unit normal $\nu_{ij}$ from $i$ to $j$, $h_i=h_j$ and $g_i-g_j=\nu_{ij}$ for the gradients $g_i$. Exposed offsets are exactly $D_i=1$. For a bounded exposed face, the site and offset data of the face and all its neighbors are bounded after translation; its bounded-face neighbors are distinct. In the limit the contact toward $j$ has unit normal $O_j-O_i$ and signed distance $(1+D_i-D_j)/2$ from $O_i$. These limits also apply around a bounded interior face touching a bounded exposed face: the gradient of the interior face is bounded at the shared contact, hence on that whole face by its diameter, and across each of its edges by the jump formula. The same limiting contact calculation applies there.

Every use of a local limit allows choosing a face or contact along a subsequence and taking further subsequences for its finitely many marked data. Thus absence of any such limiting selection implies uniform eventual absence; no union of small errors over all faces will be needed.

For an exposed face with $d+t\le5$, the area table [1901 (4)](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#2-normalization-and-degree-control) reads
$$
 \begin{array}{c|c}
 (d,t)&\lim b\\ \hline
 (1,1)&4Z+3/4\\
 (2,1)&3Z+1\\
 (2,2)&2Z+3/2\\
 (3,2)&Z+7/4\\
 F=(3,1)& f(x)=2Z+5/4-x-x^2\\
 J=(4,1)& j(x,y)=Z+3/2-x-y-(x-y)^2 .
 \end{array}                                                       \tag{2}
$$
The parameters are limits of $(D_a-1)/2$ for the middle neighbor or neighbors in the run, starting from either end. At a transition $F,J$ they share $x$ at the common inner endpoint. The limiting lengths in units of $1/\sqrt3$, read along a run starting at the shared end, are
$$
 \begin{array}{l}
  F:\ 2-2x,\ 1+2x,\ 2-2x,\\
  J:\ 2-2x,\ 1+2x-2y,\ 1+2y-2x,\ 2-2y .
 \end{array}
$$
In particular $-1/2\le x\le1$ at $F$, and
$$
                     f(x)-j(x,y)=\omega+y(y+1-2x).                \tag{3}
$$
If bounded and $d+t=6$, all exterior lengths tend to zero. A five-edge run with middle parameters $x,y,z$ has limiting area
$$
             Q_5=7/4-x-x^2-y(1-2x)-z-(y-z)^2,                    \tag{4}
$$
by the same signed-height calculation in [1901 (8)](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#5-the-remaining-exterior-words). This identity does not require nonnegative parameters.

## 2. Two additional geometric tests

**One bounded seam on a six-sided face.** Suppose a face has six sides and a marked internal side whose length stays bounded above and away from zero. Then the face is bounded.

Otherwise take a subsequence with Euclidean (hence also intrinsic) diameter tending to infinity and convergent lengths in $[0,\infty]$ for the six sides. Some length must diverge since bounded boundary length bounds the Euclidean diameter. The total exterior turn tends to zero by [1901, geometric Lemma 1](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/geometry.md#1-signed-turning-on-few-sided-faces) and the six corner turns. Hence all exterior lengths vanish. Traverse from either end of the marked side, away from that side, up to the first other side of positive limiting length, finite or infinite. Mark also an initial subpiece of this next side of small fixed length. All intermediate lengths vanish. The two endpoints of the original side and the new mark have bounded intrinsic separations. By [geometric Lemma 2](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/geometry.md#3-noncollinear-marks-bound-the-diameter), their limiting positions must be collinear: otherwise the diameter is bounded. Since the intervening turns are $60^\circ$ at each junction with vanishing smooth turns, and the new subpiece has vanishing curvature, the first such side must be parallel in the limit to the marked one. The only possible index in either direction is three steps away. Therefore the four intervening sides all vanish, and only the opposite side can have diverging length. Its total signed smooth turn tends to zero, since all other sides have bounded lengths and vanishing turns. For one straight or circular arc with vanishing turn the chord-to-length ratio tends to one, contradicting the bounded distance of its endpoints along the rest of the boundary.

**A trapezoid at an $F,J$ step.** Suppose $x\ge1/2$, and that the face at the other end of $F$ in the word is $F$ or $J$ also. The common middle parameter of all three faces is $x$. The limiting area bound and (3) give $0\le y\le 2x-1$. For the other neighbor put $y'=0$ if it is $F$ (its next contact beyond the middle is exposed); if it is $J$, its other parameter also satisfies $0\le y'\le2x-1$. Interchange sides if necessary to have $y'\le y$, retaining a $J$ on the side with parameter $y$.

Write $s=x+1/2$. The common middle face $a$ is interior because its offset tends to $1+2x>1$. Its successive contacts against $F,J$ have limiting lengths $2s/\sqrt3,\ 2(s-y)/\sqrt3$, both positive since $s-y\ge3/2-x\ge1/2$. Thus $a$ is bounded by the three-mark criterion. The limiting six supports about $O_a$ give the inequalities of [1904, §2](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md#2-a-hidden-trapezoid-at-a-change-of-degree):
$$
 -X\le s,\quad -X\pm\sqrt3Y\le2s,\quad
 X+\sqrt3Y\le2(s-y),\quad X-\sqrt3Y\le2(s-y'),\quad X\le h.
$$
Indeed the three consecutive exposed neighbors have offset one, and the next contact on each side at the triple uses the next label in the corresponding run. The signed limiting length on the fourth line $X+\sqrt3Y=2(s-y)$ is $2(h+y)/\sqrt3$, hence $h\ge-y$; **strict** positivity is not needed. The trapezoid $-s\le X\le-y,\ \sqrt3|Y|\le2s+X$ is contained in all six half-planes and thus the limiting hexagon. Its area yields
$$
 \begin{aligned}
     \lim b_a&\ge(3s-y)(s-y),\\
     \lim b_a-j(x,y)&\ge 9/4-Z+(2x-2y+3)(2x-y-1)
                         \ge9/4-Z>\omega .
 \end{aligned}                                                     \tag{5}
$$
The first factor in the product is positive and the second nonnegative. Thus the configuration is impossible, including $x=1/2$ and $x=1$.

## 3. Excluding the small-area regime

Pass to a subsequence with $\max_i b_i\to b_{\max}$. Suppose
$$
                         b_{\max}\le3/2+\omega .
$$
There are no isolated circles, and the first four rows of (2) are too large. Thus the positive contributions to the Euler sum are exactly $+1$ from each $F$; $J$ contributes zero. Call the remaining exposed faces **high**, meaning $d+t\ge6$. For every selected $F$,
$$
                s=x+1/2\ge0,\qquad s^2=2Z+3/2-f(x)
                       \ge 2Z-\omega=Z+1/4>1 .
$$
In particular $x>1/2$. Two consecutive $F$ faces share the same middle neighbor $a$, with adjacent limiting lengths $2s/\sqrt3$ at $a$. The three-mark criterion gives boundedness and the rhombus bound from [1901, §3](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#3-the-small-area-alternative-is-impossible) gives
$$
                \lim b_a\ge2s^2\ge 2Z+1/2>3/2+\omega .
$$
Hence no two $F$ are consecutive, and by (5) an $F$ cannot lie between two $J$ either.

At an $F$ with one $J$ neighbor, we need a positive seam at the *other*, high neighbor. Here $0\le y\le2x-1$ as before, and $a$ is bounded by the same two adjacent lengths used in (5). Its limiting hexagon contains the parallelogram generated by those two sides. Explicitly take unit directions $u_m$ at angles $m\pi/3$, the first three vertices $0,Lu_0,Lu_0+Mu_1$ with $L=2s/\sqrt3,M=2(s-y)/\sqrt3$. The point $Mu_1$ is left of or on the first two directed lines. For sides 3 and 4 subtract their initial points: the displacements are $-Lu_0$ and $-Lu_0-\ell_3u_2$. For sides 5 and 6 subtract their terminal points: the displacements are $Mu_1+\ell_6u_5$ and $Mu_1$. Here $\ell_j\ge0$ are the limiting lengths. The corresponding determinants against $u_2,u_3,u_4,u_5$ are nonnegative. Thus
$$
                           \lim b_a\ge2s(s-y).
$$
If $x=1$ then $0\le y\le1$, $\lim b_a\ge3/2$ and $j(1,y)=Z-1/2+y-y^2\le\omega$. This contradicts $3/2>2\omega$. So $x<1$ in every such local limit, and the seam to the high neighbor has positive limiting length $2(1-x)/\sqrt3$.

We can now pay for every $F$ in the Euler sum without assuming a degree bound. Assign its unit to its sole high neighbor if the other is $J$, and split it equally if both neighbors are high. The aim is a received total at most $d+2t-6$ at each high face.

* For $t\ge2$, a run receiving a charge must have length at least three. A singleton seam would have two exterior endpoints. A two-edge run would make the third label at the inner endpoint of the charged seam exposed, because it is the other end neighbor of that run; this would give $x=0$ at the $F$. Each run of length $r\ge3$ receives at most two units, one per end, hence at most $r-1$. The total is at most $d-t\le d+2t-6$.
* For $t=1,\ d\ge6$ the budget is at least two, again sufficient.
* For $t=1,\ d=5$ the budget is one. Failure would require two flanking $F$ and at least one full charge. If selected along a subsequence, the full charge provides the marked bounded positive seam above. The six-side test in §2 makes this face bounded. Its five-run middle parameters in (4) are $x,y,z$ with $x,z>1/2$ from the two flanking corners. Its central edge has limiting length $(1+2y-2x-2z)/\sqrt3\ge0$, so $y>0$. Consequently
$$
       f(x)-Q_5=2Z-1/2+y(1-2x)+z+(y-z)^2
                   \ge 2Z-3/4>\omega,                             \tag{6}
$$
since $x\le1$ and $(y-z)^2-(y-z)\ge-1/4$. This rules out a failure.

Hence eventually every charge is paid. The Euler sum would be nonpositive, a contradiction. This proves
$$
                  b_{\max}>3/2+\omega,\qquad
                     \liminf\min_i b_i>3/2 .                       \tag{7}
$$

## 4. The remaining words, including repeated exterior contacts

By (7) the [minimum comparison of 1901, §4](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#4-comparing-offsets-without-an-a-priori-diameter-bound) now applies verbatim. That argument uses just a lower limiting minimum area strictly greater than $\sqrt3/2$ in $B$-units, the geometric lemmas and the pressure limit. Thus $\max h=0$ eventually and $\min_i q_i\ge1-o(1)$ where $q_i=D_i/p_i$. In particular every exposed face is in the closed disk of radius $1/p_i$ about its site. All exposed faces now have $d+t\le6$, distinct bounded neighbors and nonnegative limiting middle parameters.

We will also use this stronger separation: **no interior face can have $D_i\to1$**. For if it did, $|g_i|^2=p_i(q_i+2h)\le1+o(1)$ on the whole face, so it would be bounded. On every contact
$$
       2g_i\cdot\nu_{ij}
       =1+(1-p_j/p_i)|g_i|^2+p_j(q_i-q_j)\le1+o(1).
$$
Its limiting straight hexagon would fit in the regular hexagon of inradius $1/2$ centered at the limiting site, giving $\lim b_i\le3/2$ against (7). Thus a limiting middle parameter zero entails that the corresponding neighbors are eventually exposed, not merely close in offset.

On exposed faces of six sides the possible run lengths and limiting areas are:
$$
 \begin{array}{c|c}
 5& Q_5\le2\\
 1,3&2-x-x^2\le2\\
 2,2&2\\
 1,1,1&9/4 .
 \end{array}                                                       \tag{8}
$$
In the first row $0\le x\le1$ by the first length, $y\ge0$, so $Q_5\le7/4-x-x^2+y-z-(y-z)^2\le2$. The other rows are the run sums [1901 (8)](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#5-the-remaining-exterior-words).

Consider first the small degrees on a selected component with junctions.

* A $(1,1)$ meets only a singleton run. All candidates other than the same type are too small by more than $\omega$, by (2) and (8). Thus it forces the double.
* A $(2,2)$, in the absence of that case, would force all limiting $b$ on the component to be at least $Z+7/4$ because $2Z+3/2-\omega=Z+7/4$. This excludes $J$ and (8). A $(2,1)$ similarly forces $b\ge2Z+5/4$, excluding also $(3,2)$. Here and below such bounds mean **every selection in the component** after taking limits.

For clarity, if either $(2,2)$ or $(2,1)$ occurs, every bounded face is exposed. Indeed (apart from $F$) the remaining exposed faces have runs of length at most two, so their bounded neighbors are all exposed. Each maximal string of $F$ letters in the outer word touches a different type at an end. At the change, the seam with just one exterior endpoint meets a two-edge run on the other face, and the third opposite label is therefore exposed. This is precisely the middle neighbor at $F$. It propagates down the entire string at the inner ends of the successive shared seams. This propagation concerns actual labels, not limiting values along an unbounded string. The bounded adjacencies are connected.

The bounded-face adjacency graph is now simple and outerplane: delete the exterior vertex from the spherical dual and use the resulting face as outside. It is connected with minimum degree at least two. There is a vertex of degree two that is **not** a cut vertex. To see this, take an end block if the graph has a cut vertex. An edge end block would give degree one. A 2-connected outerplane block has all its vertices in order on a simple boundary cycle; complete its noncrossing diagonals to a triangulation. At least two vertices are ears by the tree of triangles (any two will do for a triangle), so at least one is not the attachment. Without a cut vertex we have two such ears. A $(2,2)$ vertex cannot serve: each incident edge has both ends exterior in the original network, so its dual edge is incident to the outer face on both sides after deletion, hence is a bridge. Such a degree-two vertex is a cut vertex. The non-cut ear must therefore be $(2,1)$.

Consequently there is a $(2,1)$ and there can be no $(3,2)$. A $(2,2)$ could meet only another $(2,2)$ by singleton runs, impossible on this component. Thus all bounded vertices have degree two or three, each occurs once on the exterior cycle, and all contacts are among these vertices or with the exterior. If there are $n$ bounded faces, there are $3(n-1)-n=2n-3$ bounded adjacencies by Euler. The exterior word is a simple cycle through these vertices, so at least two are ears and $4n-6\le3n-2$. This gives $n=3$ or $4$, necessarily the triangle or the quadrilateral with one diagonal, respectively. In the latter case two degree-two faces meet the same pair of degree-three faces and lie on opposite sides in the dual. All bounded lengths and exterior turns in the limit are positive by the run formulas with zero parameters. The exterior sites and the two equilateral triangles at the ends of the diagonal determine the limiting rhombus of 1904; the two opposite third sites use opposite normal turns. The endpoint heights then determine all vertices and the exterior arcs. The corresponding double and triple limits are the symmetric ones as in [1901, §6](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#6-nondegeneracy-and-component-accounting).

## 5. Finding a controlled change of degree

We may now assume $(1,1),(2,1),(2,2)$ are absent. There must be an $F$ by the Euler sum. If the entire exterior word is $F$, the common middle label propagates all the way around it and is interior. These contacts already form a full cycle on that face: at each end they meet the next contact in order. All bounded adjacencies are accounted for. The central face has at least six sides and, since its sides have bounded lengths from the exposed neighbors, at most six by the turning formula $2\pi\ge s(\pi/3-O(\delta))$ for $s$ sides. The flower limit is therefore as in [1901, §§5–6](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/theorem.md#5-the-remaining-exterior-words), with
$$
 \frac{7\sqrt3}{12}|D^2-D_*^2|\le W_*,
 \qquad D_*^2=\frac{2(3\sqrt3+2\pi)}{7\sqrt3}.
$$
This still excludes both $D=0$ and $D=3$. Arcs in all the standard limits converge, for example by parametrizing proportionally to arclength.

Suppose the word is not entirely $F$. No $F$ can be next to a six-sided face:

* singleton runs cannot receive its seam;
* a two-run would force $x=0$ at $F$, and $2Z+5/4-2>\omega$;
* at a three-run the shared first middle parameter gives difference $2Z-3/4>\omega$;
* at a five-run use (6), since all parameters are now nonnegative.

There cannot even be a selection of $F$ with limiting parameter $x=0$. Otherwise every limiting $b$ on the component is at least $f(0)-\omega=Z+3/2$. This excludes (8). Any $J$ must have **both** middle parameters tending to zero, hence those neighbors are exposed by §4. Uniformity over all $J$ follows by selecting a violating $J$ if necessary. A transition from $F$ to $(3,2)$ uses a two-run and exposes its middle neighbor as well. Thus every maximal string of $F$ has exposed middle neighbors by the same actual-label propagation. All bounded faces would be exposed and the bounded dual would be a simple outerplane graph with minimum degree at least three, impossible by the ear argument above.

It follows that all changes out of strings of $F$ are to $J$, since a neighboring $(3,2)$ would force parameter zero. Select such a step. Its $x>0$, its other neighbor at the opposite end of $F$ is $F$ or $J$, and (5) excludes $x\ge1/2$. By (3) with $y\ge0$ this forces $y=0$; hence this other middle neighbor at $J$ is actually exposed eventually.

Finally $a$ with parameter $x$ is interior and bounded by the two positive consecutive contact lengths at $F,J$. All six supports about its site are at signed distances at most $1/2+x$, since the neighboring offsets have lower limit at least one. Consequently
$$
       6(1/2+x)^2\ \ge\ \lim b_a\ \ge\ f(x)-\omega
                              =Z+3/2-x-x^2 .
$$
Equivalently $7x(x+1)\ge Z$, giving $x>1/10$. This proves (1). In (2) all lengths at this pair are now strictly positive, as are the two exterior turns $2\pi/3,\pi/3$. The areas differ by $\omega$ in $b$-units. The structural conclusion follows.
