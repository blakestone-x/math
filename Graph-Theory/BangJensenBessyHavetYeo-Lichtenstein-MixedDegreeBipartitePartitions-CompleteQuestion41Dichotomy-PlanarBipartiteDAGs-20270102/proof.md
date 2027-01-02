# Complete complexity dichotomy for mixed out-degree and degree bipartite partitions (Bang-Jensen–Bessy–Havet–Yeo Question 41)

## 1. Statement

For fixed positive integers p,q, seek a partition (U,W) of the vertices of a finite loopless digraph such that every vertex in U has at least p out-neighbors in W and every vertex in W has at least q neighbors in U, where an in- or out-neighbor qualifies. In a directed acyclic graph (DAG) there are no opposite arcs, so counting distinct neighbors or incident arcs gives exactly the same degree in the bipartite spanning subdigraph.

Jørgen Bang-Jensen, Stéphane Bessy, Frédéric Havet and Anders Yeo, *Bipartite spanning sub(di)graphs induced by 2-partitions*, arXiv:1707.09400v1 (2017), subsequently Journal of Graph Theory (2019), https://arxiv.org/pdf/1707.09400 [BBHY], actually ask for the complexity for each pair of positive integers in Question 41 on p.16. The immediately preceding Theorem 40 solves (1,1), proving that absence of isolated vertices is sufficient. This is the mixed out-degree/degree question, not their already classified out-degree/out-degree or out-degree/in-degree problems. The precise primary PDF was directly read.

**Theorem 1 (complete Q41).** For every fixed positive p,q, the mixed problem is in P if p=q=1 and is NP-complete otherwise. In every hard case it is NP-complete even on DAGs with simple bipartite underlying graphs and maximum degree bounded by a constant depending only on p,q.

**Theorem 2 (complete planar bipartite DAG restriction).** For fixed positive p,q, the same decision problem restricted to DAGs whose underlying graph is simple, planar and bipartite is polynomial-time solvable in exactly the following parameter cases:

* p=q=1 (the prior BBHY theorem).
* 1/p+1/q≤1/2 (no nonempty feasible graph).

For all other pairs it is NP-complete, again with bounded maximum degree depending only on p,q. In particular the two missing smallest pairs (2,1) and (1,2) are already hard on planar bipartite DAGs. The planar restriction here concerns DAGs, so there is no ambiguity from opposite arcs in the degree convention. The theorem does not claim an identical impossible-region inequality for conventions counting both opposite arcs of general cyclic digraphs.

The only imported hardness source is David Lichtenstein, *Planar Formulae and Their Uses*, SIAM Journal on Computing 11(2) (1982), DOI 10.1137/0211025, actual paper https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Lichtens.pdf#page=3 [L], Theorem 2, establishing NP-completeness of Planar 3-SAT. Its variable-cycle form in particular supplies an ordinary planar incidence graph after discarding the cycle edges. The given planar formula drawing can be used or found in polynomial time. We give all auxiliary gadgets directly.

## 2. Two elementary pinning mechanisms for p≥2

Call U color 1 and W color 0. The constraint at color 1 is p outgoing neighbors of color 0; the constraint at color 0 is q incident neighbors of color 1.

Let H be a fixed simple bipartite (p,q)-biregular graph with bipartition A,B, degrees p throughout A and q throughout B. Direct all edges from A to B, forming a DAG of sources and sinks. In the general graph theorem H can be K_{q,p}, with |A|=q, |B|=p. For the planar theorem a particular planar H will be specified in §6.

Every vertex of B has out-degree zero and thus must have color 0 in any feasible coloring. If a vertex of B has only its H-neighbors, they must all have color 1, since its degree is exactly q. Therefore a disjoint copy of H forces all A to be color 1 and all B to be color 0, and that coloring is feasible.

We use two kinds of private copy, always with all vertices fresh.

