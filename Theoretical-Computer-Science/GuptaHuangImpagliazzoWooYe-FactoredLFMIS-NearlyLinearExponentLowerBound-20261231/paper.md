# Nearly linear unconditional exponent for lexicographically first maximal independent set on factored graphs

## Abstract

Gupta, Huang, Impagliazzo, Woo and Ye (ITCS 2025) established XP-completeness and an unconditional exponent lower bound of order the square root of the number of leaves for lexicographically first maximal independent set (LFMIS) on factored graphs. Their conclusion explicitly leaves substantial room between this bound and the naive linear exponent. We improve their lower bound to order k/log(k+2) by factoring their lexicographic paths with balanced carry recursion. The construction preserves the exact ordered graph and hence uses their simulation theorem unchanged, but reduces the formula leaf count from quadratic to nearly linear in the simulated time exponent. No linear-exponent lower bound is asserted.

## 1. Source problem and model

S. Gupta, B. Huang, R. Impagliazzo, S. Woo and C. Ye, *The Computational Complexity of Factored Graphs*, ITCS 2025, LIPIcs 325, article 58, DOI 10.4230/LIPIcs.ITCS.2025.58, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITCS.2025.58. Full version https://arxiv.org/abs/2407.19102v3 (PDF https://arxiv.org/pdf/2407.19102v3), directly checked. Its Definition 2.7 and Section 2.2 define an ordered graph formula with leaves explicit directed graphs, internal operations union, Cartesian product and tensor product, and complexity (n,k) where each leaf graph has at most n vertices and k counts leaf occurrences, not distinct graphs. Products have flattened tuples; union identifies equal tuples. Lexicographically first maximal independent set uses their Section 3.1 componentwise integer numbering and standard lexicographic tuple order; a directed edge in either direction forbids independence. The query asks if one designated vertex belongs to the greedy independent set in this order.

Theorem 1.1 of the full version establishes XP-completeness and rules out n^{o(sqrt(k))}-time algorithms. Section 6 explicitly asks for more fine-grained analysis, noting the gap to naive n^{O(k)} algorithms. We resolve a substantial part of this exponent gap.

For a graph A write |A| for its number of vertices, not its formula size. Write L(F) for the number of leaf occurrences in a factored formula F. We do not use shared subexpressions or DAG compression. All formulas below are honest trees.

**Theorem 1.** There is no deterministic algorithm for LFMIS on factored graphs with running time f(k) n^{h(k)}, where f is any finite parameter-only function and h(k)=o(k/log(k+2)), in the same standard deterministic time model used by the source's Time Hierarchy argument.

In particular the dependence on the parameter in the exponent cannot be sublinear by more than a logarithmic factor, under no complexity conjecture. This strengthens the source's exponent obstruction; its XP-completeness and simulation are prior.

## 2. Balanced carry formula

Fix a radix b>=2. For d>=1, let P_d be the directed path on the b^d vertices of [0,b-1]^d, in increasing lexicographic order, with an edge from each tuple except the last to its immediate lexicographic successor. Let E_d be the empty graph on exactly the same tuples. Let R_d be the graph on the same vertex set with exactly one arc, from the all-(b-1) tuple to the all-zero tuple. All three definitions include every vertex, even when isolated.

The empty graph E_d has a formula of d leaves: the Cartesian product of d empty graphs on b numbered vertices. The wrap graph R_d has a formula of d leaves: the tensor product of d one-arc graphs on b vertices, the arc b-1 -> 0. All products here have their factors in most-significant-digit-first order.

**Lemma 2.** For every d>=1 and b>=2, P_d and its reverse each have a formula of at most d(1+ceil(log_2 d)) leaves, each a graph on b vertices, whose flattened tuples and adjacency are exactly the specified path.

**Proof.** P_1 is one explicit leaf. For positive a,c with a+c=d, the exact graph identity is

P_d = (E_a square P_c) union (P_a tensor R_c).

To verify it, split each tuple into high block x of length a and low block y of length c. If y is not all-(b-1), its successor is (x,succ(y)); these are precisely the edges of E_a square P_c, as E_a has no edges. If y is all-(b-1) but x is not all-(b-1), its successor is (succ(x),0^c); these are precisely the tensor edges of P_a tensor R_c. If both are maximal there is no successor in either summand. Both summands have the same full tuple vertex set, in the same coordinate order, so they identify the intended vertices under union. No other arc is created.

