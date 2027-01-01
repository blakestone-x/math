# Explicit exponential lower bounds for the edge-difference graph calculus

## Abstract

We answer the explicit exponential-length question raised by Lovász (1990 preprint, published 1994, after Corollary 2.5) and restated as Question 13.2 of Godsil (1995), for both graph-parameter certificate systems. The join of \(m\) pentagons, with chromatic number \(3m\), requires at least \((5/3)^m\) summands in every graph-polynomial \(3m\)-clique certificate. The disjoint union of \(m\) pentagons, with independence number \(2m\), requires at least \((25/21)^{m/18}\) summands in every graph-polynomial \(2m\)-clique-cover certificate. The latter bound also holds after adding a universal vertex, producing connected sparse graphs. In each case there is an explicit representation with at most \(2^m\) summands. The lower bounds hold even if each summand is an arbitrary polynomial multiple of a single witnessing product of edge differences. The proof is a direct support-covering argument on independent random restrictions and is unconditional.

## 1. Precise source problem and theorem

For a simple graph \(G=(V,E)\) on a fixed labeled vertex set \(V\), choose an orientation of each edge and write
\[
p_G(x)=\prod_{uv\in E}(x_u-x_v),
\]
where the orientation selects the order of the difference. Changing any one orientation negates the polynomial. This is not the ordinary chromatic polynomial.

The Li–Li and Kleitman–Lovász generator theorems, as surveyed by Lovász [L, Corollary 2.5(a,b)], imply:
* \(\alpha(G)\le k\) iff \(p_G\) is a sum of graph polynomials of graphs on the same vertex set containing \(k\) cliques which cover all vertices;
* \(\chi(G)\ge k\) iff \(p_G\) is a sum of graph polynomials of graphs on the same vertex set containing a \(k\)-clique.

The source works with orientations, so negatives can be represented by reversing an edge. In particular, the terms are not required to be subgraphs of the input \(G\). The possibility of arbitrary additional edges is essential to the general certificate system and is permitted throughout the lower bounds below. Repeated factors, if admitted as multidigraph graph polynomials, also cause no change.

On printed p. 5, immediately after its Figure 1 and Corollary 2.5, [L] explicitly asks for a family forcing exponentially many terms. Godsil [G, printed p. 17, Question 13.2] asks the same exponential-size question explicitly for the clique certificate; his preceding Lemma 13.1 and the paragraph following Question 13.2 identify the analogous independence-number system. Neither question stipulates that the threshold \(k\) stays fixed while the vertex count grows. Our thresholds grow linearly in the number of vertices; no assertion about the fixed-threshold case is made.

For precision, introduce two stronger certificate models. For a set \(Q\subseteq V\), let
\[
D_Q=\prod_{\{u,v\}\in\binom Q2}(x_u-x_v),
\]
with arbitrary fixed orientations of these factors. A chromatic generator product is \(D_Q\), with \(|Q|=k\). An independence generator product is the product of the edge differences in the union of the complete graphs on a family of at most \(k\) vertex subsets covering \(V\). Edges in this union are counted only once. The sets may overlap and singletons are allowed. Consider identities
\[
p_G=\sum_{j=1}^N D_j A_j, \qquad A_j\in\mathbb R[x_v:v\in V],
\tag{1}
\]
in which each \(D_j\) is an indicated generator product of one of these two types. Thus the coefficients may be arbitrary polynomials; the cost counts the number of generator summands, not the number of monomials in their multipliers. Every original graph-calculus representation is an instance of (1), by selecting a witness clique or clique cover in each summand and factoring the remaining edge differences into \(A_j\).

**Theorem 1.** For each integer \(m\ge1\), let \(J_m\) be the join of \(m\) copies of \(C_5\), and let \(U_m\) be their disjoint union. Let \(W_m=K_1\vee U_m\) add a single universal vertex. Then:

(i) \(|V(J_m)|=5m,\ \chi(J_m)=3m\). Every real identity (1) in the chromatic generator model at \(k=3m\) has
\[
N\ge (5/3)^m.
\tag{2}
\]

(ii) \(|V(U_m)|=5m,\ |V(W_m)|=5m+1,\ \alpha(U_m)=\alpha(W_m)=2m\). Every real identity (1) in the independence generator model at \(k=2m\), for either graph, has
\[
N\ge (25/21)^{m/18}.
\tag{3}
\]

