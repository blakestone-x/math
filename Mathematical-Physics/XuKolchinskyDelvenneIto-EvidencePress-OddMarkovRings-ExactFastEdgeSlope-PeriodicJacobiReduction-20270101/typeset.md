# Exact fast-edge spectral slope for odd driven Markov rings: a periodic Jacobi reduction

Blake Stone — January 1, 2027

## Abstract

Xu, Kolchinsky, Delvenne and Ito (2025) proposed an affinity-rescaled analogue of the Karpelevich eigenvalue region for finite continuous-time Markov generators. Evidence Press's public November 2026 candidate manuscript established that universal containment fails for every odd bidirectional ring of at least five states at every positive affinity, and explicitly left open whether its dimer construction achieves the exact limiting slope of the possible spectral points near the fastest decay endpoint. We prove that it does, at every such odd dimension and every finite positive affinity. For \(n=2m+1\), \(m\ge2\), and fixed cycle affinity \(F>0\), the exact upper limiting slope in their normalized coordinates is
\[
 S_n(F)=\frac{\tanh(F/(2m))}{\tanh(F/(2n))}
                  \cot\frac{\pi}{2m}.
\]
The new upper bound follows from a compactness reduction at the spectral edge to a lower-degree periodic Jacobi discriminant. Real magnetic twists give the necessary inverse-discriminant conditions; the opposite non-Hermitian twist has spectrum in the closed right half-plane. A self-contained inverse construction of a periodic Jacobi matrix from the limiting polynomial, then a positive-eigenvector transform on the doubled ring, allows the thermodynamic sector theorem of Kolchinsky, Ohga and Ito to be used at dimension at most \(2m\). Consequently the previously constructed dimers are asymptotically optimal, even against all other positive rate configurations and all possible simultaneous degenerations. This is an exact local spectral result; the full global attainable affinity region and uniform lower-rate restrictions are not claimed.

## 1. Model, primary questions and statement

Let \(n\ge3\) and let \(Q\) be the row generator of a continuous-time nearest-neighbor walk on a cycle of \(n\) states. Indices are taken modulo \(n\); the two rates at site \(i\) are \(Q_{i,i+1}=p_i>0\) and \(Q_{i,i-1}=q_i>0\), with diagonal \(Q_{ii}=-(p_i+q_i)\). For \(n=3\) the two neighbors are still distinct. Define
\[
 r=\max_i(p_i+q_i)>0,\qquad
 F=\left|\log \prod_{i=1}^n p_i/q_i\right|,\qquad
 \beta_n(F)=\tanh(F/(2n)).
\]
Orientation can always be chosen so that the signed cycle affinity is \(F\). The stochastic normalization \(P=I+Q/r\) has nonnegative diagonal \(d_i\), positive forward and backward entries, row sums one and the same affinity. We shall use \(p_i,q_i\) for the normalized off-diagonal entries below; hence \(p_i+q_i+d_i=1\).

For a nonreal eigenvalue \(\lambda\) of \(Q\), write \(\nu=1+\lambda/r\), an eigenvalue of \(P\), and define its affinity-normalized coordinate
\[
 z=x+iy=\operatorname{Re}\nu+
                 i\,\operatorname{Im}\nu/\beta_n(F).
 \tag{1}
\]
We take the upper half-plane, \(y>0\). This is exactly the inverse map in Xu–Kolchinsky–Delvenne–Ito [1], Supplement Eq. (S3); the source proposes the full affine Karpelevich analogue. The Uhl–Seifert ellipse conjecture [2] itself is already proved by Kolchinsky–Ohga–Ito [3, Theorem 3, Eq. (8)], who also provide the stronger affinity-and-winding regions and their Farey convex hull. Their theorem is not a full characterization of achievable eigenvalues and does not give the sharp odd-ring limiting slope of [5].

The original public Evidence Press candidate [4] has already disproved the affine Karpelevich conjecture for general networks with \(n\ge4\). Its follow-up [5] classifies containment on bidirectional rings (positive for \(n=3\) or even \(n\), negative for odd \(n\ge5\)); these classifications and the explicit dimer counterexamples are **prior**. In Section 7.2, Eq. (46) of the follow-up, the authors define
\[
 S_n(F)=\limsup_{\substack{z=x+iy\to-1\\y>0}}
                         \frac{y}{1+x},
 \tag{2}
\]
over the normalized spectral points (1) of all positive rings at exactly the fixed affinity \(F\). Their Proposition 7, Eq. (47), proves for \(n=2m+1\) and \(m\ge2\)
\[
 \frac{\tanh(F/(2m))}{\beta_n(F)}
                       \cot\frac{\pi}{2m}
 \ \le S_n(F)\le\cot\frac{\pi}{2n}.
 \tag{3}
\]
Immediately after that proposition, they explicitly ask whether their construction gives the exact \(S_n(F)\); Section 8 again lists its determination as open. These statements were verified directly against the actual public manuscript [5], not merely its press summary.

**Theorem 1 (exact local slope).** For every integer \(m\ge2\), \(n=2m+1\), and every fixed \(0<F<\infty\), 
\[
 \boxed{S_n(F)=
 \frac{\tanh(F/(2m))}{\tanh(F/(2n))}
                        \cot\frac{\pi}{2m}.}
 \tag{4}
\]
Equivalently, for any sequence of positive \(n\)-rings of affinity \(F\) and nonreal stochastic eigenvalues \(\nu_j\to-1\),
\[
 \limsup_j\frac{|\operatorname{Im}\nu_j|}
                   {1+\operatorname{Re}\nu_j}
 \le\tanh(F/(2m))\cot\frac{\pi}{2m};
 \tag{5}
\]
this is sharp. Neither the rates nor their positive lower bounds need remain uniformly bounded after the stochastic normalization (except their automatic upper bound one). In particular there is no assumption on the relative speeds of the vanishing rates or on the limiting decomposition into communicating classes.

