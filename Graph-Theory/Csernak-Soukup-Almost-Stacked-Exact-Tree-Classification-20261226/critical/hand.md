# A direct proof of the two-port obstruction

Use the graph with two sides indexed by $i\in\{0,1\}$. Each side has a port (5 or 7), two twins (0,3 or 1,4) and a hub (6 or 8). A triangle on the port and twins shares the twins' edge with a triangle on the twins and hub. The hubs and vertex 2 form a triangle. Join the ports also by a path of length $2j+1$ with central edge $mn$, and let $L=2^j$ with $j\ge0$. We claim the configuration
$$
 (8L-3)e_m+8Le_n+e_2
$$
does not stack.

Suppose otherwise. Call the edges off the long path the core edges. Define $x_i$ as the signed amount supplied to port $i$ by moves on the path (one per arrival less two per departure), plus any initial pebbles at this port (needed for $j=0$), **minus the size of the final pile if it is on that port**. The final pile is considered a path pile at either port. Every vertex touched by a move has a directed path of used edges to the final vertex. Indeed, follow last departures, whose times strictly increase. The same applies to a vertex initially occupied. A directed path between core vertices can be chosen simple, so every excursion onto the long path must traverse it entirely.

Give the two central vertices weight 1 and double the weight with every step outward toward the ports, giving each port weight $L$. A move from weight $v$ to $w$ costs $2v-w\ge0$. Write $D$ for the sum of these costs over the path moves and $F$ for the final weight on the path, including its ports. Telescoping gives
$$
 L(x_0+x_1)+D+F=16L-3.
$$
Doubling every weight on just one side, including its central vertex, still makes all path moves have nonnegative cost. The initial path weight is then strictly below $24L$. Thus
$$
 x_0+x_1\le15,\quad 2x_0+x_1,\ x_0+2x_1\le23. \tag{1}
$$
Under alternating signs along the path, each move changes signed mass by a multiple of three, and the initial signed mass is $\pm3$. Thus if the final pile is off the path then $x_0\equiv x_1\pmod3$. If the pile is on the path and $x_0\equiv x_1\pmod3$, the pile size is divisible by three.

## Accounting on the core

Use lower-case vectors of length two, with upper-case letters for their coordinate sums. Count the directed core moves by side.

| Vector | Moves |
|---|---|
| $p,q$ | port to twins, twins to port |
| $d,e$ | twins to hub, hub to twins |
| $t$ | between the two twins |
| $a,b$ | hub to 2, 2 to hub |
| $r$ | hub to opposite hub |

Let $u,v$ count final pebbles at the hubs and twins by side, and $w$ be the final count at 2. At most one of $U,V,w$ is nonzero. Write $r^*$ for $r$ with its coordinates exchanged. Balancing twice the number of departures less the arrivals gives
$$
 A=2B+w-1,\quad
 d=2e+2a+2r-b-r^*+u,\quad
 p=2q+2d+t-e+v,
$$
$$
 x=2p-q=3q+4d+2t-2e+2v.
$$
Consequently
$$
 3Q+6E+12B+4R+2T+8w+4U+2V=x_0+x_1+8\le23. \tag{2}
$$
Nonnegativity of $d$ is important. We have made no sign assumption on $x$.

For a pile on the path, $w=U=V=0$ forces $B=A=1$. Reaching a port from 2 requires $E,Q\ge1$, so (2) gives $E=Q=1$, $R=0$ and $T\le1$. The unique move out of 2 goes to the side indicated by $b$. To reach the path, the moves counted by $e,q$ must be on that same side. Therefore $d=2a+b$ and $x=8a+5b+2t$. By (1), $a$ must point to the opposite side from $b$, and $t$ must vanish on the side of $a$. This leaves only $(8,5),(8,7)$ up to reflection.

For a pile off the path we use $x_0\equiv x_1\pmod3$. The following observations can be applied in either order of the coordinates.

1. If $x\ge0$, no entry can be at least 12 by (1). Also $x=(8,4)+3q+2t$ with $3Q+2T\le3$ is impossible. Congruence forces $t=(1,0)$, and $(10,4)$ violates (1).
2. The vector $6e+8a$ with $E=A=1$ violates congruence.
3. Suppose $x=(8,0)+3q+2t$ with $3Q+2T\le7$, $d_1=0$, and the final pile at 2 or a hub. Then $t_0\le1$ by (1). Congruence gives $t_1-t_0\equiv1\pmod3$, so $t_1>0$. For the active twins on side 1 to reach the final vertex they must exit by their port, forcing $q_1\ge1$ and a directed traversal of the entire long path. The budget and congruence now force $t_1=q_1=1$, $t_0=q_0=0$. This gives $(8,5)$.

We examine each possible final location.

**Vertex 2.** We have $w=1$ or 2. In the former case there must be an arrival at 2, since the last move ends there. Thus $B=1,A=2$ by (2), and $E=R=0$, $3Q+2T\le3$. Nonnegativity makes $d=2a-b$ either $(3,0)$ or $(2,1)$ after reflection. Both violate observation 1. For $w=2$ we have $B=0,A=1$ and $3Q+6E+4R+2T\le7$. If $E=1$ we obtain observation 2. If $R=1$, nonnegativity of $d=2a+2r-r^*$ puts $a$ opposite $r$, so $d$ is $(2,1)$ up to reflection and observation 1 applies. If $R=E=0$ we are in observation 3.

**A hub.** Now $B=A=1$, $U=1$ or 2, and
$$
 3Q+6E+4R+2T+4U\le11.
$$
When $R=0$, the first hub reached from 2 must be the final hub. Reaching the opposite one without a direct hub crossing would require $E,Q\ge1$, exceeding the budget. Thus $u=Ub$ in this case. For $U=2$ we have $R=E=0$ and $d=2a+b$, excluded by observation 1. For $U=1,R=0$ we have $d=2a+2e$ and observations 2 or 3 apply according as $E=1$ or $0$. For $R=1$ we have $U=1,E=0,3Q+2T\le3$. If $u=b$, nonnegativity of $d=2a+2r-r^*$ puts $a$ opposite $r$. Otherwise reaching the final hub forces $r=b$, giving $d=2a+b$. In both cases observation 1 applies.

**A twin.** Here $B=A=1$ and reaching a twin from 2 requires $E\ge1$. Thus $E=1,R=0$, $e=b$, and
$$
 d=2a+b,\qquad x=8a+2b+3q+2(t+v),\qquad 3Q+2(T+V)\le5.
$$
If $a=b$, (1) forces $q,t,v$ all zero on this side. Then 2 cannot reach the final twin on the other side. Otherwise $x$ starts at $(8,2)$ up to reflection. Congruence and $1\le T+V\le2$ force $t+v=(1,1)$, violating (1).

## The final cost

For a pile off the path the only surviving candidate has $x_0+x_1=13$ and needs a directed traversal. Moving from one port to the center costs $3(L-1)$ by telescoping inward steps, and crossing the central edge costs one more. Only $3L-3$ is available.

For a path pile of weight per pebble $k$, a directed route from 2 reaches it from some port, costing at least $3(L-k)$ along the path. If $x_0+x_1=15$, even a single final pebble gives $D+F\ge3(L-k)+k\ge L$, exceeding the available $L-3$. If $x_0+x_1=13$, the candidate $(8,5)$ has congruent entries, so the pile has size at least three and $D+F\ge3L$, exceeding $3L-3$. These contradictions prove non-stackability.
