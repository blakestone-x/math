# Geodesic hulls in every two-dimensional CAT(0) orthant complex are closed: linear skeleton stabilization

Candidate, 27 December 2026. Independent mathematical and refreshed prior review required; no external release or priority assurance.

## Source and exact scope

Anna Lubiw, Daniela Maftuleac, Megan Owen, *Shortest paths and convex hulls in 2D complexes with non-positive curvature*, Computational Geometry 89 (2020) 101626, DOI 10.1016/j.comgeo.2020.101626, arXiv:1603.00847v6, direct https://arxiv.org/pdf/1603.00847. Theorem 2 printed p10 computes the closure of the convex hull in 2D single-vertex CAT(0) complexes by linear programming, polynomial bit complexity in its cube-complex special case. Theorem 5 and Corollary 6 pp16–18 describe original-edge skeleton iteration. Proposition 8 p18 states that the convex hull is closed iff the iteration terminates, and Conjecture 1 there asks whether the required number of iterations is polynomial in the number of cells and input points. Section 5 closing open questions p36 includes a combinatorial polynomial-time algorithm, closedness, and iteration bound. Their problem permits arbitrary angular sectors; we solve all two-dimensional orthant (right-angle) spaces, not arbitrary sectors. We use their skeleton and link structure lemmas and credit the original linear program.

A preceding broader problem is Bo Lin, Bernd Sturmfels, Xiaoxian Tang, Ruriko Yoshida, *Convexity in tree spaces*, arXiv:1510.08797, Problem 8 in source version printed p7 (journal numbering Problem 9), direct https://arxiv.org/pdf/1510.08797, asking whether geodesic triangles in flag orthant spaces are always closed. We settle this for every two-dimensional such space, and every finite number of input points there, not for higher-dimensional orthant spaces.

Recent follow-up *Maximum likelihood estimation of log-concave densities on tree space*, 2024, DOI 10.1007/s11222-024-10400-0, direct https://link.springer.com/article/10.1007/s11222-024-10400-0 §4.2 explicitly reports closedness unknown even for finite samples in two-dimensional tree space, and attributes the closure LP to Lubiw et al. Our result covers the two-dimensional tree space itself, not the three-dimensional product needed for their general hypograph problem.

Live current repository search exact 1510.08797, 1603.00847, orthant convex hull geodesic triangles, Lubiw Maftuleac Owen all returned zero matches. Conventional direct source, author, known follow-up and indexed specialist searches on 2D orthant convex hull closedness, finite skeleton iterations located the above and no exact resolution of this special case. Negative searches provisional, specialist registries not exhaustively accessible. No first-priority claim.

## Theorem

Let G=(V,E) be any finite simple triangle-free graph, possibly disconnected, and K=K(G) the orthant space obtained by gluing a copy of the nonnegative Euclidean quadrant for each edge ij along its two coordinate rays i,j, with one common origin O, and one ray for each isolated vertex. Equivalently this is the orthant cone of a finite flag complex of dimension at most one; its intrinsic metric is CAT(0). Every link edge has angular length π/2. Let N=|V|. Let P⊂K be finite, nonempty. Write CH(P) for the smallest subset containing P and closed under unique geodesic segments, without requiring topological closedness.

Then CH(P) is a closed compact set, and is a finite union of ordinary convex polygons (including degenerate cases) in the orthants of K. In the exact skeleton algorithm of Lubiw–Maftuleac–Owen, where S0=P together with O if O∈CH(P), retain only minimum and maximum distances on each original ray after each round of geodesic boundary crossings while keeping fixed interior P. All ray endpoints have reached their final values by at most N rounds, and the skeleton is stable thereafter (a harmless N+1 convention if the initial skeleton is first compressed separately). The case N=0 is trivial. The union of cellwise Euclidean hulls of that skeleton is exactly CH(P).

This gives a polynomial-time combinatorial algorithm in this full right-angle class, independent of linear programming. For rational coordinates it has polynomial bit complexity. Thus it answers all three LMO open items above for this subclass. It also answers the two-dimensional case of the Lin–Sturmfels–Tang–Yoshida geodesic triangle problem, more generally every finite sample. It is not a resolution of their higher-dimensional question or of LMO's arbitrary-angle generality.

## 1. Reduction to ray extrema

We use LMO Proposition 3: in the cone over the link graph, a geodesic goes through O iff the link distance of its nonzero endpoints is at least π, counting disconnected distance as infinity. Otherwise it unfolds to the Euclidean straight segment over the unique link path of length <π. The link is CAT(1) because every simple cycle has at least four π/2 edges. Hence any locally shortest nonbacktracking link path of length strictly <π is globally the unique shortest path (also follows directly from absence of cycles of length <2π). All single quadrants are convex.

