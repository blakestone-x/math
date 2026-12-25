# Nonnegative and stochastic matrix root existence is complete for the existential theory of the reals in every fixed root order

Mathematical research note, 25 December 2026. This revision preserves the original proof and records two independent internal mathematical audits, both of which passed the exact previous manuscript (22,542 UTF-8 bytes, SHA-256 `9f5c2ee9cb26ca3c7dc51e65b41b26181493d49a10a88770e79bfbe9b9ec6510`). Neither external expert review nor Lean formalization is claimed. We give a new reduction from exact nonnegative matrix factorization to nonnegative/stochastic matrix root existence with rational input, real witnesses and fixed exponent \(p\ge2\). In particular, it strengthens the NP-hardness established by J. Bausch and T. Cubitt, *The Complexity of Divisibility*, arXiv:1411.7380v2 (2016), Linear Algebra and its Applications 504 (2016), 64–107, DOI10.1016/j.laa.2016.03.041, Theorems 1 and 3. In the usual bit complexity model, the unrestricted problem is \(\exists\mathbb R\)-complete, even for easily described singular inputs. The previously stated NP membership then requires the open equality \(\mathrm{NP}=\exists\mathbb R\); we do not claim an unconditional complexity-class separation or a failure of the prior NP-hardness. The exact construction works over ordered subfields and yields rational inputs admitting real but not rational roots. This is not a result about the separate finite-list root-checking problem, irreducible matrices, doubly stochastic matrices, or arbitrary quantum channels.

## 1. Statement and prior

Fix an integer \(p\ge2\).

- **Nonnegative divisibility:** Given a rational entrywise nonnegative square matrix \(A\), decide if there exists a real entrywise nonnegative matrix \(B\) of the same order with \(B^p=A\).
- **Stochastic divisibility:** Given a rational row-stochastic matrix \(Q\), decide if there exists a real row-stochastic matrix \(T\) with \(T^p=Q\).

Theorem 1. Both problems are \(\exists\mathbb R\)-complete for every fixed \(p\ge2\), under deterministic polynomial-time many-one reductions in the ordinary bit model. Hardness for the first holds already for matrices \(A\) with \(A^3=0\), \(A^2\ne0\), whose support graph has all directed paths of length two passing through one distinguished initial vertex. Hardness for the second holds for rational stochastic matrices \(Q\) with a designated absorbing state \(a\) such that \(Q^3=\mathbf1 e_a^{\mathsf T}\) (every state is at \(a\) after three steps), \(Q^2\ne Q^3\), and all other states transient. The upper bound also holds when \(p\ge2\) is part of the input encoded in binary, so the variable-exponent versions are \(\exists\mathbb R\)-complete as well.

We use the classical exact nonnegative rank decision problem. Given \(M\in\mathbb Q_{\ge0}^{m\times n}\) and positive integer \(r\), decide if \(M=UV\) for real \(U\in\mathbb R_{\ge0}^{m\times r}\), \(V\in\mathbb R_{\ge0}^{r\times n}\) (inner dimension at most \(r\) by zero padding). Shitov's universality theorem [2, arXiv:1606.09068, Theorem 2] establishes its polynomial-time equivalence to the existential theory of the reals. We use that result as a prior theorem, not a new NMF hardness claim. The rectangular form is equivalent to the square form by zero padding. NP-hardness of NMF previously goes back to Vavasis and earlier equivalent formulations [2,3].

We may restrict source inputs to \(M\) nonzero with no all-zero row or column, and \(1\le r<\min(m,n)\). To justify hardness on this restriction, delete zero rows and columns, which does not affect nonnegative rank (restrict a factorization one way and insert zero factor rows/columns the other). If the resulting matrix is empty or \(r\ge\min(m,n)\), answer yes directly. If \(r=0\) and the remaining matrix is nonzero, answer no directly. Such decidable exceptional cases can be mapped to fixed yes/no instances of the target problems as described in §5, in the same promised class. Thus the reduction below need only address \(m,n\ge1\), every row/column containing a positive entry, and \(1\le r<\min(m,n)\). Empty source input and arbitrarily encoded large \(r\) never force large output.

