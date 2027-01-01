# Polynomial-time counting of unrooted forests in cographs: a signed Lagrange–Good determinant and matching identity

## 1. Source problem and main result

The forest-counting problem asks for the number of edge subsets of an undirected graph containing no cycle. Isolated vertices are retained when the subsets are viewed as spanning forests. This is the **unrooted** count, not the weighted rooted-forest enumerator given by the matrix-forest theorem.

Yoshio Okamoto's problem in the 2008 Dagstuhl report *Open Problems: Moderately Exponential Time Algorithms*, pp.7–8 [1], asks whether counting forests is polynomial-time solvable or #P-complete for cographs, and separately for unit interval graphs. Earlier Giménez, Hliněný and Noy [2, actual WG manuscript Theorem 2.7] give an \(\exp(O(n^{2/3}))\)-time algorithm for forest counting on a cograph using component-size and double-signature tables. Their further results compute the full Tutte polynomial at bounded clique-width in subexponential time; those are credited and not claimed here.

**Theorem.** On every finite simple cograph \(G=(V,E)\), the entire polynomial
\[
 \mathcal F_G(y)=\sum_{\substack{F\subseteq E\\(V,F)\ \mathrm{acyclic}}}
                             y^{c(V,F)}
\]
can be computed deterministically in polynomial bit time. In particular \(\mathcal F_G(1)\) is computed exactly in polynomial time, answering Okamoto's cograph question. The algorithm uses only two integer arrays with one index of size at most \(n+1\) at each binary cotree node, for a fixed integer evaluation \(y\). It uses \(O(n^4)\) arithmetic operations for such an evaluation and polynomial bit lengths for \(0\le y\le n\); interpolation recovers the entire polynomial. Equivalently it computes \(T(G;x,1)\) as a polynomial in \(x\). We do not claim the analogous general unit interval result or the full two-variable Tutte polynomial here.

The central transformation is a signed sum over a determinant of an induced adjacency matrix and a matching on its complementary vertices. It avoids tracking forest component sizes altogether.

## 2. A coefficient identity for arbitrary simple graphs

Let \(G\) be any finite simple graph on vertices \(1,\ldots,n\), \(A\) the symmetric adjacency matrix with zero diagonal, and \(d_i=\sum_j A_{ij}\). Introduce independent formal variables \(z_1,\ldots,z_n\), and let \(R_i(z)\) be the unique formal series with zero constant term satisfying
\[
 R_i=z_i\exp\left(\sum_j A_{ij}R_j\right),\qquad 1\le i\le n.               \tag{1}
\]
Existence and uniqueness follow inductively by total degree, since the outer factor \(z_i\) increases degree. We use the series in the ordinary commutative formal power series ring over \(\mathbb Q[y]\); **only squarefree monomial coefficients** will be interpreted combinatorially.

For a subset \(U\subseteq V\), the coefficient of \(z_U=\prod_{i\in U}z_i\) in \(R_i\) is the number of spanning trees of \(G[U]\) rooted at \(i\) if \(i\in U\), and zero otherwise. To verify this directly from (1), remove the root of a rooted tree. The remaining child rooted trees have pairwise disjoint, nonempty vertex sets partitioning \(U\setminus\{i\}\), and their roots are neighbors of \(i\). In the exponential of the sum, the \(k!\) orderings of these \(k\) child trees cancel the \(1/k!\) factor exactly: their vertex sets are disjoint, so the factors are distinguishable. Any repeated vertex produces a nonsquarefree monomial and cannot contribute. Conversely every such unordered list of child rooted trees yields exactly one rooted tree after adding the root and its incident edges. This proves the claim by induction on \(|U|\), including the single-vertex tree.