The LMO skeleton at stage t contains fixed original points P in quadrant interiors and at most two ray endpoints per original ray (one if only one point, O if appropriate). At stage t+1 take all pairwise geodesics between its points, add boundary crossings and retain the ray extrema. Start with S0=P and O if O is in the hull. Their Theorem 5 and Corollary 6 show that CH(P) is the increasing union of the cellwise Euclidean hulls H_t of these skeletons. Proposition 7 gives its closure by using the limiting ray endpoints. We use these results as prior; the new issue is whether the limits are achieved in finite time.

If an entire geodesic subsegment lies along a ray, its endpoints suffice for extrema. Discarding original points on a ray between extrema never changes any of our radial update rules because they are monotone; interior P is retained permanently. At the first round all geodesics between original points are allowed.

Call a ray active if CH(P) contains a nonzero point on it. By the skeleton theorem, each becomes active at a finite stage. Let X_i be the limiting maximum radial distance on active ray i; it is finite and strictly positive. Finiteness follows, for example, from convexity of distance to O in CAT(0) spaces and finiteness of P. If O is in the hull, the minimum on active rays is 0. If O is not in the hull, define Z_i as the infimum of the positive radial lengths on each active ray. We next justify Z_i>0 in that case.

LMO Lemmas 9–11 pp19–21 identify the angular projection of the hull other than O with the link convex hull L of the projective input points. L is the union obtained by adjoining link paths shorter than π between original projective input points and already reached link vertices. It is a finite union of closed intervals in the finitely subdivided link. If O is not in CH(P), every pair of directions in L has link distance strictly less than π (Lemma 10), the shortest paths are included in L, and L is a connected metric tree (Lemma 11). In particular its intrinsic metric equals the link metric on L, and compactness gives diameter <π. Choose the center direction c of this finite metric tree; every point of L is within half its diameter, hence angle <π/2, of c. In the cone, the Busemann function opposite the ray c is b_c(x)=lim_{R→∞}(d(x,Rc)−R)=−r cos(angle(x,c)), for x of radial length r and direction in L, by the cosine formula for the cone metric. Distance to any fixed point is geodesically convex in CAT(0), so the negative Busemann function is geodesically concave. Its values at all original points are positive, and therefore its minimum over P, say η>0, is a lower bound throughout CH(P): this follows recursively under geodesic generation. Since −b_c(x)≤r, all distances to O in the hull are at least η. Thus all Z_i≥η>0. This also establishes O cannot first appear only in the closure. Cases of a singleton direction, a ray, or an empty active-ray set cause no difficulty.

The set of active link vertices induces an acyclic subgraph of G when O is absent. Indeed every edge of G between two active vertices is the length-π/2 shortest link path between them and belongs to L, so a cycle of induced edges would be a cycle of the tree L. This is the precise forest fact used below.

## 2. Exact one-variable radial recursion

A geodesic between two points on original rays never crosses an intermediate ray at positive radius: two distinct adjacent rays have angle π/2 and the segment lies in their common quadrant; nonadjacent rays are at link distance at least π and the geodesic goes through O. A geodesic between two original sample points contributes a finite list of ray-crossing points; include also the original points lying on rays. Call these positive points the direct seeds. All direct seeds are already in H1 and at their respective ray extrema if they are an ultimate maximum or minimum.

Every other new positive ray crossing in a skeleton step comes from a fixed P point p in a quadrant jk, with both its coordinates strictly positive, and a point of positive radius x on another original ray i. There can be a positive intermediate crossing only when i≠j,k and the unique short link path goes from i through j to p or through k to p. Consider j; the other case is symmetric. Necessarily i is adjacent to j and i≠k. Conversely these conditions suffice in the right-angle triangle-free graph: the path has length π/2+arctan(b/a)<π, where p=(a,b) with a measured on ray j and b on k. Triangle-freeness rules out i also adjacent to k when i,j,k distinct. The only intermediate ray is j. Unfold into the plane with ray j horizontal, p=(a,b) above it, and the point on ray i at (0,−x). The new radial length on j is precisely
\[
F_{j,p}(x)=\frac{a x}{b+x},\qquad a,b>0.
\]
This strictly increasing map takes every finite x>0 into (0,a). In reciprocal coordinates its rule is
\[
  \frac{1}{F_{j,p}(x)}=\frac1a+\frac ba \frac1x .
  \tag{1}
\]
For an input axis in the same original quadrant as p, no positive intermediate crossing occurs; from O none occurs. The cases with p on a ray reduce to ray-ray, and a path between two interior P points is already in the direct seed lists. These exhaust all pair types in the skeleton. Consequently maximum endpoints are generated by repeated maximization of the old positive value, direct seeds and these increasing maps from maximum endpoints. Minimum endpoints (if O absent) analogously by minimization from minima. The monotonicity of the maps justifies discarding all nonextremal ray points. An axis that has not yet acquired a positive point simply supplies no term; all active rays eventually do.