The substantive new conclusion is the upper bound (5); the construction realizing it is [5, Eqs. (15), (40)–(42)]. We recall that proof for completeness in Section 6. The argument relies on the thermodynamic sector bound of [3] as a theorem, as did [5] for its prior upper bound. Its current published/accepted status is immaterial to the logical dependency; the exact cited statement of [3] is given below. All other matrix steps are proved directly. The inverse-discriminant mechanism used here is classical in periodic Jacobi theory (e.g. [6, Example 2]), but the use of the limiting polynomial's smaller degree to bound the fastest odd-ring slope is distinct.

## 2. Three characteristic polynomials for the original ring

Fix \(n=2m+1\ge5\). Write \(P\) in stochastic normalization, with positive \(p_i,q_i\), nonnegative \(d_i\), and signed affinity \(F>0\). Define positive edge weights
\[
 a_i=\sqrt{p_i q_{i+1}},\qquad A=\prod_{i=1}^n a_i,
 \qquad c_F=\cosh(F/2)>1.
\]
Let \(S\) be the real symmetric matrix with diagonal \(d_i\) and entries \(S_{i,i+1}=S_{i+1,i}=a_i\), including the wrap edge. Put
\[
 D_P(u)=\frac{\det(I+S-uI)}{2A}-1 .
 \tag{6}
\]
This polynomial has degree \(n\) and leading coefficient \((-1)^n/(2A)\). Several properties of its level sets, not just of its zeros, are crucial.

**Lemma 2.** The following statements hold for each such \(P\).

(i) Every eigenvalue of \(S\) lies strictly between \(-1\) and \(1\).

(ii) For every \(t\in[-1,1]\), all the \(n\) roots, counting multiplicity, of \(D_P(u)=t\) are real and nonnegative.

(iii) The eigenvalues \(u=1+\nu\) of \(I+P\), equivalently shifted eigenvalues of \(P\), are the roots of \(D_P(u)=-c_F\).

(iv) All the roots of \(D_P(u)=c_F\) lie in the closed right half-plane. In particular \(D_P(0)\ge c_F\).

*Proof.* For any real vector \(v\), the arithmetic-geometric mean inequality on each edge gives
\[
 \begin{split}
 |\langle v,Sv\rangle|
 &\le \sum_i d_i v_i^2+
                     2\sum_i a_i|v_i v_{i+1}|\\
 &\le \sum_i d_i v_i^2+
                     \sum_i(p_i v_i^2+q_{i+1}v_{i+1}^2)
 =\|v\|_2^2.
 \end{split}
 \tag{7}
\]
Equality for a nonzero vector would require \(\sqrt{p_i}|v_i|=\sqrt{q_{i+1}}|v_{i+1}|\) on every edge. All entries of its absolute value would then be positive by connectivity, and multiplying the equalities around the ring would force \(\prod p_i/\prod q_i=1\), contrary to \(F>0\). Compactness of the unit sphere gives strictness in (i).

To compute determinants, observe that all nonzero terms in a cyclic nearest-neighbor determinant are products of diagonal entries and disjoint transpositions (matchings), except the two permutations traversing the full ring in the two directions. This is because a simple cycle of length at least three in the undirected ring must be the entire ring. A transposition uses the product \(p_i q_{i+1}=a_i^2\); the two full-cycle products for \(P\) have sum
\[
 \prod_i p_i+\prod_i q_i=2A c_F .
 \tag{8}
\]
In the determinant with *positive* ring off-diagonal entries, the two \(n\)-cycle permutations have sign \((-1)^{n-1}=+1\), since \(n\) is odd. Thus they contribute \(2A\) for \(I+S-uI\), and \(2A c_F\) for \(I+P-uI\). All other terms coincide. Consequently
\[
 \det(I+P-uI)=2A(D_P(u)+c_F),
 \tag{9}
\]
which proves (iii).

Now introduce a Hermitian magnetic twist \(S_\theta\) of \(S\), replacing the final off-diagonal pair by \(a_n e^{i\theta}\) and \(a_n e^{-i\theta}\), in the two directions. The matching terms remain unchanged, the cycle term is \(2A\cos\theta\), and therefore
\[
 \det(I+S_\theta-uI)=2A(D_P(u)+\cos\theta).
 \tag{10}
\]
The Hermitian matrix has \(|\langle v,S_\theta v\rangle|\le \langle |v|,S|v|\rangle\le\|v\|^2\) by (7), also for complex \(v\). Its shifted eigenvalues are real nonnegative. As \(-\cos\theta\) ranges over \([-1,1]\), this proves (ii).

Finally let \(K=I+\operatorname{diag}(d_i)-P_{\mathrm{off}}\), where \(P_{\mathrm{off}}\) has exactly the off-diagonal entries of \(P\). The diagonal terms and transpositions are the same as before, but the odd full-cycle products change sign. Hence
\[
 \det(K-uI)=2A(D_P(u)-c_F).
 \tag{11}
\]
The diagonal of \(K\) is \(1+d_i\), and the sum of the magnitudes of its off-diagonal entries in row \(i\) is \(1-d_i\). Every Gershgorin disk lies in the closed right half-plane, proving (iv)'s root statement. Since \(K\) is real, its real eigenvalues are nonnegative and its nonreal eigenvalues come in conjugate pairs. Its determinant is thus nonnegative. Evaluating (11) at zero gives the last assertion. \(\square\)