Define the unrooted-tree series
\[
 H(z)=\sum_i R_i(z)-\frac12\sum_{i,j}A_{ij}R_i(z)R_j(z).                    \tag{2}
\]
For nonempty \(U\), each unrooted tree of \(G[U]\) has exactly \(|U|\) possible vertex roots, counted by the first term. The expression \(\frac12\sum A_{ij}R_iR_j\) instead counts each tree with a distinguished edge: deleting that edge gives two disjoint rooted trees with adjacent roots \(i,j\), and the factor \(1/2\) cancels the two orientations of the distinguished edge. There are \(|U|-1\) such choices. Thus the squarefree coefficient of \(z_U\) in (2) equals the number of unrooted spanning trees on \(U\), since \(|U|-(|U|-1)=1\). The constant term is zero.

It follows from exactly the same unordered-list argument for the tree components that
\[
 \mathcal F_G(y)=[z_1\cdots z_n]\exp\big(y H(z)\big).                       \tag{3}
\]
Each component is weighted by \(y\), including isolated vertices, and this count is **unrooted**, not weighted by the size of each tree. All intermediate nonsquarefree coefficients, whether interpreted or not, cannot contribute to the squarefree coefficient. We will apply formal Lagrange inversion to these actual entire series, not to an invalid inversion in a truncated quotient ring.

The multivariate Lagrange–Good formula [3; 4, actual Sect.2.1 Eq.(2.4)] states that the coefficient \([z^\alpha]\Phi(R(z))\) for the system \(R_i=z_i\exp(B_i(R))\) with \(B_i(0)=0\) equals
\[
 [t^\alpha]\Phi(t)\exp\left(\sum_i\alpha_i B_i(t)\right)
 \det\left(I-\operatorname{diag}(t)\,(\partial B_i/\partial t_j)_{i,j}\right).
                                                                         \tag{4}
\]
One equivalent determinant convention places \(\operatorname{diag}(t)\) on the other side, since \(\det(I-UV)=\det(I-VU)\). Apply (4) with \(B_i(t)=(At)_i\), all \(\alpha_i=1\), and \(\Phi(t)=\exp(y(\sum_i t_i-\frac12 t^TAt))\). The Jacobian of \(B\) is \(A\). Since \(\sum_i(At)_i=\sum_i d_i t_i\), the exact result is
\[
 \boxed{\displaystyle
 \mathcal F_G(y)=[t_1\cdots t_n]\,
    \det(I-A\operatorname{diag}(t))\,
    \exp\left(\sum_i(y+d_i)t_i-\frac{y}{2}t^TAt\right).}                  \tag{5}
\]
No evaluation of this multivariate formal series by exponential enumeration is proposed. It is a transformation of the counting problem into an algebraically convenient signed sum.

To expand (5), the principal-minor identity gives
\[
 \det(I-A\operatorname{diag}(t))
   =\sum_{S\subseteq V}(-1)^{|S|}\det A[S]\prod_{i\in S}t_i ,
                                                                         \tag{6}
\]
where \(A[S]\) is the principal induced adjacency matrix and \(\det A[\varnothing]=1\). In the exponential, \(-\frac y2 t^TAt=-y\sum_{ij\in E}t_i t_j\) over unordered edges. To obtain a squarefree coefficient, each vertex must occur exactly once, either from a linear term (weight \(w_i=y+d_i\)) or from a quadratic edge term (weight \(-y\)); the latter must form a matching. The constant or linear choices from each exponential contribute coefficient one or the displayed weight, with no further factorial because each particular vertex or edge can be chosen at most once. Hence
\[
 \mathcal F_G(y)=
 \sum_{S\subseteq V}(-1)^{|S|}\det A[S]
      \sum_{M\text{ matching in }G[V\setminus S]}
                (-y)^{|M|}\prod_{i\in V\setminus(S\cup V(M))}w_i .        \tag{7}
\]
This exact formula holds for arbitrary finite simple graphs. It uses signed intermediate terms and exact cancellation, which is why an unsigned component signature need not be retained.

### 2.1. Independent elementary proof by cancellation of directed cycles