Use a=floor(d/2), c=ceil(d/2), recursively. If T(d) is the leaf count, T(1)=1 and T(d)=T(a)+T(c)+a+c. At every depth of the balanced recursion the split lengths sum to at most d; there are at most ceil(log_2 d) splitting depths and d singleton base leaves. Thus T(d)<=d(1+ceil(log_2 d)). Edge reversal commutes with all three allowed operations, so reverse every leaf's arcs to obtain the reverse path with identical leaf count and vertex labels. QED.

The source full-version Lemma 3.25 (conference-version technical overview) instead partitions by the number of trailing wrapped digits and takes the union of d separate products of d leaves. That is exactly the same lexicographic path with d^2 leaves. Lemma 2 factors those carry cases recursively by a high/low split. It does not change the path or the numbering and does not depend on any ability to reuse a leaf for free.

## 3. Substitution into the original exact computation simulation

We use the source's construction verbatim, not a new computational history proof. For clarity, here is the exact place and leaf accounting of the substitution in the directly checked v3 full version.

Fix a deterministic single-tape Turing machine M running in O(N^ell) time on inputs of length N. The source makes its constant-factor left-endmarker and halting clean-up modifications (Assumptions 3.5–3.6). It uses a square history grid of side T=N^d, with d=O(ell); concretely d can be taken at most ell+O(1) on all sufficiently large N, as the multiplicative running-time constant of M is fixed. We reserve enough padded time and tape cells for the modified machine. For fixed M and ell, finitely many smaller N may be answered directly. Each grid cell is a supernode with vertex set S of state-symbol possibilities; |S|=O_M(N) because the special input symbols are individually distinguished. The source's Proposition 3.23 and Theorem 3.11 give the linear factor-size bound and exact yes/no correctness. Their Lemma 3.4 and Theorem 3.32 are the original quadratic-leaf reduction.

Let P=P_d and P^- its reverse with radix b=N, and E=E_d. These all use the side-length T ordered tuple set. Let K be the complete digraph on the source's numbered S. For each D in {V,H,R,L}, let R_D be the source's consistency relation digraph on S, explicitly constructed from M and the input. These R_D are not the wrap graph R_d of Lemma 2. As in the source, the four grid-direction graphs on the ordered pair of tuples are

G_V = P square E,
G_H = E square P,
G_R = P tensor P,
G_L = P tensor P^-.

This is precisely Lemmas 3.28–3.29 of v3 (3.26–3.27 in v2). The vertical and horizontal products preserve the inactive coordinate, and the tensor products increment both coordinates or increment the row and decrement the column. The source's full graph (Lemmas 3.24, 3.30, 3.31 and Theorem 3.32 of v3) is

G = ((E square E) square K)
    union (G_V tensor R_V)
    union (G_H tensor R_H)
    union (G_R tensor R_R)
    union (G_L tensor R_L).

The flattened tuple convention means the row digits are first, then the column digits, then the single numbered supernode state-symbol label, exactly as in the source reduction. Each graph in this union has the same full vertex set. These equalities of literal graphs, not merely unlabelled isomorphisms, let us replace P and P^- everywhere by Lemma 2. The source's designated terminal query vertex keeps precisely its original tuple. Therefore source Theorem 3.11 still applies with no changes, including to the special first-row initialization and to the consistency relations.

We now count all leaves, allowing no sharing whatsoever.

The first summand has 2d+1 leaves.
The vertical and horizontal summands each have T(d)+d+1 leaves.
The right and left diagonal summands each have 2T(d)+1 leaves.

Thus G has exactly the following bound (with the chosen path formula):

k <= 4d+6T(d)+5
  <= 10d+6d ceil(log_2 d)+5
  = O(d log(d+2)).

The coefficient here is absolute, independent of M. Every digit leaf has N vertices and K,R_D have O_M(N) vertices, keeping n_graph=O_M(N), where n_graph is the n in the theorem's factored input complexity. Explicit adjacency arrays for every leaf require O_M(k N^2) bits up to ordinary labels and encoding overhead. The graph formula can be produced in O_M(k N^2 polylog(N)) deterministic time (or the source's O_M(k N^2) adjacency construction convention). Since K and consistency relation leaves are computed by the original reduction, all other parts of the construction stay unchanged. The number of vertices of the factored graph is not explicitly expanded.

