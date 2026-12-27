# Constant-diagonal tridiagonal matrices: deterministic parity obstruction and exact reduction to two square classes

Independently internally audited source-specific correction. This is a source-specific correction using a classical mechanism already published by one of the authors, not a novel discriminant theorem.

## Source and prior

Lior Bary-Soroker, Daniele Garzoni and Sasha Sodin, *Irreducibility of the characteristic polynomials of random tridiagonal matrices*, J. Number Theory 280 (2026), 973–998, DOI 10.1016/j.jnt.2025.09.008, arXiv:2502.17218v3. Direct current source https://arxiv.org/html/2502.17218v3 §1.3 Claim 1.1–Theorem 2, lines 129–182; published full-text confirmation https://www.sciencedirect.com/science/article/pii/S0022314X25002628 §1.3, lines 115–142. The theorem's hypothesis is independent identically distributed nondegenerate absolute off-diagonal entries supported on positive integers, with tail bounded by B(log k)^(-b), and common constant integer diagonal a. Under the extended Riemann hypothesis specified there, Theorem 2 proves that the root Galois group contains the derived subgroup
$$H_m=\widetilde{C_2^m}\rtimes A_m,\quad m=\lfloor n/2\rfloor,\quad \widetilde{C_2^m}=\{(\epsilon_i):\prod\epsilon_i=1\}$$
except with exponentially small probability. The immediately following unnumbered conjecture explicitly predicts the full wreath group C₂ wr S_m with probability exponentially close to one. Neither journal nor current v3 restricts it to odd n. Source Claim 1.1 already credits the pair symmetry; source §7 immediately after Eq.25 explicitly prints the even-size determinant $P_{2m}(0)=(-1)^m\prod_{j=1}^m W_{2j-1}^2$ after shifting a to zero. Thus the new source-specific observation combines two ingredients already in their article.

Very close earlier prior by L. Bary-Soroker, O. Ben-Porath, V. Matei, *Probabilistic Galois theory: The square discriminant case*, Bull. London Math. Soc. 2024, DOI 10.1112/blms.13049, direct https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/blms.13049 §3 Eq.2–3 and Proposition 3.1. They explicitly identify the sign character of the signed-permutation representation with product of internal pair signs, and show generic even polynomials whose signed constant coefficient is square have Galois group D_m, crediting Serre and standard Weyl invariant theory. Their generic high-height polynomial model differs from the growing random tridiagonal model. The deterministic containment and the square-class mechanism are PRIOR, not claimed new; their specialization now directly disproves the literal JNT conjecture. Current repo exact queries 2502.17218 and Bary-Soroker returned no hits; broad tridiagonal Galois returned unrelated TL0 Hamiltonian work. Recent exact-ID/title author search incl indexed certXiv, AIProofWatch, LeftToSolve, trureturing and WRS/Hexagon returned no direct matching correction. This is not exhaustive priority certification. No public edits.

## 1. Even-size obstruction (unconditional)

For every nonzero rational list $w_1,\ldots,w_{2m-1}$ and rational common diagonal $a$, center at $a$ and simultaneously permute rows and columns by odd sites followed by even sites. The centered real symmetric matrix becomes
$$K=\begin{pmatrix}0&B\\B^\mathsf T&0\end{pmatrix},\qquad B_{jj}=w_{2j-1},\quad B_{j+1,j}=w_{2j},$$
other entries zero. The singular-value decomposition shows the eigenvalues of K are $\pm s_1,\ldots,\pm s_m$, where $s_i>0$ and $\prod s_i=|\det B|=\prod_j|w_{2j-1}|\in\mathbb Q^\times$. Each root is simple: the eigenvalue equation of an irreducible tridiagonal matrix determines all components recursively from the first component, whose vanishing forces the vector to vanish; real symmetry equates algebraic and geometric multiplicity. The same simplicity and sign-pair symmetry hold at all sizes.

Translation by the rational number a preserves the splitting field and its faithful root permutation action. Every rational Galois automorphism maps $s_i$ to $\epsilon_i s_{\pi(i)}$, with permutation $\pi\in S_m$ and $\epsilon_i=\pm1$, so fixing the nonzero rational product forces $\prod_i\epsilon_i=1$. Consequently
$$G\le D_m:=\widetilde{C_2^m}\rtimes S_m.$$
For every m≥1 this is a proper index-two subgroup of the full wreath product, independently of the distribution, tail, or ERH. Thus the conjectured full group event has probability exactly zero at EVERY even n≥2 in the source model. This is sufficient to disprove the literal all-size asymptotic conjecture, not an odd-size disproof.