The sign of the opposite level in (11) is essential. Merely knowing that the polynomial has real magnetic level sets would not give the nonnegative shift in the reduced process.

## 3. Blow-up of the discriminant at the fastest endpoint

Consider any sequence \(P_j\) of the normalized odd rings of affinity \(F\) with nonreal upper-half-plane eigenvalues \(\nu_j\to-1\). Put
\[
 w_j=1+\nu_j,\qquad \rho_j=|w_j|,\qquad
 \zeta_j=w_j/\rho_j .
\]
Here \(\operatorname{Re}w_j>0\), since a nonreal eigenvalue of a stochastic matrix lies in the unit disk. Passing to a subsequence, we may assume \(\zeta_j\to\zeta=e^{i\phi}\) for \(0\le\phi\le\pi/2\). If \(\phi=0\), the ratio in (5) tends to zero and there is nothing to prove. Hence suppose \(\phi>0\). This includes a possible infinite limiting slope, \(\phi=\pi/2\), which the following argument will rule out.

Let \(S_j\) be the symmetric matrix above, let \(s_{1,j},\ldots,s_{n,j}\) be its ordered eigenvalues, and put \(\delta_{i,j}=1+s_{i,j}>0\) by Lemma 2(i). All entries of \(S_j\) are in \([0,1]\); by compactness pass to a convergent subsequence. Denote its limit by \(S_\infty\), a symmetric nonnegative matrix with spectral radius at most one.

**Lemma 3 (at most \(m\) low factors).** The multiplicity of the eigenvalue \(-1\) of \(S_\infty\) is at most \(m=\lfloor n/2\rfloor\).

*Proof.* The connected components of the graph of positive off-diagonal entries yield a block decomposition. A connected block of size at least two is an irreducible nonnegative real matrix. If it contains the eigenvalue \(-1\), its Perron eigenvalue must be \(1\) because its spectral radius is at most one. The irreducible Perron-Frobenius theorem states that peripheral eigenvalues have algebraic multiplicity one (and a negative peripheral eigenvalue requires period two). In particular a block contributes at most one such eigenvalue. Single-vertex blocks consist of nonnegative diagonal entries, so none contributes. There can be at most \(\lfloor n/2\rfloor=m\) contributing blocks. \(\square\)

There is a further subtlety: not all \(\delta_{i,j}\to0\) are necessarily of order \(\rho_j\). To allow all smaller and larger scales, pass to another subsequence on which each of the finitely many ratios \(b_{i,j}=\delta_{i,j}/\rho_j\) converges in \([0,\infty]\). Relabel them so that \(b_{i,j}\to b_i<\infty\) for \(1\le i\le k\), while \(b_{i,j}\to+\infty\) for \(i>k\). Every finite-ratio eigenvalue contributes an eigenvalue \(-1\) to \(S_\infty\) by ordinary continuous dependence of the eigenvalues of symmetric matrices. Therefore \(k\le m\), regardless of how many other eigenvalues approach \(-1\) more slowly.

By (6),
\[
 D_{P_j}(\rho_j u)+1
 =C_j\,\prod_{i=1}^k(b_{i,j}-u)
             \prod_{i=k+1}^n(1-u/b_{i,j}),\qquad
 C_j=\frac{\rho_j^k\prod_{i=k+1}^n\delta_{i,j}}{2A_j}>0.
 \tag{12}
\]
At \(u=\zeta_j\), this equals \(1-c_F\) by Lemma 2(iii). Each factor in the first product tends to a nonzero number, because \(\operatorname{Im}\zeta>0\), and the second product tends to one. Taking absolute values in (12) gives
\[
 C_j\longrightarrow C=
 \frac{c_F-1}{|\prod_{i=1}^k(b_i-\zeta)|}\in(0,\infty).
 \tag{13}
\]
Thus (12) converges locally uniformly in \(u\in\mathbb C\), including derivatives, to a real polynomial plus one:
\[
 D_{P_j}(\rho_j u)\longrightarrow
             D(u)=C\prod_{i=1}^k(b_i-u)-1.
 \tag{14}
\]
This is the compactness step; it is not a formal first-order perturbation in the vanishing rates. All relative rate scales have passed through (12).

By evaluating at \(\zeta_j\), we get \(D(\zeta)=-c_F\). If \(k=0\), (14) is the constant \(C-1>-1\), impossible. If \(k=1\), a real linear polynomial cannot take the real value \(-c_F\) at the nonreal point \(\zeta\). Thus
\[
 2\le k\le m,\qquad
 \deg D=k,\qquad \text{leading coefficient }(-1)^k C.
 \tag{15}
\]
Also the following two properties of the original level sets are inherited:
\[
 \begin{array}{ll}
 (a)&\text{Every root of }D(u)=t,\quad -1\le t\le1,
       \text{ is real and nonnegative};\\
 (b)&\text{Every root of }D(u)=c_F
       \text{ has nonnegative real part}.
 \end{array}
 \tag{16}
\]
For clarity, for each fixed \(t\) a small circle about any root of the limit, containing no other distinct root, has a positive uniform minimum of \(|D-t|\) on its boundary. Local uniform convergence and Rouché's theorem give roots of \(D_{P_j}(\rho_j u)=t\) tending to the indicated root, with the correct multiplicity. Scaling by the positive \(\rho_j\) preserves real nonnegativity and the right half-plane. Lemma 2(ii),(iv) thus prove (16), also if a level has multiple roots. This applies for every fixed level under discussion and needs no additional subsequences depending on \(t\).

