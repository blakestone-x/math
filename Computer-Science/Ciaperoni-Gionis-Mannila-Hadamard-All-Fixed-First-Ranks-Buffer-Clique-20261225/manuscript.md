# The full fixed-first-rank Hadamard decomposition complexity boundary: every fixed rank at least two is NP-hard

**Research candidate, 25 December 2026, independent audits pending.** This is a companion to the independently internally audited rank-two Matching Cut reduction for the exact Hadamard decomposition problem of Ciaperoni, Gionis and Mannila (2024), Problem 1, §4.3, and Schaefer–Cardinal–Miltzow A-Open9. The previous theorem gives NP-hardness with first rank exactly two, second rank variable, including square completely positive Gram inputs. Here we show the same hardness for **every fixed first rank \(K\ge2\)** by adding independent buffer cliques and passing to a two-dimensional tensor quotient. We also give a rational correlation-matrix variant, with both target and desired factors completely positive correlation matrices having supplied or existential rational nonnegative Gram factors. The first-rank-one polynomial-time result from the predecessor, together with this theorem, characterizes exactly which fixed first rank bounds yield NP-hardness when the other rank is variable (unless P=NP). For every pair of fixed ranks, a separate companion proves polynomial time; there is no contradiction because the second rank used in this reduction is variable. This is a hardness classification of the fixed-first-rank restrictions, not a resolution of the unrestricted \(\exists\mathbb R\)-completeness question or of approximate factorization. The earlier tensor-feature identity, rank-product upper bound and identity saturation example in the original source are credited.

## 1. Statements

For real matrices \(D,E\) equally sized, let \(D\odot E\) denote their entrywise product. Given \(M\) and \(K,k\), the exact decision asks whether \(M=D\odot E\) with the ranks bounded by \(K,k\) respectively, or, in the exact-rank version, equal to \(K,k\). A **correlation matrix** here is a real symmetric PSD matrix with diagonal equal to one; the completely positive correlation matrices considered additionally have an entrywise nonnegative real Gram factor. We use ordinary rank, not PSD rank or CP rank.

**Theorem A.** Fix any integer \(K\ge2\). Exact Hadamard decomposition with first factor rank at most (or exactly) \(K\), second variable rank at most (or exactly) \(k\), is strongly NP-hard on each of the following input classes:
1. rectangular binary matrices of ordinary rank \(Kk\);
2. square completely positive integer matrices with entries in \(\{0,1,2\}\), of ordinary rank \(Kk\), with an explicitly supplied binary nonnegative Gram factor.
On the second class the hardness remains when the two Hadamard factors are required to be PSD, or even completely positive with binary Gram factors. For the first two stated constructions the exact equivalence to Matching Cut holds over any field (usual algebraic transpose for the ordinary matrix factors); PSD and CP promises refer to real factors as usual. On the canonical graph-derived families the decision is NP-complete. No membership in NP for the unrestricted real-valued decision is asserted.

**Theorem B (correlation promise).** Fix any integer \(K\ge2\). The same hardness holds on rational completely positive correlation matrices \(M\) of ordinary rank \(Kk\), with all denominators dividing \(25\), and a supplied explicit rational nonnegative Gram factor with all rows unit norm. A yes instance admits \(M=D\odot E\) with both \(D,E\) themselves completely positive correlation matrices of exact ranks \(K,k\) and explicit rational nonnegative unit-row-norm Gram factors. A no instance admits no such decomposition even with completely unrestricted real or complex ordinary rank-\(\le K,\le k\) factors. In particular the hardness holds with diagonal entries fixed exactly at one and all entries in \([0,1]\). No strictly entrywise-positive or positive-definite input claim is made.

By the predecessor's rank-one formula, first rank bound one with variable second rank is polynomial time; this is true also for ordinary exact first and second ranks, which can be decided by the rank and counts of the target's zero rows and columns (with the zero target handled separately). Thus Theorems A–B give a sharp fixed-first-rank boundary for the unrestricted ordinary Hadamard decision, and analogous hardness for the first ranks at least two on the stated stronger promises.

## 2. Graph and matrix construction

Let \(G=(V,\mathcal E)\) be a finite simple undirected graph with \(N=|V|\). A matching cut is a bipartition of \(V\) into two nonempty parts for which the crossing edges are a matching. The classical NP-completeness of Matching Cut is due to Chvátal (1984), even at maximum degree four.