Formula (7) also has a short purely combinatorial proof, which eliminates the need for formal inversion as a black box. Expand the determinant term by permutations of \(S\). Its nonzero terms correspond to directed cycle covers of \(S\), with each selected vertex sending an arrow to its neighbor along its permutation cycle. The diagonal is zero, so there are no fixed points. Multiplying the permutation sign by \((-1)^{|S|}\) gives exactly \((-1)^{c}\) for \(c\) directed cycles. Regard these cycles as **marked**; a two-cycle is simply the two opposite arrows on one undirected edge, counted by its single permutation.

Expand each unmatched complement factor \(y+d_i\) into either a designated root (weight \(y\), no outgoing arrow) or one outgoing arrow to any neighbor of \(i\) in the original graph (there are \(d_i\) choices of weight one). Ordinary arrows may target vertices of \(S\) or matching endpoints. Matching endpoints themselves have no outgoing arrows, and each chosen matching edge has weight \(-y\).

Now fix the entire directed partial map after forgetting which cycles are marked, along with the designated roots and matching edges. Any directed cycle can be marked or unmarked independently: the chosen marked cycles form \(S\), their arrows give exactly the determinant permutation, and all unmarked arrows are ordinary outgoing choices. This correspondence is one-to-one, and the weight only changes by \(-1\) for each marked cycle. Therefore summing over all markings gives \((1-1)^c\), where \(c\) is the total number of directed cycles in this partial map. Every configuration with a cycle cancels exactly.

Surviving maps are acyclic. Every nonsink vertex has one outgoing arrow, so repeated following of arrows reaches a sink and each weak component has precisely one sink. There are no opposite-arrow pairs (they are directed two-cycles and have been canceled). Thus the corresponding undirected component is connected with exactly its vertex count minus one distinct edges, and is a tree oriented toward its sink. A selected matching edge joins two distinct such rooted trees, because its endpoints are both sinks and each tree has only one sink. Since the matching edges are disjoint, no such tree participates in two joins. The joined component is therefore again a tree, distinguished now by that edge, with weight \(-y\). The unjoined components are trees distinguished by the designated root vertex, with weight \(y\).

Conversely every forest together with a choice of a distinguished vertex or distinguished edge in each component gives exactly one acyclic partial map with matching data: orient each component toward the designated vertex, or remove the designated edge and orient the two trees toward its endpoints, recording that edge in the matching. An unrooted tree of \(m\) vertices contributes total \(my-(m-1)y=y\) across these choices, including \(m=1\). Component choices are independent. Thus every forest has exact total weight \(y^{c(V,F)}\), proving (7) directly.

## 3. Two determinant invariants under cotree operations

For any real or integer square matrix \(C\), including singular matrices, put
\[
 d(C)=\det C,\qquad
 q(C)=[x]\det(C+x\mathbf1\mathbf1^T).
\]
For size zero take \(d=1,\ q=0\). Here the one-vector has the relevant matrix size. The determinant is affine in \(x\) because each rank-one perturbation column is a scalar multiple of one fixed vector; any term using two perturbation columns vanishes by alternation. Thus it is identically \(d(C)+xq(C)\), also when singular. For nonempty matrices \(q(C)=\mathbf1^T\operatorname{adj}(C)\mathbf1\).

Suppose two disjoint vertex sets have induced adjacency matrices \(C_1,C_2\) of arbitrary sizes. A disjoint union gives block diagonal adjacency; the complete join gives all-one off-diagonal blocks, including when one induced selection is empty. Write \(d_j=d(C_j),q_j=q(C_j)\). For a scalar \(a\), define
\[
 C(a)=\begin{pmatrix}C_1&a\mathbf1_1\mathbf1_2^T\\
              a\mathbf1_2\mathbf1_1^T&C_2\end{pmatrix}.
\]
The exact identities, valid even when either block is singular, are
\[
 d(C(a))=d_1d_2-a^2q_1q_2,\qquad
 q(C(a))=q_1d_2+d_1q_2-2a q_1q_2.                                      \tag{8}
\]
For invertible blocks the first follows by Schur complement and the rank-one determinant lemma. Indeed the Schur complement after \(C_1\) is \(C_2-a^2(\mathbf1_1^TC_1^{-1}\mathbf1_1)\mathbf1_2\mathbf1_2^T\). Using \(q_1=d_1\mathbf1_1^T C_1^{-1}\mathbf1_1\) gives the first identity. It is a polynomial identity in the entries so extends to all matrices (or perturb each diagonal block by \(\epsilon I\) and let \(\epsilon\to0\)); if one block is empty it is immediate by the specified conventions.

