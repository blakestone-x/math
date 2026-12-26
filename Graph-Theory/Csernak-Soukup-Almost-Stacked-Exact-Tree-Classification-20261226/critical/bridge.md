# The two-diamond family defeats the critical almost stacked test

*26 December 2026. Proposed computer-assisted proof with a direct obstruction.*

## The question and a correction

A configuration on a finite connected simple graph is a vector of
nonnegative integers. A move removes two at a vertex and places
one at a neighbor. The goals are to reach just one occupied vertex
(stacking) or total size one (clearing). The destination is free.
For clearing assume the graph is nonbipartite. A configuration is
almost stacked if at most one count exceeds one. For each goal let
$T$ be the least size starting at two at which every configuration
succeeds. Let $A$ be the analogous restricted threshold and $B$ one
plus the last size with a restricted failure.

Csernák and Soukup's [April Hypothesis 9.1](https://arxiv.org/abs/2604.22341v1)
and [October Hypothesis 3.2](https://arxiv.org/abs/2610.09650v1)
ask for $A=T$. Their computations ask whether some restricted
configuration fails at $T-1$, equivalently $B=T$. The October
[public account of the authors' clarification](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/outreach/2026-10-csernak-soukup/2026-10-13_AUTHOR_REPLY.md)
by John Fairfax-Ball identifies this as the intended question.

**Correction to our earlier checkpoint.** We missed Fairfax-Ball's
October repository when we called $B=T$ open. He had already
[distinguished and refuted the printed statements](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S003_AS_GAP_AND_ATTACKS.md)
and reported a nine-vertex counterexample to the critical version
for [stacking](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S015_G9_COUNTEREXAMPLE.md)
and [clearing](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S016_CLEAR.md).
Our earlier census stopped at eight vertices. We independently
recomputed the nine-vertex case. The example, the family and the
prediction of infinitely many failures belong to Fairfax-Ball.

## The result

Build a fixed nine-vertex graph $K$ as follows. The left diamond
has nonadjacent tips 5 and 6, each joined to both 0 and 3, with
0 adjacent to 3. The right diamond has tips 7 and 8 and middle
vertices 1 and 4. Join 6, 8 and 2 in a triangle. Call 5 and 7 the
ports. For $j\ge0$ join 5 to 7 by a new path of $2j+1$ edges.
Denote the resulting graph by $G_j$ and the central edge of this
path by $mn$, with $m$ on the side of 5. The graph has $2j+9$
vertices, is simple and stays connected after any single vertex
deletion. Indeed a cycle through both ports and hubs and one middle
vertex per diamond contains all but three vertices, each attached
to two different cycle vertices.

**Theorem.** Set $L=2^j$, $D=8L$, $M=2D-2$. Then

1. $(D-3)e_m+D e_n+e_2$ cannot stack.
2. Every almost stacked configuration of every size at least $M$
   clears.
3. The [last restricted failure](restricted.md) has size $M-1$, and
   every size from 2 through $M-1$ has a restricted failure.

Thus $A=B=M<T$ for **both** goals, using monotonicity of
unrestricted success above the order. This gives the infinite failure
assertion for the family $PB(4,4,2j,1)$ in Fairfax-Ball's
[generator](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/tools/s015_family2.py),
[CAM91 data](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/evidence/S015/cam91/summary.json) and S016.
The theorem leaves the exact value of $T$ undetermined
in general. For stacking the CAM91 rows give $T=M+1$ at
$j=0,1,2$, with the $j=2$ row expressly labeled as lacking a
second check. The intervening odd subdivision counts 1 and 3
give $B=T$ there. We do not infer a general formula from those rows. Each central vertex lies $j$ steps from its nearer port.

Why does one large pile lose its power to detect failure? To remove
the singleton at 2, a pebble has to reach it or the whole game has to
end there. With supplies split between the two central vertices,
the accounting leaves very few possible ways to empty the diamonds.
Tracing the last moves rules these out. With just one large pile the
player can choose how much to send down each arm. The triangles give
enough choices of remainders to spend the pile exactly.

For $j=0$ the graph has graph6 string **HCQTaXi**. [g9.cpp](g9.cpp)
enumerates all configurations of sizes 1 through 15. For each goal
a position loses just when it is not already a win and all legal
children lost on the preceding layer. There are two failures at
14, the displayed one and its reflection. All 2,304 restricted
positions there clear, as do all 490,314 positions at 15.
There are restricted failures at every size from 2 through 13.
Thus $(A,B,T)=(14,14,15)$ for either goal. Together with the
[order-eight replication](../census.txt) this checks the minimum
order independently. See the [direct proof](hand.md) for assertion
1 at every length. The remainder of this section proves assertion 2.

## Moving the singletons

We work at size $M$ or $M+1$ since two consecutive restricted
passes above the order suffice by [Theorem 1](../manuscript.md).
Indeed from any larger restricted configuration one move into an
empty neighbor, or a move into a singleton followed by a move back,
gives a smaller restricted configuration by a loss of one or two.
There is exactly one large pile, at $r$.

On a path starting at $r$, call distance along it from $r$ the depth.
Write $S=\sum 2^i$ over the depths $i$ of the selected singletons
and $q$ for their count. One may operate on any subconfiguration,
since adding fixed pebbles at any vertices preserves the legality of
every move. In particular, one may ignore all bits on a route
through the core while using it to send pebbles.

* **Send.** A path of length $h$ with selected singletons strictly
  inside can be emptied of these singletons while adding $p\ge1$ at
  its end at cost $p2^h-S$ from $r$. Supply all missing internal
  singletons at the usual costs $2^i$, then sweep a pair from $r$
  to the end. Send the remaining $p-1$ by ordinary doubling costs.
  Length zero means simply allocating $p$.
* **Collect.** If the farthest selected singleton is at $f\ge1$,
  give it one partner, supply every missing earlier singleton and
  move the resulting pair back along the path. This costs
  $3\cdot 2^f-3-S$ **net** from $r$, leaving one returned pebble.
  One more than the net cost must initially be present. The net
  cost plus $q$ is at most $2^{f+1}$. An empty collection costs zero.
* **Discard.** A surplus divisible by three can be removed at $r$
  while keeping a positive pile. Send two pairs to any one neighbor
  and one pair back, repeatedly.

These operations use [Csernák and Soukup, Lemmas 4.8–4.9 and (4.10)](https://arxiv.org/abs/2610.09650v1).
When collecting, we always collect first and reserve a positive
amount for a send or another operation at $r$.

## Case I. A pile near the middle of the added path

Include the ports as path vertices. Reflect so that the distances
to 5 and 7 along this path are $a=j-s$ and $j+1+s$ respectively,
where $s\ge0$. In this case $s\le2$. Put
$$
 \ell=2^a,\qquad b=2\cdot4^s,\qquad C=16\cdot 2^s.
$$
The two send costs per pebble before singleton credits are $\ell$
and $b\ell$, and the size is $C\ell-\delta$, $\delta=1,2$.
Let $v$ be the binary configuration on $K$, with a zero at the pile
if $a=0$. Write $S,q$ for the combined weight and number of bits
strictly inside the two arms. Define
$$
 H=-\delta-|v|+S-q\ge -2-|v|.
$$
Here $|v|$ is total size. Each plan has a cost bound of the form
$w\ell/2-k-S$ from the pile, with any overestimate divisible by
three. It suffices that the resulting core position clear and that
$$
 (2C-w)\ell+2(H+k)\ \text{be nonnegative and divisible by six}. \tag{I}
$$
The left side is twice the guaranteed surplus. Any actual surplus
can then be discarded.

1. Send $p,q'\ge1$ to the two ports respectively. The core
   position is $v+p e_5+q'e_7$. Take $w=2(p+bq')$ and $k=0$.
2. Collect on one arm of positive length $h$ ending at a port $t$.
   Send $p\ge1$ to the other port $u$. Write $2^h=F\ell$ and
   the other multiplier as $G\ell$, so $\{F,G\}=\{1,b\}$.
   Set $w=2pG+c$ and $k=3$. The core gets $p$ at $u$ in addition to
   its bits remaining after collection. Use any one of the following.

   * Collect only internal bits. Take $c=3F$. This uses $f\le h-1$
     in the collection formula, even allowing no bits since
     $3\cdot2^{h-1}-3\ge0$ is divisible by three.
   * If the port is occupied, collect through the port, removing that
     bit. Take $c=4F$.
   * If one or both middle vertices of this diamond are occupied,
     collect them and the port bit. Take $c=2(4-v_t)F$. Indeed
     supply a partner at one occupied middle vertex at cost
     $2^{h+1}$. If both were occupied, move the pair onto the other
     one. Now sweep back through the port and along the arm, having
     supplied each missing singleton down to and including the port.

Here is the entire finite test for (I). [upper.py](upper.py),
functions `plans` and `near`, uses $p+bq'\le C$ in plan 1
and $pG\le C$ in plan 2. Each winning core test finds and replays
ordinary moves. Check $a=0,\ldots,6$ with $a+s\ge1$, every permitted
$v$ and $H=-2-|v|,-1-|v|,-|v|$. The three values of $s$ give
9,216, 9,984 and 9,984 cases, all successful. For $a=5,6$ require
$w\le2C$. This suffices for all larger $a$ by steps of two since
$\ell$ quadruples, its residue modulo six is unchanged and the
left side cannot decrease. Increasing $H$ by three preserves (I).
This proves the claimed reduction for every pattern of internal bits.

## Transfer through the core

A table entry means that given any binary configuration $v$ on
$K$ and any residue modulo three, there is a positive input $p$
at the indicated vertex in that residue such that $p+|v|$ is at
most the bound, and the result can be moved to **exactly one**
at each output, empty elsewhere. For inputs other than 5 require
the input bit of $v$ to be zero.

| Input | Outputs | Bound | Bound less ordinary delivery costs |
|---|---|---:|---:|
| 5 | 7 | 54 | 22 |
| 0 | 5 and 7 | 23 | 5 |
| 6 | 5 and 7 | 17 | 5 |
| 2 | 5 and 7 | 20 | 4 |
| 0 | 7 | 30 | 14 |
| 6 | 7 | 23 | 15 |
| 2 | 7 | 28 | 20 |

**Finite proof.** For each row and bit pattern, try $1\le p\le54$.
The recursive test in `allin` of [upper.py](upper.py) accepts
equality to the target or a move to an accepted position. Every
recursive step decreases size. It retains and replays a path for
each of the three residues. The largest required total gives the
table. To obtain any positive multiplicity at each listed output,
add ordinary deliveries along shortest paths in $K$ at cost
$2^{\mathrm{distance}}$ per extra pebble. The last column bounds the
overhead above the sum of all ordinary delivery costs including the
first, counting the initial bits in the budget. The residue of the
whole input remains free.

Put $d=j+3$ so $D=2^d$. When a send of $p$ pebbles to depth $h$
passes through an output port of depth $g\le h$, request
$$
 p2^{h-g}-\sum_{g<i<h} 2^{i-g}v_i
$$
at that port, with $v_i$ the bits on the rest of this arm. This is
positive. It realizes the send and saves $2^i$ per internal singleton
beyond the port. Count any bit at the port itself in the core table,
except that a bit on the final target may be set aside throughout.
Completely ordinary arms use the send rule directly.

## Case II. The even cycle away from its middle

Take the cycle through the added path and $5,0,6,8,1,7$, of length
$2d$. Choose the representatives using reflection and twin symmetry.
We cover two possibilities here.

* The pile is on the added path with $s\ge3$. One arm runs through
  the core from 5 to 7, entering at depth $a$ and leaving at
  $a+5\le d-1$. The other is ordinary up to depth $d-1$.
* The pile is at 0 or 6 with $j\ge3$. The arms exit through the two
  ports, at depths $(1,4)$ or $(2,3)$ respectively.

Use the three vertices at depths $d-1,d,d-1$ around the antipode.
If any of the three has a bit, send positive numbers to the two
outside vertices of this triple with sum at most three, leaving its
original bits in place. One of $(1,1),(1,2),(2,1)$ always lets the
result clear within the triple. This is checked on all seven
patterns in function `ends` of [upper.py](upper.py).

If the triple is empty, collect all bits beyond the core on the arm
opposite the exit through 7, using no core bits. For the ordinary
arm this means all its bits. Their depths are at most $d-2$, so
the net cost plus their count is at most $D/2$. Send one through
7 to depth $d-1$. This ends with a single pebble.

For a pile in the core, use the table with both outputs if making
two sends, otherwise with output 7 alone. Total cost including
the bits is at most $3D/2+15+3$ in the first case and $D+15$
in the second. The extra three allows the bits on the triple.
Both bounds are at most $2D-2$ since $D\ge64$. Select the table
residue to leave a multiple of three at $r$ to discard.

For a pile on the added path use the first row. The input is itself
sent to 5, costing $\ell=2^a$ per pebble before the internal credits.
The overhead is at most $22\ell$, since counting each core bit once
costs at most counting it $\ell$ times. The bound for either case
is therefore $3D/2+22\ell+3\le2D-2$, using $D\ge64\ell$. As
$\ell$ is invertible modulo three, all three total cost residues
are still available. Internal bits never increase the stated bounds,
since each send credit pays for at least the one bit being counted.

## Case III. The pile is at 2

For $j\ge3$ use the cycle through 2 instead of the edge 6 to 8,
with length $2d+1$. The two ports have depth three. Name the four
vertices opposite 2 in cyclic order $u,x,y,v$, of respective
depths $d-1,d,d,d-1$.

* If both $x,y$ have a bit, or one does and the depth $d-1$
  vertex on the **other** arm has a bit, send to $u,v$ using
  one of $(1,1),(1,2),(2,1)$. Function `ends` checks all
  these binary patterns for clearing within the four vertices.
* If only $y$ of the middle two has a bit and $u$ is empty, collect
  the bits beyond port 5 on the $u$ arm, of depth at most $d-2$.
  Send one through 7 to $y$, absorbing the internal bits including
  any at $v$. The pair at $y$ clears by one move. Use reflection
  for the opposite case.
* If both middle sites are empty, collect beyond 5 down to depth
  $d-1$ and send one through 7 to $v$. Its final count of one
  or two clears.

Before overhead each plan costs at most $3D/2$ including internal
bits. The table allows overhead at most 20 and any residue.
Even allowing four more for unspent bits of the short path gives
$3D/2+24\le2D-2$.

For $j=1,2$ the remaining pile locations are 0, 6 and 2 up to
symmetry. [short.cpp](short.cpp) checks both sizes and all binary
assignments elsewhere by finding and replaying a sequence of legal
moves to one pebble. The numbers of configurations are respectively
$3\cdot2\cdot2^{10}=6144$ and $3\cdot2\cdot2^{12}=24576$.
This completes the proof. $\square$

## What the failed constructions taught us

Sending positive amounts down both arms alone leaves uncovered
residues, already for $s=0$ with a lone core bit at vertex 2.
Allowing a return along an arm saves the last three units in the
collection formula. Conversely, solving bare balance equations
permits spurious final stacks. An active part of a losing position
can have a formally balanced flow which has no possible last move.
The next section uses directed paths of last exits to detect this.
