# A mono diameter outside the odd relation has a caterpillar forest

**Theorem.** In a hypothetical 17-point Erdős #132 counterexample in the split all-root residue-\(\mathbb F_{64}\) setup with seven affinely spanning hues, suppose the diameter hue \(d\) is mono and does not lie in the unique nonempty odd zero-sum relation \(C\) of the palette. Then the real diameter graph is a forest of caterpillars. This includes the case where a shorter hue is mixed, at arbitrary dyadic ramification; it does not exclude the acyclic cases.

We use the immutable [diameter-cover obstruction](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/n17-diameter-cover/README.md), which proves that the diameter graph in this 17-point counterexample setting has vertex-cover number at least four. The usual pair count in that same setting gives at most ten diameter edges: there are 136 pairs, exactly eight actual colors, and the seven non-diameter ones occur at least eighteen times each.

## Trace polar rank with isolated sites

The seven active hues form a binary affine basis of \(E=\mathbb F_{64}\). Their singleton indicator at \(d\) extends uniquely as a binary affine function; summing its values on the odd hue relation \(C\) gives its value at zero. Since \(d\notin C\), this indicator has zero intercept and is \(z\mapsto \operatorname{Tr}_{E/\mathbb F_2}(\lambda z)\) for some \(\lambda\ne0\). Let
\[
 Q(x,y)=\operatorname{Tr}(\lambda xy),\qquad
 b((x,y),(x',y'))=\operatorname{Tr}(\lambda(xy'+x'y)).
\]
The latter is a nondegenerate alternating form on the 12-dimensional binary space \(E^2\), by nondegeneracy of the field trace pairing. The mono assumption means its distance indicator selects the real diameter graph exactly even when another hue is mixed.

Suppose the diameter graph has an isolated vertex and translate the digit origin to it. All individual sites then have \(Q=0\), since none of their distances to that origin is the diameter. Thus the diameter adjacency matrix \(A_D\) is exactly the polar Gram matrix \(b(p_i,p_j)\). Let \(W\) be the binary direction span of all digit sites, \(R=\operatorname{rad}(b|_W)\), \(r=\operatorname{rank}_{\mathbb F_2}A_D\) and \(\delta=\dim R\). The sites span \(W\), so \(r=\dim W-\delta\); and \(R\subset W^\perp\) yields
\[
                            r+2\delta\le12 .
\]
All isolated sites are in \(R\) in this translated coordinate system, since their adjacency rows are zero and the sites span \(W\). The all-root conditions make their digit sites distinct, so their number \(I\) satisfies \(I\le2^\delta\).

## Diameter geometry and the matching rank

As detailed in the pinned [diameter component proof](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-diameter-affine-indicator.md), every diameter endpoint is extreme and two disjoint diameter segments cross properly. Every nontrivial component is a caterpillar tree, or an odd cycle with pendant leaves. To recall the short reasons: the induced core on vertices of degree at least two is connected in its component and has maximum degree two. Indeed, if a vertex \(v\) had three such neighbors in circular hull order \(v,a,b,c\), a second edge at \(b\) cannot cross both \(va\) and \(vc\), as the two required opposite arcs for its other endpoint are disjoint; endpoints \(a,c\) fail to cross the other edge as well. Thus the core is a path or cycle. A cycle is odd: traversing the path complementary to one cycle edge, its internal vertices alternate sides of that edge's line, because each intervening edge is disjoint and crosses. For an even cycle the two terminal complementary edges are on opposite sides and cannot cross. Finally an odd cycle excludes all disjoint-component edges, since such an edge would have to cross every odd-cycle edge, forcing an odd number of line-side changes on a closed cycle. Thus if there is a cycle, its component contains all diameter edges and has an equal number of edges and vertices.

For a graph with no even cycles the binary adjacency rank is twice its matching number \(\mu\). In detail, for any vertex subset the adjacency principal determinant counts its perfect matchings modulo two: the determinant terms for a non-involutive permutation cancel in pairs under inversion, and a fixed-point-free involution is a perfect matching. Two distinct perfect matchings on the same vertices would produce an alternating even cycle in their symmetric difference. So an induced subgraph has nonzero adjacency determinant exactly when it has a perfect matching. An alternating matrix has a nonsingular principal submatrix of size its rank (successive nonzero off-diagonal two-coordinate pivots followed by Schur complements prove this). The endpoints of a largest matching give a nonsingular principal submatrix of size \(2\mu\), and no larger one can exist. Thus \(r=2\mu\).

## Eliminating the cycle

If there is a diameter cycle, its one nontrivial component has at most ten vertices, so \(I\ge7\). There is an isolate, and the trace argument gives \(\delta\ge3\), \(r\le6\), and hence \(\mu\le3\).

- A cycle of length at least nine already contains a four-edge matching.
- A seven-cycle with any pendant leaf gives a matching of size four: take the leaf edge and a perfect matching of the six remaining cycle vertices, which form a path. A bare seven-cycle gives \(I=10\), requiring \(\delta\ge4\), while its matching gives \(r=6\) and hence \(\delta\le3\).
- A five-cycle with at least three leaf-support vertices would have a matching of size four whenever three such supports have adjacent complementary cycle vertices (take three leaf edges and the complementary cycle edge). Four or more supports always permit such a triple: if there is just one nonsupport vertex, take it and one neighbor for the complementary pair; if all five are supports, take any adjacent pair. Thus there are at most three supports. If there are three, their complementary pair must be nonadjacent. If there are at most two, choose a nonadjacent pair among at least three remaining vertices (the five-cycle has no triangle). In both cases the complement of the nonadjacent pair is a size-three cycle cover containing all supports, so it also covers every leaf edge. This contradicts the pinned diameter-cover theorem.
- For a triangle the three cycle vertices cover every edge, again forbidden.

No cycle survives, so all nontrivial components are caterpillars.
