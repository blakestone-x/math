# A graph-associahedron injection into arithmetical structures: the Catalan lower half of Corrales–Valencia Conjecture 6.10, with unique minimizer

Two independent internal mathematical audits passed, 27 December 2026. No external priority or acceptance claim.

## Source and exact scope

The generalized star-clique reduction is established prior (Corrales–Valencia Thms. 5.2–5.3; Keyes–Reiter, [arXiv:2007.15100](https://arxiv.org/abs/2007.15100), Construction 2.1; Diaz-Lopez–Louwsma, [arXiv:2206.14836](https://arxiv.org/abs/2206.14836), generalized critical-group transforms). These are not claimed new. The collision-free graph-associahedron injection and Catalan lower inequality/unique path minimizer are the distinct contribution. 

Hugo Corrales and Carlos E. Valencia, *Arithmetical structures on graphs*, Linear Algebra Appl. 536 (2018), 120–151, DOI 10.1016/j.laa.2017.09.018, arXiv:1604.02502 (https://arxiv.org/pdf/1604.02502), final page, Conjecture 6.10, states that for a simple connected graph H with n vertices,
\[
|\mathcal A(P_n)|\le |\mathcal A(H)|\le |\mathcal A(K_n)|.
\]
The right inequality is credited there to Lionel Levine. Carlos E. Valencia and R. R. Villagrán, *Algorithmic aspects of arithmetical structures*, Linear Algebra Appl. 640 (2022), 191–208, DOI 10.1016/j.laa.2022.01.020, arXiv:2101.05238v2 (https://arxiv.org/pdf/2101.05238), p. 11, restates it as Conjecture 3.9. This manuscript proves **only the lower inequality**, plus uniqueness of the minimizer among simple connected graphs of order at least two. No upper inequality is claimed.

The known path enumeration is \( |\mathcal A(P_n)|=C_{n-1}\), where \(C_m=\binom{2m}{m}/(m+1)\); see the source §6.1 and Braun et al., *Counting arithmetical structures on paths and cycles*, Discrete Math. 341 (2018) 2949–2963, DOI 10.1016/j.disc.2018.07.002, arXiv:1701.06377. The latter also proves the cycle count and (corrected Prop. 33, July 2026) the fixed-coordinate cycle count. The source Theorem 5.2 already gives the unit-pivot star–clique arithmetic operation, and Theorem 5.3 its preservation of the critical group; these are explicitly credited. The new mechanism here is the exact quotient of all elimination orders by commuting nonadjacent removals and its identification with the graph-associahedron search-tree count.

## Main theorem

For a connected loopless undirected multigraph G on n≥2 labeled vertices, let A be its symmetric nonnegative integral adjacency matrix. An arithmetical structure is a pair (d,x) of strictly positive integral vectors with
\[
(\operatorname{diag}d-A)x=0,\qquad \gcd_i x_i=1.
\]
Choose any vertex r. Denote by \(\tau(H)\) the number of search forests of a simple graph H: one search tree for each connected component, a tree obtained by choosing an arbitrary root and recursively forming a search tree in each component of the graph after the root is deleted, attaching these subtree roots as children.

There are exactly \(\tau(\operatorname{supp}G-r)\) distinct arithmetical structures obtainable by repeatedly eliminating a vertex with diagonal entry 1, always leaving r to the end, with the final singleton diagonal 0. All have \(x_r=1\) and trivial torsion critical group. In particular
\[
|\{(d,x)\in\mathcal A(G):x_r=1,\ K(G,d)\text{ trivial}\}|
\ge\tau(\operatorname{supp}G-r).
\tag{1}
\]
If G is simple connected, then
\[
|\mathcal A(G)|\ge C_{n-1},\qquad
|\mathcal A(G)|=C_{n-1}\iff G\simeq P_n.
\tag{2}
\]
The equality in the first paragraph concerns the pivot-generated subset, not all structures with x_r=1 or trivial critical group.

### 1. Unit pivots and inverse lifting

Given any connected weighted graph with integral nonnegative off-diagonal weights \(a_{ij}=a_{ji}\), remove v and put
\[
a'_{ij}=a_{ij}+a_{iv}a_{vj}\quad(i\ne j,\ i,j\ne v).
\]
The remaining graph is connected whenever it has at least two vertices: every path through v can be replaced by an edge between its two incident neighbors. The weights are determined by the removal sequence alone, independently of any arithmetical structure.

If (d,x) is an arithmetical structure and d_v=1, its v equation yields \(x_v=\sum_{i\ne v}a_{vi}x_i\). Substitution gives the reduced structure with
\[
d'_i=d_i-a_{iv}^2,\qquad x'_i=x_i.
\]
The reduced equations imply strictly positive d'_i whenever at least two vertices remain, because the weighted support is connected and x is strictly positive. The gcd is unchanged: the removed coordinate was an integer linear combination of the remaining ones. At the final singleton the reduced equation forces its diagonal to be 0.

Conversely, given a structure on the reduced graph, set
\[
d_v=1,\quad d_i=d'_i+a_{iv}^2,\quad x_v=\sum_{i\ne v}a_{vi}x_i,\quad x_i=x'_i.
\]
This gives the unique inverse lift. The connected original graph ensures x_v>0. For the intermediate singleton use the formal pair (0,1); inverse lifting to two vertices with edge weight w≥1 gives diagonals 1 and w², and coordinates w and 1. All subsequent lifts have positive diagonals. Thus every permutation of V(G)\{r}, followed by r, constructs an actual arithmetical structure, with x_r=1 and gcd 1, by calculating forward filled graphs then applying inverse lifts in reverse order.

Integral elementary elimination of a unit pivot shows the matrix diag(d)-A is integrally equivalent to the block direct sum of [1] and the reduced matrix. Iterating gives diag(1,...,1,0), whose cokernel has no torsion. Here the critical group means the torsion subgroup of that cokernel.

### 2. Exact collision relation of the order map

Consider two consecutive vertices u,v before r in an elimination order. If their current edge weight is zero, eliminating one leaves every weight incident to the other unchanged, and their two fill updates on the rest add independently and commute. The two diagonal updates on remaining vertices commute as well. In inverse lifting neither added coordinate depends directly on the other (their original current weight is zero), and their diagonal entries and all restored weights are independent of the order of these two inverse lifts. Hence swapping such consecutive nonadjacent vertices gives precisely the same final structure.

Conversely, suppose two orders ending in r yield the same structure (d,x). We prove by induction on n that they differ by a succession of these allowed swaps. Let v be the first vertex in the first order; its current diagonal is 1. In the second order v occurs later, before r. Throughout the prefix preceding v, its diagonal stays at 1: inductively, if the next eliminated vertex u were adjacent to v, both diagonals would be 1 and, since a_uv is a positive integer,
\[
x_u\ge a_{uv}x_v\ge x_v,\qquad x_v\ge a_{uv}x_u\ge x_u.
\]
All inequalities must be equalities. Therefore a_uv=1, and neither u nor v has any other neighbor, since every neighbor contributes a positive summand. But the filled graph is connected and has at least the three vertices u,v,r, a contradiction. Consequently u and v are nonadjacent at that moment. The next elimination leaves v's diagonal unchanged, proving the induction on the prefix.

Bubble v leftward in the second order by adjacent swaps. Each swap is allowed since the graph before the corresponding predecessor is the same as at that step of the original second order. By the commutation statement these swaps preserve the constructed structure. Both new orders begin with v; eliminate v using the unique forward pivot reduction. Their suffixes ending in r construct the same reduced structure on the same weighted graph. The induction hypothesis applies. This proves that two orders give the same pair (d,x) if and only if they belong to the equivalence relation generated by consecutive swaps of currently nonadjacent vertices. The case n=2 is immediate.

### 3. The equivalence classes are search forests

Let S be the set of vertices eliminated in a prefix. The support of the current filled graph between unremoved distinct u,v is nonzero exactly when the original support graph contains a u–v path whose internal vertices are in S. For S empty this is immediate; after eliminating one vertex w, the new positive adjacency means either the old adjacency was positive or both old adjacencies u–w and w–v were positive. Concatenating the two old paths and deleting loops proves one direction, and splitting any path at w proves the converse. Thus equivalently u,v are connected in the induced graph on S∪{u,v}. At any swap before r this induced graph is a subgraph of H = supp(G)-r, so the equivalence relation depends only on H.

For any order of V(H), define its search forest recursively: in each connected component, the root is the last vertex of that component in the order, and the subtrees are recursively formed from the restricted orders of the components after removing this root. Every possible forest arises; the orders yielding a given forest are precisely the linear extensions of the descendant-before-ancestor partial order. Indeed, root last is necessary and sufficient at every recursive component.

To identify the swap relation, write consecutive vertices u,v and let S denote their common eliminated prefix. In the reverse-order recursion, exactly the suffix vertices after u,v have first been removed when deciding the next two roots. The existing components of the remaining graph are precisely the connected components of H[S∪{u,v}]. If u,v lie in the same component, the latter is its root at this step and is an ancestor of the former. If they lie in different components, they belong to disjoint subtrees; their order does not change the resulting forest. Thus an allowed adjacent swap is precisely a swap of incomparable vertices of the corresponding forest. Finally any two linear extensions of a finite partial order are related by consecutive swaps of incomparable elements: move the first element of the desired extension to the front, crossing only incomparable elements, and induct. This proves the exact equivalence relation and consequently (1).

For connected H this search-tree count is the standard graph-associahedron vertex count: each subtree descendant set (including its root) is a connected induced vertex set, and these sets, other than the whole graph, form a maximal tubing. Conversely a maximal tubing has precisely one root vertex per recursive component, not contained in a smaller maximal tube of that component. This is the usual graph-search-tree/maximal-tubing correspondence; see Postnikov, *Permutohedra, associahedra, and beyond*, IMRN 2009, §7, https://math.mit.edu/~apost/papers/permutohedron_full.pdf.

### 4. Catalan minimality and its strictness

For a connected simple H on m vertices the known graph-associahedron lower bound gives \(\tau(H)\ge C_m\). More precisely, for trees this follows from Buchstaber–Volodin, Theorem 9.4, as cited and discussed in Natalie Aisbett, *Inequalities between gamma-polynomials of graph-associahedra*, EJC 19(2) (2012) #P36, arXiv:1202.0038, p. 1 and Theorem 4.2. For a tree T, \(\gamma(P_m)\le\gamma(T)\) coefficientwise, with equality only for the path. The h-polynomial evaluation at t=1 gives the number of vertices and its gamma expansion has strictly positive weights \(2^{m-1-2i}\); hence \(\tau(T)>C_m\) if T is not a path. For a path the root recursion directly gives the Catalan recursion, including the empty forest count 1.

For any connected simple H choose a spanning tree T. If adding edges, allowed order swaps can only be removed, not created, by the induced-connectivity characterization; thus \(\tau(H)\ge\tau(T)\). Moreover if H has an extra edge uv, start an order with the first two vertices u,v. Swapping them is allowed for T but disallowed for H, and the H search forests differ because the root relation within their remaining induced component differs. Thus at least one equivalence class is properly split (and all H classes refine T classes), so \(\tau(H)>\tau(T)\). This proves strict Catalan minimality of the graph-associahedron vertex count for all connected graphs other than the path.

In G choose r to be a leaf of a spanning tree. The deletion G-r is connected, so (1) gives \(|\mathcal A(G)|\ge C_{n-1}\).

To establish uniqueness, first consider a non-tree G. If it has a leaf r, G-r is connected and still contains a cycle, so its search-tree count is strictly larger than Catalan. If G has no leaves, the ordinary Laplacian arithmetical structure \(x_i=1,d_i=\deg_G(i)\) has every diagonal at least 2, hence cannot even begin a pivot-one elimination. It is additional to the at least Catalan pivot-generated structures. For a non-path tree T, we can delete a leaf r leaving a non-path tree unless T is the four-vertex star K_{1,3}: if T has any vertex of degree ≥4 or has two distinct degree-3 branch vertices, any leaf removal leaves a branch vertex (a leaf has only one neighbor). If T has exactly one branch vertex of degree3 and n≥5, some branch has length≥2; deleting its terminal leaf leaves the branch vertex intact. For K_{1,3}, choose a fixed leaf r. Its deletion is a three-vertex path and provides the five Catalan pivot structures, all with x_r=1. An additional structure has center coordinate 6 and leaf coordinates 1,2,3, with r assigned coordinate 3. Its d coordinates are respectively 1 at the center and 6,3,2 at the leaves; the equations and gcd are immediate. Thus strictness holds in every non-path case. Finally the known path count yields equality on P_n. This proves (2).

The n=1 source convention deserves care: strictly positive d cannot satisfy the singleton zero-adjacency equation, so both path and complete graph have zero structures under that convention, and the displayed conjectured inequalities are trivially equal. The common alternative convention allowing singleton d=0 gives one. The Catalan and uniqueness assertion above is stated for n≥2.

## Prior gate and status

Primary sources directly read: source arXiv:1604.02502 Conjecture 6.10 final page and Theorems 5.2–5.3; restatement arXiv:2101.05238 Conjecture 3.9; Aisbett arXiv:1202.0038 p.1 and Theorem 4.2; Braun et al. source and July 2026 corrected proposition. The unit-pivot operation and graph-associahedron lower bounds are prior. The novelty candidate is their exact collision-free search-tree bridge and strict all-graph arithmetic lower bound. Conventional searches for "arithmetical structures Catalan lower bound graph associahedron", "arithmetical structures Conjecture 6.10 Catalan path lower bound solved", and site-specific Left to Solve / aiXiv searches surfaced no matching proof; these are provisional negative searches, not proof of priority. Repository exact broad code search at indexed commit 8637654c048e8c6e37a256f6bb02eb11bc4a0882 for "arithmetical structures Catalan path" found only an unrelated OEIS citation, and both "Corrales Valencia arithmetical structures" and "arithmetical graph associahedron" gave zero. Independent source/priority screening found no exact match; specialist completeness remains provisional. No result on complete-graph upper bound or all trivial critical-group structures is claimed.