We obtain the following strengthened source Lemma 3.4: a fixed deterministic O(N^ell)-time single-tape machine has a decision-preserving mapping to ordered factored LFMIS with max leaf size O_M(N) and at most O(ell log(ell+2)) leaves, and the construction is polynomial in N with absolute exponent (up to a parameter-only coefficient).

## 4. Time hierarchy

Suppose an algorithm as in Theorem 1 exists. Let h be its parameter-dependent nonnegative exponent, and let C be an absolute constant so that, for every sufficiently large ell, the construction in Section 3 has at most C ell log(ell+2) leaves on sufficiently large N. The individual small-N cutoffs may depend on the fixed machine.

Because h(k)=o(k/log(k+2)), we have

max_{1<=k<=C ell log(ell+2)} h(k) = o(ell).

Indeed for every epsilon>0 all sufficiently large k satisfy h(k)<=epsilon k/log(k+2), and k/log(k+2) is increasing for positive k and is O(ell) at the upper endpoint. The finitely many smaller k contribute a fixed maximum, negligible relative to ell.

The ordinary deterministic time hierarchy gives, for arbitrarily large integer r, a language L_r decidable in O(N^r) time but not in O(N^{r-1}) time on a standard deterministic multitape Turing machine. If necessary convert that fixed machine to the source's single-tape model by standard quadratic simulation, taking ell=2r+O(1). This model conversion affects only the absolute constant in the leaf bound. Thus for each sufficiently large fixed r our reduction and the hypothetical LFMIS algorithm decide L_r in time

O_{M,r}(N^2 polylog(N)+N^{o(r)}),

where the second exponent is bounded by the displayed maximum with ell=2r+O(1), and the parameter-only coefficient f(k) is bounded over the finite range k<=C ell log(ell+2). Constants hidden in the O_M(N) graph-size bound are fixed with r and do not change the exponent. The resulting deterministic simulation uses time O(N^{r-1}) for all sufficiently large fixed r, choosing r large enough that the exponent maximum and the reduction exponent are below r-1. This contradicts the hierarchy. One may absorb any fixed polynomial simulation overhead between standard deterministic time models by increasing the absolute coefficient in o(r), still o(r). QED.

## 5. Scope and attribution

This is an improvement of the explicit unconditional exponent obstruction in the source's open-ended fine-grained question, not a claim of a new proof of XP-completeness and not a claim that the full linear-exponent gap is closed. The classical deterministic time hierarchy and the source's ordered computation-grid simulation are essential antecedents. The novel step is the balanced formula factoring of the exact successor path rather than the source's d-term carry partition.

The earlier repository result on this same primary paper is the separate factored **reachability** product/union complexity boundary, not LFMIS. Direct own exact 2407.19102 search retrieved that packet and its Lean subordinate only; own LFMIS exact search returned zero. Raw WRS (14,045 records) and AIRR (5,021 records) were searched across record metadata for source ID 2407.19102, factored graphs, LFMIS and lexicographically first maximal independent set, with no match. Current/historical searches including author and exponent query retrieved the original 2025 paper, the full thesis stating its quadratic-leaf bound and summaries, with no matching nearly-linear exponent theorem. Direct latest source v3 says Lemma 3.25 uses d^2 leaves and Section 6 states the sqrt(k) obstruction. Independent current and historical searches confirmed that the cited square-root obstruction is the source bound; the nearly-linear exponent result is distinct.

## References

1. S. Gupta, B. Huang, R. Impagliazzo, S. Woo, C. Ye. The Computational Complexity of Factored Graphs. ITCS 2025, LIPIcs 325, article 58. DOI 10.4230/LIPIcs.ITCS.2025.58. Full v3 https://arxiv.org/pdf/2407.19102v3.
2. Standard deterministic time hierarchy theorem (Hartmanis–Stearns and Hennie–Stearns), in particular DTIME(N^{r-1}) strictly contained in DTIME(N^r) for integer r>1 on deterministic multitape Turing machines.
