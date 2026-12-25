# Inverse-polynomial-gap hardness of PSD Hadamard decomposition for every fixed first rank at least two

Release note: this copy changes only verification-status sentences of exact audited original SHA-256 c3b3556a88964350344f2d8a7af537904d38fe16a2f379456031d07fc0004330. The mathematical proof is unchanged. See attached independent audit receipts.

**Reviewed research manuscript, 25 December 2026. Two independent internal mathematical audits passed. See the accompanying audit receipts and the prior-art correction for Q018/Q019.** The exact Hadamard decomposition problem of Ciaperoni, Gionis and Mannila (2024), Problem 1 and §4.3, is listed in its decision form as A-Open9 by Schaefer–Cardinal–Miltzow. The preceding Matching Cut and buffer-clique constructions in this research program give exact hardness for every fixed first rank at least two, including completely positive correlation inputs. This companion establishes an explicit inverse-polynomial **approximation gap** for a more restricted but particularly natural matrix class: the two desired Hadamard factors must be positive semidefinite real symmetric or complex Hermitian matrices. They need not have prescribed diagonal entries, although our yes-witness factors are completely positive correlation matrices with rational nonnegative Gram factors. The proof quantitativeizes the normalized pure-tensor graph encoding and controls buffer-clique quotient stability. No approximation hardness for arbitrary signed, indefinite, or nonsymmetric ordinary-rank factors is asserted. In particular this is not a solution of the unrestricted approximate Problem 1 or unrestricted \(\exists\mathbb R\)-completeness. The exact rank-product feature representation is prior and credited; our contribution here is the explicit separation and stable PSD argument.

## 1. Claim and target class

For a real symmetric or complex Hermitian matrix \(D\), positive semidefinite means \(D\succeq0\); its rank is ordinary real or complex matrix rank. A real correlation matrix is a symmetric PSD matrix with all diagonal entries one. It is completely positive (CP) when it has a nonnegative real Gram factor.

**Theorem.** For every fixed integer \(K\ge2\) there is a polynomial-time reduction from Matching Cut to the following gap problem. From a simple graph \(G\) with \(N\ge2K+1\) vertices, produce a rational CP correlation matrix \(M\) with an explicitly supplied rational nonnegative Gram factor, \(k=N-1\), ordinary rank \(R=Kk\), and
\[
                   \varepsilon=\frac{1}{2^{40} K N^3}.
 \tag{1}
\]
All entries of \(M\) lie in \([0,1]\) with denominators dividing \(25\). The reduction has:
- **Yes:** \(M=D\odot E\) for CP correlation matrices \(D,E\) of ranks exactly \(K,k\), respectively, each with an explicit rational nonnegative Gram witness from the cut.
- **No:** for every real symmetric PSD or complex Hermitian PSD \(D,E\) of ranks at most \(K,k\) respectively, even without any constraint on their diagonal entries,
\[
                   \|M-D\odot E\|_{\max}>\varepsilon/4,
 \tag{2}
\]
where the maximum entry norm of a complex matrix uses the absolute value. If \(D,E\) are required to be correlation matrices, the stronger lower bound \(>\varepsilon\) holds.

Consequently distinguishing exact feasibility from an inverse-polynomial additive error gap is NP-hard even for PSD Hadamard factors at every fixed first rank \(K\ge2\), variable second rank. The same result holds for the Frobenius norm (which dominates the maximum entry norm), and squared Frobenius loss with the squared gap. If reported as mean-square or relative Frobenius error, division by the polynomial-size matrix dimensions or norm yields an inverse-polynomial gap as well. The matrix entries, rank bounds and (1) have polynomial bit encoding. This does not imply the same gap for indefinite ordinary low-rank matrix factors.

## 2. Normalized target and exact completeness

The construction is the same as the exact buffer-clique companion, repeated here. Matching Cut asks for a partition into two nonempty sides such that each vertex has at most one neighbor across the cut. Chvátal (1984) proves NP-completeness even at maximum degree four. Since \(K\) is fixed, excluding finitely many input sizes \(N<2K+1\) preserves hardness (those instances can be solved separately and mapped to fixed larger yes or no graphs).

