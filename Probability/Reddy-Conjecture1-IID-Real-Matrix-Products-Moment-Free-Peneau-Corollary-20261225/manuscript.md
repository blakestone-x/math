# All-real spectra of iid real matrix products: the nonatomic no-moment case of Reddy's conjecture as a corollary of Péneau's theorem

**Candidate note, 25 December 2026.** Independent mathematical and priority review required. This is an explicit application of a recent deep moment-free random-matrix theorem, not a claim to have independently proved that theorem. The original atom case is credited.

## Result and exact source

Tulasi Ram Reddy, *Probability that product of real random matrices have all eigenvalues real tend to 1*, arXiv:1606.07581v1 (2016), Conjecture 1 on PDF page 1, asks whether the product \(P_n=A_1\cdots A_n\) of iid \(d\times d\) real matrices with all entries iid from an arbitrary probability law \(\mu\) on \(\mathbb R\) has all-real spectrum with probability tending to one, for fixed dimension \(d\). No moment or density condition is imposed. The source proves the atom case (Theorem 0.1, Corollary 0.2 of arXiv v1; Theorem 2.1 in the published 2017 Statistics & Probability Letters 124:30–32, DOI 10.1016/j.spl.2016.12.021) using rank collapse. Gaussian real-spectrum limits were previously proved by Forrester and related results; Reddy credits Lakshminarayan's conjectural observations and Hameed–Jain–Lakshminarayan's non-Gaussian simulations.

**Theorem.** For every probability law \(\mu\) on \(\mathbb R\) and every fixed \(d\), there exist \(c,C>0\) depending on the law and dimension such that
\[
 \mathbb P(P_n\ \text{has a nonreal eigenvalue})\le Ce^{-cn}
 \quad(n\ge1).
\]
In particular Conjecture 1 holds, with eventual all-real spectrum almost surely. If \(\mu\) is nonatomic, more strongly there exist \(c,C,\alpha>0\) such that, after ordering the eigenvalue moduli \(\rho_1(P_n)\ge\dots\ge\rho_d(P_n)>0\),
\[
 \mathbb P(\exists j<d:\rho_j(P_n)\le e^{\alpha n}\rho_{j+1}(P_n))
 \le Ce^{-cn}.
\]
Thus in this case the spectrum is real, nonzero and algebraically simple with exponentially high probability and eventually almost surely. No finiteness condition on moments of \(\mu\), even logarithmic moments, is used. The case \(d=1\) is immediate and the gap assertion vacuous.

The substantial prior ingredient is Axel Péneau, *Limit theorems for a strongly irreducible product of independent random matrices under optimal moment assumptions*, arXiv:2408.11474v1, Theorem 1.6, inequality (12), PDF p.3; its input conditions are Definitions 1.1, 1.2 on PDF pp.1–2. The theorem gives exponential lower deviations both for the leading singular-value log gap and for **prox**, the log ratio of the moduli of the two largest eigenvalues (definition (1), not singular values), for proximal strongly irreducible laws without a moment assumption. We verify all these conditions directly for each exterior power of the iid-entry matrix law; no Goldsheid–Margulis theorem is needed for this verification.

Related earlier work by Nanda Kishore Reddy (different author), *Lyapunov exponents and eigenvalues of products of random matrices*, arXiv:1606.07704v1, relates eigenvalue and singular-value growth under support and moment conditions and discusses iid real entries with bounded density and open support; those results cover important regular cases. The present note is explicitly a corollary of the more recent moment-free Péneau theorem and a short elementary verification, in particular covering arbitrary nonatomic singular laws and laws without finite moments.

## Proof

If \(\mu\) has an atom at \(a\) of probability \(p>0\), any given factor is identically the scalar \(a\) in all its entries with probability \(p^{d^2}\). Such a factor has rank at most one, including rank zero when \(a=0\). Thus when at least one occurs, the entire product has rank at most one, so its eigenvalues consist of zeros and at most a single real eigenvalue (characteristic polynomial \(z^{d-1}(z-\operatorname{tr}P_n)\)). The failure bound is \((1-p^{d^2})^n\); if \(p=1\), failure is identically zero. This is the source paper's rank argument, with rank-zero case handled explicitly. We henceforth treat nonatomic \(\mu\) and \(d\ge2\).

### 1. Nonzero polynomials do not vanish

