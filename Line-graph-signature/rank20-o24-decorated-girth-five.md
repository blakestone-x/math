# Ordinary order 24 at rank 20: every decorated girth-five case

**Theorem.** Let a connected simple bridgeless cubic graph on 24 ordinary vertices have seven distinct links subdivided once. If the resulting 31-vertex graph has girth at least five, it has a nine-edge acyclic matching. The girth restriction concerns the subdivided graph.

Use the notation and constructions of the [ordinary-order-26 girth-five proof](rank20-o26-decorated-girth-five.md). The radius-two packing, chosen minimum unit distance $d\in\{2,3,4\}$, matching lifts, and exclusion of the [Fürst–Rautenbach](https://arxiv.org/pdf/1710.10076) exceptional components are unaffected. The residual vertex counts require the following adjustments.

## Distances two and three

At distance two without the pentagon collision, and at distance three, the four-vertex tree with two retained ports of the earlier proof leaves 25 nonisolated vertices. The matching bound gives seven, and the lift adds two.

In the distance-two pentagon collision, use the same path $x-t-s-y$ and delete the common neighbor $a$ of $x,y$ and one of the two external ports. The only possible isolate outside the path and its ports is the third neighbor of $a$, and it can become isolated only if it has degree two and its other neighbor is the deleted port. Choose to keep that port if necessary. The kept port itself is not isolated, by the same square exclusion as in the earlier proof. Thus 25 nonisolated vertices remain, giving seven before restoring the two tree edges.

## Distance four

Use the tree $T=x-a-b-c-y$ with the third neighbor $w$ of $b$ attached at $b$. If both end attachments collide with the two outside neighbors of $w$, the [eight-vertex theta argument](rank20-o26-decorated-girth-five.md#distance-four) leaves at least $31-9-1=21$ nonisolated vertices. Its one-port lift gives $6+3=9$. If only one end collides, use the other end as the two retained ports, exactly as in the earlier proof. A collision among the deleted attachments saves at least one deletion, and there is at most one isolate; again at least 21 nonisolated vertices remain.

It remains to consider six distinct boundary vertices, denoted $X,A,C,Y,P,Q$ at $x,a,c,y,w,w$, respectively. Try each of the two choices of retained port pair: $X,A$ or $Y,C$. Each leaves 21 vertices. If either residual has no isolates, its matching and the three tree edges suffice. Otherwise the isolate in the first residual is an ordinary vertex $z_R$ adjacent to $C,Y$ and one of $P,Q$, by the neighborhood argument of the earlier proof. The second residual similarly yields $z_L$ adjacent to $X,A$ and one of $P,Q$. These vertices are distinct and outside the closed neighborhood of $T$.

Enlarge $T$ by $X,z_L,Y,z_R$. The resulting subgraph $T^*$ is an induced tree on ten vertices. The degrees of $z_L,z_R$ are accounted for, no second link from $X$ or $Y$ to $T$ is possible by distinct boundary attachments, and an $X-Y$ edge would make the distance between $x,y$ at most three. Extend the earlier tree matching by $Xz_L$ and $Yz_R$, obtaining a perfect matching of $T^*$.

Delete $T^*$ and its full boundary $B$. The boundary is contained in $\{A,C,P,Q,D_X,D_Y\}$, where $D_X$ is the possible third neighbor of $X$ other than $x,z_L$, and $D_Y$ is defined symmetrically. Hence $|B|\le6$. There are ten edges from $T^*$ to $B$: all ten tree vertices have degree three except the two units, and nine tree edges consume 18 incidences. Consequently at most $3|B|-10\le8$ edges go from $B$ to the remaining graph.

An isolated unit in the remainder can see neither $A,C$ nor $D_X,D_Y$, since that puts it at distance at most three from $x$ or $y$. Thus it would have to see both $P,Q$, giving a square through $w$. All possible isolates are therefore ordinary and use three edges to $B$ each. There are at most two. The remainder has at least $31-10-6-2=13$ nonisolated vertices and inherits girth at least five. Its matching has size at least four. The five matching edges of the tree have no attachment to the remaining exterior, giving nine in total.

This proves all decorated girths at least five at ordinary order 24. Lower decorated girths are not addressed.
