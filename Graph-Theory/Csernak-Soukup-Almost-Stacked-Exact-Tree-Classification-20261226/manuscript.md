# Which sizes fool the almost stacked test?

*Research manuscript, 26 December 2026. Proposed proofs for review.*

## 1. What the test asks

On a finite simple connected graph of order $n\ge2$, put nonnegative integer
counts on the vertices. A move removes two pebbles from a vertex and adds one
to a neighbor. **Stacking** means reaching a configuration supported on one vertex.
**Clearing** means reaching total size one. The final location is free.
We consider clearing only for nonbipartite graphs. Zero moves are allowed.

Fix either goal. Call a configuration bad if it cannot reach the goal.
It is *almost stacked* if at most one count exceeds one. Write

- $T$ for the least $t\ge2$ at which every configuration of size $t$ succeeds,
- $A$ for the least $t\ge2$ at which every almost stacked configuration of
  size $t$ succeeds,
- $B$ for one plus the last size with a bad almost stacked configuration.

Existence of $T$ in these classes is due to Csernák and Soukup [CS1].
Unrestricted success is monotone above the order. A configuration of
size greater than $n$ always has a move, which lowers size by exactly one.
At every size from 2 through $n$ there is a terminal obstruction on
distinct vertices. Thus $n<A\le B\le T$.

Csernák and Soukup [CS1, Hypothesis 9.1, CS2, Hypothesis 3.2] proposed
$T=A$ for stacking on every such graph and clearing on every such
nonbipartite graph. Their analogy was Sjöstrand's cover pebbling theorem
[S]. A second pile gives extra moves, while isolated pebbles can be
expensive to remove. Their cited computations [D] looked for a bad
almost stacked configuration at $T-1$, testing $T=B$.
**Correction.** John Fairfax-Ball [F2] had already made this
distinction, refuted the printed hypotheses on the four-vertex
path and bull, and reported finite counterexamples to $T=B$ for
both goals. S003 gives $T=B$ for trees in Theorem 8 and records
the two exceptional path levels in CLM-0024. See also Levinstein
[L] for the printed failures and Eriksson [E] for the $T-3$
path level. We make no claim to these earlier results.

We determine the entire set of passing sizes on each tree. We also
bound the difference between the two restricted tests on **every**
graph and give simultaneous stacking and clearing results for an
infinite family with cycles in the [companion proof](diamond.md).

## 2. Two consecutive sizes suffice

**Theorem 1.** For either goal, $B$ is the first size $t>n$ for which
both $t$ and $t+1$ pass the almost stacked test. Any passing size
strictly below $B$ belongs to
$$
 \{B-2,\ B-3,\ B-6\}.
$$
In particular $B-A\le6$, sharply for both goals.

**Proof.** Every descendant of a bad configuration is bad. From an
almost stacked configuration of size at least $t+2$, let $r$ carry
the large pile. If a neighbor is empty, move one pair there. If it
is occupied, send a pair there and immediately send the resulting
pair back. In one or two moves the configuration is again almost
stacked. Induction proves the two-level assertion, also formalized
for any terminal goal in [Levels.lean](Levels.lean).

Put $M=B-1$. If $M=n$ there is nothing further to show.
Take a bad almost stacked configuration at $M$ with pile at $r$.
From any such failure, one may go down by three as long as the new
size is above $n$. Send two pairs from the pile to a fixed neighbor
and one pair back, restoring the neighbor [CS2, (4.10)]. The bound
on the new size ensures a sufficient pile. In the rest of this
proof each indicated descent is needed only if its end size exceeds
$n$. For a decrease by $d$ the initial pile is then at least $d+2$.

If $r$ has two distinct neighbors, changing each of their counts
from zero to one or one to zero costs respectively one or two moves
as above. With two empty neighbors we obtain losses 1 and 2. With
mixed counts we obtain the same losses separately. With two occupied
neighbors we obtain losses 2 and 4. Together with loss 0 and repeated
decrements by three, this covers all losses except possibly 1.

