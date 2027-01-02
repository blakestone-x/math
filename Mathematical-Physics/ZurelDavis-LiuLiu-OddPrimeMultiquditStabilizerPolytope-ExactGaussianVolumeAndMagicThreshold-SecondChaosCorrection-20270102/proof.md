# Sharp stabilizer geometry and magic typicality in odd-prime multiqudit systems

## Abstract
For each fixed odd prime p and n→∞, let d=p^n and K be the centered stabilizer polytope of n p-level qudits. We prove the exact leading asymptotics
$$
 \mathbb E\|G\|_K\sim\frac{d^2}{n\sqrt{\ln p}},\qquad
 \operatorname{vrad}(K)\sim\frac{n\sqrt{\ln p}}d,\qquad
 k_\star(d)\sim\frac{d^2}{n^2\ln p},
$$
where G is a standard traceless Hermitian Hilbert–Schmidt Gaussian and k_\star is the sharp magic typicality threshold of Haar-induced mixed states. This extends the qubit leading geometry result to a family with substantially smaller inradius (order d^{-3/2}, rather than d^{-1}). The key additional step removes the second Gaussian chaos of a truncated stabilizer tilt and bounds that chaos directly in the stabilizer gauge using a finite frame and Gaussian quadratic-form tails. The remaining third-and-higher error is then small enough for the d^{-3/2} inradius. We also determine the Gaussian mean support and polar volume radius and typical Euclidean radial functions. The argument in fact works for p=2 as well, with an elementary mutually unbiased-basis ball instead of the stronger qubit inradius, but the new scope is odd-prime local dimension. No new exact inradius theorem is claimed; the established Zurel–Davis result is explicitly credited.

## 1. Definitions and results

Fix an odd prime p, let n→∞ and d=p^n. Let \mathcal V_d be the real traceless Hermitian d×d matrices with inner product 〈A,B〉=Tr(AB), Euclidean dimension m=d²−1. Let S be the finite set of rank-one n-qudit stabilizer projectors for the usual tensor-p Pauli (finite Weyl) group, and write
$$
 v_s=s-I/d,\qquad r^2=\|v_s\|_2^2=1-1/d,\qquad
 K=\operatorname{conv}\{v_s:s\in S\}.
$$
The gauge is \|x\|_K=inf{t>0:x∈tK}; it is positively homogeneous and subadditive, but not assumed symmetric. Write h_K for support function and K^\circ for polar; h_{K^\circ}=\|\cdot\|_K. Volume radii are relative to the Euclidean unit ball in dimension m. All logarithms in the analysis are natural. G is a standard Gaussian in the real Euclidean space \mathcal V_d.

**Theorem 1.** Put b_*=\sqrt{\ln p}. Then
$$
 \begin{aligned}
 \mathbb E\|G\|_K&\sim\frac{d^2}{b_* n},&
 \mathbb E h_K(G)&\sim b_*n,\\
 \operatorname{vrad}(K)&\sim\frac{b_*n}{d},&
 \operatorname{vrad}(K^\circ)&\sim\frac{d}{b_*n}. 
 \end{aligned}                                                    \tag{1}
$$
If U is uniform on the Euclidean unit sphere, both h_K(U) and 1/\|U\|_K are asymptotic in probability to b_*n/d. Their polar counterparts are asymptotic in probability to d/(b_*n). In particular these are statements about typical, not smallest, radial directions.

**Theorem 2.** Let ρ_{d,k} be the reduced state of a Haar-random pure state in C^d⊗C^k. For every fixed 0<ε<1 the probability ρ_{d,k} lies outside the n-qudit stabilizer polytope tends to one along every positive-integer environment sequence k≤(1−ε)d²/(n² ln p), and tends to zero along every k≥(1+ε)d²/(n² ln p).

In the previous qubit result [2], a truncated exponential tilt yielded a Hilbert–Schmidt error of order n²/d^{3/2}, small enough to absorb using the order 1/d qubit inradius established by Liu–Liu [1]. For odd-prime qudits, however, Zurel–Davis [3, Theorem 8] gives the exact inradius 1/√[d(d²−1)], and that first error bound would not suffice. The additional second-chaos treatment below crosses this obstacle. We prove the needed inradius lower bound directly through a stabilizer mutually unbiased basis construction, crediting the known exact odd-prime inradius in [3]. The new claims concern typical geometry and random-state magic, not the inradius itself. The proof of the induced-state interpretation uses the general convex-body approximation/concentration of Aubrun–Szarek–Ye [4] and a direct small-environment estimate.

