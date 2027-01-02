# Sharp leading constants for the stabilizer polytope: Gaussian gauge, volume radius and magic typicality threshold

## Abstract
We close the logarithmic gaps in Liu–Liu's 2026 bounds, obtaining exact leading asymptotics for three geometric and probabilistic quantities. For n→∞, d=2^n, K the convex hull of pure n-qubit stabilizer projectors shifted by −I/d, and G a standard Gaussian in the real Hilbert–Schmidt space of traceless Hermitian matrices, we prove
$$
 \mathbb E\|G\|_K\sim\frac{d^2}{n\sqrt{\ln2}},\qquad
 \operatorname{vrad}(K)\sim\frac{n\sqrt{\ln2}}d,\qquad
 k_\star(d)\sim\frac{d^2}{n^2\ln2}.
$$
Here k_\star is the magic typicality threshold for an induced random mixed state in the precise fixed-relative-error sense of Liu–Liu. The mechanism is a truncated Gaussian exponential tilt of stabilizer projectors. Its first Gaussian component approximates a typical Gaussian direction, with error controlled by the exact distribution of stabilizer overlaps. Truncation permits the full entropy-scale Gaussian maximum, beyond the untruncated second-moment range. The known uniform inradius lower bound absorbs the residual. The polar volume radius and both Gaussian widths are also determined, and typical radial and support functions are asymptotically equal. The exact minimum/inradius conjecture remains distinct and is not solved here.

## 1. Setup and main statements

Work in the real inner-product space
$$
 \mathcal H_d^0=\{H\in\mathbb C^{d\times d}:H=H^*,\ \operatorname{Tr}H=0\},\quad
 \langle H,L\rangle=\operatorname{Tr}(HL),\quad m=d^2-1.
$$
Write d=2^n, with natural logarithms throughout. A standard Gaussian G has independent N(0,1) coordinates in an orthonormal basis of this real space. Let S_n be the set of distinct rank-one pure n-qubit stabilizer projectors, and define
$$
 v_s=s-I/d,\qquad K=K_n=\operatorname{conv}\{v_s:s\in S_n\},\qquad
 r^2=\|v_s\|_2^2=1-1/d.
$$
For a convex body K containing zero in its interior, the positively homogeneous gauge, support function, and volume radius are
$$
 \|x\|_K=\inf\{t>0:x\in tK\},\quad
 h_K(x)=\max_{y\in K}\langle x,y\rangle,\quad
 \operatorname{vrad}(K)=(\operatorname{vol}K/\operatorname{vol}B_2^m)^{1/m}.
$$
The gauge is subadditive, not necessarily symmetric. The polar K^\circ satisfies h_{K^\circ}=\|\cdot\|_K.

The actual latest Liu–Liu [1], arXiv:2609.03944v3 (5 November 2026), Theorems 1–3, supplies a uniform inradius lower bound c_0/d with c_0>0, bounds the volume radius between orders 1/d and n/d, and establishes a magic typicality threshold k_\star(d) between orders d²/n² and d². Their Appendix C defines that threshold by the square of the Gaussian gauge expectation divided by d². Their discussion explicitly retains a logarithmic uncertainty in the volume radius. We use their inradius theorem and established induced-state threshold result, but not their weaker volume or Gaussian gauge estimates. The exact inradius conjecture concerns the minimum rather than the typical radial function.

**Theorem 1.** Write b_*=\sqrt{\ln2}. As n→∞,
$$
 \begin{aligned}
 \mathbb E h_K(G)&\sim b_*n,&
 \mathbb E\|G\|_K&\sim \frac{d^2}{b_*n},\\
 \operatorname{vrad}(K)&\sim \frac{b_*n}{d},&
 \operatorname{vrad}(K^\circ)&\sim \frac{d}{b_*n}.
 \end{aligned}                                                     \tag{1}
$$
In particular the product of the primal and polar volume radii tends to one. This is dimension-normalized; it does not assert that the unrooted volume-product ratio tends to one.

**Theorem 2.** Let \rho_{d,k} be the d-dimensional reduced density matrix of a Haar-random pure state on C^d⊗C^k. The sharp magic typicality threshold of [1] satisfies
$$
 k_\star(d)\sim\frac{d^2}{n^2\ln2}=\frac{(\ln2)d^2}{(\ln d)^2}.   \tag{2}
