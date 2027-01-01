# Exact weighted terminal cycles, bilevel paths, disjoint Steiner trees, and convex congestion from minimum-sum linkages

January 1, 2027. Source-driven conditional algorithmic transfer. This note assumes the reported Theorem 1 of Zhao–Xiao (December 13, 2026); it does not independently certify that theorem's deep proof.

## Abstract

Assuming the recent reported deterministic uniform-XP algorithm for minimum-sum disjoint paths in undirected graphs with binary rational nonnegative lengths, we establish exact deterministic uniform-XP algorithms for minimum-weight subdivisions of fixed patterns with prescribed branch vertices, shortest simple cycles through bounded terminal sets, optimistic strong undirected bilevel shortest path with bounded leader edge set, shortest vertex- or edge-disjoint Steiner trees with bounded total terminal count, and individually shortest paths minimizing separable convex vertex congestion. The shortest-cycle and strong-bilevel conclusions answer the explicit arbitrary-weight and derandomization questions of Henke–Wulf (2025) conditional on the reported linkage theorem. The shortest vertex-disjoint Steiner tree result addresses a specific algorithmic obstacle discussed by Buchheim–Henke–Hommelsheim (2022), without implying that their general bilevel spanning tree problem is tractable. The congestion theorem also conditionally answers Choudhary–Kumar–Saggi (ITCS 2026) Problem 6.4 in its pairwise intersection-sum interpretation. All reductions preserve exact optimum witnesses and polynomial bit complexity.

## 1. Imported theorem, statements, and status

[ZX], actual Theorem 1 (§1), states that minimum-sum vertex-disjoint paths with 2k distinct endpoints, or minimum-sum edge-disjoint paths with possibly repeating terminal sites, in undirected graphs with rational nonnegative edge lengths, can be solved deterministically in time

  n^{2^{2^{poly(k)}}} L^{O(1)},

where L is total input bit length. The output is an optimal collection of simple paths or a report of infeasibility. The edge version allows parallel edges as distinct resources. We use this reported result as an assumption throughout. We call its two algorithms the V-linkage and E-linkage oracles. Zero pairs require no oracle; equal-endpoint requests in the edge version can be removed and assigned empty paths. Theorem 2 of [ZX] also reports W[1]-hardness parameterized by the number of pairs, even for unit edge lengths.

All host graphs below are finite simple undirected graphs unless otherwise specified. Each edge has a binary-encoded nonnegative rational length. Paths and cycles are simple; cycles have at least three vertices. Pattern graphs may be disconnected and include isolated vertices. A subdivision of a simple graph H means an injective map of its vertices (branch images), and a simple path for every edge of H connecting the corresponding branch images, with all interiors disjoint from each other and from every branch image.

For the algorithmic complexity estimates, p is the relevant cardinality parameter, and the bound is n^{2^{2^{poly(p)}}} L^{O(1)} after harmless treatment of n≤1. Parameter-dependent topology enumeration and factorial factors can be absorbed into the doubly exponential exponent for n≥2. The results are uniform XP, not FPT.

## 2. Port splitting: arbitrary fixed-pattern subdivisions

**Theorem 1.** Given a pattern H and an injective prescribed mapping of any subset of its vertices to G, minimum-total-edge-length subdivision of H extending the mapping, or infeasibility, reduces to V-linkage with |E(H)| pairs and at most n^{|V(H)|} branch-image assignments. In particular the problem is in deterministic uniform XP parameterized by |V(H)|+|E(H)|.

*Proof.* Enumerate injective maps iota:V(H)→V(G) extending the prescription. If there are none, report infeasibility. For each map, put B=iota(V(H)), including images of isolated pattern vertices. Remove B from G, retaining all edges between ordinary vertices.

For each incidence (v,e) in H introduce a new vertex b(v,e), called a port. For each pattern edge e=vw request a path between b(v,e) and b(w,e). Add edges as follows.
- For every original edge iota(v)u where u∉B, connect b(v,e) to u for each incidence (v,e), at the original edge length.
- For e=vw∈E(H), if iota(v)iota(w) is an original host edge, add the edge between b(v,e) and b(w,e) at its original length.

