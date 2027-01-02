# Polynomial minimum cycle factors in quasi-transitive digraphs via a discrete convex path–cycle tradeoff

Blake Stone and Fathom Research, January 2, 2027.

## Abstract

We give a constructive polynomial-time algorithm for the minimum cycle factor problem on quasi-transitive digraphs, resolving the algorithmic question of Bang-Jensen and Nielsen (2008), and the corresponding 2009 monograph Problem 13.6.8 and Conjecture 13.6.10 for every threshold, not merely fixed thresholds. More generally we compute the minimum number of cycles in a spanning collection of exactly p disjoint directed paths and some directed cycles, for every p. The central observation is that this tradeoff is a nonincreasing discrete convex function on its feasible interval. At a strong semicomplete composition node we use an auxiliary independent part of p universal bidirectional dummy vertices and the classical simultaneous multipartite saturation theorem for longest cycles. The resulting local path budgets are nondecreasing discrete concave functions of p, as their values are integral linear-programming optima over circulation polytopes with one variable capacity. At an acyclic composition node discrete convexity permits an exact lower-bounded minimum-cost flow. The method applies to any digraph supplied with a recursive composition tree whose nontrivial quotients are acyclic or strong semicomplete. In particular the classical quasi-transitive canonical decomposition provides such a tree in polynomial time. The related exact-cycle-count problem is NP-hard already on tournaments, an immediate consequence of Bessy–Bougeret–Thiebaut's 2017 perfect directed triangle packing theorem; we explicitly credit that antecedent.

## 1. Source and exact scope

Jørgen Bang-Jensen and Morten Hegner Nielsen, *Minimum cycle factors in quasi-transitive digraphs*, Discrete Optimization 5 (2008), 121–137, DOI https://doi.org/10.1016/j.disopt.2007.12.002, actual publisher abstract https://www.sciencedirect.com/science/article/pii/S1572528607000825, asks whether minimum cycle factors are polynomially solvable and proves polynomial decision for thresholds 2 and 3. The closely corresponding account in [BJG], J. Bang-Jensen and G. Gutin, *Digraphs: Theory, Algorithms and Applications*, 2nd ed. (Springer, 2009), printed pp. 522–524, https://www.math.ucdavis.edu/~saito/data/digraphs/bang-jensen-gutin_digraph-book.pdf#page=543, gives the canonical cycle-factor reduction and explicitly poses Problem 13.6.8 (complexity of computing and finding a minimum cycle factor), followed by Conjecture 13.6.10 for arbitrary fixed thresholds. The related Problem 13.6.7 asks for the minimum number of paths given **exactly** j cycles; it is NP-hard as an immediate corollary of a later theorem, discussed in §6.1. Bang-Jensen's 2009 survey *Problems and conjectures concerning connectivity, paths, trees and cycles in tournament-like digraphs*, Discrete Math. 309, 5655–5667, §6 Problem 9, https://www.sciencedirect.com/science/article/pii/S0012365X08002306, asks the same minimum cycle factor problem.

We use three classical ingredients, not asserted as new: (i) Bang-Jensen–Huang's canonical decomposition of quasi-transitive digraphs, [BJG] Theorem 2.7.5; (ii) Gutin's polynomial procedure constructing a longest cycle in a strong extended semicomplete digraph, [BJG] Theorem 6.6.7; and (iii) Bang-Jensen–Huang–Yeo's simultaneous partwise maximum theorem for such cycles, [BJG] Theorem 6.6.8, printed p.246, https://www.math.ucdavis.edu/~saito/data/digraphs/bang-jensen-gutin_digraph-book.pdf#page=267; its source [106] is Jørgen Bang-Jensen, Jing Huang and Anders Yeo, *Strongly connected spanning subdigraphs with the minimum number of arcs in quasi-transitive digraphs*, SIAM J. Discrete Math. 16 (2003), 335–343, https://doi.org/10.1137/S0895480199354220, original author PDF https://pure.royalholloway.ac.uk/ws/files/5728229/10.1.1.51.6245.pdf#page=5, Theorem 4.4 (exactly the simultaneous saturation statement). Gutin's earlier *Polynomial algorithms for finding paths and cycles in quasi-transitive digraphs*, Australas. J. Combin. 10 (1994), 231–236, https://www.cs.rhul.ac.uk/~gutin/paperstsp/polya2.pdf, already gives polynomial minimum path factors and Hamilton cycles. The 2008 Bang-Jensen–Nielsen paper and [BJG] Theorem 13.6.6 already reduce strong minimum cycle factors to the local path–cycle tradeoffs. Our new ingredient is discrete convexity, propagated at strong nodes by a variable dummy capacity and at nonstrong nodes by a convex-cost flow, yielding a complete polynomial algorithm.

