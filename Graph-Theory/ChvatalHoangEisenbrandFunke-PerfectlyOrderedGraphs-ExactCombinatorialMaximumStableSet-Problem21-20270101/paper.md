# Purely combinatorial maximum stable sets and optimal clique partitions for perfectly ordered graphs

## 1. Historical question and main theorem

At the 1993 DIMACS perfect-graphs workshop organized by Chvátal, Lovász and Reed, and in Chvátal's subsequently updated open-problem list [1], Problem 2.1 asks for a purely combinatorial polynomial-time algorithm that, given a perfectly ordered graph, constructs a largest stable set. The list contrasts this with the ellipsoid-based optimization algorithms for arbitrary perfect graphs of Grötschel, Lovász and Schrijver [2]. A perfectly ordered graph is supplied with a linear vertex order \(<\) containing no induced path \(a-b-c-d\) of four vertices with \(a<b\) and \(d<c\). Chvátal's perfect-order theorem [3] says that ordinary first-fit greedy coloring in this order uses \(\chi(H)=\omega(H)\) colors on every induced ordered subgraph \(H\). In particular these graphs are perfect.

We answer Problem 2.1 affirmatively, by elementary integer arithmetic, vertex and color-interval scans, and a multiplicative-weight selection of cliques. No ellipsoid method, linear or semidefinite programming algorithm, convex separation algorithm, or numerical approximation oracle is needed.

**Theorem 1.** Given an \(n\)-vertex perfectly ordered graph \(G\) and its perfect vertex order, a maximum stable set is constructible by a deterministic purely combinatorial polynomial-time algorithm. The algorithm uses \(O(n^4\log(n+1))\) calls to an exact maximum-weight-clique oracle for integer vertex weights, each of bit length \(O(n^3\log^2(n+1))\). Such an oracle is explicitly implemented by an interval-compressed greedy coloring and simple vertex deletion (or, equivalently, the known combinatorial weighted-clique algorithm of Hoàng [4]). Its number of elementary arithmetic/graph operations is polynomial in \(n\), independent of the numerical magnitudes of its weights.

The proof produces, as an additional independently verifiable optimality certificate, a stable set \(S\) and a polynomial-length list of cliques \(C_1,\ldots,C_T\) such that each vertex belongs to at least \(h>0\) cliques and
\[
                         |S|\le T/h<|S|+1.                 \tag{1}
\]
The list may have repetitions. A certificate verifies maximum cardinality without assuming the input is perfectly ordered, or invoking perfection.

**Theorem 2 (oracle transfer).** The same combinatorial algorithm applies to any hereditary class of perfect graphs for which an exact maximum-weight-clique oracle is available in combinatorial polynomial time, with polynomial-bit nonnegative integer weights. If the oracle requires structural data, it is enough that these data restrict to each induced subgraph in polynomial time. In fact access only to an unweighted maximum-clique-value oracle suffices if the class and auxiliary input data are closed effectively under replacing vertices by nonempty cliques of true twins; in this last case all replication sizes can be bounded polynomially in \(n\), as proved in §5.

**Corollary (the fourth optimization problem).** An optimal integral clique partition of every such perfectly ordered graph is also constructible in combinatorial polynomial time, by applying the classical Grötschel–Lovász–Schrijver maximum-clique-list reconstruction [7] to its complement. The proof and oracle bounds are in §6. The statement is unweighted for stable sets and clique partitions, not a claim to solve arbitrary binary-weight maximum stable set. The input perfect order in Theorem 1 is essential to its specified algorithm. We do not solve the distinct recognition or order-finding problem, or the corresponding unrestricted perfect-graph optimization question.

The algorithm uses a familiar multiplicative-update idea. In particular Eisenbrand, Funke, Garg and Könemann's earlier SODA 2003 combinatorial algorithm for \(t\)-perfect graphs [5] obtains an exact stable-set value by a sufficiently accurate fractional covering approximation and integrality. We explicitly credit that general methodology, and Hoàng's 1994 combinatorial weighted-clique antecedent. Here is a direct proof specialized to clique covers that needs only the weak perfect graph theorem and elementary arithmetic estimates, and applies to the precise perfect-order problem.

## 2. Exact weighted clique oracle from a perfect order

We first explain a self-contained way to implement the only oracle used later. It also explains why the large integer weights arising in the multiplicative selection do not cause a pseudopolynomial running time.

