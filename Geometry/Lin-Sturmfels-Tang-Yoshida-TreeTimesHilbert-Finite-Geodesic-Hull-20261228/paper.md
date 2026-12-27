# Finite geodesic hulls in all tree × Euclidean spaces: exact concave-envelope linear program, explicit polytope fibers and finite Brunn stabilization

Two independent internal mathematical and source audits passed; priority provisional. No external acceptance or formal verification.

## Source and priority

B. Lin, B. Sturmfels, X. Tang, R. Yoshida, *Convexity in Tree Spaces*, SIAM J. Discrete Math. 31 (2017), 2015–2038, DOI 10.1137/16M1079841, https://arxiv.org/abs/1510.08797 unversioned current v3, June14 2016. Direct PDF https://arxiv.org/pdf/1510.08797 §3 preprint p7 Problem 8 asks whether geodesic triangles in orthant spaces are always closed (published journal Problem 9, printed p2022, https://calhoun.nps.edu/server/api/core/bitstreams/de73bd30-4302-4824-ae1a-d7b622481d37/content). The sentence after the problem suggests the stronger polyhedral-complex structure for arbitrary finite geodesic polytopes; their Example 9 is a three-page two-dimensional open book. Their Theorem 13 (journal Theorem 14) establishes arbitrarily high hull dimension in general orthant spaces, not closure. The current MPI MathRepo author-problem list dated 2026-06-16 https://mathrepo.mis.mpg.de/compday/open_problems.html still explicitly includes Problem 8. The earlier author draft appendix https://polytopes.net/computations/treespaces/Appendix_treespace.pdf p13 Theorem 2.12 *states* a general finite polyhedral-complex goal but immediately prints a placeholder rather than a proof; do not mistake that draft for an established general theorem. The current published paper asks it as above.

A major partial prior: Lubiw–Maftuleac–Owen, *Shortest paths and convex hulls in 2D complexes with non-positive curvature*, source current internal repository packet https://github.com/blakestone-x/math/tree/main/Geometry/Lubiw-Maftuleac-Owen-TwoDimensional-Orthant-ConvexHull-Exact-Stabilization-20261227 treats 2D orthant stabilization including arbitrary angles; our result does not duplicate its two-dimensional scope, and does not generalize to arbitrary branching orthant complexes. Lin et al.'s one-spine 2D example and standard Brunn iteration are fully credited. The related 2024 log-concave MLE on tree spaces https://link.springer.com/article/10.1007/s11222-024-10400-0 discusses iterative boundary methods in the product of 2D BHV tree space and a line, not a one-dimensional real-tree factor. J. Sahattchieve, *On convex hulls and the quasiconvex subgroups of F_m×Z^n*, GCC 7 (2015), 69–80, DOI 10.1515/gcc-2015-0006, arXiv:1111.0081 https://arxiv.org/pdf/1111.0081, §2 defines Brunn number and its group-action implication; its tree×R^n theorem is about quasiconvex subgroup orbits and product structure, not arbitrary finite-point polytope fibers. Author's thesis arXiv:2505.07873 §4.2 likewise describes Brunn numbers and CAT(0) planes. We credit these directly rather than treating finite geodesic iteration as new.

Current live exact arXiv source search in blakestone-x/math returns four entries of the credited LMO two-dimensional packet, not the present tree×Euclidean all-dim theorem. Conventional exact queries for finite geodesic hulls in tree×Euclidean/Hilbert, Problem 8, Brunn stabilization, and indexed LTS/WRS/AIProofWatch/Hexagon yielded related material but no matching all-dim scalar LP/SCC construction. Direct LTS search and API URL with source ID were inaccessible through available web tool, so no assertion of exhaustive live registry coverage; current MPI author list directly checked. No novelty certainty or external acceptance.

## 1. Statement

