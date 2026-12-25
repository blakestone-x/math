# Multipacking is W[2]-complete on strongly connected oriented exact subdivisions

Research candidate; internal author proof with director's strongly connected construction extension, pending independent audit. Direct World Research State screening on December 25, 2026 returned zero results for exact arXiv identifier 2003.10570, and full-text queries 'multipacking oriented no directed two cycles' and 'multipacking digraph tournament W2 hardness'. Screening is provisional, not proof of priority. No external contact or public release by author.

## Source and scope

Foucaud, Gras, Perez and Sikora, *On the Complexity of Broadcast Domination and Multipacking in Digraphs*, Algorithmica 83 (2021), 2651–2677, arXiv:2003.10570, §5 Conclusion (PDF p.17 in arXiv version), explicitly ask whether directed Multipacking remains W[1]-hard when directed 2-cycles are forbidden. The same Conclusion also asks for hardness on strongly connected digraphs (PDF p.17, lines 1627–1631). We answer both for Multipacking, by W[2]-completeness on strongly connected oriented graphs, for every fixed directed subdivision length. We do not address Broadcast Domination on strongly connected digraphs, directed acyclic graphs, bounded degree, or planarity. The related elementary effective-nowhere-dense FPT result is in our distinct undirected fixed-subdivision companion.

The reduction adapts the set-clique and nonmembership incidence/tail construction of Das–Islam–Lokshtanov, *On the Complexity of Multipacking*, ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.152, arXiv:2602.07982, Lemma 4. That source proves undirected W[2]-hardness; the use of an odd cyclic tournament, strictly directed tails with one-way return arcs, and arbitrary exact subdivisions gives the present strengthening. Conventional indexed search found the original directed paper and later accounts of general hardness, but no exact oriented W[2]-hardness theorem. Priority remains provisional.

For a digraph D let B_r^+(v) be the vertices reachable from v along a directed walk of length at most r (including v). A directed multipacking M is a set satisfying |M∩B_r^+(v)|≤r for every vertex v and positive integer r. An oriented graph here has no loops and no pair of opposite arcs. An exact L-arc subdivision replaces each arc with a directed path of L arcs having distinct internal vertices, with L a fixed positive integer.

**Theorem.** Directed Multipacking parameterized by requested size is W[2]-complete. For every fixed positive integer L it is W[2]-hard already on strongly connected oriented graphs that are exact L-arc subdivisions of strongly connected oriented graphs. For even L the underlying graph is bipartite as well (every original vertex can be assigned the same side, with colors alternating along each subdivided path). In particular the questions about absence of directed 2-cycles and strongly connected digraph hardness both have affirmative answers in the stronger sense of W[2]-hardness. Under ETH the restricted problem admits no algorithm of time f(k)N^{o(k)}, where N is the output graph order, for arbitrary computable f.

## 1. Membership

Given D and threshold k, write a weighted CNF formula with variables x_{i,v}, i=1,...,k, v∈V(D), and exact Hamming weight k. The clauses OR_v x_{i,v} enforce at least one vertex per slot, hence exactly one because of total weight k. For each vertex v and pair of distinct slots add ¬x_{i,v}∨¬x_{j,v}. For each center z, radius 1≤r<k, and (r+1)-subset I of slots add the clause OR_{i∈I,v∉B_r^+(z)} x_{i,v}. Its failure says that all those slot vertices lie inside B_r^+(z). Empty clauses correctly express impossibility. Radii r≥k require no constraints. All out-distances can be computed by directed BFS, and the formula size is bounded by 2^{O(k)} poly(k,|V(D)|). This is an fpt reduction to standard weighted CNF satisfiability, a W[2]-complete problem. Cases k=0 and k>|V(D)| are immediate.

## 2. Padding Hitting Set

Start with a finite universe U, indexed family F of subsets, and integer k, asking for a hitting set of size at most k. We may assume F nonempty and 1≤k≤|U|, handling trivial cases separately with fixed small strongly connected oriented yes/no instances that are exact L-arc subdivisions of a directed triangle (for yes take threshold 1; for no take threshold 3L+1). An empty set in F can likewise be decided immediately, although the construction itself handles that obstruction.