Recent adjacent primary sources are distinct. Hao Zhang and Panpan Cheng, arXiv:2611.06310v1, 4 November 2026, *Hamiltonicity and cycle factors in k-quasi-transitive digraphs of large diameter*, https://arxiv.org/html/2611.06310v1, Theorems 1.1–1.2 and introduction, concerns fixed path-length endpoint adjacency k≥6 and Hamiltonicity, not arbitrary minimum cycle factors at k=2. Gengtao Liu, *Hamiltonian connectivity and weighted paths in digraphs*, Hexagon 2612.11357v1, https://hexagonmath.org/pdf/2612.11357v1, Theorems 1.3, 1.6 and 5.1, concerns prescribed-endpoint maximum-weight paths and cycles under different structural hypotheses. No minimum-component cycle-factor theorem is stated there. Yuefang Sun, *Compositions of digraphs: a survey*, Discrete Applied Math. 373 (2025), 137–153, DOI https://doi.org/10.1016/j.dam.2025.04.053, actual author preprint arXiv:2103.11171v2 https://arxiv.org/pdf/2103.11171v2#page=17, §5.3 Lemmas 5.9–5.10 and Theorem 5.11, independently extends the Bang-Jensen–Nielsen strong-node p=0 formula to arbitrary strong semicomplete compositions. That is an exact antecedent for formula (5), including the broader strong-node composition scope; we explicitly credit it. The preprint's discussion immediately after Theorem 5.11 reports the earlier quasi-transitive polynomial thresholds 1,2,3 and explains why arbitrary strong semicomplete compositions with unrestricted children are NP-hard. Our polynomial class requires an appropriate recursive tree of tractable quotients, not arbitrary children. Earlier vertex-cheapest path/cycle algorithms of Bang-Jensen–Gutin–Yeo are also credited; we do not claim the compositional framework as new.

## 2. Definitions and main theorem

All digraphs are finite, without loops or multiple parallel arcs, allowing opposite arcs. A directed path is nonempty and may be a singleton; a directed cycle has at least two vertices. A spanning path–cycle factor consists of pairwise vertex-disjoint paths and cycles whose vertex sets partition the vertex set. For a nonempty digraph D with n vertices and integer 0≤p≤n, put

    g_D(p) = minimum number of cycles among spanning factors with exactly p paths,

with value infinity if there is no such factor. For the empty digraph define g_empty(0)=0.

A digraph is semicomplete if at least one of the two arcs between every distinct vertex pair exists. A composition R[D_1,...,D_s] has disjoint nonempty child digraphs D_i, and, for each arc i→j of quotient R, all possible arcs from D_i to D_j; there are no other arcs between children. A composition tree has single-vertex leaves and at least two children per internal node, every quotient either acyclic or strongly connected and semicomplete. Call this a semicomplete–acyclic composition tree. It is supplied with the input in the general theorem; we do not require recognition of this larger class.

**Theorem.** For every digraph supplied with such a tree, all values g_D(p), 0≤p≤n, and a witnessing factor for each finite value can be computed in polynomial time. Moreover, the finite domain is an interval {l,l+1,...,n}; the finite sequence is nonincreasing and discrete convex, i.e.

    g_D(p-1) + g_D(p+1) ≥ 2 g_D(p)                        (1)

whenever all three arguments are feasible. Consequently minimum cycle factor (p=0), minimum number of paths with at most j cycles (minimize p subject to g_D(p)≤j), or a minimum-cost spanning factor charging a given nonnegative price per path and cycle can all be solved constructively in polynomial time in the input and prices' encoding lengths.

The theorem applies to all quasi-transitive digraphs given without a tree, because the classical canonical decomposition finds such a tree in polynomial time. This resolves Problem 13.6.8 and Conjecture 13.6.10 of [BJG], including when the threshold k is part of the input. It does not imply a polynomial algorithm for the exact-j-cycle version of Problem 13.6.7, which is already NP-hard by the antecedent below.

