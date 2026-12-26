# Exact deficit and finite contractions of the balanced tree

26 December 2026. I verified the formula and the proposed improvement.
Here $T$ is any tree with at least two vertices and $t$ leaves. At each
leaf, attach two new vertices forming a triangle with that leaf. Degree-two
vertices may already occur anywhere in $T$. Write $m=|V(T)|=n-2t$,
$N=2(n+t-1)$, $X=\sum_{e\in T}2\mu_e(1-\mu_e)$ and
$P(d)=(d-2)(d-3)/(6d)$. Mass refers to the degree distribution in the
expanded graph.

## Two checks on the degree-two triangle target

Write a triangle as $a,u,v$ with attachment $a$ and target $u$. The flow
from $a$ toward $u$ and $v$ has respective currents $b+z,b-z$, where
$b=1/2-2/N$ since the total is $1-4/N$. The current from $v$ into $u$
is $b-z+2/N$. The two positive resistances in the original triangle are
$1/6$ and the third is zero. In the target-weighted objective the original
energy above its minimum is $2z^2/3$ and the target increment is
$2(z-1/N)^2$. The exterior cancels because the attachment edge is a
bridge. Hence
$$
g_u=\min_z\{2z^2/3+2(z-1/N)^2\}=1/(2N^2)
$$
at $z=3/(4N)$. Using the unmodified current in the increment would
give $2/N^2$, four times too large.

An independent check uses the two outgoing arcs of $u$. Given departure
toward $a$ or $v$, the positive return means differ by $1/2$, with the
latter larger. Indeed a departure toward $v$ takes an extra step to reach
$a$, while the direct-return option there, chosen with probability $1/2$,
takes one step less. The other option enters the same exterior bridge.
The next outgoing arc at $u$ agrees with the first with probability
$3/4$, since direct return preserves it and return via the bridge chooses
either with equal probability. This gives the two-state return kernel
with centered eigenvalue $1/2$.

For detail, let $z$ now denote the vector of positive return means minus
$N/2$ on these two arcs, zero elsewhere. Its two entries are $-1/4,1/4$
by the stationary return identity. If $Z$ is the centered arc inverse,
$Zz$ on these arcs is $C+2z$ by the embedded return equation. Outside,
it is the expectation of this value at first arrival. From a uniform arc
start, the first arrival chooses the arc toward $a$ with probability
$r_v/N$, where $r_v$ is the positive return mean given departure toward
$v$. To see this, sum over the number $j\ge0$ of steps before arrival.
For $j\ge1$ an arrival departing toward $a$ has last incoming arc from
$v$. Reverse the preceding $j$ arcs and their directions. Transition
probabilities are preserved and the resulting path starts toward $v$
and avoids return through step $j$. The $j=0$ term contributes $1/N$,
so the sum is $r_v/N$. Likewise the other arc has probability $r_a/N$.
Centering now gives $C=(r_v-r_a)/(2N)=1/(4N)$. The first-hit function
zeroed on the target arcs solves the original centered target Poisson
equation with right side reduced by $z$. Shifting this solution to
target mean zero shows $g_u=(2/N)C=1/(2N^2)$.

## Summation

At all $m$ original tree vertices the two minimizing stars coincide.
At a triangle attachment the two internal inflows are $2/N$ each by
symmetry. Summing the squared inflows over the $m$ vertices gives
$m-1-X+8t/N^2$. Write $d_i$ for their expanded degrees, summing
to $N-4t$. Subtracting their centering terms and including the two
remaining targets in each triangle gives
$$
\mathcal G=m-1-X-\sum_{i\in T}1/d_i+(2m-1)/N+13t/N^2 .
$$
Each original leaf has expanded degree three. The other vertices satisfy
$\sum_{i\ \mathrm{nonleaf}}(d_i-2)=t-2$. Since
$1/2-1/d=(d-2)/6-P(d)$, the deficit is exactly
$$
\mathcal D=\frac{2t}3+\frac43-\frac{2m-1}{N}-\frac{13t}{N^2}
     +\sum_{i\ \mathrm{nonleaf}}P(d_i)+X .