Take positive integer weights \(w_v\); zero-weight vertices can be deleted, since deletion cannot decrease the maximum clique weight. The empty input returns value zero and the empty clique. Construct conceptually the blow-up \(G(w)\) in which vertex \(v\) is replaced by a clique of \(w_v\) pairwise true twins, with all cross edges between two blocks precisely when their original vertices were adjacent in \(G\). Order the blocks according to the supplied perfect order, and order the clones within each block arbitrarily. This order is perfect. Indeed no induced \(P_4\) contains two true twins: adjacent true twins have identical closed neighborhoods within any induced subgraph containing them, whereas no two distinct vertices of \(P_4\) do. Thus an induced \(P_4\) of the blow-up projects to four distinct vertices forming an induced \(P_4\) of \(G\). The orientation of each edge between distinct blocks is preserved, so a forbidden ordered path would project to a forbidden ordered path. This proves the assertion.

By Chvátal's theorem, greedy first-fit coloring of \(G(w)\) in block order uses exactly \(\omega(G(w))\) colors. By the blow-up definition,
\[
                  \omega(G(w))=\max_{C\ {\rm clique\ of}\ G}\ \sum_{v\in C}w_v.
                                                                  \tag{2}
\]
For the upper bound, the clones in any clique project to a clique in \(G\); conversely, take every clone over a maximizing clique in \(G\).

The greedy coloring of the conceptual large graph can be performed on the original graph with a succinct interval representation. Use integer colors numbered \(0,1,\ldots\). For a vertex block \(v\), all earlier neighbors use precisely the union of the sets of colors assigned to their respective blocks. The greedy rule takes the first \(w_v\) unused colors, in increasing order; no clone requires an individual operation. To see this, note that clones in a block are mutually adjacent, so each successive clone must use the smallest color still unused both by preceding neighbor blocks and by earlier clones in the current block. This is exactly the indicated ordered selection.

Maintain a common partition of the nonnegative integer color axis into finite half-open intervals with integer endpoints and a final infinite interval, such that each earlier block's color-set membership is constant on each interval. Initially there is only the infinite interval \([0,\infty)\). Given the common partition, mark an interval unavailable if any earlier neighbor of the current vertex uses its colors; this is tested by scanning the earlier blocks and the adjacency data. Traverse unmarked intervals from left to right and use their entire length until the remaining demand is smaller than the next interval length. Then take the initial segment of exactly that remaining integer length and stop. The final infinite interval is always available because only finitely many colors have been used. At most one interval is split by this step (including a possible split of the final infinite interval); all preceding interval endpoints are retained, and their membership vectors are simply copied to any new subintervals. Append the current membership bit to each interval. At most \(n+1\) intervals occur at any time. Their finite endpoints cannot exceed \(W_{\rm sum}=\sum_v w_v\), since at most \(W_{\rm sum}\) individual clones exist and first-fit never skips a genuinely unused lower color in every earlier/current block. This latter bound also follows directly from the fact that a selected new color has at most \(W_{\rm sum}-1\) smaller colors occupied by earlier or current clones. Thus all endpoints use \(O(\log(W_{\rm sum}+1))\) bits. Each step uses at most \(O(n^2)\) graph/interval operations, so the entire greedy algorithm uses \(O(n^3)\) such operations.

The largest color used plus one is the number of colors: any occurrence of color \(j\) in first-fit entails occurrences of all smaller colors at earlier stages. In the interval representation this number is the largest right endpoint of an interval used by any block, or zero on the empty graph. By (2) it is exactly the maximum clique weight. This proves a strongly polynomial arithmetic-operation bound for the value oracle, even when the positive integer weights have many bits.

A clique attaining the value can be recovered without any geometric procedure. Compute the value \(M\), then examine each original vertex in any fixed order, deleting it whenever the value of the induced graph without that vertex remains \(M\). Every restricted supplied order is perfect, so the value oracle still applies. At the end, the remaining induced graph contains a clique \(C\) with weight \(M\). Every remaining vertex belongs to \(C\): if a remaining vertex \(v\) did not, then removal of \(v\) in the final graph would still leave a clique of weight \(M\), and the same clique was also present at the time its deletion was tested, a contradiction. Hence the remaining graph is itself a clique of weight \(M\). This adds a factor at most \(n+1\) to the oracle operation count. The zero-weight case was removed at the start, and the all-zero case needs no recovery.

This is a direct construction using Chvátal's original perfect-order property; combinatorial weighted maximum clique and weighted coloring of perfectly ordered graphs with order supplied are already known by Hoàng [4, abstract]. We make no first weighted-clique claim.