## 2. Finite symplectic geometry and elementary inradius bound

In a computational basis indexed by x∈F_p^n, define X^a|x〉=|x+a〉, Z^b|x〉=ω^{b·x}|x〉, ω=e^{2π i/p}. The centered Pauli operators
$$
 D_{(a,b)}=\omega^{a\cdot b/2}X^a Z^b
$$
use the multiplicative inverse of two in F_p. Since Z^bX^c=ω^{b·c}X^cZ^b,
$$
 D_uD_v=\omega^{[u,v]/2}D_{u+v},\qquad
 [ (a,b),(c,e) ]=b\cdot c-a\cdot e.
                                                                    \tag{2}
$$
The trace of D_u is zero unless u=0, when it is d, and D_{-u}=D_u^*. A Lagrangian L is a maximal isotropic subspace of the nondegenerate alternating form in (2), of dimension n. Because its Weyls multiply without phase, for each ordinary character χ on L the operator
$$
 s_{L,\chi}=\frac1d\sum_{u\in L}\overline{\chi(u)}D_u           \tag{3}
$$
is a joint eigenspace projector of trace one, hence a pure stabilizer projector. These give precisely the stabilizer projectors in the tensor-p convention. Distinct L cannot yield the same projector, because its nonzero Weyl coefficients determine L by trace orthogonality.

### 2.1 Exact overlap law

Fix s=s_{L_0,χ_0} and choose t uniformly in S. By (2)–(3), the overlap Tr(st) equals p^{-k} if the two characters agree on their Lagrangian intersection of dimension n−k, and equals zero if they disagree there. Exactly p^k choices of second character agree on the intersection.

The exact number of Lagrangians with intersection W⊂L_0 of dimension n−k is p^{k(k+1)/2}. Indeed W^\perp/W is a 2k-dimensional symplectic space, and L_0/W is Lagrangian there. A Lagrangian complementary to it is the graph over a chosen Lagrangian complement of a symmetric k×k matrix over F_p, with p^{k(k+1)/2} possibilities. There are {n\brack k}_p choices for W. The total number of Lagrangians is ∏_{i=1}^n(p^i+1), by counting a Lagrangian together with a nonzero vector in it and quotienting its perpendicular by that vector: the recursion is L_n(p^n−1)=(p^{2n}−1)L_{n-1}. Thus the number of stabilizer projectors is
$$
 N=d\prod_{i=1}^n(p^i+1),\qquad
 \ln N=\tfrac12(\ln p)n^2+\tfrac32(\ln p)n+O_p(1).             \tag{4}
$$
The exact positive-overlap probabilities are
$$
 \Pr(\operatorname{Tr}(st)=p^{-k})
   =\frac{{n\brack k}_p p^{k(k+1)/2+k}}{N},
   \quad 0\le k\le n,                                         \tag{5}
$$
with remaining mass at zero. Counting ordered bases of a subspace gives
$$
 {n\brack k}_p
 =p^{k(n-k)}\prod_{i=1}^k\frac{1-p^{-(n-k+i)}}{1-p^{-i}}
 \le C_p p^{k(n-k)}.
$$
With j=n−k in (5), its probability is at most C_p p^{-j(j+3)/2}. Writing c_{st}=〈v_s,v_t〉=Tr(st)−1/d, we deduce for every fixed q≥1
$$
 \mathbb E_t |c_{st}|^q=O_{p,q}(d^{-q}),\qquad
 \Pr_t(|c_{st}|>d^{-\delta})\le
    \exp[-\tfrac12(\ln p)(1-\delta)^2 n^2+O_p(n)]
                                                                    \tag{6}
$$
for each fixed δ∈(0,1). Indeed negative c occurs only at overlap zero and equals −1/d. On nonnegative overlaps c=(p^j−1)/d, the moment follows by summing p^{qj-j(j+3)/2}; the high event implies j>(1−δ)n and gives the stated tail. All bounds are uniform in s.