Since \(K\) is fixed, it suffices to consider \(N>K+1\); finitely many smaller graph sizes can be solved directly in constant time depending on \(K\). Restricting to larger sizes preserves NP-hardness. Equivalently a total reduction from arbitrary matching-cut instances may evaluate these finitely many small graphs and send them to fixed sufficiently large yes or no graphs (a long path or a sufficiently large clique). Put
\[
       k=N-1>K,\qquad R=Kk.
 \tag{1}
\]
Select \(N\) distinct indices among \([R]\) to represent the vertices of \(G\), numbered first. In addition choose \(K-2\) disjoint groups of \(k\) indices each, disjoint from the original vertices. Call these the buffer groups. There is room, because
\[
       N+(K-2)k=(K-1)k+1\le R.
\]
The remaining \(k-1\) indices are filler indices. Introduce a graph \(\widetilde G\) on all \(R\) indices whose edges consist exactly of the original edges \(\mathcal E\), plus every pair of different indices in the same buffer group. There are no other edges. This is a construction graph used to specify matrix rows, not the source instance of Matching Cut. In particular the buffer cliques and fillers need not satisfy the original graph instance's degree restriction.

Build a matrix \(H\) with \(R\) columns, whose initial \(R\) rows equal \(I_R\), and one extra row for every edge \(\{u,v\}\) of \(\widetilde G\), of the form
\[
                       e_u^{\mathsf T}+e_v^{\mathsf T}.
 \tag{2}
\]
For the rectangular case, target \(H\). For the square CP case, target \(HH^{\mathsf T}\), with supplied binary Gram \(H\). For the correlation case, change each extra row (2) to a normalized rational two-coordinate row
\[
               \tfrac35 e_u^{\mathsf T}+\tfrac45 e_v^{\mathsf T},
                 \qquad u<v,
 \tag{3}
\]
keeping the initial identity rows, and call the resulting matrix \(H_c\). The correlation target is \(H_cH_c^{\mathsf T}\) with its supplied Gram. All rows of \(H_c\) have norm exactly one; its ordinary rank is \(R\). Thus the target is CP with unit diagonal and rational entries in \([0,1]\) whose denominators divide \(25\). Likewise \(HH^{\mathsf T}\) is CP with entries \(0,1,2\). In each case ordinary rank is exactly \(R\), because \(I_R\) is a submatrix (principal for the square cases) and \(R\) is an upper rank bound from the displayed factor.

For fixed \(K\), the number of extra edges is \(|\mathcal E|+(K-2)\binom{k}{2}\), so the output dimensions and explicit encoding remain polynomial in input graph size. Matrix entries are uniformly bounded integers or rational constants with fixed denominator independent of the ranks. This is why the result is strong NP-hardness.

## 3. Tensor-feature constraints inherited from the identity block

For any matrix factorization \(D=XY^{\mathsf T}\) of rank at most \(K\), \(E=UV^{\mathsf T}\) of rank at most \(k\), pad the ordinary factors to those inner dimensions. At row \(i\) and column \(j\), their tensor-feature vectors are
\[
       z_i=x_i\otimes u_i,\qquad
       w_j=y_j\otimes v_j
             \quad\text{in }F^K\otimes F^k.
 \tag{4}
\]
The entrywise product is given by the bilinear coordinate pairing
\[
              (D\odot E)_{ij}
                =\langle z_i,w_j\rangle.
 \tag{5}
\]
For arbitrary factors over \(\mathbb C\), the transpose in these ordinary matrix factorizations is not conjugated, and the pairing is the ordinary nondegenerate bilinear one. The algebraic argument works over any field for the integer construction.

All three targets contain \(I_R\) on the initial \(R\) rows and initial \(R\) columns. Therefore, in any putative Hadamard factorization of the target with the two ranks bounded by \(K,k\), equations (4)–(5) force
\[
                     \langle z_i,w_j\rangle=\delta_{ij}
                     \qquad(1\le i,j\le R).
 \tag{6}
\]
In particular the first \(R\) tensor rows and columns are dual bases of the full \(R=Kk\)-dimensional tensor space. All these initial row tensors are nonzero pure tensors, and every subset is linearly independent.

For every extra edge row, pairing its feature against the first \(R\) columns gives the prescribed row (2) or (3), since in both square target constructions the first \(R\) Gram row coordinates equal the original row against \(I_R\). Since the \(w_j\) in (6) form a basis, that edge feature must literally be
\[
                  z_{uv}=\alpha z_u+\beta z_v,
 \tag{7}
\]
with \((\alpha,\beta)=(1,1)\) in the binary and integer CP cases, and respectively \((3/5,4/5)\) at ordered endpoints in the real/rational correlation case. In particular both coefficients are nonzero in the fields claimed, each pair of initial edge endpoints is independent, and (7) is a nonzero pure tensor.

