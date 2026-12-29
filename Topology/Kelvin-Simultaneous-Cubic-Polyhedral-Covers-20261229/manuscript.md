---
title: "Simultaneous polyhedralization of cubic cycle double covers"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "Given a connected simple cubic graph and s prescribed cycle double covers, we construct one connected elementary-abelian 2 graph cover in which every supplied cycle double cover becomes polyhedral, with an actual simplicial surface as dual. The number of sheets is at most a quadratic polynomial in the graph order times s. A universal full mod-2 homology cover simultaneously handles every cycle double cover. We give a deterministic construction, exact intersection proof, and explicit cube certificates. This is a covering transformation, not a claim of the first construction of different manifolds with equal dual graphs."
---

# Context and attribution

Ceballos and Doolittle [1], Question 7.5, ask whether two simplicial complexes with the same facet-ridge graph can realize different closed manifolds. In substance the answer is already supplied by earlier polyhedral embeddings of cubic graphs in different genera [2,3]. In a cubic polyhedral embedding the dual is a genuine simplicial surface. These works include examples smaller than the cube-derived witnesses here. The question comparing a sphere to a nonsphere (Question 7.6) is not answered by this construction.

Classical voltage graph and face-lifting machinery is due to earlier work including Gross and Tucker [4]. Mohar [5] examines complexity of polyhedral embedding existence. The contribution here is simultaneous construction for arbitrary prescribed cycle double covers, with an explicit polynomial sheet bound. Targeted searches on 29 December 2026 for simultaneous polyhedral lifts, homology coverings, and voltage avoidance did not identify the identical theorem; priority remains provisional.

# Theorem

Let G be a finite connected simple cubic graph on n vertices and m=3n/2 edges. Suppose G has a prescribed finite collection of s≥1 cycle double covers C_1,…,C_s, each a multiset of simple cycles covering every edge exactly twice. Equivalently these can be the facial cycles of s strong (closed 2-cell, facial boundary simple) embeddings, orientable or not. There exists a single connected finite elementary-abelian 2 graph cover of G such that the cycles in each C_i lift to simple doubled cycles forming a polyhedral embedding separately, and its dual is an actual simplicial closed connected surface. One can choose a cover with q sheets, q a power of two, and

$$
q\le 2M,\quad M\le s(n+m+4\binom{m}{2}).
$$

Here M is the number of distinct nonzero forbidden vectors defined below. It is positive. Thus the bound is polynomial in n and s. The full mod-2 homology cover, with q=2^(m−n+1), works for every cycle double cover of G simultaneously, independent of s. In each lift the dual has


$$
f_0=q|C_i|/2,\quad f_1=qm,\quad f_2=qn.
$$

Its Euler characteristic is q(n−m)+q|C_i|/2.
Different base Euler characteristics remain different. For oriented cycle double covers, orientability is preserved (the resulting surface lift is generally branched at original face centers, not an ordinary unbranched cover of surfaces; the graph covering itself is unbranched).

# Proof: cycle double covers and local corner property

At cubic vertex with incident edges a,b,c, each simple cycle through it uses exactly two of the edges. Let x_ab,x_bc,x_ca count these corners across the cover. Each edge occurs twice, so x_ab+x_ca=x_ab+x_bc=x_bc+x_ca=2. Unique solution x_ab=x_bc=x_ca=1. Hence three distinct cycle occurrences at each vertex, one per unordered pair of its incident edges. Two distinct cycles cannot share two consecutive edges, since that corner would occur twice. If two cycles meet at a vertex they use two edges each among three, so share exactly one edge there. Their common edges consequently form a matching, and their common vertices exactly endpoints of those common edges. Distinct cycle occurrences cannot have same edge set (would share corners). Every cycle has at least3 edges and sum cycle lengths=2m, so |C_i|≤2m/3=n.
For two cycles F,G sharing at least two distinct edges e,f, the two arcs along F between fixed chosen endpoints u_e,u_f each contain at least one edge exclusive to F (common edges are a matching, and e,f have disjoint endpoints). Consequently on edges exclusive to F, either arc's incidence vector has both a 1 and a 0. This is the separation fact used below.

# Proof: graph cover and forbidden vectors