It remains to turn the real polynomial (14) with (15)–(16) into a genuine smaller periodic spectral problem. We next give the finite inverse-discriminant construction needed for that purpose.

## 4. An exact periodic inverse-discriminant lemma

The following classical characterization is related to [6, Example 2], which states the inverse spectral realization of a polynomial with real roots at levels \(\pm1\). We prove the finite version we use, including the degree and signs, so no extra minimal-period or gap-opening hypothesis is required.

**Lemma 4 (negative-hopping discriminant realization).** Let \(k\ge2\) and let \(D\) be a real polynomial of degree \(k\) with leading coefficient \((-1)^k C\), \(C>0\). Suppose all roots of \(D(u)=t\) are real for every \(t\in[-1,1]\). There are real diagonal coefficients \(b_1,\ldots,b_k\) and strictly positive edge coefficients \(a_1,\ldots,a_k\), of period \(k\), with
\[
 \prod_{j=1}^k a_j=\frac1{2C}=A_*,
\]
such that the negative-hopping periodic Jacobi matrix with twist \(\theta\) has characteristic equation
\[
 \det(K_\theta-uI)=2A_*(D(u)-\cos\theta).
 \tag{17}
\]
For \(k=2\) the usual periodic two-site fiber has two links between its sites, one crossing the seam: both are included in (17). For complex \(\theta\) the two seam weights are \(e^{i\theta}\) and \(e^{-i\theta}\), and (17) continues algebraically. In particular the level \(+\cosh(kf)\) is the periodic tilted fiber with each forward off-diagonal weight multiplied by \(e^f\), each backward one by \(e^{-f}\). The level \(-\cosh(kf)\) is the antiperiodic tilted fiber (the seam has an extra minus sign in both orientations).

*Proof.* It is convenient to construct a positive-hopping Jacobi model first. Define the monic polynomial
\[
 H(u)=(-1)^k\,2A_*D(u).
 \tag{18}
\]
Its roots at level zero are all simple: if a root of multiplicity at least two occurred at a level strictly inside \((-2A_*,2A_*)\), a sufficiently small change of the real level in one of the two directions would create nonreal roots locally (from the first nonzero derivative, or a small Rouché circle around the multiple root). This contradicts the real-root hypothesis at every intervening level. Thus \(H\) has \(k\) distinct real zeros. Its derivative has exactly one zero in each successive interval between them, giving \(k-1\) distinct critical points
\[
 \mu_1<\cdots<\mu_{k-1}.
\]
The real-root condition at both endpoint levels implies \(|H(\mu_i)|\ge2A_*\). Indeed each critical point is a local maximum or minimum. Since the derivative has no other zeros, there are exactly \(k\) intervals of strict monotonicity (including the two outer intervals). A level strictly between \(-2A_*\) and \(2A_*\) on the wrong side of an interior extremum would not meet one or both of its adjacent monotonic intervals, and would give fewer than \(k\) real roots counting multiplicity, since it can be chosen different from all critical values. This is impossible. Equality at an extremum is allowed.