## 2. The nilpotent gadget for every fixed \(p\)

For a source \(M,r\) construct a matrix \(A=A_p(M,r)\) indexed by the disjoint vertex sets
\[
 \{o\}, \quad \{d_1,\ldots,d_{p-1}\},\quad
 I=\{i_1,\ldots,i_m\},\quad H_1,\ldots,H_{p-1},
 \quad K=\{k_1,\ldots,k_n\},
\]
where every \(H_j\) has exactly \(r\) vertices. These are labels only; a candidate root is **not** required to respect their blocks. Let \(H\) be the union of the \(H_j\). The nonzero blocks of \(A\) are precisely
\[
 A_{o,I}=\mathbf1_m^{\mathsf T},\qquad
 A_{I,K}=M,\qquad A_{d_j,H_j}=\mathbf1_r^{\mathsf T}
 \quad(1\le j\le p-1),
 \tag{1}
\]
and every other entry is zero. In particular its support is a DAG. Its only directed length-two paths are \(o\to i\to k\) with \(M_{ik}>0\); they share vertex \(o\). All other nonzero arcs \(d_j\to H_j\) have no possible continuation. Since the source is nonzero, \(A^2\ne0\), while \(A^3=0\). The order is \(N=m+n+p+(p-1)r\), linear in the input dimensions for fixed \(p\).

We claim the exact equivalence
\[
 \operatorname{rank}_+(M)\le r
 \quad\Longleftrightarrow\quad
 \exists B\in\mathbb R_{\ge0}^{N\times N},\ B^p=A .
 \tag{2}
\]
There is no promise on the zero pattern of \(B\).

### Forward: exhibit a root

Let \(M=UV\), with inner dimension exactly \(r\). Normalize each nonzero column of \(U\) to have column sum one, multiplying the corresponding row of \(V\) by its former positive column sum. If a zero column of \(U\) remains, its contribution was zero, regardless of the associated row of \(V\); replace that row of \(V\) by zero and replace the column of \(U\) by any probability vector, say the first standard unit vector. Thus the factorization keeps the same product and meets
\[
 \sum_{i=1}^m U_{ih}=1\qquad (1\le h\le r).
 \tag{3}
\]
In particular every \(U_{ih}\le1\). Summing the factorization over rows gives \(\sum_i M_{ik}=\sum_h V_{hk}\) for every \(k\).

The root we construct uses these consecutive levels:
\[
 \{o\}\ \longrightarrow\ \{d_1\}\ \longrightarrow
 \cdots\longrightarrow\{d_{p-1}\}\ \longrightarrow I\
 \longrightarrow H_1\longrightarrow\cdots\longrightarrow H_{p-1}
 \longrightarrow K .
 \tag{4}
\]
The only nonzero blocks are the scalar 1 arcs along the initial singleton chain, \(B_{d_{p-1},I}=\mathbf1_m^{\mathsf T}\), \(B_{I,H_1}=U\), identity matrices on successive \(H\)-levels (where \(H_j\) indexed in the same order), and \(B_{H_{p-1},K}=V\). Zero entries of \(U,V\) mean absent corresponding arcs. Formula is valid at \(p=2\), when no successive \(H\)-level identity blocks are needed.

All nonzero arcs progress by one level in (4), so only pairs of levels \(p\) apart contribute to \(B^p\). From \(o\) to \(I\) the product is \(\mathbf1_m^{\mathsf T}\). From \(I\) to \(K\) the product is \(U V=M\). From \(d_j\) to \(H_j\) the product is \(\mathbf1_m^{\mathsf T} U\), equal to \(\mathbf1_r^{\mathsf T}\) by (3). These are all possibilities: the last \(H\)-levels and \(K\) have fewer than \(p\) levels remaining, and no length-\(p\) path starts there. Thus \(B^p\) is exactly (1). This proves the forward direction and an explicit upper bound on each row sum of the constructed \(B\):
\[
 \max_i \sum_j B_{ij}\le \max\{1,m,r,S\},
 \qquad S=\sum_{i,k} M_{ik}.
 \tag{5}
\]
For the last \(H\)-level this follows since \(\sum_{h,k}V_{hk}=S\); for \(I\) every entry \(U_{ih}\le1\); all other rows are immediate from (4).

