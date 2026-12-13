# Cut witnesses and staircase turns at the third distance

Let distinct planar sites have diameter $D>1$, second-largest distinct distance one, and exactly two disjoint diameter edges, with no other diameter. Let $A$ be the four diameter endpoints and call unit pairs with both ends outside $A$ *cuts*. Let $C$ be all cut endpoints, $H=A\cup C$, and $d$ the third-largest distinct distance.

Use the [component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md): there are $q=1$ or $2$ occupied pairs of opposite active gaps. Suppose $g=q$ and $k=0$. Explicitly, there is at least one cut; in each occupied gap pair the cut cells form one connected staircase, with all four outer contacts at length one; and for every unoccupied gap pair both active cross legs have length one. No assumption on support of the other sites or richness is made.

In an occupied gap pair order the ends of the cuts on the two sides in forward polygon order. The staircase starts at $(1,1)$ and ends at $(s,t)$ for the two list sizes, increasing exactly one coordinate by one at each step. A *run* is a maximal nonempty string of identical steps. Write $r$ for the number of runs **in this staircase**, taking $r=0$ for just one cell.

**Theorem.**

1. If $d\ge1/\sqrt2$, any point $W$ in the intersection of the closed $d$-disks about $H$ is at distance $d$ from at most two members of $H$.
2. If $d<1/\sqrt2$, then $q=1$, its staircase has $r\le3$, and any such $W$ has at most $4+r$ contacts at $d$ in $H$.
3. At any scale $d$ as above the number of $d$-pairs between the two lists of one staircase is at most $\max(0,r-1)$.

The point $W$ need not be a site. Every site with neither a diameter nor a unit neighbor qualifies. The statements are local and do not by themselves imply a rare third distance.

## 1. Reading the boundary

All of $H$ is in strictly convex position by tangency to enclosing disks at diameter or cut partners. Name the active endpoints in cyclic order $P,R,Q,T$ with mates $P,Q$ and $R,T$, and take the open gaps $PR,QT$ to be occupied, with the labels
$$
      P,\ X_1,\ldots,X_s,\ R,\ \ldots,\ Q,\ Y_1,\ldots,Y_t,\ T,\ \ldots .
$$
The ellipses between $R,Q$ and $T,P$ are either empty or carry the other gap pair. The four marked outer contacts are
$$
              QX_1,\quad TX_s,\quad PY_1,\quad RY_t.          \tag{1}
$$
Here and below pair names denote lengths. The crossing and outer-slot rules are proved in the component ledger. In particular $PT,RQ<1$ since their potential marks are forbidden by this occupied gap pair. Thus $d$ exists. Comparability of all cut cells and occurrence of every index give the specified unit steps: a simultaneous increase would disconnect the cut graph across that break.

A hub is a cut endpoint with at least two cut neighbors. There are exactly $r$ hubs on these two lists: every run fixes one coordinate while the other advances, and no coordinate value in a given list can be held fixed again after it is left.

A nonhub $X_i$ has a sole cut neighbor $Y_j$. Both its immediate neighbors on the $P$-to-$R$ chain, including the active end if needed, are also at unit distance from $Y_j$: this follows from the one-coordinate steps and (1). The same holds on the other list. Thus $X_i$ lies strictly on the short unit-circle arc at $Y_j$ between these two neighbors. Indeed the rays from the polygon vertex $Y_j$ occur in polygon order in an open semicircle. A disk of radius $d<1$ containing the two neighbors contains the open arc strictly: on that unit circle such a disk cuts out a short arc of width less than $\pi$, by the cosine law. This excludes all nonhubs from the contact count at $W$.

## 2. The large-radius contact bound

Every center $B\in H$ has a unit witness $Z\in C$ with
$$
               ZB=1,\qquad ZV\le1\quad(V\in H).
$$
For $B\in C$ take a cut partner, and for active $B$ use (1). We will show the contact vectors from $W$ are pairwise at angle at most $\pi/2$. At $d\ge1/\sqrt2$ this is immediate for targets at mutual distance at most one. Only the two diameter edges require further consideration.

If $q=2$, all four active sides are subunit, hence at most $d$. Adding the two diameter vectors oriented at angle at most $\pi/2$ and regrouping into the two cross vectors therefore gives $D\le \sqrt2 d$, as required.

If $q=1$, then $PR=QT=1$. Write $x=PT$, $y=RQ$. By the equal cross legs and equal diagonals the active points have coordinates
$$
 P=(-x/2,0),\quad T=(x/2,0),\quad R=(-y/2,h),\quad Q=(y/2,h),
 \qquad h=\sqrt{1-(x-y)^2/4}.
$$
Indeed reflection in the perpendicular bisector of $PT$ exchanges $R,Q$ by their specified distances to the two ends on the same side of $PT$. We have $D^2=1+xy$. For either active diameter, the triangle it forms with either of the two remaining active vertices has circumradius
$$
                   D/(2h)<1/\sqrt2,
$$
by its area (base $x$ or $y$, altitude $h$) and $2h^2-D^2=1-(x^2+y^2)/2>0$.

Consequently its two ends cannot both be contacts at $W$. Otherwise $W$ is on the perpendicular bisector, farther from the midpoint than either triangle's circumcenter. Choose the other active vertex on the side opposite $W$ across this diameter. The squared distance from a point of the bisector to this vertex minus its squared distance to a diameter endpoint is affine, strictly increasing along the ray toward $W$, and vanishes at the corresponding circumcenter. Thus the vertex is farther than $d$ from $W$. This proves the angle assertion also for $d=1/\sqrt2$.