The terminals are all distinct. The transformed graph has n−|V(H)|+2|E(H)| vertices. Apply the V-linkage oracle. Each returned path has no other port in its interior, since every port is the endpoint of a required path and the paths are pairwise vertex-disjoint. It thus either consists of the prescribed direct port edge or uses only ordinary vertices between its endpoints. Restore these endpoints to the corresponding branch images. Each path is simple, its internal vertices avoid B, and distinct paths have disjoint interiors. No original edge can occur in two paths: an edge with an ordinary endpoint shared by two paths would give a shared interior vertex, and an edge between branch images can occur only for their one pattern edge because H is simple. The paths form a subdivision, with exactly the oracle cost.

Conversely, for any subdivision using the given map, split its branch endpoints into the indicated distinct ports. Its direct branch-to-branch paths and its paths with ordinary interiors are exactly permitted edges and vertex-disjoint paths of the transformed graph. Their cost is unchanged. Hence the minimum over all map assignments is the desired optimum, and feasibility is equivalent. If H has no edges, every valid map has cost zero and no oracle is needed.

All transformations copy original rational lengths, use polynomially many records for each assignment, and require exact rational comparisons of sums of at most polynomially many weights. Numerators and denominators of such sums have total bit length polynomial in the input. This proves the time bound and reconstruction. □

The map may be fixed fully or partially; no assumption of inducedness is made. The same argument with nonnegative vertex weights counts each used vertex once by adding half its weight to each incident edge of the transformed path if it is ordinary, and charging the fixed branch image weights separately once per assignment. Every ordinary used vertex is internal to one path and so is charged exactly twice by half.

## 3. Terminal cycles, terminal paths, and required edges

**Theorem 2.** A shortest simple cycle containing all members of a prescribed vertex set K is computable, or declared infeasible, in deterministic time n^{2^{2^{poly(|K|+1)}}} L^{O(1)}. This also holds for a bounded set of prescribed vertices and/or edges. A shortest simple s–t path containing a bounded set of prescribed waypoint vertices and/or required edges has the same type of bound.

*Proof.* First take |K|=k≥3. Enumerate all cyclic orders of the k distinct terminals (at most k!). For each order apply Theorem 1 to the abstract cycle C_k with its vertices mapped to the respective terminals, all branch images fixed. A simple host cycle through K is partitioned by visits to K into exactly these k paths in one such order; conversely the subdivision of C_k is a simple host cycle. Weights agree. If k<3, enumerate 3−k extra distinct vertices outside K and use the preceding algorithm. Every feasible simple cycle contains enough other vertices, and every cycle found includes K. If the host has fewer than three vertices the answer is infeasible.

For required edges, subdivide each such edge by a fresh degree-two vertex, charging its original length to one half and zero to the other. Require the fresh vertex, in addition to any required original vertices. A simple cycle containing that vertex uses both incident halves, so suppressing it yields a simple original cycle containing the edge. Conversely subdivision lifts every original feasible cycle exactly. A simple cycle in the subdivision of a simple graph cannot collapse to a cycle of length one or two, because subdividing edges preserves the underlying circuits and the original graph has neither loops nor parallel edges. All costs agree.

For the s–t path version assume s≠t, discard duplicate waypoint requirements, and remove s and t from the waypoint list because they are automatically visited. Enumerate linear orders of the remaining waypoint vertices, applying Theorem 1 to the corresponding path pattern, with s and t fixed as extremes. The same argument applies; an abstract single edge handles the case of no waypoints. New vertices for required edges are distinct from both endpoints and therefore both halves of each required edge are used. □

The exact [HW] question is about arbitrary nonnegative lengths and a deterministic polynomial-time algorithm even for bounded integer lengths, for a constant k. They record the known deterministic k=1,2 algorithms and the randomized bounded-integer algorithm of Björklund–Husfeldt–Taslaman [BHT]. Their Theorem 18 establishes the equivalence with strong undirected bilevel shortest path, including deterministic reductions with a parameter change. Theorem 2 above supplies the missing deterministic arbitrary binary-rational-weight algorithm under [ZX], not a new claim about the older known special cases.

