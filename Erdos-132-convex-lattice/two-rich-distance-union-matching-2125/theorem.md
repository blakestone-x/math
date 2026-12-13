# Two rich distances force large matchings and covers, with sharp leading constant

Let $S$ be a planar set of $n$ distinct points. Suppose each of two different positive distances $a,b$ occurs on more than $n$ unordered pairs. Form the simple graph $G$ on $S$ whose edges are the pairs at either distance. Write $\tau$ for its minimum vertex cover size and $\nu$ for its maximum matching size.

**Theorem.** Uniformly over all such choices,
$$
           \tau\ \ge\ \nu\ \ge\ (1/2-o(1))\sqrt n.
$$
For **every sufficiently large $n$** there are examples with $\tau\le (1/2+o(1))\sqrt n$, so the constant is sharp for both minima. In particular any maximal matching has size at least $(1/4-o(1))\sqrt n$; we do not claim sharpness for arbitrary maximal matchings.

There are also the following finite inequalities. Put $D=\operatorname{diam}(S)$ and take $q=8$ or, more strongly,
$$
 q=8-\#\{H\in\{a,b\}:H>D/\sqrt2\},\qquad
 F(t)=\min\left\{\binom t2,\frac t4(1+\sqrt{1+4q(t-1)})\right\}
 \quad(t\ge1).
$$
For **any** vertex cover of size $T$,
$$
                n+2+T\le q\binom T2+F(T).                   \tag{1}
$$
For the maximum matching size,
$$
                n+2+\nu\le q\binom\nu2+F(2\nu).             \tag{2}
$$
In particular if both lengths strictly exceed $D/\sqrt2$, the guaranteed leading constant for $\nu$ increases to $1/\sqrt3$ (not asserted sharp in this restricted setting).

These are assertions about the union of two distance graphs. Richness of an individual distance does not enter the lower-bound proof except through the total edge count $|E(G)|\ge2n+2$. No assumption on the ranks of $a,b$ is needed.

## 1. Counting the edges

Any two distinct vertices have at most $q$ common neighbors. Four assignments of the two radii, independently at the two vertices, each give at most two circle intersections. For an equal-radius assignment with $H>D/\sqrt2$, two intersection points would be at mutual distance
$$
                   \sqrt{4H^2-d^2}>D,
$$
where $d\le D$ is the distance between the two centers. This saves one potential neighbor per such assignment.

Inside any set of $t$ vertices the induced degrees $d_i$ satisfy
$$
                  \sum_i\binom{d_i}{2}\le q\binom t2
$$
by counting common neighbors. Convexity at the mean degree gives the upper bound $F(t)$ on induced edges. For disjoint vertex sets $U,V$ the cross edges satisfy
$$
                  e(U,V)\le |U|+q\binom{|V|}{2}.             \tag{3}
$$
Indeed each vertex of $U$ with $d$ neighbors in $V$ contributes at most $1+\binom d2$ edges, and the pair sum is bounded in the same way.

For a cover $V$ of size $T$ its complement $U$ is independent. Thus $2n+2\le n-T+q\binom T2+F(T)$, giving (1); at $q=8$ this implies the simpler $2n+2\le n-T+9\binom T2$. The endpoints of any maximal matching cover every edge.

For (2), choose a maximum matching, let $U$ be the $n-2\nu$ unmatched vertices, and select **one** pin from each matched edge as follows. If only one endpoint has neighbors in $U$, select it. If both endpoints have such neighbors, their two neighbor sets in $U$ must be the same singleton: distinct choices would replace the matched edge by two disjoint edges and increase the matching. In this case and the no-neighbor case choose either endpoint. The selected set $V$ has size $\nu$, and at most $\nu$ edges from $U$ reach unselected endpoints. Again $U$ is independent. Hence
$$
          2n+2\le n-2\nu+q\binom\nu2+\nu+F(2\nu)
$$
by (3) and the induced bound on all matched endpoints. This proves (2).

Since $F(t)=O(t^{3/2})$ and $\nu\to\infty$ when $n\to\infty$ in (2), we have $n\le(q/2+o(1))\nu^2$. Every cover meets each matching edge, so $\tau\ge\nu$. The lower bounds follow.

## 2. Sharpness with two almost equal radii

Given a large $n$, set
$$
          t=\lfloor\sqrt n/2\rfloor,\quad d=1/(100t),
          \quad \epsilon=d^3,\quad a=1,\quad b=1+\epsilon .
$$
Place $t$ pins at $(x_i,0)$, $x_i=id$, $1\le i\le t$. For every unordered pair of pins take all intersections of the circles of radii $a,b$ centered there, using each of the four radius assignments. Call these sites satellites. The pin spacing is at least $d>\epsilon$ and their span is below $1/100$, so each assignment gives exactly two intersections, one in each open half-plane.

For a satellite $(x,y)$ with defining pin indices $i,j$,
$$
            |2x-x_i-x_j|\le (2\epsilon+\epsilon^2)/d<3d^2
$$
by subtracting squares. A third pin $k$ would change the squared distance relative to pin $i$ by
$$
         |x_k-x_i|\,|x_k+x_i-2x|
           \ge d(d-3d^2)>3d^3>b^2-a^2 .
$$
Thus the satellite has no third pin at either distance. In particular distinct pin pairs give disjoint collections. On one pair the ordered assignment is determined by the distances and the two signs of $y$ give distinct sites. All $8\binom t2$ satellites are distinct.

We have $|x|<.02$, $|x-x_i|<.03$ and $.99<|y|<1.01$. Hence each half-plane collection has diameter at most $\sqrt{.04^2+.02^2}<1$, and the two collections are separated by more than $1.98>b$. There are no satellite-satellite edges. All edges of the assembly therefore meet the $t$ pins. Per defining pair, one assignment contributes four $a$-edges, one contributes four $b$-edges, and the two unequal assignments contribute another four of each length in total. Thus the assembly has
$$
              4t^2-3t\text{ sites and }4t(t-1)
                    \text{ edges of each length}.             \tag{4}
$$

## 3. Making both labels rich at negligible cover cost

Let $j$ be the least positive integer with $j2^{j-1}\ge20t$. Then $j\to\infty$ and $2^j<80t/(j-1)=o(t)$ for large $t$ by minimality. Choose $j$ planar unit vectors with all $2^j$ subset sums distinct. Inductively a new vector need only avoid the finite set of differences of old sums. The sum set has at least $j2^{j-1}$ unit edges, since toggling one index supplies distinct unordered edges of the Boolean cube.

Use two such sets, one unscaled and one scaled by $b$. Translate them sufficiently far apart and from the assembly that every between-piece distance exceeds $b$. The resulting $4t^2-3t+2\cdot 2^j$ sites number at most $n$ for sufficiently large $t$ since $n\ge4t^2$. Fill to exactly $n$ with further sites separated from one another and all previous sites by more than $b$.

Each label now occurs at least $4t(t-1)+20t$ times by (4), strictly above $n<4(t+1)^2$ for large $t$. Regardless of extra edges within either sum set, a cover consists of the original pins and all sites of the two sum sets, of size
$$
                 t+2\cdot 2^j=t+o(t)=(1/2+o(1))\sqrt n .
$$
This proves the simultaneous sharpness claim. $\square$