Fix L. Choose the smallest integer K≥max(k+2,4L) with K≡0 mod L. Add K−k new elements and one singleton set for each, leaving all original sets unchanged. Write U' and F' for the enlarged system. All K−k new elements are forced into every hitting set. Thus |H|≤k is possible for the original system iff |H'|≤K is possible for the padded system. Since |U'|≥K and hitting is monotone, the latter can be required to have exactly K elements. The additive parameter change is at most 5L, a constant depending on L only. There are at least two fresh singleton sets, so each element of U' is excluded by some member of F'. If the resulting number of indexed sets is even, duplicate one indexed set; this preserves equivalence. Hence there are m=2s+1≥3 set indices.

## 3. The oriented graph

Construct an oriented base graph:
* One vertex c_i for every indexed set S_i.
* A cyclic regular tournament on the c_i: for i∈Z/mZ, arcs c_i→c_{i+j} for 1≤j≤s.
* One root a_u for every u∈U'. Add c_i→a_u exactly when u∉S_i.
* Attach an outward directed path of length h=(K−2L)/L from a_u to b_u, separately for every u. Add a single return arc from each b_u to c_0.

The integer h≥2 is well-defined by padding. Subdivide all arcs of this oriented base graph into directed paths of length L. Denote the resulting oriented graph by D. Define the marked vertex b'_u to be the last vertex on the subdivided return arc before c_0 (for L=1 this is b_u itself). The directed path from root a_u through b'_u has length t=Lh+L−1=K−L−1. Its vertices including root and marked vertex comprise the extended tail T_u; the final outgoing arc of the tail is b'_u→c_0. Tails are mutually disjoint. All other vertices comprise the core C (set vertices and interiors of tournament and incidence arcs).

The tournament has directed diameter at most two: if the positive residue d of j−i is ≤s use the direct arc, while if s<d≤2s use steps s and d−s, both allowed. Consequently any set vertex in D reaches any other set vertex within 2L arcs. It reaches every core vertex within 3L: first reach the original set vertex at the start of the relevant tournament or incidence arc, then walk along the subdivided arc for at most L steps. Every root is reachable from some set vertex by one subdivided incidence arc, since every element is excluded by some set. Hence from any set vertex all of D is reachable. Conversely every vertex reaches some set vertex: a set vertex already does; an interior tournament vertex reaches its head; an incidence interior reaches its root, follows its extended tail and returns to c_0; and every tail vertex follows its tail to c_0. Thus D and the unsubdivided base graph are strongly connected. There are no loops or opposite arcs, either before or after subdivision: return arcs start at b_u, distinct from a_u since h≥2, and no set vertex has an arc directly to b_u.