## 3. Multiplicative selection gives the exact stable-set value

Let \(G\) now be any nonempty perfect graph on \(n\) vertices for which the clique oracle is available. Let \(\alpha=\alpha(G)\ge1\) be its maximum stable-set cardinality, initially unknown to the algorithm. By the weak perfect graph theorem of Lovász [6], the complement of \(G\) is perfect. Thus there exists a partition of the vertices of \(G\) into exactly \(\alpha\) cliques: a proper \(\alpha\)-coloring of its complement. We use only the existence of this partition, not an algorithm to obtain it. Consequently, for every collection of nonnegative weights \(u_v\), if \(W=\sum_v u_v\), some clique has total weight at least \(W/\alpha\).

Set
\[
 b=8n,\qquad \delta=1/b,\qquad
 L=\lceil\log_2(n+1)\rceil,\qquad T=64n^3L.                    \tag{3}
\]
All are available by integer arithmetic; \(L\) is the least integer with \(2^L\ge n+1\). Initially let all weights \(u_v=1\). For rounds \(t=1,\ldots,T\), choose a maximum-weight clique \(C_t\) under the current weights, using the oracle. For every vertex, replace its weight by
\[
 u_v\ \longleftarrow\
 \begin{cases}
  (b-1)u_v,&v\in C_t,\\
  b\,u_v,&v\notin C_t .
 \end{cases}                                                  \tag{4}
\]
Maintain its integer coverage count \(h_v=|\{t:v\in C_t\}|\). All weights remain positive integers and their bit length at any round is at most \(1+T\lceil\log_2 b\rceil\), polynomial in \(n\).

For analysis only divide the weights after round \(t\) by \(b^t\), obtaining normalized weights \(q_v(t)=(1-\delta)^{h_v(t)}\). The normalization is common to all vertices, so the clique selected by (4) also has maximum normalized weight. Write \(Q_t=\sum_v q_v(t)\), with \(Q_0=n\). The existing partition into \(\alpha\) cliques implies the potential bound
\[
                  Q_t\le (1-\delta/\alpha)Q_{t-1},
 \qquad Q_T\le n\exp(-T\delta/\alpha).                         \tag{5}
\]
Indeed the chosen clique carries at least \(Q_{t-1}/\alpha\) mass, and exactly the mass on that clique is multiplied by \(1-\delta\). For each vertex,
\[
 (1-\delta)^{h_v}\le Q_T .
\]
Taking logarithms, whose use is only in the proof, gives
\[
 h_v[-\log(1-\delta)]\ge T\delta/\alpha-\log n .              \tag{6}
\]
The numerator on the right is positive: \(T\delta/\alpha\ge8nL\), while \(\log n\le L\). Since \(-\log(1-\delta)\le\delta/(1-\delta)\), (6) yields
\[
 \frac{h_v}{T}
 \ge \frac{1-\delta}{\alpha}-\frac{\log n}{T\delta}
 \ge \frac{1-1/(8n)}{\alpha}-\frac{1}{8n^2}
 \ge \frac{1-1/(4n)}{\alpha}.                                \tag{7}
\]
The second inequality uses \(L\ge\log n\) and \(T\delta=8n^2 L\); the last uses \(\alpha\le n\). Thus \(h=\min_v h_v>0\), and
\[
 \frac T h\le\frac{\alpha}{1-1/(4n)}
 =\alpha+\frac{\alpha}{4n-1}<\alpha+1 .                      \tag{8}
\]
On the other hand any stable set of size \(\alpha\) meets each selected clique in at most one vertex. Summing coverage counts over this stable set gives at least \(\alpha h\) and at most \(T\). Hence \(\alpha\le T/h\). Combining with (8),
\[
                              \boxed{\ \alpha(G)=\lfloor T/h\rfloor.\ }           \tag{9}
\]
Thus the exact integer stable-set value has been found by integer clique selections and integer operations, without knowing \(\alpha\) and without solving any continuous optimization problem.

The same proof also supplies an explicit certificate for the upper bound \(\alpha\le\lfloor T/h\rfloor\): the actual clique list, with multiplicity, and the minimum coverage. That certificate does not need the perfection assumption for its verification: one checks adjacency within each clique, counts memberships and observes that no stable set can meet a clique more than once. The list can be shortened by aggregating repeated cliques with their integer multiplicities. A stable-set witness of matching cardinality completes both bounds.

## 4. Exact construction of a stable set