The same statements for p=2 follow from the signed Pauli construction in [2]: one may choose independent commuting Hermitian generators and impose eigenvalues ±1, with the sign-ratio character on an intersection. We work with p odd below; the proof after the symplectic counts uses no parity assumption.

### 2.2 Tight frame and transitivity

We record explicitly that the Clifford action is transitive on stabilizer projectors. A symplectic map L→L' can be realized unitarily on the Weyls: take the images of the standard X and Z generators, which retain their commutation relations and have order p. The simultaneous +1 eigenspace of the independent commuting Z images has dimension one by expanding their projectors (every nonempty independent-label product except identity has trace zero). Applying all powers of the commuting X images to a unit vector there gives the orthonormal character basis, and the unitary mapping the original computational basis to it conjugates the standard generators to their prescribed images. This realizes the symplectic action (phases are irrelevant to the associated Lagrangians). Any isomorphism sending one Lagrangian basis to another extends to a symplectic one by completing symplectic bases. Finally Weyl conjugations change any character of a fixed L to any other, by nondegeneracy of the alternating form. This proves the claimed transitivity.

The centered frame is
$$
 \mathbb E_s v_s=0,\quad
 \mathbb E_s v_s\langle v_s,H\rangle=aH,\quad
 a=\frac1{d(d+1)},\quad ma=r^2.                              \tag{7}
$$
The mean follows by uniform character averaging in (3). For clarity one way to see the frame scalar is to complexify its real-linear frame operator on traceless Hermitians. The conjugation action of Weyls preserves the stabilizer set, and its distinct characters on the Weyl matrices D_u diagonalize this operator in the traceless complex Weyl basis. Its eigenvalues for nonzero u are the same by symplectic transitivity on nonzero labels and the above unitary construction. Hence it is scalar on the real ambient space. Taking its Euclidean trace gives ma=E||v||²=r², proving (7). In particular E_{s,t} c=0 and E_{s,t} c²=ar², where s,t are independent uniform stabilizer projectors.

### 2.3 A mutually unbiased stabilizer-basis ball

We will use only the inradius lower bound
$$
 \|H\|_K\le\sqrt{d(d^2-1)}\|H\|_2.                           \tag{8}
$$
It has a short proof in all prime-power dimensions. Identify the local-label vector space F_p^n with the field F_d of d elements; use the field trace to F_p to identify the symplectic space with F_d², whose form is the trace of b a'−a b'. The trace pairing is nondegenerate. The d+1 Lagrangians
$$
 L_z=\{(a,za):a\in F_d\}\quad(z\in F_d),\qquad
 L_\infty=\{(0,b):b\in F_d\}
$$
are isotropic of dimension n over F_p and intersect pairwise only at zero. Each gives an orthonormal stabilizer basis, by (3). Any two projectors from different such bases have overlap 1/d by (5)'s overlap formula.

For each basis, its centered diagonal traceless subspace has dimension d−1, spanned by the corresponding v_s's. The d+1 subspaces are pairwise Hilbert–Schmidt orthogonal by the overlap 1/d, and their dimensions sum to m=d²−1. Decompose H orthogonally into these components H_z. If H_z is diagonal traceless in one basis, its coordinate eigenvalues λ_i sum to zero, so
$$
 -\min_i\lambda_i\le \sqrt{(d-1)/d}\|H_z\|_2
$$
by applying Cauchy–Schwarz to the sum of the remaining d−1 coordinates. The gauge of the centered simplex formed by that basis's rank-one projectors is d(−min_i λ_i), because adding I/d to H_z/t is a probability vector exactly when t≥d(−min_i λ_i). That simplex is contained in K. Therefore subadditivity over the orthogonal components gives
$$
 \|H\|_K\le\sqrt{d(d-1)}\sum_z\|H_z\|_2
 \le\sqrt{d(d-1)(d+1)}\|H\|_2.
$$
This proves (8). For odd-prime qudits the matching exact inradius is already known: Zurel–Davis [3, Theorem 8] shows exactly 1/√[d(d²−1)] for arbitrary n; this is not a new inradius claim. We have supplied the elementary lower estimate as the only inradius input needed in the present proof. For p=2 it is weaker than the known qubit estimate but adequate after the additional chaos correction.

## 3. Truncated Gaussian stabilizer mixture

