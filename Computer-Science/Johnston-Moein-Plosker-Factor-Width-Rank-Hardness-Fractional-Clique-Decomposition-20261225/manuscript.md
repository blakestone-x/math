# Factor-width rank: exact fractional clique characterization and sharp fixed-width computational hardness, on positive definite integer matrices with supplied rational sparse Gram factors

**Independently audited research manuscript, 25 December 2026.** Johnston–Moein–Plosker, *The Factor Width Rank of a Matrix* (LAA 716, 2025, 32–59, [arXiv:2405.11556v2](https://arxiv.org/abs/2405.11556), [doi:10.1016/j.laa.2025.03.016](https://doi.org/10.1016/j.laa.2025.03.016)), study the minimum number of sparse rank-one PSD terms in factor-width decompositions and connect their rank to graph clique-covering numbers (Definition 4, Proposition 7). Shaked-Monderer, *On factor-width ranks*, LAA 752 (2027),308–331, electronically 2026, [doi:10.1016/j.laa.2026.09.011](https://doi.org/10.1016/j.laa.2026.09.011), already determines the factor-width-2 rank for all width-2 matrices. The present contribution is an exact canonical weighted-partition identity and computational hardness for every fixed width \(k\ge3\), even on positive definite integer inputs with an explicit rational sparse Gram certificate. We include an elementary proof of the known width-2 formula for completeness, with no novelty claim for that case. This paper concerns the minimum number of terms for a fixed support-size bound, not the distinct problem of computing the support-size bound itself (factor width).

## 1. Definitions and statements

For a Hermitian positive semidefinite matrix \(A\) and \(F=\mathbb R\) or \(\mathbb C\), define
\[
 \operatorname{frank}_{k,F}(A)=\min\left\{r:
 A=\sum_{j=1}^{r} x_jx_j^*,\quad x_j\in F^n,\quad
 |\operatorname{supp}(x_j)|\le k\right\}, \tag{1}
\]
with value \(+\infty\) if there is no such factorization, and rank zero for the zero matrix. For \(F=\mathbb R\) the input is real symmetric. Factor width is the least \(k\) for which (1) is finite. Ordinary matrix rank is a lower bound on every finite factor-width rank. The number of terms in (1) is not bounded by \(k\).

Let \(G\) be a finite simple undirected graph on \(n\) vertices, \(D_G\) its diagonal degree matrix, \(A_G\) its adjacency matrix. For \(k\ge2\), put
\[
 M_k(G)=\frac{1}{k-1}D_G+A_G. \tag{2}
\]
A fractional edge decomposition into \(K_k\)'s means numbers \(w_C\ge0\) for each \(k\)-clique \(C\) of \(G\) with
\[
 \sum_{C\ni e}w_C=1\quad\text{for every }e\in E(G). \tag{3}
\]
All cliques in (3) must lie inside \(G\), unlike the covering convention which allows a \(k\)-clique covering set to contain some nonedges of \(G\). Write \(\sigma_k(G)\) for the minimum number of positive weights in (3) if feasible, and \(+\infty\) otherwise.

**Theorem 1 (canonical exact formula).** For every simple graph \(G\) and \(k\ge2\), \(M_k(G)\) has factor width at most \(k\) if and only if (3) is feasible. Whenever so, it is PSD and
\[
 \operatorname{frank}_{k,\mathbb C}(M_k(G))=
 \operatorname{frank}_{k,\mathbb R}(M_k(G))=\sigma_k(G). \tag{4}
\]
The definitions can equivalently extend (1) to all symmetric matrices by declaring the rank infinite if infeasible. If \(G\) has an edge and the factorization exists, its factor width is exactly \(k\). Moreover,
\[
 \sigma_k(G)\ge \frac{|E(G)|}{\binom{k}{2}},
 \quad
 \sigma_k(G)=\frac{|E(G)|}{\binom{k}{2}}
 \iff G\text{ admits an edge partition into copies of }K_k. \tag{5}
\]
The empty-edge case has \(M_k(G)=0\), with both sides zero.

**Theorem 2 (all fixed widths \(k\ge3\)).** For each fixed integer \(k\ge3\), even on inputs consisting of an integer symmetric positive definite matrix of exact factor width \(k\), a supplied explicit nonnegative rational Gram factor with each column supported on at most \(k\) coordinates, and an integer \(r\), deciding whether \(\operatorname{frank}_{k,\mathbb R}(A)\le r\) is NP-hard. So is the analogous problem over complex vectors. On the concrete scaled canonical subclass
\[
 A=(k-1)^2 M_k(G), \tag{6}
\]
with the same supplied-certificate and PD restrictions, the real and complex decision problems coincide and are NP-complete. This is true even with threshold \(r=|E(G)|/\binom{k}{2}\) an integer, and with a rational answer witness on every yes-instance at that threshold. We do not assert that the general factor-width rank decision problem lies in NP. It is in \(\exists\mathbb R\) for rational real data (and rational real/imaginary encoded complex data), including when an arbitrary valid supplied certificate is part of the input.

**Corollary 3 (fixed-width dichotomy).** With a valid sparse factor supplied, exact factor-width rank is polynomial-time computable for \(k=1,2\) and is NP-hard for every fixed \(k\ge3\). For real rational inputs at \(k=2\), the supplied-factor promise can be removed: membership in width two can be recognized by rational PSD testing of the comparison matrix, and otherwise the rank is infinite. The \(k=2\) answer is credited to Shaked-Monderer [2]; we give a short proof for use in the dichotomy.

## 2. Equality in the support-size trace inequality

The rank-one PSD matrix \(xx^*\) with at most \(k\) nonzero coordinates satisfies
\[
 {\bf1}^*xx^*{\bf1}
   =\left|\sum_i x_i\right|^2\le
      |\operatorname{supp}(x)|\,\|x\|^2
      \le k\,\operatorname{tr}(xx^*). \tag{7}
\]
When \(x\ne0\), equality in the last overall inequality holds precisely if the support has size exactly \(k\) and all its nonzero coordinates are equal to a single nonzero scalar \(\alpha\in F\). This is just the equality condition in Cauchy–Schwarz over its support, and includes the complex phase.

For \(m=|E(G)|\), (2) gives
\[
 \operatorname{tr}M_k(G)=\frac{2m}{k-1},\qquad
 {\bf1}^{\mathsf T}M_k(G){\bf1}=
 \frac{2m}{k-1}+2m=k\operatorname{tr}M_k(G). \tag{8}
\]
Suppose \(M_k(G)\) has any factor-width-\(k\) decomposition. Each summand has nonnegative deficit in (7); their sum has deficit zero by (8). Therefore *every* nonzero summand is \(|\alpha_j|^2{\bf1}_{C_j}{\bf1}_{C_j}^{\mathsf T}\) for an exactly \(k\)-element set \(C_j\). In particular all summands are entrywise nonnegative, even when the problem allows signed or complex vectors. No cancellation at zeros is possible. Because \(M_k(G)\) has zero entries at the nonedges of \(G\), each \(C_j\) must be a clique of \(G\). Reading its edge entries shows that
\[
 w_C=\sum_{j:C_j=C}|\alpha_j|^2
\]
satisfies (3). The number of positive distinct weights is at most the number of summands, and multiple copies of a clique may be merged in a real or complex decomposition, using vector \(\sqrt{w_C}{\bf1}_C\).

Conversely any weights satisfying (3) give the required edge entries of \(M_k(G)\) by the sum
\[
 \sum_{C} w_C{\bf1}_C{\bf1}_C^{\mathsf T}.
\]
To check the diagonal at vertex \(i\), sum (3) over all edges incident to \(i\); each clique containing \(i\) is counted \(k-1\) times. Thus \((k-1)\sum_{C\ni i}w_C=\deg(i)\), exactly the diagonal in (2). This is a real rank-one sparse Gram decomposition with one term per positive weight, so gives PSD as well. The two directions prove (4) and the membership equivalence. If the graph has an edge, at least one nonzero summand is necessary, and it must have support exactly \(k\) by (7)–(8); consequently the factor width is \(k\).

Every nonempty \(k\)-clique contains at least one edge and each weight on it is at most 1 by (3). Summing (3) over all edges gives
\[
 \sum_C w_C=\frac{m}{\binom{k}{2}}. \tag{9}
\]
The support size is at least this sum; equality requires every positive weight to be exactly 1 and gives an edge-disjoint clique partition. Conversely such a partition supplies weights 1. This proves (5). If the total on the right is not integral, there is no decomposition attaining equality (and no integral partition).

Equation (4) is stronger than the known general support-covering bound [1, Proposition 7] on this explicit matrix family. In [1, Definition 4], covering \(k\)-cliques may contain nonedges of \(G\), and no unit-capacity edge equation is imposed. Here the trace equality forces identical scalar coordinates and excludes such nonedges, obtaining exact fractional partition support rather than a general lower bound. We do not claim that (4) applies to arbitrary matrices with graph \(G\).

## 3. A fixed full-rank graph gadget for each \(k\ge3\)

We provide a direct finite construction to ensure positive definiteness in the reduction, rather than assuming the canonical graph matrix from arbitrary input is PSD.

Fix \(k\ge3\). Choose any prime integer \(v>2^k+1\) and let
\[
 B=\{1,2,4,\ldots,2^{k-1}\}\subset\mathbb Z_v.
\]
The \(k(k-1)\) ordered nonzero differences of distinct elements of \(B\) are all distinct modulo \(v\). Indeed, among positive integer differences, \(2^j-2^i=2^i(2^{j-i}-1)\) for \(j>i\); the factor in parentheses is odd, so the two-adic valuation identifies \(i\), and the remaining odd factor identifies \(j\). Positive and negative differences cannot agree modulo \(v\), since their absolute values are at most \(2^{k-1}-1\) and \(v>2^k\); same-sign differences also have distinct residues.

Let \(H=H_k\) have vertex set \(\mathbb Z_v\) and edge set the union of all complete graphs on \(B+t\), \(t\in\mathbb Z_v\). These cliques have pairwise disjoint edge sets: if an ordered distinct pair \((a,b)\) belongs to \(B+t\) and \(B+t'\), its difference \(b-a\) determines the unique ordered pair in \(B\), hence determines its translation. The translates therefore also have distinct vertex sets. There are exactly \(v\) specified cliques, giving an integral \(K_k\) edge decomposition of \(H\), and every vertex lies in exactly \(k\) of them (for every \(b\in B\), a unique \(t\) sends it to the chosen vertex).

Let \(C\) be the \(v\times v\) incidence matrix whose column \(t\) is \({\bf1}_{B+t}\). It is circulant, and
\[
 CC^{\mathsf T}=M_k(H),
\]
since an edge appears in exactly one column, a nonedge in none, and every vertex in \(k\) columns. In particular its ordinary diagonal is \(k\). Its Fourier eigenvalues, up to the choice of sign of Fourier index, are
\[
 f(\omega^\ell),\qquad f(z)=\sum_{b\in B}z^b,\quad
 \omega=e^{2\pi i/v},\quad0\le\ell<v.
\]
For \(\ell=0\) this is \(k\ne0\). For every \(\ell\ne0\), the number \(\omega^\ell\) has minimal polynomial \(1+z+\cdots+z^{v-1}\) over \(\mathbb Q\), since \(v\) is prime. The nonzero rational polynomial \(f\) has degree \(2^{k-1}<v-1\) and hence cannot vanish there. Thus \(C\) is nonsingular over \(\mathbb C\), and \(M_k(H)\) is positive definite over \(\mathbb R\) and \(\mathbb C\).

For a fixed \(k\) the graph, incidence certificate, and any one root vertex of \(H\) are constants. One may compute them by a finite prime search independent of the input size. No growing design-existence theorem or uniform-in-\(k\) algorithm is required.

## 4. Preserving clique decomposition while enforcing positive definiteness

Given an arbitrary graph \(G\), make a graph \(\widetilde G\) by adjoining to each original vertex \(i\) a copy of \(H_k\), identifying only its root with \(i\); all other vertices of distinct copies are disjoint and have no edges to the original graph outside their own copy.

Every \(K_k\) in \(\widetilde G\) lies entirely in the original graph or entirely in one gadget. To see this, any clique containing a private gadget vertex has every other vertex in that copy including its root, since the private vertex has no neighbors elsewhere. A clique not containing any private gadget vertex consists solely of original vertices. In particular, the edge set is a disjoint union of the original part and the gadget parts, with no mixed \(K_k\)'s. Thus
\[
 G\text{ has an integral }K_k\text{ edge decomposition}
 \iff \widetilde G\text{ has one}. \tag{10}
\]
The forward implication uses the explicit decompositions of the gadgets. The reverse implication restricts the cliques to edges of the original graph. The same equivalence holds for fractional decompositions.

The degree and adjacency contributions add exactly, so \(M_k(\widetilde G)\) is the sum of the embedded \(M_k(G)\) and of the embedded gadget matrices. Whenever (3) is feasible for the original graph, \(M_k(G)\succeq0\) by Theorem 1. Each embedded gadget is PSD and positive definite on every coordinate of its own vertex set. Every vertex of \(\widetilde G\) belongs to at least one such vertex set, including each original vertex. Therefore for every nonzero vector \(x\) there is some gadget on whose coordinate set the restriction is nonzero, with strictly positive gadget quadratic form; the other terms are nonnegative. This proves \(M_k(\widetilde G)\succ0\).

The size is \(v n\) vertices and \(m+n v\binom{k}{2}\) edges, linear in \(n+m\) for fixed \(k\). Thus both integer/exact rational bit length and construction time are polynomial.

## 5. Polynomial-time supplied rational certificate, including on no-instances

Holyer [3] proves that for every fixed \(k\ge3\) deciding whether a graph has an edge partition into \(K_k\)'s is NP-complete. We reduce this exact unweighted graph problem to the decision query in Theorem 2, preserving a strong promised input class.

Given graph \(G\), first check the elementary necessary divisibility condition \(\binom{k}{2}\mid |E(G)|\) and the feasibility of (3) by rational linear programming. The latter program has at most \(\binom{n}{k}=O(n^k)\) variables and one equation per edge, with 0/1 coefficients. For fixed \(k\) this is polynomial-time in the graph size. One can obtain a rational feasible point with polynomial bit complexity, for instance by returning a rational basic feasible point in the bounded polytope of solutions (every clique is nonempty and every weight lies in \([0,1]\)). If either necessary test fails, \(G\) definitely has no integral edge decomposition.

Handle that branch by returning a fixed, valid PD no-instance of the scaled canonical matrix problem independent of \(G\). One such graph \(G_{\rm no}\) is a disjoint union of \(\binom{k}{2}\) copies of \(K_{k+1}\). Every copy has fractional decomposition with weight \(1/(k-1)\) on each of its \(k+1\) \(k\)-cliques, since each edge belongs to \(k-1\) of these cliques. Its matrix in (2) is
\[
 (k/(k-1)-1)I_{k+1}+J_{k+1}
\]
and hence PD. But every vertex has degree \(k\) not divisible by \(k-1\) for \(k\ge3\), so no component has an integral decomposition. The whole disjoint union has edge count divisible by \(\binom{k}{2}\) by its number of copies. Thus the saturation threshold is an integer and gives a certified no-instance by (5). It has the rational sparse certificate constructed below. For an empty input graph, return a fixed yes-instance such as \(H_k\) from §3 to maintain the nonzero exact-width promise.

In the remaining branch \(G\) has at least one vertex, divisibility holds, and a feasible rational fractional decomposition has been found. Make \(\widetilde G\) as in §4. The fractional graph solution together with the specified integral gadget clique partitions gives a rational fractional decomposition of \(\widetilde G\). Its canonical matrix is PD, and its scaled version \(A\) in (6) is integer PD: the diagonal is \((k-1)\deg(i)\) and each offdiagonal is either zero or the integer \((k-1)^2\). It has at least one edge and exact factor width \(k\).

Even if a rational weight \(w_C\) is not a rational square, a rational nonnegative Gram certificate can be computed directly with polynomially many columns and polynomial bit length, as follows. Write each positive weight \(a/b\) in lowest terms with positive integers \(a,b\), and expand the integer \(ab=\sum_{\ell\in L}2^\ell\) in binary. For even \(\ell\), represent \(2^\ell=(2^{\ell/2})^2\); for odd \(\ell\), represent \(2^\ell=2(2^{(\ell-1)/2})^2\). This expresses \(ab\) as a sum of at most \(2(1+\lfloor\log_2 ab\rfloor)\) explicitly known nonnegative integer squares. Dividing each square root by \(b\) represents \(w_C\) as a sum of that many rational squares. Apply this to the clique vector, multiplying each square root by \(k-1\) for the scaled matrix (6). The resulting rational columns have support size exactly \(k\), are entrywise nonnegative, and their Gram equals \(A\). The algorithm requires no integer factorization or search for a minimal sum-of-squares representation, and has polynomial bit complexity due to the LP weight size. The gadget weights are just 1 and receive one column each. In particular the matrix and a valid certificate are available even when there is no integral partition.

Choose the target width count
\[
 r=\frac{|E(\widetilde G)|}{\binom{k}{2}}. \tag{11}
\]
It is an integer since the first test ensured divisibility for \(G\), and gadget edge counts are each exactly \(v\binom{k}{2}\). Scaling by the positive square factor \((k-1)^2\) preserves factor-width ranks over both real and complex fields. Equations (5) and (10) now give
\[
 \operatorname{frank}_{k,F}(A)\le r
 \iff G\text{ has an integral }K_k\text{ decomposition},
 \qquad F=\mathbb R,\mathbb C. \tag{12}
\]
Here “\(\le r\)” is equivalent to equality because the canonical lower bound is \(r\). This proves NP-hardness while retaining all promises. In a yes-instance the actual rank-achieving columns are the \((k-1)\)-times clique indicator vectors of an integral partition, so are integral, a stronger conclusion than just rational existence. This is useful even if one defines an alternative rank using only rational real entries: the lower bound stronger than any such restricted rank is the same, and integral witnesses suffice at the hardness threshold. We do not assert that unrestricted rational factor-width rank always equals real rank off that threshold.

There is also NP membership for the scaled canonical decision class with arbitrary threshold \(r\), not just saturation. From the graph pattern and diagonal, recognize the canonical scaled form in polynomial time. Verify positive definiteness and the explicitly supplied rational sparse Gram certificate by rational operations. A certificate of \(\operatorname{frank}_{k,\mathbb R}(A)\le r\) can then consist of at most \(r\) \(k\)-cliques with weights of polynomial bit complexity satisfying (3), by (4). If some possibly irrational feasible weights use at most \(r\) supports, the linear system restricted to these supports has a rational basic feasible solution of polynomial bit size, possibly using fewer supports. The rational certificate lists these cliques and weights; checking (3) is polynomial. One can cap \(r\) by \(\binom nk\) for this class, including binary input thresholds, since there are at most that many supports. The same certificate works for the complex rank by (4). Thus the canonical language (with invalid certificates or wrong inputs rejected) is NP-complete. At saturation one may simply verify the edge partition.

For general rational symmetric or Hermitian matrices of order \(n\), no NP membership is being asserted here. General fixed-\(k\) rank decision is in \(\exists\mathbb R\): use Gram equations in real variables or in separate real and imaginary parts; encode the support cardinality bound by binary indicator variables \(z_{ij}\in\{0,1\}\) with \((1-z_{ij})x_{ij}=0\) (and its counterpart for imaginary part) and \(\sum_i z_{ij}\le k\). The requested number of terms can be capped at \(n^2\) by conic Carathéodory in the real vector space of Hermitian matrices generated by the allowed rank-one matrices (real-symmetric dimension is \(n(n+1)/2\)). Padding zeros is harmless. Binary-encoded thresholds therefore produce polynomial-size existential real formulas even for very large values. If the supplied-certificate promise is part of the problem, its validity and ordinary PSD/PD condition can be checked directly on rational input.

## 6. Width one and two: known formula, self-contained proof

For \(k=1\), feasibility means a nonnegative diagonal matrix and the rank is its number of positive diagonal entries. For \(k=2\), let \(M\) be a real symmetric or complex Hermitian matrix with factor width at most 2 and let \(G(M)\) have edge \(\{i,j\}\) precisely when \(M_{ij}\ne0\), \(i\ne j\). Write \(M_Q\) for the principal block on a connected component \(Q\) of this graph, and \(m_Q\) for the edge count of that component. The known formula is
\[
 \operatorname{frank}_{2,F}(M)=
 \sum_Q \max\{\operatorname{rank}(M_Q),m_Q\}. \tag{13}
\]
We prove it to clarify the polynomial-time side of the dichotomy. Shaked-Monderer [2] already determines the width-2 rank in all cases; no novelty is claimed for (13) or the formula's tractability.

First, within a width-two decomposition, aggregate all vectors with a given pair support \(\{i,j\}\) into the corresponding positive semidefinite 2-by-2 block. Every offdiagonal \(M_{ij}\ne0\) then has a block with diagonal allocations \(a_{ij}>0,a_{ji}>0\) satisfying \(a_{ij}a_{ji}\ge |M_{ij}|^2\). If \(M_{ij}=0\), the aggregate simply contributes diagonal mass and can be moved to single-coordinate terms. For a nonzero edge reduce one allocation if necessary to make \(a_{ij}a_{ji}=|M_{ij}|^2\) and transfer any leftover to the diagonal. For example keep \(a_{ij}\) and replace \(a_{ji}\) by \(|M_{ij}|^2/a_{ij}\). Then the edge block is rank one with the correct complex phase and its two diagonal allocations. This yields positive allocations \(x_{ij}\) with
\[
 x_{ij}x_{ji}=|M_{ij}|^2,\qquad
 s_i:=M_{ii}-\sum_{j:\{i,j\}\in E}x_{ij}\ge0. \tag{14}
\]
The slack is just remaining single-coordinate mass. In particular an edge always needs at least one vector on that exact pair, and ordinary rank is always a lower bound.

For any connected non-tree component, choose one cycle and one distinguished vertex on it. Using a spanning tree rooted at this vertex, process other vertices in reverse tree order. At vertex \(i\), increase \(x_{ij}\) on its edge to its parent \(j\) by precisely the current slack \(s_i\), and decrease the opposite \(x_{ji}\) to maintain the fixed pair product in (14). All allocations remain positive and the slack at \(i\) becomes zero while the parent's slack increases. All other vertices are unchanged. Repeat to transfer all slack into the chosen cycle vertex, called \(v_0\).

Write the cycle \(v_0,v_1,\ldots,v_{b-1},v_0\). Leave all allocations on non-cycle edges fixed. Increase the allocation at \(v_0\) on edge \(v_0v_1\) by a continuously varying parameter \(\delta\ge0\). To maintain the pair product, the opposite allocation at \(v_1\) decreases. Increase the allocation at \(v_1\) on edge \(v_1v_2\) by that decrease to preserve its total. Its opposite allocation at \(v_2\) decreases. Continue around the cycle, so every vertex other than \(v_0\) keeps exactly its old total. At \(v_0\) the final incoming allocation (opposite the one increased at \(v_{b-1}\)) decreases but stays positive. The net change in the sum at \(v_0\) is a continuous function of \(\delta\), starts at zero, and is at least \(\delta\) minus the original value of this incoming allocation. It therefore tends to \(+\infty\). By the intermediate value theorem choose \(\delta\) so that precisely its original slack is absorbed; when the slack is zero, take \(\delta=0\). No other slack is created. We now have one rank-one term per edge and no diagonal slack, so the width-2 rank of this component is \(m_Q\). For a connected non-tree graph \(m_Q\ge |Q|\ge\operatorname{rank}(M_Q)\), hence agrees with (13).

For a connected tree component with at least two vertices, perform PSD Cholesky elimination one leaf at a time. At a leaf \(i\) with surviving neighbor \(j\), positive semidefiniteness and the nonzero edge imply the diagonal \(M_{ii}>0\). The column on this pair with leaf entry \(\sqrt{M_{ii}}\) and neighbor entry \(\overline{M_{ij}}/\sqrt{M_{ii}}\) has the required edge entry and exactly the leaf diagonal. Subtract its outer product and eliminate the leaf. The remaining matrix is PSD by Schur complement, has the same surviving edge pattern, and its rank is one less than that of the current matrix. Inductively, at the final isolated root its remaining nonnegative diagonal is represented by one vector if positive, none if zero. All columns have width at most 2 and exactly ordinary rank columns were used. Here the number of edges is \(|Q|-1\), and the elimination certifies \(\operatorname{rank}(M_Q)\ge |Q|-1\). Again (13) results. For an isolated vertex its diagonal is represented if positive and omitted if zero, giving exactly its rank.

The constructed componentwise decompositions give the upper bound in (13). For the reverse bound, even a factorization that uses vectors crossing distinct components could only have such a vector supported on at most two coordinates, one in each component. Since all cross-block entries are zero, any such vectors may cancel offdiagonal entries but cannot contribute a nonzero offdiagonal to either component. More directly, for each non-tree component each of its \(m_Q\) nonzero edges needs at least one distinct term supported on that exact edge. For a tree with at least two vertices each of its \(m_Q=|Q|-1\) edges also needs a distinct term, and if it is full rank one additional column involving this component is necessary. One must ensure that a single cross-component term cannot count for two such additional columns and artificially lower total. This follows by aggregating as above: every group of cross-component vectors on a fixed pair has net offdiagonal zero and hence a diagonal PSD block. If this aggregate has both diagonal entries positive, it has ordinary rank 2 and must have arisen from at least two original terms. Replace it by at most two one-coordinate vectors of the corresponding diagonal square roots, never increasing the number of terms; if only one diagonal entry is nonzero, replace by one, and if both zero omit. Repeating on every cross-component pair removes all crossing vectors without increasing width or column count. Now decompositions are componentwise, and ordinary rank/edge-count lower bounds on each block yield the sum in (13). This addresses possible sign or phase cancellation across components.

For real rational symmetric \(M\), width-two feasibility itself is also recognizable by its comparison matrix \(C(M)\) with diagonal \(M_{ii}\) and offdiagonal \(-|M_{ij}|\). This classical characterization is equivalent to being a symmetric \(H\)-matrix with nonnegative diagonal (Boman–Chen–Parekh–Toledo [4]). A short proof follows. If a factorization exists, take (14): each edge contributes a PSD 2-by-2 comparison block with diagonal allocations \(x_{ij},x_{ji}\), offdiagonal \(-|M_{ij}|\) and zero determinant. Together with nonnegative diagonal slack these sum to \(C(M)\succeq0\). Conversely suppose \(C(M)\succeq0\). For each connected component with at least one edge, choose a real number \(\lambda\) large enough that \(\lambda I-C(M_Q)\) is entrywise nonnegative. It is irreducible because its offdiagonal support is the connected component. A positive Perron eigenvector \(d\) has \(C(M_Q)d=\lambda_{\min}(C(M_Q))d\ge0\) (its symmetric eigenvalues are \(\lambda-\lambda_j(C(M_Q))\), and the Perron eigenvalue is the largest of them). Taking \(x_{ij}=|M_{ij}|d_j/d_i\) gives the pair products and nonnegative slack (14); each edge is representable by a rank-one block with correct phase. Isolated vertices need their nonnegative diagonal only. This proves the characterization. On rational real matrices \(C(M)\) has rational entries, so exact ordinary PSD testing is polynomial-time by rational elimination, and (13) then uses only ordinary ranks and graph counts. On complex rational data with arbitrary real and imaginary parts, computing \(|M_{ij}|\) may introduce square roots; we claim the polynomial algorithm (13) under an already supplied valid width-two certificate, not an unconditional bit-complexity statement for comparison-matrix recognition in that general complex input model.

That completes Corollary 3.

## 7. Quantum-state interpretation and limitations

A density matrix has trace one; the factor-width-\(k\) cone is the cone of \(k\)-incoherent states up to normalization. Dividing any nonzero constructed positive definite integer matrix \(A\) by its positive trace preserves its real and complex factor-width rank (a positive scalar rescales every vector by its square root). The resulting rational density matrix has exact coherence number \(k\), full ordinary rank, and a known ensemble of at-most-\(k\)-supported pure states, obtained by normalizing the given finite factorization columns and their squared norms into probabilities. The NP-hardness therefore also holds for the minimum number of such pure preparation terms of a valid rational \(k\)-incoherent state. This is an exact mathematical complexity statement about sparse decompositions, not a hardware or physical performance claim, and the supplied Gram certificate prior to normalization is enough to verify the state and ensemble. We do not assert rational pure-state vectors after unit normalization.

The paper does not show hard factor-width membership for fixed \(k\); in fact the canonical feasibility here is ordinary rational LP. The difficult task is minimizing support (the number of positive terms) at fixed width, even though a nonminimal factor is supplied. We do not assert a general NP-completeness classification of the rank problem beyond the canonical subclass; nor do we claim approximation hardness, unrestricted real-vs-complex rank equality, or hardness of the ordinary-rank equality question in this different sparse factorization problem.

## 8. Sources and prior search

[1] Nathaniel Johnston, Shirin Moein, Sarah Plosker, *The Factor Width Rank of a Matrix*, Linear Algebra and its Applications 716 (2025), 32–59, [arXiv:2405.11556v2](https://arxiv.org/pdf/2405.11556), [doi:10.1016/j.laa.2025.03.016](https://doi.org/10.1016/j.laa.2025.03.016). Definition 4 and Proposition 7, pp.15–16 of v2, give the general \(k\)-clique-cover lower bound with covering cliques permitted to include nonedges. Section 5.2 describes unknown rank values in small matrices. We credit their lower bound and do not claim first linkage of factor-width rank to cliques, nor the older concept of factor width. The new equality uses a single saturated support-size trace inequality and exact fractional edge equations, and the complexity consequence uses additional graph/certificate reductions.

[2] Naomi Shaked-Monderer, *On factor-width ranks*, Linear Algebra Appl. 752 (2027), 308–331, [doi:10.1016/j.laa.2026.09.011](https://doi.org/10.1016/j.laa.2026.09.011), electronically September 2026. The accessible publisher abstract and sections expressly establish the width-2 rank for all width-two matrices and additional upper bounds and graph types. Full source access was unavailable in the indexed document tool; our width-two formula is presented with complete proof and full prior credit to the exact all-width-two result, not as a novelty claim. No search result from this work indicated a fixed-\(k\) computational hardness result; inability to inspect the full version remains a priority limitation.

[3] Ian Holyer, *The NP-Completeness of Some Edge-Partition Problems*, SIAM J. Comput. 10 (1981), 713–717, [doi:10.1137/0210054](https://doi.org/10.1137/0210054). The source's theorem is NP-completeness of partitioning the edges of an arbitrary graph into copies of \(K_k\) for every fixed \(k\ge3\). This is the credited starting hardness, not a new graph problem.

[4] E. G. Boman, D. Chen, O. Parekh, S. Toledo, *On factor width and symmetric H-matrices*, Linear Algebra Appl. 405 (2005), 239–248. Factor-width-two comparison-matrix characterization and introduction of factor-width rank are prior.

[5] Nathaniel Johnston and coauthors, *The complexity of perfect quantum state classification*, [author page](https://njohnston.ca/publications/the-complexity-of-perfect-quantum-state-classification/), establishes complexity of factor width itself and learning width. That is separate from minimizing the number of rank-one terms at a fixed width cap. No novelty is claimed for complexity of the support-size parameter itself.

Direct World Research State catalog 25 December 2026 (12,447 works, 12,637 versions): exact 2405.11556, “factor width rank NP hard,” “factor width rank clique decomposition,” “factor width rank fractional clique partition,” “factor width rank computational complexity,” “Shaked Monderer factor width ranks” all returned zero. Conventional precise searches found [1], [2], [3], [5] and general clique-covering literature, not (4) or all-fixed-\(k\) term-minimization hardness. Targeted indexed Hexagon/EvidencePress phrases did not reveal exact matches; complete alternate-catalog coverage is not asserted. Internal repository searches for 2405.11556, factor-width-k rank, and exact Shaked-Monderer DOI returned zero. This is provisional priority screening, not definitive novelty or external review. The exact original mathematical manuscript received two independent internal cold audits, both mathematically passing: `Johnston-Moein-Plosker-Factor-Width-Rank-Hardness-Director-Independent-Cold-Audit-20261225.md` and `Johnston-Moein-Plosker-Factor-Width-Rank-Independent-Taranenko2-Cold-Audit-20261225.md`. These are internal research checks, not external peer review or formal Lean verification. This reviewed edition changes only status and audit attribution; original mathematical manuscript 32,939 bytes, SHA-256 `f907a93549849b1b24f288be24b22615871351a031fc07163b67c50f3beee70f`.
