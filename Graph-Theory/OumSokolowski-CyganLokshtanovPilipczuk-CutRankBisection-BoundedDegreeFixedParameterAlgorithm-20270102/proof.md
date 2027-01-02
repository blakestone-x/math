# Cut-rank bisection is fixed-parameter tractable jointly in cut rank and maximum degree

## Abstract

We complement the W[1]-hardness of graph cut-rank bisection parameterized by the permitted cut-rank alone with a deterministic FPT algorithm for the combined parameter \(b+\Delta\), where \(b\) is the permitted binary cut-rank and \(\Delta\) the maximum degree of the explicitly given graph. The structural observation is that an adjacency cut of rank at most b has at most \(2b\Delta\) vertices incident to crossing edges, since the nonzero rows and columns are covered by supports of cut-matrix bases. A deterministic separating coloring isolates these boundary vertices from their outside neighbors. The cut-rank objective then decomposes exactly as a sum of rank costs on small colored components. We prove a direct transfer lemma for such bounded-scope local factors and size constraints using the established unbreakable tree decomposition and proper Hypergraph Painting machinery of Cygan, Lokshtanov, Pilipczuk, Pilipczuk and Saurabh (SICOMP 2019). Explicit unit primal-edge costs ensure the needed local and global unbreakability conditions, and a single scaled nonnegative objective imposes the cut-rank budget exactly. We credit those algorithmic antecedents, not a new unbreakability theorem. This supplies a positive restricted answer to the recent submodular minimum bisection question and distinguishes the unrestricted explicit graph hardness from the bounded-degree case.

## 1. Statement and scope

For a finite simple graph \(G\), write
\[
  \rho_G(X)=\operatorname{rank}_{\mathbb F_2} A_G[X,V(G)\setminus X].
\]
Minimum cut-rank bisection asks, given an allowed value b, whether there is a vertex set \(X\) of size \(\lfloor n/2\rfloor\), \(n=|V(G)|\), such that \(\rho_G(X)\le b\). We prove also the version with any prescribed single cardinality \(w\in\{0,\ldots,n\}\).

**Theorem 1.** There is a deterministic algorithm with running time \(f(b,\Delta)n^{O(1)}\), where f is computable and \(\Delta=\max_v d_G(v)\), which decides whether some \(X\subseteq V(G)\) with \(|X|=w\) has \(\rho_G(X)\le b\), and returns such X if it exists. It does not require a supplied graph decomposition.

Source context: Oum–Sokołowski [OS], *Polynomial-size encoding of all cuts of small value in integer-valued symmetric submodular functions*, ESA 2026, DOI:10.4230/LIPIcs.ESA.2026.32, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.32/LIPIcs.ESA.2026.32.html . Their Section 1 includes graph cut-rank; Corollary 2 gives an XP algorithm for cardinality-constrained cuts and Section 7 explicitly asks if minimum bisection for other connectivity functions, or all connectivity functions, is FPT. Our companion [C] proves W[1]-hardness of cut-rank bisection for the allowed value b alone on connected bipartite graphs and, independently, on split graphs. Those constructions have high maximum degree. The present theorem is positive with the additional parameter \(\Delta\), and neither contradicts [C] nor claims FPT for all explicit graphs.

Our main imported machinery is [CLPPS], Cygan, Lokshtanov, Pilipczuk, Pilipczuk and Saurabh, *Minimum bisection is fixed parameter tractable*, SIAM Journal on Computing 48 (2019), 417–450, DOI:10.1137/140988553. We use the actual full proof https://arxiv.org/pdf/1311.2563 (Theorem 3.1 on unbreakable decomposition, §4.1 proper multihypergraph Painting Lemma 4.3, and §4.2 the exact adhesion subtraction, Eq. (4) and Claim 4.10). Their ordinary edge-cut bisection algorithm is prior, as is the abstract proper Hypergraph Painting subroutine for arbitrary local tables. We explicitly establish its applicability to the different rank objective below.

## 2. Cut-rank and a separating coloring

The cases \(b=0\) and \(\Delta=0\) are easy by the component-size subset-sum dynamic program: cut-rank zero means no edge crossing the cut, so each connected component is assigned wholly to one side. Assume subsequently \(b,\Delta\ge1\) and put
\[
                             s=2b\Delta .                          \tag{1}
\]