Fix b∈(0,b_*) and choose fixed δ∈(0,1), ε∈(0,b/4) with
$$
 \frac{b^2}{2}+b\varepsilon<\frac{\ln p}{2}(1-\delta)^2.
                                                                    \tag{9}
$$
This is possible since b²<ln p. Set β=bn, X_s=〈G,v_s〉 and
$$
 f(x)=e^{\beta x-\beta^2r^2/2}
       \mathbf1_{\{x\le\beta r^2+\varepsilon n\}},\qquad
 Z=\mathbb E_s f(X_s),\qquad F=\mathbb E_s v_s f(X_s).
                                                                    \tag{10}
$$
The weights are nonnegative, so ||F||_K≤Z even if Z=0 (then F=0), and E_G Z≤1 from the scalar Gaussian exponential moment. We now remove the quadratic Gaussian component as well as the linear one. Put
$$
 F_2(G)=\frac{\beta^2}{2}\mathbb E_s v_s(X_s^2-r^2).           \tag{11}
$$

**Lemma 3.** With fixed b,δ,ε as above,
$$
 \mathbb E\|F-\beta aG-F_2\|_2^2=O_{p,b,\delta,\varepsilon}(n^6/d^4),
 \qquad
 \mathbb E\|F_2\|_2^2\le C_{p,b}\beta^4/d^3.                   \tag{12}
$$

Proof. Each X_s is N(0,r²) with 1/2≤r²<1. For a scalar X with this law put p_1=E[Xf(X)], p_2=E[(X²−r²)f(X)]. Exponential tilting shifts the mean to βr² and retains variance r². The removed tail is above εn in that tilted law, thus its first and second moments are O(n²e^{-C n²}) for some fixed C>0. Consequently
$$
 p_1=\beta r^2+O(ne^{-C n^2}),\qquad
 p_2=\beta^2r^4+O(n^2 e^{-C n^2}).                            \tag{13}
$$

For a pair with covariance c=c_{st}, the normalized untruncated product tilt has mean β(r²+c) in each marginal and unchanged covariance, with normalizer e^{β²c}. On the low region |c|≤d^{-δ}, each cutoff is at least εn/2 above that mean for large n, so
$$
 |\mathbb E f(X_s)f(X_t)-e^{\beta^2c}|
   \le 2e^{\beta^2c}e^{-C_1 n^2}.
$$
This holds for both signs of c. Since β²|c|→0 uniformly here, Taylor expansion through degree two yields
$$
 |c|\left|\mathbb E f(X_s)f(X_t)-1-\beta^2c-\frac{\beta^4}{2}c^2\right|
 \le C\beta^6 |c|^4+C|c|e^{-C_1n^2}.                         \tag{14}
$$
The bound follows from the scalar exponential Taylor remainder e^{|x|}|x|³/6.

For completeness the high-covariance terms remain controlled through the full entropy-scale range (9). The scalar second moment of the truncated weight is
$$
 \begin{aligned}
 \mathbb E f(X)^2
 &=e^{\beta^2 r^2}\Pr\{Y\le-\beta r^2+\varepsilon n\},
 \qquad Y\sim N(0,r^2),\\
 &\le\exp[(b^2/2+b\varepsilon)n^2],
 \end{aligned}
$$
using the Gaussian tail bound with negative threshold; ε<b/4 and r²≥1/2 guarantee negativity. Cauchy–Schwarz bounds every pair by this value, even for degenerate covariance. The high-region probability in (6), together with (9), makes its contribution (and all subtracted polynomial terms in (14)) exponentially small in n². Averaging (14) over s,t and invoking (6) with q=4 gives
$$
 \begin{aligned}
 \mathbb E\|F\|_2^2
 &=\mathbb E_{s,t} c\,\mathbb E f(X_s)f(X_t)\\
 &=\beta^2ar^2+\frac{\beta^4}{2}\mathbb E_{s,t} c^3
                            +O(\beta^6/d^4).
 \end{aligned}                                                   \tag{15}
$$
Here the exact signed expectation identities in (7) cancel the term E c. Only error bounds took absolute values.

The quadratic component in (11) is centered. For correlated jointly Gaussian X_s,X_t, the identity
$$
 \mathbb E[(X_s^2-r^2)(X_t^2-r^2)]=2c^2
