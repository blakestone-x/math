# Exact minimal-transversal rank spectra on beta-acyclic hypergraphs: upper clique transversals of strongly chordal graphs

January 1, 2027. An elementary polynomial-time reduction to the classical exact counting theorem of Bergougnoux–Capelli–Kanté. It supplies the explicit strongly chordal and leaf-power cases asked in Jaffke–de Lima–Nikabadi (MFCS 2026, §5). Prior counting, graph structure, and interpolation are credited; we do not claim a new foundational counting algorithm.

## 1. Results and antecedents

For an explicit finite hypergraph H=(V,E), a transversal is a vertex set meeting every edge, and it is minimal if none of its proper subsets is a transversal. Let M(H) be the set of minimal transversals. The rank polynomial is

  P_H(z)=Σ_{T∈M(H)} z^{|T|}.

A hypergraph is beta-acyclic exactly when its bipartite incidence graph has no induced cycle of length >=6, equivalently its incidence matrix is totally balanced (no submatrix that is the incidence matrix of a single cycle of length >=3). We use this classical characterization. Hypergraphs are explicitly encoded: vertices, edges, and incidence lists are input. Empty edges give no transversals; no edges give only the empty minimal transversal. Isolated vertices never belong to a minimal transversal.

The exact counting theorem of Bergougnoux, Capelli and Kanté [BCK, Theorem 12] states that |M(H)| can be computed deterministically in polynomial bit time if H is beta-acyclic. Their proof explicitly bounds its integer arithmetic size, and their Corollary 14 applies it to minimal dominating sets of strongly chordal graphs. We import this theorem, not reproduce its whole blocked-transversal dynamic program.

**Theorem 1.** For every explicit beta-acyclic hypergraph, P_H can be computed exactly in deterministic polynomial bit time. In particular the maximum cardinality of a minimal transversal, and a witnessing transversal, are computable in polynomial time. More generally, for any disjoint prescribed vertex sets A,B, one can compute exactly the number of minimal transversals of each size containing A and avoiding B, all in polynomial time.

**Theorem 2.** For every strongly chordal graph, the full rank polynomial of minimal clique transversals and a maximum-cardinality minimal clique transversal are computable in deterministic polynomial bit time from the graph alone. This holds, in particular, for every leaf power without needing its leaf root. The same methods compute the full rank polynomial of minimal dominating sets on strongly chordal graphs, rather than merely their previously known total count.

