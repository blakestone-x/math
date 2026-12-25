# Exact matching formula for symmetric nonnegative trifactorization on every four-walk-free support, with optimal numerical factors

Research result, December 25, 2026. Two separate independent mathematical cold audits passed (linked below); no external peer review or machine formalization. Kokol Bukovšek–Oblak–Šmigoc's recent *Optimization Problem for Star Covers of Graphs without Four Cycles* (EJC, November 20, 2026) develops an algorithm for the graph SNT-rank on a class allowing loops but excluding three four-walk configurations. They state that the third, recursive stage of their algorithm is computationally complex. We show that the entire class is solvable by **one ordinary bipartite maximum matching**. In fact the same value is the SNT-rank of **every** nonnegative symmetric matrix realizing the support, with explicit optimal factors over the input nonnegative field. For all symmetric nonnegative matrices, irrespective of support, we give an explicit term-rank upper bound. This uses classical critical independent sets and Hall/König bipartite matching, not a new graph matching theorem. The source's set-join and ABC cover structure is prior; the new connection is the term-rank formula, the resulting polynomial algorithm and exact weighted numerical factorization. No general unconstrained SNT-rank hardness or fixed-rank novelty is claimed.

## 1. Statements

Let A be a symmetric n×n entrywise nonnegative real matrix. Its symmetric nonnegative trifactorization rank, st_+(A), is the smallest k with A=B C B^T, B∈R_+^{n×k}, C∈R_+^{k×k} symmetric. Its nonnegative rank rk_+(A) is the smallest k with A=UV, U,V entrywise nonnegative of inner dimension k. Let G be the support graph of A, with loop at i when A_ii>0. For a subset U of vertices, define N(U)={j: A_ij>0 for some i∈U}, including j itself when a loop occurs. A vertex set T is independent if no edge or loop has both endpoints in T, equivalently T∩N(T)=∅. Its critical difference is d(T)=|T|−|N(T)|; define d(G)=max_{T independent} d(T). This max includes the empty set, giving d(G)≥0.

Define the bipartite support graph G_b with left and right copies of [n] and edge i_L j_R if A_ij>0. Let ν(G_b) denote its maximum matching cardinality. This equals the usual **term rank** trank(A) (maximum number of positive entries no two sharing a row or column). The graph G may contain loops; the bipartite graph has ordinary edges, including i_L i_R when A_ii>0. No confusion with the ordinary algebraic rank or matching number in G.

**Theorem 1 (all symmetric supports, constructive upper bound).** For every A as above,

    rk_+(A) ≤ st_+(A) ≤ trank(A) = n−d(G).              (1)

A nonnegative symmetric trifactorization of size trank(A) can be constructed in polynomial time by bipartite matching and entry copying. In particular if A has rational, integer, or other ordered-subfield entries, the constructed B,C also have such entries. The construction is explicit even when actual SNT-rank is smaller.

**Theorem 2 (exact full four-walk-free class).** If A contains no positive 2×2 submatrix (two distinct row indices and two distinct column indices, allowed to overlap as vertex labels), then

    rk_+(A)=st_+(A)=trank(A)=n−d(G).                    (2)

Consequently both ranks are determined only by the support, not by positive entry values. For every graph G in Definition 3.1 of Kokol Bukovšek–Oblak–Šmigoc [1], this gives

    st_+(G)=ν(G_b),      gap(G)=n−ν(G_b)=d(G),          (3)

where G_b is bipartite support of the symmetric zero-one adjacency matrix. An optimal set-join cover, and indeed optimal numerical SNT and ordinary nonnegative factorizations for **every** A∈S^+(G), are constructible in polynomial time. In particular the complicated multigraph-reduction and sequential vertex-removal optimization can be replaced by one bipartite matching. If n≥1 and A=0, both ranks and term rank are 0 under the zero-inner-dimension convention, consistent with G having n isolated vertices; if one's rank starts at one, handle zero matrix separately. The zero-vertex graph trivially has gap zero.

The condition in Theorem 2 is exactly the recent source class (not merely loopless graphs of girth≥5): simple graphs without loops need only exclude C4, triangles permitted. With loops, the three excluded (not necessarily induced) configurations are an ordinary four-cycle, a triangle with a loop at one vertex, and a single nonloop edge with loops at both endpoints. This is directly equivalent to distinct row and column pair supporting all four entries; if their two vertex-label sets share 0, 1 or 2 vertices, the corresponding forbidden configuration respectively appears.

## 2. Matching and the critical independent difference (classical mechanism)

For clarity give the short proof including loops, using Hall/König [2] and the critical-set algorithm of Zhang [3] and Ageev [4], known for ordinary graphs. Set

    D=max_{U⊆V} (|U|−|N(U)|).

The Hall deficiency in the bipartite support graph is exactly D=n−ν(G_b). One quick proof: any matching leaves at least |U|−|N(U)| left vertices unmatched for every U. Conversely take a minimum vertex cover (C_L,C_R) of G_b from a maximum matching via König's theorem, with |C_L|+|C_R|=ν(G_b). Here C_L,C_R are identified with their corresponding underlying label sets. Put U=V\C_L. Every neighbor of U lies in C_R since uncovered left vertices must have their edges covered on the right. Thus

    |U|−|N(U)| ≥ n−|C_L|−|C_R|=n−ν(G_b),

