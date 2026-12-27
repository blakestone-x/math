# Linear worst-case Brunn stabilization in one fixed two-dimensional CAT(0) product of a regular tree and a line

Two independent internal cold mathematical audits passed; priority provisional, no external acceptance or formal verification.

## Prior and scope

This strengthens the frozen tree×Hilbert finite-hull theorem, 20060 bytes SHA256 977f540a567decf333e5a8cda903d32309d191e87d1b44b43f458e6d05390415, \`Lin-Sturmfels-Tang-Yoshida-Sahattchieve-Geodesic-Hull-Problem8-All-TreeTimesHilbert-Products-Exact-Finite-Brunn-Stabilization-PolytopeFibers-TightPair-SCC-Paths-Review-20261228.md\`. Source Lin–Sturmfels–Tang–Yoshida arXiv:1510.08797v3 §3 Problem 8 (journal Problem 9) asks closure of orthant-space geodesic triangles and suggests polyhedral cells. This is a lower-bound/dynamics companion for tree×Euclidean hulls, not a counterexample to closure of triangles in that question. J. Sahattchieve, *On convex hulls and the quasiconvex subgroups of F_m×Z^n*, https://arxiv.org/pdf/1111.0081, §2 p5 defines the Brunn number and discusses implications of uniform bounds in CAT(0); proves special CAT(0) **plane** results, and tree×R^n results for quasiconvex subgroup orbits, not arbitrary finite data. In that terminology CAT(0) plane has circular vertex links; our branching tree×line is not a CAT(0) plane manifold. The thesis https://arxiv.org/abs/2505.07873 §4.2 likewise gives Euclidean and CAT(0) plane bounds. General lack of uniform bounds across arbitrary CAT(0) spaces was already known (e.g. infinite-dimensional Hilbert), which is credited; the specific fixed locally finite 2D branching product and explicit finite n-point lower bound below are distinct. Classical Brunn iteration and Carathéodory credited. Conventional exact queries for Brunn number and tree×R unbounded finite-dimensional example yielded Sahattchieve and standard material, no matching finite comb construction. Prior source/live repo gate from primary companion unchanged: credited internal 2D LMO result concerns single-vertex complexes, not long finite tree factors. No exhaustive priority claim.

## Theorem

Let T be one fixed infinite trivalent regular metric tree with all edge lengths 1, equipped with its path metric, and X=T×R with the ℓ² CAT(0) product. For finite nonempty S⊂X write H for its actual geodesic convex hull and g^r(S) for r binary-segment rounds (g^0=S). The Brunn number is the least r such that g^r(S)=H.

For every integer n≥2 there is an explicit rational-height configuration S of n points with Brunn number at least n−1; a specified hull point first occurs at exactly round n−1. Thus there is no uniform Brunn-number bound for finite point sets even in this single proper locally finite two-dimensional CAT(0) cube complex.

Moreover the primary tree×Hilbert upper bound improves to

   H=g^{n+ceil(log₂(k+1))}(S)                                         (1)

for every finite tree×Hilbert dataset S of n points, k the affine dimension of its Hilbert projections. In particular, for k=1 the Brunn upper bound is n+1. The worst-case Brunn number of n-point sets in X is therefore between n−1 and n+1, yielding sharp leading coefficient 1 and linear rather than merely order-of-growth necessity. We do not assert the exact worst-case integer between those bounds. For arbitrary fixed-tree×Hilbert finite data closure still holds by primary theorem. If k=0 or all tree projections coincide, elementary faster bounds apply.

## 1. Explicit lower example

Put m=n−1. In the single infinite trivalent tree select a simple path v₀,v₁,...,v_m of m unit edges. For each i=0,...,m−1 choose an off-path neighbor z_i of v_i (at v₀ either of the two off-path edges works). These z_i are distinct and no extra edges among these vertices exist, by the tree property. The finite projected subtree consists of this chain plus the selected unit leaf at each v_i.

Let s_i=m−i>0 for i=0,...,m−1, strictly decreasing. Define a continuous scalar function f on the finite subtree by

   f(v₀)=0, f(v_{i+1})=f(v_i)+s_i, f(z_i)=f(v_i)−s_i,

and make it affine along every edge. All heights are integers. Let the dataset be

   S={(z_i,f(z_i)):i=0,...,m−1} ∪ {(v_m,f(v_m))}.

It has exactly m+1=n points, all projected into the selected subtree, whose leaf set is exactly their projections. No use of other branches of the ambient infinite tree; the projected subtree is itself convex.

At interior chain vertex v_i, i≥1 and i<m, the outgoing slopes toward previous chain node, next chain node and side leaf respectively are −s_{i−1}, +s_i, −s_i. Their pair sums are all nonpositive, with exactly one zero pair: next and side. The other sums strictly negative as s_{i−1}>s_i>0. At v₀ there are only the two selected neighbors next and side in this finite subtree and their sum is zero. Thus f is geodesically concave on the subtree (directly: directed slope nonincreasing along every simple arc). In particular the hypograph in this subtree times R is geodesically convex and contains S. Every point in g^r(S) or H has height≤f at its projection.

The maximal nontrivial projected arcs on which f is affine are precisely

   B_i=[z_i,v_{i+1}]=[z_i,v_i]∪[v_i,v_{i+1}], 0≤i<m.

Each of these is affine by equal slope at v_i. Extending an arc beyond v_{i+1} (if not final leaf) yields a strict slope decrease at that vertex, because the previous-edge outgoing slope −s_i paired with either remaining direction gives strictly negative sum; the other endpoint z_i is leaf. Any path where f is affine crossing a nontrivial vertex must use its unique equality pair, so fits inside one B_i. Any path not crossing a vertex interior fits in an edge, itself in some B_i. Consecutive B_i share exactly one chain vertex v_{i+1}; nonconsecutive arcs disjoint. This also handles m=1, where just one affine arc contains both data.

For each r≥0 let

   A_r={x in projected subtree : (x,f(x))∈g^r(S)}.

We prove exactly

   A_r={z₀,...,z_{m−1},v_m} ∪ ⋃_{i=max(0,m−r)}^{m−1} B_i,             (3)

where the union is empty for r=0. If a new generated point in g^{r+1} is on the upper graph and is an interior product-geodesic point between (x,y),(x',y')∈g^r, both endpoints must lie on the upper graph, because y≤f(x), y'≤f(x'), and f at the projected interpolation is ≥ corresponding interpolation of endpoint f-values. Equality of the generated height and f at an interior fraction forces both endpoint inequalities equal and f to be affine along the whole projected arc. The latter statement follows from concavity: a nonnegative concave function on an interval vanishing at an interior point and both endpoints must be identically zero (apply concavity between any hypothetical positive point and the opposite endpoint). Apply this to f minus its endpoint chord. If both projections coincide, no new upper projection is obtained. If generated point is a geodesic endpoint, it was already present. Conversely, any subarc between two points of A_r inside a B_i yields exactly upper graph points by product geodesic interpolation because f affine there. Thus the only new contacts are subarcs within individual B_i connecting previous contacts.

At r=0 only B_{m−1} has two distinct contact points z_{m−1},v_m; it fills B_{m−1} in round1. Every earlier B_i has only its leaf z_i contact. Inductively the filled suffix of arcs contributes the endpoint v_{m−r} to the next unfilled arc B_{m−r−1}, which now has its original leaf and this endpoint; thus next round fills exactly that arc (all other earlier arcs still have just their own leaf). Already-filled arcs persist. This proves (3) for every r, including r≥m.

In particular (v₀,f(v₀)) belongs to g^m(S) and not g^{m−1}(S), because v₀ belongs only to B₀ and is not original data. Hence H has Brunn number ≥m=n−1, with exact first-reaching round m for that hull point. Every n is realized in the same ambient trivalent tree×line by lengthening the chain; all edge lengths 1, heights integers. This proves the asserted negative uniform-bound conclusion **within** a 2D locally finite branching cube complex, not general arbitrary CAT(0).

## 2. Matching leading-order upper improvement from the main theorem

Use primary theorem's finite projected tree subdivision, least concave envelope LP for a support direction u, active-pair policy directed graph and its condensation into terminal singletons or nonterminal paths. The original proof bounded the number of interpolation rounds to attain any support by total projected vertices N. Here observe a tighter bound depending only on data count n.

Contract every strongly connected component in the underlying undirected tree. Each SCC is a connected subtree; hence the contraction is still a tree (discard loops). The condensation directed graph uses a subset of its edges, no cycles and no parallel arcs between distinct components in this tree. More concretely a nonterminal SCC path has exactly two external outgoing neighbors, one at each end; they must lie in distinct SCCs, because a common connected outside component containing both would create a cycle in the original tree. A singleton nonterminal also has two distinct external components for the same reason. Terminals have outdegree zero. An edge between SCCs cannot have arcs in both directions, or they would be the same SCC.

Starting from any component, the directed graph of all components reachable by following selected outgoing arcs is a rooted binary tree: there is no reconvergence of branches because the underlying undirected graph is a tree, and no directed backtrack because the condensation is acyclic. Every internal component has exactly two outgoing children and every leaf is terminal. In particular a root-to-leaf path of length l has at least l+1 distinct terminal descendants (each internal node along the path has a disjoint off-path branch containing a terminal). The total number of terminals is at most n, since a terminal component is a singleton data projection vertex with one selected original label. Therefore depth ≤n−1 for any component.

The primary vector-interpolation construction attains every selected policy fiber vector at a component using one product geodesic between its two child components' already attained external endpoint points; all vertices in a nonterminal path are obtained on the same segment. Terminals are input points at round0. Induction on the just-bounded reachable depth shows that all policy-generated support points, simultaneously for all policies, belong to g^{n−1}(S). This improves N in the primary theorem to n−1. Carathéodory within each vertex fiber uses ≤k+1 such points; balanced binary combination takes ceil(log₂(k+1)) more rounds (split support labels into near-equal size groups and combine normalized weighted averages). One final geodesic interpolation generates all edge fibers by the primary exact fiber theorem. This gives (1) for the actual hull, because every generated point belongs to H and all H is generated by these rounds. For k=1, upper n+1. The preceding n−1 witness then gives sharp leading coefficient 1 in this fixed space.

## Scope

This is a sharp order and leading-coefficient reinforcement of the primary finite-stabilization theorem. It refutes a possible uniform dimension-only Brunn bound for this branching product but neither gives a nonclosed geodesic hull nor contradicts the CAT(0) plane (circular-link) prior. It does not settle the Brunn number for arbitrary CAT(0) cube complexes or general products of trees, nor claim exact worst-case finite n beyond the tight additive two interval above.

## One-round sharper upper bound (independent review refinement)

The upper bound in (1) can be improved to n−1+ceil(log₂(k+1)). For any queried position x in the spanned subtree, subdivide at x before applying the main theorem's finite policy proof. Adding this vertex introduces no new data labels or terminal data vertices. The binary condensation depth still has bound n−1; the proof attains a finite list of points whose convex hull equals the fiber at x, each after ≤n−1 rounds. Balanced Carathéodory then needs at most ceil(log₂(k+1)) further rounds to attain any point at that fiber. Since this argument holds for each x in the same ambient geodesic iteration, it gives the claimed whole-hull upper bound without another interpolation round. Both cold reviewers verified this refinement. For k=1 the worst-case interval improves to [n−1,n], retaining sharp leading coefficient 1. No claim of exact integer between those two.
