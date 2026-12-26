# Independent resistance and stability review

26 December 2026. I checked the proposed bound $R(s,t)\le A|V|$ for
simple connected graphs of minimum degree two with
$A=2/11$, $r(d)=1/2-1/d$, and edge resistances $r(d_x)+r(d_y)$.
Zero edges are harmless in the unit-flow principle. A minimizing flow
lifts through each shorted component by using any tree therein, and
circulations can be removed even when their edges have zero resistance.

## Local calculation

Use a 2-connected block with two distinct terminals and include one
virtual bridge end at each terminal, both for the degree counts and
in the energy. There is a shortest cycle through the terminals. If
its arms have $m\le n$ interior vertices, write $N=m+n$, let $u$ count
vertices outside the cycle, and let $a,b$ count the off-cycle neighbors
at the terminals, $e=a+b$. An arm has no chord except for a terminal
edge forming the other arm. Consequently the two degrees are $3+a,3+b$.

For $N\ge3$, cross edges at internal positions $(i,j),(k,l)$ with
$i<k,j>l$ would shorten the cycle by $(k-i)+(j-l)-2$ after switching
arms. The replacement arms remain internally disjoint. In the array of
cross edges, maximum and minimum column numbers $U_i,L_i$ of successive
nonempty rows therefore satisfy $U_i-L_{i'}\le1$. For $p$ nonempty rows
the total is at most $n-1+(p-1)+p\le3N/2-2$. The bound also holds if
there is no cross edge. An off-cycle vertex has neighbors of span at
most two on each arm, since otherwise the arm could be shortened. Such
a vertex cannot meet both terminals and, if it meets one, sees at most
four interior neighbors rather than six. Thus $e\le u$ and the interior
degrees sum to at most $5N-4+6u-2e$, improved by one when $N=3$ by
integrality of the cross-edge bound.

The half-flow costs $r(d)/2$ at each interior vertex. The tangent bound
$r(d)/2\le3/20+(d-5)/50$ has slack $(d-5)^2/(50d)$. Subtracting
interior cost from $A(N+u)$ leaves at least
$$
(A-3/20)N+2/25+(A-3/25)u+e/25+\mathbf1_{N=3}/50 .
$$
To compare with $D(a)+D(b)$ for $D(a)=3r(3+a)/2-A$, the minimum
is at $N=3,u=e$. Check $e=0,1,2$ with balanced $a,b$ by concavity.
After $e=2$ each additional increment costs at most $3/40<A-2/25$.
All inequalities have positive margin, growing linearly in $N+u$ for
large blocks.

For $N=1,2$, the half-flow total is bounded by
$$
\tfrac32(r(3+a)+r(3+b))+\tfrac N2r(1+N+u).
$$
For $u\ge4$ take $a=b=u$, check $u=4$, and bound subsequent increments
by the first one, below $A$. For $u\le3,e\le u$ take balanced $a+b=u$.
When $e>u$, a further common neighbor exists. For $N=1$ use $5/11$ on
the terminal edge and $3/11$ on each of two length-two arms. The bound
$(1+43/121)2r(3+u)+(36/121)r(2+u)$ has slacks $0,13/605,178/1815$ at
$u=1,2,3$. For $N=2$ a direct edge would contradict shortestness, so
there are three length-two arms. Equal thirds give cost at most
$(5/3)2r(3+u)$, with slacks $5/66,1/11,16/99$. All these test flows
have star sum of squares at most $1/2$ inside the block. Equality in
the bounds needs $N=1,u=1$ and both interior degrees three, forcing
$K_4$. There the assigned flow has equal drops on the three used paths
and zero on the unused cross edge, so it attains the true resistance.

## Gluing and stability

The vertex-block incidence tree determines the chain. Every nontrivial
chain block starts with budget $A$ per vertex occurrence. A meeting of a
bridge and a nontrivial block spends exactly the virtual terminal charge.
At a meeting of two nontrivial blocks with internal degrees $k,c\ge2$
and respective terminal sums of squares $S,T\le1/2$, savings before
deleting the duplicated budget are
$$
(1+S)r(k+1)+(1+T)r(c+1)-(S+T)r(k+c)
\ge \tfrac32(r(k+1)+r(c+1))-r(k+c)\ge1/4>A.
$$
The first lower bound comes from $S=T=1/2$, the second from $k=c=2$ by
monotonicity. A free terminal of a nontrivial block may retain its
virtual charge for the upper bound.

At a fixed vertex let $h$ count all hanging vertices and $c\le h$ its
neighbors among them. If $h>0$ then $h\ge2$ by simplicity and minimum
degree. The extra cost for spine degree $d\ge3$ is at most
$2h/(3(3+h))\le h/6$. If $d=2$ inside a nontrivial block, use its
star bound to get $h/(4(2+h))$. A bridge-bridge junction starts with
unused budget $A$, and costs at most $h/(2+h)\le A(1+h)$. An end
incident only to a bridge has $h\ge2$ and costs less than $1/2$, also
below $A(1+h)$. These bounds have uniform positive slack per counted
vertex. No hanging budget is reused.

Thus if total deficit is sublinear, the non-$K_4$ blocks have sublinear
total order, all hanging vertices and bridge-only vertices are sublinear,
and only sublinearly many pairs of nontrivial blocks touch. Deleting
affected blocks and end blocks leaves all but sublinearly many vertices
in $K_4$ blocks with distinct terminals of degree four, no other external
edges, and exactly two spine bridges. There may be many separate runs,
so one should not assert a single uninterrupted run.

## Core transfer and quantitative stability

In this section write $c$ for $2/11$ (or 1 for ordinary unit resistances).
Take a maximal set of $k$ centers of degree at least 1000 with pairwise
distances at least five. Let $t$ clusters be the components of the union
of their closed radius-five balls. Every high-degree vertex and all its
neighbors belong to the union. Cluster $i$ with $k_i$ centers has size
$a_i\ge1001k_i$ and induced diameter $L_i\le11k_i$. Indeed, consecutive
balls in a chain realizing connectivity give center distances at most
eleven within their union. Choose 500 vertices in each center's closed
unit ball. These sets are disjoint and no vertex has a neighbor in two
sets, since then the two centers would be at distance at most four. Writing
$b_i=a_i-500k_i$, the internal degree mass $w_i$ is at most
$b_i^2+1000a_i$. The discarded edges are bounded in number by counting
neighbors in the chosen sets at each vertex. Clip $w_i$ at $b_i^2$ to
obtain $w'_i$. The lost mass including external edges is at most $3000n$,
since every noninternal edge has a low-degree endpoint outside the union.
In the resistance sum divided by volume this costs $O(n^2)$ since all pair
resistances are at most $n$. Decreasing the denominator to $W=\sum w'_i$
only increases any retained nonnegative contribution. The case $W=0$
costs just the same $O(n^2)$.

Replace each cluster by a triangle. For each outside neighbor retain one
link to that triangle or two to distinct placeholders if there were at
least two links. The graph $H$ is connected, simple, and retains minimum
degree two in the nonbacktracking setting. For the original unit-current
potential $f$ between the prescribed clusters, collapse its range intervals
over the radius-two neighborhoods of all clusters simultaneously. Use
the nondecreasing function $g$ obtained by integrating the indicator of the
complement of their union. The voltage lost is at most
$\sum_i(L_i+4)\le15k$ since each original edge drop is at most one.
The composition $g(f)$ is constant on each cluster and on edges incident
to each cluster neighbor. It defines a potential on $H$ that is constant
on all edges with modified resistance, including zero edges. Its Dirichlet
energy is bounded by the original cross energy
$\sum_{xy} c_{xy}\Delta f\,\Delta g(f)=g(f(s))-g(f(t))$
by monotonicity and the Lipschitz bound. The equality follows from unit
flow conservation, with zero-resistance edges omitted since their drops
vanish. If this drop is positive, the variational lower bound gives
$R_H\ge$ that drop. For zero drop the comparison is automatic. This works
for any two placeholders in the respective source and target clusters,
and also if some intervals overlap. Within a cluster $R_G\le11k$ directly.

Write $A=\sum a_i$, $B=\sum b_i=A-500k$, $S=\sum_{i<j}w'_i w'_j/W$.
Then, including within-cluster costs,
$$
K_R\le c(n-A+3t)S+15kW/2+O(n^2).
$$
Write $z_i=\sqrt{w'_i/W}$, $Z=\sum z_i$, $q=1/Z^2$, $Q=\sum z_i^4$.
The identity
$$
Q-q=\sum_i z_i(z_i+2/Z)(z_i-1/Z)^2
$$
follows by expansion since $\sum z_i^2=1$. Thus $W\le qB^2$ and
$S=W(1-Q)/2\le B^2q(1-q)/2\le B^2/8$. Consequently
$$
K_R\le c(n-B)B^2/8-(497c/8-15/2)kB^2+O(n^2).
$$
The coefficient of the subtracted term is strictly positive for both
values of $c$.

Let $\eta=1+(cn^3/54-K_R)_+/n^2$. For $\eta/n$ sufficiently small,
the quadratic loss about the maximizer of $(n-B)B^2$ gives
$B=2n/3+O(\sqrt{n\eta})$, $k=O(\eta)$ and $B^2/8-S=O(n\eta)$.
The latter bound separately implies $|q-1/2|=O(\sqrt{\eta/n})$,
$Q-q=O(\eta/n)$, $B-Z\sqrt W=O(\eta)$, since $q$ is bounded away
from zero and one and $W$ is of order $n^2$. Sort $z_i$ decreasingly.
Then $z_i\le1/\sqrt3$ for $i\ge3$, bounded away from $1/Z$.
The identity above gives $\sum_{i\ge3}z_i=O(\eta/n)$. Thus the two
leading clusters have comparable positive order and together omit only
$O(\eta)$ cluster vertices. Each has size $n/3+O(\sqrt{n\eta})$ and
$O(n\eta)$ missing edges by
$\sum_i(b_i-\sqrt{w'_i})=O(\eta)$. The leading pair carries weight
$w'_1w'_2/W$ of order $n^2$. Keep its resistance bound unrelaxed
in the displayed estimate for $K_R$. This shows that in $H$ the pair
deficit $c|H|-R_H$ is $O(\eta)$ for any choice of those placeholders.

For $c=2/11$ the positive margins of the block proof then bound the
exceptional vertices by $O(\eta)$ on the placeholder chain. Undoing
the replacement preserves all outside-to-outside bridges. Contracting
the triangles or contracting the original cores gives the same simple
graph, and an outside edge has unique preimage. Each triangle lies in
one nontrivial block, which can intersect or be bridge-adjacent to only
a bounded number of clean blocks on this chain. Equivalently, each clean
$K_4$ has only its two chain bridges as external edges. A replacement
touching such a block must either use one of its vertices, or touch it
at one of the two ends bordering the replacement along the chain.
Discarding the $O(t)$ affected blocks and the $O(\eta)$ vertices of
secondary cores therefore leaves unchanged clean blocks covering all
but $O(\eta)$ of the original connector vertices. The outside bridges
continue to separate the two leading cores after expansion. This
conclusion allows interruptions by exceptional vertices.