$$
follows from the fourth moment formula; it also holds at degenerate covariance by continuity. Thus
$$
 \mathbb E\|F_2\|_2^2
 =\frac{\beta^4}{2}\mathbb E_{s,t}c^3=O(\beta^4/d^3).           \tag{16}
$$
Despite the signed c³, the left side is nonnegative. Also E〈G,F_2〉=0 by odd Gaussian moments.

We need the precise cross term with the truncated mixture. Gaussian conditional expectation gives
$$
 \mathbb E[X_t^2-r^2\mid X_s]
 =\frac{c^2}{r^4}(X_s^2-r^2).
$$
This follows by representing X_t=(c/r²)X_s plus an independent centered Gaussian of variance r²−c²/r² (possibly zero). Hence
$$
 \mathbb E\langle F,F_2\rangle
 =\frac{\beta^2p_2}{2r^4}\mathbb E_{s,t}c^3
 =\frac{\beta^4}{2}\mathbb E_{s,t}c^3+O(n^4 e^{-C n^2}d^{-3}).
                                                                    \tag{17}
$$
Directly E〈G,F〉=p₁ and E||G||²=m. Expand the squared residual F−βaG−F₂, using (13), (15)–(17), ma=r², and the vanishing linear-quadratic pairing. The β²ar² terms and the (β⁴/2)E c³ terms each cancel exactly to leading order with exponentially small truncation errors. The result is O(β⁶/d⁴)=O(n⁶/d⁴). This proves (12). ∎

## 4. Estimating the second component directly in the stabilizer gauge

A Euclidean estimate on F₂ alone would be too weak at the smaller odd-prime inradius. Instead we use the exact frame and finite Gaussian quadratic tails.

For any fixed H in \mathcal V_d put M_H=max_{s∈S}|〈v_s,H〉|. Equation (7) implies
$$
 H=a^{-1}\mathbb E_s v_s(\langle v_s,H\rangle+M_H),\qquad
 \|H\|_K\le M_H/a.                                            \tag{18}
$$
Indeed the added constant disappears since E v_s=0, all scalar weights are nonnegative, and their sum (uniform average) is M_H since E〈v_s,H〉=0. If M_H=0 then H=0 by the frame identity. This is a one-sided gauge bound valid without any symmetry assumption.

For t∈S set Y_t=\langle v_t,F_2(G)\rangle. This is a centered real Gaussian quadratic polynomial. Its L² square is the same for every t: the Clifford group is transitive on stabilizer projectors, F₂ is equivariant under its orthogonal conjugation action on the Gaussian space, and the law of G is invariant under each such orthogonal action. Applying (7) pointwise to F₂ and averaging,
$$
 \mathbb E_G |Y_t|^2=a\,\mathbb E_G\|F_2\|_2^2
       \le C a\beta^4/d^3                                    \tag{19}
$$
for every t. This use of transitivity is essential for a uniform maximum bound.

We recall an elementary dimension-free moment estimate for any centered quadratic polynomial Y in a standard real Gaussian vector of finite dimension:
$$
 (\mathbb E|Y|^q)^{1/q}\le C q\,(\mathbb E|Y|^2)^{1/2}
       \quad(q\ge2).                                        \tag{20}
$$
To prove it, diagonalize the real symmetric quadratic form, so Y=Σ λ_i(g_i²−1) with independent real standard normals. Its variance is 2Σ λ_i². From the exact chi-square exponential identity, log E e^{tY}≤C t² Σ λ_i² for |t|≤c/max_i |λ_i|, by expanding −log(1−2tλ_i) and cancelling the first term. Chernoff on both signs gives a tail ≤2 exp[−c min(u²/L²,u/L)], with L=(Σλ_i²)^{1/2} (we used max|λ_i|≤L). Integrating the tail gives the asserted CqL bound; if L=0 the result is trivial. This proves (20) without a hypercontractivity citation.

Take q=max{2,ceil(ln N)}. The elementary maximum inequality and (19)–(20) give
$$
 \mathbb E\max_t |Y_t|
 \le N^{1/q}\max_t(\mathbb E|Y_t|^q)^{1/q}
 \le C_p n^2\,a^{1/2}\beta^2 d^{-3/2}.