Let Z=F2 cycle space (edge-incidence vectors of even-degree subgraphs). Choose spanning tree T. Restricting a cycle-space vector to non-tree edges is isomorphism Z→F2^(m−n+1): kernel zero because a nonempty forest cannot have all degrees even, equal dimension by fundamental cycles. Assign zero voltage on tree edges and an independent basis vector on each non-tree edge. Compose with any linear map π:Z→F2^k (using this coordinate isomorphism). As voltages have characteristic2, orientation of each edge irrelevant. Use image group A=im π, cardinality q. Cover vertices (v,a), edges (u,a)~(v,a+voltage(uv)). It is simple cubic and locally bijective because original simple cubic. It is connected: tree paths connect every vertex at fixed a; fundamental cycles add non-tree voltages which generate A. A closed walk changes voltage by π of its mod2 edge incidence vector.

For each cycle double cover, collect the following nonzero vectors of Z:

1. Every cycle F itself (nonzero).

2. For each pair F,G sharing at least one edge, F+G (nonzero because distinct cycles have distinct edge sets).

3. For each pair of shared distinct edges e,f of F,G, choose fixed endpoint u_e of e and u_f of f; choose either arc P of F from u_e to u_f and either arc Q of G between same endpoints. Set W=P+Q edge incidence mod2, an element of Z. Include W, W+F, W+G, W+F+G. None zero: on exclusive F edges, P has at least one 1 and one 0, Q and G vanish, and adding F complements all bits, still nonzero. Choice of arc merely shifts W by F or G, so four-vector set invariant.

Take M distinct forbidden vectors across prescribed covers. For each cover, item1 ≤|C_i|, item2≤m because each edge belongs exactly one unordered pair of faces, item3≤4 binom(m,2) since each unordered pair of shared edges belongs to exactly one such face pair. Thus stated bound. Identity π preserves all. For small map choose k=floor(log2 M)+1; random linear map Z→F2^k kills each nonzero vector with probability2^{-k}, union bound M·2^{-k}<1 proves existence. Also deterministic polynomial-time in explicit constraints: repeatedly choose a linear functional that kills (retains as zero) at most half currently unseparated forbidden vectors, possible by averaging over uniformly random linear functional. Conditional-expectation bit fixing finds one without enumerating all functionals: for each surviving vector, if an unfixed coordinate of form lies in its support, probability of eval zero remains1/2, otherwise known0/1; choose next bit minimizing sum of those probabilities. Repeat until none survive; at most k forms. Their output map rank≤k, restrict to image as above; q≤2^k≤2M. This is computationally polynomial in explicit cycle list sizes, despite potential number of all strong embeddings exponential. If seeking simultaneously all cycle double covers, identity map works without listing.

# Proof: lifted cycles and intersections

Each base cycle F has π(F) nonzero of order two. Starting at fixed base vertex on F, lift two circuits to return to same sheet. Intermediate visits to each base vertex occur in distinct sheets separated by π(F), so lifted cycle simple, length twice base length. It partitions preimages of F into q/2 such cycles. Distinct lifts of same base F disjoint on vertices because each base vertex occurs once per circuit and start-sheet cosets mod subgroup <π(F)> define disjoint lifted cycles.

Consider lifted cycles F',G' of distinct base cycles. If they share an edge over e, then the base edge lies in both and π(F),π(G) are distinct nonzero (F+G forbidden); over F2 these span distinct lines. If F',G' share two edges over same base e, comparing sheets above fixed endpoint of e gives a nonzero vector simultaneously in <π(F)> and <π(G)> (each lifted face visits that base vertex twice), impossible. If they share edges over two distinct base e,f, compare the lifted paths within F' and G' between their common lifted endpoints over u_e,u_f. Such paths project to either chosen base arc or its complement, possibly with one full extra circuit if needed to reach desired sheet. Therefore closed path voltage difference is π(W+αF+βG) for α,β∈F2. Shared endpoints imply zero, forbidden by item3. Hence at most one shared edge per pair lifted faces. At cubic lifted vertex local three corner cycles are distinct and each two share an incident edge; lift preserves base corner property. Thus any two lifted cycles sharing a vertex share an edge, so their intersection is empty or exactly one edge with its endpoints. Every lifted edge belongs to precisely two lifted cycles because base double cover and deterministic lift. This is polyhedral face intersection property.

# Proof: actual simplicial dual and Euler counts