Let \(k=N-1\ge2K\), \(R=Kk\). Choose the first \(N\) of the \(R\) indices as original vertices. In addition designate \(K-2\) disjoint buffer groups of \(k\) indices each, disjoint from the original vertices. The remaining \(k-1\) indices are fillers. Let \(\widetilde G\) have the original edges on the first \(N\) vertices, plus every pair within each buffer group; no other edges. For \(K=2\) there are no buffers. Put \(\alpha=3/5\), \(\beta=4/5\). Let \(H_c\) have \(R\) columns, its first \(R\) rows \(I_R\), and for every edge \(\{u,v\}\) of \(\widetilde G\) with \(u<v\), the extra row
\[
                          \alpha e_u^{\mathsf T}+\beta e_v^{\mathsf T}.
 \tag{3}
\]
Take \(M=H_cH_c^{\mathsf T}\). Since every row of \(H_c\) is rational nonnegative with norm one, \(M\) is a CP correlation matrix with the stated entries; its principal identity block proves rank exactly \(R\). The number of rows is \(R+|\mathcal E(G)|+(K-2)\binom{k}{2}\), polynomial in \(N\) at fixed \(K\).

If a matching cut exists, assign its two sides the last two first basis vectors of \(\mathbb R^K\), and the original vertices second labels in \(\{1,\dots,k\}\) injective within each side, with every crossing matched pair using the same second label. This is possible since each side has at most \(N-1=k\) vertices and crossing edges are a matching. Use the other \(K-2\) first basis vectors for the respective buffer groups, with all \(k\) standard second basis vectors in each. Extend the features to a permutation of the standard \(K\times k\) product basis by using unused tensors for fillers. In an edge row, both endpoints share the first basis vector (within a side or a buffer) or the second basis vector (matching cut edge). Thus their weighted sum (3) is a pure tensor whose two constituent vectors are nonnegative rational unit vectors: the varying constituent is a sum of different standard coordinates with weights \(3/5,4/5\), and the other is standard. Taking the ordinary Gram matrices \(D=XX^{\mathsf T}\), \(E=UU^{\mathsf T}\) of the two families of constituent row vectors yields \(M=D\odot E\). Indeed tensor inner products are products of constituent inner products, and the tensor features have Gram \(H_cH_c^{\mathsf T}\) in the reordered standard product basis. Each constituent family contains the respective full standard basis in its initial \(R\) rows, so ranks are exactly \(K,k\). This proves the exact yes statement.

## 3. Quantitative pure tensor and projection bounds