If \(Y_1,\ldots,Y_m\) are independent nonatomic real random variables and \(p\in\mathbb R[y_1,\dots,y_m]\) is a nonzero polynomial, then \(p(Y_1,\ldots,Y_m)\ne0\) almost surely. Proof by induction on \(m\): express \(p\) as a polynomial in its last variable; one coefficient polynomial in the earlier variables is nonzero, and by induction its evaluation is nonzero a.s. Conditional on the earlier variables, the remaining nonzero univariate polynomial has finitely many roots, each of probability zero under the independent nonatomic last variable. The constant case and the base case are immediate.

In particular a matrix \(A\) with independent entries of law \(\mu\) is invertible a.s., because determinant is a nonzero polynomial. Every finite product is invertible a.s. This also shows that the argument below applies to independent different nonatomic entry laws insofar as a separate proximal-support condition can be verified; the iid hypothesis is retained here for that condition.

### 2. Strong irreducibility of every exterior-power law

Fix \(1\le j<d\). Write \(E_j=\bigwedge^j\mathbb R^d\), and let \(\nu_j\) be the law of \(\bigwedge^j A\) on its real endomorphism space. For nonzero \(v\in E_j\) and nonzero \(f\in E_j^*\), the function
\[
 Q_{f,v}(M)=f\big((\bigwedge^j M)v\big)
\]
is a nonzero polynomial in the \(d^2\) entries of \(M\). Polynomiality follows from the minor formula for exterior-power entries. To see that it is nonzero, the collection \(\{(\bigwedge^j M)v:M\in GL_d(\mathbb R)\}\) spans \(E_j\). Here is an elementary proof. Choose a positive diagonal matrix \(D=\operatorname{diag}(2^{2^1},\dots,2^{2^d})\); the eigenvalues of \(\bigwedge^j D\) on the standard wedge basis are all distinct, since sums of distinct powers of two are unique. Applying polynomial spectral interpolation in \(\bigwedge^jD\) to the given vector \(v\) extracts each of its nonzero wedge coordinates. These interpolates are linear combinations of \((\bigwedge^j D^\ell)v\) with nonnegative integer \(\ell\), each in the orbit span. At least one extracted coordinate is nonzero. The orbit span is invariant under the group action (multiplication on the left), so permutation matrices send that standard wedge to every other standard wedge, up to sign. The span is all of \(E_j\). Thus some orbit vector has \(f\ne0\), proving the polynomial assertion.

By Section 1, \(Q_{f,v}(A)\ne0\) almost surely for each such fixed pair. For any finite list \(f_1,\ldots,f_k\ne0\) and fixed \(v\ne0\), the product of these coefficients is nonzero a.s.; likewise for a fixed \(f\) and a finite list \(v_1,\ldots,v_k\ne0\). Both are exactly the two finite-family conditions in Péneau Definition 1.2, satisfied already at convolution time one with probability one. No need to infer strong irreducibility from an unsupported normalization or from a merely topological closure statement.

### 3. A proximal support element in every exterior power

Let \(S\) be the topological support of the nonatomic probability law \(\mu\). It is infinite, and contains infinitely many values of at least one strict sign (otherwise it would be finite). Hence either there are \(d+1\) distinct positive support values, or \(d+1\) distinct negative support values. In the positive case choose \(a>0\) to be the smallest of these and \(b_1,\ldots,b_d>a\) the rest; in the negative case choose \(a<0\) to be their largest and \(b_1,\ldots,b_d<a\) the rest. Let \(J\) be the matrix of all ones and
\[
 M_0=\operatorname{diag}(b_1-a,\ldots,b_d-a)+aJ.
\]
Its diagonal entries are \(b_i\), its off-diagonal entries \(a\), so it belongs to the support of the iid-entry matrix law (every open neighborhood contains a product of entry neighborhoods, each of positive probability). It is positive definite in the first case, negative definite in the second, since the diagonal term is strictly definite with that sign and \(aJ\) is semidefinite with the same sign.

