# Six cyclic contact arcs in the h=6 branch

Assume a nineteen-point nine-distance counterexample has strict hull H of size six, nonextreme set I of size thirteen, and largest distances D>d. Use the proved union-cover bound tau(G_D union G_d)=6 and the local nonextreme d-degree bound two.

Put K=intersection_{u in H} closed_disk(u,d). Every point of I lies in K. The thirteen sites of I are not collinear: a collinear thirteen-point set has at least twelve distances, while I has at most seven. Thus K has nonempty interior.

Every u in H has a d-neighbor in I. Otherwise H minus u would cover all D- and d-pairs, contradicting the cover bound. Here D-pairs lie entirely in H, d-pairs never join two nonextremes, and all remaining pairs touching H minus u are covered.

For any u, its contact C_u=boundary_disk(u,d) intersect K is one nonempty closed circular arc or a singleton. Indeed, on the circle u+d*w the constraint from each other center v is w dot(v-u)>=|v-u|²/(2d)>0. Each constraint is an arc shorter than pi, and their nonempty intersection is connected by unwrapping about a common direction.

No C_u is a singleton. If it were {p}, the actual d-neighbor of u in I would have to be p. This singleton contact must be at a junction of at least two positive boundary arcs of K: it cannot occur in the interior of one positive arc, since distinct equal-radius circles cannot have the required internal tangency; external tangency would destroy the interior of K. Consequently p would have at least three d-neighbors, contrary to the degree-two theorem.

Therefore all six disks contribute one positive boundary arc. Their relative interiors are disjoint. At any junction exactly two positive arcs are incident, since the boundary locally has two sides and distinct circles cannot share an arc. The boundary of K therefore consists of these six arcs and their six distinct junctions.

## Cyclic order

At a point p of the positive arc belonging to u, its outward unit normal is n=(p-u)/d. For every other hull center v, the disk constraint implies

    n dot(v-u) >= |v-u|²/(2d) > 0.

Thus u is the unique minimizing hull vertex for the linear functional n dot x. As the boundary of a convex body is traversed, its outward normal direction rotates in cyclic order (including the normal intervals at corners). The minimizing normal cones of the six hull vertices occur in their hull order. Since each of the six labels occurs on a positive arc, the six contact arcs have precisely that same cyclic order, up to reversal of the traversal convention.

Every double-supported nonextreme site is therefore a junction belonging to two adjacent hull vertices. There is at most one such site for each adjacent hull pair. Equivalently, replace every double-supported nonextreme site by an edge joining its two hull neighbors: the resulting simple graph is a subgraph of the six-cycle on H. Single-supported nonextremes give private spokes; unsupported sites have no d-spokes.

## Exact incidence accounting

Let S be the number of supported nonextreme sites, J the number of occupied junctions, and e the number of d-pairs entirely in H. Then

    E_d(I,H)=S+J,    0<=J<=6,
    m_d=S+J+e.

Write t=13-S for the unsupported count. Since m_d>=20,

    J+e >= 7+t.

In particular, if e=1, then t=0 and J=6, and m_d=20. All six junctions are actual nonextreme sites, and the other seven nonextreme sites are single-supported. All thirteen are strict vertices of conv(I), since each is a farthest point from one of its supporting hull centers within I. This reduces the e=1 sector to a convex thirteen-point seven-distance core with the stated six-circle contact structure; it does not classify or eliminate that sector.

## Dependencies and verification

This is a consequence of the established n=19 nine-distance union-cover theorem and the local degree-two lemma, not an independent proof of those inputs. The latter is recorded at https://github.com/blakestone-x/math/blob/2cac7cb407b873ef8e0c6d002b5ff573217b37f2/Erdos-132-convex-lattice/second-distance-local-degree2-1030/README.md and includes related-work credit to Vesztergombi (1987). The geometric proof above has been independently audited. `verify.py` checks the normal-projection identity and the finite equality accounting; it is an algebraic companion, not a proof-assistant formalization.