To prove the second, add \(x\mathbf1\mathbf1^T\) to the entire matrix. The two perturbed blocks have determinant \(d_j+xq_j\) and unchanged \(q_j\), by rank-one affinity, and the off-diagonal multiplier becomes \(a+x\). Therefore the first identity gives
\[
 \det(C(a)+xJ)=(d_1+xq_1)(d_2+xq_2)-(a+x)^2q_1q_2.
\]
Its constant and linear coefficients give (8). The choices \(a=0,1\) are respectively disjoint union and complete join.

## 4. Cotree algorithm

A cograph has a binary recursive construction from single vertices by disjoint union and complete join. A cotree can be found in polynomial time without being supplied: a graph of at least two vertices is a cograph exactly when it is disconnected or its complement is disconnected, and each component in the appropriate recursion is a cograph. Checking connectivity in each induced graph and its complement and recursing yields a cotree; parent nodes with more than two children can be binarized by associativity. This is the standard cograph decomposition.

Fix an integer \(y\) for now. Compute all \(w_i=y+d_i\) **from the final graph**, not from its partial cotree nodes. At a node with vertex set \(U\), consider triples \((S,M,O)\):
* \(S\subseteq U\) is the subset contributing the determinant;
* \(M\) is a matching using only edges of the already constructed induced subgraph on \(U\setminus S\);
* \(O\) is a subset of the unmatched vertices of \(U\setminus S\), reserved as **open vertices** for future matching edges above this node;
* every remaining unmatched vertex is declared a final monomer and carries its fixed weight \(w_i\).

Define their common scalar factor
\[
 W(S,M,O)=(-1)^{|S|}(-y)^{|M|}
        \prod_{i\in U\setminus(S\cup V(M)\cup O)} w_i .
\]
The two arrays, for \(0\le p\le |U|\), are
\[
 D_U[p]=\sum_{\substack{S,M,O\\ |O|=p}}
              W(S,M,O)d(A_U[S]),\qquad
 Q_U[p]=\sum_{\substack{S,M,O\\ |O|=p}}
              W(S,M,O)q(A_U[S]).                                       \tag{9}
\]
These are aggregates of signed values, not counts of individual positive configurations. We now show that the recurrences on these aggregates close exactly.

For a single vertex \(i\), the three possibilities are: determinant selection \(S=\{i\}\), giving \(W=-1,d=0,q=1,p=0\); final monomer, giving \(W=w_i,d=1,q=0,p=0\); or open vertex, giving \(W=1,d=1,q=0,p=1\). Thus
\[
 D_i[0]=w_i,\ Q_i[0]=-1,\quad D_i[1]=1,\ Q_i[1]=0.                       \tag{10}
\]

For an internal node with disjoint children \(U_1,U_2\) and operation \(a\in\{0,1\}\), initialize both output arrays to zero. For every pair \(p,q\) of child open counts, form
\[
 \begin{split}
 D&=D_{U_1}[p]D_{U_2}[q]-a^2Q_{U_1}[p]Q_{U_2}[q],\\
 Q&=Q_{U_1}[p]D_{U_2}[q]+D_{U_1}[p]Q_{U_2}[q]
                           -2aQ_{U_1}[p]Q_{U_2}[q].
 \end{split}                                                          \tag{11}
\]
If \(a=0\), add this pair to the output at index \(p+q\). If \(a=1\), for every integer \(0\le j\le\min(p,q)\), add
\[
 \binom pj\binom qj j!(-y)^j\,(D,Q)
 \quad\text{to the output at index }p+q-2j.                              \tag{12}
\]
The combinatorial multiplier selects \(j\) of the \(p\) open vertices of the first child and \(j\) of the \(q\) open vertices of the second, then bijectively pairs them. Every such pairing is available because the join adds all cross edges and no such edge was present in either disjoint child. The newly selected matching edges carry weight \((-y)^j\).