$$
By (18) and a∼d^-2,
$$
 \mathbb E\|F_2\|_K\le C_p n^2\beta^2/\sqrt d=o(1).            \tag{21}
$$
This converts a Euclidean second-order component, which is just at the inradius-forbidden scale, into an explicitly controlled positive-frame mixture. The estimate applies to both signs of F₂.

For the residual in (12), use (8):
$$
 \mathbb E\|\beta aG-F+F_2\|_K
 \le\sqrt{d(d^2-1)}
       (\mathbb E\|F-\beta aG-F_2\|_2^2)^{1/2}
 =O(n^3/\sqrt d)=o(1).                                       \tag{22}
$$
In particular the sign of the residual is immaterial in this last bound. Combining βaG=F−F₂+(βaG−F+F₂) with subadditivity, ||F||_K≤Z, (21) applied to −F₂ as permitted by (18), and (22), gives
$$
 \beta a\,\mathbb E\|G\|_K\le1+o(1).
$$
For each fixed b<b_* this yields limsup (n/d²)E||G||_K≤1/b. Let b increase to b_* after taking the n→∞ limit.

The matching lower bound uses only the vertex count (4). For fixed η>0 the scalar Gaussian union bound gives
$$
 \Pr(h_K(G)>(b_*+\eta)n)
 \le N e^{-(b_*+\eta)^2 n^2/(2r^2)}
 \le e^{-C_\eta n^2}.
$$
For G≠0, the pointwise inequality ||G||²≤||G||_K h_K(G) follows by pairing G with G/||G||_K∈K. On the complement of the rare event,
$$
 \mathbb E\|G\|_K\ge
 \frac{\mathbb E[\|G\|_2^2\mathbf1_{\{h_K(G)\le(b_*+\eta)n\}}]}
      {(b_*+\eta)n}.
$$
The numerator is m−o(m), using E||G||⁴=m(m+2) and Cauchy–Schwarz. Let η decrease to zero after the limit. We have proved the first assertion in (1):
$$
 \mathbb E\|G\|_K\sim d^2/(b_*n).                             \tag{23}
$$

## 5. Support, volume radius and typical direction

The usual Gaussian exponential maximum inequality gives E h_K(G)≤r√(2 ln N)=(1+o(1))b_*n, by (4). Let U be uniform on the Euclidean unit sphere and γ_m=E||G||₂∼d. Independence of Gaussian direction and radius gives E||U||_K=E||G||_K/γ_m. Radial polar coordinates, Jensen, and the classical Urysohn inequality (see [4] and the derivation in [2]) yield
$$
 \frac{\gamma_m}{\mathbb E\|G\|_K}
 \le \operatorname{vrad}(K)
 \le\frac{\mathbb E h_K(G)}{\gamma_m}
 \le\frac{r\sqrt{2\ln N}}{\gamma_m}.
$$
The lower bound is (E||U||_K^{-m})^{1/m}≥(E||U||_K)^{-1}; the upper is Urysohn and does not require a symmetric body. Equation (23) makes the two outer quantities asymptotic to b_*n/d, so E h_K(G)∼b_*n and the claimed volume radius follows. Apply the same bounds to the polar, whose gauge and support are swapped, to obtain
$$
 \frac{\gamma_m}{\mathbb E h_K(G)}
 \le\operatorname{vrad}(K^\circ)
 \le\frac{\mathbb E\|G\|_K}{\gamma_m},
$$
proving the remaining exact leading constant.

For typical directions, h_K(G) is r-Lipschitz, while the gauge is Lipschitz with constant ≤√[d(d²−1)] from (8) and subadditivity (bounding both signs). Gaussian Poincaré gives variances ≤r² and ≤d(d²−1), respectively. Their means grow as n and d²/n, so the relative variances tend to zero (for the latter O(n²/d)). The Gaussian length divided by d tends to one in probability. Hence the normalized support and gauge of U concentrate at the stated leading scales; taking reciprocals is legitimate because the limiting ratio is positive. The polar statements follow by exchanging the two functions.

## 6. Haar-induced magic typicality threshold

Define
$$
 k_*(d)=(\mathbb E\|G\|_K/d)^2.
$$
By (23) it is asymptotic to d²/(n² ln p). We prove the usual sharp fixed-relative-error transition using the general induced-state propositions of Aubrun–Szarek–Ye [4], not assuming that the qubit-only threshold statement of Liu–Liu already covers odd primes.