Suppose $r$ is a leaf with neighbor $s$. Then $s$ is empty. Otherwise
replace its singleton by two more pebbles at $r$. The resulting
configuration at $M+1$ has just one possible first move and it
recovers the bad configuration. It cannot already meet the goal.
For stacking the only concern is support originally confined to
$r,s$, but the pair out and back would then stack it. This contradicts
maximality. We now have loss 1. If $r,s,v,w$ form a simple path,
we can obtain a loss congruent to 2 modulo 3 at cost at most eight.

- For empty $w$, deliver one to $w$ using eight from $r$ and restoring
  intermediate counts, then move one pair from $r$ to $s$. This costs
  $7+1$ moves.
- If $w$ and $v$ are occupied, deliver one to $v$ using four from $r$,
  then move $v\to w\to v$. This costs five moves.
- If only $w$ of that pair is occupied, deliver two to $v$ using eight
  from $r$ and again move $v\to w\to v$. This costs eight moves.

All outputs are almost stacked. With the three-step descent only
losses 2 and 5 can be missing. If there is no such path the graph is
a star. The elementary star calculation in §4 below gives $A=B=T$
for stacking, the only applicable goal. Since size $M-d$ equals
$B-(d+1)$, the claim follows. Sharpness follows from Theorem 2 and
the diamond construction. $\square$

Two restricted passes need not imply an unrestricted pass.
Fairfax-Ball's nine-vertex graph has $(A,B,T)=(14,14,15)$ for
both goals. See our [replication and infinite family](critical/bridge.md).
The theorem above gives no universal bound on $T-B$.

## 3. Exact classification on trees

For a tree let $L$ count its leaves and define
$$
 N_r=L+\sum_{v:\deg v>1}\deg(v)\,2^{d(r,v)},\qquad M=\max_r N_r.
$$
By Fairfax-Ball [F, (4), Theorems 1.1 and 4.1], $T=M+1$ for stacking
and there is an almost stacked obstruction at $M$. Thus $B=T$.
See also [L] for an independent tree theorem. Neither the unrestricted
tree formula nor the score test used below is a claim of this paper.

**Theorem 2.** For a star (including the single edge) there are no
passing sizes below $T$. For a tree of diameter at least three, the
only possible passing sizes below $T$ are the following.

1. $T-3$ passes exactly when no leaf $r$ has $N_r=M-2$.
2. $T-6$ passes exactly when the first condition holds, no leaf $r$
   has $N_r=M-4$, and **every** maximizing leaf $r$ satisfies both
   of these conditions.
   - Its eccentricity is at least four.
   - No leaf at distance three from $r$ has a neighbor of degree
     at least three.

Thus $A$ is exactly $T$, $T-3$ or $T-6$. Computing the result takes
a linear number of integer arithmetic operations. For instance,
accumulate $W_r=N_r-L$ by summing the weights $\deg v$ at internal
vertices, doubling contributions across each edge toward a temporary
root. Reroot across an edge by halving the contribution on the side
being approached and doubling the other. Eccentricities are obtained
by the analogous maximum-distance passes. To test the last condition,
mark leaves with a neighbor of degree at least three and propagate
existence of a marked vertex at exact distances 1 through 3 by directed
edge messages, excluding immediate reversal. Per vertex and distance
one can total incoming indicators once, then subtract one for each
excluded edge. Integer lengths need not be bounded.

**Paths.** In particular on $P_k$ for $k\ge5$ the full set of premature
passes is $2^k-7,2^k-4$. For $P_4$ it consists of 12. The path
threshold $2^k-1$ is [CS1, Theorem 7.4], the level $2^k-4$ is
[E, Theorem 1.2]. For example all almost stacked configurations on
$P_5$ pass at 25, fail as a universal test at 26 and 27, pass at 28,
fail at 29 and 30, and pass forever from 31.

## 4. Proof of the tree classification

### Messages and deficits

Use [F, §3]. In a branch toward a parent an empty subtree contributes
zero. On a nonempty subtree add the vertex count to the incoming child
messages, giving $x$, and pass
$$
 F(x)=\begin{cases}
 2x-3&x\le1,\\
 x/2&x\ge2\text{ even},\\
 (x-3)/2&x\ge3\text{ odd}.
 \end{cases}
