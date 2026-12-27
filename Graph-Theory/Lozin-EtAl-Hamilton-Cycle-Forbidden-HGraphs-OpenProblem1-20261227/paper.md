# Hamilton Cycle with a finite forbidden interval of H-graphs: a zero-turning-cost transfer

**Candidate status:** complete mathematical reduction for independent audit, not externally accepted or priority certification. No repository edit. The principal source question is existential; the stronger finite-interval statement below is not a full classification of all individual H-graphs.

## 1. Primary question and exact scope

V. Lozin, B. Martin, S. Pandey, D. Paulusma, M. Siggers, S. Smith and E. J. van Leeuwen, *Complexity Framework for Forbidden Subgraphs II: Edge Subdivision and the “H”-graphs*, ISAAC 2024, LIPIcs 322, article 47, DOI https://doi.org/10.4230/LIPIcs.ISAAC.2024.47, full version https://arxiv.org/abs/2211.14214 (v5, 4 May 2024).

The proceedings PDF https://drops.dagstuhl.de/storage/00lipics/lipics-vol322-isaac2024/LIPIcs.ISAAC.2024.47/LIPIcs.ISAAC.2024.47.pdf p.47:16, §8, Open Problem 1 asks:

> Is there a graph Hℓ such that Hamilton Cycle is NP-complete for Hℓ-subgraph-free graphs?

The identical existential question is the first in §6, p.13, of arXiv:2211.14214v5. Figure 1 and surrounding text p.47:3 specify H_1 as the two disjoint three-vertex paths with their middle vertices linked by one edge, and H_i as its (i−1)-subdivision of the linking edge only. Consequently H_i consists of two distinct degree-three centers joined by a simple path of i edges, with two new leaf neighbors at either end. The four leaves are all distinct and not on that path. It has i+5 vertices. Subgraph is not induced subgraph. All output graphs below are simple undirected and have maximum degree three in the stronger reduction.

**Theorem.** Fix any integer L≥6. Hamilton Cycle is NP-complete on the class of connected simple subcubic graphs that are simultaneously H_6,H_7,...,H_L-subgraph-free. In particular, for every fixed integer ℓ≥6 Hamilton Cycle is NP-complete on subcubic H_ℓ-subgraph-free graphs, giving an affirmative answer to Open Problem 1.

The class is not required to exclude every H_i for every i≥6 simultaneously. The output depends on the prescribed finite upper endpoint L. We make no claim for i=4,5, nor for the other open problems of the source. The source proves ordinary Hamilton Cycle does not satisfy its edge-subdivision-preservation condition C3; there is no contradiction since we subdivide only edges constructed to be compulsory in Hamilton cycles.

## 2. Exact earlier complexity input and its structure

J. A. Ellis-Monaghan, A. McDowell, I. Moffatt, G. Pangborn, *DNA origami and the complexity of Eulerian circuits with turning costs*, Natural Computing, arXiv:1309.4662v3, https://arxiv.org/pdf/1309.4662v3, §§3.1–3.3 and 5.2, Theorems 1 and 4. This is a purely combinatorial application here, not a biological or hardware claim.

Each edge of a multigraph has two distinct labelled incidences (half-edges); this remains true for a loop. At each vertex the input prescribes a nonnegative cost for each unordered pair of distinct incident half-edges. A zero-cost Eulerian circuit is a cyclic closed trail traversing every edge exactly once with every local successive pair of incidences allowed (cost zero). At every vertex the trail pairs all its incidences into a perfect matching of allowed pairs. Conversely any such local matchings form a disjoint union of cyclic trails, and define a zero-cost Eulerian circuit exactly when this union is one circuit.

The earlier Theorem 4 concludes NP-hardness of minimizing costs even at maximum degree 8. Importantly, its proof p.11 (PDF p.11, zero-index p.10) explicitly constructs a max-degree-8 instance with costs 0 or 1 and states that it has a **zero-cost Eulerian circuit if and only if** the original Theorem 1 instance does. Theorem 1 gives the equivalence to satisfiability. Thus this is not merely an optimization-hardness statement or a reduction whose decision thresholds are arbitrary. The constructed instance is connected Eulerian, finite, and has at least one edge on nontrivial inputs. This earlier reduction is credited in full; the new step is the transfer to the H_i-subgraph-free Hamilton problem.