## 3. Elementary monotonicity and interpolation

For any digraph D, g_D(n)=0, since all singleton paths form a factor. If a spanning factor has p<n paths then either some path has at least two vertices, or a cycle exists. In the first case delete one path arc, splitting that path into two; in the second delete one cycle arc, turning the cycle into a path. Both increase the path count by one and do not increase the cycle count. Thus the feasible domain is an interval ending at n, and g is nonincreasing. In particular allowing at most p paths gives exactly the same optimum cycle count as requiring exactly p paths: the previous operations increase the number of paths to exactly p if necessary.

An integer sequence finite on an interval and satisfying (1) has a piecewise-linear interpolation on the real interval which is convex; this follows because successive slopes are nondecreasing. The interpolation of our finite g values is also nonincreasing. If m(p) is a nondecreasing integer-valued discrete concave function of p, and g is such a nonincreasing discrete convex sequence, then wherever m(p) lies in the finite domain of g,

    g(m(p)) ≤ g((m(p-1)+m(p+1))/2)
             ≤ (g(m(p-1))+g(m(p+1)))/2.                  (2)

Here the middle expression uses the piecewise-linear extension, and the first inequality follows from the reversed inequality under a nonincreasing function. The feasibility set in p is an interval (or empty) because m is nondecreasing. We will apply this elementary composition principle.

## 4. Strong semicomplete quotient: one circulation envelope for all local path budgets

Let D = S[D_1,...,D_s], where S is a strong semicomplete digraph on s≥2 vertices, and write n_i=|D_i|≥1, n=sum n_i. Replace each child by an independent set I_i of size n_i, obtaining the classical extended semicomplete digraph

    E_0 = S[I_1,...,I_s].

For p=1,...,n add an independent set J_p of p dummy vertices, with every possible arc in both directions between J_p and every real vertex of E_0. Denote the resulting extended semicomplete digraph E_p. For p=0 use E_0 with no dummy set. For each i define

    m_i(p) = maximum number of vertices in I_i covered by a cycle subdigraph of E_p,

where a cycle subdigraph means any collection of disjoint directed cycles, not necessarily spanning (the empty one is allowed). All E_p are strong; this uses s≥2, every n_i≥1 and S strong at p=0, and bidirectional universal adjacency of J_p when p≥1.

### 4.1 Simultaneous partwise saturation

The exact classical [BJG] Theorem 6.6.8 states that in a strong extended semicomplete digraph every longest cycle contains exactly m_i vertices in every maximal independent part, where m_i is the largest part count attained by any cycle subdigraph. All I_i and J_p are maximal independent sets in E_p because every pair in distinct parts is adjacent. Thus a longest cycle C_p of E_p contains exactly m_i(p) vertices in each real part. For p≥1 it also includes every dummy vertex: since p≤n, match the p dummies to distinct real vertices and use the p vertex-disjoint opposite-arc 2-cycles to show that the dummy-part maximum is p. The theorem simultaneously attains that maximum. A longest C_p is constructible in polynomial time by [BJG] Theorem 6.6.7, e.g. find a maximum-cardinality cycle subdigraph by bipartite assignment with unused vertices represented by diagonal placeholder loops, delete those placeholders, and apply the stated cycle merging algorithm. We do not count a placeholder as a real cycle.

### 4.2 Discrete concavity of the local path budgets

We prove that for each real i, m_i(p) is nondecreasing and discrete concave in p. Consider the fixed quotient on {0,1,...,s}, whose induced graph on 1,...,s is S and whose dummy vertex 0 has both arcs to every other vertex. Each quotient vertex j is split into j_in and j_out, joined by a capacity arc j_in→j_out of capacity n_j for j≥1 and capacity p for j=0. Each quotient arc j→k becomes j_out→k_in with capacity 2n, which exceeds the amount needed since the sum of all vertex capacities is at most 2n. Find a feasible nonnegative circulation maximizing the flow across i_in→i_out. This is an ordinary integral-capacity circulation optimization with zero required net supply.