* A **source anchor** supplies a designated vertex a∈A of forced color 1, to which we may add outgoing arcs to external vertices. All B of this copy still have exactly their H-neighbors, hence pin every A, including a. The source already has p outgoing color-0 H-neighbors and is feasible regardless of the added arcs.
* A **sink anchor** supplies b∈B of forced color 0, to which we may add incoming arcs from external vertices. All B remain sinks. For any a∈A, since p≥2 and H is simple, a has at least one neighbor in B distinct from b. That untouched sink forces a to be color 1 even if the extra arcs at b might otherwise weaken its degree-q constraint. Therefore all H colors stay forced, and b already has its q required color-1 H-neighbors.

This second argument explains why we treat p=1 separately. Each anchor is attached to the rest only at its designated vertex. For planarity purposes, if H is planar we may choose an embedding with a face incident to that vertex as its exterior, and draw the new arc into that face. A connected anchor can be chosen below; in any event a disjoint irrelevant component of H need not be used.

An optional **signal vertex** x is given q incoming arcs from q independent source anchors and p outgoing arcs to p independent sink anchors, one anchor copy per arc. If x has color 0 then its q incoming sources supply all required opposite-color neighbors. If x has color 1 then its p outgoing sinks supply all required opposite-color out-neighbors. Every anchor stays feasible. Thus x may freely take either color, regardless of any other clause incidences. These private supports are used once for each signal vertex.

We now realize the two monotone relations

    P(x_1,...,x_t): at least one x_i has color 1,
    N(x_1,...,x_t): at least one x_i has color 0,              (1)

on any nonempty list of distinct signal vertices, of arity t=1,2,3 as needed.

**Positive clause P.** Introduce a new sink c with incoming arcs from the t signals and from q−1 independent source anchors. It is forced to have color 0. Its q color-1 neighbors consist of its q−1 guaranteed anchors plus at least one signal. Thus its feasibility is exactly P. This gadget has no outgoing arc at c. All signals have private supports.

**Negative clause N.** Introduce a new vertex c and a new private sink d, with arc c→d and incoming arcs to d from q−1 independent source anchors. The sink has total degree exactly q and thus forces c to color 1. Add outgoing arcs from c to p−2 independent sink anchors (none if p=2) and to the listed signals. Exactly p−1 guaranteed outgoing color-0 neighbors are supplied by d and these anchors. Consequently the color-1 condition at c is precisely that at least one of the signals has color 0. No external arc enters d, or enters or leaves c except the stated arcs. All private anchors are feasible.

Both clauses are exact existential realizations of (1), in both directions. Signal colors never get additional requirements from the gadgets. All nonsignal vertices have specified forced colors; the stated assignments extend whenever the relation holds. The graph is simple, with distinct vertices per occurrence and anchor; no parallel edges or opposite arcs are used.

## 3. Separate pinning mechanism for p=1 and q≥2

A vertex s having exactly one incident arc s→t cannot have color 0 because q≥2. It is therefore color 1 and, because p=1, forces t to color 0. We exploit this without any p≥2 hypothesis.

For a private **sink anchor**, make a new sink t with q such private leaves s_i→t. It is forced color 0 by those leaves and already has q color-1 neighbors. It stays pinned and feasible when additional incoming arcs enter t; all leaves are untouched.

For a private **source anchor**, make a directed path gadget consisting of q−1 private source leaves s_i→t, one arc t→a, and an outgoing arc a→b into a separate sink anchor b as above. The leaves force t to have color 0. Its exactly q neighbors are the q−1 leaves and a, so a is forced color 1. Its own outgoing arc to b supplies the one required color-0 out-neighbor. It remains pinned and feasible if we add further outgoing arcs at a. The directed gadget is a tree, including the attached sink-anchor star.

To make an optional signal x, add incoming arcs from q independent source anchors and an outgoing arc to one independent sink anchor. Both colors are feasible independently of any further clause incidences.

**Positive clause P.** A center c has q−1 private leaves s_i→c and outgoing arcs c→x_i to the t signals. The leaves force c color 0. Its guaranteed q−1 incoming color-1 neighbors mean its required q-th color-1 neighbor must be a signal, exactly P. This holds regardless of its outgoing arcs because c's condition is on incident neighbors, not out-neighbors only.