The crucial exact terminal distances are:
  d_D(c_i,b'_u)=K−1 if u∉S_i,
  d_D(c_i,b'_u)>K−1 if u∈S_i.
Indeed, a direct subdivided incidence arc contributes L, followed by the unique directed length-t path within that extended tail. Every path from a set vertex to b'_u must first enter T_u at its root a_u, whose only incoming arcs are incidence paths from original set vertices. If a direct incidence arc is absent, any path to that root must first reach another original set vertex before traversing the final incidence path of length L. A walk between distinct original set vertices requires at least L arcs: after leaving a set vertex it must either traverse an entire tournament arc, or follow an incidence path and a tail return, the latter longer than L. Thus the total length is at least 2L+t. The return arcs cannot enter any other tail directly; they only enter c_0, so they create no shorter route.

The graph size and construction time are polynomial in the padded instance size for fixed L. Explicitly, before subdivision there are m+|U'|(h+1) vertices and at most m(m−1)/2+m|U'|+(h+1)|U'| arcs. The graph order is bounded by f_L(k)(1+|U|+|F|)^2.

## 4. Forward implication

If there is a hitting set of size at most k, take a padded hitting set H of exactly K elements, and choose M={b'_u:u∈H}. We check all out-balls.

An original set vertex reaches no chosen terminal at radius r<K−1. At radius K−1 it reaches at most K−1 terminals because H intersects the corresponding set. An interior subdivision vertex on a tournament arc can only proceed to the original set vertex at its head before reaching a tail; to reach any terminal then requires at least K−1 additional arcs. Since the remaining distance to that head is positive, its distance to every terminal exceeds K−1. An interior incidence-arc vertex must proceed to its own root, along its extended tail to its own marked vertex, and back to c_0 before visiting any other extended tail. A tail vertex has the analogous property. In either case reaching c_0 takes at least one step, and every marked vertex is at distance at least K−1 from c_0; hence no other marked vertex is reachable within radius K−1. These centers reach at most their own marked vertex for each r≤K−1. These types exhaust the vertex set.

Therefore for every 1≤r<K−1 the intersection with M has at most one vertex, and for r=K−1 it has at most K−1 vertices. At r≥K the total size K makes the condition automatic. Thus M is a multipacking of size K.

## 5. Reverse implication

If a multipacking of size at least K exists, choose a size-K subset M, still a multipacking. Form H={u∈U': M meets T_u}. The disjoint tails give |H|≤K. Suppose some indexed set S_i is disjoint from H. Every selected tail vertex belongs to T_u for u∉S_i, hence is reachable from c_i via the direct subdivided incidence arc followed by at most t further arcs, at distance at most L+t=K−1. Every selected core vertex lies within distance 3L≤K−1 of c_i by the diameter observation. Thus the out-ball B_{K−1}^+(c_i) contains all K selected vertices, a contradiction.

Consequently H hits all padded sets. It contains the K−k distinct forced elements, and removing them leaves an original hitting set of size at most k. This argument allows arbitrary multipackings and never assumes that their selected vertices lie at endpoints.

The reduction is correct, with k mapped to k+O(L). W[2]-hardness of Hitting Set is standard; the same source Lemma 4 recalls its ETH lower bound f(k)(|U|+|F|)^{o(k)}. Combining the graph-order bound with K=k+O(L) transfers the latter to the promised exact-subdivision class. Any overhead depending only on k and fixed L is absorbed into f. Membership from Section 1 completes the proof.

## 6. Consequence for orientation classes

Let C be any fixed monotone somewhere-dense class of undirected graphs. A standard structural characterization states that there exists a fixed nonnegative integer r such that C contains the exact r-subdivision of every finite simple graph (r means number of new internal vertices per edge). See Bressan–Goldberg–Meeks–Roth, *Counting Subgraphs in Somewhere Dense Graphs*, arXiv:2209.03402 Lemma 16, journal SIAM Journal on Computing 53(5) (2024) Lemma 2.9, with prior structural attribution to Adler–Adler and Nešetřil–Ossona de Mendez.

Set L=r+1. Forgetting arc directions in the base graph in Section 3 gives a finite simple graph. Forgetting them in its exact L-arc subdivision gives exactly its r-subdivision, which belongs to C. Therefore directed Multipacking is W[2]-hard (and belongs to W[2]) on all orientations of graphs of C, and even on strongly connected such orientations. This is a promise-class statement, not a claim about recognition of C, and makes no claim about arbitrary smaller orientation subclasses. In conjunction with the elementary directed first-order model-checking argument for effectively nowhere-dense underlying classes in our separate companion, it yields matching algorithmic and hardness behavior for the appropriate classes.

## 7. Verification and limits

The proof is combinatorial and uses exact integer distances; no numerical approximation or physical interpretation is involved. The directed argument does not follow merely by orienting an arbitrary undirected reduction: the odd cyclic tournament is needed for the uniform reverse core radius, and all nonset center distances must be rechecked with the one-way return paths. The parameter threshold 4L makes every reverse core point visible at radius K−1. The padding by at least two forced singleton sets ensures all roots are reachable from the tournament; the director's return arc construction extends our original weakly connected proof to strong connectivity without changing the key distances. The absence-of-directed-2-cycles and strongly connected hardness questions for Multipacking and their strengthened exact-subdivision/class consequences are claimed here. The acyclic, planar, bounded-degree and Broadcast Domination variants remain outside the theorem. No external acceptance, exact novelty priority, or formal Lean verification is claimed.