$$
For every fixed 0<ε<1, the probability that \rho_{d,k} is outside the stabilizer polytope tends to one along every positive-integer sequence k≤(1−ε)d²/(n² ln2), and tends to zero along every sequence k≥(1+ε)d²/(n² ln2). The upper assertion also holds for larger ε. This identifies the exact leading threshold, not a critical-window distribution when k/k_\star→1.

## 2. Exact overlaps and the tight frame

For two stabilizer projectors s,t write c_{st}=\langle v_s,v_t\rangle=\operatorname{Tr}(st)−1/d. Subscripts s or t on expectations denote uniform averages on S_n with independent choices, also independent of G.

**Lemma 3 (overlap law).** For fixed s and uniform t, the possible positive squared stabilizer-vector overlaps \operatorname{Tr}(st) are 2^{-k}, 0≤k≤n, with probabilities
$$
 p_k=\frac{2^{k(k+1)/2+k}}{N_n}{n\brack k}_2,\qquad
 N_n=d\prod_{i=1}^n(2^i+1),                                      \tag{3}
$$
and the remaining probability is at overlap zero. Setting j=n−k gives
$$
 p_{n-j}\le C2^{-j(j+3)/2}\quad(0\le j\le n)                     \tag{4}
$$
with absolute C.

Proof. Modulo scalar phase, the n-qubit Pauli group is the binary symplectic space F_2^{2n}, with alternating form given by commutation. Each stabilizer projector corresponds to a Lagrangian L of dimension n and a consistent eigenvalue sign system on its Pauli representatives, with 2^n such systems. Its signed Pauli expansion is d^{-1}Σ_{P∈L} ε_P P. For two projectors, Pauli trace orthogonality gives their overlap as d^{-1} times the sum over the intersection of sign ratios, which is a character on the intersection. It equals 2^{-k} if the signs agree on the intersection of dimension n−k, and otherwise zero. Exactly 2^k of the possible sign systems of the second Lagrangian agree there with the first.

Fix the first Lagrangian L_0. There are {n\\brack k}_2 choices of W⊂L_0 of dimension n−k. The quotient W^\perp/W is a 2k-dimensional symplectic space and L_0/W is Lagrangian there. Lagrangians complementary to it are graphs over a chosen Lagrangian complement of symmetric k×k binary matrices, giving 2^{k(k+1)/2}. This counts all second Lagrangians with exact intersection W. The number of all Lagrangians is \prod_{i=1}^n(2^i+1): if L_n denotes that number, double counting a Lagrangian and a nonzero vector in it, then quotienting by that vector in its symplectic perpendicular, gives L_n(2^n−1)=(2^{2n}−1)L_{n-1}, with L_0=1. This proves (3).

Counting ordered bases of a k-subspace gives
$$
 {n\brack k}_2=2^{k(n-k)}
 \prod_{i=1}^k\frac{1-2^{-(n-k+i)}}{1-2^{-i}}
 \le C\,2^{k(n-k)}
$$
where C=(Π_{i≥1}(1−2^{-i}))^{-1}<∞. Also N_n≥2^{n(n+1)/2+n}. Writing j=n−k in the exponent of the ratio in (3) gives −j(j+3)/2 and proves (4). ∎

Two consequences will be used. For every fixed p≥1,
$$
 \mathbb E_{s,t}|c_{st}|^p\le C_p d^{-p},                         \tag{5}
$$
because the overlap-zero event contributes at most d^{-p}, whereas at nonzero overlap 2^{j}/d the absolute centered overlap is (2^j−1)/d, and Σ_{j≥0}2^{pj-j(j+3)/2}<∞. Also for fixed δ∈(0,1),
$$
 \Pr_{s,t}(|c_{st}|>d^{-\delta})
 \le\exp[-\tfrac12(\ln2)(1-\delta)^2n^2+O(n)].                    \tag{6}
$$
For large n the negative centered overlap −1/d is outside the event. If c>d^{-δ}, then 2^j/d>d^{-δ} gives j>(1−δ)n. Apply (4) and sum at most n+1 terms. These estimates are uniform in the choice of the first stabilizer projector.

**Lemma 4 (frame identity).** In the real traceless Hermitian Hilbert–Schmidt space,
$$
 \mathbb E_s v_s=0,\qquad \mathbb E_s v_s\langle v_s,H\rangle=aH,
 \qquad a=\frac1{d(d+1)}.                                       \tag{7}