### Reverse: every nonnegative root is constrained by path lengths

Suppose an arbitrary entrywise nonnegative \(B\) satisfies \(B^p=A\). Then \(B^{3p}=A^3=0\). Write \(G_B\) for the directed support graph of \(B\), with an arc \(u\to v\) iff \(B_{uv}>0\). There are no directed cycles, including loops, since a directed cycle of positive arcs would create arbitrarily long nonzero walks and contradict nilpotency. For this DAG all directed walks are paths. More generally nonnegative multiplication gives
\[
 (B^\ell)_{uv}>0
 \quad\Longleftrightarrow\quad
 \text{the support contains a length-\(\ell\) path from \(u\) to \(v\)} .
 \tag{6}
\]
There is no sign cancellation. The support \(G_A\) consists exactly of the length-\(p\) connections of \(G_B\).

No path in \(G_B\) can have length \(2p+1\) or longer. Indeed, take its first \(2p+2\) distinct consecutive vertices \(v_0,\ldots,v_{2p+1}\). The vertices \(v_0,v_p,v_{2p}\) form a directed length-two path in \(G_A\), by (6), as do \(v_1,v_{p+1},v_{2p+1}\). These two paths have disjoint vertex sets because \(p\ge2\). This is impossible by (1), where all length-two paths share \(o\). Conversely \(A^2\ne0\) implies \(B^{2p}\ne0\), so at least one path of length \(2p\) exists. The maximum path length is therefore exactly \(2p\).

For a vertex \(v\) write \(\operatorname{dep}_B(v)\) for the maximum length of any path ending at \(v\), and \(\operatorname{ht}_B(v)\) for the maximum length of any path starting from it; use zero when the vertex has no incoming/outgoing arc. Concatenating extreme paths through \(v\) in a DAG is valid: an additional repeated vertex would produce a directed cycle. Hence
\[
 \operatorname{dep}_B(v)+\operatorname{ht}_B(v)\le2p.
 \tag{7}
\]
Similarly define \(\operatorname{dep}_A,\operatorname{ht}_A\) on \(G_A\). By (6) every \(G_A\) path of length \(s\) lifts to a \(G_B\) path of length \(ps\); and any length-\(L\) incoming path in \(G_B\) can be sampled every \(p\) steps backward from its endpoint to form an incoming path in \(G_A\) of length \(\lfloor L/p\rfloor\). Sampling forward gives the same statement for outgoing paths. Thus
\[
 \operatorname{dep}_A(v)=\left\lfloor\frac{\operatorname{dep}_B(v)}p\right\rfloor,
 \qquad
 \operatorname{ht}_A(v)=\left\lfloor\frac{\operatorname{ht}_B(v)}p\right\rfloor.
 \tag{8}
\]
Every \(i\in I\) lies on a length-two \(G_A\) path \(o\to i\to k\), since every row of \(M\) contains a positive entry. Lifting both arcs gives depth at least \(p\), height at least \(p\), so (7) forces both equal to \(p\). Every \(k\in K\) is the end of such a path by the no-zero-column condition, so has depth \(2p\), height zero in \(G_B\). Likewise \(o\) has depth zero and height \(2p\).

Consider any path of length \(p\) from some \(i\in I\) to some \(k\in K\) in \(G_B\), with intermediate vertex \(v\) at step \(j\), \(1\le j\le p-1\). Since the starting \(i\) has depth \(p\), we have \(\operatorname{dep}_B(v)\ge p+j\). The remaining path from \(v\) to \(k\) gives height at least \(p-j\). By (7) both bounds are equalities:
\[
 \operatorname{dep}_B(v)=p+j,\qquad
 \operatorname{ht}_B(v)=p-j .
 \tag{9}
\]
By (8) such a vertex has \(G_A\) depth one and height zero. Inspecting **all** groups of (1), only \(H\) has these two values. Indeed \(o\) has depth zero, height two; each \(i\in I\) depth one, height one; each \(k\in K\) depth two, height zero; \(d_j\) depth zero, height one; and each \(H_j\) depth one, height zero (since \(r\ge1\)). The no-zero-row/column assumptions matter for this classification.