Assign a primal vertex to every lifted facial cycle; for each vertex v of lifted cubic graph, define a triangle consisting of IDs of three distinct face cycles through v. Any pair of face IDs sharing a primal edge corresponds to the unique lifted edge they share. Thus each primal edge belongs to exactly two triangles (those at endpoints). Distinct triangles cannot be identical: if both have same triple, all three face-pairs would share the same two lifted vertices, requiring three separate lifted graph edges on same endpoint pair (distinct local corners/face-pairs), contrary simple graph. Two distinct triangles share exactly two vertices iff their lifted graph vertices are adjacent, because shared face pair uniquely determines shared dual edge. Thus facet-ridge graph exactly common cover graph. Around a primal vertex F', neighboring face IDs along boundary cycle are all distinct because F' and any other face share at most one edge. Consecutive neighbor IDs form its link cycle, simple length at least six; link connected closed circle. Hence complex is actual abstract simplicial closed 2-manifold, no multicomplex or face-identification ambiguity. Connectedness follows connected dual graph. Counts f0=q|C|/2, f1=qm, f2=qn.
If input is oriented cycle double cover (each base edge traversed once in each direction), orient each lifted cycle by base orientation; every lifted edge is traversed once each direction. This is an orientable rotation system: at each cubic vertex the oriented face turns encode a cyclic order of the three edge-ends, because each incoming dart and outgoing dart used once and local corner pairs distinct. Lifted face capping in that rotation yields orientable surface, dual same triangulation. In nonorientable case no orientability claim. Different |C_i| produce Euler difference q/2 times base face-count difference, so distinct closed manifolds without boundary.

# Explicit independent cube witness and exact validation

Cube graph vertices 0,…,7 edges u↔u XOR 1,2,4. Two oriented cycle double covers:
F_sq=[[0,1,3,2],[0,4,5,1],[0,2,6,4],[1,5,7,3],[2,3,7,6],[4,6,7,5]].
F_hex=[[0,1,3,7,6,4],[0,2,6,7,5,1],[0,4,5,7,3,2],[1,5,4,6,2,3]].
Each directed edge exactly once in each cover, cycles simple. All shared edges of hex faces disjoint (each pair shares two). Spanning tree [[0,1],[0,2],[0,4],[1,3],[1,5],[2,6],[3,7]], ordered non-tree edges [[2,3],[4,5],[4,6],[5,7],[6,7]], voltages [1,2,4,8,16] as XOR bits. The cover has 32 sheets. Face cycles lift by doubling; assign face IDs to each covered vertex; triangle IDs of three containing cycles. Result square surface f=(96,384,256), χ−32, orientable genus17; hex surface f=(64,384,256), χ−64, genus33. The exact checker verifies every lifted cycle, graph edge incidence, absence of duplicate primal edges/triangles, all 32,640 facet pairs have adjacency iff lifted graph adjacency, all vertex links simple cycles. This independently illustrates the already-known affirmative answer to Question 7.5. 


The same checker with 16 sheets and ordered non-tree voltages [6,1,2,4,8] yields orientable genera 9 and 17, with f-vector (48,192,128) and (32,192,128). Both are explicit witnesses to the already-known distinct-genus phenomenon, not size records.

# Verification and limitations

Two independent referees reconstructed the local corner equations, nonzero forbidden vectors, conditional-expectation construction, edge-intersection proof, simplicial dual, orientability, and Euler counts. One independently reconstructed both cube covers and checked all pairwise adjacency and links, including orientation; the other tested 72 prescribed double covers across 36 random connected bipartite cubic graphs, maximum q=128, with no discrepancies. The root separately ran exact adjacency, edge-direction, link and facet-pair checks for the 32- and 16-sheet cube covers (32,640 or 8,128 pairs each); all passed.

The construction assumes supplied simple cycle double covers, and does not prove their existence for all cubic graphs. It is not an unbranched covering of the capped surfaces: graph covers are unbranched, but faces lift as doubled cycles and capping introduces branching at face centers. We do not claim all input embeddings become orientable, any minimal sheet count, no competing construction, or resolution of Question 7.6. No machine formalization or external peer review is claimed.

# References

[1] C. Ceballos and J. Doolittle, Subword Complexes and Kalai's Conjecture on Reconstruction of Spheres, Discrete Comput. Geom. (2025), DOI 10.1007/s00454-025-00733-6, Questions 7.5–7.6.

[2] B. Mohar and A. Vodopivec, On Polyhedral Embeddings of Cubic Graphs, Combinatorics, Probability and Computing 15 (2006).

[3] G. Brinkmann, T. Tucker and N. Van Cleemput, On the genera of polyhedral embeddings of cubic graph, Discrete Mathematics and Theoretical Computer Science 23(3) (2021), arXiv:2008.09467, DOI 10.46298/dmtcs.6729.

[4] J. L. Gross and T. W. Tucker, Topological Graph Theory, Wiley (1987), voltage graph and derived embedding theory.

[5] B. Mohar, Existence of polyhedral embeddings of graphs, Combinatorica 21 (2001).