For the subcubic strengthening, the specific prior construction gives additional information, not just max degree eight:

* Original variable vertices have allowed pairs precisely the cyclic consecutive pairs in a specified circular order of their incident half-edges (p.6, §3.1). Thus their allowed-pair graphs are cycles on their incidences; for degree 2 the cycle means one allowed unordered pair. Variable vertices of degree >8 are replaced in Theorem 4 by the graphs B_i, whose local allowed pairs are again precisely cyclic consecutive pairs (p.12, description of B_i). Each replacement vertex has degree ≤8.
* The apex vertex u in the original construction has every pair allowed. If its degree exceeds eight, Theorem 4 replaces it by B_u, whose non-terminal vertices have degree four and permit **every pair** (p.12, description of B_u). Its terminal degree-one placeholders are identified with neighboring original or replacement vertices; copies of prior tables are inherited under these incidence identifications. Thus after replacement every local table is of cycle type on at most eight half-edges, or all-pairs type on four half-edges. The prior proof establishes correctness of this entire replacement, including detouring through any unused even components in B_u. We invoke that published theorem as a black box, not an unverified new claim about its blow-ups.
* The small-apex exceptional case can be eliminated without changing NP-hardness. Delete unused variables before running the earlier reduction. From the exact original construction (§3.1, p.5) each used variable has at least one edge to u: between successive triangle sectors they put one or two apex edges; even a variable of one occurrence receives two. Thus if d(u)≤8 there are at most eight used variables. Decide satisfiability of those finitely many variable assignments directly, in polynomial input time, and emit a fixed yes or no output (e.g. C_3 and P_3). Otherwise d(u)>8 and the earlier B_u blow-up applies. As in the prior construction we may assume standard instances with triples of distinct variables after classical polynomial preprocessing; alternatively simply invoke the actual 3-SAT family used in their proof.

For the easier maximum-degree-eight version there is no need for these local-table details: simply invoke the max-degree-eight zero-cost decision reduction from Theorem 4. The stronger subcubic version uses the explicit cyclic/all-pairs structure.

## 3. General half-edge transfer

Let D be any nonempty connected Eulerian multigraph with binary allowed-pair tables, maximum degree at most b. Distinct incidences are labelled even if D has parallel edges or loops. Make a port p_h for every incidence h. All ports at a vertex v form its local block B_v. Put an internal edge p_h p_k precisely when the unordered pair {h,k} at v is allowed. This is a simple graph; the ports are distinct and pairs unordered.

For each old edge e with two different incidences h,k (including a loop when the incidences are at the same vertex), connect p_h to p_k by a fresh path of length R, with R−1 new internal vertices. The connector has no other vertices or edges in common with any block or another connector. All ports belong to exactly one connector, because an incidence belongs to exactly one old edge. Require integer R≥2. There are no loops or parallel edges in the resulting graph: endpoints of a connector are two different ports, and the private internal vertices prevent a conflict even when e is a loop or another edge connects the same old vertices. The output has 2|E(D)| ports plus (R−1)|E(D)| internal connector vertices, with at most sum_v binom(d(v),2) internal block edges.

Every Hamiltonian cycle in the output includes both edges incident with each internal connector vertex, which has degree two. Therefore the whole connector path is included, including its end edges. Every port consequently uses exactly one internal block edge in the Hamiltonian cycle. Hence the internal chosen edges at each block are a perfect matching of allowed transitions. Contracting each included connector to the corresponding old edge, and reading the cycle in either direction, gives a single zero-cost Eulerian circuit visiting every old edge once. The fact that the Hamiltonian cycle is one cycle is essential: a disconnected family of local perfect matchings would only give an Eulerian cycle decomposition.

Conversely, any zero-cost Eulerian circuit supplies a perfect matching of allowed pairs at every vertex. Include all connectors and their internal vertices and the corresponding internal matching edges. Every port and connector vertex then has degree two. Following the old circuit shows the result is one connected cycle through all vertices, thus Hamiltonian. We have the exact equivalence, with no demand to preserve edge lengths or reconstruct the prior graph uniquely.