$$
Thus E_{s,t}c_{st}=0, E_{s,t}c_{st}²=ar² and ma=r².

Proof. In the orthonormal traceless basis of nonidentity Hermitian Paulis divided by √d, the coefficient of v_s is the signed Pauli expectation divided by √d. For a given P≠I the sign averages to zero, and the second moment equals 1/d times the proportion of Lagrangians containing that Pauli label. This proportion is (d−1)/(d²−1)=1/(d+1) by the quotient count above or symplectic transitivity. For distinct nonidentity Paulis the product of signs averages to zero, since when both belong to a Lagrangian their product label is nonzero and its character averages to zero. This proves (7). The centered overlap moments follow by applying (7) with H=v_t and then averaging; ma=r² follows either by trace or directly. ∎

## 3. Truncated exponential mixture and its linear component

Fix 0<b<b_*=\sqrt{\ln2}. Choose fixed δ∈(0,1), ε∈(0,b/4) sufficiently small that
$$
 \frac{b^2}{2}+b\varepsilon<
 \frac{\ln2}{2}(1-\delta)^2.                                    \tag{8}
$$
This is possible since the inequality holds strictly at δ=ε=0. Put β=bn and define the nonnegative weight
$$
 f_n(x)=e^{\beta x-\beta^2r^2/2}
       \mathbf1_{\{x\le\beta r^2+\varepsilon n\}}.              \tag{9}
$$
For G standard Gaussian let X_s=\langle G,v_s\rangle and
$$
 Z(G)=\mathbb E_s f_n(X_s),\qquad F(G)=\mathbb E_s v_s f_n(X_s).   \tag{10}
$$
If Z>0, F/Z∈K by convexity. If Z=0, all weights vanish and F=0. In either case
$$
 \|F(G)\|_K\le Z(G).                                            \tag{11}
$$
The scalar Gaussian exponential identity gives E_G Z≤1. We now estimate the Hilbert–Schmidt distance between F(G) and the linear Gaussian component βaG.

**Lemma 5.** For each fixed choice of b,δ,ε satisfying (8),
$$
 \mathbb E_G\|F(G)-\beta aG\|_2^2=O_{b,\delta,\varepsilon}(n^4/d^3).
                                                                    \tag{12}
$$

Proof. Every X_s is N(0,r²), 1/2≤r²<1, and a pair (X_s,X_t) has covariance c=c_{st}. For X∼N(0,r²), exponential change of measure by the untruncated weight shifts its mean to βr². Thus, with Y∼N(0,r²),
$$
 \mathbb E f_n(X)=\Pr(Y\le\varepsilon n),\qquad
 p_1:=\mathbb E[Xf_n(X)]
 =\mathbb E[(\beta r^2+Y)\mathbf1_{\{Y\le\varepsilon n\}}].
$$
The omitted scalar Gaussian tail and first tail moment give
$$
 p_1=\beta r^2+O(ne^{-C_1 n^2})                                \tag{13}
$$
with C₁>0 depending on ε. This is uniform in s.

### 3.1 Low covariances of either sign

Suppose |c|≤d^{-δ}. The untruncated product expectation is
$$
 \mathbb E e^{\beta(X_s+X_t)-\beta^2r^2}=e^{\beta^2c}.             \tag{14}
$$
Tilting by this product and normalizing changes the jointly Gaussian mean of each marginal to β(r²+c) while preserving covariance. This identity follows from the Gaussian moment-generating formula. On the low region the cutoff βr²+εn is at least εn/2 above each tilted mean for large n, since β|c|≤bn d^{-δ}. Thus the missing tilted mass is bounded by a union of two Gaussian marginal tails, giving
$$
 \left|\mathbb E[f_n(X_s)f_n(X_t)]-e^{\beta^2c}\right|
 \le 2e^{\beta^2c}e^{-C_2n^2}.                                 \tag{15}
$$
This is valid for either sign of c with the same constant C₂>0. Since β²|c|→0 uniformly on this region, |e^x−1−x|≤x²e^{|x|}/2 gives for large n
$$
 |c|\,\left|\mathbb E[f_n(X_s)f_n(X_t)]-1-\beta^2c\right|
 \le C\beta^4|c|^3+C|c|e^{-C_2n^2}.                            \tag{16}
$$
Averaging the low-region bound and using (5) with p=3 gives O(n⁴/d³)+O(e^{-C₂n²}).