For rigorous induction, a triple at the parent uniquely decomposes into its two child triples and its matching edges crossing between the children: restrict \(S\) and the internal matching to each child; the endpoints of cross edges together with the parent-open vertices are precisely its child-open sets; all other unmatched vertices are final monomers. Conversely starting with two child triples, choosing cross edges as in (12) or none for a disjoint union, and retaining remaining child-open vertices gives a unique parent triple. Thus there is no duplication, and the number of choices depends only on the child open counts, even if the identities of the vertices or the selected determinant subsets vary. The determinant is an induced adjacency matrix on the union of the two selected subsets, so (8) applies to each pair of child triples and their \(d,q\) values. Multiplication of their common scalar factors and summation distribute bilinearly, giving exactly (11),(12) on the aggregate arrays. This proves (9) inductively for all nodes.

At the root \(U=V\), require \(p=0\), so no open unmatched vertex remains. Each triple then amounts exactly to a determinant subset \(S\), a matching on its complement, and all unmatched vertices declared monomers. The root value \(D_V[0]\) equals (7). Hence it is exactly \(\mathcal F_G(y)\).

## 5. Complexity, exact arithmetic and coefficient recovery

A binary cotree on \(n\) leaves has \(O(n)\) nodes. At each node its two arrays have at most \(n+1\) entries. Equations (11),(12) involve at most \((n+1)^2\) pairs of indices and at most \(n+1\) cross-pair counts per pair. The required binomial coefficients, factorials and powers of \(-y\) can be precomputed in polynomial arithmetic time. Thus \(O(n^4)\) arithmetic operations suffice for one evaluation at a fixed integer \(y\), with \(O(n^2)\) entries if all node arrays are retained (or less by discarding children).

All these computations have polynomial bit length for \(0\le y\le n\). Directly from (9), at most \(2^n n^n 2^n\) choices of determinant subset, matching and open vertices occur: matching choices can be overcounted by assigning to each vertex its partner or itself, at most \((n+1)^n\), with at most \(2^n\) choices each for \(S,O\). Every monomer weight has absolute value at most \(2n\); the matching weight is at most \(n^{n/2}\). From the Leibniz formula \(|d(A[S])|\le |S|!\); the coefficient of the rank-one perturbation is bounded by \(|S|\,|S|!\) by expansion of each permutation product of \(|S|\) factors. Therefore each of the sums in (9) has absolute value at most \(n^{O(n)}\) (handle \(n=0,1\) directly). Every integer in the arithmetic recurrences is bounded similarly: multiplication and addition of polynomially many such aggregates merely changes the absolute constant in the exponent. Thus bit lengths are \(O(n\log(n+1))\) for the stated evaluations. Standard exact integer arithmetic gives polynomial bit complexity without any oracle for cancellation or floating-point calculation.

The polynomial \(\mathcal F_G(y)\) has degree at most \(n\), so evaluating at the \(n+1\) distinct integers \(0,\ldots,n\) and interpolating via exact rational arithmetic gives every coefficient in polynomial bit time. For example rational Lagrange interpolation denominators divide products of \(n\) bounded integer differences; intermediate numbers again have polynomial bit length. Alternatively the same recurrences operate directly on polynomials in \(y\) of degree at most \(n\): each determinant selection consumes a vertex without a \(y\) factor, and a monomer or matching edge contributes degree at most one, so no term exceeds this degree. 