The symmetric matrix \(M_0\) has simple eigenvalues. Put \(s_i=b_i-a\), pairwise distinct. In the eigenvector equation \((s_i-\lambda)u_i+a\sum_k u_k=0\), an eigenvalue \(\lambda=s_i\) would force \(\sum_k u_k=0\) (as \(a\ne0\)), all other coordinates zero by distinctness, and then also \(u_i=0\), impossible. Otherwise every coordinate is determined by the single scalar \(\sum_k u_k\), making the eigenspace one-dimensional. Real symmetric diagonalizability makes algebraic multiplicity equal to eigenspace dimension. Definite sign then gives distinct moduli. For an arbitrary real matrix, the complex eigenvalues of its \(j\)-th exterior power are all products of \(j\) distinct-index eigenvalues, with algebraic multiplicity (triangularize over \(\mathbb C\), then the exterior matrix is triangular with these diagonals). Therefore the largest eigenvalue modulus of \(\bigwedge^j M_0\) is strictly greater than the second and its maximal eigenvalue is simple.

This strict leading modulus separation is an open condition on real invertible matrices by continuity of the unordered eigenvalue multiset, and the exterior map is continuous. Consequently \(\nu_j(\{g:\operatorname{prox}(g)>0\})>0\) at time one. Also \(\nu_j^{*n}(\{0\})=0\) for every \(n\), since all factors are invertible a.s. These are precisely both conditions of Péneau Definition 1.1 (proximal law).

### 4. Apply moment-free proximality to all exterior powers

Sections 2 and 3 verify the hypotheses of Péneau Theorem 1.6 for \(\nu_j\), no extra moment assumption. Its positive escape rate \(\sigma(\nu_j)>0\) and inequality (12) imply, on choosing any \(0<\alpha_j<\sigma(\nu_j)\), constants \(c_j,C_j>0\) with
\[
 \mathbb P\left(\operatorname{prox}(\bigwedge^j P_n)\le\alpha_j n\right)
 \le C_j e^{-c_j n}.
\]
(The theorem actually bounds the union with a singular-value bad event; discarding that event gives this inequality.) Exterior powers commute with products, so the exterior walk here is exactly the iid-product walk of law \(\nu_j\).

With eigenvalue moduli of invertible \(P_n\) ordered decreasingly, the largest and second-largest product moduli in \(\bigwedge^j P_n\) are respectively \(\prod_{i=1}^j\rho_i(P_n)\) and \((\prod_{i=1}^{j-1}\rho_i(P_n))\rho_{j+1}(P_n)\), counting multiplicity. This holds even with ties, by choosing a largest product and observing every different size-\(j\) index list replaces at least one among its top \(j\) indices; the maximum among alternatives replaces the \(j\)-th by the \((j+1)\)-st. Thus
\[
 \operatorname{prox}(\bigwedge^j P_n)=\log\frac{\rho_j(P_n)}{\rho_{j+1}(P_n)}.
\]
Take \(\alpha=\min_j\alpha_j>0\), \(c=\min_j c_j>0\), \(C=\sum_jC_j\), and a union bound over the finitely many \(j<d\). This proves the exponential all-gap assertion. On its complement all moduli are distinct, so each eigenvalue is algebraically simple and none can be nonreal: nonreal eigenvalues of real matrices occur with their complex conjugate, sharing modulus. The all-real failure probability is thus exponentially small. Summability and the first Borel–Cantelli lemma give eventual reality and, in the nonatomic case, eventual distinct moduli/real simple spectrum, with no independence required between the products. Together with the atom argument this proves the original conjecture. \(\square\)

## Scope and attribution

The note does not establish Péneau's quantitative theorem anew. It contributes the simple polynomial and definite-matrix observations to verify its exact hypotheses for the iid-entry law without moments, and the elementary exterior-eigenvalue consequence. The original atom case, Gaussian cases, and earlier moment-based work are credited. The broader no-moment result is an explicit short corollary of 2024/2025 literature, not to be promoted as an independently invented random-product mechanism. Priority of this explicit corollary is provisional. Indexed primary-source searches identified the original conjecture, the distinct related Nanda Kishore Reddy preprint, and Péneau's applicable theorem, not a separate full arbitrary-\(\mu\) application in the checked results; direct WRS screening on 25 December 2026 (12,447 works) returned zero for exact source 1606.07581, title/summary 'Reddy real eigenvalues random matrix products no moment', and fulltext 'Reddy Peneau eigenvalues all real'; the broader title/summary query 'product real random matrices all eigenvalues real' returned four unrelated records (binomial moments, random polynomial exceptional shift, permanental Gram, Gaussian chaos). No exact match was identified in that registry. No numerical rate uniform in \(\mu\) or growing dimension is asserted, and no formal/external verification is claimed.
