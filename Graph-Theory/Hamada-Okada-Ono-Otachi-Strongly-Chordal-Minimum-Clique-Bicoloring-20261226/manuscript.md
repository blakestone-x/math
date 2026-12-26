# Minimum Clique Bicoloring on strongly chordal graphs: a polynomial algorithm and exact counting refinement

Research mathematical note, 26 December 2026. Independently internally audited. The novel application/priority is provisional; the enabling acyclic-CSP algorithms are established prior work, not new.

## 1. Source question and exact scope

Hamada, Okada, Ono and Otachi, *Minimum Clique Bicoloring*, arXiv:2612.40412 (https://arxiv.org/pdf/2612.40412), Figure 1 and final paragraph of §1.2 (printed p. 6) leave precisely the strongly chordal graph class unresolved in their graph-class complexity diagram. Their §2 (printed p. 6) defines a clique as a complete vertex set, a maximal clique as inclusion-maximal, and a 2-clique-coloring as a map c: V→{0,1} which is nonconstant on every maximal clique. Given a graph promised to admit such a coloring and integer k≥0, they ask if there is such a coloring with at most k vertices of color 1.

The theorem below gives the polynomial side of that complete class-specific open question. It also handles nonnegative binary-encoded vertex weights and the absence of a feasible coloring; it does not rely on the promise. We do not assert tractability for 3-sun-containing chordal graphs or unrelated clique-coloring problems.

## 2. Main theorem

Given a strongly chordal graph G=(V,E) and nonnegative integer weights w(v) in binary, there is a deterministic polynomial-time algorithm returning either a minimum-weight subset X⊆V such that every maximal clique has a vertex in X and a vertex outside X, or a report of infeasibility. In particular the source's unweighted decision, optimum and witness variants are in P.

Furthermore, for an explicitly given finite hypergraph H with beta-acyclic incidence structure, its weighted minimum two-color nonmonochromatic hyperedge problem admits the same polynomial algorithm in the total encoding size. The proof gives a slightly more general sparse-default additive optimization result.

## 3. Structural reduction

A chordal graph has a perfect elimination order v1,...,vn (PEO), computable in polynomial time. In this order the later neighbors N+(vi) form a clique. Each maximal clique C has an earliest vertex vi, and C⊆{vi}∪N+(vi), hence equality by maximality. Thus all maximal cliques can be listed by taking these n candidate sets and deleting proper subsets and duplicates. Their number is at most n, and total incidence size at most n².

Farber, *Characterizations of strongly chordal graphs*, Discrete Mathematics 43 (1983), 173–189, doi:10.1016/0012-365X(83)90154-1, https://doi.org/10.1016/0012-365X(83)90154-1, proves that a graph is strongly chordal iff its maximal-clique incidence matrix is totally balanced. In the matrix convention used here, the forbidden submatrix is the vertex-edge incidence matrix of a simple cycle of length at least three (transpose is immaterial). The rows and columns indexing such a matrix correspond exactly to an induced alternating cycle of length at least six in the bipartite vertex/clique incidence graph, and conversely.

A hypergraph is beta-acyclic iff its incidence graph is chordal bipartite; equivalently its vertices admit an order in which each vertex is a nest point of the current projected hypergraph (all incident remaining scopes are nested by inclusion). See Brault-Baron, Capelli and Mengel, *Understanding Model Counting for β-acyclic CNF-formulas*, arXiv:1405.6043v1, https://arxiv.org/pdf/1405.6043, Definition before Theorem 5 and Theorem 5 (they credit ADM86). Consequently the hypergraph H of maximal cliques in G is beta-acyclic. In particular a nested elimination order exists and can be found by iterative brute-force checking of whether all current scopes incident to each candidate vertex are comparable. Equal scopes are fine; adding unary scopes does not disrupt nesting and deleting variables preserves the given order. The order should be computed on the projected original hyperedges; it need not be asserted to be an arbitrary PEO of G.

If singleton maximal cliques are included, no valid two-coloring exists for a graph with an isolated vertex. Our optimization correctly detects this. The source's promise excludes such nonempty graphs under its literal definition. If a convention ignores singleton cliques instead, delete them and put their unconstrained vertices in the cheaper color. The empty input is handled directly: if empty cliques count as maximal then it is infeasible; otherwise the empty coloring has cost 0. Neither convention affects the nonempty promised problem.

## 4. Explicit sparse-default additive elimination

The following is an additive, finite-score version of the nested-default constraint elimination of Brault-Baron–Capelli–Mengel, especially arXiv:1405.6043 Appendix A, Theorems 41–44. We include full elementary argument, permitting arbitrary binary-encoded weights without exponentiating them.

A factor f on variable scope S⊆V is represented by one default integer d and an explicitly stored finite table of exceptional assignments a∈{0,1}^S with integer values f(a). An exceptional assignment is allowed to have the default value; we may retain such rows. Labels distinguish different factors on equal scopes. Objective: minimize sum of all factor values over all assignments to V. The scopes form a beta-acyclic hypergraph. Fix a nest point x. Factors containing x can be ordered f1,...,fr on scopes S1⊆...⊆Sr; any ties ordered arbitrarily. Define Ti=Si\{x}. For a partial assignment b on Ti and ε∈{0,1}, let
P_i(b,ε)=Σ_{j=1}^i f_j((b∪{x=ε})|S_j),
P_0=0,
and
g_i(b)=min_{ε∈{0,1}}P_i(b,ε) − min_{ε∈{0,1}}P_{i-1}(b,ε).
(The second expression uses b restricted as needed.) All values are finite integers. A projected exceptional table for g_i consists only of restrictions to Ti of rows in the exceptional table of f_i. Outside this set neither choice of ε gives a listed row of f_i, so f_i always equals d_i, independent of ε. Thus g_i(b)=d_i in that case. Inside the table both minima are calculated by inspecting the two assignments' restrictions in the original factors f_j, j≤i. The number of exceptional rows of g_i is at most the original number for f_i, independent of the scope cardinality.

For every assignment a to all variables other than x, the definitions telescope:
Σ_i g_i(a|Ti)=min_ε Σ_i f_i((a∪{x=ε})|Si).
Indeed the first i-prefix minimum depends only on a|Ti, and the (i−1)-prefix minimum on a|T_{i−1}. The terms cancel for the same full a. Factors not containing x remain unchanged. Therefore for each fixed a this transformation preserves the exact minimum extension cost over x, and consequently preserves the global optimum. Iterating over the beta-elimination order ends with constant factors, whose sum is the answer. Empty scopes merely contribute constants. Variables absent from all factors can be eliminated at no cost.

Complexity: the factor count m never increases and every factor's number of entries is nonincreasing. At each step all exception rows are obtained by projection, and each row's value by at most 2m factor-table lookups, restrictions, additions, comparisons and a difference; all these combinatorial operations admit simple polynomial-time implementations. If all current absolute values, defaults included, are bounded by L≥1, each prefix sum has absolute value at most mL, and a new value has absolute value at most 2mL. After n variables values thus have absolute value at most (2 max(1,m))^n L_initial. Its bit length is at most O(n log(m+1)+log(L_initial+1)). This crude bound suffices for deterministic polynomial *bit* complexity even with negative transformed factors. No exponentially large number of table entries, real arithmetic, bit-encoded exponentiation of weights, or implicit hard-infinite arithmetic is used.

A witness can be reconstructed in reverse order: at each eliminated x store its pre-elimination factor tables. Given the already determined assignment of all later variables, choose ε minimizing the incident sum; ties arbitrary. Telescoping establishes that the chosen value lifts the residual assignment to an optimal extension, so backward induction constructs an optimum. Storing all n levels of tables is polynomial. Alternatively one can repeatedly pin variables with finite penalties and solve again.

## 5. Applying the algorithm

Set W=Σ_v w(v) and P=W+1. For every hyperedge C use default zero and value P on its two monochromatic tuples 0^C and 1^C (one tuple for empty C). For each vertex use a unary factor with default 0 and f_v(1)=w(v). The objective on an assignment c is
F(c)=Σ_{v:c(v)=1} w(v) + P⋅#{C monochromatic under c}.
Adding the unary factors does not change beta-acyclicity. Total scopes and explicit table size are polynomial in the incidence and weights encoding.

All feasible colorings have F(c)≤W<P. All infeasible colorings have F(c)≥P because the vertex costs are nonnegative. Hence the exact minimum is below P iff the constraint system is feasible, and then it equals the minimum feasible black-set weight. The supplied backward witness solves the source optimization. Set w(v)=1 for every vertex and compare optimum with k to answer its exact promise decision problem. This proof resolves the strongly chordal class question without an assumption of total unimodularity.

## 6. Exact black-cardinality counting (credited prior engine)

The known beta-acyclic weighted model-counting theorem gives a complementary result. Brault-Baron–Capelli–Mengel, arXiv:1405.6043v1, Definition 1 and Theorem 26, gives a polynomial-time algorithm to sum products of nonnegative rational-valued sparse-default factors on beta-acyclic scopes. Their Section 4 proof controls bit sizes, not merely arithmetic operation count. All their factors here have explicit supports of at most two.

Replace each edge factor by default 1 with value 0 on both monochromatic tuples, and each vertex factor by default 1 with value B on the black tuple, where B=2^{n+1}. Then the exact weighted model count is
Z=Σ_{valid c} B^{|c^{-1}(1)|}=Σ_{j=0}^n a_j B^j.
Here a_j counts valid colorings with exactly j black vertices, and 0≤a_j≤2^n<B. Hence all a_j are recovered with repeated radix-B divisions. The input factors have O(n) bits per weight; Z itself has O(n²) bits since at most 2^n terms each at most B^n are summed. No carries obscure the coefficients. One obtains feasibility, optimum cardinality, number of optimum colorings, and full cardinality distribution in deterministic polynomial time. The empty graph convention is handled as in §3.

An arbitrary fixed palette size q, or explicitly enumerated finite domain D, also allows minimum additive per-vertex color costs with the same sparse-default elimination (replace both minima over ε by minima over d∈D; at most |D| forbidden monochromatic rows per hyperedge). For arbitrary integer color costs use a nonnegative per-vertex normalization by subtracting its minimum, then P greater than the sum of maximum normalized costs; add the subtracted constant afterward. This is not an exact equitable-coloring or balanced-q multi-cardinality claim.

## 7. Primary literature and priority qualification

- Source open problem: Hamada, Okada, Ono, Otachi, *Minimum Clique Bicoloring*, arXiv:2612.40412, source PDF printed pp. 5–6 Figure 1 and §1.2/§2; exact decision/black color convention checked.
- Farber (1983), doi:10.1016/0012-365X(83)90154-1, maximal-clique matrix characterization is classical. Corroborated in the published literature's statement of the theorem.
- Brault-Baron, Capelli, Mengel, *Understanding Model Counting for β-acyclic CNF-formulas*, STACS 2015, LIPIcs 30, 143–156, doi:10.4230/LIPIcs.STACS.2015.143 (https://doi.org/10.4230/LIPIcs.STACS.2015.143); longer arXiv:1405.6043v1, Theorems 5, 10, 26, 41, 43, and 44. The nested-factor proof in §4 is the additive minimization analogue of their maximum-product theorem, rather than a claim to a new general CSP algorithm. In fact one can solve the original unweighted question immediately using their MaxCSPd theorem 43: give each edge default 1 and two forbidden tuples value 0; each vertex has weight 1 if white and 1/2 if black, then maximum product is 2^{-k*} exactly if feasible (zero iff infeasible). The additive proof removes the need to encode arbitrary large binary integer costs as rational powers.
- Conventional literature queries on 26 December 2026 combining the exact source title, strongly chordal graphs, beta-acyclicity and weighted CSP found the source's open question and older enabling theorems, not a separate paper answering the application. This is only a preliminary source gate. No first-priority claim, no assertion that the CSP engine is original, and no external peer-review claim.

## 8. Independent finite check to support but not replace proof

Implemented the projected-support additive recurrence separately in JavaScript and compared with direct enumeration of every binary coloring for all nonempty labelled graphs on up to 5 vertices whose maximal-clique scopes admitted a nested-variable elimination order. Used varying deterministic nonnegative integer vertex weights including zero, and handled infeasible singleton clique cases. All 894 eligible graphs agreed; 205 non-beta-acyclic incidence instances were skipped by the algorithm's eligibility check. This is an exact finite consistency test, not a proof of the structural characterization or asymptotic runtime. The proof above is independent of the test.