## 4. Optimistic strong bilevel shortest path

**Theorem 3.** Under [ZX], the strong undirected bilevel shortest path problem of [HW], with nonnegative binary rational leader and follower costs and k leader-controlled edges, is in deterministic uniform XP parameterized by k. In fact the algorithm only needs one optimal-terminal-cycle call per candidate leader subset X, with at most |X|+1 mandatory terminals before padding.

Recall the model: E is partitioned into leader-controlled E^l and follower-controlled E^f; s≠t are given. The leader selects X⊆E^l. The follower must select Y⊆E^f such that X∪Y is the edge set of a simple s–t path, minimizing d(Y). Among follower-cost minimizers the optimistic follower minimizes the leader cost c(X∪Y). The leader then minimizes this value over feasible X.

*Proof.* Scale all rational c and d separately to integers C_e and D_e by multiplying each cost function by the product of its positive input denominators. Their binary lengths remain polynomial in total input length; these positive scaling factors preserve all preferences and ties. Put B=1+Σ_{e∈E} C_e. For a fixed X, delete E^l\X, and use lengths

  w_e = B D_e + C_e  on E^f,
  w_e = C_e          on X.

Every simple s–t completion has weight B Σ_{e∈Y}D_e+Σ_{e∈X∪Y}C_e. The second sum lies between 0 and B−1, so minimization is exactly lexicographic minimization of the scaled follower cost and then the scaled leader cost. This argument works for arbitrary binary rational input, including zeros, and does not assume a positive lower bound on nonzero differences of unscaled cost sums.

Subdivide the edges of X by distinct degree-two vertices, keeping their total weights unchanged. Introduce a fresh degree-two dummy vertex with zero-length edges to s,t. Find a shortest cycle mandatorily visiting the dummy and every subdivision vertex for X, using Theorem 2. A cycle through the dummy traverses both its edges; removing it leaves a simple s–t path. Suppressing the fresh vertices yields a completion using every X edge and none of the other leader edges. Conversely each feasible completion has a unique corresponding cycle. Thus the shortest such cycle produces a follower optimum with the correct optimistic tie-breaking, or certifies infeasibility for X. Its decoded path gives the original leader objective directly, without any modular decoding or double counting c(X).

Enumerate the 2^k leader subsets, skip infeasible ones, and select a decoded path with minimum original leader cost. This gives both an optimal leader choice and its optimal optimistic follower response, or certifies infeasibility. □

One can also allow the leader to control arbitrarily many edges but choose at most k of them; enumerating all subsets of size ≤k still gives an XP algorithm in k. The strong-path completion condition, which uses every selected leader edge, is essential to this reduction. The result concerns the optimistic model only. The core cycle reduction and its converse equivalence are expressly credited to [HW, Theorem 18]. The new source-driven transfer uses the reported [ZX] oracle; the direct witness-returning implementation also gives an exact rational lexicographic scaling.

## 5. Disjoint Steiner trees

**Theorem 4.** Given pairwise disjoint nonempty terminal sets S_1,...,S_g and total terminal count r=Σ_i|S_i|, shortest vertex-disjoint Steiner trees T_i spanning their respective S_i, or infeasibility, are computable in deterministic uniform XP parameterized by r.

*Proof.* Without loss of optimality every nonterminal leaf is deleted, iteratively. This preserves spanning and disjointness and cannot increase nonnegative cost. If a terminal set is a singleton its tree can therefore be chosen as that vertex alone. For t=|S_i|≥2, the pruned tree has at most t leaves and every nonterminal remaining vertex has degree two or at least three. The identity Σ_{v:deg(v)≥3}(deg(v)−2)=number of leaves−2 bounds the number of nonterminal degree-at-least-three vertices by t−2.