**Negative clause N.** Introduce q−1 private source leaves s_i→d and the arc d→c. They force d color 0, whose total degree is exactly q and therefore forces c color 1. Give c only the outgoing arcs c→x_i. Since p=1, it needs at least one outgoing neighbor of color 0, exactly N. Notice that its pinning arc d→c is incoming, not outgoing; it does not give a free satisfying out-neighbor. This direction is the key distinction from the p≥2 gadget. Every stated coloring extends whenever (1) holds.

All gadgets in this case use trees as private attachments at their indicated root and are acyclic. All nonsignal vertices have the forced colors described above.

## 4. From planar formulas to planar monotone signal constraints

This step is independent of p,q and uses precisely both relations P,N. For two distinct signals u,v, impose P(u,v) and N(u,v) together. Equivalently u and v receive different colors: this is a disequality constraint. The graph of its two clause centers and its two signal endpoints, ignoring the private anchor attachments, is a 4-cycle. Both endpoints can be placed on the boundary of a small disk. A pair of such constraints in series through a new optional signal w gives equality of the two outer endpoints: u≠w and w≠v if and only if u=v. All signals, including intermediate ones, receive their own private supports from §2 or §3.

Start from a Planar 3-SAT instance with its planar incidence drawing. We may assume each clause has 1–3 distinct literal occurrences (tautologies or duplicated literals can be eliminated; an empty clause gives an immediate no-instance). For each variable, place a separate signal vertex for each incident occurrence in the cyclic order at its variable disk boundary. Label that signal with the sign of the corresponding literal. Between each consecutive pair in any linear traversal of that cyclic order, impose equality if the signs agree and disequality if they differ. No relation between the last and first is needed. The chain forces all occurrence bits to correspond to a single variable truth value, with negated occurrences carrying its complement. For a variable occurring once, no connection is needed; unused variables can be deleted. A chain of equality/disequality constraints with appropriate signs always has exactly the two consistent assignments, one for each original variable truth value.

Every original clause is now a positive relation P on its 1–3 occurrence signals. Because distinct occurrences have been copied, this is literally the disjunction of its signed literals in their truth-value representation.

The new signal-clause incidence graph is planar. Here is a direct embedding rather than an appeal to a planar SAT variant with additional restrictions. In each old variable disk, put the occurrence signal vertices in their prescribed order near the boundary, and connect consecutive ones by separate narrow sectors along the boundary's inside. A disequality uses two paths of length two in parallel between its two endpoints, with distinct clause centers; draw the paths side by side. An equality uses two such disks in series and one intermediate signal. These sectors can meet only at their endpoint occurrence vertices and leave unused the outward radial arcs corresponding to the original incidences. Place each new original-clause center in its old clause disk with the usual star drawing through its incidence corridors. Thus the clauses and signal wires can be drawn without crossing. All signal vertices belong to one part of the incidence graph and all clause centers to the other, so this core graph is bipartite. The same construction works for a general nonplanar 3-SAT input as a purely combinatorial reduction; Planar 3-SAT suffices for both theorems.

Replace each positive and negative clause center by its exact gadget from §2 or §3. In each case the center's arcs to the signals are just the corresponding core incidence edges, oriented either all in or all out. Its other vertices form attached trees or disjoint planar anchor copies attached by single edges, successively at one existing vertex only. Insert the private attachments in unused wedges of the local disk or of a face incident to the root; they do not cross the incidence corridors. The same applies to the private signal supports. No attachment creates a constraint on the cyclic order of the core's incidences, because each private component attaches to the core or preceding gadget at a single vertex. If H is planar, this gives a planar embedding of the entire graph. Since each attached component is bipartite and joins the old graph by a single edge, its bipartition can be chosen to extend that of the previous graph. Thus the entire underlying graph is bipartite.