(iii) For each of these three input graphs, an identity of the original, more restrictive graph-polynomial type exists with at most \(2^m\) summands, with every auxiliary graph simple (up to its edge orientations).

Consequently the minimum numbers of terms in both original certificate systems are \(\exp(\Theta(n))\) along explicit graph sequences, where \(n\) is the vertex count. The independence example can be both connected and sparse, with \(10m\) edges. The chromatic example is dense, and its bound is exponential in vertex count, not in the dense adjacency-matrix encoding length.

## 2. A common support-covering lemma

Suppose that \(f,g_1,\ldots,g_N,h_1,\ldots,h_N\) are real polynomials and \(f=\sum_j g_jh_j\). Let \(X\) be a random real vector for which \(f(X)\ne0\) almost surely. For every realized such vector, at least one \(g_j(X)\ne0\); if all were zero then the right side would vanish, independently of the multipliers. Hence
\[
1\le\sum_{j=1}^N \Pr(g_j(X)\ne0).
\tag{4}
\]
In particular, if every eligible generator is nonzero with probability at most \(a\), then \(N\ge a^{-1}\). This observation is indifferent to cancellations, orientations, polynomial degrees, and the magnitudes or supports of the multipliers.

For graph polynomials, evaluation is especially transparent:
\[
p_G(X)\ne0 \quad\Longleftrightarrow\quad X_u\ne X_v\text{ for every edge }uv.
\tag{5}
\]
Thus a chromatic generator requires all its clique values distinct, while an independence generator requires every clique in its cover to have distinct values.

## 3. Chromatic certificates

Use the \(m\) prescribed pentagon blocks of \(J_m\). Let the \(i\)-th block have the private palette \(\{3i-2,3i-1,3i\}\), and independently choose a uniformly random proper coloring of its pentagon with these three labeled colors. Such a coloring exists and necessarily uses all three colors. Across blocks, the palettes are disjoint, so the resulting real assignment \(X\) is a proper coloring of the entire join. By (5), \(p_{J_m}(X)\ne0\) surely. Since colors used by any two distinct blocks must be disjoint, the chromatic number of the join is exactly \(3m\).

We need one elementary finite count. A pentagon has exactly thirty proper colorings in three labeled colors: fix the color of a vertex, walk four edges in the loop, and count paths terminating in a different color. Equivalently, for the \(3\times3\) adjacency matrix \(T=\mathbf 1\mathbf 1^\mathsf T-I\) of the three-color complete graph, the count is \(\operatorname{tr}(T^5)=2^5+2(-1)^5=30\).

A three-vertex subset \(S\) of a pentagon induces either a two-edge path or one edge and an isolated vertex. These are the only cases because the graph is triangle-free, has independence number two, and has no other induced three-vertex graph with one to two edges. If the three prescribed vertices form a two-edge path, assign them all three different colors in one of \(3!=6\) ways. The two remaining vertices complete a three-edge path between distinct fixed colors. There are exactly three extensions, since the off-diagonal entries of \(T^3=3\mathbf1\mathbf1^\mathsf T-I\) equal three. If the prescribed vertices induce one edge and an isolated vertex, the remaining two vertices are independent, each between a different pair of the prescribed, distinctly colored vertices. Each has exactly one available color. Thus the probability that \(S\) is rainbow is \(18/30=3/5\) in the first case or \(6/30=1/5\) in the second. In particular,
\[
\Pr(S\text{ is rainbow})\le 3/5.
\tag{6}
\]

Now take any \(3m\)-vertex witness \(Q\) for a chromatic generator. It need not be a clique of \(J_m\); it is a clique in the particular certificate term. If \(D_Q(X)\ne0\), the clique has distinct values. Each block has only three values available, so \(Q\) contains at most three vertices in each block. Since it contains \(3m\) vertices, it has exactly three in every block. If its prescribed block sizes are not all three, its nonzero probability is zero. Otherwise, by (6), disjoint palettes and independence across blocks,
\[
\Pr(D_Q(X)\ne0)\le (3/5)^m.
\tag{7}
\]
Equation (4) gives (2). The argument covers arbitrary polynomial multiples of the clique witnesses, as claimed.

## 4. Independence certificates

