# Boyer's path comparison for all claw-free cubic graphs

For every finite simple claw-free cubic graph \(G\), every ordinary zero-forcing coefficient is at most the corresponding path coefficient. The same holds if any one vertex in \(G\) is suppressed as a forcing actor, comparing with the path with an endpoint suppressed. The graph need not be connected.

For \(n>0\) it suffices at rank \(k\) to find at least \(\binom{n-k}{k}\) failed starting sets: that is the endpoint-suppressed path's failed count (choose an independent set excluding its unsuppressed endpoint). The ordinary path has a smaller failed count. Rank zero is immediate. For \(k\le\lfloor n/5\rfloor+1\), use the dissociation-set proof of [4047](../cubic-dissociation-range-4047/theorem.md) with the larger target \(B_k=\binom{n-k}{k}\). Its induction is unchanged, because
\[
 (k+1)B_{k+1}/B_k=(n-2k)(n-2k-1)/(n-k)\le(n-2k)^2/(n-k)
\]
and the counted dissociation sets (induced maximum degree one) already stall without suppression.

## Lift a cycle to a small fort

Every vertex of a claw-free cubic graph lies in a triangle, because some pair of its three neighbors is adjacent. If two triangles meet, they share an edge (they cannot meet only at a vertex of degree three). Its two endpoints then have the same two other neighbors and no further neighbors. These two endpoints form a fort, possibly inside a \(K_4\); any vertex outside the fort has zero or two neighbors in it. All seeds avoiding this fort fail, and \(\binom{n-2}{k}\ge\binom{n-k}{k}\) for \(k\ge2\). Otherwise the triangles partition the graph. The remaining edges are a perfect matching. Contract the triangles to obtain a loopless cubic multigraph on \(m=n/3\) vertices, which can have parallel edges.

Lift any cycle of length \(g\) in that quotient (two parallel edges count as a cycle) by taking both endpoints of all its external matching edges. The resulting \(2g\)-vertex set is a fort. In each visited triangle the remaining vertex sees two whites; elsewhere there is no white neighbor, since whenever a matching endpoint is white so is its mate. Hence every \(k\ge2g\) is covered by the \(\binom{n-2g}{k}\) failed seeds avoiding the fort. No host-edge monotonicity is asserted.

Let \(g\) be the global shortest quotient cycle. The elementary cubic Moore bound gives \(m\ge3\cdot2^r-2\) if \(g=2r+1\) (grow a radius-\(r\) tree from one vertex) and \(m\ge2(2^r-1)\) if \(g=2r\) (grow two depth-\((r-1)\) trees from the endpoints of one edge). A vertex identification would create a shorter cycle in each count. These bounds are also valid if the graph is disconnected, by using any component (all component girths are at least \(g\)). For \(g\ge7\) they imply \(3m/5\ge2g-2\), first at 7 and 8 and then by doubling the tree sizes when increasing \(g\) by two. Hence the two rank intervals meet.

## A direct matching count covers every remaining rank

Independently of quotient girth, choose \(k\) external matching edges and one endpoint of each in \(2^k\binom{3m/2}{k}\) ways. Exclude choices taking all three of a triangle's vertices. For any one triangle the three selected endpoints fix three distinct matching edges and orientations, giving at most \(2^{k-3}\binom{3m/2-3}{k-3}\) excluded choices. All remaining choices are dissociation sets: no two chosen vertices are external mates, and each triangle contributes at most two. Thus the lower bound is
\[
 2^k\binom{3m/2}{k}-m\,2^{k-3}\binom{3m/2-3}{k-3}.
\]
For \(k<3\) take the second term to be zero. For \(2\le g\le6\), even \(m\) (the quotient is cubic), the Moore lower bound, \(3m/5<2g-2\), and the uncovered rank interval \(\lfloor3m/5\rfloor+2\le k<2g\), \(2k\le3m\), leave precisely 15 integer triples, listed by check.cjs. The lower bound exceeds or equals \(\binom{3m-k}{k}\) on all 15, by exact integer arithmetic. These are arithmetic rank checks, not a graph census. Thus all ranks hold, with or without suppression.

**Prior scope.** [Boyer et al.](https://arxiv.org/abs/1801.08910) formulated the coefficient comparison. [Lozano–Nasserasr–Wall](https://arxiv.org/abs/2607.12890) and [Davila–Henning](https://arxiv.org/abs/1708.05041) concern the minimum forcing cardinality in claw-free cubic graphs; that result by itself does not imply the full coefficientwise inequality. The triangle/diamond structure is standard in those works; the fort lift and direct matching count close the ranks here. Independently internally audited, not externally refereed. This settles the claw-free cubic class, not all cubic graphs.