Alternative discriminant check: if $F(x)=f(x^2)$, f monic simple with nonzero roots $u_i=s_i^2$, then comparing within-pair differences and between-pair differences gives
$$\operatorname{disc}(F)=4^m(\prod_i u_i)\operatorname{disc}(f)^2.$$
The within-pair factor is $(2s_i)^2$; each pair-of-pairs factor is $(u_i-u_j)^4$. Thus the full root permutation discriminant is square in every even tridiagonal case; this is exactly the earlier square-discriminant mechanism, with signed constant coefficient handled correctly. The signed product character equals the ordinary permutation sign on 2m roots, because permuting pair-blocks is always even.

## 2. Exact conditional group classification at even and odd sizes

For all n≥4 let m=floor(n/2). Center and use the monic characteristic polynomial $P(x)=\det(xI-K)$; write $P(x)=x^{n-2m} f(x^2)$ with $f$ monic of degree m, distinct positive roots $u_i=s_i^2$. Define positive rational invariants
$$A=\prod_i u_i=(-1)^m f(0),\qquad D=\operatorname{disc}(f)>0.$$
The standard discriminant formula for F above says the internal-pair sign is detected by A; independently the permutation sign of the m pairs is detected by D. More explicitly choose $U=\prod_i s_i$ and $V=\prod_{i<j}(u_i-u_j)$. In the splitting field L, $U^2=A$, $V^2=D$. An automorphism $(\epsilon,\pi)$ sends $U$ to $(\prod\epsilon_i)U$ and $V$ to $\operatorname{sgn}(\pi)V$. The homomorphism
$$\chi:C_2\wr S_m\longrightarrow\{\pm1\}^2,\qquad(\epsilon,\pi)\mapsto(\prod\epsilon_i,\operatorname{sgn}\pi)$$
is surjective for m≥2 with kernel exactly H_m. Whenever $G\ge H_m$, as on the exponentially probable event of source Theorem 2 under its stated ERH, $G=\chi^{-1}(\chi(G))$. By the Galois restriction theorem to the biquadratic (possibly degree1 or2) field $\mathbb Q(U,V)$ inside L, the image is exactly
$$\{(e,d)\in\{\pm1\}^2:e^i d^j=1\ \text{whenever}\ A^iD^j\in\mathbb Q^{\times 2},\ (i,j)\in\{0,1\}^2\}.$$
Proof: each square relation fixes $U^iV^j$; conversely the span of square classes [A],[D] has rank r≤2 and adjoining their square roots has degree $2^r$ (elementary quadratic extension argument), so the displayed group of signs has the correct order and all are induced by automorphisms of L. This gives exact classification on the event of the source theorem, not an unconditional asymptotic theorem about frequencies of square classes.

* Both A,D square: G=H_m.
* A square, D nonsquare: G=D_m.
* A nonsquare, D square: G=C₂^m ⋊ A_m.
* A,D nonsquare but AD square: G is the index-two subgroup where internal product sign equals block-permutation sign.
* A,D,AD all nonsquare: G=full wreath.

In particular at even n, A is always square by Section 1, so conditional on the source theorem's event the ONLY possibilities are D_m and H_m, distinguished exactly by whether the discriminant of the squared-root polynomial f is nonsquare or square. The even-size probability of this two-way dichotomy is at least $1-Ce^{-cn}$ by the source theorem. We make no assertion that D_m itself is typical for every input law; that is the genuinely remaining block discriminant question. At odd n, full wreath is possible only when all three square tests fail; there is no general odd-size probability claim here.

For reference, when n=2m+1, the odd/even block matrix B has m+1 rows and m columns, with diagonal $w_{2j-1}$ and subdiagonal $w_{2j}$. Then $A=\det(B^\mathsf TB)$ and by Cauchy–Binet
$$A=\sum_{r=1}^{m+1}\Big(\prod_{j<r}w_{2j-1}\prod_{j\ge r}w_{2j}\Big)^2.$$
Each summand is the square of the sole product of nonzero entries in the minor omitting row r (possible sign disappears). In contrast to even n, this need not be square; if all w_i are odd integers then $A\equiv m+1\pmod8$, giving an additional simple deterministic exclusion of the square class for m+1 ≡2,3,5,6,7 (mod 8). That observation only forces the internal sign character nontrivial; it does not settle the other character or independence of the two.

Everything in Section 1 is unconditional and every finite even realization is covered, including rational nonzero weights. All high-probability statements are explicitly conditional on the cited source Theorem 2. No external author contact or public edit.