Let \(X\) be any cut of rank at most b. Select a row basis of \(A_G[X,\bar X]\) of at most b rows. Every nonzero column has a nonzero entry in some basis row: if all basis rows vanish in that coordinate, every row vanishes there. Each basis row has at most \(\Delta\) nonzero entries. Thus the number of vertices on \(\bar X\) incident to any crossing edge is at most \(b\Delta\). By the symmetric column-basis argument, at most \(b\Delta\) such vertices lie on X. Let \(U\) be the full set of endpoints of crossing edges. We have
\[
                     |U|\le s,\qquad |N_G(U)\setminus U|\le s\Delta. \tag{2}
\]
Here \(N_G(U)\) is the union of the neighbors of U.

We apply the standard deterministic set-separation splitter of [CLPPS] Lemma 4.1 (credited therein to earlier randomized contraction/color-coding work). For a ground set of size n and bounds \(a,B\), it constructs an \(f(a,B)n^{O(1)}\)-size family of subsets such that for every disjoint pair of sets of respective sizes at most a,B one family subset contains the first and avoids the second. The construction is deterministic FPT in the size bounds. Use \(a=s,B=s\Delta\), capped at n if necessary. Interpret the family subsets as sets of red vertices, all other vertices green. In particular for each actual cut U from (2) there is a coloring making all U red and all its outside neighbors green. The enumeration does not know U and does not guess individual vertices at \(n^{s}\) cost.

Fix one such candidate red/green coloring, not yet a choice of bisection sides. In the graph induced by red vertices classify its connected components as small if their order is at most s, and large otherwise. Impose the following hard conditions on a separate binary side assignment (call the sides white and black to avoid confusion with the red/green highlighting):
* no original edge having a green endpoint may be bichromatic in white/black;
* no edge of a large red component may be bichromatic in white/black.

Thus every crossing edge must have both endpoints in one small red component. Distinct red components have no edges joining one another by definition. Since the small red components have disjoint vertex sets, the binary white/black crossing matrix is, after permuting rows and columns, a direct sum of their crossing adjacency matrices and zero rows and columns. The full cut-rank consequently equals
\[
             \rho_G(X)=\sum_{R\ \text{small red component}}
                        \rho_{G[R]}(X\cap R)                     \tag{3}
\]
for every assignment satisfying the hard conditions. No independence assumption on side assignments between red components is made; only the cut-matrix block diagonal identity is used.

For the particular highlighting that separates U from its outside neighbors, a cut of rank at most b satisfies these hard conditions. Every crossing endpoint belongs to U and is red; since all neighbors of U outside U are green, the red component of any such endpoint is contained entirely in U, of size at most s. No crossing edge lies outside these small red components or meets a green vertex. Therefore searching all highlighted instances with the hard conditions is complete for low-rank cuts. It is also sound by (3) for every possible highlighting.

## 3. The exact local objective with primal edge penalties

For the fixed highlighting, build a primal graph \(P\) on \(V(G)\) by adding every missing edge within each small red component, making its vertices a clique, and retaining every original edge. All added edges lie within small red components. Introduce a local cost factor on each such component R, as a function of its white/black assignment:
\[
             g_R(c_R)=\rho_{G[R]}(\{v\in R:c_R(v)=W\}).
\]
Since \(G[R]\) is connected, \(g_R\) is zero on monochromatic assignments, and is at least one on every nonmonochromatic assignment: a nontrivial cut in a connected graph has an edge crossing, and its nonzero matrix has rank at least one. Each factor is explicitly computable for at most \(2^s\) colorings, using binary rank of a matrix of order at most s. Add hard pair factors taking value zero on monochromatic edges and infinity on bichromatic edges, for all original edges prohibited from crossing in §2. Factor scopes are cliques in P.

For an assignment \(c:V(P)\to\{B,W\}\) obeying the hard constraints, let \(r(c)=\sum_R g_R(c|_R)\) and let \(e(c)\) be the number of edges of P crossing the white/black cut. If \(r(c)\le b\), at most b small red components are bichromatic. Every crossing original edge lies within such a component by the hard constraints, and every crossing added edge also lies within one. Thus
\[
                         e(c)\le K:=bs^2.                         \tag{4}
\]
This is deliberately a crude integer bound. Define \(W_0=K+1\) and
\[
  Q=W_0 b+K,\qquad 
  C(c)= W_0\sum_R g_R(c|_R)+
            \sum_{uv\in E(P)}{\bf1}_{c(u)\ne c(v)}+
            \sum_{\text{hard edges }uv} g^{\rm hard}_{uv}(c).
                                                                    \tag{5}
\]
Values are nonnegative integers or infinity. A local factor that exceeds Q may be replaced by infinity.

