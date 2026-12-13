# A pressure gap for finite planar clusters of nearly equal areas

**Abstract.** In finite free planar equilibrium clusters the combination of small global pressure spread and small normalized area spread restricts the entire network, uniformly in the number of faces. Only four component topologies can occur, and distinct types cannot coexist. In particular, at exactly equal areas, bounded pressures are either identical or separated in ratio from one by an absolute positive constant. No stability, minimizing, connectivity or one-contact assumption is imposed.

## 1. Statement

Consider the plane, with no walls or periodic identifications. Take a compact nonempty finite embedded network of positive-length circular arcs and segments meeting at trivalent $120^\circ$ junctions, allowing isolated circles and no other intersections or contacts. Each face is a connected complementary component, not a union with a common label. Each edge has distinct faces on its two sides. Use unit tensions, pressure zero outside, positive pressures $p_i$ on the bounded faces and directed curvature equal to left pressure minus right pressure. In particular every bounded complementary face is included. Write $A_i$ for its area. Define
$$
 p_-=\min_i p_i,\quad p_+=\max_i p_i,\quad
 W=p_-^2(\max_i A_i-\min_i A_i),\qquad
 c=\frac{\pi}6-\frac1{2\sqrt3}.
$$

**Topology theorem.** For every fixed $0<\eta<c$ there is $\epsilon_\eta>0$ such that
$$
                  \frac{p_+}{p_-}\le 1+\epsilon_\eta,\qquad
                  W\le c-\eta                                     \tag{1}
$$
force all components to be nonnested and of a **single** one of the four following types:

* one circular face;
* the double, two bounded faces with a common edge;
* the triple, three bounded faces meeting at one junction;
* the six-petal flower, one interior hexagonal face and six cyclically arranged exposed faces meeting it.

These are the plane incidences of the [four equal-pressure models](../equal-area-equal-pressure-classification-1888/theorem.md), not assertions of symmetry when the pressures differ. The ratio in (1) is **global**, not an adjacent-jump bound. There is no dependence on the number or diameters of faces or components. The proof is by compactness, not a numerical value of $\epsilon_\eta$ or a claim that $c$ is sharp.