Use reciprocal variables y_i=1/X_i for the maximum problem, so the resulting limit satisfies
\[
 y_j\le c_{j,p}+r_{j,p}y_i,\quad
 c_{j,p}=1/a>0,\quad r_{j,p}=b/a>0
 \tag{2}
\]
for every admissible transfer i→j. Also y_j≤1/s for every direct seed s on j. Call a transfer tight if equality holds. Call a ray endpoint seeded if its limiting reciprocal equals that of some direct seed. If an active endpoint is not seeded, it must have some tight incoming transfer. Here is a direct proof without any appeal to LP optimality. If no map output could equal the limit then, by the finite list of maps and seeds, all possible outputs from predecessors bounded above by their limits would be strictly bounded below the limiting maximum radial length. Every finite positive endpoint is one such output or seed by recursion, contradiction. If some current endpoint has already attained the limit by an earlier update, the same monotonicity forces the associated map to be tight at limiting predecessors. The minimum problem uses y_i=1/Z_i, finite by §1, and reverses the inequalities in (2), retaining exactly the same equality condition. The corresponding incoming-tight-or-seeded argument uses lower bounds on predecessor lengths.

Consider the directed graph of all tight transfers on active rays, allowing distinct witnesses p for an arc. A seeded endpoint is achievable in at most one round and any endpoint reachable from it along t tight transfers is achievable in at most t+1 rounds by (1). We show that every active endpoint is reachable in this graph from a seeded endpoint. Then simple paths have length at most N−1, proving the claimed linear-round bound.

## 3. Maximum endpoints: elimination of every inaccessible tight cycle

Suppose some active maximum endpoint were not reachable from any seeded endpoint. Every ray in this unreachable set has a tight predecessor also in that set by §2 (a reachable tight predecessor would make the ray reachable). A finite directed graph with each vertex having a predecessor contains a simple directed cycle. Denote its rays cyclically by i_l, ℓ modulo m≥2, with tight transfers i_{l−1}→i_l, witnessed by an original point p_l in quadrant i_l h_l, having coordinates a_l>0 on i_l and b_l>0 on h_l. We know h_l≠i_{l−1}. In radial and reciprocal form,
\[
 X_{i_l}=\frac{a_l X_{i_{l-1}}}{b_l+X_{i_{l-1}}}<a_l,\qquad
 y_{i_l}=c_l+r_l y_{i_{l-1}},
 \quad c_l=1/a_l,\ r_l=b_l/a_l.
 \tag{3}
\]

First show h_l≠i_{l+1}. If h_l=i_{l+1}, the two original points p_l and p_{l+1} lie in different quadrants with common ray i_{l+1}: the second quadrant is different since h_{l+1}≠i_l. Their angular path through that ray has length <π by the strict interior position in each quadrant. Unfolding them as p_l=(b_l,−a_l) and p_{l+1}=(a_{l+1},b_{l+1}) with common ray horizontal, their geodesic crosses i_{l+1} at length
\[
 s=\frac{a_{l+1}a_l + b_l b_{l+1}}{a_l+b_{l+1}}
 \ >\ \frac{a_{l+1}a_l}{a_l+b_{l+1}}
 \ >\ \frac{a_{l+1}X_{i_l}}{X_{i_l}+b_{l+1}}
 =X_{i_{l+1}} .
\]
The last strict inequality uses X_{i_l}<a_l. But s is a direct seed on this ray, contradicting its limiting maximum. Thus the witness quadrant of every cycle vertex avoids both adjacent cycle rays. This reasoning also handles m=2, for which predecessor=successor and the conclusion is immediate.

Now each reverse transfer i_{l+1}→i_l with witness p_l is admissible. By the maximum inequality (2) and tight equality (3),
\[
 c_l+r_l y_{i_{l-1}}=y_{i_l}\le c_l+r_l y_{i_{l+1}},
 \qquad\text{so}\qquad y_{i_{l-1}}\le y_{i_{l+1}} .
\]
Sum over cyclic indices. The sums of the left and right terms are the same, hence every inequality is equality, even when m is odd. Therefore all these reverse transfers are tight as well.