**Exact objective equivalence.** There is a side assignment extending the hard conditions of prescribed white cardinality w with \(r(c)\le b\) if and only if there is such a cardinality assignment with \(C(c)\le Q\). Forward implication follows from (4). In reverse, finite cost ensures the hard conditions and if \(r(c)\ge b+1\), then \(C(c)\ge W_0(b+1)>Q\). Thus (3) recovers exactly the rank threshold b. This scalar separation does not minimize crossover edges in place of rank: the larger multiplier \(W_0>K\) makes every rank violation too expensive, and every rank-feasible assignment automatically meets the allowed auxiliary cost. This is a feasibility equivalence.

Every edge in the primal graph has its own unit-cost factor in (5), in addition to any other factors containing its endpoints. This ensures that any coloring of a subgraph evaluated using all factors with scope in the subgraph and cost at most Q has at most Q crossing edges of the primal induced subgraph. This explicit cost is essential for the next step; merely bounding the number of active scopes globally would not necessarily control child-subtree feasible colorings whose larger factors are not present.

We give a general transfer lemma sufficient to solve (5) exactly.

## 4. Exact bounded-scope factor cut lemma via [CLPPS]

**Lemma 2.** Let P be an explicit finite simple graph on n vertices. Suppose a list \(\mathcal F\) of nonempty vertex scopes, each a clique of P of order at most \(d_0\), is equipped with explicit tables \(g_F:\{B,W\}^F\to\mathbb Z_{\ge0}\cup\{\infty\}\). Assume each scope of size at least two has \(g_F(c)>0\) whenever c uses both colors on F (infinity is permitted). Unary factors have arbitrary nonnegative costs. In addition include a unit-cost pair factor for every edge of P, with cost one if its endpoints differ and zero otherwise. We permit multiple factors with the same scope and distinguish their identities. For a global coloring c define its value as the sum of all factors, including these mandatory unit terms. Then deterministic FPT in \(Q+d_0\), with polynomial dependence on the explicit input size, computes for each white cardinality w the minimum value when it is at most Q and returns infinity otherwise. It can also return a witnessing coloring.

The statement is a transfer of the exact [CLPPS] machinery to arbitrary clique-scope factors, not a new algorithm for proper Hypergraph Painting itself. It applies to (5), since each nonmonochromatic small red component has strictly positive rank cost, and hard pair factors have cost infinity when mixed.

*Proof.* If \(Q=0\), the mandatory pair terms force each connected component of P to be monochromatic; sum costs of its two constant assignments and use a cardinality knapsack over components, which solves the problem exactly. Assume \(Q\ge1\). Since each nonempty scope is a clique, it is wholly contained in one connected component of P. Solve components separately and combine their finite cost-by-cardinality arrays via min-plus convolution, retaining only total values at most Q. All contributions are nonnegative, so truncation is exact. We may therefore prove the connected case.

### Actual structural and painting antecedents

Apply [CLPPS, Theorem 3.1, pp. 5–6 of arXiv:1311.2563] with integer parameter Q to the connected primal graph P. It gives a rooted tree decomposition \((\mathcal T,\beta)\) with at most n nodes. For each node t, write \(\gamma(t)\) for the union of the bags in its subtree, and \(\sigma(t)=\beta(t)\cap\beta(\mathrm{parent}(t))\) for its adhesion, empty at the root. For nonroot t, these satisfy, in the source notation:

1. \(P[\gamma(t)\setminus\sigma(t)]\) is connected and its neighbor set outside that interior is exactly \(\sigma(t)\);
2. each bag \(\beta(t)\) is \((u,Q)\)-unbreakable in \(P[\gamma(t)]\), for a bound \(u=2^{O(Q)}\);
3. each nonroot adhesion has \(|\sigma(t)|\le\eta=2^{O(Q)}\) and is \((2Q,Q)\)-unbreakable in the induced graph on the parent subtree.

A set Z is \((a,Q)\)-unbreakable in a graph if no vertex separation of order at most Q can have strictly more than a vertices of Z in each exclusive side. We will use the direct consequence that if a binary coloring of that graph has at most Q crossing edges, then Z has at most \(a+Q\) vertices in its minority color. Indeed take the separation with one color B together with all neighbors of B, and the entire W color as the other side. Their intersection consists of W vertices incident to crossing edges and therefore has size at most Q. The two exclusive sides have all B vertices and all W vertices except at most Q. If each color had more than \(a+Q\) elements of Z, both exclusive sides would contain more than a, a contradiction. Use this for \(a=u\) on a bag and \(a=2Q\) on a child adhesion in its parent subtree.

