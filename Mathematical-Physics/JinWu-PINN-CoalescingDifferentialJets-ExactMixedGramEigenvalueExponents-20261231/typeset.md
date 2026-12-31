# Exact leading spectra of neural differential-collocation Gram matrices on coalescing point paths

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We determine the asymptotic powers and leading constants of all eigenvalues of both population initialization Gram matrices for two-layer neural networks with differential-collocation constraints on finitely many polynomial moving point paths. The points may approach several distinct centers at different rates, the collocation rows may mix derivative orders and carry polynomially varying coefficients, and no generic position assumption is needed. The powers are differences of the minimum vanishing orders of minors of a finite explicitly constructed confluent Taylor matrix; the constants are given by the leading exterior-power maps with a fixed Gram metric of the limiting jets. The exact rank theorem for nonpolynomial activations ensures independence of these limiting jet features and prevents cancellations across different jet subsets. This supplies a precise finite-data coalescence regime for the spectral question in Jin and Wu's study of physics-informed neural networks, beyond ordinary point-value flat-limit results. We do not address the growing-sample global spectrum.

## 1. Model and result

Use the single-neuron features and the expected initialization Gram matrices in Jin–Wu's source, arXiv:2508.21571v2 (4 July 2026), https://arxiv.org/pdf/2508.21571v2, Assumption 2.2 and Eqs. (6)–(9), and in the companion finite-jet nullspace theorem. The source's §6 specifically notes that the smallest eigenvalue controls convergence and its precise characterization remains largely missing.

Fix integers \(d,N,\ell\geq1,r\geq0\). Let the \(\ell\) points \(x_i(\epsilon)\in\mathbb{R}^d\), \(i=1,\ldots,\ell\), depend polynomially on the real parameter \(\epsilon\), for \(\epsilon\downarrow0\). Choose a degree bound \(q\geq1\) on these paths. We assume they are distinct for all sufficiently small \(\epsilon>0\); identical polynomial paths can first be combined. Their limiting points at \(\epsilon=0\) need not be distinct. Let \(z_1,\ldots,z_J\) be the set of distinct limiting points, called cluster centers, and let \(b(i)\) be the index with \(x_i(0)=z_{b(i)}\).

Let \(N\) collocation rows be
\[
   L_j^\epsilon f=\sum_{i=1}^{\ell}\sum_{|\beta|\leq r}
          c_{ji\beta}(\epsilon)\,\partial^\beta f(x_i(\epsilon)),
   \quad j=1,\ldots,N ,
 \tag{1}
\]
where all coefficients \(c_{ji\beta}(\epsilon)\) are real polynomials of degree at most \(s\geq0\). Constant coefficients are allowed. The finite coefficient matrix indexed by \(j\) and \((i,\beta)\) is assumed to have full row rank \(N\) for sufficiently small positive \(\epsilon\), equivalently full row rank over the real rational function field in \(\epsilon\). This is exactly independence of the finite jet functionals at the distinct actual sites. Rows at a common point can use any different derivative conditions, or mix points. The case of input value constraints is \(r=s=0\).

Let \((V,B)\) have all finite absolute moments and a density positive almost everywhere on \(\mathbb{R}^{d+1}\); the standard Gaussian source initialization is included. Let \(A\) be the independent initialized output parameter with \(0<E A^2=\kappa<\infty\). Fix the following deterministic finite integer bounds:
\[
 D=r+2(r+1)(\ell-1),\qquad
 T=N(s+qD),\qquad K=r+T .
 \tag{2}
\]
Take a nonpolynomial real activation \(\sigma\in C^{K+2}(\mathbb{R})\) with all derivatives through order \(K+2\) at most polynomially growing; finite constants and powers can vary with derivative order. These stronger hypotheses, beyond the qualitative positivity theorem, guarantee the finite Taylor remainders in Hilbert norm. The activation need not be analytic.

