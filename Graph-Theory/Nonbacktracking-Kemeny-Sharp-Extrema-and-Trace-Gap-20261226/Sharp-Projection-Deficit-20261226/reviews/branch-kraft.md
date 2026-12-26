# A weighted tree counting inequality for the logarithmic term

Root the finite tree at a mass centroid, keeping that root even if it
has degree two. Suppress all other degree-two vertices. Put
$r=\sum_v(\deg v-3)_+$. For each nonroot branching vertex $v$, let
$\mu_v$ be the original descendant mass below the edge immediately
entering $v$, including the vertex itself. Put
$t(v)=\sum_u(1-\mu_u)$ over nonroot branching vertices on the path to
$v$, including $v$ if it is branching. Thus $t(\mathrm{root})=0$ and
successive branching vertices are separated by at least $1/2$ since
$0\le\mu_v\le1/2$. Place each selected segment mass $p_j$ at its
upstream endpoint, a branching vertex or the root. Let $t_j$ denote
that position's distance and $W=\sum_j p_j>0$. Then
$$
\sum_{v\ne\mathrm{root},\,\deg v\ge3}2\mu_v(1-\mu_v)
\ge 2\sum_j p_j t_j
\ge 2W\left(\log_2\frac{W^2}{\sum_jp_j^2}
             -\log_2(1+r)-O(1)\right).
$$
For the first inequality, a vertex $v$ contributes $1-\mu_v$ to the
distance of labels placed at or below it. All of those masses lie on
the descendant side of its incoming edge. This is why mass on the
segment directly preceding $v$ is placed at the parent.

For the second inequality use $\phi(y)=1+2y$ and
$f(y)=2^{y-1}\phi(y)$. If child branch masses are $y_1,\ldots,y_k$,
they have sum at most $\mu_v$. For $k\ge1$, convexity and monotonicity
give $\sum_i f(y_i)\le f(\mu_v)+(k-1)f(0)$ by concentrating the mass
in a single coordinate. On $[0,1/2]$ we have
$f(y)+f(0)\le\phi(y)$ by convexity and the two endpoint checks
$1\le1$ and $\sqrt2+1/2\le2$. Hence
$$
\sum_i 2^{-t(i)}\phi(y_i)
\le 2^{-t(v)}\phi(\mu_v)+\tfrac12(k-2)_+
$$
at every nonroot branch, including the empty-child case. At the root
the sum is at most $\sqrt2\deg(\mathrm{root})\le\sqrt2(3+r)$.
Telescope only the ancestors of an arbitrary antichain of nonroot branches.
The total weight of the antichain is $O(1+r)$, since each excess child
incidence is charged at most once.

Each half-open layer $[d,d+1/2)$ of distances is an antichain, hence has
$O((1+r)2^d)$ branching vertices for $d\ge0$. Include the root if
needed. The number of segment labels there is at most twice the number
of these vertices plus $1+r$ by the total excess child bound. Summing
a geometric progression gives at most $C(1+r)2^d$ labels up to any
distance $d\ge0$. Set
$K=\log_2(W^2/\sum p_j^2)-\log_2(1+r)$. Under the probability law
$p_j/W$, Cauchy--Schwarz yields $\Pr(t_j\le K-u)\le\sqrt C\,2^{-u/2}$
for every $u\ge0$, with a zero left side when $K-u<0$.
Integrating bounds the expected shortfall below $K$ by an absolute
constant, as claimed.

In particular $W=1-O(\log n/\sqrt n)$ and
$\sum p_j^2=O(n^{-1/2})$ give the lower bound
$\log_2 n-2\log_2(1+r)-O(1)$. If the centroid splits a selected
unary segment, removing its own mass and retaining both pieces can only
decrease the sum of squares.