$$
The independent exact calculation in `refinement_check.py` passed all 47
unlabeled trees of orders two through eight. It solves the original arc
systems for both vertex constants, verifying each ordinary triangle
target separately. The examples include two triangles joined directly,
unary subdivisions, and vertices of degree greater than three.

## Gain from contracting levels one through three

Take $t=\lfloor\sqrt{3n/2}\rfloor$ and distribute $M=n-4t+1$ subdivisions
as evenly as possible on the leaf edges of the recursively balanced full
binary tree. At each fixed depth $j$ the descendant side of any edge
has $s=t/2^j+O(1)$ leaves. At an internal head its volume is
$7s+3(s-1)+2M_s$ with $M_s=(s/t)M+O(s)$. Its fraction of total volume
is $2^{-j}+O(n^{-1/2})$. Contracting the first three levels into the
root removes $2+4+8=14$ vertices and saves
$$
\sum_{j=1}^3 2^j\,2^{1-j}(1-2^{-j})+O(n^{-1/2})
=17/4+O(n^{-1/2})
$$
in bridge costs. Add the 14 vertices to shortest pendant paths to
restore $n$. On surviving edges oriented away from the root, descendant
mass changes only on the paths to the inserted vertices. The total change
in $X$ there is $O(n^{-1/2})$, since each insertion contributes $2/N$ on
$O(\sqrt n)$ ancestor edges and the cost function has derivative bounded
by two. The new edges each have mass $O(n^{-1/2})$ on the terminal side.
The same estimates hold for any distribution of the 14 insertions among
the original pendant paths. The root degree changes from two to sixteen,
costing $P(16)=91/48$. All other penalty changes vanish. The net decrease
is therefore $113/48+O(n^{-1/2})$.

## Additional restricted optimality

In fact the gain $113/48$ is asymptotically best among contractions of
a bounded number of edges **between internal vertices of this original
balanced binary tree**, when freed vertices go to the pendant paths.
This comparison does not optimize the choice of the initial tree.

For any such contractions, the surviving-edge and insertion errors
remain $O(n^{-1/2})$ with a constant depending on the bound. The removed
edge at depth $j$ has benefit $F_j=2^{1-j}(1-2^{-j})$ to this accuracy,
uniformly even for changing $j$. Balanced recursion gives the same
leaf-count error at every depth. The penalty increment for a merged
component of degree $d$ absorbing another cubic branch is
$$
P(d+1)-P(d)=1/6-1/[d(d+1)] .
$$
These increments increase. Remove the deepest chosen contraction first
whenever its depth is at least five. Its benefit is at most $31/512$,
less than the increment $1/12$ for $d\ge3$. If its parent component
contains the root then $d\ge6$ because all edges up to the root are
already contracted there. Thus no such choice improves the limiting gain.

Partition the top fifteen vertices, at depths zero through three, by
the chosen contractions among them. Compared with merging all fifteen,
each separate nonroot part of size $h$ saves at most $h/6$ in the
root penalty, costs $P(h+2)$ at its own vertex, and forfeits the
benefit $F_j$ of the edge entering its shallowest vertex of depth
$j\in\{1,2,3\}$. Its most favorable further gain from depth-four
contractions is at most $11/320$. Indeed each gives $15/128$, initial
degree is at least three, and the third increment already exceeds
$15/128$. The maximum is achieved by two increments starting at three.
A root part able to absorb depth-four children has degree at least five,
so cannot gain from them. Thus each separate part loses at least
$$
F_j+P(h+2)-h/6-11/320=F_j-1/2+1/(h+2)-11/320 .
$$
This is strictly positive for $j=1,2,3$ using $h\le7,3,1$ respectively.
Hence all fifteen should be merged in this restricted comparison.
