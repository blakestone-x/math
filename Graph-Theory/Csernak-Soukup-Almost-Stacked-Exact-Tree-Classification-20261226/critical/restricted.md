# Exact last restricted failure in the two-diamond family

Use the graph and notation of [the direct obstruction](hand.md), with $j\ge0$, $L=2^j$, $M=16L-2$. The side containing 5 is side 0 and the side containing 7 is side 1.

**Theorem.** The almost stacked configuration
$$
 (16L-6)e_m+e_1+e_4+e_2
$$
cannot stack. It has size $M-1$. Together with the clearing upper bound in [the family theorem](bridge.md), this gives $B=M$ exactly for both goals.

**Proof.** Assume a successful stacking sequence. We count the core moves by the vectors of [hand.md](hand.md), with $w$ the final count at 2, $u,v$ the vectors of final counts at the hubs and twins, and ports assigned to the path. Write $x_i$ for the signed net supply to port $i$ from path moves, plus any initial pebbles at that port, less any final pebbles there. The initial term accounts for $m=5$ when $j=0$. As before $x=2p-q$.

There are now two initial singletons among the right twins. Thus, with $\epsilon=(0,1)$,
$$
 A=2B'+w-1,\qquad d=2e+2a+2r-b-r^*+u,\qquad
 p=2q+2d+t-e+v-2\epsilon,
$$
where $B'=b_0+b_1$ distinguishes this sum from the threshold $B$. The symmetric path weights of [hand.md](hand.md) give $L(x_0+x_1)\le16L-6$. Summing the balances gives the finite bound
$$
 3Q+6E+12B'+4R+2T+8w+4U+2V=x_0+x_1+12\le27.
$$
If $w>0$, then $A\ge1$ because the last move ends at 2.

A further necessary condition comes from the **first** move reaching a right twin. Each right twin starts with one pebble. Without an arrival neither can move, so they cannot both remain untouched. If $p_1=0$, the first arrival must be from the right hub, giving $e_1>0$. Before this arrival the hub can receive nothing from those twins, and it starts empty. Hence $b_1+r_0\ge2$.

For the rest of the proof instead assign weight $2^h$ at distance $h$ from $m$ along the added path. Write $c_i=1+i$ so that port $i$ has weight $c_iL$. Put
$$
 s=16-x_0-2x_1.
$$
The sum $D$ of path-move costs plus the final path weight $F$ satisfies
$$
 D+F=sL-6.
$$
In particular $s\ge1$. Each move now costs either zero or three times its destination weight, so $D\equiv0\pmod3$.

**Final vertex off the path.** Here $s\equiv0\pmod3$. Every endpoint of a used core edge has a directed route to the final vertex by following last departures. Any path excursion on a simple such route traverses the whole added path. A traversal from port $i$ costs at least $3(c_iL-1)$ on the way to $m$. Thus it is allowed only if $s>3c_i$. In a necessary reachability test we may include all port-to-port arcs satisfying that inequality.

**Final vertex on the path.** Every endpoint of a used core edge must be able to reach some port within the used core edges. In particular, following a simple directed route from 2 to the final vertex, there is a last core edge entering a port $i$ with $q_i>0$. From there the route stays on the path. Let $k$ be the weight of the final vertex and let $N\ge1$ be the final pile size. Then
$$
 Nk\equiv sL\pmod3,\qquad
 D+F\ge \max\bigl(Nk,\ 3c_iL+(N-3)k\bigr).