We use two elementary consequences of rank-one matrix geometry. A nonzero pure tensor in \(F^K\otimes F^k\) determines a unique pair of projective factor lines. If independent pure tensors \(x\otimes u\) and \(x'\otimes u'\) have a pure sum with both coefficients nonzero, they share either their first factor line \(Fx=Fx'\) or their second factor line \(Fu=Fu'\): if both pairs of lines differ, each constituent pair is linearly independent, and the corresponding matrix has rank two by restriction to dual coordinate functionals. Conversely a shared factor line gives a pure nonzero sum. This is the same tensor-sum lemma as in the predecessor.

## 4. Buffer cliques force independent full first-factor slices

Consider one buffer group of \(k\) initial index tensors. Every pair in that group has a pure weighted sum, by (7) and the complete clique of row constraints. We claim that all the tensors in the group share one first-factor line or all share one second-factor line.

If all first-factor lines agree, the assertion is proved. Otherwise choose tensors \(z_i,z_j\) whose first lines are different. Their second lines must agree, say equal to \(L'\), by the pure-sum lemma. Any third tensor whose second line differs from \(L'\) would be forced by its pure sum with \(z_i\) to have the same first line as \(z_i\), and by its pure sum with \(z_j\) to have the same first line as \(z_j\), impossible. Thus all second lines agree in this case. This argument is valid for any \(k\ge2\); no ordering, positivity, or generic conditions on factor vectors are needed.