Keep every terminal, even when it is not a leaf, as well as the nonterminal degree-at-least-three vertices; suppress all other vertices. This creates a simple abstract tree with at most 2t−2 vertices. Its edges represent paths whose interiors are mutually disjoint, avoid every retained vertex, and avoid the other Steiner trees. For singleton terminal groups keep an isolated labeled pattern vertex. Consequently the pruned forest is a subdivision of a pattern forest with at most 2r vertices, whose labeled terminal images are fixed.

Enumerate all such finite abstract forests by group: for a group of t≥2 terminals, enumerate trees on t+b vertices with the t labeled terminal vertices, b=0,...,t−2, requiring each of the b extra vertices to have degree at least three. (For a singleton only the isolated vertex is used.) This finite enumeration depends only on r, for instance at most 2^{O(r²)} candidate adjacency matrices. Apply Theorem 1 to the disjoint union of every selected tuple of patterns with the original terminal images fixed. A feasible subdivision gives disjoint trees spanning exactly the specified terminal requirements; every pruned feasible collection is represented among these candidates. Since pruning cannot increase cost, the minimum over candidates equals the unrestricted optimum. The total pattern vertex and edge counts are O(r), meeting the claimed time bound. □

The problem SVDST is exactly the optimization problem defined in [BHH, §4, preceding Theorem 22]. Its total terminal parameter K is just r here. Our conclusion removes the disjoint-Steiner-tree optimization obstacle for that fixed parameter, conditional on [ZX]. It does not settle fixed-follower-edge bilevel minimum spanning tree: [BHH, Theorem 22] reduces SVDST *to* that problem, not the reverse. The prescribed spanning-component completion in their general problem adds costs depending on the selected cores; minimizing the core length alone does not solve that extension.

**Theorem 5.** The analogous problem for edge-disjoint Steiner trees is in deterministic uniform XP parameterized by total terminal count r, even when terminal sites repeat across different groups.

*Proof.* Prune each tree and suppress its nonterminal degree-two vertices as above. Enumerate the same tuple of abstract trees and branch-image assignments, injective *within* each tree, respecting terminal labels. Across trees, images are allowed to coincide. For every abstract tree edge request an E-linkage path between its mapped endpoints. Its number of requests is O(r). The path segments of any actual pruned edge-disjoint collection are a feasible E-linkage at the same total cost, so the minimum candidate oracle cost is at most the true optimum (if one exists).

In the converse direction, for each group take the union of paths belonging to its abstract tree (plus the singleton terminal for a trivial group). This union is connected and spans that group's terminals, because the abstract tree is connected. It may have cycles or additional vertex intersections inside that group; delete edges to obtain a spanning tree of the union and prune unnecessary leaves. Nonnegative costs ensure that these deletions do not increase cost. Different groups still share no edge because the E-linkage requests were pairwise edge-disjoint. Thus every feasible candidate yields a feasible original collection of cost at most its oracle cost. The two inequalities imply equality of the best candidate value with the true optimum, and yield an optimal witness. □

On two-terminal sets these two Steiner problems respectively include minimum-sum vertex- and edge-disjoint paths; the reported [ZX, Theorem 2] W[1]-hardness therefore transfers to the respective total-terminal parameters. This is not an FPT claim. For one terminal group the familiar Steiner tree FPT algorithms of course predate this result.

## 6. Minimum-overlap shortest paths and convex vertex congestion

**Theorem 6 (conditional on [ZX, Theorem 1]).** Given an undirected simple graph with nonnegative rational lengths and k arbitrary terminal pairs (sites may repeat), find individually shortest simple paths P_i minimizing

   Σ_{v∈V} f_v(m_v),  where m_v=#{i:v∈V(P_i)},

where each f_v:{0,...,k}→Q is nondecreasing and discretely convex, f_v(0)=0, with binary encoded values. An optimal witness or infeasibility is found in deterministic uniform XP in k. In particular f_v(j)=j(j−1)/2 gives the exact total pairwise intersection count Σ_{i<j}|V(P_i)∩V(P_j)|, answering the undirected question [CKS, Open Problem 6.4] for this natural pairwise-sum interpretation of Min-k-DSP. The theorem does not assert tractability for the different nonconvex objective counting vertices visited by at least two paths only once.