Pick two consecutive cycle vertices i,j. With witnesses p_i=(a_i,b_i) in quadrant i-h_i not containing j and p_j=(a_j,b_j) in quadrant j-h_j not containing i, the preceding forward and reverse equalities give
\[
 y_i=c_i+r_i y_j,\qquad y_j=c_j+r_j y_i.
 \tag{4}
\]
As y_i>0 and c_i,c_j>0, substituting yields (1−r_i r_j)y_i=c_i+r_i c_j>0, so r_i r_j<1. Therefore the link path
\[
 \lambda(p_i)\to i\to j\to\lambda(p_j)
\]
has angular length arctan(r_i)+π/2+arctan(r_j)<π. All segments are distinct and nonbacktracking; in particular h_i≠h_j by triangle-freeness and adjacency i-j. This path unfolds the actual unique geodesic from p_i to p_j. It crosses the two indicated rays at positive lengths u_i,u_j. The straight-line interpolation formula in the adjacent pairs of quadrants gives their reciprocal coordinates precisely the simultaneous equations (4): the segment from p_i to the crossing on ray j crosses i by (1), and likewise from p_j to the crossing on i. Since r_i r_j<1, equations (4) have a unique solution. Hence u_i=X_i and u_j=X_j. They are direct seeds, contradicting the choice of the unreachable directed cycle.

This excludes every unreachable ray in the maximum problem, independently of whether O lies in CH(P).

## 4. Minimum endpoints when O is absent

If O∈CH(P), minima are all O by construction and there is nothing to prove. Otherwise §1 gives positive finite Z_i and active rays inducing a forest in G. In the tight-dependency graph for the minimum recursion, each transfer joins adjacent active rays. Every nonseeded vertex has a tight predecessor again; if there are unreachable vertices, choose a simple directed cycle formed from them. The underlying undirected graph is a forest, so the directed cycle has length exactly two, say i→j→i. Each witness necessarily uses a quadrant that does not contain its predecessor by the transfer definition. Thus we have (4) with y_i=1/Z_i, y_j=1/Z_j, positive finite. The same algebra proves r_i r_j<1. The same direct witness-witness geodesic crosses the rays at their exact limiting minima. They are direct seeds, contradiction. No monotonic inequality reversal is needed in this two-cycle argument. Thus all minimum endpoints are also reachable.

## 5. Stabilization, exact algorithm, and bit complexity

By §§3–4, every nonzero final endpoint is a direct seed or follows by a path of tight transfers from one. Choose a simple path, at most N−1 transfers. The seed is present at stage 1 if not already at stage 0, and equality in (1) ensures each subsequent endpoint is present after one additional round. Because it is the limiting extreme, it is never lost by retention. Thus after at most N rounds every ray endpoint equals its limiting value. If O∈CH(P) the zero endpoints are present already in LMO's S0. All fixed interior original points remain. Subsequent steps cannot enlarge any ray interval, or generate an active ray omitted at this stage (every such ray has a reachable positive maximum). The skeleton is stable. By LMO Proposition 8 and Corollary 6, CH(P)=H_N and is closed; since finitely many cells and all endpoints bounded, compact. The same result follows by noting that each H_N constituent is a Euclidean convex hull of finitely many points. If no rays active, no changes after the first round and all conclusions remain valid.

One may first determine whether O is in the hull by the existing LMO link algorithm (Lemmas 9–11), which is polynomial and combinatorial: start with the projected original directions, adjoin short link paths by testing endpoints that are original directions or reached vertices, test the original pairs for angular distance ≥π, and otherwise test whether the link hull contains a cycle. There are at most N newly reached graph vertices, and a cycle in the resulting angular set consists of original complete link edges (partial original input intervals cannot form a simple cycle). This decides whether to include O at stage zero, preserving the source's convention.

Thereafter at most N rounds, each with O((|P|+N)^2) geodesic tests, suffice. In the right-angle case every non-origin geodesic crosses at most two original rays, and the crossing coordinates are rational functions of the endpoint coordinates and only right-angle rotations; this includes the direct seed pairs with endpoints in adjacent quadrants, or with an intervening full quadrant. The path choice uses only angular comparisons with π: for two interior endpoints separated by one complete link edge, total angular separation <π iff the positive tangent ratios of the two residual angular offsets have product <1; for a common ray, the two residual offsets <π/2 each so their sum<π. Same-quadrant, ray endpoints, disconnected, and no short combinatorial path cases are immediate by the link description. This avoids requiring transcendental arithmetic for rational inputs. The link preprocessing can likewise test each possible short path among original directions and vertices with these comparisons, and identify angular intervals/cycles by sorting directions within an edge via ratios. Every new endpoint beyond seeds is F_{j,p}(x) with p fixed original. Rational coordinates of seeds cost polynomially many bits in the initial rational inputs (bounded-length unfoldings), and along any computation chain of ≤N stages the linear-fractional update x→ax/(b+x) grows numerator/denominator bit lengths by at most O(B+1) per stage, with B a maximum input coordinate bit length, by direct integer arithmetic after clearing denominators. Comparisons and the final cellwise 2D convex hulls are likewise polynomial in the bit model. Hence the new right-angle algorithm is elementary and combinatorial, and does not need the prior LP. We neither assert arbitrary-sector iteration bound nor a solution for higher orthant dimension; there, geodesics can cross boundaries not captured by one-variable radial maps.