### 3.2 High covariances, including diagonal terms

The truncated single-variable second moment is considerably smaller than its untruncated counterpart. Shifting the Gaussian mean by 2βr² now gives
$$
 \mathbb E f_n(X)^2
 =e^{\beta^2r^2}\Pr(Y\le-\beta r^2+\varepsilon n),
 \qquad Y\sim N(0,r^2).
$$
Because ε<b/4 and r²≥1/2, the threshold is negative. The Gaussian tail bound yields
$$
 \begin{aligned}
 \mathbb E f_n(X)^2
 &\le\exp\left[\beta^2r^2-\frac{(\beta r^2-\varepsilon n)^2}{2r^2}\right]\\
 &\le\exp[(b^2/2+b\varepsilon)n^2].
 \end{aligned}                                                   \tag{17}
$$
By Cauchy–Schwarz this applies as an upper bound to the nonnegative pair expectation at every covariance, even when the Gaussian pair is singular. Using (6) and the strict gap in (8), we obtain
$$
 \mathbb E_{s,t}\left[\mathbf1_{\{|c|>d^{-\delta}\}}
 |c|\left|\mathbb E_G[f_n(X_s)f_n(X_t)]-1-\beta^2c\right|\right]
 =O(e^{-C_3n^2}),                                               \tag{18}
$$
for some C₃>0. Here |c|≤1, |1+β²c|≤1+β², and the high-region probability times (17) is exponentially small in n² after absorbing O(n). This explicitly includes diagonal pairs s=t and extreme overlaps. No independence of the different Gaussian coordinates X_s is assumed. Without truncation the diagonal second-moment exponent would be b²n², not b²n²/2 to leading order.

### 3.3 Exact cancellation

From (10), then (16), (18), and (7),
$$
 \begin{aligned}
 \mathbb E_G\|F(G)\|_2^2
 &=\mathbb E_{s,t}c_{st}\,\mathbb E_G[f_n(X_s)f_n(X_t)]\\
 &=\mathbb E_{s,t}[c_{st}(1+\beta^2c_{st})]+O(n^4/d^3)\\
 &=\beta^2ar^2+O(n^4/d^3). 
 \end{aligned}                                                   \tag{19}
$$
The exact formula uses signed c; only the errors were estimated in absolute value. Moreover, directly
$$
 \mathbb E_G\langle G,F(G)\rangle
 =\mathbb E_s\mathbb E_G X_s f_n(X_s)=p_1,\qquad
 \mathbb E_G\|G\|_2^2=m.
$$
Expanding the squared residual, and using ma=r² and (13), (19), gives
$$
 \mathbb E_G\|F-\beta aG\|_2^2
 =\mathbb E_G\|F\|_2^2-2\beta a p_1+\beta^2a^2m
 =O(n^4/d^3).
$$
This proves (12). ∎

## 4. Exact leading Gaussian gauge

Let \ell_n=E\|G\|_K. The established inradius lower bound [1, Theorem 1, Eq. (6)] implies, for some universal c₀>0,
$$
 \|H\|_K\le c_0^{-1}d\|H\|_2.                                  \tag{20}
$$
Subadditivity, (11), (12), (20), and E Z≤1 give
$$
 \begin{aligned}
 \beta a\ell_n
 &\le \mathbb E\|F\|_K+\mathbb E\|\beta aG-F\|_K\\
 &\le1+c_0^{-1}d\sqrt{\mathbb E\|F-\beta aG\|_2^2}
 \le1+O_b(n^2/\sqrt d).
 \end{aligned}                                                   \tag{21}
$$
The random normalizer Z never needs to be inverted. Since a=1/[d(d+1)] and β=bn, for each fixed b<b_* we get
$$
 \limsup_{n\to\infty}\frac n{d^2}\ell_n\le\frac1b.
$$
Let b increase to b_* after taking the limit. No uniformity of the error constants in b approaching b_* is needed.

For the reverse bound, write H(G)=h_K(G)=\max_s X_s. The count (3) implies
$$
 \ln N_n=\tfrac12(\ln2)n^2+\tfrac32(\ln2)n+O(1),                \tag{22}
$$
since Σ_{i≥1} ln(1+2^{-i}) converges. For fixed η>0, the Gaussian union bound gives
$$
 \Pr(H(G)>(b_*+\eta)n)
 \le N_n\exp[-(b_*+\eta)^2n^2/(2r^2)]
 \le e^{-C_\eta n^2}.                                         \tag{23}