$$
The score at any vertex is its count plus all incident incoming messages.
A configuration stacks there exactly when that score is positive. In
particular the criterion handles moves in arbitrary order. Negative
messages represent the cost of emptying a branch, and a zero message
from a nonempty branch differs from an empty branch.

Root a size $t>n$ almost stacked configuration at its unique large
pile $r$. Call nonroot vertices active if their descendant subtree,
including themselves, is occupied. Each active vertex $v$ sends
$-C_v$ with $C_v$ positive and odd. In fact, writing $b_v\in\{0,1\}$
for its count gives
$$
 C_v=3-2b_v+2\sum_{u\text{ active child of }v} C_u .
$$
Unrolling this identity, the root score is $t-K$ for
$$
 K=\sum_{v\text{ active}}\big(3\cdot 2^{d(r,v)-1}-
                       (2^{d(r,v)}-1)b_v\big).                 \tag{1}
$$
When all nonroot leaves alone carry singletons, $K=N_r$ by [F, (13)–(15)],
or by summing the recursion. In particular $K\le N_r$. Relative to
this maximum, $N_r-K$ is the sum of the following nonnegative costs,
at depth $j$.

| Change | Cost |
|---|---:|
| Inactive leaf | $1+2^{j-1}$ |
| Inactive internal vertex | $3\cdot2^{j-1}$ |
| Active internal vertex with a singleton | $2^j-1$ |

Suppose a parent has score $s$. For an active child with effective
input $x\le1$, put $C=3-2x$. Since the parent side contains the
root pile, the child's score is
$$
 x+F(s+C)\le h(s),\qquad
 h(s)=\begin{cases}s/2&s\text{ even},\\ (s+3)/2&s\text{ odd}.\end{cases}
 \tag{2}
$$
There is equality if $s+C\ge1$. This follows by substitution
([Levels.lean](Levels.lean), theorem `transition`). Zero propagates
as zero. An inactive child of a vertex of nonpositive score has
score $F(s)<0$ and this continues throughout its subtree. Thus a
zero root score certifies failure. On an active path, an internal
vertex has $C\ge3$ if it has an active child, and $C\ge5$ if also
empty itself. At a terminal singleton $C=1$. In particular a parent
score of $-1$ gives score $-2$ at such a singleton, even though $h(-1)=1$.

For a star with $m\ge2$ leaves, $M=3m$. Use a pile of $2m+1$
on one leaf, one on every other leaf and none at the center. Its
root score is zero. One move gives loss 1 and is still almost stacked.
For loss 2 take the original pattern with pile $2m-1$. The root
score is $-2$, the center score $-1$ and all other scores $-2$.
These three examples and three-step descent cover every size
above the order through $M$. For the single edge $T=3$ and two
singletons fail.

### Which roots and patterns are possible?

Assume diameter at least three. All internal vertices have
$N_r\le M-6$. Indeed maximize $W_r=N_r-L$ among internal vertices.
If all $k$ neighbors are internal, let $D_j$ be their branch
contributions to $W_r$, summing to $W_r-k$. Rerooting at neighbor
$j$ gives $2W_r-3D_j/2$. The mean strictly exceeds $W_r$ for
$k\ge2$, a contradiction. Thus the maximizing internal vertex has
a leaf neighbor, whose weight is double its own. Its own weight
is at least $2+2\cdot 2=6$, proving the claim. At leaves all
$N_r$ have the same parity as $L$. Every leaf has eccentricity
at least three.

In the rest of the proof $M-5>n$. For example a maximizing leaf
sees at least two internal vertices, one at depth at least two,
and each internal vertex contributes at least four to $M$ in
place of one in $n$. A maximizing leaf has its neighbor empty
in the full leaf pattern. That bad configuration gives losses 0
and 1 and repeated decrements by three. In particular the test fails at $B-2$, and Theorem 1 leaves
only losses 2 and 5 to analyze.

At either level $t=M-d$ with $d=2,5$, a bad configuration has
a leaf root with even gap $g=M-N_r\le d$, cost $a=N_r-K\le d-g$,
and root score $-D$ where
$$
 D=d-g-a.
$$
The active set cannot omit any internal vertex. At depth one
omission would leave the entire off-root tree unoccupied, and at
depth at least two it costs at least six. For costs through five,
(1) allows only the following choices.