The output feature curve and hidden feature curve are respectively the following maps of the input variable \(x\):
\[
 f_a(x)(v,b)=\sigma(v\cdot x+b)\in\mathcal{H}_a,
 \qquad
 f_w(x)(v,b)=\sqrt\kappa\,(x,1)\sigma'(v\cdot x+b)\in\mathcal{H}_w,
 \tag{3}
\]
where \(\mathcal{H}_a=L^2((V,B);\mathbb{R})\) and \(\mathcal{H}_w=L^2((V,B);\mathbb{R}^{d+1})\). These are the expected output-weight and hidden-weight Jacobian features. For \(u=a,w\), let
\[
 T_u(\epsilon)e_j= L_j^\epsilon f_u,\qquad
 G_u(\epsilon)=T_u(\epsilon)^*T_u(\epsilon),
 \tag{4}
\]
where \(e_j\) is the \(j\)-th standard coordinate of \(\mathbb{R}^N\). Thus \(G_u\) is exactly the appropriate expected Gram of the finite collocation rows, with the usual network width normalization already canceled by expectation as in the source.

Construct the explicit \(N\times M\) matrix \(C(\epsilon)\) with columns indexed by \((c,\alpha)\), \(1\leq c\leq J,\ |\alpha|\leq K\), where \(M=J\binom{d+K}{K}\):
\[
 C_{j,(c,\alpha)}(\epsilon)=
  \sum_{i:b(i)=c}\ \sum_{\substack{|\beta|\leq r\\\beta\leq\alpha}}
           c_{ji\beta}(\epsilon)
       \frac{(x_i(\epsilon)-z_c)^{\alpha-\beta}}{(\alpha-\beta)!}.
 \tag{5}
\]
All entries are polynomials in \(\epsilon\), and \(\beta\leq\alpha\) is coordinatewise. Fix once and for all a column order. For a polynomial \(P(\epsilon)\ne0\) write \(\operatorname{ord}_0 P\) for the least exponent with nonzero coefficient, and \(\operatorname{ord}_0 0=+\infty\). Put
\[
 \nu_0=0,\qquad
 \nu_k=\min_{\substack{I\subseteq[N],\,S\subseteq[M]\\|I|=|S|=k}}
             \operatorname{ord}_0\det C_{I,S}(\epsilon),
 \quad 1\leq k\leq N.
 \tag{6}
\]
The minima are over finite lists of exactly computable polynomial minors. They are finite and at most \(T\), as proved below.