The shared-second-line alternative is impossible in a buffer group: all its \(k\) independent tensors would lie in \(F^K\otimes L'\), a subspace of dimension \(K<k\). Consequently each buffer group has a common first-factor line \(L_b\subset F^K\). Its \(k\) independent tensors span the entire \(k\)-dimensional slice
\[
                       L_b\otimes F^k .
 \tag{8}
\]
There are \(K-2\) buffer groups, all disjoint subsets of the initial basis in (6). Their slice spaces (8) have direct sum, because the union of all their actual basis tensors is linearly independent.

The lines \(L_b\) are themselves independent in the following precise sense. Choose nonzero \(a_b\in L_b\). A nontrivial relation \(\sum_b\lambda_b a_b=0\) would, on tensoring with any fixed nonzero \(u\in F^k\), give the relation \(\sum_b\lambda_b(a_b\otimes u)=0\) between the full slice spaces (8), with at least one nonzero summand. This contradicts their direct-sum property. Therefore
\[
        W=\operatorname{span}(L_1,\ldots,L_{K-2})
            \subset F^K,\qquad \dim W=K-2,
 \tag{9}
\]
and the span of every buffer tensor combined is exactly \(W\otimes F^k\). For \(K=2\) there are no buffer groups and \(W=\{0\}\).

## 5. Quotient reduction to the rank-two soundness argument

Let \(\pi:F^K\to F^K/W\) be the quotient map. The induced linear map
\[
    \Pi=\pi\otimes \operatorname{id}_{F^k}:
           F^K\otimes F^k\longrightarrow (F^K/W)\otimes F^k
 \tag{10}
\]
has kernel exactly \(W\otimes F^k\). For instance choose a basis of \(W\) and extend it to a basis of \(F^K\); (10) kills precisely the corresponding product-basis components with first index in \(W\). The quotient first-factor space has dimension two by (9).

For original vertex indices \(i\in V\), put \(\bar z_i=\Pi z_i\). They are independent: any linear combination of original \(z_i\)'s that maps to zero must lie in the span of the buffer tensors, by (10). The original vertex tensors and buffer tensors are a disjoint subset of the initial independent basis (6), so all the coefficients of the original combination must vanish. In particular each \(\bar z_i\) is nonzero and pure, because \(\Pi(x_i\otimes u_i)=\pi(x_i)\otimes u_i\).

For an original graph edge, applying \(\Pi\) to (7) gives
\[
                \Pi z_{uv}=\alpha \bar z_u+\beta\bar z_v.
 \tag{11}
\]
The right side is nonzero since \(\bar z_u,\bar z_v\) independent and both coefficients nonzero. The left side is a projected pure tensor, hence it is either zero or pure, and zero has just been excluded. Thus every edge of \(G\) enforces the same pure-sum property among \(N=k+1\) independent pure tensors in a space with factor dimensions \((2,k)\).

Partition the original \(N\) vertices according to their first projective factor lines in \(F^K/W\). Each such class contains at most \(k\) independent tensors, because its tensors lie in a \(k\)-dimensional first-line slice. Therefore at least two classes are nonempty. Each second-line class contains at most two, because the quotient first dimension is two. If an original edge crosses between first-line classes, (11) and the pure-sum lemma force its endpoints to share a second-line class. Thus every vertex has at most one neighbor in a different first-line class. Take any one nonempty first-line class as one side of a cut and its nonempty complement as the other; all crossing edges form a matching. This is exactly the soundness direction of the predecessor, now deduced inside the quotient without assuming any coordinate basis for the original features. It proves that any arbitrary Hadamard factorization of any of the three targets implies a matching cut in \(G\).

Also the rank-product upper bound gives
\(\operatorname{rank}(D\odot E)\le \operatorname{rank}D\operatorname{rank}E\).
Since each target ordinary rank equals \(R=Kk\), any factorization of the target with the prescribed upper bounds must have the two ranks exactly \(K,k\). No extra exact-rank issue exists in the reduction.

## 6. Completeness and the normalized Gram promise

Suppose \(G\) has matching cut \(V=S\sqcup T\), with both sides nonempty. Each side contains at most \(N-1=k\) vertices. Give the two sides the two standard first basis vectors \(a_{K-1},a_K\) of \(F^K\), respectively. Give each crossing edge one distinct second-coordinate label in \(\{1,\ldots,k\}\), assign that label to both its endpoints, then assign unused labels independently to the as-yet-unlabeled vertices on either side, injectively within that side. The crossing edges form a matching, so this is possible just as in the predecessor. The \(N\) original vertex features are now distinct standard product-basis tensors from the last two first-coordinate slices.

Use the first \(K-2\) standard basis vectors \(a_b\) for the buffer groups respectively, assigning each of the \(k\) indices in group \(b\) a different tensor \(a_b\otimes b_\ell\), \(\ell=1,\ldots,k\), where \(b_\ell\) are the standard second basis vectors. These tensors fill exactly the buffer slice product-basis coordinates. Use all remaining product-basis tensors in any order for the \(k-1\) filler indices. Thus the initial \(R\) feature vectors form a permutation of the full standard product basis, and both constituent vector factors run through all their standard basis vectors.

Every buffer clique edge shares its first-coordinate basis vector and has distinct second vectors; its sum in (2) is therefore pure. Every original edge within one side has the same first basis vector and distinct second vectors; every crossing edge has the same second basis vector and the two different last first basis vectors. Consequently every extra edge row has pure feature (2), and both constituent vectors are binary (one is a unit coordinate vector, the other a sum of two distinct unit coordinate vectors). The same is true with weights (3), replacing the sum in the varying factor by \(3/5\) times one coordinate vector plus \(4/5\) times a different coordinate vector. In the latter construction **both constituent vectors have Euclidean norm one**, since the nontrivial vector has squared norm \(9/25+16/25=1\). All such factors are rational and nonnegative.

For the rectangular target \(H\), take the column tensor features equal to the first \(R\) product-basis row tensors, a dual basis; use the constructed pure edge features for extra rows. Pairing (5) gives \(H\). The constituent ordinary factors of row and column features have ranks \(K,k\), and the two matrices in the entrywise product are themselves binary, since column constituent vectors are standard basis vectors.

For the square targets, use exactly the same tensor row and column features for every index, including the extra edge rows. Their Gram matrix is \(HH^{\mathsf T}\) or \(H_cH_c^{\mathsf T}\), because those rows specify the coordinates of their tensors in the reordered orthonormal product basis. Set \(D=XX^{\mathsf T}\), \(E=UU^{\mathsf T}\), where \(X,U\) have rows the first and second constituent vectors. The tensor inner-product formula yields \(M=D\odot E\) and exact constituent ranks \(K,k\), since the initial product features ensure every basis constituent occurs. These are CP Gram factors, binary in the integer case. In the normalized case all constituent rows have norm one by the preceding argument, so both \(D,E\) are CP correlation matrices with explicit rational nonnegative unit-norm Gram factors. They automatically have entries in \([0,1]\). This proves the respective complete yes directions, including the stronger factor restrictions in Theorems A–B.

No normalizing irrational square roots are required anywhere: the fixed pair \(3/5,4/5\) suffices for the normalized rational construction. We do not transfer the correlation matrices to arbitrary finite characteristics, because in such a field those rational coefficients may be undefined or zero; the field-independent statement was only for (2) and its symmetric Gram target.

## 7. Complexity conclusions and limits

For every fixed \(K\ge2\) the graph-to-matrix transformation takes polynomial time and gives the equivalence of Matching Cut and exact Hadamard feasibility at ranks \(K,N-1\). This proves strong NP-hardness for each such fixed first rank. Since rank-product saturation forces exact ranks, it applies to both the original CGM rank-upper-bound problem and the compendium's rank-exact formulation. On the canonical families the converse construction yields binary/rational witnesses of polynomial encoding size; equivalently one can verify a matching cut. Thus NP-completeness on the canonical graph-derived decision is exact, but nothing here establishes NP membership of all instances. The general real decision lies in \(\exists\mathbb R\) as the original source notes; this reduction does not settle \(\exists\mathbb R\)-hardness. No gap approximation guarantee or complexity bound for optimization with nonzero error is proved.

When \(K=1\), at-most rank decision is equivalent to \(\operatorname{rank}M\le k\) by the rank-product bound and the factor \(D=\mathbf1\mathbf1^{\mathsf T}\); the predecessor also gives the full polynomial-time exact-rank formula. For every \(K\ge2\) fixed and variable \(k\), the theorem here gives hardness. If instead \(K,k\) are both fixed, a separate audited companion gives deterministic polynomial-time exact feasibility for the entire fixed tuple. These results jointly characterize the complexity transition along the fixed-first-rank axis. They do not say that all nontrivial variable-rank restrictions are NP-complete or ETR-complete.

## 8. Source and prior record

[1] Martino Ciaperoni, Aristides Gionis, Heikki Mannila, *The Hadamard decomposition problem*, Data Mining and Knowledge Discovery 38 (2024), 2306–2347, [DOI 10.1007/s10618-024-01033-y](https://doi.org/10.1007/s10618-024-01033-y), [primary Aalto reprint](https://acris.aalto.fi/ws/portalfiles/portal/154627464/The_Hadamard_decomposition_problem.pdf). Problem 1 physical p12 and §4.3 physical p14 give the rank-at-most optimization and ETR membership of exact feasibility. Appendix A.2 printed p2335 Eqs. (9)–(10), Fig. 13 give the row/column tensor-feature identity; Proposition 3 printed p2336 discusses full rank span, and Fig.1 / Appendix A.1 uses identity saturation. We credit them explicitly, and do not claim first formulation, feature identity or saturation.

[2] Marcus Schaefer, Jean Cardinal, Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), A-Open9 physical p85/printed p84, exact rank definition and ETR membership.

[3] Václav Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8 (1984), 51–53, [DOI 10.1002/jgt.3190080106](https://doi.org/10.1002/jgt.3190080106), establishes the Matching Cut NP-completeness used here, including maximum degree four.

[4] Nicolas Gillis, Subhayan Saha, Stefano Sicilia, Arnaud Vandaele, *Manifold-based Algorithms for the Hadamard Decomposition*, [arXiv:2605.28980v1](https://arxiv.org/abs/2605.28980), 27 May 2026, Lemmas 2.3–2.4 relate the Hadamard model to product-basis pure tensor features, then use these for numerical algorithms. Related tensor factorizations, identifiability and computation from Oneto and Vannieuwenhoven [arXiv:2308.06597](https://arxiv.org/abs/2308.06597) are prior. No first tensor-geometry claim is made.

[5] Independently internally audited rank-two Matching Cut hardness predecessor, exact original SHA-256 f6f121f7d1f7b7ff54f9a54b91b150312d0db1022d3314ad47a5bd11b0901327, and reviewed v2 SHA-256 9927f6c6372d96c8cc0e1b11e34d5a2e12887fed93aaa52f11e5de9dc7a04a7e. This companion builds on its graph edge-sum mechanism, extending by buffer cliques and a normalized rational Gram promise; no duplication of the original theorem is claimed as a separate discovery. The rank-one exact formula cited is also from that predecessor.

The exact source and broad initial WRS prior screen in the predecessor were clear provisionally. Supplementary direct WRS catalog (12,447 works, 12,637 versions) queries "Hadamard decomposition fixed first rank hardness", "Hadamard decomposition correlation matrix hardness", "Hadamard product decomposition tensor clique" each returned zero. Targeted conventional indexed searches for fixed-first-rank Hadamard NP-hardness, correlation-matrix hardness, and Matching Cut factorization surfaced the credited original source rather than these extensions. Direct priority screening is provisional; independent external acceptance and definitive priority are not claimed. Two fresh internal proof audits of these extensions are required.