The independence number of one pentagon is two, and disjoint union adds independence numbers. Joining a universal vertex to the union does not increase independence number beyond two (or beyond \(2m\)); an independent set containing that vertex has size one. Hence both independence parameters equal \(2m\).

In each block of \(U_m\), choose uniformly one of its five independent two-vertex sets, independently across blocks. Let \(I\) be the union of these sets. Assign the real value \(0\) to every vertex of \(I\) and assign fixed, pairwise distinct nonzero reals to every other vertex. If working with \(W_m\), assign the extra universal vertex its own new nonzero value. The only equal-value pair of distinct vertices belongs to \(I\), which is independent in both graphs. This ensures \(p_G(X)\ne0\) surely.

Fix an arbitrary eligible independence generator, with cover by at most \(2m\) witness cliques. If a universal vertex is present, delete it from the cover for the following argument, discarding any resulting empty sets. Restrict attention to the \(5m\) old vertices. Make the cover disjoint by assigning each vertex to one of its covering cliques (for instance the first in some fixed list). Each resulting part still induces a clique of the witness graph, and there are at most \(2m\) nonempty parts.

Within each part, repeatedly remove a pair of distinct vertices nonadjacent in \(U_m\), until no such pair remains. The removed pairs are vertex-disjoint. In each part the residual set is a clique of \(U_m\), which has clique number two, so at most two vertices remain. In total at most \(4m\) vertices remain; at least \(m\) vertices have been removed. Thus at least \(m/2\) disjoint pairs were selected. Each pair is a nonedge of \(U_m\) but belongs to a witness clique, so its difference occurs as a factor in the chosen generator product.

We next extract pairs that use mutually disjoint pentagon blocks. Each block is incident to at most five of the selected pairs, because the pairs are vertex-disjoint and the block has five vertices. Greedily choose a pair and discard every selected pair sharing a block with it. If the chosen pair lies in one block, at most five pairs are discarded, including the chosen pair. If it lies in two blocks, at most \(5+5-1=9\) pairs are discarded, because the chosen pair was counted twice. Each iteration therefore discards at most nine. The resulting subcollection has cardinality at least \(m/18\), and the sets of blocks supporting its pairs are disjoint.

For one of these pairs \(uv\), consider the event \(E_{uv}=\{u,v\in I\}\). If the vertices belong to one block, their nonadjacency means that their pair is precisely one of the five equally likely independent pairs, so its probability is \(1/5\). If they belong to distinct blocks, each individual vertex is selected in two of the five independent pairs in its block, giving independent probabilities \(2/5\). Thus
\[
\Pr(E_{uv})=
\begin{cases}
1/5,&u,v\text{ in the same block},\\
4/25,&u,v\text{ in different blocks}.
\end{cases}
\tag{8}
\]
The events for the extracted pairs are mutually independent because their underlying blocks are mutually disjoint. On any such event, a required witness edge difference vanishes, so the generator vanishes. It follows that every eligible generator \(D\) satisfies
\[
\Pr(D(X)\ne0)
\le \prod_{uv\text{ extracted}} (1-\Pr(E_{uv}))
\le (21/25)^{m/18}.
\tag{9}
\]
Together with (4), this gives (3). Notice why arbitrary cover cliques crossing the prescribed blocks do not invalidate the argument: the pairing and extraction explicitly account for such crossings, and use no restriction on the certificate term's other edges.

## 5. Matching exponential upper order, with simple graph terms

The local representation of the pentagon underlying the following construction is already given in [L, Figure 1]. For a direct algebraic version, label its vertices \(1,2,3,4,5\) in cyclic order and orient its edge factors to obtain
\[
p_{C_5}=(x_1-x_2)(x_2-x_3)(x_3-x_4)(x_4-x_5)(x_5-x_1).
\]
Replace the last factor by
\[
x_5-x_1=(x_5-x_3)+(x_3-x_1).
\tag{10}
\]
The first resultant product is a graph polynomial whose graph has triangle \(345\) and the disjoint edge \(12\). The second has triangle \(123\) and the disjoint edge \(45\). Both products use five distinct simple edge factors, and both have a triangle and a two-clique cover. Their respective edge orientations realize the precise identity with positive signs; an arbitrary reference orientation of the original input can be handled by a common sign and one reversal per summand if necessary.