If a general allowed-pair block were disconnected, output connectivity might fail; in that case a disconnected output cannot be Hamiltonian, and one can map it to a fixed connected no-instance by polynomial BFS. In our specific prior family all blocks used below are connected, so the output is directly connected. This observation also handles any isolated anomalous block in a general transfer, though even positive degrees suffice for the actual prior source.

## 4. Subcubic four-port replacement

A cycle-type table of degree d≤8 gives the internal cycle C_d on its d ports (single edge for d=2). All ports have internal degree ≤2 and exactly one connector end, so this block needs no change and gives maximum degree at most three.

An all-pairs table on four incidences has internal graph K_4; its direct ports would have degree four including connectors. Instead use the following explicit eight-vertex simple graph T, with ports 0,1,2,3 and internal vertices 4,5,6,7. Its ten edges are

    0-4, 0-7, 1-3, 1-7, 2-5, 2-6, 3-5, 4-5, 4-6, 6-7.

Each port has internal degree two; each internal vertex has degree three. The graph is connected. Attach one old-edge connector to each of the four ports and none to the other four vertices. The old port labels may be assigned arbitrarily and consistently to the four incidences.

The following table verifies all three possible pairing patterns via vertex-disjoint paths covering all eight vertices:

| Pairing of ports | First path | Second path |
|---|---|---|
| 02 and 13 | 0–7–6–4–5–2 | 1–3 |
| 01 and 23 | 0–7–1 | 2–6–4–5–3 |
| 03 and 12 | 0–4–5–3 | 1–7–6–2 |

Each displayed adjacent pair is one of the listed edges, and each vertex occurs exactly once in the two paths. Thus every legal perfect matching of the four old incidences can be realized.

Conversely, restrict any global Hamiltonian cycle to T. All four connector paths are compulsory, as before. Each port has degree one within the restriction, and each internal vertex degree two. A finite graph with these degrees decomposes into two paths whose endpoints are the four ports, possibly together with some cycles. Any such extra cycle would use no connector and would be a proper component of the global cycle, impossible. Therefore there are exactly two spanning disjoint paths, pairing the four ports in one of the three allowed ways. All three patterns are permitted by the old all-pairs table. This replacement preserves exactly whether a Hamiltonian cycle exists; no assertion that every possible internal path cover is unique is needed.

Generalizing Section 3, each block now realizes a perfect matching of its old incidences by vertex-disjoint paths covering the block. A global Hamiltonian cycle restricts to such a path cover, and contracting each local path followed by its connector gives the old zero-cost Eulerian circuit. In the opposite direction, choose the displayed paths for each all-pairs block, and the exact matching edges for each cyclic block, and connect using the old edge paths. This produces a single spanning cycle if and only if the prior old Eulerian circuit was connected. Every output vertex has degree at most three. Each block has at most eight vertices and each block vertex has at most one neighbor outside the block. In fact only ports have such neighbors.

The finite witness is fully verifiable from the table, independently of any computer search.

## 5. The forbidden-subgraph argument

Take any integer L≥6 and set R=L+1. Let G denote the final simple graph, using either family of local blocks above (each of size ≤8, with at most one external neighbor per vertex). All vertices outside these blocks are internal connector vertices and have degree exactly two.

Suppose a non-induced subgraph H_i occurs for some 6≤i≤L. Its two centers, which have degree three in the subgraph, have degree at least three in G, so are block vertices. Its middle path P of length i is a simple path connecting these centers. A simple path between block vertices that uses any connector-internal vertex must traverse an entire connector: on entering its interior the only way forward without repeating a vertex is to continue along the path until its other block endpoint. This applies also to a connector arising from a loop of D, which connects two different ports in the same block. Since a connector has R>L edges, that would make P too long. Therefore P lies entirely inside one block B.