$$
The inequality \|G\|_2²≤\|G\|_K h_K(G) holds pointwise: for nonzero G, G/\|G\|_K∈K, and its inner product with G cannot exceed the support function. On the event in (23)'s complement,
$$
 \ell_n\ge \frac{\mathbb E[\|G\|_2^2\mathbf1_{\{H(G)\le(b_*+\eta)n\}}]}
                  {(b_*+\eta)n}.
$$
The numerator equals m−o(m), as E\|G\|_2⁴=m(m+2) and Cauchy–Schwarz bounds the omitted expectation by its square root times the square root of the probability in (23). Thus the liminf is at least 1/(b_*+η); letting η decrease to zero proves
$$
 \ell_n\sim\frac{d^2}{b_*n}.                                    \tag{24}
$$

For the Gaussian mean support, Jensen and the exponential bound on the maximum give
$$
 \mathbb E H(G)\le\frac{\ln N_n}{\theta}+\frac{\theta r^2}{2}
 \quad(\theta>0),\qquad
 \mathbb E H(G)\le r\sqrt{2\ln N_n}=(1+o(1))b_*n.               \tag{25}
$$
This bound does not assume independence of the X_s.

## 5. Exact primal and polar volume radii

Let U be uniform on the Euclidean unit sphere in the traceless Hermitian space and γ_m=E\|G\|₂∼√m∼d. Independence of Gaussian direction and length and homogeneity give
$$
 \mathbb E\|U\|_K=\ell_n/\gamma_m,\qquad
 \mathbb E h_K(U)=\mathbb E H(G)/\gamma_m.
$$
For any convex body containing the origin in its interior, polar coordinates and Jensen's inequality (convexity of x↦x^{-m} on positive reals) give
$$
 \operatorname{vrad}(K)=(\mathbb E_U\|U\|_K^{-m})^{1/m}
 \ge(\mathbb E_U\|U\|_K)^{-1}.                                 \tag{26}
$$
The classical Urysohn inequality [2] gives
$$
 \operatorname{vrad}(K)\le \mathbb E_U h_K(U).                   \tag{27}
$$
Consequently
$$
 \frac{\gamma_m}{\ell_n}\le\operatorname{vrad}(K)
 \le\frac{\mathbb E H(G)}{\gamma_m}
 \le\frac{r\sqrt{2\ln N_n}}{\gamma_m}.
$$
By (22), (24) and γ_m∼d the outer terms are both asymptotic to b_*n/d. This proves the claimed exact primal volume radius, and the same inequalities force E H(G)∼b_*n. Applying (26), (27) to K^\circ, whose gauge equals h_K and whose support equals gauge of K,
$$
 \frac{\gamma_m}{\mathbb E H(G)}
 \le \operatorname{vrad}(K^\circ)
 \le\frac{\ell_n}{\gamma_m},
$$
proving the polar volume radius. Neither symmetry of K nor a reverse Santaló inequality is needed for the leading constants. Both radial Jensen and Urysohn apply directly to this not necessarily centrally symmetric body.

### 5.1 Typical Euclidean directions
A consequence is
$$
 \frac{h_K(U)}{b_*n/d}\xrightarrow{\Pr}1,\qquad
 \frac{1/\|U\|_K}{b_*n/d}\xrightarrow{\Pr}1.                     \tag{28}
$$
The support function is r-Lipschitz in the Euclidean Gaussian space, because ||v_s||₂=r. The gauge is d/c₀-Lipschitz: subadditivity bounds each signed difference of gauges by the larger of the gauges of ± the vector difference, then (20). Gaussian Poincaré gives Var(h_K(G))≤r² and Var(\|G\|_K)≤d²/c₀². Their respective means grow as n and d²/n, so each ratio to its mean tends to one in probability. Also \|G\|₂/d→1 in probability by the chi-square law. Homogeneity gives (28), including the reciprocal as the limiting ratio is positive. The same reasoning gives the polar's typical support and radial functions with the reciprocal asymptotic scale. This is a typical-direction statement, not an improved minimum radial or inradius bound.

## 6. Magic typicality threshold

We invoke precisely the established induced-random-state threshold statement of [1, Theorem 3 and Appendix C]. In their normalization our G is their standard Gaussian on the real traceless Hermitian Hilbert–Schmidt space. They show that a threshold can be chosen as
$$
 k_\star(d)=\left(\frac{\mathbb E\|G\|_{K_n}}d\right)^2,          \tag{29}