Finally the Whitney rank definition of the Tutte polynomial gives
\[
 T(G;x,1)=\sum_{\text{spanning forests }F}(x-1)^{c(V,F)-c(G)}.
\]
Therefore \(\mathcal F_G(y)=y^{c(G)}T(G;y+1,1)\) as polynomial identities, including the limiting case \(y=0\). We compute the entire indicated first Tutte line, but not the full Tutte polynomial or an arbitrary connected-component-size signature table. All output coefficients count forests and have polynomial bit length (at most the number of edges plus one bits for each coefficient).

## 6. References and exact scope

[1] F. V. Fomin, P. Kaski, M. Koivisto, Ł. Kowalik, D. Kratsch, Y. Okamoto, J. van Rooij and R. Williams, *Open Problems*, Dagstuhl Seminar Proceedings 08431, Moderately Exponential Time Algorithms (2008), pp.7–8, actual PDF https://drops.dagstuhl.de/storage/16dagstuhl-seminar-proceedings/dsp-vol08431/DagSemProc.08431.3/DagSemProc.08431.3.pdf . Okamoto's literal problem "Forest Counting in Graph Classes" asks the polynomial-time/#P classification for cographs and unit interval graphs separately.

[2] O. Giménez, P. Hliněný and M. Noy, *Computing the Tutte Polynomial on Graphs of Bounded Clique-Width*, SIAM J. Discrete Math. 20 (2006), 932–946. Actual author's WG manuscript https://www.fi.muni.cz/~hlineny/papers/cwtutte2-WG.pdf , Theorem 2.7 (p.6) explicitly gives \(\exp(O(n^{2/3}))\) for unrooted forests on cographs via component-size signatures. Their subexponential full Tutte computation and signature tables are essential adjacent prior; the present algorithm tracks a different signed state and computes the entire first Tutte line only.

[3] I. J. Good, *Generalizations to several variables of Lagrange’s expansion, with applications to stochastic processes*, Proc. Cambridge Philos. Soc. 56 (1960), 367–380; *The generalization of Lagrange’s expansion and the enumeration of trees*, Proc. Cambridge Philos. Soc. 61 (1965), 499–517.

[4] S. Jansen, T. Kuna and D. Tsagkarogiannis, *Lagrange inversion and combinatorial species with uncountable color palette*, Ann. Henri Poincaré (2021), https://doi.org/10.1007/s00023-020-01013-0 ; actual finite-variable formula in §2.1, Eq.(2.4), https://arxiv.org/pdf/2008.10862 . The classical determinant form of Good inversion is imported, not newly proved.

We solve the cograph portion of the named 2008 question using an elementary algebraic-combinatorial reduction and a complete polynomial-time dynamic program. The algebraic identity is for arbitrary simple graphs but the polynomial algorithm stated here uses the special rank-one cotree operations. No claim about unrestricted clique-width, unit interval graphs, or full two-variable Tutte evaluation is needed for this result.

**Verification and scoped source gate.** The exact Good inversion, determinant and matching coefficient identity, rank-one union/join recurrences, polynomial-time cotree algorithm and bit bounds in the 18,818-byte mathematical baseline were independently cold reconstructed by both discovery and prior agents with no gap. Section 2.1 adds an independent elementary sign-cancellation derivation of the same signed identity; the algorithm is unchanged. The attached deterministic exact BigInt certificate `Okamoto-ForestCountingCographs-ExactFormulaCotreeCertificate-20270101.js` compares the signed identity with brute-force forest enumeration on every labeled graph on one through six vertices at y=1,2 (67,734 exact comparisons), and the cotree algorithm with the direct signed identity on 650 deterministically seeded cographs on one through thirteen vertices. Both checks were executed successfully, giving PASS. Node.js can run it directly. These finite checks are diagnostics, not proof dependencies. The actual Okamoto Dagstuhl problem, G-H-N author's manuscript Theorem 2.7 and actual Good finite-variable formula were inspected, and live raw WRS 14,045/AIRR 5,269 records and own snapshot eb5c316 gate yielded no matching cograph forest algorithm. Current exact searches found the cited subexponential antecedent and related rooted/matching counts only. This is a scoped priority check, not an absolute novelty guarantee.