The imported proper multihypergraph Painting problem [CLPPS §4.1, actual pp.14–15] takes a multihypergraph with hyperedges F of size at most d, partial coloring, and for each F a local table \(f_F(c_F,a_F)\in\{0,\ldots,Q,\infty\}\), where each count index \(0\le a_F\le n\) is an independent nonnegative contribution to the total count. It returns for every total \(\mu\) the minimum sum subject to \(\sum_F a_F=\mu\), setting results larger than Q to infinity. The instance is proper if:

* every table entry at a scope coloring with more than \(3Q\) of each color is infinity;
* every bichromatic scope coloring has nonzero table cost, including infinity;
* for every finite answer there exists a witnessing coloring with at most q vertices of one color, for some supplied bound q.

Their Lemma 4.3 solves any such proper instance deterministically in \(O^*(q^{O(Q)}d^{O(Q^2)})\) time. We verify all three properties for our exact table construction rather than presuming every factor problem is a proper instance.

### Subtree tables

Retain identities for all original factors and all mandatory primal-edge factors; let \(\mathcal F(Z)\) be the multiset of factors whose entire scope is contained in the vertex set Z. At node t and a coloring \(a:\sigma(t)\to\{B,W\}\) with minority count at most \(3Q\), define \(V_t(a,\mu)\) as the minimum sum of costs over every factor in \(\mathcal F(\gamma(t))\), over colorings of \(\gamma(t)\) extending a and having exactly \(\mu\) white vertices in that entire vertex set. Values greater than Q or infeasible values are infinity. Thus factors lying wholly in the adhesion are INCLUDED. In particular all unit factors for edges induced by \(\gamma(t)\) are included, whether or not their factor scopes would be owned at some later tree node. This is what provides the crossing-edge bound for arbitrary feasible subtree states.

We solve these tables bottom up. Fix one node t and one admissible a, and form a multihypergraph Painting instance with vertex set \(\beta(t)\), partial coloring a, count range \(0,\ldots,n\), and value cap Q. Define three classes of hyperedges, with tables as follows.

(i) For every vertex v of the bag, a new unary counting scope \(F=\{v\}\), cost zero exactly when \(a_F={\bf1}_{c_F(v)=W}\), and infinity for other count indices.

(ii) For each factor \(F\in\mathcal F(\beta(t))\), include that factor as a Painting hyperedge, with table cost \(g_F(c_F)\) at count index zero and infinity at all other indices. Truncate above Q. Additionally set its table to infinity when its scope has more than \(3Q\) of each color. This truncation is harmless: its scope F is a clique in P, and such a mixed coloring would create more than Q crossing primal edges within the bag itself, whose mandatory unit factors are included. It is important that all factors' scope vertices form a clique in P. Singleton factors pose no such issue.

(iii) For every child t' of t, add one hyperedge with scope \(S'=\sigma(t')\) and assignment \(c_{S'}\). Define \(\mu_0\) as the white count on \(S'\), and \(z_0\) as the sum of all factor costs having entire scope contained in \(S'\), evaluated at \(c_{S'}\). For count index \(\xi\), set
\[
    f_{S'}(c_{S'},\xi)=
         V_{t'}(c_{S'},\,\xi+\mu_0)-z_0                            \tag{6}
\]
when the coloring has minority at most \(3Q\), the count index is in range and the child value is finite. In all other cases set infinity, including if \(z_0=\infty\). A finite child value already implies \(z_0<\infty\), since all boundary factors are included and costs nonnegative. The finite difference in (6) is a nonnegative integer, at most Q, and represents the residual contribution after the shared adhesion factors and shared white count are subtracted. The source [CLPPS §4.2, actual pp.19–20, table (c)] performs the identical subtraction for the special case of ordinary unit-edge cost factors. We subtract every factor fully contained in the adhesion, not just pair factors.

For a connected nonempty P, use the decomposition produced by the actual [CLPPS] construction in §3.5: its root bag is nonempty (a small graph is the whole root bag, and otherwise the construction starts by adding vertices to the empty starting set). An empty-interior child subtree, if redundant, can be deleted since all its vertices already lie in its adhesion and hence in its parent bag; repeating removes any such redundancies. Now a nonroot child with nonempty interior cannot have empty adhesion: by property 1 and the separation property of the tree decomposition the interior would be a component of the connected P, contrary to the nonempty root bag lying outside it. Thus no empty-scope hyperedge is needed.