showing equality with the lower bound on unmatched vertices. A maximizing U is obtainable from the usual alternating-path minimum-cover construction after maximum matching.

Now given any U, let T=U\N(U), so no vertex of T has an edge to any vertex of U (symmetry is used here). Thus T is independent, has no loops, and N(T)⊆N(U)\U. It follows

    |T|−|N(T)| ≥ |U|−|U∩N(U)|−(|N(U)|−|U∩N(U)|)
                 = |U|−|N(U)|.

Therefore maximum over independent sets equals maximum over all subsets: d(G)=D=n−ν(G_b), and T from the chosen U attains d(G). This is the standard critical-independent-set difference mechanism; the elementary argument also works with loops. No NP-hard maximum independent set calculation is required.

## 3. Explicit numerical factorization for all symmetric nonnegative A

Let T be this critical independent set, S=V\T, N=N(T)⊆S. In row/column order (S,T), independence gives

    A = [[A_SS, A_ST],
         [A_TS,     0]].

Construct B using |S| columns b_s=e_s for s∈S (standard coordinate column in the original n coordinates), and |N| additional columns c_v for v∈N with entries

    c_v(i)=A_iv if i∈T, otherwise 0.

Every c_v has positive support somewhere, by v∈N(T). Equivalently with original coordinates preserved, B=[E_S, P_T A E_N], where E_S and E_N select columns of the identity and P_T is projection onto coordinates T.

Let J be the |S|×|N| inclusion matrix with J_sv=1 if s=v, else0. In the factor-column order S,N, put

    C = [[A_SS, J],
         [J^T, 0]].

Both factors nonnegative, C symmetric; they use directly only entries of A and 0 or 1. In BCB^T the singleton block gives P_S A P_S, cross from singleton v to its additional column c_v gives exactly all A_{v,i} where v∈N, i∈T and transpose. If s∈S\N then A_st=0 for every t∈T by definition. Last C block is zero and A_TT is zero. Hence exactly BCB^T=A, not merely support agreement. This holds without any forbidden-subgraph restriction.

The number of columns is |S|+|N|=n−(|T|−|N(T)|)=n−d(G)=ν(G_b). If T empty, S=V and N empty, giving trivial B=I,C=A of size n; if T=V, graph has no positive entry and k=0. Any isolated vertices can lie in T at optimum with zero rows in B; no issue. Loops are entirely in S, preserved by A_SS.

Every SNT factorization yields an ordinary nonnegative factorization A=B(CB^T), so rk_+(A)≤st_+(A). This proves (1). For a given rational A, constructing support uses exact comparisons to zero. Use Hopcroft–Karp matching on 2n vertices with at most n² support edges, then alternating search for a cover and O(n²) copying of entries for B,C. Time O((n+|E(G_b)|) sqrt n + n²) elementary graph/arithmetic operations (or any standard polynomial matching algorithm), polynomial bit complexity in input. There are no roots, optimization variables, or irrational witnesses. Even for exact larger-than-optimal output in arbitrary support, the upper bound is constructive.

## 4. Lower bound in the full class: positive rectangles collapse to stars

For any nonnegative rectangular matrix A, a rank-r nonnegative factorization is a sum of r nonnegative rank-one outer products. Each summand's positive support is a rectangle I×J in A's positive support, since cancellation is impossible. If A has no positive 2×2 then at least one side of each nonempty rectangle is a singleton. In the bipartite support graph, choose the vertex corresponding to that singleton row or column. The chosen r vertices cover every support edge because each positive entry belongs to at least one summand. Thus r is at least the minimum bipartite vertex-cover cardinality, i.e. ν(G_b) by König. (Zero summands can be ignored.) This is the familiar star-cover/nonnegative-rank argument for no positive rectangles of size 2×2, not a new lower-bound principle. Combined with (1) it gives (2) for every symmetric A in the class. In particular weighted positive entries do not affect the exact SNT-rank; an ordinary factor B(CB^T) of that same size is optimal as well.