**Compactness conclusion.** In any sequence satisfying the area bound in (1) with $p_+/p_-\to1$, dilate each whole network by $p_-$. Select any one component from each. After taking a subsequence, rigid motions and relabelling, the selected components converge with their incidences, junctions and arcs to a nondegenerate model of unit pressure. The possible limits are the disk, symmetric double, symmetric triple, or the regular flower with central offset $0<D<3$ as in the [model formulas](../equal-area-equal-pressure-classification-1888/theorem.md#3-the-forced-flower). For the latter,
$$
       (7\sqrt3/12)|D^2-D_*^2|\le c-\eta,\qquad
       D_*^2=2(3\sqrt3+2\pi)/(7\sqrt3).
$$
This describes convergence componentwise; separated components need not have bounded relative locations.

**Equal-area corollary, with a separate local argument.** There is an absolute $\epsilon_*>0$ such that, if all bounded face areas agree and $p_+/p_-\le1+\epsilon_*$, then all bounded pressures agree **exactly**. Hence the only examples in that range are the [equal-area, equal-pressure models](../equal-area-equal-pressure-classification-1888/theorem.md) or disjoint congruent copies of one of them. The [local uniqueness proof](local.md) is needed for this corollary: the topology theorem by itself would give only the incidences. The result is not for connected components of one label whose areas are merely constrained in aggregate.

## 2. Normalization and degree control

It suffices to prove the asserted eventual conclusions in any sequence with $\delta=p_+/p_--1\to0$ and $W\le c-\eta$. Normalize as above so every bounded pressure is in $[1,1+\delta]$, and still use $p_i$ for the normalized pressures. The normalized areas $B_i=p_-^2 A_i$, using the original $p_-$, obey a common upper bound. Here and below a selection of exceptional faces or components is permitted whenever passing to subsequences.

Indeed the [linear and quadratic virial identities](https://github.com/blakestone-x/math/blob/a12798dad177967eb35f87f0b4eb6b7427e53fc3/Square-Partitions/planar-equilibrium-quadratic-virial-1763/theorem.md) give
$$
 (1-\delta^2)\sum_i B_i\le\sum_i p_i(2-p_i)B_i
                   \le \sqrt3 V/4 + P_0/2\le \pi N .              \tag{2}
$$
Here $V=2(N-C)$ counts the junctions for $N$ bounded faces and $C$ components, and $P_0$ is exterior length. For clarity, total length $P=2\sum_i p_i B_i$ and $\sum_i p_i^2 B_i+\sqrt3 V/4=\frac12\sum_i p_i P_i\ge P-P_0/2$ for face perimeters $P_i$. Turning on the outermost components gives $P_0\le 2\pi C+\pi V/3$, since their smooth curvature is at least one. These formulas include isolated circles and possible nesting, as in the [component accounting](https://github.com/blakestone-x/math/blob/2fdf335121ecde42faf6ab5fafc8d10b380a579d/Square-Partitions/planar-cluster-depth-pressure-jump-1870/theorem.md#2-the-size-bound-area-controls-the-gradient). Thus (2) bounds the mean, and the spread assumption bounds each area.

Apply [the geometric lemmas](geometry.md). Eventually there is no nesting, every interior face has at least six sides, and on each component with junctions
$$
                   \sum_{\rm exposed}(6-d-2t)\ge6 .               \tag{3}
$$
Here $d$ counts contacts to bounded faces and $t$ the exterior arcs of an exposed face. They are counts of edges, not distinct labels. Each $(d,t)$ with $d+t\le5$ has bounded diameter, with the contact formulas of [the boundary calculation](../equal-area-equal-pressure-classification-1888/local.md) valid in the limit. All uses of limits are on selected faces and their named incidences, with subsequences taken as necessary. In particular a forbidden local pattern is uniformly absent eventually, since otherwise one could select occurrences.

We use $Z=\sqrt3\pi/6$ and work with areas multiplied by $\sqrt3$, so
$$
                    \sqrt3 c=Z-1/2.
$$
The possible small degrees have the following limiting values:
$$
 \begin{array}{c|c}
       (d,t)& \sqrt3 B \\ \hline
       (1,1)&4Z+3/4\\
       (2,1)&3Z+1\\
       (2,2)&2Z+3/2\\
       (3,2)&Z+7/4\\
       (3,1)&2Z+5/4-x-x^2\\
       (4,1)&Z+3/2-x-y-(x-y)^2
 \end{array}                                                        \tag{4}
$$
For the last two types $x$ and $y$ are the limiting middle offsets $(D_a-1)/2$ in order along the run of bounded contacts, reversed when convenient. For $(3,1)$ the lengths enforce $-1/2\le x\le1$ in the limit. If the two types meet consecutively on the outer walk, they share $x$ from the opposite third face, so
$$
   \sqrt3(B_{3,1}-B_{4,1})=
         Z-\tfrac12+(y-x+1/2)^2+x(1-x).                            \tag{5}
$$
In particular for $x\ge0$ such a transition is forbidden by the fixed margin in (1).

## 3. The small-area alternative is impossible

Pass to a subsequence on which $\max_i B_i\to b$. Suppose
$$
                            b\le\sqrt3/2+c .
$$
No isolated circle can occur, and the first four lines of (4) are too large. Thus (3) requires faces of type $(3,1)$, called corners in this paragraph. At any selected such corner the limiting number $s=x+1/2$ satisfies
$$
         s\ge0,\qquad s^2/\sqrt3=\pi/3+\sqrt3/2-B_{3,1}
                          \ge\pi/3-c .
$$
Thus $x>0$, ruling out a neighboring $(4,1)$ by (5).

There also cannot be two consecutive corners. The other endpoint of their shared seam is a triple with a common third face $a$, the middle contact for both. Each of its two sides there has limiting length $L=2s/\sqrt3$ by the three-contact formula. The positive lower bound and finite upper bound allow [Lemma 2](geometry.md#3-noncollinear-marks-bound-the-diameter) at $a$, regardless of its initial number of sides. Since $x>0$, the face $a$ is not exposed. Thus it has a limiting convex six-sided walk with successive directions $60^\circ$ apart, allowing some zero lengths.

That hexagon contains the rhombus formed by the two consecutive sides of length $L$. In coordinates write $u_j=(\cos(j\pi/3),\sin(j\pi/3))$ and take the three vertices to be $0,Lu_0,L(u_0+u_1)$. The fourth rhombus point $Lu_1$ is in all six supporting half-planes. It is to the left on the first two sides; relative to the third starting vertex its displacement is $-Lu_0$, with nonnegative determinant against $u_2$. Relative to the fourth starting vertex subtract also a nonnegative multiple of $u_2$, giving nonnegative determinant against $u_3$. On the last two sides use the endpoints instead: the displacements are $Lu_1$ plus a nonnegative multiple of $u_5$, and $Lu_1$, respectively, giving nonnegative determinants against $u_4,u_5$. These six inequalities suffice since the limiting walk is convex and contains the nondegenerate initial triangle; redundant zero-length sides may be ignored. Hence
$$
        \lim B_a\ \ge\ \tfrac{\sqrt3}2L^2=2s^2/\sqrt3
          \ \ge\ 2(\pi/3-c)>\sqrt3/2+c .
$$
This contradicts the bound on $b$.

In the cyclic word of exterior arcs, every corner must therefore be followed by a face with $d+t\ge6$. Such a face contributes $6-d-2t\le-t$ to (3), paying at least one negative unit per occurrence. Each corner contributes one positive unit and has a distinct successor occurrence. All other contributions are nonpositive. This contradicts (3) and proves
$$
                               b>\sqrt3/2+c .                      \tag{6}
$$

## 4. Comparing offsets without an a priori diameter bound

By (6) and the spread assumption, the lower limit of the minimum area is strictly greater than $\sqrt3/2$. We claim
$$
  \min_i D_i/p_i\ge1-o(1),\qquad M=\max h=0\ \text{eventually},     \tag{7}
$$
where $h$ is the continuous potential of [§4 of the geometric lemmas](geometry.md#4-local-passage-to-straight-contacts). The maximum includes the exterior where $h=0$.

Write $q_i=D_i/p_i$, so $|g_i|^2=p_i(q_i+2h)$ on its face. If $M>0$, a maximizing point is at an internal junction and some incident gradient there has squared norm at most $1/3$. Here is a direct justification. At such a maximum the incident gradients have zero in their convex hull; otherwise a direction would increase every incident polynomial. This follows by Taylor expansion on the incident sectors, independently of which contains the chosen direction. An open face is impossible by strict convexity. On a smooth internal seam, convex cancellation and the normal jump would give $g_i=t\nu$ with $0\le t\le1$. Along this seam the second derivative of $h$ would be $(1-t)p_i+tp_j>0$, also impossible. At a triple the three gradients have pairwise distances one. For weights $\lambda_i$ giving a convex combination zero their weighted squared norms sum to $\sum_{i<j}\lambda_i\lambda_j\le1/3$. Thus if $M>0$,
$$
                      \min q_i+2M\le1/3 .
$$

If $\min q_i\le1-\alpha$ on a subsequence for any fixed $\alpha>0$, a minimizing label $i$ is interior since every exposed $D_j=1$. Even when $M$ is large, the preceding inequality for $M>0$, or the immediate bound when $M=0$, gives $|g_i|^2\le1+\delta$ on the whole minimizing cell. Consequently its diameter is bounded. Along its contacts the exact normal identity yields
$$
     2g_i\cdot\nu_{ij}=1+|g_i|^2-|g_j|^2
              =1+(1-p_j/p_i)|g_i|^2+p_j(q_i-q_j)\le1+o(1).
$$
Translate by $O_i$. The limiting straight hexagon of this cell has its six supporting constants at most $1/2$, hence fits in the regular hexagon of inradius $1/2$, area $\sqrt3/2$. This contradicts the lower bound on the minimum area. The first part of (7) follows; it rules out $M>0$ by the same maximum argument.

Every exposed face now satisfies $|g_i|\le1$, so all exposed diameters are bounded by two. In particular all exposed labels have $d+t\le6$ eventually. For every bounded neighbor of such a face, all limiting middle parameters are nonnegative by (7).

## 5. The remaining exterior words

We record the limiting table even when some **exterior lengths go to zero**. A run of $r$ bounded contacts between consecutive exterior arcs (or from one exterior arc back to itself) contributes $Q_r$ to $\sqrt3 B$ in addition to the total exterior part $(6-d-t)Z$. With $x,y,z$ the successive middle parameters in that run, all nonnegative, the contributions are
$$
 \begin{aligned}
 Q_1&=3/4,& Q_2&=1,\\
 Q_3&=5/4-x-x^2,& Q_4&=3/2-x-y-(x-y)^2,\\
 Q_5&=7/4-x-x^2-y(1-2x)-z-(y-z)^2 .
 \end{aligned}                                                     \tag{8}
$$
Indeed a one-edge run has both endpoints exterior. For $r\ge2$ the end neighbors are exposed. Put $x_1=x_r=0$ and let $x_2,\ldots,x_{r-1}$ be the listed parameters. In units of $1/\sqrt3$ the lengths are $2-2x_2$ and $2-2x_{r-1}$ at the ends, and $1+2x_j-2x_{j-1}-2x_{j+1}$ in the middle, by the signed endpoint formula. Multiply these lengths by $(1/2-x_j)/2$ and sum as in Green's formula to get (8). In particular $x\le1$ by the first end length when $r\ge3$. Hence
$$
            Q_5\le 7/4-x-x^2+y-z-(y-z)^2\le2 .
$$
For $d+t=6$, the possibilities are a run of five, two runs of lengths $1,3$ or $2,2$, and three single runs. Their areas in these units are at most $2,2,2,9/4$, respectively.

Read the cyclic exterior word on a component with junctions. A $(1,1)$ or $(2,1)$ face forces all exposed faces to be of the same type as itself: in (4) and (8), all other types differ in limiting area by at least $Z-1/2$ from the selected value, in the $\sqrt3$ units. In these two cases every contact has an exterior endpoint so all bounded faces are exposed. A connected graph of degree one gives the double. In degree two the two bounded neighbors meet at the inner endpoint and are themselves adjacent, forcing the triple. These arguments use the non-repetition of bounded neighbors on compact exposed faces established in the geometric lemmas.

Otherwise (3) requires a $(3,1)$ face. Consider any transition from such a face to a different one on the exterior cycle. The shared seam has just one exterior endpoint, so the other run has length at least two. Its possibilities exhaust as follows.

* For $(4,1)$ use (5).
* For $(3,2)$ or two runs of length two, the run meeting this seam has length two. The opposite third label is exposed, so the $(3,1)$ parameter $x=0$. Its limiting area $2Z+5/4$ exceeds $Z+7/4$ and $2$ by at least $Z-1/2$.
* For runs of lengths $1,3$ the common seam is at the end of the three-run. The same middle parameter occurs there as in the $(3,1)$ face. Thus the difference is $2Z-3/4$.
* For a run of five, the first middle parameter is again shared. The difference is
$$
           2Z-1/2+y(1-2x)+z+(y-z)^2\ \ge\ 2Z-3/4
$$
by $0\le x\le1$, $y\ge0$.

Every difference contradicts (1). Therefore every exposed label has type $(3,1)$. Successive such labels share their middle neighbor as in the [flower reconstruction](../equal-area-equal-pressure-classification-1888/theorem.md#3-the-forced-flower). The same single interior face contacts every exposed label, and the known contacts already make a full cycle around it: its consecutive edges against the exterior letters meet pairwise in their cyclic order at the inner ends of the shared seams. There is no further label by connectedness of bounded adjacencies. Each of those interior edges has bounded length from the exposed side, so the corner count on that central face is at most six eventually by its turning formula. It is at least six by (3)'s interior bound. This is the flower topology.

## 6. Nondegeneracy and component accounting

The disk has radius tending to one. For the double and triple, the limiting straight lengths in §5 are $\sqrt3$ and $2/\sqrt3$, respectively, and the exterior arcs have limiting turns $4\pi/3$ and $\pi$. The site equations and incident tangent signs therefore give the symmetric models in [the equal-pressure theorem](../equal-area-equal-pressure-classification-1888/theorem.md). For the flower, with its bounded number of bounded-length edges, the same limiting site equations give the regular flower coordinates, initially allowing $0\le D\le3$. Specifically, the central normals are six unit directions $z_k$ separated by $\pi/3$, and the seam endpoints are $D(z_k+z_{k+1})/3$ and $z_k+z_{k+1}$ after centering. The area difference between center and petals is $(7\sqrt3/12)|D^2-D_*^2|$ in absolute value, by the [flower area calculation](../equal-area-equal-pressure-classification-1888/gap.md#components-and-the-remaining-degree-of-freedom), continuous also at the endpoints. Thus the area bound in (1) keeps $D$ strictly inside $(0,3)$ with room to spare. These limits of endpoints, tangent signs, lengths and curvatures give convergence of parametrized arcs, for example proportionally to arclength on each edge.

Finally the limiting component means are the four values in [the classification table](../equal-area-equal-pressure-classification-1888/theorem.md), regardless of the limiting flower parameter. The least difference between distinct rows is greater than $c$. If components of different types could coexist for arbitrarily small $\delta$, select two such components and pass to limits for both. Their means would violate the global spread assumption. This proves the assertions also when the number and separation of the components are unbounded. A failure of any uniform threshold in (1) would have provided precisely a sequence of exceptions with $\delta\to0$.

[Geometric lemmas](geometry.md) · [Equal-area local gate](local.md) · [Literature and exact tests](sources.md)