### 6.1 Direct small-environment lower estimate

Let W be the complex Wishart matrix formed from a d×k matrix of independent standard complex Gaussian entries, T=Tr W, ρ=W/T and H=(W−(T/d)I)/√k. The scalar linear form X_s=Tr(Hv_s) has exact transform
$$
 \ln\mathbb E e^{x X_s}=-k\ln\det(I-xv_s/\sqrt k)
 \le C x^2\quad(|x|\le c\sqrt k),
$$
by the logarithmic determinant expansion, ||v_s||∞,||v_s||₂≤1 and vanished trace. This holds uniformly in all k≥1. Chernoff with x proportional to min(y,√k) gives
$$
 \Pr(X_s>y)\le e^{-c'\min(y^2,y\sqrt k)}.
$$
Taking a union bound using (4), we find
$$
 h_K(H)\le C_p(n+n^2/\sqrt k)
 \quad\text{with probability tending to one, uniformly in }k\ge1.
                                                                    \tag{24}
$$
Here the threshold parameter dominates n² in the exponential bound for a suitably large C_p. Also T/(dk)→1 uniformly in k, since T has Gamma(dk,1) law. Write H as a sum normalized by √k of independent centered traceless column projectors U_i. Their covariance is the identity in the real traceless Hermitian space (standard complex Gaussian fourth moment), so E||H||²=m. As detailed in [5], or by expanding independent pair terms,
$$
 \operatorname{Var}(\|H\|_2^2)=
 k^{-1}\operatorname{Var}(\|U_1\|_2^2)+2(k-1)k^{-1}m
 =O(d^3/k+d^2).
$$
The last estimate follows from ||U_1||²=(1−1/d)||g||⁴, with ||g||² Gamma(d,1). Hence ||H||²/d²→1 in probability uniformly in k. The gauge/support inequality and ρ−I/d=(√k/T)H then give, with probability tending to one,
$$
 \|\rho-I/d\|_K
 \ge c_p\,\frac{d}{n\sqrt k+n^2}.
$$
For sufficiently small fixed c_p'>0 and k≤c_p'd²/n² the right-hand side exceeds one for large n. This proves magic with high probability throughout the small-k range, without using a Gaussian approximation.

### 6.2 General induced-state approximation near the threshold

The convex body K is full dimensional by (8) and is centered at zero in the traceless Hermitian space. For k≥c_p'd²/n², we have k/d→∞. ASY [4, Proposition 3.1] applies to every convex body containing zero in its interior, with uniform approximation constants depending only on d,k, and gives
$$
 \mathbb E\|\rho-I/d\|_K=(1+o(1))
  \frac{\mathbb E\|G\|_K}{d\sqrt k}
  =(1+o(1))\sqrt{k_*(d)/k}.                                   \tag{25}
$$
Their Proposition 3.3 applies to the uncentered stabilizer body within the density matrices. Its centered inradius is ≥1/√[d(d²−1)] by (8). Consequently for each fixed η>0, if M_k is the median of ||ρ−I/d||_K,
$$
 \Pr\left(\left|\|\rho-I/d\|_K-M_k\right|>\eta\right)
 \le C e^{-c k}+C e^{-c k\eta^2/d}.                            \tag{26}
$$
The exponent k/d tends to infinity faster than ln d throughout k≥c_p'd²/n². The gauge on a centered state is deterministically O(d^{3/2}) by (8) and its Hilbert–Schmidt norm ≤1. Thus expectation and median differ by o(1): split the absolute deviation at any fixed η, use (26) on the omitted event times the deterministic bound, then let η decrease to zero.

For k≥(1+ε)k_*(d), the mean in (25) is eventually bounded below one by a fixed gap, so (26) yields stabilizer membership with probability tending to one. For k≤(1−ε)k_*(d) but k≥c_p'd²/n², the reverse gap gives magic with probability tending to one. Smaller k were handled in 6.1. Replacing k_* by its asymptotically equivalent explicit expression in (23) preserves the fixed-relative-gap statements (use slightly smaller ε in the original bounds). This proves Theorem 2. In particular no assumption about the exact inradius beyond (8) and no independent approximation of the joint Gaussian coordinates X_s of a Wishart matrix is required.

## 7. References and scope

[1] Z. Liu and Z.-W. Liu, On the geometry, typicality, and detectability of quantum magic, arXiv:2609.03944v3, https://arxiv.org/html/2609.03944v3 . Theorems 1–3 concern multiqubit geometry and Haar-induced magic; the odd-prime comparison is an inradius comparison, not the present odd-prime typical-geometry theorem.
[2] Companion qubit exact Gaussian gauge, volume radius and magic threshold, January 2027, immutable repository version https://github.com/blakestone-x/math/blob/cc4c817e4bb851d3ce07da497f3b4a9b09bb7e03/Mathematical-Physics/LiuLiu-StabilizerPolytope-SharpGaussianGaugeVolumeRadius-MagicTypicalityExactLeadingThreshold-TruncatedExponentialTilt-20270102/paper.md . The present proof introduces the separate second-component gauge control needed for the worse MUB inradius scale.
[3] M. Zurel and J. Davis, Basis-independent stabilizerness and maximally noisy magic states, arXiv:2602.22336v1, https://arxiv.org/html/2602.22336v1 . Theorem 8 explicitly proves the exact inradius 1/√[p^n(p^{2n}−1)] for any number of odd-prime-dimensional qudits. We credit that result and derive only the elementary MUB lower bound as a self-contained input. Their spectral absolutely-stabilizer and Wigner-positive questions are distinct from our typical gauge.
[4] G. Aubrun, S. J. Szarek and D. Ye, Entanglement thresholds for random induced states, CPAM 67 (2014), 129–171, arXiv:1106.2264v3, https://arxiv.org/pdf/1106.2264v3 . Propositions 3.1 and 3.3 are the general convex-body approximation and concentration results, respectively, used for Theorem 2.
[5] Companion direct Wishart proof of qubit magic threshold and constructive mixture, immutable repository version https://github.com/blakestone-x/math/blob/e2cc47df550a4ad8b80b28cab802c57bcc40c67c/Mathematical-Physics/LiuLiu-StabilizerMagicTypicality-DirectWishartSharpThreshold-ConstructiveTruncatedStabilizerMixture-20270102/paper.md . Standard Wishart small-environment scalar and norm estimates recalled and adapted in Section 6.

All asymptotics are for a fixed prime local p and n→∞. We do not claim uniformity for p varying with n, an exact finite-n volume radius or gauge mean, the minimum/inradius, or a limiting critical-window law at k/k_*→1. The same second-component proof would reprove the earlier qubit leading constants using only the weaker mutually unbiased-basis ball; no novelty is claimed for that previously published subcase.

## Verification record
Three independent cold reconstructions (director, prior, discovery) checked the exact 27,990-byte mathematical core, including phase conventions and transitive frame, MUB sector ball, both covariance regions and signed second-chaos cancellation, uniform quadratic maximum frame bound, residual gauge and exact typical radii, and the full Haar-induced transition. All passed. Actual ASY primary [4] Proposition 3.1, Eq. (8), pp. 9–10 and Proposition 3.3 confirm uniform arbitrary-convex-body approximation as d,k/d→∞ and concentration exponent d² k r_in²η², which is at least order k/d here. Zurel–Davis actual Theorem 8 establishes the exact odd-prime inradius for every n and is fully credited. Fresh 09:40 UTC WRS 14,045 / AIRR 5,369 broad stabilizer-polytope/magic/geometry/gauge/volume/typicality screening and direct targeted current search found no fixed odd-prime n→∞ exact Gaussian gauge or Haar induced-state threshold. Nearest AIRR ARR-2026-3Q09MK2KR69VFBB5 actual abstract concerns single p-dimensional qudit, free sum of p+1 MUB simplices, exact finite-p volume/Mahler geometry and non-Wigner facets, not fixed p multi-qudit typicality. Director's own main 5ccbd1e9 broad complete stabilizer/odd-prime/Zurel–Davis paths found only our exact qubit parent. The exact integer diagnostic for p=3,5 and n=1,2 enumerated all Lagrangians (4,40,6,156 respectively) and verified the exact overlap law and first and second centered frame moments; all PASS. The diagnostic is not an asymptotic proof. No priority claim for inradius or the qubit subcase.