The path uses i+1 distinct vertices of B. Each center also has two distinct H_i leaf neighbors outside P. A center has at most one neighbor outside its block (and possibly zero), hence at least one of its two leaf neighbors must be a further vertex in B not on P. The two centers must use distinct such leaf vertices because a subgraph embedding is injective on all H_i vertices. Consequently |B|≥(i+1)+2=i+3≥9, contradicting |B|≤8.

No inducedness assumption, distances measured in G, or absence of shortcuts is used: the middle path is literally a simple path in the subgraph. Adjacent endpoint shortcuts cannot affect the argument. Nor can a connector be partly followed and then left through its interior, since each internal vertex has degree two and the path endpoints are block vertices.

Thus G simultaneously excludes H_i for each i=6,...,L. The same counting lemma works for arbitrary block size b: choose connectors longer than L and exclude every H_i with b−2≤i≤L. For the main theorem b=8.

The fixed yes/no outputs in the small-apex case are connected subcubic simple H_i-free for every i≥6, since they have only three vertices. For nontrivial cases G is connected because the old graph D is connected and all its local replacement blocks are connected. The reduction constructs O(R |E(D)|+8|V(D)|) vertices and edges (bounded incident table degrees). For fixed L the entire reduction after the earlier polynomial transformation is linear in its input size. There is no need to know an Eulerian circuit in advance. Membership in NP follows from verifying a supplied Hamiltonian cycle; if a formal language also asks for membership in the restricted graph class, simple-graph, connected and subcubic conditions are polynomial, and each of the finitely many constant-size forbidden subgraphs can be checked by enumerating injections of its vertices. This establishes NP-completeness under polynomial many-one reductions.

## 6. Scope, priority, and significance

This is an affirmative solution of the literal existential Open Problem 1 of the 2024 source, using the earlier 2014 turning-cost reduction as an essential prior. The strengthened target is every fixed interval of forbidden lengths from six upward and even simple connected maximum-degree-three graphs. The finite blocks provide a natural structural connection between forced-edge Hamiltonicity and locally constrained Euler tours. They do not establish hardness of ordinary arbitrary subdivisions: the long edges here are mandatory by construction. There is no claim of a full dichotomy of H_i classes, or of an improvement for i≤5. Neither an arbitrary planar graph claim nor bipartiteness is made. Exact source standard C1/C2/C3 classification remains otherwise unaffected.

Priority screen before submission: primary arXiv source currently v5 (May 2024), ISAAC proceedings conclusions explicitly retain Open Problem 1, and the 2025 Dagstuhl report §4.7 still cites this framework for a different open problem. Searches on 27 December 2026 for target source identifier 2211.14214, names Lozin Martin Pandey Siggers, H-subgraph-free Hamilton, and the credited turning-cost source 1309.4662 in blakestone-x/math returned no matches. Indexed literature searches for the target, same authors, H_6/H_ℓ, Hamilton cycle, and turning-cost transfer found no independent exact matching answer. The current public Luminary Graph Theory archive search contained unrelated marked-edge/cospectral Hamiltonicity work but no Lozin or subgraph-free entry; no match found in indexed WRS/aiXiv/LeftToSolve/Hexagon/GroupApproximation queries for the target ID. These negative gates are provisional, not proof of novelty; in particular the source-dependency itself is established prior and public. An independent reviewer should recheck current archives and author publications before any priority statement.

## 7. Reproduction checklist

1. Verify source H_i definition by Figure 1 and proceedings Open Problem 1 p.47:16; verify full version §6.
2. Read Ellis-Monaghan et al. Theorem 4 proof, not only statement; its zero-cost equivalence and exact local cost tables are needed to obtain subcubic outputs.
3. Check T adjacency and all three spanning path covers. Check each port internal degree two and each nonport internal degree three. No numerical solver needed.
4. Verify any Hamilton cycle contains every connector, and local restriction gives matching/path cover with no leftover cycle.
5. Verify all four H_i leaves distinct and count at least i+3 within a block; this excludes i≥6 even though some blocks have eight vertices.
6. Verify bounded small-apex preprocessing, loop/parallel incidence handling, and polynomial class-membership verification.

The direct mathematical proof, explicit eight-vertex graph, and credited prior construction are sufficient; no formal Lean proof is claimed. Independent cold proof and source reviews pending.