For \(1\le j\le p-1\) let \(E_j\) be the set of all vertices in \(H\) having the pair of \(G_B\) depth/height values in (9). The \(E_j\) are disjoint; they need not exhaust \(H\), nor equal the predefined \(H_j\). Since there are \((p-1)r\) total \(H\)-vertices, there is an index \(j_*\) with \(|E_{j_*}|\le r\). By (6) and (9), for any \(i\in I,k\in K\), a summand
\((B^{j_*})_{iv}(B^{p-j_*})_{vk}\)
is positive only if \(v\in E_{j_*}\). Therefore the usual matrix product expansion (all terms nonnegative) gives the exact block identity
\[
 M=A_{I,K}=(B^{j_*})_{I,E_{j_*}}\,(B^{p-j_*})_{E_{j_*},K}.
 \tag{10}
\]
This is a nonnegative factorization with inner dimension at most \(r\), as required. Note in particular that although one could try to mix, reuse, or permute levels in an arbitrary root, no such possibility evades the disjoint-depth pigeonhole bound. The nonzero source ensures every one of the layers actually used by a positive entry's path is nonempty. We do not need to classify any other arcs of \(B\). This proves (2).

## 3. Exact stochastic lift preserving root existence

Use the same constructed \(A=A_p(M,r)\) as in (1). Define a positive rational
\[
 R=2+m+r+S,\qquad P=A/R^p .
 \tag{11}
\]
This choice depends only on the known rational input, not on a factorization. Indeed the maximum row sum of \(A\) is at most \(\max(m,r,S)<R\), so \(P\) is substochastic and nilpotent with \(P^3=0\), \(P^2\ne0\). Append one new state \(a\) and form the rational row-stochastic matrix
\[
 Q=\begin{pmatrix}
 P&\mathbf1-P\mathbf1\\
 0&1
 \end{pmatrix}.
 \tag{12}
\]
Its \(t\)-th power for positive integer \(t\) has top-left block \(P^t\), last row \(e_a^{\mathsf T}\) (the absorbing state), and last column in the top block equal to \(\mathbf1-P^t\mathbf1\) by row sums. Hence \(Q^3=\mathbf1 e_a^{\mathsf T}\), \(Q^2\ne Q^3\). Every original state has probability one of being absorbed within three steps, so each is transient.

If the source admits the factorization, its constructed \(B\) from (4) has row sums bounded by (5). Then \(C=B/R\) is substochastic and \(C^p=P\). The same absorbing augmentation
\[
 T=\begin{pmatrix}C&\mathbf1-C\mathbf1\\0&1\end{pmatrix}
\]
is row-stochastic and \(T^p=Q\), since the top-left block of the power is \(C^p\) and the remaining blocks are determined by row sums and the last row.

Conversely suppose any row-stochastic real \(T\) has \(T^p=Q\). It commutes with \(Q\) and hence with \(Q^3\). Let \(v=e_a^{\mathsf T}T\) be its row at state \(a\). It is nonnegative with sum one. Since \(e_a^{\mathsf T}Q=e_a^{\mathsf T}\), commutation yields \(vQ=v\), so \(vQ^3=v\). But \(Q^3=\mathbf1 e_a^{\mathsf T}\) and \(v\mathbf1=1\) imply \(vQ^3=e_a^{\mathsf T}\). Consequently \(v=e_a^{\mathsf T}\). This argument expressly excludes spurious roots in which the marked absorbing state changes into other states and returns after \(p\) steps.