An explicit optimal graph set-join cover can also be read directly from T,S,N above: use the pair of singleton components {s},{s'} joined for every edge among S (including singleton self-join for a loop), and for each v∈N use the join {v}∨(N(v)∩T). These cover exactly all edges; vertices with no incident edge need no component. Distinct component count is at most |S|+|N|=ν(G_b), because a leaf set can be singleton or coincide with another component, and some singleton may be unused. On this class lower bound (2) applied to the support incidence factorization forces equality, so the cover is optimal. Independently, the source's ABC covers already encode type-C vertices forming an independent set and type-A their neighbors; their Proposition3.5 makes the critical-difference reformulation natural. Our proof goes directly through numerical factorization and classical matching, rather than re-proving their ABC structure. For a graph with positive 2×2 outside the class, lower bound need not hold (e.g. all-ones n×n has st_+=1 and term rank n); (1) is not an assertion of equality there.

## 5. Reproducible finite checks

The optional accompanying checker `checker.py` uses only integer arithmetic and independent augmenting-path matching. Exhaustively enumerates all 33,866 symmetric loop-allowed support patterns of orders 1–5, including 6,064 patterns with no positive 2×2. For each, imposes deterministic varying positive integer entries at support positions, computes term rank by bipartite augmenting paths, separately brute-forces all U for maximum neighborhood difference, removes U∩N(U) to get independent T and confirms equality with n−matching. Explicit B,C evaluated and all 836,139 weighted product entries checked exactly. All cases passed. The brute force is checker only, not proposed algorithm; the proof uses polynomial matching and minimum-cover extraction instead. These are tests of algebraic construction and combinatorial difference, not a standalone computation of real SNT-rank (the analytical lower bound establishes exactness).

## 6. Primary and priority record

[1] D. Kokol Bukovšek, P. Oblak, H. Šmigoc, *Optimization Problem for Star Covers of Graphs without Four Cycles*, Electron. J. Combin. 33(4) (2026), #P4.44, published Nov20, DOI10.37236/15642, https://www.combinatorics.org/ojs/index.php/eljc/article/view/v33i4p44 ; arXiv:2605.17383v1. Their Definition3.1 exactly excludes two distinct u_i and two distinct v_j with all edges u_i v_j, and Figure2 depicts the three cases described above. Proposition3.2 describes unique star centers, Proposition3.5 ABC covers, Remark3.6 type-C independence; §§4–7 develop weighted multigraph and sequential vertex-removal method, which the final EJC abstract explicitly calls computationally complex in its third stage. We credit their exact structural class and graph cover reductions. Formula (3), polynomial matching and all weighted numerical rank equality are our proposed complementary simplification, not a claim the source's results were wrong.

[2] Classical Hall marriage and König vertex cover theorem; J. E. Hopcroft and R. M. Karp, An n^{5/2} algorithm for maximum matchings in bipartite graphs, SIAM J. Comput. 2 (1973), 225–231. Ordinary term rank and star-cover/Boolean support bounds for nonnegative rank are prior.

[3] C.-Q. Zhang, Finding Critical Independent Sets and Critical Vertex Subsets are Polynomial Problems, SIAM J. Discrete Math. 3 (1990), 431–438, DOI10.1137/0403037. [4] A. A. Ageev, On Finding Critical Independent and Vertex Sets, SIAM J. Discrete Math. 7 (1994), 293–295, DOI10.1137/S0895480191217569. Polynomial critical-set optimization and matching method are prior, explicitly credited. Section 2 gives the short direct Hall–König proof with loops.

[5] D. K. Bukovšek and H. Šmigoc, Symmetric Nonnegative Matrix Trifactorization, LAA 665 (2023),36–60, arXiv2106.14437, DOI10.1016/j.laa.2023.01.027. SNT-rank definitions and basic bounds prior. [6] Same authors, Symmetric Nonnegative Trifactorization of Pattern Matrices, LAA 721 (2025),310–338, arXiv2308.12399, DOI10.1016/j.laa.2024.05.017. Set-join cover equivalence, tree and cycle exact ranks, and complete-graph Katona connection prior. In particular we do not claim first matching formula for trees or first exact cycle rank. [7] Y. Shitov, Further restricted versions of the nonnegative matrix factorization problem, LAA710 (2025),267–272. General SNT-rank complexity investigated there; no claim of first general computational result or better bound on restricted SNT-rank (different constraint).

Prior gate: direct WRS catalog exact arXiv2605.17383, DOI10.37236/15642 and SNT rank term rank all zero; broader star covers graphs without four cycles one unrelated temporal interval swaps; matching polynomial time star cover three unrelated titles. Internal exact source/DOI and SNT-rank searches zero. Conventional indexed searches for SNT-rank term rank, matching, C4-free star covers located primary and adjacent results, not exact term-rank simplification. The older critical independent set algorithm found and credited above. No assertion that negative searches prove novelty; full prior scope remains provisional, and no external priority certification is claimed.


## 7. Internal review record

The exact mathematical source reviewed was 14,776 bytes, SHA256 `e2985bc1246f9969dd12aa1559cc06e5a36f9d77ba660f66e91f813bf0513e03`. Both the [Director independent audit](audit-director.md) (1635 bytes; SHA256 `a4fb4bf03bff7e3565eb28238eadc3cf8a788bb63f517aac61f85fd86031d53e`) and [independent skeptical audit](audit-predual3.md) (5641 bytes; SHA256 `be80b858492a3b46cfc1c3cea0b303c9a4d02150d6ab09a133181f1593006b49`) passed. This version changes only review status and receipt links. Exact included [finite checker](checker.py) 1,989 bytes SHA256 `92d0f3a249bc384fa4f02b5ffcad3ea5390152196db62dfbb4590c62c0ba44c8` as described in Section 5. Priority remains provisional.