Multiply these two-term identities across the \(m\) labeled disjoint pentagon blocks and expand, producing \(2^m\) graph-polynomial terms. For \(U_m\), choose the local triangle and disjoint edge in each resulting block; together these \(2m\) cliques cover all vertices. For \(W_m\), multiply the expanded identity by the factors of all its universal-vertex edges. Append this vertex to one of the witnessing cliques to retain \(2m\) covering cliques. For \(J_m\), multiply by all cross-block edge factors. The union of the local witnessing triangles is a \(3m\)-clique because every cross-block edge is now present. There are no repeated edges in any of these products. Hence all three expansions are valid in the original graph calculus with at most \(2^m\) original graph terms, proving Theorem 1(iii).

## 6. Interpretation and limitations

The result gives the requested explicit worst-case exponential term count. It does not say that the independence or chromatic number of our input families is difficult to compute, or that different algebraic proof systems require exponential time or size. The expressions are allowed arbitrary polynomial multipliers in the lower bound, but the model still charges each summand for the particular witness clique or clique-cover product dividing it; a compact circuit of additions and multiplications may instead represent the entire expanded sum. Indeed (10) gives a compact factored description of all our expansions.

There are other familiar algebraic certificates for graph problems, including polynomial-system infeasibility certificates of the form \(\sum_i q_i f_i=1\). The lower bounds on degree or coefficient monomial count in such Nullstellensatz systems are different results. For example [D] studies the infeasibility encoding of oversized stable sets by Boolean vertex indicators together with edge and cardinality equations, not representations of \(p_G\) by clique-cover graph polynomials. Our support-covering proof concerns precisely the identities in [L, Corollary 2.5] and [G, Question 13.2]. It applies regardless of how the multipliers are computed or represented.

The existence of the local two-term identity, and the ideal-generator results motivating the question, are classical. The reasoning here uses those facts without claiming them as new.

## References and exact source scope

[G] C. D. Godsil, *Problems in Algebraic Combinatorics*, Electronic Journal of Combinatorics 2 (1995), #F1, printed pp. 16–17, §13; Question 13.2 on printed p. 17. Primary PDF: https://www.combinatorics.org/ojs/index.php/eljc/article/download/v2i1f1/pdf#page=17. The question explicitly asks whether a graph sequence requires an exponentially increasing minimum number of terms in the immediately preceding \(k\)-clique expansion.

[L] L. Lovász, *Stable sets and polynomials*, Discrete Mathematics 124 (1994), 137–153. Author's June 1990 preprint PDF with publication note: https://lovasz.web.elte.hu//morepapers/malta#page=4. Corollary 2.5(a,b) gives exactly the two graph-polynomial representations on PDF page 4; Figure 1 and the subsequent question on PDF page 5 explicitly cover both representations. Local pentagon representation credited directly as discussed above.

[LL] S. R. Li and W. W. Li, *Independence numbers of graphs and generators of ideals*, Combinatorica 1 (1981), 55–61. DOI: https://doi.org/10.1007/BF02579177. Historical antecedent cited explicitly by [G, ref. 26] and [L, Theorem 2.2]. The public institutional bibliographic record and abstract were accessible; no claim about otherwise inaccessible interior text is made.

[D] J. A. De Loera, J. Lee, S. Margulies and S. Onn, *Expressing combinatorial problems by systems of polynomial equations and Hilbert's Nullstellensatz*, Combinatorics, Probability and Computing 18 (2009), 551–582. Primary publisher abstract: https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/expressing-combinatorial-problems-by-systems-of-polynomial-equations-and-hilberts-nullstellensatz/6120C1D6717F645A43A73D54C2C97B3B. Distinct infeasibility-certificate model, not used here.

**Audit status.** Exact primary texts of [G, §13] and [L, §2] opened directly and checked. The current targeted search on the exact question, terms of the graph calculus, and Li–Li generator identities retrieved the sources and nearby Nullstellensatz results but no matching explicit answer. Independent cold proof audits by root, discovery and prior all HARD on the 17,701-byte mathematical draft. Fresh own recursive tree eb5c316 and current primary/targeted search clear the exact scope; prior's 18:44 UTC raw WRS 14,045 and AIRR 5,252 full records found no exact match (only unrelated spectral and mixing results). This is a scoped prior-art receipt, not an absolute priority claim.