Thus \(T\) has top-left nonnegative block \(C\), zero bottom-left block and bottom-right entry one. The top-left equality in \(T^p=Q\) is \(C^p=P\), hence \(B=RC\) is a nonnegative root of \(A\) and (2) implies the NMF source is yes. We have the exact equivalence between source feasibility and stochastic-root existence; the absorbing lift relies on the input's nilpotency and known bounded forward witness, not a general normalization claim for arbitrary nonnegative matrices.

## 4. The field qualification and an irrational-witness consequence

The forward constructions (3)–(5), (11)–(12) use only ordered-field operations and inequalities; dividing a nonzero column by its positive field-valued sum is legitimate. The reverse constructions use support and powers and hence remain valid with entries in any ordered subfield \(F\subseteq\mathbb R\) containing the source coefficients. In particular a rational matrix \(M\) has a nonnegative **factorization with rational entries** of inner dimension \(r\) if and only if the constructed rational \(A,Q\) have respectively nonnegative or stochastic roots with rational entries. No assertion is made that a real root of an arbitrary rational input can be made rational.

Shitov, *Nonnegative rank depends on the field II*, arXiv:1605.07173 (2016), explicitly provides a \(21\times21\) nonnegative integer matrix representable as a sum of nineteen nonnegative real rank-one matrices but not nineteen rational nonnegative rank-one matrices [4, abstract and main construction]. Such a sum is exactly an inner-dimension-nineteen nonnegative factorization over the relevant field, since every nonzero nonnegative rank-one matrix factors over that field by selecting a positive pivot entry. Padding with zero products handles "at most". Deleting any zero rows/columns preserves this distinction. Apply the gadgets with \(r=19\) to this source (even if deletion is unnecessary). For every fixed \(p\ge2\) the resulting two rational matrices admit real roots of the required kind but have **no rational** roots of the required kind. This does not depend on the efficiency of finding their actual roots. For the nonnegative problem, if desired, clearing denominators in the source/gadget by multiplying \(A\) by a positive rational \(p\)-th power can make its entries integer while preserving the equivalence over both fields. The stochastic input naturally remains rational.

This establishes a concrete obstruction to a universal NP-witness argument that merely lists rational entries of a valid root. It does not rule out all possible succinct algebraic certificates or prove that the decision languages are outside NP.

## 5. Bit complexity and completeness

For fixed \(p\) the matrices in (1),(12) have dimension linear in the input dimensions once \(r\) is reduced to the nontrivial range. Their entries in (1) are just zeros, ones and \(M_{ik}\); rational sums, exponentiation \(R^p\) for fixed \(p\), division and row-sum completion in (11)–(12) have polynomial bit cost and bit length. The output does not need the unknown factors. A yes exceptional source can be mapped to the construction for \(M=(1)\), \(r=1\), which has \(A^3=0,A^2\ne0\) and a root. A no exceptional source can be mapped to \(M=I_2,r=1\), with nonnegative rank two by ordinary rank, which has the same gadget promises but no required root. For the stochastic target use their absorbing lifts. These explicit fixed instances make the source preprocessing a genuine many-one reduction.

Membership in \(\exists\mathbb R\) is immediate but not merely a bit-free witness assertion. One existentially quantifies all entries of the candidate matrix \(B\), imposes the nonnegativity inequalities, and encodes the equalities \(B^p=A\) by introducing intermediate matrix variables for matrix multiplications. For stochastic roots also impose exact linear row-sum equations. All coefficients are rational input entries or small integers, so the resulting system has polynomial bit length and can be built in polynomial time for fixed \(p\). If \(p\) is binary encoded, repeated squaring and multiplication according to its bits gives \(O(\log p)\) matrix multiplication constraints, each having \(N^2\) quadratic equations of length \(O(N)\), no expansion into exponentially high-degree polynomials needed. Hence the variable-exponent versions belong to \(\exists\mathbb R\) as well, and their hardness already occurs at \(p=2\).