Put \(L(u)=\prod_{i=1}^{k-1}(u-\mu_i)\), a monic real polynomial. Because the extremum signs of the monic \(H\) alternate, starting with sign \((-1)^{k-1}\) at \(\mu_1\), they are opposite to the derivative signs of \(L\) at corresponding \(\mu_i\). Therefore
\[
 B_i=-\frac{H(\mu_i)}{L'(\mu_i)}>0,\qquad
 B_i\ge \frac{2A_*}{|L'(\mu_i)|}.
\]
Choose positive numbers \(x_i,y_i\) satisfying
\[
 x_i+y_i=B_i,\qquad
 x_i y_i=\frac{A_*^2}{L'(\mu_i)^2}.
 \tag{19}
\]
They are the two roots of a quadratic polynomial with positive sum and product and nonnegative discriminant; closed gaps simply give two equal roots. Any choice of which root is \(x_i\) is permitted.

Let \(X=\sum_i x_i>0\), and give the points \(\mu_i\) probability weights \(\pi_i=x_i/X>0\). Applying orthogonalization to the polynomials \(1,u,\ldots,u^{k-2}\) in the measure \(\sum_i\pi_i\delta_{\mu_i}\) realizes multiplication by \(u\) as a real symmetric tridiagonal matrix \(J_0\) of size \(k-1\) with strictly positive subdiagonals. To check this standard elementary step, the polynomials of degree below \(k-1\) are linearly independent on these \(k-1\) distinct points; choose positive leading coefficients in Gram-Schmidt. Multiplication by \(u\) is symmetric, increases degree by at most one and has the positive off-diagonal coefficient equal to the ratio of successive positive leading coefficients. The order-\((k-1)\) characteristic polynomial of this multiplication operator is \(L\), and the first endpoint's spectral weight at \(\mu_i\) is exactly \(\pi_i\), since the first basis polynomial is one. Let \(b_{\mathrm{int}}>0\) be the product of its \(k-2\) positive subdiagonals, with \(b_{\mathrm{int}}=1\) if \(k=2\).

Write \(f_i,g_i\) for the first and last entries of a unit eigenvector of \(J_0\) at \(\mu_i\). The off-diagonal endpoint resolvent cofactor for the tridiagonal matrix is
\[
 [(uI-J_0)^{-1}]_{1,k-1}=\frac{b_{\mathrm{int}}}{L(u)}.
\]
For \(k=2\) both indices are one and this is also true. Taking residues at the simple \(\mu_i\) gives \(f_i g_i=b_{\mathrm{int}}/L'(\mu_i)\); hence the last endpoint weights satisfy
\[
 \pi_i'=g_i^2=\frac{b_{\mathrm{int}}^2}
                           {\pi_i L'(\mu_i)^2}.
 \tag{20}
\]

Attach one additional vertex to the two endpoints of this chain, using respective positive link magnitudes \(\ell=\sqrt X\) and \(r_*=A_*/(\ell b_{\mathrm{int}})\). Its last diagonal coefficient \(b_*\in\mathbb R\) will be determined below. Take the seam phase on the second link. This gives a cyclic matrix \(J_\theta\) with positive hopping (apart from the seam phases). For \(k=2\) the two endpoint links combine into a single matrix entry \(\ell+r_*e^{i\theta}\) and its counterpart \(\ell+r_*e^{-i\theta}\); no link is discarded. The product of all the edge coefficients in the period is \(A_*\). The ordinary block determinant/Schur identity, first away from the \(\mu_i\) and then polynomially, gives
\[
 \begin{split}
 \det(uI-J_\theta)
   &=H_0(u)-2A_*\cos\theta,\\
 H_0(u)
   &=(u-b_*)L(u)
     -L(u)\sum_i\frac{\ell^2\pi_i+r_*^2\pi_i'}{u-\mu_i}.
 \end{split}
 \tag{21}
\]
Indeed the cross-endpoint resolvent has the cofactor shown above, and the two seam terms add. The formula holds for \(k=2\) also by a two-by-two determinant. By (19)–(20),
\[
 \ell^2\pi_i=x_i,\qquad
 r_*^2\pi_i'=\frac{A_*^2}{x_i L'(\mu_i)^2}=y_i.
\]
Thus \(H_0(\mu_i)=-(x_i+y_i)L'(\mu_i)=H(\mu_i)\). Choose \(b_*\) to make the coefficient of \(u^{k-1}\) in the monic \(H_0\) equal that of \(H\); it can be chosen uniquely because that coefficient in (21) is the coefficient of \(u^{k-2}\) in \(L\) minus \(b_*\). Then \(H_0-H\) has degree at most \(k-2\) and vanishes at the \(k-1\) distinct \(\mu_i\), so \(H_0\equiv H\).

Finally replace all the positive edge coefficients by negative hopping in the matrix, leaving their magnitudes unchanged. The alternating sign conjugation around the path shows that its positive-hopping seam phase is shifted by \(k\pi\): the negative-hopping \(K_\theta\) is similar to \(J_{\theta+k\pi}\) by a diagonal \(\pm1\) matrix. Thus (18) and (21) yield
\[
 \det(K_\theta-uI)
 =(-1)^k[H(u)-2A_*\cos(\theta+k\pi)]
 =2A_*(D(u)-\cos\theta),
\]
proving (17) and the period-\(k\) realization. The identity is Laurent-polynomial in \(e^{i\theta}\) and remains valid for complex phases. Distributing a tilt \(e^f\) on all forward edges and \(e^{-f}\) on the backward edges is a diagonal similarity of the seam-only twist with \(e^{i\theta}=e^{kf}\). For a two-site fiber this follows equally by combining its two distinct links, or by performing the diagonal similarity on the periodic chain before taking the fiber. Antiperiodicity multiplies the seam factor by \(-1\) in both directions, changing \(\cosh(kf)\) to its negative. This proves the final statements. \(\square\)

## 5. Applying the sector theorem after doubling the effective period

Apply Lemma 4 to the actual limiting polynomial \(D\) from (14)–(16). Let \(f=F/(2k)>0\), let the diagonal and positive hopping magnitudes from the lemma be extended periodically with period \(k\) to a cycle of \(2k\) vertices, and form the real matrix \(\mathcal K\) on this doubled cycle with negative nearest-neighbor entries
\[
 \mathcal K_{i,i+1}=-a_i e^f,\qquad
 \mathcal K_{i+1,i}=-a_i e^{-f},
\]
and the prescribed period-\(k\) real diagonal. Because \(k\ge2\), the doubled cycle has at least four vertices, so the two neighbors of every vertex are distinct and these are ordinary matrix entries. A period-two coefficient sequence is thus fully allowed. Its decomposition under the shift by \(k\) vertices is the direct sum of the \(k\)-periodic and \(k\)-antiperiodic fibers of Lemma 4. Their characteristic equations are respectively
\[
 D(u)=+\cosh(kf)=+c_F,\qquad
 D(u)=-\cosh(kf)=-c_F .
 \tag{22}
\]
In particular the nonreal \(\zeta\) from Section 3 belongs to the antiperiodic spectral multiset.

Let \(\kappa\) denote the eigenvalue of \(\mathcal K\) with smallest real part. More precisely, choose a real \(M\) sufficiently large that \(B=M I-\mathcal K\) is entrywise nonnegative. It has positive entries in both directions of the connected ring and can be chosen with positive diagonal. The irreducible Perron-Frobenius theorem gives a simple spectral radius \(\rho(B)\) with a strictly positive right eigenvector \(h\); all eigenvalues of \(B\) have real parts at most \(\rho(B)\). Therefore \(\kappa=M-\rho(B)\) is real, and has smallest real part in the spectrum of \(\mathcal K\). The shift by \(k\) vertices commutes with \(B\) and sends \(h\) to a positive eigenvector at the same simple eigenvalue. Since this shift has order two, proportionality and positivity give that it fixes \(h\). Hence \(\kappa\) belongs to the periodic, not the antiperiodic, fiber. By (16)(b) and (22),
\[
 \kappa\ge0.
 \tag{23}
\]

Use the positive diagonal matrix \(H_h=\operatorname{diag}(h_i)\) to define
\[
 \widetilde Q=-H_h^{-1}\mathcal K H_h+\kappa I .
 \tag{24}
\]
It has strictly positive off-diagonal nearest-neighbor rates and zero row sums by \(\mathcal K h=\kappa h\), so it is the generator of a genuine irreducible continuous-time walk on the doubled positive bidirectional ring. Its forward-to-backward rate product around the ring is unchanged by the diagonal similarity (the ratios of \(h\)'s telescope):
\[
 \log\prod_{i=1}^{2k}
 \frac{a_i e^f h_{i+1}/h_i}
      {a_i e^{-f}h_i/h_{i+1}}
 =4kf=2F.
 \tag{25}
\]
Here indices in the denominator refer to the reverse rate of that same bond; this product is identical to the product of clockwise/anticlockwise rates over vertices, since the reverse orientations give the same collection of entries. The off-diagonal entries of \(\widetilde Q\) depend on the limiting polynomial, but there is no requirement of uniform escape rates or bounded rate ratios for the thermodynamic sector theorem.

We now use precisely the known sector result of [3, Theorem 3 with \(\tau=1\), Table I]. For any unicyclic bidirectional ring of length \(N\ge3\) and absolute affinity \(F_0>0\), any nonreal eigenvalue \(\lambda\) of its generator satisfies
\[
 \frac{|\operatorname{Im}\lambda|}{-\operatorname{Re}\lambda}
 \le \tanh(F_0/(2N))\cot(\pi/N).
 \tag{26}
\]
In fact their theorem gives the stronger winding-index version with the cotangent of \(\pi\omega/N\); using the smallest possible positive \(\omega=1\) gives (26). The source theorem applies without constant rates and is established for the ordinary finite-ring generators being used in (24). Two-edge backtracking cycles have zero affinity; the unique nonzero-affinity simple cycle of the doubled ring has length \(2k\). The claim can also be read directly from the topology-dependent slow-decay bound in Table I.

The eigenvalue \(\lambda=\kappa-\zeta\) of \(\widetilde Q\) is nonreal, with strictly negative real part by irreducibility. Applying (26) at \(N=2k\), \(F_0=2F\), gives
\[
 \frac{|\operatorname{Im}\zeta|}{\operatorname{Re}\zeta}
 \le
 \frac{|\operatorname{Im}\zeta|}{\operatorname{Re}\zeta-\kappa}
 \le\tanh(F/(2k))\cot(\pi/(2k)).
 \tag{27}
\]
The first comparison uses (23); the positivity of \(\operatorname{Re}\zeta-\kappa\) follows from the strictly negative real part of the nonreal generator eigenvalue. Thus an initially possible limit \(\phi=\pi/2\) is ruled out. The nonnegative periodic shift \(\kappa\) can only strengthen the sector bound.

For fixed \(F>0\), the function
\[
 k\longmapsto \tanh(F/(2k))\cot(\pi/(2k)),\quad k\ge2,
\]
is strictly increasing. For example set \(x=1/k\in(0,1/2]\); the logarithmic derivative of \(\tanh(Fx/2)/\tan(\pi x/2)\) is
\[
 \frac{F}{\sinh(Fx)}-\frac{\pi}{\sin(\pi x)}<0,
\]
since \(\sinh(Fx)>Fx\) and \(0<\sin(\pi x)<\pi x\). Since \(k\le m\), (27) is at most its value at \(m\).

This bounds every subsequential positive limiting angle of \(w_j\), and zero angle was harmless. Given any sequence whose slope limsup exceeds the right-hand side of (5), choose a subsequence realizing that excess (including possible divergence), and then the compact subsequences in Section 3. Its limiting angle would violate (27), a contradiction. Thus (5) holds for all sequences. Division by \(\beta_n(F)\) converts it exactly to the upper bound for \(S_n(F)\) asserted in (4).

## 6. Matching dimer lower bound, credited to Evidence Press

The following is the explicit construction of [5, Eq. (15) and Section 6, Eqs. (40)–(42)]. It is included to show attainment at exactly the fixed prescribed affinity and to make the conclusion self-contained except for sector theorem (26).

Use the clockwise ordering
\[
 c,a_1,b_1,a_2,b_2,\ldots,a_m,b_m .
\]
For a small \(\varepsilon>0\) and \(0<h<1\), set the normalized clockwise probabilities
\[
 \begin{split}
 p_c&=1/2,\qquad p_{a_1}=1-2\varepsilon(1-h),\\
 p_{a_j}&=1-\varepsilon(1-h)\quad(2\le j\le m),\\
 p_{b_j}&=\varepsilon(1+h)\quad(1\le j<m),\\
 p_{b_m}&=2\varepsilon(1+h).
 \end{split}
 \tag{28}
\]
The anticlockwise probabilities are \(1-p_i\), and the stochastic diagonal is zero. For sufficiently small \(\varepsilon\) all rates are positive. The maximum escape rate for \(Q=P-I\) is one. Formula (28) defines the positive rings of [5], not a new lower-bound construction.

The signed affinity \(\sum_i\log[p_i/(1-p_i)]\) is an analytic function of \((\varepsilon,h)\) at \(\varepsilon=0\) after cancellation of the \(m\) singular factors \(1/\varepsilon\) and the \(m\) factors \(\varepsilon\); the additional two factors \(2\) from the end links cancel. It extends to \(m\log[(1+h)/(1-h)]\) at zero. Thus for the fixed target \(F>0\) the analytic implicit-function theorem gives a choice
\[
 h_\varepsilon=h_0+O(\varepsilon),\qquad
 h_0=\tanh(F/(2m)),
 \tag{29}
\]
making the signed affinity exactly \(F\), because the derivative at \((0,h_0)\) in \(h\) is \(2m/(1-h_0^2)>0\).

Here is an elementary verification of its first-order complex eigenvalue. At \(\varepsilon=0\), the stochastic matrix swaps each pair \(a_j,b_j\), and the extra vertex \(c\) jumps with probability \(1/2\) to each of \(a_1,b_m\); it is transient. Its eigenvalue \(-1\) has semisimple multiplicity \(m\): the matrix is block triangular with a one-by-one zero block at \(c\) and \(m\) two-by-two swaps, and \(-1\) is separate from zero and one. A right eigenvector in that eigenspace has coordinates
\[
 u(a_j)=v_j,\quad u(b_j)=-v_j,\quad
 u(c)=(v_m-v_1)/2 ,
\]
while the coordinate functional on the eigenspace given by \((u(a_j)-u(b_j))/2\) is a left eigenvector at \(-1\) on the full space. These give dual right and left coordinates. Differentiating (28) and applying these coordinate functionals to the right eigenvectors produces the first-order compressed matrix
\[
 (B_h v)_j
 =v_j-\frac{1-h}{2}v_{j-1}-\frac{1+h}{2}v_{j+1},
 \qquad v_0=-v_m,\quad v_{m+1}=-v_1.
 \tag{30}
\]
For \(2\le j\le m-1\), this follows by subtracting the \(b_j\) derivative from the \(a_j\) derivative and dividing by two. At \(j=1\), the factor two and the transient coordinate \((v_m-v_1)/2\) yield the indicated sign on \(v_0\); at \(j=m\), the other factor two gives the sign of \(v_{m+1}\). The formula retains both terms at \(m=2\), when the two neighbors in the period-two quotient are the same coordinate with distinct wrap signs.

The antiperiodic Fourier vectors \(v_j=e^{ij\theta}\) with \(\theta=(2l+1)\pi/m\), \(0\le l<m\), diagonalize (30), with eigenvalues \(1-\cos\theta-i h\sin\theta\). At \(h=h_0>0\) they are distinct since the map \(\theta\mapsto\cos\theta+i h_0\sin\theta\) is injective on the unit circle. In particular the eigenvalue with positive imaginary part corresponding to \(\theta=2\pi-\pi/m\) is
\[
 \mu=1-\cos(\pi/m)+i h_0\sin(\pi/m).
\]
Since \(P(0,h)\) is independent of \(h\), the first derivative of \(P(\varepsilon,h_\varepsilon)\) at zero is precisely the one computed at \(h_0\). In the direct sum of the \(-1\) eigenspace and its invariant complement, put \(\nu=-1+\varepsilon u\). The complementary block is invertible near \(\nu=-1\). The usual Schur complement divided by \(\varepsilon\) is \(uI-B_{h_0}+O(\varepsilon)\), analytic in \((u,\varepsilon)\). Its determinant has a simple root at \((\mu,0)\), giving an analytic nearby root by the implicit-function theorem:
\[
 \nu_\varepsilon=-1+
       \varepsilon(1-\cos(\pi/m)+i h_0\sin(\pi/m))
       +O(\varepsilon^2).
 \tag{31}
\]
Passing to the affine normalized coordinate (1),
\[
 \lim_{\varepsilon\downarrow0}
 \frac{y_\varepsilon}{1+x_\varepsilon}
 =\frac{h_0}{\beta_n(F)}
           \frac{\sin(\pi/m)}{1-\cos(\pi/m)}
 =\frac{\tanh(F/(2m))}{\beta_n(F)}
                      \cot\frac{\pi}{2m}.
 \tag{32}
\]
This reproduces the lower bound from [5]. Combining with the new universal upper bound in Section 5 completes Theorem 1.

## 7. Consequences and boundaries of the theorem

The sharp angular slope is a dimension-and-affinity dependent **local** statement at the spectral endpoint, not just a single constructed sequence. Equivalently for every \(\eta>0\) there is a radius \(\delta>0\) (depending on \(n,F,\eta\)) such that every nonreal eigenvalue of every positive normalized odd ring of affinity \(F\) with \(0<|1+\nu|<\delta\) has
\[
 \frac{|\operatorname{Im}\nu|}{1+\operatorname{Re}\nu}
 \le \tanh(F/(2m))\cot\frac{\pi}{2m}+\eta .
\]
This is the uniform version of (5), by the same sequence contradiction. No explicit finite radius or uniform-in-affinity radius is claimed; the theorem first holds for each fixed \(0<F<\infty\).

The exact normalized slope excess over the Karpelevich boundary slope \(\cot(\pi/(2m))\) of [5, Lemma 4] is therefore
\[
 \frac{\tanh(F/(2m))}{\tanh(F/(2n))}.
\]
It tends to \(n/m=2+1/m\) as \(F\downarrow0\), and decreases to one as \(F\to\infty\). The first limit is the weak-affinity local *slope* limit, not a uniform global spectral convergence statement. These values were lower estimates in [5]; they are now exact at the local endpoint. The ratio is decreasing in \(F\), since the derivative of \(\log \tanh(aF)\) equals \(2a/\sinh(2aF)\), which decreases as \(a>0\) increases at fixed \(F\). The limiting numerical inference concerns possible stochastic relaxation eigenvalues, not a laboratory measurement.

For the first nontrivial case \(n=5\), the exact slope is
\[
 S_5(F)=\frac{\tanh(F/4)}{\tanh(F/10)}.
\]
The proof works uniformly as an exact theorem in every odd dimension \(n\ge5\), not merely \(n=5\); no numerical optimization or genericity of vanishing rates enters. The principal new mechanism is the compact reduction in Section 3, which replaces a potentially arbitrarily multiscale near-\(-1\) degeneration by a polynomial with degree at most half the original ring. The reflected level (11) is what makes the doubled reduced ring a genuine Markov generator after a nonnegative shift (24). Without that level-set property, formal reduction to a smaller polynomial would not justify a thermodynamic sector estimate.

The theorem does not determine the full attainable spectral region at fixed affinity, the largest global violation, optimal finite-distance gaps, or the effect of a prescribed positive lower bound on every rate. It uses exactly the single-cycle positive bidirectional nearest-neighbor model, not multicyclic networks. The earlier parity classification and the Uhl–Seifert ellipse proof remain fully credited to their sources. The periodic inverse construction is included as a classical ingredient, not claimed as a new general inverse-spectral theorem.

## References and direct scope

[1] G.-H. Xu, A. Kolchinsky, J.-C. Delvenne, S. Ito, *Thermodynamic Geometric Constraint on the Spectrum of Markov Rate Matrices*, Physical Review Letters **135**, 257102 (2025), DOI 10.1103/z4t2-18cx, https://arxiv.org/abs/2507.08938 . Direct PDF p. 5 and Supplement Eq. (S3) state the full affine Karpelevich question; Supplement Fig. S1 reports numerical evidence for ring instances.

[2] M. Uhl, U. Seifert, *Affinity-dependent bound on the spectrum of stochastic matrices*, Journal of Physics A **52**, 405002 (2019), https://arxiv.org/abs/1907.04260 . The ellipse conjecture of this paper, already proved by [3], is not the contribution of this manuscript.

[3] A. Kolchinsky, N. Ohga, S. Ito, *Cycle affinity and winding localize eigenvalues of Markov generators*, https://arxiv.org/abs/2605.15884 . Direct actual Theorem 3, \(\tau=1\), and Table I give the topology-dependent slow-decay sector bound used in (26); Eq. (8) proves the Uhl–Seifert ellipse, and Theorem 5 gives the vertically scaled convex hull of the Farey vertices, explicitly weaker than the exact Karpelevich region in the irreversible limit. This paper supplies the general sector theorem, not the near-fast-edge smaller-ring reduction here.

[4] Anonymous (Evidence Press), *How fast can a driven Markov network oscillate? A four-state counterexample to the affine Karpelevich conjecture, and the exact dimension at which it fails*, October 27, 2026, DOI 10.5281/zenodo.23687327, https://evidencepress.org/releases/affinity-karpelevich-threshold/ . The general negative result \(n\ge4\) is prior.

[5] Anonymous (Evidence Press), *Parity of affine Karpelevich containment on Markov rings*, November 3, 2026, version 0.1.0-candidate, DOI 10.5281/zenodo.23919139, https://www.evidencepress.org/releases/markov-ring-karpelevich-parity/ . Actual manuscript: https://github.com/ipitchford/markov-ring-karpelevich-parity/blob/main/manuscript.md . Directly read Eqs. (15), (40)–(42), (46)–(47), Proposition 7 and following open question, Section 8 limitations. This paper proves ring parity and the exact lower bound constructed above; its question whether the lower bound is the exact local slope is the target solved here.

[6] A. Eremenko, P. Yuditskii, *Comb functions*, Contemporary Mathematics **578** (2012), 99–118, DOI 10.1090/CONM/578/11472, https://arxiv.org/abs/1109.1464 . Example 2 (periodic Jacobi spectra) gives the classical inverse-polynomial viewpoint, including real preimages of \(\pm1\). Lemma 4 gives the precise needed finite realization directly by spectral measures and endpoint interpolation.

[7] Z. He, *Exact spectral realisation at fixed cycle affinity and the effect of a single chord*, December 20, 2026, World Research State WRS-P011158, https://worldresearchstate.com/research/papers/WRS-P011158/v/1/paper.pdf . The general exact membership algorithm (finite cone and polynomial sign tests, including a prescribed graph) and the additional chord examples are direct recent antecedents; this manuscript is an analytic exact evaluation of the pure odd-ring fast-edge limiting slope, not the first exact spectral membership method.

[8] Z. He, *Radial excess on a Markov ring with a lower bound on every rate*, December 20, 2026, World Research State WRS-P011184, https://worldresearchstate.com/research/papers/WRS-P011184/v/1/paper.pdf . This addresses radial excess under normalized positive rate floors, a different optimization from the unconstrained local endpoint slope.

[9] Z. He, *Affine Karpelevič bounds near equilibrium and their correction*, December 20, 2026, World Research State WRS-P011164, https://worldresearchstate.com/research/papers/WRS-P011164/v/1/paper.pdf . The near-equilibrium bounds and scale corrections are credited; our fixed-positive-affinity fastest-edge sequence permits rates tending to zero.

A source-aware search found [4,5] as mandatory immediate priority, and [3] as the established thermodynamic bound; the all-dimension negative Karpelevich answers were therefore stopped as duplicate, not counted as new. This note addresses only the distinct explicit residual local-slope optimization of [5]. The independent source screen also found and directly inspected [7–9], including the exact general membership test and radial-floor optimization; these are explicitly credited. Broad searches of exact terms and source identifiers and the own repository have not identified a matching explicit local-slope formula or analytic proof; the theorem is not claimed as first general spectral realization. The half-degree limiting-polynomial argument with the opposite nonnegative spectral level and its use of a smaller doubled ring are the contribution.