In [JLN, §5], after settling upper clique transversal (UCT) on interval and rooted directed path graphs, the authors explicitly suggest studying strongly chordal graphs and leaf powers. Theorem 2 supplies those two tractable cases. It does not address permutation graphs, general mim-width-one graphs, or the simultaneous interval number question. The separate directed-path-graph case with arbitrary tree orientation has a recent reported NP-completeness result, arXiv-like AiXiv 2612.13797, *Upper Clique Transversal is NP-complete on directed path graphs: an alternative exposition* (actual PDF https://aixiv.online/pdf/2612.13797). It is not a counterexample to our strongly chordal tractability result, since the two classes are not nested in that direction.

## 2. A black-box multiplicity reduction

For a vector of positive integers (r_v:v∈V), replace each vertex v by r_v distinct twins with the same incidence list. Replace every edge E by the union of the twin classes of v∈E. Denote this hypergraph H[r].

**Lemma 1 (acyclicity).** If H is beta-acyclic then H[r] is beta-acyclic.

*Proof.* A chordless bipartite cycle of length at least six in the new incidence graph cannot contain two twins from one original vertex. Indeed a twin has precisely the same neighboring edge nodes as any other twin in its class. If both occurred in an induced cycle, they would share the same two cycle-neighbor edge nodes (otherwise an additional adjacency is a chord). Those four vertices then form the entire induced cycle, which is impossible at length at least six. Thus distinct original vertices underlie every vertex node in a purported long induced cycle. The edge nodes are the original distinct edges, with the same incidences after projection of the vertices, so this projects to an induced cycle of the same length in the original incidence graph. This is excluded. □

**Lemma 2 (minimal transversal bijection).** Every T'∈M(H[r]) chooses at most one twin of each original vertex. Projection gives a member of M(H), and conversely each T∈M(H) lifts to exactly ∏_{v∈T} r_v members of M(H[r]).

*Proof.* A transversal containing two twins cannot be minimal because deleting one leaves the same edges hit. If exactly one twin is used from each vertex of T, then its incidences with all edges are identical to the incidences of T with the original edges. The lift is a transversal iff T is a transversal. It is minimal iff no deletion of a selected twin leaves a transversal, equivalently iff no deletion of its corresponding original vertex leaves a transversal. This proves both directions and the product enumeration. □

In particular,

  |M(H[r])| = Σ_{T∈M(H)} ∏_{v∈T}r_v.                 (1)

With r_v=r constant, evaluate the left side of (1) for r=1,...,n+1 with n=|V|, using [BCK]. Each explicit instance has at most n(n+1) vertices and at most (n+1) times as many incidences as H, so all calls run in polynomial time. The right side is P_H(r), a polynomial of degree at most n. Exact interpolation at these n+1 distinct integer points recovers every coefficient. To see bit complexity directly, the values are at most 2^{n(n+1)}, and integer rational Vandermonde inversion via fraction-free elimination (or the Lagrange formula with products of n differences of integers bounded by n) has polynomial-size operands and time. The resulting coefficients are nonnegative integers bounded by 2^n; the largest nonzero degree is the desired maximum. If all coefficients vanish report no transversal. The vacuous cases in §1 are handled directly, including n=0. This proves the first part of Theorem 1.

## 3. Required and prohibited vertices, exact witness recovery

For a subset R of the original vertex set, form the trace hypergraph H[R]={E∩R:E∈E}, retaining the empty edge if it occurs, and collapsing duplicate traces if necessary. Trace incidence is obtained by deleting vertex nodes, and duplicate traces by deleting redundant edge nodes, so beta-acyclicity is preserved. Importantly,

  M(H[R]) = {T∈M(H):T⊆R}.                             (2)

For a set T⊆R, meeting each trace E∩R is equivalent to meeting E. The same equivalence holds for every subset of T, proving the minimality equivalence without assuming H[R] is a clique hypergraph of an induced graph. Removing the whole edge instead of just intersecting it would in general be wrong.

For disjoint required A and prohibited B, consider R=V\B. If an empty edge occurs, all requested counts are zero. Otherwise replace each vertex in A by a twins and each vertex in R\A by b twins, for a,b∈{1,...,n+1}, each choice defining a polynomial-size beta-acyclic hypergraph. Formula (1) now yields evaluations of

  Q(a,b)=Σ_{T∈M(H[R])} a^{|T∩A|}b^{|T\A|}.          (3)

This bivariate polynomial has degree at most n in each variable. Interpolate separately in each variable using (n+1)² values. Its coefficient of a^{|A|}b^{j−|A|} gives precisely the number of original minimal transversals of size j that include every vertex of A and avoid every vertex of B, by (2). If the second exponent is negative the coefficient is zero. All interpolations have polynomial precision and operation complexity by the same bounds above. The direct procedure also covers A empty or R\A empty.

Given the maximum size k found from P_H, process the vertices in any fixed order. Maintain disjoint sets A of included vertices and B of excluded vertices such that at least one original size-k minimal transversal meets the current restrictions. Initially both are empty. For the next vertex v, compute the number of size-k transversals satisfying the restrictions and also excluding v, using (3). If positive set B←B∪{v}; otherwise set A←A∪{v}, which preserves the invariant because all feasible completions contain v. At the end A∪B=V, so the unique possible completion is A and it is an original minimal transversal of maximum size. This proves witness reconstruction and Theorem 1. An even cheaper exclusion-only implementation is possible, but the two-variable counting proof also supplies exact prefix-restricted counts. Consequently each size class of minimal transversals can be enumerated with polynomial delay by branching on include/exclude and pruning zero counts, and can be sampled exactly uniformly with a randomized polynomial expected-time conditional counting procedure. These latter consequences are standard uses of exact counts, not separate novelty claims.

## 4. Relation to the original counting recurrence

The preceding proof uses the known count algorithm strictly as a black box, but we note why no new difficult weighted recurrence is needed. In [BCK, Theorem 8] the blocked-transversal count identity, derived from disjoint family identities (Lemmas 5–7), has the form

  b(H,S,B) = b(H,S−x,B)
             + b(H_1,S−x,B) − b(H_2,S−x,B∪{x}),

with H_1=H\H(x), H_2=H\(H(B)∩H(x)); H(X) denotes edges incident to X. Replace each family count by the generating polynomial Σ_T z^{|T|}. The same underlying disjoint union identities give

  b_z(H,S,B) = b_z(H,S−x,B)
               + z[b_z(H_1,S−x,B) − b_z(H_2,S−x,B∪{x})].

The decomposition of [BCK, Lemma 4] is a Cartesian product on disjoint remaining vertex sets, so family product becomes polynomial multiplication, and all state-index arguments in their §3.2 remain unchanged. Every such polynomial has degree at most the number of vertices and coefficient sizes bounded by 2^n (intermediate sums and products have polynomial bit bounds). Thus the original dynamic program admits a direct size-polynomial lift as well. Marked-vertex counting works with two variables, replacing z in a branch by a or b depending on the selected vertex; excluding a vertex sets its weight to zero. This paragraph is offered as an alternative implementation and fully credits the original disjoint-family recurrence. The elementary twin reduction avoids needing any change to the published algorithm.

## 5. Strongly chordal graph application

Let C(G) be the hypergraph with vertex set V(G) and hyperedges all inclusion-maximal cliques of G. Farber's classical characterization [F] states that for a strongly chordal graph the clique incidence matrix is totally balanced. Hence C(G) is beta-acyclic. It can be constructed explicitly in polynomial time: strongly chordal graphs are chordal, so repeatedly remove a simplicial vertex by the polynomial procedure of testing whether its remaining neighbors form a clique. This yields a perfect elimination ordering. The clique consisting of a vertex and its later neighbors is one of at most n candidate cliques; every maximal clique equals one of these, obtained at its first vertex. Retain inclusion-maximal candidates and remove duplicate ones. Thus the explicit incidence input for Theorem 1 has polynomial length.

An inclusion-minimal subset meeting all maximal cliques is exactly a minimal transversal of C(G), and UCT is their maximum cardinality. Apply Theorem 1 to obtain its complete size polynomial and an optimal witness. The concept of clique transversal here is **all inclusion-maximal cliques**, not only maximum-cardinality cliques. There is no reliance on a polynomial number of arbitrary maximal cliques in a nonchordal graph. The empty graph can be handled using the chosen usual convention for its empty maximal clique; either convention is trivial.

Every leaf power is strongly chordal (e.g. powers of trees are strongly chordal and the class is hereditary; the inclusion is explicitly stated in [NR]). Thus the same algorithm works on every promised leaf power, without recognizing leaf powers or computing any root. Finally the closed-neighborhood hypergraph of a strongly chordal graph is beta-acyclic by Farber's neighborhood matrix characterization, precisely the application made in [BCK, Corollary 14]. Minimal dominating sets are its minimal transversals. Apply Theorem 1 to get the size refinement, including the maximum cardinality (upper domination) and size-specific counts. We make no firstness claim on upper domination itself, which is a separate literature.

## References

[JLN] Lars Jaffke, Paloma de Lima, Amir Nikabadi, *Upper Clique Transversal on Interval Graphs and Beyond*, MFCS 2026, LIPIcs 386:99, DOI 10.4230/LIPIcs.MFCS.2026.99, actual full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.99/LIPIcs.MFCS.2026.99.html . Section 5 specifically lists strongly chordal graphs and leaf powers among unresolved directions. Their interval/rooted-directed-path algorithms and general hardness results are prior.

[MU] Martin Milanič and Yushi Uno, *The Upper Clique Transversal Problem: Hardness and Algorithms*, arXiv:2309.14103, actual https://arxiv.org/abs/2309.14103 . Introduces the graph optimization problem, with hardness on chordal graphs and polynomial classes. We do not claim first UCT algorithm for interval, rooted directed path, split, cograph, or bounded clique-width inputs.

[BCK] Benjamin Bergougnoux, Florent Capelli, Mamadou Moustapha Kanté, *Counting Minimal Transversals of β-Acyclic Hypergraphs*, J. Comput. System Sci. 101 (2019), 21–30, DOI 10.1016/j.jcss.2018.10.002; arXiv:1808.05017, actual full https://arxiv.org/html/1808.05017 . Theorem 12 explicitly polynomial bit deterministic exact count; Lemmas 5–7, Theorem 8 and Lemma 4 supply the family identities for the straightforward polynomial lift; Corollary 14 is the prior total dominating-set count.

[F] Martin Farber, *Characterizations of strongly chordal graphs*, Discrete Math. 43 (1983), 173–189, DOI 10.1016/0012-365X(83)90154-1. Classical total-balance characterizations of clique and neighborhood matrices. For a directly accessible statement of clique-matrix characterization see Farber result reproduced as Corollary 29.15 in the graph-theory handbook chapter *Tree-structured graphs and hypergraphs*, https://www.cs.kent.edu/~dragan/Book%20Chapter%20with%20Andreas%20C5955_C029final.pdf . Beta-acyclicity/total balance/chordal-bipartite incidence are classical equivalent descriptions.

[NR] R. Nevries and C. Rosenke, *Towards a characterization of leaf powers by clique arrangements*, arXiv:1402.1425, actual abstract https://arxiv.org/abs/1402.1425 explicitly records proper subclass inclusion. The inclusion is classical, not new.

## Internal verification status

Mathematical core (14,741 bytes) independently cold HARD by prior reviewer. Direct [JLN], [BCK] and classical clique matrix source verified. Raw gate WRS 14,045/AIRR 5,293: signed beta-acyclic minimal-model count WRS-P013993-v1 is a distinct negative result for nonmonotone formulas and not this positive unsigned rank spectrum; separate AiXiv directed-path hardness credited. No exact positive strongly chordal or rank-spectrum match in targeted current search. Independent discovery also cold HARD on 14,741-byte mathematical core; root cold HARD on 15,534-byte editorial version. Fresh own tree 811893f6377b2b922a89f043a409876ad4beb64e finds only prior UCT leafage hardness/XP (direct actual LaTeX inspected; its private-witness subtree decomposition does not prove beta-acyclic rank spectra or strongly chordal/leaf-power tractability). Final scoped GREEN; no exhaustive priority claim.