By Shitov's Theorem 2 and the equivalences proved above this establishes Theorem 1. The statements are about rational input with real-entry witnesses and exact equality. They do not assert the complexity of existential root search restricted to rational witnesses, approximation models, or a generator logarithm. Since \(\mathrm{NP}\subseteq\exists\mathbb R\), in the ordinary bit model either of these exact root-existence languages is in NP **if and only if** \(\mathrm{NP}=\exists\mathbb R\); the equality is a long-standing open question. This is an exact complexity classification, not a proof of strict separation or decidability of stochastic embeddability.

## 6. Source comparison and priority

Bausch–Cubitt [1], Theorems 1 and 3 physical p4, state NP-completeness of stochastic and nonnegative square-root existence, and §2.3 Definition 17 physical p10 gives exactly rational input and existence of stochastic square root (no restriction to rational root entries). Their distinct Definitions 18,19 concern a finite indexed family of roots already supplied in some form; we do not claim hardness for that finite-list formulation. Theorem 20 recognizes that obtaining such a finite-family instance from divisibility is justified for the non-derogatory case. However Lemma 21 physical pp11–12 asserts NP membership of the divisibility and root problems by declaring a matrix witness polynomial-sized because it can be squared and checked. No general bit encoding or size theorem is established by this reasoning. Later Lemma 33 relies on this claimed unrestricted NP containment to reduce general instances to the non-derogatory ones. Our hardness lies entirely in singular inputs, not the non-derogatory restricted class. The earlier NP-hardness reductions and their finite-family or suitably promised scopes are not disputed here. The two \(\exists\mathbb R\)-complete classifications identify what additional equality of complexity classes would be needed to obtain exact unrestricted NP-completeness in the usual bit model. We make no assertion about their quantum generalization or doubly stochastic variants: the absorbing construction is inherently non-doubly-stochastic except trivial instances.

The conventional prior gate searched exact source title and identifier and combinations of square-root/nonnegative/stochastic/ETR/nonnegative-factorization, yielding [1], related Higham–Lin matrix-root literature and [2,4], not an exact matching reduction. Schaefer–Cardinal–Miltzow's *The Existential Theory of the Reals as a Complexity Class: A Compendium*, arXiv:2407.18006, Appendix A21 presents the prior NMF completeness result but no stochastic-root heading was found by direct text search. The user's research repository returned zero for exact identifier 1411.7380. Direct WRS catalog (12,447 works) exact 1411.7380, 'nonnegative matrix square root existential theory reals', and 'stochastic square root nonnegative factorization' each returned zero; broader 'stochastic matrix root' returned unrelated subjects. Direct EvidencePress release catalog had no matching 'stochastic root' or 'Bausch' titles/summaries. Indexed precise independent-catalog queries (Hexagon, aiXiv, ReductionResearch, EvidencePress) found no matching result; earlier direct Hexagon catalog HTTP403 was not circumvented. Priority remains provisional and no claim of first-ever reduction is guaranteed. The exact original proof has passed two independent internal mathematical audits: the Director audit (3,131 bytes) and the Taranenko3 audit (4,956 bytes, SHA-256 `7c991a88a99d53ec29e12af0a75d9f6d1bca65165ff3ec4c6c9d5f083cd49706`). This revision changes status text only; its mathematical statements, proofs and references are unchanged. 

[1] J. Bausch and T. Cubitt, *The Complexity of Divisibility*, Linear Algebra and its Applications 504 (2016),64–107, DOI10.1016/j.laa.2016.03.041, https://arxiv.org/pdf/1411.7380v2, Theorems 1,3, §2.3 Defs 17–19 and Lemma 21, Lemma 33 and §4. Original NP-hardness credited.

[2] Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, https://arxiv.org/pdf/1606.09068, Theorem 2 physical p2 (NMF polynomial-time equivalent to ETR).

[3] S. A. Vavasis, *On the complexity of nonnegative matrix factorization*, SIAM Journal on Optimization 20 (2009),1364–1377. Prior NP-hardness for exact NMF; general NMF \(\exists\mathbb R\)-completeness from [2].

[4] Y. Shitov, *Nonnegative rank depends on the field II*, https://arxiv.org/abs/1605.07173 (May 2016), explicit 21×21 integer source with nonnegative rank 19 over R but not over Q.

**End of research note.**
