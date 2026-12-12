# Ordinary order 26 at rank 20: every decorated girth-five case

**Theorem.** Let a connected simple bridgeless cubic graph on 26 ordinary vertices have six distinct edges subdivided once. If the resulting graph $U$ has girth at least five, then $U$ has an acyclic matching of size at least nine. The girth condition is on $U$, not just on the cubic seed. The result does not require a limit on the packing of short cycles.

The six subdivision vertices, called units, are independent. Each radius-two ball about a unit has seven vertices, since identifications would make a triangle or square. The balls cannot all be disjoint in the 32-vertex graph. Choose nearest units $x,y$ at distance $d\in\{2,3,4\}$.

## Two-port lift

Use the [two-port replacement argument](rank20-o24-o26-decorated-girth-six.md): delete an induced tree $T$ and all but two of its outside neighbors. Assume the retained ports $u,v$ are distinct and nonadjacent, each has exactly one neighbor in $T$, and those two anchors are joined by an edge in a perfect matching of $T$. Add a synthetic edge $uv$. An acyclic matching of the smaller graph lifts with a gain of $|V(T)|/2$. If $uv$ is not matched, add the perfect matching of the tree. If it is matched, switch it and the matching edge of the anchors to the two spokes. In either case a selected synthetic edge is replaced by a tree, while at most one attachment is possible when that edge is not in the induced endpoint graph.

The smaller graph is still simple and subcubic. [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076) yields a matching of size at least the ceiling of one quarter of its order after omitting isolated vertices, provided none of its components is $K_{2,3}$, $K_{3,3}$, or a once-subdivided $K_4$. Each of these three graphs retains a cycle of length at most four after deleting any one edge. Thus no such component can arise in an induced subgraph of $U$ even after adding the single synthetic edge.

## Distance two

Let $a$ be the common neighbor of $x,y$ and $t,s$ their other neighbors, respectively. The tree $t-x-a-y$ has matching $tx,ay$. Keep the ports at $a,y$ and delete the two neighbors attached at $t$. Their only possible collision with a retained port is at $y$, when $ts$ is present, since a repeated attachment at distance at most two makes a cycle of length at most four. If there is no collision, the two-port lift applies. No outside isolate can have both of its neighbors among the two deleted vertices attached at $t$, since that makes a square. The residual graph has 26 vertices and gives seven matched edges.

If $ts$ is present, use the induced path $x-t-s-y$, matched by $xt,sy$. Delete the path, $a$, and one of the external neighbors $T,S$ at $t,s$; retain the other. The two ports are distinct and each has a unique path attachment, by girth. The retained port cannot be adjacent to $a$ or the removed port, as that would give a square, so it is not isolated. Any other isolate must be adjacent to both deleted outside vertices, since every original vertex has degree at least two, and it is therefore the unique possible third neighbor of $a$. The residual has at least 25 nonisolated vertices and gives seven edges. Restoring the path adds two and attaches to the selected exterior at most once.

## Distance three

Use the path $x-a-b-y$, matched by $xa,by$, and keep the ports at $x,a$. The four outside neighbors are distinct: the only possible repeated attachment in girth five would be at $x,y$, contradicting their distance three. The preserved ports are nonadjacent by girth. A vertex outside the closed neighborhood can only become isolated if it has degree two and sees both deleted ports (those at $b,y$). But adjacency to the port at $y$ puts a unit at distance two from $y$. There are no isolates after adding the synthetic edge. The residual has 26 vertices, and the two-port lift gives $7+2=9$.

## Distance four

Use the path $x-a-b-c-y$ and the third neighbor $w$ of $b$. The vertex $w$ is ordinary because its distance from $x$ is at most three. The induced tree on these six vertices has matching $xa,bw,cy$. Among outside attachments, repeats can only join the neighbor at $x$ or $y$ with a neighbor at $w$: attachments at distance at most two are ruled out by girth, and the other pairs at distance at least three would give a route between $x,y$ of length at most three.

If an end is clean, orient the path so that it is $x$, and keep the ports at $x,a$. These have unique attachments and are nonadjacent by girth. Delete the distinct neighbors at $c,y,w,w$ and the tree; there are at most four outside deletions. A degree-two outsider cannot see both neighbors at $w$ (a square), nor can it see either neighbor at $c$ or $y$ without being within distance three of $y$. An isolated ordinary outsider needs three deleted neighbors. It cannot see both of those at $w$, so it must see both neighbors at $c,y$. At most one vertex has both of these common neighbors, since two would give a square. This argument still holds when the two groups of deleted neighbors overlap. Thus there are at least $32-6-4-1=21$ nonisolated residual vertices. The lift gives $6+3=9$.

If both ends collide, the tree and the two colliding neighbors form a theta with paths
$$
 b-a-x-u-w,\qquad b-c-y-v-w,\qquad b-w.
$$
These eight vertices induce precisely the displayed theta: the units have no additional edges, $b,w$ already have three internal incidences, and any further internal link among $a,c,u,v$ would create a triangle or square. The only outside attachments are at $a,u,c,v$, with ports $A,U,C,V$, respectively. Here the uppercase port $U$ denotes a vertex, not the original graph. All ports are ordinary, since any is within distance two of $x$ or $y$. By girth the only possible repeated identities are $A=V$ or $C=U$; every other attachment pair has distance two within the theta and would make a square. In particular $U\ne V$.

Delete the eight vertices and the port at $u$. Select the other six theta vertices, omitting $a,c$, with matching $bw,ux,vy$. Their induced graph is a tree and can meet the selected exterior only through the single attachment at $v$. An exterior vertex that became isolated must have touched the module; otherwise it lost at most one neighbor. Such a vertex is ordinary and must have had at least two neighbors inside the module, because we removed only one outside vertex. The only surviving repeated port is potentially $A=V$, so there is at most one isolate. At least $32-9-1=22$ nonisolated vertices remain, giving at least six acyclic matching edges; adding the three tree edges completes the proof.

All cases give nine. A decorated girth of four or less is not covered here.