Define fixed Hilbert jet vectors
\[
 h^{(u)}_{c,\alpha}=\partial^\alpha f_u(z_c),\qquad u=a,w .
 \tag{7}
\]
For a sorted subset \(S=\{s_1,\ldots,s_k\}\) of column indices write \(h^{(u)}_S=h^{(u)}_{s_1}\wedge\cdots\wedge h^{(u)}_{s_k}\) in the \(k\)-th Hilbert exterior power \(\bigwedge^k\mathcal{H}_u\), using the usual Gram determinant inner product. For \(I=\{i_1<\cdots<i_k\}\) write \(e_I=e_{i_1}\wedge\cdots\wedge e_{i_k}\). Define a finite-dimensional domain linear map \(U^{(u)}_k\) by
\[
 U^{(u)}_k e_I
   =\sum_{S:|S|=k}
       [\epsilon^{\nu_k}]\det C_{I,S}(\epsilon)\,h^{(u)}_S .
 \tag{8}
\]
Here \([\epsilon^p]\) denotes coefficient extraction. Its operator norm \(c^{(u)}_k=\|U^{(u)}_k\|_{\rm op}\) is a finite positive constant, with \(c^{(u)}_0=1\). This norm is numerically determined from the finite Gram matrix of the jets (7), because \(\langle h_S,h_{S'}\rangle\) is the determinant of their cross-Gram block. It is not generally the absolute value of one leading minor.

**Theorem.** Write the eigenvalues of either positive Gram in decreasing order as \(\lambda^{(u)}_1(\epsilon)\geq\cdots\geq\lambda^{(u)}_N(\epsilon)\). Then for every \(1\leq k\leq N\) they satisfy the exact leading asymptotic
\[
 \boxed{\quad
 \lambda^{(u)}_k(\epsilon)=
     \left(\frac{c^{(u)}_k}{c^{(u)}_{k-1}}\right)^2
      \epsilon^{\,2(\nu_k-\nu_{k-1})}(1+o(1)).
 \quad}
 \tag{9}
\]
In particular the powers are identical for both Grams, independent of the nonpolynomial activation and of the initialization law subject to the stated conditions; their finite positive leading constants generally differ. The integers \(\nu_k-\nu_{k-1}\) are nonnegative and nondecreasing. No generic node position or generic jet-order assumption is made, and the degree bound (2) makes this a finite formula involving only finitely many derivatives of the activation.

This theorem also applies to the full expected Jacobian Gram \(G_a+G_w\) by taking the direct-sum feature curve \(f_a\oplus f_w\), so again the powers are unchanged.

## 2. Well-defined Hilbert Taylor expansion and jet independence

For \(f_a\) in (3), the \(x\)-derivatives through order \(K+1\) are polynomial factors of \(v\) times the corresponding derivatives of \(\sigma(v\cdot x+b)\). For \(f_w\), differentiating the linear vector \((x,1)\) gives the additional elementary terms with one fewer input derivative on \(\sigma'\); derivatives through order \(K+1\) use \(\sigma\) through order \(K+2\). The polynomial growth assumptions and finite moments of \((V,B)\) dominate the squared norms of all these expressions on every compact input set by a fixed integrable function. Difference quotients along line segments in these compact sets and dominated convergence verify that both feature curves are \(C^{K+1}\) as Hilbert-space-valued functions, with these explicit derivatives. In particular all such derivatives have bounded norm on a compact neighborhood of the finitely many cluster centers and nearby polynomial paths.

Apply the ordinary finite-dimensional Taylor theorem, with Hilbert-space integral remainder, to each \(\partial^\beta f_u(x_i(\epsilon))\) at its center \(z_{b(i)}\), through order \(K-|\beta|\). This yields
\[
 \partial^\beta f_u(x_i(\epsilon))
 =
 \sum_{\substack{\alpha\geq\beta\\|\alpha|\leq K}}
       \frac{(x_i(\epsilon)-z_{b(i)})^{\alpha-\beta}}{(\alpha-\beta)!}
         h^{(u)}_{b(i),\alpha}
 +O_{\mathcal{H}_u}\big(\|x_i(\epsilon)-z_{b(i)}\|^{K+1-|\beta|}\big).
 \tag{10}
\]
The same statement follows by restricting to the line segment in input space and expanding its directional derivatives. Because polynomial paths satisfy \(x_i(\epsilon)-z_{b(i)}=O(\epsilon)\), the remainder is \(O_{\mathcal{H}_u}(\epsilon^{K+1-r})\) uniformly in the finite list of sites and jet orders. Multiplication by the bounded polynomial row coefficients and summation prove
\[
 T_u(\epsilon)=\widetilde T_u(\epsilon)+
                 O_{\rm op}(\epsilon^{K+1-r}),\qquad
 \widetilde T_u(\epsilon)e_j
      =\sum_{c,\alpha}C_{j,(c,\alpha)}(\epsilon)h^{(u)}_{c,\alpha}.
 \tag{11}
\]
The operator-norm conclusion follows from columnwise Hilbert norm bounds in the fixed finite domain.

The vectors (7) are linearly independent for each \(u\). Indeed the finite-jet nullspace theorem applied at the distinct centers \(z_c\) to every derivative evaluation through order \(K\) identifies their Gram nullspace with the linear dependencies of those functionals. There are none, by finite Hermite interpolation. That theorem applies to \(u=a\) directly with activation \(\sigma\), and to \(u=w\) since it includes the bias derivative and \(\sigma'\) is nonpolynomial, with all required moments available. To be explicit about the former proof, an annihilating linear combination of these Hilbert jets yields a bias-convolved smooth ridge identity and the slope derivatives at zero extract every polynomial moment of the associated finite jet. Hermite interpolation then forces the coefficients to be zero. The hidden case follows by using its bias component with \(\sigma'\), also nonpolynomial. Thus no separate independence assumption on the limiting activation derivatives is needed.

The same independence holds for the combined \(f_a\oplus f_w\) because independence of either component suffices. Consequently for each \(k\), the vectors \(\{h^{(u)}_S:|S|=k\}\) are linearly independent in the Hilbert exterior power: extend the independent \(h\)'s as a basis of their finite-dimensional span, then distinct sorted basis wedges form a basis of its exterior power. Exterior powers of an isometric subspace embed into the ambient exterior power.

## 3. A finite bound on the minor valuations

For any given sufficiently small \(\epsilon>0\), the distinct actual points \(x_1(\epsilon),\ldots,x_\ell(\epsilon)\) allow arbitrary order-\(r\) jets to be interpolated by a polynomial of degree at most \(D\) in (2). The construction is explicit: at point \(i\) multiply by
\[
 Q_i(x)=\prod_{j\ne i}\|x-x_j(\epsilon)\|^{2(r+1)}
\]
and choose the other factor to be the degree-\(r\) Taylor polynomial at \(x_i(\epsilon)\) of the required local jet polynomial divided by \(Q_i\). The factor \(Q_i\) is nonzero at that point, so this polynomial division in the local Taylor algebra is valid. The product has the prescribed jet there and zero jets through order \(r\) at the other points, and degree at most \(D\). Summing over the points interpolates all required data.

The full row rank assumption in (1) therefore implies that the map \(P\mapsto(L_j^\epsilon P)_{j=1}^N\) from polynomials of degree at most \(D\) is surjective onto \(\mathbb{R}^N\). For such a polynomial \(P\), its exact finite Taylor expansion at each cluster center gives
\[
  L_j^\epsilon P
     =\sum_{c,\,|\alpha|\leq D}
              C_{j,(c,\alpha)}(\epsilon)\,\partial^\alpha P(z_c).
 \tag{12}
\]
Here \(C\) is as in (5); indeed the \(x\)-derivative of a Taylor monomial \((x-z_c)^\alpha/\alpha!\) is \((x-z_c)^{\alpha-\beta}/(\alpha-\beta)!\) for \(\beta\leq\alpha\). Since the operator (12) factors through the columns of \(C\) of degree at most \(D\), those columns already have row rank \(N\) for every sufficiently small \(\epsilon>0\). The choice \(K\geq D\) holds when \(D>0\) because \(T\geq D\), and is immediate when \(D=0\).

Thus some \(N\times N\) minor of these columns is a nonzero polynomial in \(\epsilon\). Each such entry has degree at most \(s+qD\), by (5), so this minor has degree at most \(T=N(s+qD)\). Its order of vanishing is at most \(T\). For every \(1\leq k<N\), expand this same nonzero determinant along any fixed set of \(k\) rows. As a sum of products of \(k\times k\) and complementary minors of polynomial matrices, at least one product has finite vanishing order no larger than the order of the original determinant; otherwise every term would vanish to higher order. Both factors have nonnegative orders. Consequently there exists a \(k\times k\) minor with order no greater than \(T\) as well. This proves \(0\leq\nu_k\leq T\) for all \(k\), using only the finite Taylor columns.

Notice also that any hypothetical additional column indexed by \(|\alpha|>K\) in a higher Taylor truncation would have all entries of order at least \(|\alpha|-r>T\), since the path differences vanish to order at least 1 and the polynomial row coefficients have nonnegative order. A minor using such a column has order strictly greater than \(T\). Thus even a higher-order truncation could not change the valuations in (6). The explicit finite cutoff is not relying on a formal infinite asymptotic series.

## 4. Exterior powers and exact leading constants

For linearly independent Hilbert jet vectors and the polynomial coefficient map \(\widetilde T_u(\epsilon)\) in (11), multilinearity and alternation of the wedge give
\[
 \bigwedge\nolimits^k \widetilde T_u(\epsilon)e_I
     =
 \sum_{S:|S|=k}\det C_{I,S}(\epsilon)\,h^{(u)}_S .
 \tag{13}
\]
The coefficient on \(h^{(u)}_S\) is exactly the determinant of the row/column submatrix, with no extra factorial because the sorted order of the wedge and the coefficient matrix calculation already sum the signed permutations. By (6) every term has vanishing order at least \(\nu_k\). Some submatrix has order exactly \(\nu_k\); for its fixed \(I\), the corresponding nonzero coefficient cannot cancel across the different \(h^{(u)}_S\), which are linearly independent by §2. Thus the map \(U^{(u)}_k\) defined in (8) is nonzero, and the finite sum (13) gives the operator-norm convergence
\[
  \epsilon^{-\nu_k}\bigwedge\nolimits^k\widetilde T_u(\epsilon)
                       \longrightarrow U^{(u)}_k.
 \tag{14}
\]

The true and truncated feature maps in (11) are both bounded in operator norm uniformly for small positive \(\epsilon\): this follows from the finite Taylor formula and its remainder. The map \(\bigwedge^k T\) is the restriction of \(T^{\otimes k}\) to the alternating tensor domain and range under their usual isometric conventions. The telescoping tensor expansion of \(T^{\otimes k}-\widetilde T^{\otimes k}\) then bounds its norm by
\[
 k\max(\|T\|,\|\widetilde T\|)^{k-1}\,\|T-\widetilde T\| .
\]
Therefore the difference of the two exterior-power maps in (14) is \(O_{\rm op}(\epsilon^{K+1-r})=O_{\rm op}(\epsilon^{T+1})\), which is \(o(\epsilon^{\nu_k})\) since \(\nu_k\leq T\). This proves (14) for \(T_u(\epsilon)\) itself.

For a finite-rank linear operator \(T:\mathbb{R}^N\to\mathcal{H}\) with singular values \(s_1\geq\cdots\geq s_N\geq0\), its exterior-power operator norm is exactly the product \(s_1\cdots s_k\). This follows immediately by taking singular vector bases in the finite-dimensional domain and its image, where the singular values of the exterior power are all \(k\)-fold products. From (14) we obtain
\[
 \prod_{j=1}^k s_j(T_u(\epsilon))
  = c^{(u)}_k \epsilon^{\nu_k}(1+o(1)),
 \qquad c_k^{(u)}=\|U_k^{(u)}\|_{\rm op}>0.
 \tag{15}
\]
The leading constants are finite, since the vectors (7) have finite norm and the domain is finite-dimensional. Taking the ratio of (15) for \(k\) and \(k-1\) gives the asymptotic for each singular value, then squaring gives (9). Taking \(k=N\) also shows all singular values are positive for small enough positive \(\epsilon\). As the feature maps are uniformly bounded, no singular-value power \(\nu_k-\nu_{k-1}\) can be negative. Since the singular values are decreasing, their exponents are nondecreasing: if one later exponent were strictly less than an earlier one, their ratio would contradict this order as \(\epsilon\downarrow0\). This completes the proof.

The direct-sum feature claim follows from the same proof with independent limiting jets and the sum Gram metric.

## 5. Example: four unscaled value/first-derivative rows in one dimension

Consider the four observations
\[
 f(0),\quad f(\epsilon),\quad f'(0),\quad f'(\epsilon).
\]
The columns of \(C\) indexed by input derivative degrees \(0,1,2,3\) at the single cluster center have the exact entries
\[
 \begin{pmatrix}
 1&0&0&0\\
 1&\epsilon&\epsilon^2/2&\epsilon^3/6\\
 0&1&0&0\\
 0&1&\epsilon&\epsilon^2/2
 \end{pmatrix}.
 \tag{16}
\]
The \(1\times1\) and \(2\times2\) valuation minima are zero. At \(\epsilon=0\) the full Taylor coefficient matrix has rank two, so every \(3\times3\) minor vanishes to order at least one. The rows for \(f(0),f'(0),f'(\epsilon)\) and columns \(0,1,2\) have determinant \(\epsilon\), proving \(\nu_3=1\). For the \(4\times4\) minors, every nonzero determinant for columns indexed by distinct degrees \(\alpha_1,\ldots,\alpha_4\) has order \(\sum_j\alpha_j-2\): the four row orders sum to two, and every nonzero determinant term contains exactly the same power. The smallest possible sum of distinct nonnegative degrees is \(0+1+2+3=6\), hence the order is at least 4. The determinant in (16) is \(\pm\epsilon^4/12\), so \(\nu_4=4\). The resulting eigenvalue powers for each of the two neural Grams are exactly
\[
 (0,0,2,6).
\]
In particular the smallest eigenvalue is a positive constant times \(\epsilon^6\), a different pattern than four ordinary value observations. This illustrates why mixed jet orders at coalescing sites cannot be read directly off the ordinary value-only flat-limit exponent table; the actual collocation rows and their scaling matter.

## 6. Source scope and prior work

This is an exact finite-collocation coalescence law, not an asymptotic in the number of samples or in the network width. The source's §6 broad spectral question is addressed in this particular highly ill-conditioned geometric regime, with the same network Gram definitions. The theorem works for multiple clusters, distinct rates of polynomial path approach, nongeneric geometry, mixed differential orders, and polynomial coefficient variations. It assumes sufficient finite differentiability and growth for the stated Taylor control and independent finite jets away from the coalescence endpoint. It does not cover nonpolynomial-in-\(\epsilon\) point paths without additional remainder and rank hypotheses, or arbitrary rough activation spectra.

The primary neural source is B. Jin and L. Wu, arXiv:2508.21571v2 (4 July 2026), https://arxiv.org/pdf/2508.21571v2, actual §6 and Assumptions 2.1–2.2. The companion paper, *Exact nullspaces of initialization Gram matrices for differential-collocation neural networks*, dated 31 December 2026, supplies the nonpolynomial point-jet independence used here, with Hornik–Stinchcombe–White and Leshno–Lin–Pinkus–Schocken classical approximation antecedents explicitly credited.

The flat-limit eigenvalue literature is direct and important prior:

* S. Barthelmé and K. Usevich, *Spectral Properties of Kernel Matrices in the Flat Limit*, SIAM J. Matrix Anal. Appl. 42 (2021), 17–57, DOI 10.1137/19M129677X, arXiv:1910.14067. Ordinary kernel point observations in the flat limit, leading determinant/eigenvalue formulas and polynomial structures.
* N. Diab and D. Batenkov, *Spectral Properties of Infinitely Smooth Kernel Matrices in the Single Cluster Limit, with Applications to Multivariate Super-Resolution*, arXiv:2407.10600. Relevant recent single-cluster ordinary kernel eigenvalue theory.
* K. Usevich and S. Barthelmé, *Computing Asymptotic Eigenvectors and Eigenvalues of Perturbed Symmetric Matrices*, SIAM J. Matrix Anal. Appl. 47 (2026), DOI 10.1137/24M1677460, arXiv:2407.17047. General matrix perturbation via successive Schur complements and generalized kernel forms, with flat-kernel applications; classical perturbation and minor valuation methods also precede the present argument.

No claim is made to originate flat-limit eigenvalue asymptotics, singular values of exterior powers, or polynomial Hermite interpolation. The specific theorem here is the finite explicit mixed-differential-collocation spectrum, for both neural Jacobian Grams, through arbitrary polynomial point-path coalescence, with a derived finite truncation bound and exact constants from the limiting neural jet features.