We work with Hermitian spaces over \(\mathbb C\); the real case is included. A PSD correlation matrix \(D\) of rank at most \(K\) admits unit Gram vectors \(x_i\in\mathbb C^K\), and similarly \(E\) gives \(u_i\in\mathbb C^k\). Padding by zeros if necessary is harmless. We choose the same Hermitian inner product convention throughout, and \(z_i=x_i\otimes u_i\) are unit tensors with Gram entries
\[
                 \langle z_i,z_j\rangle=D_{ij}E_{ij}.
 \tag{4}
\]
The product of Hermitian Gram matrices is their entrywise product in this expression, not their ordinary matrix product. For unit vectors \(x,x'\), define their projective line distance
\[
             d(x,x')=\|xx^*-x'x'^*\|_{\rm op}
                   =\sqrt{1-|\langle x,x'\rangle|^2}.
 \tag{5}
\]
The equality follows by diagonalizing the difference of the two rank-one projections in the two-dimensional span (zero if lines agree). This is the usual metric on one-dimensional subspaces and satisfies the triangle inequality by that of the operator norm. It does not depend on phases. For any unit \(x,u\), the squared distance of \(x\otimes u\) to the slice \(\operatorname{span}(x')\otimes\mathbb C^k\) is \(d(x,x')^2\). Similarly for a second-factor slice.

We use two estimates.

**Projection trace estimate.** Let \(f_1,\dots,f_h\) be unit vectors with \(|\langle f_i,f_j\rangle|\le \eta\) for \(i\ne j\). Their Gram matrix has diagonal one, off-diagonal row sum in absolute value at most \((h-1)\eta\), and hence maximum eigenvalue at most \(1+(h-1)\eta\), minimum eigenvalue at least \(1-(h-1)\eta\), by the triangle bound on the quadratic form (or Gershgorin). For any orthogonal projection \(P\) of rank \(s\),
\[
                    \sum_{i=1}^h\|P f_i\|^2
                         \le s(1+(h-1)\eta).
 \tag{6}
\]
Indeed the positive matrix \(\sum f_if_i^*\) has nonzero eigenvalues the same as their Gram matrix and norm at most the indicated value; take its trace against \(P\). This remains true for subsets of any initially nearly orthonormal family.

**Approximate pure tensor sum estimate.** For unit \(x,x'\in\mathbb C^K\), \(u,u'\in\mathbb C^k\), positive real weights \(a,b\), set
\[
                     T=a\,x\otimes u+b\,x'\otimes u'.
\]
Its reshaped matrix has rank at most two. If neither constituent pair is proportional, choose orthonormal bases in the two separate spans starting at \(x\) and \(u\), so the orthogonal component moduli of \(x',u'\) are respectively \(d(x,x')\), \(d(u,u')\). The two-by-two coordinate matrix of \(T\), obtained by the usual unitary left action and transposed unitary right action, has determinant of absolute value \(ab\,d(x,x')d(u,u')\). Its nonzero singular values agree with those of the whole reshaped tensor via these unitary factors. Thus the product of the two singular values (including a zero if rank is at most one) is
\[
                     \sigma_1(T)\sigma_2(T)
                         =ab\,d(x,x')d(u,u').
 \tag{7}
\]
If one pair is proportional then both sides are zero, so (7) is always valid. If \(T\) is within Frobenius distance \(\Delta\) of a matrix of rank at most one, then \(\sigma_2(T)\le\Delta\) by the elementary best rank-one SVD estimate (Eckart–Young–Mirsky). Also \(\sigma_1(T)\le\|T\|_F\le a+b\) by the triangle inequality. Combining with (7) gives
\[
      d(x,x')d(u,u')\le \frac{a+b}{ab}\Delta .
 \tag{8}
\]
Complex conjugation conventions in identifying a tensor with a matrix do not affect these singular values or distances.

## 4. Entry error controls edge sums

Suppose \(D,E\) are Hermitian PSD correlation matrices with ranks bounded \(K,k\) and
\[
                       \|M-D\odot E\|_{\max}\le\varepsilon .
 \tag{9}
\]
Take the unit Gram factors and tensors (4). For the first \(R\) indices the target block is exactly \(I_R\). Thus the initial tensors are unit and all distinct initial pair inner products have absolute value at most \(\varepsilon\). In particular every family of such vectors satisfies (6) with \(\eta=\varepsilon\).

Let \(e\) now denote the extra row corresponding to an edge \(\{u,v\}\) of \(\widetilde G\), \(u<v\). From the target Gram matrix, \(M_{e,u}=\alpha\), \(M_{e,v}=\beta\), and \(M_{u,v}=0\). These entries, the unit norms, and \(\alpha^2+\beta^2=1\) imply
\[
 \begin{split}
 \|z_e-(\alpha z_u+\beta z_v)\|^2
 &=2+2\alpha\beta\operatorname{Re}\langle z_u,z_v\rangle
          -2\alpha\operatorname{Re}\langle z_e,z_u\rangle
          -2\beta\operatorname{Re}\langle z_e,z_v\rangle\\
 &\le 2(\alpha\beta+\alpha+\beta)\varepsilon
 <4\varepsilon.
 \end{split}
 \tag{10}
\]
Here \(2(\alpha\beta+\alpha+\beta)=94/25=3.76\). Applying (8) with \((a,b)=(\alpha,\beta)\), \(\Delta=2\sqrt\varepsilon\), and the pure tensor \(z_e\) as the rank-one approximant, gives
\[
                 d(x_u,x_v)d(u_u,u_v)\le6\sqrt\varepsilon
                      =:b_0 . 
 \tag{11}
\]
Indeed \((\alpha+\beta)(2)/(\alpha\beta)=35/6<6\). This bound holds for every edge of the augmented graph.

## 5. Quantitative buffer forcing and stable quotient projection

First let \(K\ge3\), so that the buffer set is nonempty. Each buffer group consists of \(k\) initial tensors and all its pairs satisfy (11). We claim their first-factor lines all have pairwise distance at most \(12b_0=72\sqrt\varepsilon\). Otherwise choose a pair \(i,j\) in this group with
\[
              t=d(x_i,x_j)>12b_0.
\]
By (11), \(d(u_i,u_j)\le b_0/t\). For any other index \(h\) in the group, the triangle inequality forces at least one of \(d(x_h,x_i)\), \(d(x_h,x_j)\) to be at least \(t/2\). Applying (11) to that edge, and then the triangle inequality in the second factors if needed, gives
\[
                              d(u_h,u_i)\le3b_0/t<1/4 .
\]
The same bound is immediate for \(i,j\). Therefore all \(k\) tensor vectors in the group have squared projection at least \(15/16\) onto the \(K\)-dimensional slice \(\mathbb C^K\otimes\operatorname{span}(u_i)\). By (6),
\[
                       (15/16)k\le K(1+(k-1)\varepsilon).
 \tag{12}
\]
But \(k\ge2K\), so the left side is at least \(15K/8\), whereas \((k-1)\varepsilon<1/2\) by (1), making the right side strictly less than \(3K/2\). Contradiction. This proves the claim about first-factor distances.

For each buffer group \(b\) choose one of its own unit first factors \(a_b\). Form a matrix \(U\) whose columns are **all** initial buffer tensors, with total column number \(B=(K-2)k\). For each column \(z_i\) in group \(b\), project it onto \(L_b\otimes\mathbb C^k\), where \(L_b=\operatorname{span}(a_b)\) using the orthogonal projection \(P_{a_b}\otimes I\). Let these projected columns form a matrix \(T\), in the same order. Since all buffer group first lines are within \(72\sqrt\varepsilon\) of the representative, each column changes by norm at most that quantity. Thus
\[
     \|T-U\|_{\rm op}\le \|T-U\|_F
                  \le72\sqrt{B\varepsilon}\le72\sqrt{R\varepsilon}.
 \tag{13}
\]
Meanwhile \(U^*U\) is unit diagonal with off-diagonal modulus at most \(\varepsilon\); its smallest eigenvalue is at least \(1-(B-1)\varepsilon\). Since \(R=K(N-1)<KN\), we have
\[
              R\varepsilon<2^{-40}/N^2 .
 \tag{14}
\]
It follows from (13), (14) and the triangle inequality for minimum singular value that \(T\) has
\[
                             \sigma_{\min}(T)\ge1/2.
 \tag{15}
\]
For explicit verification, \(\sigma_{\min}(U)\ge\sqrt{1-R\varepsilon}>\sqrt{3/4}>3/4\) and \(\|T-U\|_{\rm op}<72/2^{20}<1/4\). This proves (15). These estimates apply to a rectangular matrix with full column rank; the min singular value here is the smallest of its \(B\) singular values.

Each buffer group's columns in \(T\) lie in a \(k\)-dimensional slice \(L_b\otimes\mathbb C^k\) and there are \(k\) independent columns by (15), so they span the entire slice. All projected columns are jointly independent, so these full slices are in direct sum. As in the exact proof, the lines \(L_b\) must be independent: a nonzero relation among their chosen representatives, tensoring with one fixed nonzero second vector, would give a nontrivial relation among the full slices. Put
\[
                  W=\operatorname{span}(a_b:b\text{ buffer group}).
\]
Then \(\dim W=K-2\) and the column range of \(T\) is precisely \(W\otimes\mathbb C^k\).

Let \(P\) be the orthogonal projection onto this range. For every original vertex \(i\), its initial tensor differs as an index from every buffer column and thus \(\|U^* z_i\|\le\sqrt B\,\varepsilon\). By (13),
\[
 \|T^* z_i\|\le\sqrt B\,\varepsilon+72\sqrt{B\varepsilon}
                    \le73\sqrt{R\varepsilon}.
\]
By (15), \(\|P z_i\|\le 2\|T^*z_i\|\). Indeed the nonzero singular values of \(T^*\) on its column range are at least \(1/2\), and \(T^*\) vanishes on its orthogonal complement. Consequently
\[
             \|P z_i\|^2\le 146^2 R\varepsilon
                      \le \lambda,\qquad
               \lambda:=2^{15}R\varepsilon .
 \tag{16}
\]
If \(K=2\), use \(W=\{0\}\), \(P=0\) instead; (16) still holds. In all cases \(0\le\lambda<2^{-25}/N^2<1/2\).

Now the complementary projection is
\[
               Q=I-P=P_{W^\perp}\otimes I ,
\]
where \(W^\perp\) has exactly dimension two. For each original vertex define
\[
             t_i=\|Qz_i\|\in[\sqrt{1-\lambda},1],\qquad
             \widetilde z_i=Qz_i/t_i .
 \tag{17}
\]
These are well-defined unit pure tensors in \(W^\perp\otimes\mathbb C^k\); write them as \(\widetilde x_i\otimes\widetilde u_i\) with unit constituent vectors (the second factor can be the original unit \(u_i\)). For original distinct vertices,
\[
 \bigl|\langle\widetilde z_i,\widetilde z_j\rangle\bigr|
  =\frac{|\langle z_i,z_j\rangle-\langle Pz_i,Pz_j\rangle|}{t_i t_j}
  \le\frac{\varepsilon+\lambda}{1-\lambda}
  \le4\lambda=:\theta .
 \tag{18}
\]
Here (16), Cauchy–Schwarz, \(\lambda\ge\varepsilon\), and \(\lambda<1/2\) were used. By (14) our explicit choice gives
\[
                            \theta<2^{-23}/N^2 .
 \tag{19}
\]
In particular these \(N\) new tensors are nearly orthonormal in a space with first factor of dimension two, as needed for the approximate matching-cut argument.

For each original graph edge \(\{u,v\}\), apply \(Q\) to (10). The projected edge tensor \(Qz_e\) is pure or zero, because \(Q\) acts by linear projection only on the first factor, and
\[
     \|Qz_e-(\alpha t_u\widetilde z_u+\beta t_v\widetilde z_v)\|
                    \le2\sqrt\varepsilon .
\]
The weights \(a=\alpha t_u,b=\beta t_v\) are at least \(\alpha/2,\beta/2\) by (17), and their sum at most \(\alpha+\beta\). Thus (8) applied to these weighted normalized projected tensors gives
\[
              d(\widetilde x_u,\widetilde x_v)
                d(\widetilde u_u,\widetilde u_v)
                             \le24\sqrt\varepsilon .
 \tag{20}
\]
The numerical coefficient is valid because replacing \(\alpha\beta\) by its lower bound \(\alpha\beta/4\) in (11)'s constant gives \(4\cdot35/6<24\). No normalization of the projected edge approximant is needed; rank at most one suffices.

## 6. Extracting an actual matching cut from the approximate quotient

Let
\[
                            \delta=\frac{1}{4N^{3/2}}.
\]
Construct an auxiliary undirected graph on the original \(N\) vertices, including a link between every pair whose first-factor projective distance after projection satisfies
\[
                       d(\widetilde x_i,\widetilde x_j)\le\delta .
 \tag{21}
\]
These auxiliary links are based on factor geometry, not necessarily edges of the input graph. We use their connected components.

There must be at least two components. Indeed, if all original vertices belong to one connected component then from any reference vertex \(i_0\), each first-factor line is at distance at most \((N-1)\delta\le N\delta\) from \(\widetilde x_{i_0}\) by an auxiliary path of length at most \(N-1\) and the projective triangle inequality. Hence each tensor's squared projection onto the \(k\)-dimensional slice \(\operatorname{span}(\widetilde x_{i_0})\otimes\mathbb C^k\) is at least \(1-N^2\delta^2\). Summing and applying (6) with \(h=N,\eta=\theta,s=k=N-1\) using (18) yields
\[
       N-1/16=N(1-N^2\delta^2)
             \ \le\ k(1+(N-1)\theta)
             \ \le\ N-1+2^{-23},
 \tag{22}
\]
where (19) gives the last bound. This is impossible, proving the claim.

For any original graph edge crossing between distinct auxiliary components, its first-factor projective distance exceeds \(\delta\), otherwise (21) would connect them. Thus (20) implies that its endpoints have second-factor distance at most
\[
                \eta_1:=24\sqrt\varepsilon/\delta
                       =96 N^{3/2}\sqrt\varepsilon
                       =96/(2^{20}\sqrt K)<1/4 .
 \tag{23}
\]
Suppose an original vertex \(i\) had two distinct original graph neighbors \(j,\ell\) outside its auxiliary component. By (23), both their projected second lines are within \(1/4\) of \(\widetilde u_i\). The three normalized projected tensors therefore have squared projection onto the **two-dimensional** slice \(W^\perp\otimes\operatorname{span}(\widetilde u_i)\) summing to at least
\[
                       1+2(15/16)=23/8 .
\]
But (6), now applied to these three vectors with \(h=3,s=2,\eta=\theta\), bounds that same sum by \(2(1+2\theta)\), which is less than \(23/8\) by (19). Contradiction. Thus every original vertex has at most one neighbor crossing between distinct auxiliary components.

Choose any one of the at least two nonempty components as one part of a partition, and all remaining vertices as the other. Every crossing graph edge is one of the intercomponent edges just bounded, so these crossing edges form a matching. This is an actual matching cut of the input graph. It follows that if \(G\) has no matching cut, no PSD correlation factors can satisfy approximation bound (9). We have proved the stronger max error \(>\varepsilon\) for normalized factors.

The component argument only serves as a mathematical soundness proof. It need not be possible to extract the components efficiently from an implicit approximate factorization, and no near-solution algorithm or roundoff claim is required for this reduction.

## 7. Removing the unit-diagonal constraint on factors

Now consider arbitrary Hermitian PSD factors \(D,E\) of ranks at most \(K,k\), with no diagonal restrictions. Suppose \(\|M-D\odot E\|_{\max}\le\varepsilon/4\), write \(F=D\odot E\), and put \(\zeta=\varepsilon/4<1/2\). From \(M_{ii}=1\) and PSD's nonnegative diagonal entries we have
\[
               F_{ii}=D_{ii}E_{ii}\in[1-\zeta,1+\zeta].
\]
In particular all individual diagonal entries \(D_{ii},E_{ii}\) are strictly positive. Normalize \(D\) and \(E\) separately by positive diagonal congruences:
\[
            \widehat D_{ij}=\frac{D_{ij}}{\sqrt{D_{ii}D_{jj}}},
         \qquad
            \widehat E_{ij}=\frac{E_{ij}}{\sqrt{E_{ii}E_{jj}}}.
\]
These preserve PSD and rank and have unit diagonals. Their product entries are
\[
               (\widehat D\odot\widehat E)_{ij}
                  =\frac{F_{ij}}{\sqrt{F_{ii}F_{jj}}}.
\]
The denominator \(t_{ij}=\sqrt{F_{ii}F_{jj}}\) belongs to \([1-\zeta,1+\zeta]\). Because the target entries satisfy \(|M_{ij}|\le1\),
\[
 \left|\frac{F_{ij}}{t_{ij}}-M_{ij}\right|
  \le\frac{|F_{ij}-M_{ij}|}{t_{ij}}
        +|M_{ij}|\,\left|\frac{1}{t_{ij}}-1\right|
  \le\frac{2\zeta}{1-\zeta}<4\zeta=\varepsilon.
 \tag{24}
\]
Thus these normalized PSD factors meet bound (9). The conclusion of Section 6 forces a matching cut. This contradiction on no graphs proves (2). The argument works for real symmetric PSD factors and complex Hermitian PSD factors; PSD is essential for the unit Gram vector reasoning and the positive diagonal normalization. It does not cover arbitrary complex, signed, nonsymmetric or indefinite ordinary-rank factors.

## 8. Complexity and literature scope

The number in (1) has polynomial bit encoding and inverse-polynomial size in the input graph parameter for fixed \(K\). The transformation is polynomial time. Exact yes and no gap in (2) yield the stated NP-hard gap decision, even for PSD factors without individually normalized diagonals. In particular a deterministic polynomial-time procedure distinguishing objective zero from objectives above that gap in this PSD model would solve Matching Cut and hence imply P=NP. For objectives with squared Frobenius loss, use the square of the max-entry gap; for relative Frobenius loss note that \(\|M\|_F\) is bounded by the number of matrix rows because its entries have modulus at most one, and that dimension is polynomial. We do not assert a constant-gap approximation hardness or an \(\exists\mathbb R\)-complete approximate decision. The normalized exact and robust constructions are finite mathematical reductions, not empirical or numerical algorithm benchmarks.

[1] Martino Ciaperoni, Aristides Gionis, Heikki Mannila, *The Hadamard decomposition problem*, Data Mining and Knowledge Discovery 38 (2024), 2306–2347, [DOI 10.1007/s10618-024-01033-y](https://doi.org/10.1007/s10618-024-01033-y), [primary Aalto reprint](https://acris.aalto.fi/ws/portalfiles/portal/154627464/The_Hadamard_decomposition_problem.pdf). Problem 1 minimizes approximation error for **unrestricted ordinary-rank factors**; the present gap result is for the PSD factor constraint only, a different stated restriction. Their §4.3 gives exact-feasibility membership in ETR. The rank-product upper bound, row-wise tensor-feature identity in Appendix A.2 Eqs. (9)–(10), Fig. 13, and full rank span and identity saturation examples in Appendix A/Fig. 1 are prior.

[2] Nicolas Gillis, Subhayan Saha, Stefano Sicilia, Arnaud Vandaele, *Manifold-based Algorithms for the Hadamard Decomposition*, [arXiv:2605.28980v1](https://arxiv.org/abs/2605.28980), 27 May 2026. Lemmas 2.3–2.4 use the tensor-feature formulation for approximate matrix algorithms, and subsequent sections investigate efficient numerical algorithms. We do not claim first pure-tensor reformulation, first heuristic algorithm, or any contradiction of these numerical methods.

[3] Marcus Schaefer, Jean Cardinal, Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), A-Open9 printed p84, exact-rank Hadamard decision. Not the same problem as the PSD-constrained approximation gap proved here.

[4] Václav Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8(1) (1984), 51–53, [DOI 10.1002/jgt.3190080106](https://doi.org/10.1002/jgt.3190080106). Matching Cut NP-completeness and max-degree-four prior.

[5] The preceding exact rank-two hardness manuscript from this program, reviewed v2 SHA-256 9927f6c6372d96c8cc0e1b11e34d5a2e12887fed93aaa52f11e5de9dc7a04a7e; the separate all-fixed-first-rank exact buffer-clique and normalized correlation construction (candidate source SHA-256 00ea99a104c688814ace3f311bb21c270daa37855eb7316c16778e1fa1a6f5a0). These are the specific antecedents for the graph encoding. Linear-algebraic gap amplification here is entirely within their normalized CP Gram targets, not a new graph problem. The best-rank-one SVD approximation theorem and finite-dimensional spectral/projection estimates used are classical.

Priority gate 25 December 2026: direct WRS catalog 12,447 works / 12,637 versions, targeted "Hadamard decomposition approximate hardness correlation matrix", "Hadamard decomposition inverse polynomial gap", and "Hadamard product PSD correlation approximate rank hardness" each returned zero. Initial exact source and variable-second-rank hardness screens are described in the predecessors. Conventional indexed searches for Hadamard approximation hardness with low rank PSD correlation factors, inverse-polynomial gap, and matching-cut encoding found the original source and numerical followups, not this normalized PSD gap theorem. Priority remains provisional. No external human review or formal verification is asserted. The complete robust proof received two independently reconstructed internal mathematical PASS audits; priority remains provisional.