*Proof.* If any prescribed pair is disconnected, the instance is infeasible. Otherwise scale the original lengths to nonnegative integers L_e. Similarly scale all f_v values by a common positive integer so that the increments a_{v,j}=f_v(j)−f_v(j−1) are nonnegative integers, nondecreasing in j. Let B=1+Σ_v f_v(k) in the scaled units. These scales and B have polynomial bit length (products of input denominators suffice).

Replace each original vertex v with k independent clones v_1,...,v_k. For each original edge uv, add all k² edges u_h v_j, with length

  2 B L_{uv} + a_{u,h} + a_{v,j}.

For every incidence of a prescribed source or target, introduce one private terminal vertex, all 2k distinct even when original sites coincide. Attach each such terminal vertex to every clone of its corresponding original site v, the edge to v_j having length a_{v,j}. No other edges are added. Apply the V-linkage oracle to the k private terminal pairs.

Each feasible collection has only the prescribed private terminals at its path endpoints, not in its interiors, since all terminals must belong to their own paths. After deleting those endpoints it projects to k walks in G, each with its indicated endpoints, and it uses each clone at most once globally. The transformed total length is exactly

  2 B Σ_i L(W_i) + 2 Σ_{used clones v_j} a_{v,j}.

Indeed each used clone is internal to one private-terminal path and so is charged its increment on both incident edges, including a private-terminal edge when appropriate. A path between two private terminals at the same original site can use a single clone and then represents a length-zero walk.

For an arbitrary collection of simple original paths, assign each visit to v a different clone among v_1,...,v_{m_v}; these assignments are independent across vertices because all relevant clone edges exist. The resulting lifted private-terminal paths are vertex-disjoint; the total secondary sum is exactly Σ_v f_v(m_v). In particular a lift of any individually shortest collection exists, with original length sum D=Σ_i dist_L(s_i,t_i).

Conversely, the projected walks of any oracle answer have length sum at least D. Its used-clone increment sum is at most the sum of all increments over all clones =Σ_v f_v(k)=B−1. Hence an optimal oracle answer must have primary sum exactly D: any larger integer primary sum gives transformed length at least 2B(D+1), whereas some shortest-path lift costs at most 2BD+2(B−1). Each walk therefore has length exactly its own shortest distance. Erase cycles if necessary, including zero-length cycles; each resulting simple path remains shortest, and the resulting vertex load m_v is at most the number q_v of used clones projecting to v. Since all q_v clones are distinct and the increments are sorted, their total charge divided by two is at least the sum of the q_v smallest increments, namely f_v(q_v), which in turn is at least f_v(m_v).

Thus the decoded congestion is no larger than the oracle's secondary sum. Minimizing over lifts of all shortest-path collections gives the reverse inequality: the oracle secondary sum is at most the true optimum. Both are therefore equal, and the decoded shortest paths are optimal. Nonnegative lengths suffice; strictly positive lengths imply simple projections automatically. If walks have no edges, the private-terminal construction still charges the unique site correctly.

The transformed graph has kn+2k vertices and O(k²m+k²) edges (the latter term for private terminal attachments), binary lengths of polynomial bit size, and k requested pairs. Thus the [ZX] running time is uniform XP in k. If k=0 output the empty collection. □

This is an exact convex-congestion reduction, not a first theorem on disjoint shortest path decision or an improvement to the known linear-time k=2 result. The recent [ZX] algorithm is essential because our clone graph requires a minimum-sum linkage rather than simple linkage feasibility: the modified private-terminal shortest distances alone do not encode the convex occupancy sum. The theorem is conditional on the reported [ZX] result; no directed-graph extension is asserted.

## 7. Scope and verification