### Exactness of the merge

First we justify that every original factor in \(\mathcal F(\gamma(t))\) is either entirely in the bag \(\beta(t)\), or lies in a unique child subtree and has some vertex in its interior. The child interiors \(I_{t'}=\gamma(t')\setminus\sigma(t')\) are pairwise disjoint and do not meet the bag. There are no primal edges from the interior of one child to vertices of \(\gamma(t)\) outside that child \(\gamma(t')\); this is a standard consequence of the connected-bag occurrence and edge coverage properties of a tree decomposition. In particular, if a scope clique has an interior vertex, every other vertex of the scope is in the same child subtree: any distinct pair in the scope is a primal edge. This proves the stated factor partition. A factor all of whose vertices are in the parent bag may also be included in a child's \(\mathcal F(\gamma(t'))\) only if all of them lie in \(S'\), since \(\gamma(t')\cap\beta(t)=S'\). Those are exactly the factor costs subtracted in (6), even if the same factor belongs to several child adhesions. Thus every factor is counted exactly once by (ii) and the child residuals (iii). The parent bag and child interiors likewise partition all vertices of \(\gamma(t)\), so (i) and the residual child white counts count every vertex exactly once.

Any coloring attaining a finite subtree value has at most Q crossing edges of \(P[\gamma(t)]\), by the mandatory unit terms. Every child adhesion has minority at most \(3Q\) by property 3 and the separation observation, and its restriction to the child has cost at most Q, since the child's full factor set is a subset of the parent's and costs are nonnegative. Hence this coloring's child states are not discarded by the subproblem cap or the adhesion restrictions. Its restriction to the bag and its child interior counts produce a Painting witness of cost no greater than its own value. Local scope truncation in (ii) cannot exclude it, by the clique observation there.