Every cycle subdigraph of E_p gives such an integral circulation by counting successive parts. Conversely, an integral circulation projects to an Eulerian directed multigraph on part indices; at each index j its number of outgoing and incoming arc occurrences equals the number of used capacity units, at most n_j (or p for j=0). Pair incoming and outgoing occurrences bijectively at each index and label each pair by a distinct clone in its part. The resulting permutation of selected clones is a disjoint collection of directed cycles of E_p; no fixed point occurs because no quotient loop exists. This realizes every integral circulation with exactly the specified part counts. At p=0 the dummy capacity is zero and it is unused, giving precisely E_0. Thus m_i(p) equals the maximum objective over integral circulations. The usual network-flow integrality theorem gives an integral optimum of the linear-programming relaxation at each integer p, so m_i(p) equals its LP optimum.

Enlarging p enlarges the feasible region, giving monotonicity. For two real capacity values a,b and 0≤lambda≤1, the convex combination of any two feasible circulations at a,b is feasible at lambda a+(1-lambda)b. The objective is linear; taking optima shows that the optimal LP value is concave in the real dummy capacity. In particular, at every interior integer p, using integrality at p-1,p,p+1 gives

    2m_i(p) ≥ m_i(p-1)+m_i(p+1).                         (3)

This establishes the necessary concavity without any assertion about integral interpolation of a chosen optimal cycle.

### 4.3 Exact strong-node recursion for p≥1

We claim

    g_D(p) = sum_i g_{D_i}(m_i(p)),       1≤p≤n.          (4)

If any local term is infinity, the right side is infinity.

For the lower bound take any spanning factor of D with p paths. In each child D_i, decompose the portion of each factor path or nonlocal cycle into its maximal consecutive internal path segments, counting singletons as paths. Let a_i be the number of such segments. Let c_i be the number of factor cycles completely inside D_i. The local segments and these cycles partition D_i, so c_i≥g_{D_i}(a_i). Contract each segment to a distinct clone in I_i (possible since a_i≤n_i). Ignore wholly internal cycles; every nonlocal cycle becomes a directed cycle in E_0, since it uses at least two parts and successive maximal segments lie in distinct parts. Every original path becomes a nonempty path on the cloned segments, possibly a singleton. Add one distinct dummy vertex to each contracted path and close it using the two universal opposite arcs to its endpoints. These p new cycles, and the contracted nonlocal cycles, form a cycle subdigraph of E_p covering a_i clones in I_i. Thus a_i≤m_i(p). By §3, g_{D_i}(m_i(p))≤g_{D_i}(a_i)≤c_i. The original total cycle count includes all c_i, hence is at least the right side of (4). This argument also proves nonexistence if some local term is infinite.

For the upper bound suppose all local terms finite. Choose local optimal factors with m_i(p) paths and g_{D_i}(m_i(p)) cycles. Take C_p from §4.1 and replace its m_i(p) clones in part I_i bijectively by the local paths of D_i, each directed in its given order. Every arc between consecutive real clones in distinct parts expands to the required arc from the last vertex of one local path to the first vertex of the next, since those cross arcs are complete in the composition. Keep the dummy vertices for the moment, with universal arcs. Then remove every dummy and its two incident arcs. Since the dummies are independent and all p occur on C_p, the remaining expanded cycle is exactly p nonempty directed paths. The local cycles untouched by this expansion supply the sum in (4); all real vertices are covered once. This is a constructive upper bound, proving (4).

### 4.4 Exact p=0 recursion

For the strong node S with s≥2,

    g_D(0) = 1 + sum_i g_{D_i}(m_i(0)).                   (5)

Again any infinite local term makes the right side infinity. This is an equivalent form of the Bang-Jensen–Nielsen canonical minimum-cycle-factor formula and Sun's later strong semicomplete composition extension (arXiv:2103.11171v2 Theorem 5.11). We include a direct proof for completeness, not as a new p=0 formula.

If a spanning cycle factor has at least one cycle using more than one part, contract all its maximal internal path segments as above. They make a cycle subdigraph of E_0 with a_i≤m_i(0). The local wholly internal cycles count at least g_{D_i}(m_i(0)) in each child and the original factor has at least one more cycle, yielding the lower bound. Otherwise every cycle is wholly internal, so all g_{D_i}(0) are finite and the number of cycles is at least sum_i g_{D_i}(0). Since D_i is nonempty, a spanning cycle factor there has at least one cycle; by deleting one arc of that cycle, g_{D_i}(1)≤g_{D_i}(0)-1. Every original part lies on some directed cycle of E_0 (the graph E_0 is strong of order at least two), so m_i(0)≥1 for each i. Thus g_{D_i}(m_i(0))≤g_{D_i}(0)-1 in this all-internal case. In particular the cycle count is at least 1+sum_i g_{D_i}(m_i(0)). Both cases imply finite local terms if the global factor exists.