$$
The second bound follows by telescoping, since moving from weight $z$ to $z'$ costs $2z-z'\ge3(z-z')$.

Let $m_i\in\{1,2,3\}$ be the unique integer in that range with $c_i m_i\equiv s\pmod3$. We claim $D+F\ge c_i m_iL$. For $N\ge3$ this follows from the second bound. For $N<3$ we have $m_i\le2$ since neither $N$ nor $k$ is divisible by three. If $k<c_iL$, the powers of two give $k\le c_iL/2$, so the second bound is at least $2c_iL$. If $k\ge c_iL$, the positive integer $Nk/(c_iL)$ is congruent to $m_i$ modulo three and hence at least $m_i$. In all cases a necessary condition is that some $i$ have $q_i>0$ and $s>c_i m_i$.

## A smaller budget rules out every flow

Put $2K=s+3q_0$. Substituting $x_1=2p_1-q_1$ into the summed balance above shows that $K$ is an integer and
$$
 K+q_1+3E+6B'+2R+T+4w+2U+V+p_1=14. \tag{1}
$$
Every term is nonnegative. For a final vertex off the path, $K$ is positive and divisible by three, so $K\ge3$. For a final vertex on the path, in fact $K\ge4$. Indeed for the port $i$ above, $s>c_i m_i$ and $s\equiv c_i m_i\pmod3$. If $i=0$, then $s\ge4$ and $q_0\ge1$, so $2K\ge7$. For $i=1$, $s\ge5$. If $q_0=0$, then $s$ is even, so $s-2m_1$ is a positive multiple of six and $s\ge8$. This proves both bounds.

Use the directed route from vertex 2 to the final vertex. To leave the hub triangle it must use some $e$ move. To leave the set consisting of vertex 2 and just hub $i$, it must use an $e_i$, $r_i$ or $b_{1-i}$ move. Allowing for the final vertex to be inside these sets gives
$$
 E+w+U>0,\qquad e_i+r_i+b_{1-i}+w+u_i>0\quad(i=0,1). \tag{2}
$$
For the count of arrivals at vertex 2 we always have $A\ge1$. When $w>0$ use the last move as above. Otherwise $A=2B'-1$ is odd.

**Final vertex a twin or on the path.** We have $w=U=0$, $B'\ge1$, $E\ge1$ by (2) and $K+V\ge4$. These terms already spend at least thirteen units in (1). Thus $B'=E=1$ and $R=0$. The first arrival condition forces $p_1>0$, since $B'+R<2$. Therefore $p_1=1$, $q_1=T=0$ and $V\le1$. By (2) the unique $e$ move and the unique $b$ move are on the same side. The right hub and twin balances now give
$$
 d_1=2a_1+b_1,\qquad 3=4a_1+b_1+v_1.
$$
This is impossible since $0\le b_1+v_1\le2$.

**Final vertex a hub or vertex 2.** Here $V=0$ and
$$
 H=6B'+4w+2U\ge8,
$$
because $2B'+w\ge2$ and $w+U>0$. Since $K\ge3$, the remaining terms in (1) cost at most three. Thus $B'\le1$. If $p_1=0$, the first arrival condition would require $E\ge1$ and $R\ge1$, costing at least five. Hence $p_1\ge1$ and $E=0$. In fact $q_1+T+p_1\ge2$, since equality to one would give $q_1=T=0$ and $p_1=1$, contrary to the even value $2d_1-2$ from the right twin balance. Since $H$ is even and $K$ is a multiple of three, we get
$$
 H=8,\quad K=3,\quad R=0,\quad q_1+T+p_1=3.
$$

Either $w=2,B'=U=0$ or $w=0,B'=U=1$. In the second case (2) forces $b=u$, also true in the first. Thus $A=1$ and $d=2a$.

The right twins start occupied. To reach the final vertex from a right twin without using a $d_1$ move requires traversing the path from port 1 (vertex 7), hence $s>6$. But $s+3q_0=6$. Consequently $d_1>0$, giving $a_1=1,d_1=2,d_0=0$. Now $p_1=2q_1+2+t_1$, so $3q_1+t_0+2t_1=1$. In particular $t_0=1$. The active left twins must have an exit. Since $d_0=0$, they need $q_0>0$, giving $s\le3$. Their route must traverse the path from port 0 (vertex 5), requiring $s>3$. This last contradiction proves non-stackability. $\square$

**The first restricted pass.** Returning to the threshold notation of
[the family theorem](bridge.md), we have $A=B=M$ for both goals. The vertex $m$ has at least two distinct empty neighbors even when $j=0$. Make zero, one or two moves from $m$ to distinct empty neighbors. Each resulting configuration is still almost stacked and cannot stack, since it is a descendant of the obstruction. Their sizes $M-1,M-2,M-3$ cover all residues modulo three. From any of these one may reduce the pile at $m$ by three repeatedly, while keeping at least one there, by sending two pairs to a neighbor and one pair back. For every size from $|V(G_j)|+1$ to $M-1$, start with the corresponding residue and reduce to that size. The remaining pile stays positive because there are at most five singletons away from $m$. At sizes two through $|V(G_j)|$ terminal configurations supply restricted losses. This establishes the claimed first pass.

**Independent finite check.** [restricted.py](restricted.py) enumerates the 56,594 nonnegative tuples in the initial budget with upper bound 27 for each choice of the final side. It enforces that at most one of $w,U,V$ is positive, places any positive hub or twin final count on the chosen side, splits $A$ in all ways, and computes $d,p,x$. For the reachability tests it contracts the two twins on each side, a relaxation that preserves every directed route. The seven contracted vertices are the two ports, the two twin pairs, the two hubs, and vertex 2 in that order. Seven rounds of backward reachability suffice. Only the endpoints of actual core arcs must pass the test, even when auxiliary arcs are allowed. No tuple passes. The enumeration is independent of $j$ and uses integer arithmetic throughout. The separate [SMT calculation](restricted-z3.py) keeps the twins distinct.

**Formal checks.** [Restricted.lean](Restricted.lean) checks the
initial budget identity, traversal and endpoint inequalities.
[Eliminate.lean](Eliminate.lean) proves (1), the bounds for $K$ and
the arithmetic contradiction from the balances and necessary cut
conditions in the theorem `noRestrictedFlow`. Its `B` and `k` are
$B'$ and $K$. The derivation of these conditions from legal moves
and the descent to smaller levels are on paper.