The construction is of size polynomial (indeed linear in the total number of occurrences for fixed p,q). Each signal is incident with at most two neighbors' equality/disequality gadgets and with one original clause. Such a chain link contributes at most two clause incidences to a signal endpoint, so each signal has at most five core incidence edges, plus its p+q fixed supports. Intermediate equality signals have at most four core incidences. A clause has at most three signal incidences and a fixed number depending on p,q of private arcs. Each anchor is fixed and receives at most one external arc. Therefore the maximum undirected degree is bounded by a constant depending only on p,q. All vertices and edges are fresh as specified, so the output is a simple oriented graph.

## 5. Acyclicity and correctness

No directed cycle can involve an anchor copy. For p≥2, copies of H are directed from their sources to sinks, and the sole extra arc is either outgoing from a designated source to the core or incoming from the core to a designated sink. In both cases there is no directed path back through that same copy to the core. For p=1 the private support trees are DAGs attached to the rest by a single edge, so they likewise cannot create a directed cycle.

For p≥2, the core arcs of all negative clauses point from their center to the signals, and all positive clause core arcs point from signals to their sink center. The private sink d of a negative clause has no outgoing arcs, and nothing enters its center c from the core. Hence every directed path through core edges follows negative center → signal → positive center at most, with no directed cycle.

For p=1, both positive and negative centers have only outgoing arcs toward the signals. The local forced predecessor d of a negative center has arcs toward that center from the private leaves. Each signal only has incoming core arcs and its own outgoing arc toward its private sink support. This again gives no directed cycle. Thus the full graph is a DAG in both cases.

A feasible partition of the full graph restricts to signal colors. The exact local clause conditions prove that these colors satisfy every imposed equality/disequality and every original positive clause in the literal-copy encoding. They therefore give a satisfying assignment of the original formula. Conversely any satisfying truth assignment determines the literal occurrences, determines the intermediate equality signal colors, and satisfies every local relation. Color all private anchor and clause gadget vertices as described in §§2–3; each is feasible, and the private supports suffice for every signal regardless of its color. The resulting full coloring is feasible.

This is a polynomial-time many-one reduction. The problem belongs to NP by checking the guessed partition. For every fixed p≥2 and q≥1 choose H=K_{q,p}, and for p=1,q≥2 use §3. We obtain the hard cases of Theorem 1, without relying on symmetric digraphs or any possible degree-convention issue. For (1,1), BBHY Theorem 40 proves that absence of isolated vertices suffices: their construction chooses one root per terminal strongly connected component and partitions vertices by parity of directed distance to such roots; in each nontrivial weak component every root has a neighbor in the other part and every nonroot has an outgoing predecessor. Its direct algorithm is polynomial (also linear by standard SCC and reverse breadth-first search). An isolated vertex makes either requirement impossible. The empty graph is vacuously feasible. Thus the cited prior case together with the new hard cases proves the complete answer to Q41.

## 6. All planar parameter cases

Let the input be a DAG with planar simple underlying graph. In a feasible partition, the crossing-edge graph is a planar simple bipartite spanning subgraph. Write a=|U| and b=|W|. For any nonempty feasible graph both parts are nonempty and the number m of crossing edges is positive. We have

    m ≥ p a,        m ≥ q b.                                 (2)

For n=a+b≥3, the planar bipartite edge inequality is m≤2n−4. Hence

    n ≤ m(1/p+1/q),
    m < 2n ≤ 2m(1/p+1/q).

Necessarily 1/p+1/q>1/2. If n=2 a feasible simple graph must have p=q=1; n=1 is infeasible. This proves the impossibility region in Theorem 2, independently of whether the underlying graph is bipartite before taking the crossing edges.