Let T be any real tree, and let E be a real Hilbert space (finite or infinite dimensional), with product metric d²((x,y),(x',y'))=d_T(x,x')²+||y−y'||². Let S={(x_i,y_i):1≤i≤n} be a nonempty finite set. Let H be its geodesic convex hull, meaning the smallest **not a priori closed** geodesically convex subset of T×E containing S. Write g(A)=union of all geodesic segments with endpoints in A, g^0(A)=A, and g^{j+1}=g∘g^j.

Let T₀ be the minimal finite subtree of T spanned by {x_i}: the union of their finitely many pairwise tree arcs. Subdivide T₀ at every distinct x_i and at every branch point, producing a finite combinatorial tree with vertex set V, positive edge lengths ℓ_{vw}. If all x_i coincide, V has one vertex and no edges. Let N=|V| and k=affine dimension of the Euclidean/Hilbert points y_i (≤n−1).

**Theorem.**

1. Every fiber H_v={y:(v,y)∈H} at v∈V is a nonempty compact convex polytope in aff{y_i}. There is an explicit finite policy algorithm producing its vertices up to a finite redundant list.
2. For each edge vw and x on that edge at fraction t=d_T(v,x)/ℓ_{vw}, the fiber is exactly the Minkowski interpolation H_x=(1−t)H_v+t H_w. Thus H is a finite polyhedral complex (in its edge/fiber Euclidean charts), compact and closed, with exact edge cell conv(({v}×H_v)∪({w}×H_w)) after natural identification of that edge times aff{y_i} with an ordinary Euclidean prism.
3. For any linear functional u on this finite-dimensional affine span (identify by translation with R^k), all vertex support values of H are the componentwise-minimal solution f of the following linear system, and can be computed by linear programming:
   
   f_v ≥ u·y_i for every data point with x_i=v;
   
   f_v ≥ (ℓ_{vw} f_z + ℓ_{vz} f_w)/(ℓ_{vw}+ℓ_{vz})
          for every vertex v and every distinct pair of neighbors w,z.        (1)

   This componentwise minimum exists, is finite and attained; minimizing any strictly positive weighted sum of f_v returns the same vector.
4. Exact finite-round stabilization holds:
   
   H=g^h(S) for h=N+ceil(log₂(k+1))+1.                                 (2)

   If n≥2, N≤2n−2 when there is more than one distinct tree projection; hence h≤2n−1+ceil(log₂ n). If all projections coincide the ordinary Euclidean/Hilbert Carathéodory bound ceil(log₂(k+1)) suffices. No uniform bound independent of n for arbitrary finite sets is asserted.

The result applies to every Euclidean open-book dimension and arbitrary finite number of pages, and more generally any real-tree factor. In particular it proves both closure and finite polyhedral cell structure in this restricted higher-dimensional class for Problem 8, not for arbitrary CAT(0) orthant spaces. Additive Hilbert factor may be of any dimension because finite data span finite affine dimension.

## 2. Metric preliminaries and reduction

The geodesic in this ℓ² product between (x,y) and (x',y') has the form (γ_{x,x'}(t),(1−t)y+t y'), 0≤t≤1, where γ is the tree arc parametrized at constant speed. Indeed its distance between parameters s,t equals |t−s| times full product distance, and geodesics in a product of uniquely geodesic CAT(0) spaces are unique (or directly use equality in triangle inequality coordinatewise). Consequently T₀×aff{y_i} is geodesically convex and contains S, so H is contained there. It is enough to work in R^k after translating Euclidean data to a linear subspace. Also H projects onto all T₀ since every projected arc between input points is the projection of an actual product geodesic in H.

The projected subtree is finite compact: a finite union of tree arcs; the minimal tree is obtained by adding arcs from one initial projection to the others, introducing only finitely many branch points. Subdivision makes leaves data projection vertices; branch points of degree≥3 not already data number at most number of leaves−2 by the degree sum for finite trees. Number of distinct projection vertices ≤n, hence N≤2n−2 when at least two projections. This remains valid for arbitrary real trees, not just locally finite regular simplicial trees.

Classical Brunn iteration gives H=union_{j≥0}g^j(S), since the union is nested and geodesically convex (any two points occur together in one finite stage, so segment lies in next). The proof below gives an actual uniform finite stage for the given finite data, not merely convergence to a closure.

## 3. The scalar least concave majorant is finite and exactly encoded by the LP

Fix u∈R^k. For a vertex v, require f_v≥u·y_i for all its data labels, and require the pair inequalities (1). For a given vector f, extend it linearly on every tree edge according to arc length; call this f(x) on T₀.

At vertex v the outgoing slope in direction w is s(v,w)=(f_w−f_v)/ℓ_{vw}. The pair inequality (1) is exactly s(v,w)+s(v,z)≤0. Since a tree geodesic is a simple path through possibly partial edges, piecewise affine f is concave along every such arc precisely when successive directed path slopes are nonincreasing at crossed vertices. The incoming slope from w is −s(v,w), the outgoing to z is s(v,z); condition (1) is exactly this. Thus the feasible vectors are precisely piecewise-linear geodesically concave functions on this subdivision with the specified vertex data lower bounds.

Feasibility: a constant at least max_i u·y_i works. Boundedness below: each vertex lies on an arc between two data projection vertices (if singleton, itself is data). Along that arc concavity lower bounds f_v by interpolation of the two endpoint data lower bounds, in particular min_i u·y_i. Thus every coordinate has finite infimum over the feasible set. Define f_v to be that coordinate infimum. Each obstacle inequality holds. For a pair inequality, every feasible f' satisfies f'_v≥λ f'_w+(1−λ)f'_z≥λ f_w+(1−λ)f_z with λ in (0,1), so inf over f' proves the same inequality for f. Therefore the vector of coordinate infima is itself feasible and is the unique componentwise least feasible vector. This proves existence and attainment, and any strictly positive-weight linear objective is uniquely minimized there. No assumption that repeated hull computations converge in finite stages used here.

The continuous extension f on edges is also the least possible concave majorant on the entire T₀: any concave function with data lower bounds induces a feasible vertex vector (hence vertex values≥f) and concavity on each edge gives at least its linear interpolation f. In particular, the domain

   C_u={(x,y): x∈T₀, y∈R^k, u·y≤f(x)}

is geodesically convex by product geodesics and concavity, and contains S. Hence

   sup_{(x,y)∈H} u·y ≤ f(x)                                           (3)

at every x, without assuming that H is closed or ever attains support. We next prove actual finite-round attainment at vertices, which is the main nontrivial step.

## 4. Tight-pair directed graph and finite attainment

At a vertex v where some data point at v attains equality in its obstacle constraint, declare v terminal and choose one such original vector y_i. At every other vertex, at least one pair inequality is tight. Indeed if all pair inequalities and all present data inequalities were strict, lower f_v by a sufficiently small amount: inequalities with f_v on the left remain valid by strict slack and finiteness, all inequalities with f_v on right only become easier, data still satisfied. This contradicts componentwise minimality. Leaves have no pair inequality, are data vertices, and hence terminal. Empty-data branch vertices must have a tight pair.

For every nonterminal vertex choose one tight pair of distinct neighbors w,z and draw directed edges v→w,v→z. Terminal vertices have no outgoing edges. This is a directed graph on the finite underlying undirected tree. Its strongly connected components consist of singleton terminals, singleton nonterminals, or nontrivial paths:

- In any nontrivial strongly connected component, the unique underlying tree path between two vertices must carry arcs in both directions along every edge, since directed paths must use those tree edges in their correct directions. Thus its internal undirected graph is a connected subtree with all internal edges bidirectional.
- Every vertex of this subtree has internal degree≤2, because it must have outgoing arcs to all its internal neighbors and outdegree exactly two. Thus a nontrivial component is a simple path; terminals cannot belong to it.
- Each endpoint of a nontrivial component has precisely one internal neighbor and exactly one selected outgoing external neighbor; internal vertices use both their internal neighbors. The two external neighbors are distinct, otherwise the underlying tree has a cycle. The simple tree path from external endpoint to external endpoint passes through the entire SCC path. For a singleton nonterminal use its two external neighbors, also distinct. A terminal singleton has no outgoing neighbors.

The condensation directed graph of SCCs is acyclic, finite. A sink must be a terminal singleton, since every nonterminal component has external outgoing arcs. Process components in a reverse topological order so all external outgoing neighbors already processed.

Terminal processing chooses an original point (v,y_v)∈S with u·y_v=f_v. For a singleton nonterminal v the two chosen outgoing neighbors w,z have already attained vectors, and the tight inequality expresses f_v as their linear interpolation along the tree path w-v-z. The unique product geodesic between (w,y_w) and (z,y_z) crosses v at exactly this interpolation proportion, so its point y_v satisfies u·y_v=f_v and is obtained in one new hull round.

For a nonsingleton component path, include both external selected neighbor vertices w,z as endpoints. Every intermediate vertex along the resulting simple path has chosen its two immediate path neighbors as a tight pair. Thus all successive directed path slopes of f agree (each equality gives incoming slope equal outgoing slope). Consequently f_v at every vertex of the component is exactly the interpolation between f_w and f_z at its relative arc length on the entire path. As external endpoints already attained, the *single* product geodesic from (w,y_w) to (z,y_z) gives an attained y_v at every vertex of the component at once and u·y_v=f_v. This resolves the directed recurrences without taking an infinite limit or assuming simultaneous attainment beforehand.

Since condensation has at most N components, every chosen endpoint and interpolant lies in g^N(S), by induction in reverse topological order (nested stages allow using endpoints of different earlier depths). Thus for every u and every v, there exists a point of the actual finite-stage hull attaining f_v. In particular equality in (3) at vertices is a supremum *attained by finite construction*, not merely a closed hull computation.

## 5. Finite universal policy catalog and actual fibers

To make attainment uniform over all directions and infer polyhedral fibers, enumerate all policies independent of u as follows. At each data vertex, a policy may declare it terminal with some chosen original data label there; any vertex with two or more neighbors may instead choose an unordered pair of distinct neighbors as its two outgoing directions. Leaves, and the singleton tree vertex, must be terminal. Every vertex has finitely many possibilities; no plus infinity policy. A policy may not be optimal for any functional, which does not hurt.

For each such policy its directed graph has exactly the same structural SCC path property proved above, because that proof used only the underlying tree and outdegree, not f. Thus all sink components terminal and the reverse topological construction is always defined. At terminals take chosen original vectors. At every other component take the entire simple path between its two external outgoing neighbors and interpolate the already constructed *vector* endpoint points along their product geodesic. This generates a point y_v(policy)∈R^k at each vertex, independent of direction u, by at most N hull rounds. All generated points belong to H. Let Q_v be the finite nonempty set of all such coordinate vectors and P_v=conv Q_v.

For fixed u, the least majorant tight policy in §4 is one of the catalog policies. Therefore h_{P_v}(u)≥f_v. Conversely Q_v⊂H_v, H_v is Euclidean convex (geodesics between points with same tree projection are straight Euclidean segments), hence P_v⊂H_v; inequality (3) gives h_{P_v}(u)≤f_v. Thus h_{P_v}(u)=f_v for every u. For any y∈H_v, if y were outside compact convex P_v, a strict Euclidean separating hyperplane would contradict u·y≤f_v=h_{P_v}(u). Hence

   H_v=P_v=conv Q_v                                                   (4)

as actual sets, proving nonempty compact polytope and exact support oracle. No appeal to closure of H, nor an unsupported saturation of infinitely many support directions; finite possible policies provide the required closed enclosing set.

The policy enumeration is finite explicit (and may be exponential); each path/SCC computation and interpolation uses only tree distances and input vectors. For rational coordinates and edge lengths, generated vertices are rational and exact LP support values for rational u computable via standard rational LP, in time polynomial in the inequality list and bit sizes per query. No polynomial enumeration bound for all vertices asserted.

## 6. All edge fibers, finite polyhedral complex and stabilization

For any interior x of edge vw at fraction t, the continuous scalar majorant from §3 has f(x)=(1−t)f_v+t f_w. Product geodesics connecting arbitrary points in H_v and H_w show (1−t)P_v+t P_w⊆H_x, where H_x is the actual fiber. This compact convex Minkowski combination has support function (1−t)h_{P_v}+t h_{P_w}=f(x) for every u. By (3), separation implies H_x contained in it, so equality.

The cell over the closed edge is therefore exactly the Euclidean convex hull of its endpoint polytopes in the edge coordinate times R^k. It is a compact convex polytope because each P_v finite. Neighboring cells intersect along the corresponding common endpoint slice P_v, which is an exposed face of each edge cell by the edge-coordinate linear functional. Nonneighboring edges only meet if they share a tree endpoint, otherwise disjoint. Taking all faces gives the claimed finite polyhedral complex; if the tree has just one vertex use P_v alone. H is a finite union of compact cells and thus compact and closed in the actual ambient metric space (even if the Hilbert space infinite dimensional or real tree not complete).

Finally every point of P_v is a Euclidean convex combination of at most k+1 Q_v points by Carathéodory in R^k. Such a combination can be produced by at most ceil(log₂(k+1)) rounds of binary interpolation beyond their common g^N stage: split labels into two balanced groups recursively, and combine their normalized within-group averages with weights the group totals; zero weights omitted. Same-vertex geodesics are straight. Thus all vertex fibers lie in g^{N+ceil(log₂(k+1))}(S) simultaneously. Any edge fiber point is a single geodesic interpolation between two such vertex fiber points at the fixed edge fraction t, needing one additional round. This proves (2) as an actual finite-stage equality by the opposite inclusion g^h(S)⊂H. If k=0 only tree hull remains; if tree singleton the same balanced Carathéodory argument starts from S and gives stated sharper bound. N≤2n−2 yields the announced size-dependent explicit bound.

## Summary and limitations

For this higher-dimensional product class we obtain actual closure, exact finite-stage generation, an effective construction of every fiber, rational output for rational finite data, and a finite linear program for directional supports. The directed SCC path observation is the step that prevents an infinite chain of tight-pair dependencies from obscuring support attainment. Brunn iteration, Carathéodory, metric-tree and product geodesics and earlier 2D results are credited. General orthant complexes need not have this global one-dimensional base and common Euclidean fiber; no proof of their arbitrary closure or uniform Brunn bound, no general CAT(0) hull theorem, no claimed solution beyond this explicit tree×Hilbert/Euclidean component.