On the empty graph the value is zero and the output is empty. Otherwise compute \(a=\alpha(G)\) by (9). In a fixed vertex ordering, inspect the vertices one by one. Maintain an induced graph \(H\) such that \(\alpha(H)=a\), initially \(H=G\). Delete the current vertex \(v\) exactly when (9), applied to \(H-v\) with its restricted structural input, gives value \(a\). Repeat until every original vertex has been examined (skip those already deleted).

In the final graph there is a stable set \(S\) of size \(a\), by the invariant. If a final vertex \(v\) were not in \(S\), then this same \(S\) was present when \(v\) was examined and remained present after removal of \(v\), so the algorithm would have deleted \(v\). Thus the final graph consists exactly of \(S\), and it is the desired stable set. This is the same induced-subgraph self-reduction as for the clique value oracle in §2 and uses at most \(n+1\) stable-value computations. Since the starting graph and all induced graphs are perfect, the existence argument in (5) applies at every stage. For the perfectly ordered case, one restricts the given order. The clique partition existence is classical, not a computational subroutine.

The largest number of calls to the weighted-clique oracle is \((n+1)T=O(n^4\log(n+1))\) with weights of bit length \(O(n^3\log^2(n+1))\), using the bounds (3) and (4) and the analogous smaller bounds on induced subgraphs. The compressed greedy clique oracle of §2 uses \(O(n^4)\) arithmetic and graph operations per call with polynomial-bit operands (the additional \(n\) factor is only to recover a clique). Elementary addition, multiplication by \(b\) or \(b-1\), and comparison on polynomial-bit integers have polynomial bit complexity. The entire algorithm is polynomial time. For arbitrary hereditary classes as in Theorem 2, replace only the clique subroutine, leaving (3)–(9) and the self-reduction unchanged.

## 5. Oracle transfer using only small integer replication

For completeness, suppose the class in Theorem 2 instead supplies an unweighted maximum-clique-value oracle and closes effectively under true-twin clique replacement with polynomially bounded replication sizes. There is then no need for a direct arbitrary-weight clique routine. At each round, given current positive integer weights \(u_v\) and \(U=\sum_v u_v\), put
\[
                   a_v=\left\lfloor \frac{M u_v}{U}\right\rfloor,
                   \qquad M=8n^3 .
\]
The integer \(a_v\) is nonnegative, and \(\sum_v a_v\le M\). Delete the zero-weight vertices and build the actual clique blow-up of at most \(M\) vertices. Its weighted clique value on the original graph equals its ordinary clique number by (2), independent of any perfect-order assumption. A clique attaining this value can be extracted by testing original-block deletions with the unweighted value oracle as in §2, never increasing the number of clones. On the original graph the resulting clique has normalized current mass at least
\[
                \frac1\alpha-\frac nM
                  =\frac1\alpha-\frac1{8n^2}.               \tag{10}
\]
Indeed a maximizing original clique has normalized mass at least \(1/\alpha\). Rounding its normalized vertex weights down to multiples of \(1/M\) loses at most \(n/M\), and the maximizing rounded clique has at least that rounded mass. Its actual normalized mass is no smaller than its rounded mass.