$$
and establish the fixed-relative-error transition around it using the induced-state Gaussian approximation and concentration of Aubrun–Szarek–Ye [3]. This is their own definition of the threshold in Appendix C, not a new assertion that a Gaussian approximation is applicable at every environment dimension. Their proof handles smaller k separately where the approximation alone is insufficient. At our threshold, k_\star/d∼d/(n² ln2)→∞, consistent with the joint asymptotic assumptions there. Substitute (24) in (29) to obtain (2). An asymptotically equivalent threshold sequence has the same fixed-relative-error property: for each fixed ε and sufficiently large n the relative factor error is less than a suitable fraction of ε, so the original assertion applies. Thus Theorem 2 holds for the claimed sequences of positive integer environment dimensions.

In environment-qubit notation the real, non-rounded threshold number is
$$
 \log_2 k_\star(d)=2n-2\log_2 n-\log_2(\ln2)+o(1).
$$
This does not prescribe a transition profile at integer numbers of environment qubits.

## 7. Scope and references
The exact leading constants in (1)–(2) follow from a truncated Gaussian tilt and explicit overlap counting. The principal quantum-geometric input is the previously established order 1/d inradius lower bound [1]; the classical Urysohn and Gaussian Poincaré inequalities supply the volume and concentration consequences. The induced-state interpretation imports [1]'s already proved transition theorem. We do not solve the exact inradius, finite-n radii, facet count, or critical-window profile. All statements concern the multiqubit tensor-Pauli stabilizer family; no analogous result for arbitrary odd-dimensional stabilizer polytopes with different inradius is asserted.

[1] Zhenhuan Liu and Zi-Wen Liu, On the geometry, typicality, and detectability of quantum magic, arXiv:2609.03944v3, 5 November 2026, https://arxiv.org/html/2609.03944v3 . Theorem 1 (uniform inradius), Theorem 2 (volume-radius logarithmic gap), Theorem 3 and Appendix C (Gaussian gauge and induced-state threshold). Earlier v2, 8 September 2026, On the geometry and typicality of quantum magic, https://arxiv.org/html/2609.03944v2 .
[2] V. D. Milman and G. Schechtman, Asymptotic Theory of Finite Dimensional Normed Spaces, Lecture Notes in Mathematics 1200, Springer (1986). Urysohn's inequality for arbitrary convex bodies, also [1, Appendix C].
[3] G. Aubrun, S. Szarek, and D. Ye, Entanglement thresholds for random induced states, Communications on Pure and Applied Mathematics 67 (2014), 129–171. Induced-state Gaussian approximation and concentration applied specifically to the stabilizer polytope in [1].
[4] H. J. García, I. L. Markov, and A. W. Cross, On the geometry of stabilizer states, Quantum Information and Computation 14 (2014), 683. Classical stabilizer geometry; the overlap count and tight frame used here are rederived in Section 2.

## Verification record
Three independent cold reconstructions (director, prior, discovery) checked the entire 21,037-byte mathematical core, including exact Lagrangian overlap and frame calculations, both signed low-covariance regions, singular and diagonal high-covariance contributions, full entropy-scale truncation, linear-component cancellation, gauge inequality, radial Jensen and Urysohn for the body and its polar, and the exact induced-state threshold normalization in actual Liu–Liu v3 Appendix C. All passed. Fresh 09:05 UTC WRS 14,045 and AIRR 5,368 full-record topic screen in both word orders found no matching stabilizer/magic volume-radius, Gaussian-width, typicality, or Gaussian-gauge result. Current targeted primary search found Liu–Liu v3 itself (Theorems 2 and 3 explicitly retaining the logarithmic gaps) and the distinct inradius problem; no matching leading constants. Director's own canonical main tree 526e505b broad stabilizer-polytope, magic and Gaussian-gauge aliases returned no matching result. The attached integer-only overlap diagnostic independently enumerates all Lagrangians for n=1–4, verifies the exact probabilities and centered first and second moments, and passed counts 3, 15, 135, 2295 Lagrangians, respectively 6, 60, 1080, 36720 stabilizer projectors. It is a diagnostic for the elementary general formulas, not the proof of the asymptotic theorem. Exact scope: leading typical geometry and sharp magic typicality scale, not exact inradius.