- Cost 0 is the full leaf pattern.
- Cost 1 adds the singleton at the root's unique neighbor.
- Cost 3 either adds one at an internal vertex of depth two or
  omits a leaf of depth two.
- Cost 4 combines costs 1 and 3.
- Cost 5 omits a leaf of depth three. Its parent must have another
  child to stay active. Conversely, this degree condition suffices.

There is no cost 2. Combinations are subject to retaining the active
internal vertices. In particular, a singleton added at a vertex
does not create a second copy of the same choice.

### Testing the two losses

For $d=2$, gap 2 gives failure with cost zero. For gap zero
the only possible deficits are 2 and 1. The first moves the
score through $-2,-1,1$ on the first two steps of a path to
a leaf of distance at least three. The second gives $-1,1$.
In both cases the equality condition in (2) holds since the first
two vertices are internal with active children. Thus the test passes
exactly as asserted.

For $d=5$, a gap of 2 gives a failure by the previous level and a
three-step descent. A gap of 4 permits cost 1 and hence score zero.
At a maximizing leaf, cost 5 gives a zero score whenever the indicated
depth-three omission is possible. The other cases are as follows.

- Cost 0 gives scores $-5,-1,1$ toward any leaf at distance at least
  three. The first child has $C\ge 3+2\cdot5$, so (2) applies
  with equality.
- Cost 3 gives $-2,-1,1$ on such a path. The depth-two vertex
  has an active child even if it acquired a singleton. Cost 4 gives
  $-1,1$.
- Cost 1 gives $-4,-2,-1,1$ if a path to depth four exists.
  The first child has $C\ge1+2\cdot5$. All three steps reach
  internal vertices with sufficient $C$. If the eccentricity is
  three, the score at depth one is $-2$, those at depth two are
  $-1$ at internal vertices and $-4$ at leaves, and all vertices
  of depth three are leaves of score $-2$. This is a failure.

This proves both directions of Theorem 2. $\square$

## References

- [CS1] Tamás Csernák and Lajos Soukup,
  [Stacking and clearing in graph pebbling](https://arxiv.org/abs/2604.22341v1),
  submitted 24 April 2026, especially §§7, 9–11.
- [CS2] The same authors,
  [The Almost Stacked Hypothesis](https://arxiv.org/abs/2610.09650v1),
  submitted 7 October 2026, especially §§1–5.
- [S] Jonas Sjöstrand, [The cover pebbling theorem](https://doi.org/10.37236/1989),
  Electronic Journal of Combinatorics 12 (2005), Note 22.
- [D] Lajos Soukup, [cited implementation, lines 178–225](https://github.com/lajossoukup/pebbling/blob/701cdd93dd19869a9b90947edd6361efd81cfc1f/pebbling.py#L178-L225),
  [atlas driver](https://github.com/lajossoukup/pebbling/blob/701cdd93dd19869a9b90947edd6361efd81cfc1f/atlas_ash_report.py#L64-L72).
- [F] John Fairfax-Ball,
  [The stacking number of a tree](https://arxiv.org/abs/2609.31811v2),
  revision of 9 October 2026.
- [F2] John Fairfax-Ball, [Almost Stacked Proof](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/README.md),
  October 2026, [S003](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S003_AS_GAP_AND_ATTACKS.md),
  [S015](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S015_G9_COUNTEREXAMPLE.md)
  and [S016](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S016_CLEAR.md).
- [L] Salem Levinstein, [Unconditional Resolution of the Tree Stacking
  Conjecture and Counterexamples to the Literal Almost Stacked Hypothesis](https://doi.org/10.5281/zenodo.24519728),
  25 November 2026, [source, Proposition 2](https://github.com/s66lem/conjectures/blob/43c9941b7c035462c70621511691bae594f87596/results/csernak-soukup-tree-stacking/paper.tex#L48-L56).
- [E] Lluis Eriksson, [Unconditional Linear-Edge Perfectly Pebblable Graphs,
  Razor-Sharp Cone Boundaries, and Infinite Level-Wise Refutation of the
  Almost Stacked Hypothesis on Paths](https://doi.org/10.5281/zenodo.24731571),
  29 November 2026, Theorem 1.2.