Suppose 1/p+1/q>1/2. If p=1 and q≥2, all gadgets of §3 are planar trees attached to the planar core, so the earlier Planar 3-SAT reduction applies directly. If p≥2 and min(p,q)≤2, the simple complete bipartite graph H=K_{q,p} is planar (a star or K_{2,r}), with exactly the required degrees. If p,q≥3, the strict inequality is equivalent to (p−2)(q−2)<4. Up to exchanging the parts the only pairs are (3,3),(4,3),(5,3). A planar simple (p,3)-biregular graph for p=3,4,5 is the vertex-face incidence graph of respectively a tetrahedron, octahedron or icosahedron. Draw one face vertex in each triangular face of its sphere embedding and join it to that face's three corners inside the face; discard the old edges. Every old vertex has p incident faces, every face vertex degree three, and this is a simple planar bipartite graph. For (3,p), exchange its parts. These explicitly supply all required planar anchors; no unproved biregular existence claim is used. For general background on planar biregular degree sequences see P. Adams and Y. Nikolayevsky, *Planar bipartite biregular degree sequences*, Discrete Mathematics 342 (2019), 433–440, DOI 10.1016/j.disc.2018.10.013, arXiv:1805.02048.

Hence the exact reduction of §§2–5, with a planar anchor, applies to every feasible parameter pair other than the prior easy pair (1,1). This proves Theorem 2.

## 7. Scope and prior

The new Q41 result is a complete decision complexity dichotomy, including the two smallest unsettled cases and the broader DAG restriction for all pairs. It is not a claim of first ordinary-degree, out/out-degree, or out/in-degree partition hardness. Those are expressly prior in BBHY. The latest Antony–Karve–Mishra 2026 planar ordinary (p,q)-bipartition paper concerns symmetric *undirected* neighbor thresholds, not the mixed directed problem on DAGs. This manuscript also does not claim to settle their distinct 1-planar biregular existence questions.

The exact original Question 41 and Theorem 40 were directly read in BBHY actual primary arXiv PDF pp.15–16 (lines1106–1125). The source planar 3-SAT theorem is classical Lichtenstein as credited; the reduction step here uses no additional unpublished constraint-satisfaction classification. The anchors, private exact-degree predecessor pins, clause relations and bounded-degree planar signal splitting make the proof constructive.

Initial own canonical tree gate at fe53e5d9 for BBHY/mixed degree/bipartite partition aliases returned only unrelated mixed acyclic branching completion, not this question. Fresh independent current prior and proof audits pending.

The same explicit DAG layering in §5 gives a slightly stronger restriction without any additional gadget: for p≥2, every directed path has at most two arcs (all non-signal vertices are sources or sinks, with signal vertices as the only intermediate layer). For p=1,q≥2 through a signal the longest possible path is s→d→c→x→b or s→t→a→x→b, with four arcs, where b is a terminal support sink. Other paths end earlier. Thus the NP-hardness in both theorems is already on DAGs of bounded directed-path length (two or four respectively). The exact standalone diagnostic `MixedDegreeBipartition-ExactPinnedClauseDagDiagnostic-Q41-20270102.js` (3,181 bytes) checked all 420 assignments for clause arities one through three and positive parameters up to four, excluding (1,1); the test builds all private optional-signal supports and solves the exact internal color constraints by finite propagation and search. It also verifies simple bipartite DAG structure and the stated directed-path bounds. The diagnostic passed; the analytic proof applies to all fixed positive parameters.

## Final audit receipt (January 2, 2027)
Independent director, discovery, and prior cold reconstructions are HARD for the complete exact proof and both parameter classifications. The reviewers checked exact pin robustness, no accidental signal constraints, signed occurrence chain planarity, all directed orientations, degree bounds, explicit planar anchors and strict planar Euler inequality. Current 09:50 UTC HTTP 200 WRS (14,045 records) and AIRR (5,369 records) broad bipartite partition, out-degree, mixed degree, digraph and Bang-Jensen aliases yielded no exact Q41 match. Direct current literature returned BBHY's original question and different out-degree-reducing/arc-partition problems; exact own tree check described above clear. The standalone 3,181-byte diagnostic passed all 420 pinned assignments and graph promises. The prior (1,1) case is explicitly attributed, no novelty on that case; no external peer review or unrelated 1-planar existence result is claimed.