Conversely, with all local terms finite use the longest C_0 and local optimal factors with exactly its part counts as in §4.3, without any dummy. The expansion yields a single real directed cycle, plus the remaining local cycles. This gives precisely (5). No cycle of length one is created because C_0 uses at least two distinct parts.

### 4.5 Convexity at a strong node

Assume inductively that all local finite g sequences are nonincreasing and discrete convex. For p≥1, (4), (3) and (2) imply (1) whenever p−1≥1 and p−1,p,p+1 are feasible. At p=1 when p=0 is feasible, all three compositions are finite and (2) gives

    2g_D(1) ≤ sum_i[g_{D_i}(m_i(0))+g_{D_i}(m_i(2))]
             = g_D(0)-1+g_D(2) ≤ g_D(0)+g_D(2).

For order n=2 this already covers all relevant triples, and for a finite domain beginning at p≥1 no convex inequality with an infeasible p=0 is needed. The extra one-cycle cost at p=0 only increases convexity. The domain and monotonicity were proved for every digraph in §3. Hence the inductive convexity property holds at every strong node.

## 5. Acyclic quotient: exact convex minimum-cost flow

Suppose D=R[D_1,...,D_s], where R is acyclic. Now no directed cycle of D can meet two distinct children, since it would project (after contracting segments) to a directed closed walk in R. Similarly a directed path visits each child in at most one consecutive segment. Let l_i be the smallest feasible p for local g_{D_i}(p), and assume the local convexity already computed.

Construct an acyclic flow network with source a and sink b. For each child form i_in and i_out, and join them by a gate with flow p_i, lower bound l_i and upper bound n_i. Its cost is g_{D_i}(p_i). Add zero-cost arcs a→i_in and i_out→b for each i, and i_out→j_in for each quotient arc i→j; all these arcs have capacity n. Also add a→b of capacity n and zero cost, representing unused path budget. Send exactly p units from a to b. Let V(p) be the minimum sum of gate costs over integral flows, or infinity if infeasible.

We claim

    g_D(p)=V(p).                                         (6)

For any spanning factor with p paths, decompose paths into their single segments in visited children. Each path projects to an a–b path through the gates it visits in order. Count the resulting p flow paths, giving gate quantities p_i. All original cycles lie inside individual children. Their number is at least sum_i g_{D_i}(p_i), so V(p)≤g_D(p).

Conversely decompose an integral feasible flow into p unit a–b paths; the network is acyclic and every such path either uses one or more gates or is the direct bypass. Every visited gate occurrence is paired bijectively with one of the p_i local optimal paths, and the local cycles remain untouched. Each nonbypass flow path expands to one real path; consecutive gate occurrences are joined by actual complete quotient arcs. These paths, along with all local cycles, form a spanning factor with p'≤p paths and total cycle count exactly the flow cost. By §3 it can be refined to exactly p paths without increasing cycles. Hence g_D(p)≤V(p). This proves (6), including feasibility and constructive recovery.

To implement the gate cost, reserve a mandatory arc i_in→i_out with lower and upper capacity l_i and include the additive constant g_{D_i}(l_i) in the objective. Replace the remaining allowed flow by n_i−l_i parallel unit-capacity arcs, with ordered costs

    g_{D_i}(l_i+1)-g_{D_i}(l_i), ...,
    g_{D_i}(n_i)-g_{D_i}(n_i-1).

These costs are nondecreasing by discrete convexity, and nonpositive by monotonicity. For any integral gate total p_i, the cheapest choice of p_i−l_i optional arcs is an initial segment (up to cost ties), whose cost plus the constant telescopes to g_{D_i}(p_i). This is an ordinary integer min-cost flow problem with lower bounds, possibly negative arc costs. Its network is acyclic, capacities bounded, and all costs integer, so it is bounded and solvable polynomially by standard min-cost-flow algorithms; lower bounds can be subtracted, adjusting supplies. Network flow integrality ensures that at integer p the minimum over the linear-programming relaxation equals the integral optimum V(p). Parallel gate arcs are merely a computational device, not graph edges of D.