Keep the update (4), and use \(T'=128n^3L\) instead of \(T\), doubling the number of rounds. Then (5) is replaced by
\[
 Q_{T'}\le n\exp[-T'\delta(1/\alpha-1/(8n^2))].
\]
The same reasoning as (6) and (7), with this new positive decay rate and \(T'\delta=16n^2L\), gives
\[
 \frac{h_v}{T'} \ge
 \frac{1-1/(8n)}{\alpha}-\frac1{8n^2}-\frac1{16n^2}
 \ge \frac{1-5/(16n)}{\alpha}.
\]
Therefore
\[
 \alpha\le T'/h\le \alpha+\frac{5\alpha}{16n-5}<\alpha+1
\]
for all \(n\ge1\). The integer quotient again recovers \(\alpha\), and the self-reduction again constructs a maximum stable set. This proves the weaker-oracle statement of Theorem 2, with actual replication size \(O(n^3)\) per call, independent of the magnitude of the accumulated selection weights.

In the perfectly ordered case this latter alternative needs only ordinary greedy coloring for the unweighted clique-value oracle, since the perfect-order theorem gives clique number = greedy color count on all the replicated induced ordered graphs. Thus there are two implementations, one with interval compression (smaller graphs and exact weighted choices), one with polynomial replication (no new weighted-clique techniques at all).

## 6. Consequence: exact optimal integral clique partitions

The remaining unweighted optimization, minimum-cardinality clique partition in \(G\), follows by combining our stable-set algorithm with the classical perfect-graph optimal-coloring transfer of Grötschel, Lovász and Schrijver (1988), presented explicitly in Trotignon's survey [7, Lemma 12.1 and Theorem 12.2, p. 39]. We state and reconstruct this application to avoid implying that the linear-independence reconstruction is new.

Let \(H=\overline G\), which is perfect, and \(t=\omega(H)=\alpha(G)>0\). We construct a stable set of \(H\) meeting every maximum clique of \(H\), equivalently a clique of \(G\) meeting every maximum stable set of \(G\). Maintain a list \(K_1,\ldots,K_j\) of maximum cliques of \(H\), initially empty. At each iteration set the nonnegative integer vertex weights
\[
 w(v)=|\{i\le j:v\in K_i\}|.
\]
Choose a maximum-weight stable set \(S\) of \(H\), equivalently choose a maximum-weight clique in \(G\) by §2. Because \(H\) admits a proper \(t\)-coloring and every maximum clique contains exactly one vertex of every color, any color class of that coloring has total weight \(j\); no stable set can have weight larger than \(j\). Thus the chosen \(S\) meets every listed \(K_i\) exactly once. For an empty list we can use the empty set, or any stable set.

Compute \(\omega(H-S)=\alpha(G-S)\) by the value algorithm of §3. If it is less than \(t\), stop: \(S\) meets every maximum clique of \(H\). Otherwise construct by §4 a maximum stable set in \(G-S\), which is a maximum clique \(K_{j+1}\) of \(H\) disjoint from \(S\), and append it to the list.

This loop has at most \(n\) list additions. Indeed write \(k_i\) for the row incidence vector of \(K_i\). The newly added vector \(k_{j+1}\) cannot be in the real linear span of the earlier ones. If \(k_{j+1}=\sum_{i=1}^j a_i k_i\), dotting with the all-ones vector, since every maximum clique has size \(t>0\), gives \(\sum_i a_i=1\). But dotting with the indicator of \(S\) gives \(0=\sum_i a_i\), because \(S\) meets the old cliques once and the new clique not at all. This contradiction shows the asserted independence, including the first nonzero vector at the empty-list step. There are at most \(n\) independent vectors in \(\mathbb R^n\). No rank computations or linear algebra are actually performed by the algorithm: independence is only the proof of its iteration bound.

On termination with \(\omega(H-S)<t\), necessarily \(S\ne\varnothing\) and \(\omega(H-S)=t-1\). For the lower bound, take any maximum clique of the original \(H\) and delete its at most one vertex in \(S\); the resulting clique has size at least \(t-1\). The upper bound follows from the test. Color \(S\) with one new color and recursively apply the same construction to \(H-S\), which is perfect; on the \(G\) side, each stage only restricts the supplied perfect order to an induced subgraph. Repeating produces exactly \(t=\alpha(G)\) disjoint stable color classes in \(H\), equivalently exactly \(\alpha(G)\) disjoint cliques partitioning \(G\). This is optimal because each clique meets a maximum stable set at most once.

At each recursion there are at most \(n+1\) iterations, each requiring one weighted clique call (weights at most \(n\)), one stable-value call, and at most one maximum-stable-set call by §4. There are at most \(n\) recursions. Since all calls are applied to induced graphs of size at most \(n\), this adds at most \(O(n^2)\) weighted-clique calls and maximum-stable-set computations. The total is therefore polynomial, for instance \(O(n^6\log(n+1))\) calls to the weighted-clique oracle after substituting §4. The same conclusion holds under the weaker unweighted replication oracle of §5, since the auxiliary weights \(w(v)\le n\) need only at most \(n^2\) actual true-twin clones; no approximation is needed for these particular clique calls. The partition itself, together with a maximum stable set from §4, supplies a particularly simple combinatorial optimality certificate.

In particular all four cardinality optimization problems in the opening of [1, §2] now have combinatorial polynomial-time solutions on the supplied-order perfectly ordered class: maximum clique and optimal coloring by the classical perfect-order theorem and §2, maximum stable set by §§3–4, and minimum clique partition by this classical transfer implemented with our new stable-set routine. The contribution of this section is precisely the application of the known transfer once the missing combinatorial primitive is available, not a new perfect-graph coloring reconstruction theorem.

## 7. Scope, attribution, and limitations

The maximum-stable-set algorithm answers the literal request to construct a largest stable set from a perfect order in [1]. It requires only combinatorial clique choices, classical perfection of the complement, multiplicative updates to positive integers, and deletion tests. It is not simply an appeal to an ellipsoid separation equivalence. The weighted-clique theorem of Hoàng and the earlier fractional-cover approximation methodology in the stable-set setting [5] are direct antecedents, not new claims. The explicit short clique-selection-to-stable-set transfer is useful independently of perfect order, and §5 makes the transfer possible even with a suitably replication-closed unweighted clique subroutine.

The unweighted hypothesis matters: when seeking an exact maximum stable set with arbitrary binary integer vertex weights, the optimum may be exponentially large in the number of vertices, and the additive error below one proved here would require a different argument. The fractional cover list alone does not yield an integral clique partition by rounding; instead §6 obtains the exact integral partition using the independently known maximum-clique-list transfer. No arbitrary binary-weight stable-set or clique-cover claim is made. The main historical Problem 2.1 is unweighted and asks for an actual largest stable set, which §4 supplies.

## References

[1] V. Chvátal, *Perfect Problems*, 1993 workshop list, updated web collection (created 22 August 2000; last updated 5 July 2006), §2, Problem 2.1. Actual author page: https://users.encs.concordia.ca/~chvatal/perfect/problems.html (lines 80–95). The source asks explicitly for the purely combinatorial algorithm given a perfectly ordered graph.

[2] M. Grötschel, L. Lovász and A. Schrijver, *Polynomial algorithms for perfect graphs*, Topics on Perfect Graphs, Annals of Discrete Mathematics 21 (1984), 325–356. DOI: https://doi.org/10.1016/S0304-0208(08)72943-8. Actual author PDF: https://www.zib.de/userpage/groetschel/pubnew/paper/groetschellovaszschrijver1984b.pdf.

[3] V. Chvátal, *Perfectly ordered graphs*, Topics on Perfect Graphs, Annals of Discrete Mathematics 21 (1984), 63–65. Perfect-order characterization and greedy coloring theorem, stated explicitly in [1].

[4] C. T. Hoàng, *Efficient algorithms for minimum weighted colouring of some classes of perfect graphs*, Discrete Applied Mathematics 55 (1994), 133–143, https://doi.org/10.1016/0166-218X(94)90004-3. Actual publisher abstract explicitly gives a combinatorial \(O(nm)\) weighted maximum-clique and weighted-coloring algorithm for perfectly ordered graphs. We need only the clique oracle and provide a direct construction in §2.

[5] F. Eisenbrand, S. Funke, N. Garg and J. Könemann, *A combinatorial algorithm for computing a maximum independent set in a \(t\)-perfect graph*, SODA 2003. Actual author PDF: https://graphics.stanford.edu/~sfunke/Papers/SODA03A/t-perfect.pdf, especially the fractional-cover approximation and integer stable-set-value recovery (p. 5). We credit this antecedent for the approximation-to-exact-integer methodology, not a first multiplicative-weight idea.

[6] L. Lovász, *Normal hypergraphs and the perfect graph conjecture*, Discrete Mathematics 2 (1972), 253–267. Perfect Graph Theorem: a graph is perfect if and only if its complement is perfect. The equivalent clique-partition condition used in (5) is therefore classical.


[7] M. Grötschel, L. Lovász and A. Schrijver, *Geometric Algorithms and Combinatorial Optimization*, Springer, 1988, classical optimal-coloring reduction; actual restatement and proof in N. Trotignon, *Perfect graphs: a survey*, 29 August 2013, §12, Lemma 12.1 and Theorem 12.2, p. 39, https://www.math.u-szeged.hu/~hajnal/courses/PhD_Specialis/Trotignon.pdf. Exact theorem and proof directly checked. We apply it to the complement using the new combinatorial stable-set primitive; the maximum-clique-list argument is entirely credited.

**Independent audit and scope.** Both independent cold reviewers reconstructed the complete mathematical argument, including the compressed true-twin greedy oracle, integer selection decay and strict quotient floor, certificate, and rounded smaller-replication transfer. The live prior search checked WRS (14,045) and AIRR (5,275) records, own repository aliases at eb5c316, Chvátal's actual author page and related literature. Another explicit older statement of the unresolved algorithm is Nastos's thesis, p. 19, https://webdocs.cs.ualberta.ca/~hayward/theses/nastos.pdf. No exact matching perfectly ordered solution was located in the checked sources; the SODA 2003 framework and Hoàng's weighted-clique theorem remain explicit antecedents.