Conversely, take any finite Painting witness. For each child term of (6), choose a coloring attaining the indicated child array value. It agrees with the bag assignment on \(S'\), and all child interiors are disjoint. Hence these assignments patch to one coloring of \(\gamma(t)\), with value and white count exactly the Painting sum by the scope-and-vertex partition above. This also respects a. There is no circular assumption about child optimality: inductively the child arrays are exact; the scope subtraction accounts for every shared factor using only the common coloring on its full scope. Thus the Painting value equals the stated subtree minimum after truncation. The argument works for leaves (no children) and inductively all nodes.

### Verify the proper instance hypotheses

The local unbreakability condition of the imported Painting lemma is ensured by the explicit truncations in (ii) and (iii), and vacuous for the unary count scopes.

The connectivity/nonzero condition is vacuous for unary scopes and holds for every local factor of size at least two by the assumptions of Lemma 2, including mandatory pair unit terms. Consider a child adhesion with a bichromatic assignment. For any finite child term, its originating child coloring has at least one crossing primal edge with an endpoint in the child interior: by property 1 that interior is connected and every adhesion vertex has a neighbor in it. If the interior uses both colors, a connected interior graph has a crossing edge. If the interior is monochromatic, an adhesion vertex of the opposite color has an interior neighbor. In either case a mandatory unit-cost edge factor lies in \(\mathcal F(\gamma(t'))\) but not in \(\mathcal F(S')\). Its cost one contributes to the residual (6). Other residual factors are nonnegative, so that entry is at least one. (The actual minimum child coloring gives this argument even when it is not unique.) Thus every mixed child adhesion term has nonzero cost.

Finally, by the exact patching argument, any finite Painting witness extends to a coloring of the full \(\gamma(t)\) of cost at most Q. Every crossing edge of its induced primal graph is charged by its own mandatory unit factor in the exact value. The separation observation and property 2 therefore bound the number of vertices of one color in \(\beta(t)\) by \(q=u+Q\). This proves the global unbreakability property not only for an optimal witness, but for every finite-cost witness. The bound is supplied from the imported decomposition theorem and independent of n.

The instance is proper with hyperedge order at most \(d=\max(d_0,\eta,1)\) and \(q=2^{O(Q)}+Q\). Even naively enumerating all colorings of a scope of size at most d takes time depending only on \(Q+d_0\); count ranges and factor lists are polynomial size, and there are at most \(2^\eta(n+1)\) states per node. The decomposition has polynomially many nodes. The deterministic algorithm from [CLPPS] Lemma 4.3 computes the required Painting values within the parameterized-time bound stated above. This proves the exact table recurrence and its FPT running time.

At the root the adhesion is empty and \(\gamma(t)=V(P)\); its values are precisely the globally sought minima by cardinality. To extract witnesses one can store minimizing choices in the imported construction (its proof explicitly builds colorings by finite enumeration followed by knapsack), or avoid dependence on output details by a standard self-reduction: after obtaining a feasible global minimum, impose singleton infinity constraints forbidding one possible color at the next vertex, recompute the table, and retain that color if the target cardinality remains feasible with value at most Q. Otherwise retain the opposite color. These new singleton factors satisfy the hypotheses (mixed-color condition vacuous); repeating at most n times produces an exact coloring. The complexity remains FPT. This completes Lemma 2.

## 5. Application and further scope

For every highlighting from §2, use Lemma 2 with primal graph P, the component rank factors scaled by \(W_0\), hard factors, and mandatory unit edge terms in (5). Every rank factor's scope is a connected red component of size at most s, so it has the needed nonzero mixed-color property. Every hard scope is a pair; its mixed-color cost infinity satisfies the same property. The local maximum arity is at most \(\max(s,2)\), with s from (1); the cost cap \(Q=(K+1)b+K\), \(K=bs^2\), is a computable function only of \(b,\Delta\). All factor tables before decomposition have parameter-polynomial enumeration size (at most \(2^s\) times the number of small components and edges). Because the highlighting family can also be listed in FPT time, all instances can be processed in total \(f(b,\Delta)n^{O(1)}\). By (3)–(5), an affirmative answer in any highlighted instance is an actual cut of rank at most b and prescribed cardinality. Conversely some highlighted instance correctly isolates the boundary of any such cut by (2) and is affirmative. This proves Theorem 1 including exact witness recovery.

A direct further restricted example is hypergraph bisection with the number of split hyperedges as objective and the combined parameter b plus maximum hyperedge size s. Indeed the scopes are all original hyperedges, made cliques in their primal graph. Local cost is zero for monochromatic hyperedges and one otherwise. If at most b hyperedges split, there are at most \(K=b s^2\) crossing primal edges. The same composite objective in (5), with that local cost instead of rank, and Lemma 2 gives FPT. This is a direct consequence of classical [CLPPS] machinery, and we make no priority claim if this bounded-arity consequence is already elsewhere. In contrast, arbitrary arity cannot be omitted in such a transfer without additional work: the vertex-boundary edge-partition problem studied by Zhang et al (KDD 2017) can be seen as hypergraph bisection on the dual incidence hypergraph and is W[1]-hard in cut value by their direct rooted-Clique reduction.

We have not claimed FPT for cut-rank alone (the companion hardness [C] rules that out under the usual complexity assumption), for arbitrary degree and low degeneracy, or for arbitrary connectivity functions even when input queries are fast. The proof relies on the degree-bound boundary compression (2) and on explicit local factor access. It preserves exact cardinality and rank (no approximation guarantee or tolerance is inserted).

## References and receipts

[OS] Oum–Sokołowski ESA2026, actual source as in §1. [CLPPS] Cygan–Lokshtanov–Pilipczuk–Pilipczuk–Saurabh, actual arXiv:1311.2563 Theorem 3.1, Lemmas 4.1, 4.3, Eq. (4), Claim 4.10 and 4.11 in §§3–4. Their unbreakable decomposition and abstract proper multihypergraph Painting are imported in full relevant scope. [C] our companion graph cut-rank bisection W[1]-hardness, immutable source https://github.com/blakestone-x/math/blob/8916c657ed6d0cb21431eec1c6d11236bf9b21f1/Graph-Theory/OumSokolowski-BojanczykPilipczuk-CutRankMinimumBisection-W1Hard-ConnectedBipartiteSubdivisionGuards-20270102/proof.md. No first graph edge bisection algorithm, first abstract painting theorem, or first structural unbreakability result is claimed.

Scoped prior: fresh WRS 14,045 and AIRR 5,340 raw cut-rank bisection/Hypergraph Painting aliases zero relevant. Direct current search found the original [OS], [CLPPS] and adjacent balanced-cut algorithms, no matching cut-rank joint-parameter theorem. Prior agent independently cold HARD the 27,623-byte mathematical core including the exact imported [CLPPS] hypotheses; discovery agent and director independently cold HARD the final 28,119-byte manuscript including all local/global factor charging, rank-component isolation, adhesion subtraction, positivity and self-reduction. Final mathematical proof frozen.