Finally consider the same linear network for real flow amount p. For two feasible real flow solutions at a and b, their convex combination is feasible at lambda a+(1−lambda)b, because capacities and lower bounds are fixed while the prescribed supply varies linearly. The cost is linear, so the optimal LP value is convex in the real amount p. At integers where V is finite, integrality identifies the LP values with g_D(p) by (6). Taking midpoint combinations proves (1) for every finite triple. This completes the induction at acyclic nodes.

## 6. Base cases, construction and complexity

For a singleton v we have g(0)=infinity and g(1)=0, with its trivial path as witness. The empty graph was specified separately. The induction at every nontrivial composition node follows from §§4–5; no quotient of order one needs a separate case. A supplied tree has at most 2n−1 nodes, since each internal node has at least two nonempty children. At a node of order N, compute N+1 values.

At a strong node construct each E_p explicitly (at most 2N vertices) and a longest directed cycle by the polynomial procedure of §4.1. Count its real part vertices, then use formulas (4)–(5). Alternatively compute the m_i values by the much smaller integral circulation networks in §4.2. Acyclic nodes use one expanded minimum-cost-flow network of O(N) gate arcs and at most O(N²) transition arcs for each p. All capacities are O(N), the local costs lie between 0 and floor(N/2), and optional costs are differences of such integers. Therefore all graph/network encodings and arithmetic sizes are polynomial. Every construction is explicit, including the local witness expansion, dummy deletion, flow decomposition, and path splitting. Storing a witnessing factor for each finite table entry uses polynomial space (at most O(N) vertices and arcs per factor). A polynomial number of polynomial-sized subroutine calls proves the claimed polynomial-time algorithm, independent of any cycle threshold.

For quasi-transitive D, the standard decomposition [BJG] Theorem 2.7.5 says a nonstrong D is a composition of a transitive oriented quotient and its strong components, and a nontrivial strong D is a composition of a strong semicomplete quotient and proper quasi-transitive children (each singleton or nonstrong); their canonical decomposition is constructible in polynomial time, as used by Gutin (1994). This supplies the tree required by the theorem. In particular, given a quasi-transitive D, compute g_D(0); if finite, the algorithm returns an actual minimum cycle factor, otherwise it certifies that none exists. Testing g_D(0)≤k answers every fixed or input threshold k, and computing all g_D(p) gives the complete lower convex tradeoff. The method also gives the minimum number of paths compatible with an upper bound on the cycle count, and any nonnegative linear price objective for the two counts by scanning the table.

The proof does not use a max-cycle-factor algorithm or assume that exact feasible cycle counts form an interval. For instance all cycles might have unavoidable arithmetical size restrictions, so one cannot replace the upper bound j by an exact count without additional work. This is why the formulation distinguishes [BJG] Problem 13.6.7 from the fully resolved minimum-cycle-factor problem and fixed-threshold conjecture.

### 6.1 The exact-cycle-count version is already NP-hard by a 2017 antecedent

Stéphane Bessy, Marin Bougeret and Jocelyn Thiebaut, *Triangle packing in (sparse) tournaments: approximation and kernelization*, arXiv:1707.04220v1, https://arxiv.org/html/1707.04220, Theorem 6, proves NP-hardness of perfect vertex-disjoint directed-triangle packing even in its sparse tournament class (a feedback arc set which is a matching). This directly implies a negative answer to the algorithmic Problem 13.6.7 as stated in [BJG] (unless P=NP), already for tournaments. Indeed, for a tournament on N=3j vertices, the value eta_j=0 means exactly a spanning j-cycle factor. Each cycle has at least three vertices, and hence every cycle has exactly three vertices. Conversely a perfect triangle packing is such a factor. Thus deciding eta_j=0 (let alone computing the whole array with exact j) is NP-hard by that earlier theorem. The case N not a multiple of three is an immediate no for perfect triangle packing and can be sent to a fixed no-instance. More generally finiteness of eta_j means that there are j disjoint directed cycles, since the remaining vertices may be made singleton paths. The exact-cycle hardness is a credited direct consequence of the 2017 antecedent, not a new hardness construction. It underscores why the at-most-j formulation, which suffices for minimum cycle factors, is the tractable object.

### 6.2 Weighted omission penalties and mandatory vertices: nonspanning optimization

