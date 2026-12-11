# Seven-edge connected diameter forest: three abstract trees

Assume the established n=17 no-three-diameter-cover theorem. If a hypothetical counterexample has exactly seven diameter edges and all of them belong to one tree, that tree has eight vertices, a unique perfect matching, and is exactly one of:
1. the path P8;
2. the three-arm tree with arm lengths 1,2,4;
3. the corona of P4 (attach one leaf to each of the four path vertices).
In particular maximum diameter degree is at most three. Isolated sites are allowed. This is a structural reduction, not a solution of the remaining geometry.

Proof. Diameter endpoints are strict hull vertices. Any disjoint diameter edges cross: otherwise they are opposite sides of a convex quadrilateral, whose diagonal lengths have sum strictly greater than the sum 2D of those opposite sides, impossible when each diagonal is at most D. Thus the diameter edges form a straight-line thrackle on the cyclic hull order. The next elementary step is the tree case of [Woodall’s straight-thrackle classification (1971)](https://www.maths.nottingham.ac.uk/plp/pmadw/abstracts.html); the argument is included for completeness.

At any vertex a, at most two of its neighbors can themselves be nonleaves. Otherwise pick three such neighbors b,c,d in their cyclic order after a. Choose an edge cc' other than ca. As the graph is a tree, c' is distinct from a,b,d. To cross ab, c' must lie in the open cyclic arc (a,b), because c lies outside it. To cross ad, c' must lie outside the arc (a,d), because c lies inside it. These arcs are disjoint, contradiction. After leaves are removed, the remaining connected acyclic graph has maximum degree two, hence is a path: the tree is a caterpillar.

The tree is bipartite. By König's matching-cover theorem and the no-three-cover hypothesis it has a matching of size at least four, and exactly four since there are eight vertices. A perfect matching in a tree is unique, since the symmetric difference of two distinct perfect matchings is a nonempty disjoint union of cycles.

Contract the four matched edges. The resulting simple tree on four vertices is either a path or a three-leaf star. In the star case, the three nonmatching edges attach to the two endpoints of the central matching edge. A 3+0 attachment creates a vertex with three nonleaf neighbors; a 2+1 attachment also does, because the other endpoint of the central matching edge has its own outward edge. Both contradict the preceding thrackle lemma.

The contracted tree is therefore a path. At each of its two internal vertices, the two incident nonmatching edges attach either to the same endpoint or to opposite endpoints of the corresponding matching edge. Opposite/opposite gives P8; same/opposite, up to reversal, gives arm lengths1,2,4; same/same gives corona(P4). These exhaust the cases.

Applicability. The completed h11,m7 f2/f3/f4 exclusions plus the separately established global diameter-forest theorem reduce the eleven-hull seven-diameter problem to this list. The conclusion does not exclude any of these three families.


