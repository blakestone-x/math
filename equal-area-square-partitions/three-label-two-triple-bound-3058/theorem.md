# Three prescribed areas: no more than two triple points, without a mass floor (3058)

## Statement

Take \(W\ge1\) and three arbitrary positive areas
\[
                  0<m\le n\le l,\qquad m+n+l=W .
\]
In \(Q=(0,W)\times(0,1)\), minimize \(L=\tfrac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions with those areas, up to null sets. The walls are free and internal interfaces count once. No label is assumed connected. For a different short side divide all areas by its square and lengths by the side.

Define
\[
 u=\min(1,\sqrt{\pi m}),\qquad v=\min(1,\sqrt{\pi n}),\qquad
 w=\min(1,\sqrt{\pi(m+n)}).
\]
**Theorem.** For every minimizer, the number \(N\) of interior triple points in its regular representative satisfies
\[
 4\sqrt3\,N\ \le\ \frac{(2u+v-w)^2}{m}+\frac{v^2}{n}+\frac{w^2}{l}
               \ \le\ 6\pi <12\sqrt3 .                             \tag{1}
\]
In particular **\(N\le2\)**. If \(m+n\le1/\pi\) and \(n/m\le64/25\), then \(N\le1\).

The following are necessary topology restrictions, not a classification of which possibilities attain the minimum. A component means a component of the internal interface graph, including wall tips but no wall segments.

* If \(N=0\), only straight spans and corner quarters are possible. A span is a segment perpendicular to two opposite walls; a quarter is a quarter-circle centered at a corner with tips on the adjacent sides.
* If \(N=1\), the branched part is a Y with three wall tips. If \(N=2\), it is either two separate Ys or one five-edge tree with two triples joined by one edge and two wall tips at each triple. In both cases all additional components are quarters. In the five-edge tree the two sectors between the paired leaf arms at the respective triples have the **same label**.
* Among **all** components touching only two adjacent walls there are at most two, counting each such Y or tree as one component and including all quarters. If there are two, their infinitesimal area transfers under corner dilation are linearly independent. At most one component meeting opposite walls is possible when \(N>0\).

These conclusions allow repeated labels. In particular the bound two does not assert that either two-junction type actually minimizes. Earlier analyses such as [3046, §2][3046] obtain one-junction bounds in restricted mass ranges. The point here is a uniform reduction that remains valid as one or both smaller areas tend to zero.

## 1. Individual floors, including the largest label

Use [2673] for existence and a finite regular representative with straight or circular interfaces, \(120^\circ\) triples of three different labels, perpendicular open-side tips away from corners, and pressures shared by the different chambers of one label. Write \(\lambda_i\) for the entire relative perimeter of a label of area \(a_i\). Then
\[
        \lambda_i\ge\min(1,\sqrt{\pi a_i},\sqrt{\pi(W-a_i)}).        \tag{2}
\]
Here is the trace argument, as in [3046, §2][3046] but without a lower area hypothesis. Suppose \(\lambda_i<1\). Orient that label's boundary with the label on the left. At each interior triple where it occurs there is one incoming and one outgoing edge. Thus its interior interfaces split into closed curves and paths ending on the walls, retaining the wall portions of the boundary separately. No path spans opposite walls. Replace each path by the wall segment between its ends on the same wall, or the two wall segments through the common corner on adjacent walls. Drop closed curves. The new integer boundary chain is supported on the rectangle boundary and is closed, hence is an integer \(j\) times its full traversal.

Each replacement changes signed area by at most \(s^2/\pi\) for path length \(s\). Reflect the path across its endpoint wall or both adjacent walls, reversing orientation with each reflection. The closed reflected chain has twice or four times the length and corresponding signed area change, respectively: the wall replacements cancel. Use the bound \(d^2/(4\pi)\) for the absolute signed area of a closed curve of length \(d\), valid also with self-intersections by applying periodic Wirtinger and Cauchy to its mean-centered arclength Green integral. The same bound suffices for a dropped closed curve. Thus
\[
   \min(a_i,W-a_i)\le |a_i-jW|\le\lambda_i^2/\pi ,
\]
as required. The case \(\lambda_i\ge1\) is immediate.

For \(m,n\), the complements have area at least the labels themselves. For \(l\), note \(l\ge W/3\ge1/3>1/\pi\), while \(m+n\) need not be at least \(1/\pi\). Consequently
\[
        \lambda_m\ge u,\quad \lambda_n\ge v,\quad \lambda_l\ge w,
        \qquad 0<u\le v\le w\le1.                                  \tag{3}
\]
Subscripts distinguish the assigned labels even at equal areas.

## 2. A matching length budget

We claim \(L\le u+v\). There are three comparisons:

* \(n\le1/\pi\): use quarters of radii \(2\sqrt{m/\pi}\), \(2\sqrt{n/\pi}\) in diagonally opposite corners. Each radius is at most \(2/\pi<1\) and their sum is at most \(4/\pi<\sqrt2\le\sqrt{1+W^2}\). The quarters fit disjointly. Their internal lengths are \(u,v\).
* \(m<1/\pi<n\): take the smaller quarter in the lower left corner and a vertical span at abscissa \(m+n<W\). The radius is strictly below this abscissa since \(m+n>m+1/\pi\ge2\sqrt{m/\pi}\). The remaining area left of the span is \(n\) and the right area is \(l\). The cost is \(u+1\).
* \(m\ge1/\pi\): the two vertical strip cuts at \(m,m+n\) cost \(2=u+v\).

At \(n=1/\pi\) use the first comparison, at \(m=1/\pi\) the last one also works. These are feasible configurations, not assumptions on the minimizer. By (3) and \(\sum_i\lambda_i=2L\), the excess over the three floors satisfies
\[
 0\le\sum_i(\lambda_i-f_i)\le E:=u+v-w\le u,\qquad (f_m,f_n,f_l)=(u,v,w).  \tag{4}
\]

## 3. The pressure count and an imbalance condition

The weighted pressure identity [2671, (1)][2671] applies to the connected geometric chambers by [2673]. Group by label, writing \(Q_i\) for each pressure minus the area-weighted mean, so \(\sum_i a_i Q_i=0\). With \(X,Y\) the total integrals of the two squared normal components along all interfaces, \(X+Y=L\) and
\[
 \frac{XY}{W}=\sum_i a_i Q_i^2-\frac12\sum_i\lambda_i Q_i
                +N\frac{\sqrt3}{4}.
\]
Subtract \(2La_i/W\) from each \(\lambda_i\) in the linear term. Completing squares and using \(XY\le L^2/4\) gives
\[
                       4\sqrt3 N\le\sum_i\lambda_i^2/a_i .           \tag{5}
\]
Indeed the centered squared terms give a lower bound
\(-(\sum_i\lambda_i^2/a_i-4L^2/W)/16\) for the first two terms on the right.

Maximize the last sum in (5) over the simplex (4). It is increasing in each coordinate and convex, so putting all of \(E\) at a single index suffices, including \(E=0\). The increment at index \(i\) is \(2Ef_i/a_i+E^2/a_i\), largest at \(m\). For this, \(f_i/a_i\le\min(1/a_i,\sqrt{\pi/a_i})\), decreasing with \(a_i\) on the right and attained by \(m\). Thus the first upper bound in (1) follows. As \(u+E\le2u\) and \(f_i^2\le\pi a_i\), the second follows too. Since \(\pi<2\sqrt3\), this excludes \(N\ge3\) strictly.

If \(S=m+n\le1/\pi\), write \(r=\sqrt{n/m}\). The middle expression in (1) becomes
\[
        \pi\left[(2+r-\sqrt{1+r^2})^2+1+S/l\right].
\]
The squared term is increasing in \(r\), and \(S/l=S/(W-S)\le1/(\pi-1)\). For \(r\le8/5\) this is bounded above by
\[
       \pi\left[\left(\frac{18-\sqrt{89}}5\right)^2+1+\frac1{\pi-1}\right]
                  <8\sqrt3 .
\]
This proves the asserted strict one-junction bound, including at \(r=8/5\) and \(S=1/\pi\).

## 4. Surviving graph forms

Use [2693]: every internal component meets at least two different walls, even with fragmented labels. Thus full circles are excluded, and components with no triple are precisely spans or quarters: a perpendicular circular arc has center on both endpoint wall lines, which forces adjacent sides and their common corner. A self-loop at a triple is impossible: a nontrivial circular arc returning to its origin has opposite tangent rays there, not \(120^\circ\) rays. A straight segment cannot return.

For a component with one triple the three edges therefore end on walls. In a component with two triples, at least one edge joins them. Three joining edges would leave no wall contact. Two would form a Jordan curve inside \(Q\). Its bounded side cannot contain any further wall-bound arm, which would have to cross the curve to reach a wall. Nor can another component lie inside it, by [2693]. Hence this would be precisely a two-edge interior chamber, forbidden by [2683, Theorem 1st exclusion][2683]. A single joining edge leaves the stated five-edge tree. Along that joining edge the two adjacent labels stay fixed and different. The third sector at either end must carry the remaining label, proving the repeated-label assertion.

A separate span is impossible for \(N>0\). It costs at least one and has only two incident labels. The third label has relative perimeter at least \(u\), but its edges are a subset of the nonspan interfaces, of total length at most \(u+v-1\le u\). The subset is **strictly shorter**: at any triple a positive-length edge has precisely the other two labels and cannot be part of the separate span. Thus even \(v=1\) is excluded. A branched component reaching opposite walls has length strictly greater than one, by a crosscut and a positive unused edge. Two such components cannot fit the budget \(L\le2\).

## 5. Independent corner dilations

Let \(G_j\) run through the components contacting only two adjacent walls; write \(c_j\) for their corner and \(d_j>0\) for their lengths. Simultaneously replace \(G_j\) by its dilation of factor \(s_j>0\) about \(c_j\), with all \(s_j\) sufficiently close to one. This is possible also for nested components: there are finitely many disjoint compact components, with positive distance to all uncontacted sides and to every corner. Use disjoint neighborhoods avoiding these forbidden sets. In each take the radial field \(X\mapsto X-c_j\), cut off smoothly away from the component. It is tangent to the two contacted wall lines, and for a small time \(\log s_j\) its flow is the exact dilation on the component. Combining these flows transports the partition with its labels, changing no other interface and preserving the rectangle.

Put \(z_j=s_j^2-1\). The vector of changes in the three areas is exactly
\[
                            \sum_j z_j\,V_j ,
\]
where \(V_j\) is constant and its three entries sum to zero. To see this, use the oriented Green area integral \(\tfrac12\int\det(X-c_j,dX)\) for the change due to \(G_j\) alone. The affected wall portions give zero since both walls pass through \(c_j\); all unchanged interfaces cancel. Each oriented arc integral on \(G_j\) scales by \(s_j^2\), yielding the formula. For simultaneous changes add these local differences by the disjoint supports. This works even if different components have the same corner or share labels. The length change is
\[
                        \sum_j d_j(\sqrt{1+z_j}-1).
\]
If the \(V_j\) were dependent, choose a nonzero real vector \(b\) with \(\sum_j b_j V_j=0\). Along \(z_j=t b_j\) for small \(t\) of either sign the areas are exact and the length strictly concave, since its second derivative is \(-\frac14\sum_j d_j b_j^2(1+t b_j)^{-3/2}<0\). One sign then strictly lowers length, a contradiction. The vectors are independent in a plane, proving the bound two.

## Checks and limits

The inequalities use exact comparisons. For the numerical radicals in §3 one can use
\(3.14159<\pi<3.14160,\ \sqrt{89}>9.4339,\ \sqrt3>1.7320\).
Run `python3 -IB verify.py | diff -u replay.txt -` for rational guards including the \(\pi\) bounds via Machin's identity. This script does not establish the geometric or variational statements. Exact repository dependencies are pinned in [sources.tsv](sources.tsv); in particular the pressure argument allows common labels on different geometric chambers. No priority, external review, or complete low-mass phase diagram is claimed.

[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2683]: https://github.com/blakestone-x/math/blob/18addc857476e8b2c40e340d1244f04a681bb61e/Square-Partitions/rectangle-lens-cap-sliding-2683/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[3046]: https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md