The same mechanism allows an arbitrary required vertex set together with nonnegative rational omission penalties, and a nonnegative rational uniform cycle cost. This extends the theorem beyond spanning factors. Earlier optimization of vertex-cheapest paths and cycles in quasi-transitive digraphs, including arbitrary real vertex costs and prescribed numbers of disjoint paths, is due to Bang-Jensen, Gutin and Yeo, *Finding a cheapest cycle in a quasi-transitive digraph with real-valued vertex costs*, Discrete Optimization 3 (2006), 86–94, DOI publisher https://www.sciencedirect.com/science/article/pii/S1572528605000721. The earlier Bang-Jensen–Gutin paper *Vertex heaviest paths and cycles in quasi-transitive digraphs*, Discrete Mathematics 163 (1997), 217–223, https://www.sciencedirect.com/science/article/pii/0012365X9500318Q, treats nonnegative vertex weights. Those results precede ours; the extension here concerns the joint path-count and cycle-penalty tradeoff, with explicit omission costs and required vertices. We do not claim a new solution of the single heaviest path or cycle problem.

Fix X⊆V(D), finite penalties w_v≥0 for each vertex, and c≥0. A partial factor is a collection F of disjoint directed paths and cycles covering X, possibly omitting other vertices. Its cost is

    weight(F) = sum_{v not covered by F} w_v + c·(#cycles of F).

For p=0,...,n, let f_D(p) be the minimum cost over partial factors with exactly p paths (infinity if infeasible). All parameters on a child are their restrictions from the whole instance, with the same cycle cost c.

**Weighted theorem.** Under the same supplied-tree hypothesis, all f_D(p) and witnesses can be computed in polynomial time, simultaneously; the finite domain is an interval ending at n and the finite sequence is nonincreasing and discrete convex. In particular the algorithm gives the minimum number of disjoint cycles covering a required set when p=0, omission penalties are zero, and c=1; it gives the minimum weighted combination of omitted vertices and cycle costs with any chosen exact or upper-bounded path count. Spanning factors are recovered with X=V(D). No hard upper bound on the cycle count in a simultaneously vertex-weight-optimized partial factor is inferred from this scalar-penalty theorem.

**Proof.** The monotonicity argument in §3 applies with one added operation: if some vertex is unused, include it as a singleton path, reducing omission cost by w_v≥0. Otherwise use path splitting or cycle breaking as before. All three operations increase the number of paths by one, keep the required vertices covered, and do not increase cost because c≥0. Every p<n partial factor permits at least one of these operations: if all vertices are covered and there are fewer than n paths, some path is nonsingleton or a cycle exists. In particular f_D(n)=0, the finite domain is a suffix of the integer interval, and exact versus at-most p again have identical optimal costs.

The singleton table has f(1)=0 and f(0)=w_v if v is not required, or infinity if required. The empty graph has f(0)=0.

At a strong semicomplete quotient node use exactly the same part-capacity functions m_i(p) of §4. They depend only on child orders and the quotient, not the penalties. For p≥1, the exact identity is

    f_D(p) = sum_i f_{D_i}(m_i(p)).                       (7)

Indeed, contracting maximal internal segments of p paths and nonlocal cycles of any partial factor and closing each contracted path with one dummy works without any spanning assumption. All required vertices are still covered in the corresponding local partial factors; an omitted vertex belongs to exactly one child, and every wholly internal cycle is counted in its child. Thus the sum of local omission costs and wholly internal cycle costs is at most the total cost, since any nonlocal cycle costs c≥0. Increase local path budgets to m_i(p) by monotonicity; this proves the lower bound. Conversely use local optimal partial factors with m_i(p) paths and C_p containing all dummy vertices, expand as before and delete the dummies. Every required vertex belongs either to a local cycle or a local path, so it remains covered, and no additional nonlocal cycles remain. The total omission cost is exactly the sum of local omissions. This proves (7), including infinity when a local term is infeasible.

At p=0, the exact recursion is instead

    f_D(0) = min{ sum_i f_{D_i}(0),
                  c + sum_i f_{D_i}(m_i(0)) }.           (8)

The first branch precisely describes partial factors with only wholly internal cycles (possibly the empty factor when no required vertices forbid this). For the other branch at least one nonlocal cycle is necessary, costing at least c, while its internal path budgets and those of any other nonlocal cycles are bounded above by m_i(0) via the contraction argument. This yields the second branch's lower bound. If that branch is finite, the simultaneous partwise maximum cycle C_0 exists since the quotient is strong and nontrivial. Expanding it using the local optimum path budgets yields exactly one nonlocal cycle, and the remaining local cycles and omissions give the cost claimed, respecting all requirements. Thus both finite branches attain their values. This formula genuinely accounts for the possible empty optimum: unlike the spanning case one must not automatically add one cycle when no path is allowed.

The termwise composition proof of convexity for p≥2 is identical to §4.5. If p=0 is feasible then both candidate values in (8), whether finite or infinite, are at least sum_i f_{D_i}(m_i(0)) by monotonicity and c≥0. Those local terms are finite because at least one branch of (8) is finite. Therefore the midpoint inequality (2) at p=1 gives

    2 f_D(1) ≤ sum_i f_{D_i}(m_i(0)) + sum_i f_{D_i}(m_i(2))
             ≤ f_D(0)+f_D(2).

At an acyclic quotient, the proof of §5 only needs that no cycle crosses children, that a global path visits a child at most once, and that each local covering requirement and omission cost is confined to that child. All remain true. Use the weighted local finite convex functions as gate costs; the same flow relaxation/proof gives the exact cost for all path budgets, integral witnesses and convexity. Any unused flow bypasses can be converted to real paths by the augmented monotonicity operations above, not by introducing fake vertices.

The complexity remains polynomial. Clearing denominators of all rational input costs uses a product of denominators whose bit length is at most the sum of their lengths. After scaling, every finite partial-factor cost is a nonnegative integer at most sum_v w_v+c·floor(n/2); each optional gate cost is a difference of such integers. Thus the required bit lengths are polynomial in the original rational encodings. The cycle/circulation budget computations depend only on the graph. The number of table entries and min-cost networks is unchanged from §6, and all witnesses are recovered by the stated operations. This proves the weighted theorem.

## 7. Verification scope

The main recurrence is new only in conjunction with the explicitly proved integer concavity and convex-cost gate recursion. The longstanding partwise longest-cycle theorem, network-flow integrality, canonical decomposition, and Bang-Jensen–Nielsen/Sun p=0 reduction are credited. No priority is asserted for those antecedents, for Hamiltonian path/cycle recognition alone, or for the existing vertex-cheapest path/cycle algorithms; the weighted theorem uses their compositional setting for a different scalar cycle-penalty objective. This manuscript claims a complete constructive polynomial solution to the minimum cycle factor and at-most-cycle tradeoff problems on the stated class, not to prescribed endpoint, exact cycle-count, or arbitrary semicomplete multipartite problems. A portable exact finite diagnostic, MinimumCycleFactor-ExactSmallCompositionConvexityAndRecurrenceDiagnostic-20270102.js, independently enumerates all path and cycle vertex sets and the spanning factor partition DP in random nested small compositions, compares the strong-node part counts and saturation against exhaustive cycle subgraphs, and checks acyclic-node optimization by independently enumerated local path counts and bipartite matching on the cloned DAG. It passed 200 generated root instances, 1,179 total recursion nodes (193 strong and 218 acyclic internal nodes), 589 finite convex-triple tests, and 753 part-concavity tests. An independent weighted partial-factor enumeration additionally passed 240 generated root instances and 1,504 recursion nodes (286 strong, 265 acyclic internal), including 873 finite convex triples, 54 strict p=0 all-internal wins and 231 strict external-branch wins. This is corroboration, not a substitute for the general proof. No external peer review or Lean verification is claimed.

## Final independent review and source gate (2027-01-02)
Root and prior independently reconstructed the entire weighted proof (including the integral circulation, concavity, both p=0 branches, and inductive min-cost flow). Discovery independently reconstructed the full spanning core. The exact finite diagnostic passed its independent brute-force comparison. The final broad current registry title search at 10:59 UTC covered WRS 14,045 and AIRR 5,373 entries; no matching finite directed minimum-cycle-factor result was located. Direct current-source searches located the classical Bang-Jensen–Nielsen problem, Sun's credited exact strongly connected p=0 recurrence, and distinct recent Hamiltonicity and endpoint-optimization results. The repository own-tree gate at cf9b71c4 was also clear. This is a scoped discovery claim, not a priority guarantee or external peer review. Final freeze authorized by root.