For completeness the final angular argument adapts the [middle-contact argument](../alternating-missing-cross-legs-1942/theorem.md) and [its triple-contact refinement](https://github.com/blakestone-x/math/blob/0fbdab876129d9a1d684cb19725d36f08a074689/Erdos-132-convex-lattice/all-single-leg-gap-patterns-1958/theorem.md). Pairwise angular separation at most $\pi/2$ puts the contact rays on one closed arc of that width: unwrap within $\pi/2$ of one ray, then compare the extremes. If there were at least three contacts, write $L,B,R$ for the two extremes and an intermediate one. Translate $W$ to zero. The unit witness $Z$ of $B$ is not $W$, since $ZB=1>d$. We have
$$
        ZB\ge \max(ZL,ZR),\qquad Z\cdot B\le\min(Z\cdot L,Z\cdot R).
$$
Hence $-Z$ points between the internal bisectors of $L,B$ and $B,R$, including the bisectors (intersect the two dot-product half-planes). Both are strictly within the common arc, so $Z\cdot L,Z\cdot R<0$, even in the right-angle case. Therefore $ZL,ZR>d$, excluding also $Z=L,R$. Since $Z$ and the targets are actual sites and these two distances are at most one, both equal one. This puts three distinct contacts on both the unit circle about $Z$ and the $d$-circle about $W$, impossible.

## 3. Bends count the possible cross-list pairs

For a fixed $X_i$ its unit neighbors among the $Y$ form an interval of indices. A cross-list pair $X_iY_j=d$ has $j$ immediately outside this interval. Indeed, start at the nearer end in list order and turn along that side. Every tested ray is acute to the starting unit ray, by the unit bound from a cut partner to all sites. If a subunit target intervenes, it is visible via its own cut partner's enclosing unit disk. The strict acute-scan comparison of [batch 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) makes every later target in this scan strictly closer, contradicting the definition of $d$. This uses only the acute part, not a lower bound on $d$.

Likewise $i$ must be immediately outside the unit interval in column $j$. For example if $j$ is immediately below the interval in row $i$, then $i$ must be just above the column interval by monotonicity. Thus $(i-1,j)$ and $(i,j+1)$ are cut cells, and the staircase between them must go through $(i-1,j+1)$ since $(i,j)$ is missing. The other reading reverses the roles. Each candidate is the missing corner at a different change of step, proving assertion 3.

## 4. The small-radius angular account

Let $d<1/\sqrt2$. Then $q=1$ by the vector bound in §2. If $r=0$ there is nothing to prove beyond the nonhub observation. Otherwise extend the cut path by one unit edge at each end:

* At the start, if the first step changes the $X$ index, prepend $X_1Q$; otherwise prepend $PY_1$.
* At the end, if the last step changes the $X$ index, append $X_sT$; otherwise append $RY_t$.

These are unit edges by (1). The formal gap lists now include $P,R$ at the ends of the $X$ list and $Q,T$ at the ends of the $Y$ list. The extended step word has $r+2$ runs, since each extra step changes the other coordinate from its adjacent step.

Orient all unit edges from the first list to the second. Their directions turn strictly in one sense and cover less than $\pi$: the two closed chains of vertices are strictly separated by a line through interior points of the two intervening polygon sides, so all vectors lie in a common open semicircle. Advancing either end in its forward cyclic order turns the oriented edge in the same sense, by strict convexity. Denote the positive angular increments by the corresponding steps.

At any change of step, three successive edges are three unit sides on four endpoints. The two outer edges cross. This holds also at either extension since the two ordered index pairs advance strictly in both coordinates. The remaining corner has length at most $d$. For original cells this follows from monotonicity of the cut cells. At an extension it is a forbidden active contact further down the list, by the outer-slot rule. In every case at least one end of this missing corner is nonactive.

Let the two adjacent increments be $\alpha,\beta$. With the middle edge at $(0,0),(1,0)$, the two additional endpoints, on the same side of that edge by the crossing, can be written
$$
        (1-\cos\alpha,\sin\alpha),\qquad(\cos\beta,\sin\beta)
$$
after reflection and exchange of the angles if needed. If $l$ is their separation then
$$
        1-d^2\le1-l^2
         =8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2).
$$
Thus $\alpha+\beta>\pi/3$. Otherwise, writing $v=(\alpha+\beta)/2\le\pi/6$, the right side is at most
$$
       8\sin^2(v/2)\cos v=4(1-\cos v)\cos v
        \ \le\ 2\sqrt3-3<1/2 ,
$$
whereas $1-d^2>1/2$. The last step of a run and first step of the next therefore turn by more than $\pi/3$ in combination. Six or more runs give three disjoint such pairs by grouping runs $1,2$ then $3,4$ then $5,6$. This contradicts total turn less than $\pi$. Thus $r+2\le5$ and $r\le3$. Only the four active sites and these at most three hubs can meet $W$ at $d$, as claimed.

Run **python3 -B verify.py** and compare with **replay.txt** for exact staircase and numerical diagnostics. They do not replace the analytic proof. No priority, external refereeing or formal verification is claimed.