All graph transformations are explicit; no min-cost-flow assumption, negative costs, disjointness shortcut, non-simple path convention, or arithmetic precision oracle is hidden. The only non-elementary algorithmic input is the recent reported [ZX] theorem, whose correctness is assumed, not proved here. The consequences are therefore conditional transfers. The theorem of [HW] is the prior equivalence mechanism, while [BHH] supplies the exact SVDST context; no claim is made to first solve the underlying disjoint paths theorem. The fixed-terminal cycle and strong bilevel source questions are answered as stated for finite binary rational inputs under that premise. General real numbers without a finite representation are outside the bit-complexity model. General directed graphs, pessimistic follower tie-breaking, and exact bilevel minimum spanning tree are not claimed.

## References

[ZX] Jingyang Zhao and Mingyu Xiao, *Algorithms for Minimum-Sum Disjoint Paths in Undirected Graphs*, arXiv:2612.20867v1, December 13, 2026, Theorems 1 and 2. Actual full HTML directly inspected: https://arxiv.org/html/2612.20867v1 . Theorem 1 states nonnegative rational lengths, distinct terminals for vertex version and possibly repeated sites for edge version, exact optimum reconstruction, and uniform XP.

[HW] Dorothee Henke and Lasse Wulf, *On the Complexity of the Bilevel Shortest Path Problem*, Networks (2025), DOI 10.1002/net.70002, arXiv:2412.21134, §5.1, Theorem 18, and §7. Full actual text: https://arxiv.org/html/2412.21134 . Theorem 18 gives both reductions, with fixed k and bounded weights preserved; its concluding section asks for deterministic and arbitrary-weight algorithms.

[BHH] Christoph Buchheim, Dorothee Henke, Felix Hommelsheim, *On the complexity of the bilevel minimum spanning tree problem*, Networks 80(3), 338–355 (2022), DOI 10.1002/net.22111, arXiv:2012.12770, §4, SVDST definition and Theorem 22. Full actual text: https://arxiv.org/html/2012.12770 .

[BHT] Andreas Björklund, Thore Husfeldt, Nina Taslaman, *Shortest cycle through specified elements*, SODA 2012, 1747–1753, DOI 10.1137/1.9781611973099.139. Prior randomized bounded-integer-weight and special-case context, as cited in [HW].

[CKS] Keerti Choudhary, Amit Kumar, Lakshay Saggi, *Efficient Algorithms for the Disjoint Shortest Paths Problem and Its Extensions*, ITCS 2026, LIPIcs 362:39, DOI 10.4230/LIPIcs.ITCS.2026.39. Actual publication https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.39/LIPIcs.ITCS.2026.39.html . Section 1 defines Min-2-DSP as minimizing |V(P1)∩V(P2)| over individually shortest paths; §1.2 discusses the total pairwise vertex intersection objective for k paths, and Open Problem 6.4 asks for polynomial time for each constant k≥3 in undirected graphs.

## Internal verification receipt

Base mathematical core (19,481 bytes) independently cold-reconstructed HARD by root, prior and discovery reviewers. The additional Min-k-DSP theorem (5,661-byte independent delta) was independently reconstructed HARD by prior and discovery reviewers. Direct actual [ZX], [HW], [BHH] and [CKS] primary sources checked; conditional [ZX] theorem status retained. Base raw gate WRS 14,045 / AIRR 5,293 and fresh own main f80560a75408e875cc14ebb22a74105dba0bfccd yielded no exact transfer overlap. Current focused searches found the primary and adjacent directed DSP decision results, not this conditional convex-congestion result. Root also independently cold HARD on the 5,661-byte Min-k-DSP delta (lex scaling, clone charging, repeated sites, cycle erasure and two optimum inequalities). Prior reviewer confirms live raw WRS 14,045/AIRR 5,293 clear for Min-k-DSP/disjoint-shortest-path aliases; focused current search returned only the actual CKS question, ZX theorem, and prior same-terminal pairwise objective of Funayama et al., which CKS credits. No exact all-pairs convex-congestion transfer found. Final scope GREEN.
