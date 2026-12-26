# All-moment Gaussian convergence for strictly small irreducible unbalanced Pólya urns

Independently internally audited research manuscript, 26 December 2026. The result is a substantial class of the unbalanced-urn problem of Janson (2020), Problem 1.2, and Janson–Pouyanne (2018). It is not a resolution for reducible or critical urns, nor for arbitrary finite-second-moment replacement laws with no higher moments. No external review, Lean formalization, or priority assertion.

## 1. Statement

Consider a finite generalized urn, with q≥2 colors, activity vector \(a\in(0,\infty)^q\), initial nonzero deterministic composition \(X_0\in[0,\infty)^q\), and random increment \(\xi_i\in\mathbb R^q\) when color i is drawn. Conditional on the past, color i is chosen with probability \(a_i X_{n,i}/(a'X_n)\), and its increment has the fixed law of \(\xi_i\), independent of the past and other fresh randomization. Suppose:

1. The process is tenable forever: \(X_n\ge0\) coordinatewise and \(a'X_n>0\) almost surely at every n. Off-diagonal increments are nonnegative: \(\xi_{i,j}\ge0\) for \(j\ne i\); diagonal subtractions are allowed subject to tenability.
2. \(\mathbb E\|\xi_i\|^p<\infty\) for every \(p>0\) and every i. In particular arbitrary bounded replacement laws are included.
3. The intensity matrix \(A\), with i-th column \(a_i\mathbb E\xi_i\), is irreducible (as a Metzler matrix), with positive Perron eigenvalue λ. All other eigenvalues have real part strictly less than λ/2.

Let v,w be strictly positive right and left Perron vectors, normalized by \(a'v=1,\ w'v=1\). Set
\[
M=A-\lambda v a',\quad \nu_i=a_iv_i,\quad
B=\sum_i\nu_i\mathbb E(\xi_i\xi_i')-\lambda^2vv'.
\]
The matrix B is the covariance of an increment drawn at the equilibrium mixture. Primes denote transpose. Let \(C_n\in\mathbb Z_{\ge0}^q\) be the vector counting draws of each color through step n. Define the joint drift and noise
\[
\mathcal M=
\begin{pmatrix}M&0\\
D_a-\nu a'&0\end{pmatrix},\quad
\mathcal B=\operatorname{Cov}((\xi_I,e_I)),
\qquad \mathbb P(I=i)=\nu_i,
\]
where \(D_a=\operatorname{diag}(a)\); conditional on I=i the increment is drawn from its original law and e_i is the coordinate unit vector.

**Theorem.** For every real \(p>0\),
\[
\|X_n-\lambda n v\|_{L^p}=O_p(\sqrt n),\qquad
\|C_n-n\nu\|_{L^p}=O_p(\sqrt n).
\tag{1}
\]
Moreover
\[
n^{-1/2}(X_n-\lambda nv,\ C_n-n\nu)
\ \Rightarrow\ \mathcal N(0,\mathcal \Sigma),
\quad
\mathcal\Sigma=\int_0^1 t^{-\mathcal M/\lambda}
                 \mathcal B\,t^{-\mathcal M'/\lambda}\,dt.
\tag{2}
\]
All positive absolute moments and all mixed polynomial moments converge. In particular
\[
\mathbb EX_n=\lambda nv+o(\sqrt n),\qquad
n^{-1}\operatorname{Cov}(X_n)\longrightarrow
\Sigma=\int_0^1t^{-M/\lambda}B\,t^{-M'/\lambda}\,dt.
\tag{3}
\]
The centered and deterministically centered Gaussian limits are the same. No nonsingularity of the covariance is assumed or asserted. Neither pathwise balance nor balance in expectation is required.

The distributional CLT for classical integer-valued irreducible small urns is known from Janson (2004); the contribution of this proof is the global moment bound in the absence of balance, together with a direct proof of the CLT and covariance as a consequence. The argument is valid for real-valued urns satisfying the stated tenability assumption. It establishes convergence in all the moment orders commonly considered in the all-moment extension question.

## 2. Perron mass and projective residual

All norms below are equivalent fixed-dimensional norms. Write \(\mathcal F_n\) for the past, \(\Delta X_{n+1}=X_{n+1}-X_n\), and \(T_n=a'X_n\). The conditional first moment is exactly
\[
\mathbb E_n\Delta X_{n+1}=AX_n/T_n. \tag{4}
\]
Conditional moments of every order of \(\Delta X_{n+1}\) are uniformly bounded by the maximum of the corresponding moments over its finitely many color laws.

Define \(s_n=w'X_n\), \(Q=I-vw'\), \(Z_n=QX_n\), and \(R_n=Z_n/s_n\). The denominator is positive by tenability and w>0. On the compact nonnegative slice \(w'x=1\), \(a'x\) is bounded above and below by strictly positive constants. Hence \(T_n/s_n=1+a'R_n\) is similarly bounded and R_n belongs to a compact set of \(\ker w'\). From (4),
\[
\mathbb E_n\Delta s_{n+1}=\lambda s_n/T_n,
\]
uniformly bounded between two strictly positive constants c0,C0. Therefore the martingale
\[
U_n=s_n-s_0-\sum_{i=0}^{n-1}\lambda s_i/T_i
\]
has increments with conditional moments of every finite order uniformly bounded. For each p≥2 the standard martingale square-function bound and Minkowski's inequality give \(\|U_n\|_p\le C_p\sqrt n\); by monotonicity the bound also holds for \(p<2\). Indeed for p≥2 the Lp norm of the square function is bounded by the square root of the sum of squared Lp increment norms. We will use the same elementary martingale inequality for other bounded-in-moment increment martingales.

Consequently, for constants c,C>0 and every A0>0,
\[
\mathbb P(s_n<cn\text{ or }T_n>Cn)=O_{A0}(n^{-A0}), \qquad
\|s_n\|_p+\|T_n\|_p=O_p(n)\quad(p>0).
\tag{5}
\]
For example, \(s_n\ge s_0+c_0n+U_n\) and \(s_n\le s_0+C_0n+U_n\), so lower/upper deviations by a fixed linear margin require \(|U_n|\ge c'n\) and arbitrarily high moments give the first assertion. The comparable T_n inherits the upper bound. Comparability also gives \(T_n\ge c'n\) except with arbitrary polynomial probability. No bounded increments, deterministic linear lower bound, or independent total activity assumption is used.

Because \(Q\) commutes with A, the restriction \(A_E\) of A to \(E=\ker w'\) has spectrum equal to the non-Perron spectrum. Put \(K=A_E-\lambda I\). For each \(\gamma<\lambda-\max_{\mu\ne\lambda}\Re\mu\) with \(\gamma>0\), there is a positive definite quadratic norm V on E such that
\[
\langle r,Kr\rangle_V\le-\gamma\|r\|_V^2.
\tag{6}
\]
For instance the integral of \(e^{(K+\gamma I)'t}e^{(K+\gamma I)t}\) over \(t\ge0\) gives a positive definite Lyapunov matrix with derivative equation \((K+\gamma I)'H+H(K+\gamma I)=-I\). We choose once and for all
\(\lambda/2<\gamma<\lambda-\max_{\mu\ne\lambda}\Re\mu\), which is possible by strict smallness.

## 3. Conditional projective expansion and arbitrary moments

Fix n≥1, and condition on \(\mathcal F_n\) with \(s_n\ge cn\), the good lower-mass event in (5). Write \(r=R_n,s=s_n,d=\Delta s_{n+1}\), and \(g=Q\Delta X_{n+1}-r d\). Then
\[
R_{n+1}-r=\frac{g}{s+d}.
\]
On \(|d|\le s/2\) the difference from \(g/s\) has norm at most \(2\|g\||d|/s^2\), and its conditional expectation of the norm is O(n^{-2}) by the uniform conditional second moments and compactness of r. On \(|d|>s/2\) the actual projective increment is uniformly bounded because both ratios remain in the compact slice, while conditional probability of this event is O_L(n^{-L}) for every L by the uniform moments. The norm of \(g/s\) on this event has conditional expectation O(n^{-2}) by conditional Cauchy–Schwarz and a sufficiently large moment of d. On the same event the actual increment's conditional moments of every given order are O_L(n^{-L}); on its complement the increment is bounded by \(2\|g\|/s\). Therefore uniformly on the good lower-mass event,
\[
\mathbb E_n(R_{n+1}-r)=Kr/T_n+O(n^{-2}),\qquad
\mathbb E_n\|R_{n+1}-r\|^j\le C_j n^{-j}\quad(j\ge1).
\tag{7}
\]
For the first equality use \(\mathbb E_ng/s=(A_E r-\lambda r)/T_n\), which follows from (4).

Let \(V_n=\|R_n\|_V^2\). By (6)–(7), for each positive integer m,
\[
\mathbb E_n V_{n+1}^m
\le(1-2m\gamma/T_n)V_n^m
   +C_m n^{-2}V_n^{m-1}+C_mn^{-2m}
\quad\text{if }s_n\ge cn. \tag{8}
\]
To verify the Taylor bound explicitly, \(\|r\|_V^{2m}\) is a polynomial of degree 2m. Its first derivative term is \(2m\|r\|_V^{2m-2}\langle r,\Delta R\rangle_V\). The drift gives the first term of (8), and the O(n^{-2}) correction is at most \(C_m n^{-2}\|r\|_V^{2m-1}\le C'_m n^{-2}V_n^{m-1}\) since r is bounded. Each higher term of degree j in \(\Delta R\) has expected absolute value at most \(C_m\|r\|_V^{2m-j} n^{-j}\) for \(2\le j\le2m\). If \(\|r\|_V\ge1/n\) this is bounded by \(C_mn^{-2}V_n^{m-1}\); otherwise it is bounded by \(C_mn^{-2m}\). This proves (8), including the case m=1.

Let \(u_m(n)=\mathbb E V_n^m\), with \(u_0(n)=1\). Both V_n and V_{n+1} have a deterministic bound, even on all bad events. On the good event of (5), \(T_n\le Cn\). Using (8) and the arbitrary polynomial probabilities of the complement yields, for all large n,
\[
u_m(n+1)\le (1-\alpha m/n)u_m(n)
 +C_m n^{-2}u_{m-1}(n)+C_mn^{-2m}+O_{m,L}(n^{-L}),\quad
\alpha=2\gamma/C>0,
\tag{9}
\]
for arbitrary L. Here the coefficient \(1-\alpha m/n\) is nonnegative for n large (with m fixed), so replacing the good-event contributions to its term and the \(u_{m-1}\) term by their unconditional expectations is valid.

Choose any \(\delta\in(0,\min(1,\alpha))\). Inducting on m gives
\[
u_m(n)=O_m(n^{-\delta m}).\tag{10}
\]
For details, if the claim holds for m−1, the additive errors in (9) are \(O(n^{-1-\delta m})\), since \(2+\delta(m-1)>1+\delta m\) and \(2m\ge1+\delta m\). Choose L sufficiently large. The elementary recurrence implication
\[
u_{n+1}\le (1-b/n)u_n+C n^{-1-\kappa},\quad b>\kappa>0
\Longrightarrow u_n=O(n^{-\kappa})
\]
follows by comparison with a sufficiently large multiple of \(n^{-\kappa}\), using \((n+1)^{-\kappa}\ge n^{-\kappa}(1-\kappa/n)\), or by iterating products. Apply with \(b=\alpha m\) and \(\kappa=\delta m\). This proves (10). In particular every finite \(L^p\) projective norm is \(O_p(n^{-\delta/2})\), taking 2m≥p.

The purpose of the crude bound is to improve the contraction to the correct spectral scale. Since \(T_n/s_n=1+a'R_n\) is bounded below, there is a deterministic constant such that
\[
|\lambda s_n/T_n-\lambda|
\le C\|R_n\|.
\]
For p≥1 the martingale decomposition of s_n, Minkowski, and (10) give
\[
\|s_n-\lambda n\|_p
\le C+C_p\sqrt n+C_p\sum_{i=1}^{n-1}i^{-\delta/2}
=O_p(n^{1-\delta/2}).
\tag{11}
\]
Hölder, (5), and (10) imply \(\|T_n-s_n\|_p=\|s_na'R_n\|_p=O_p(n^{1-\delta/2})\), so
\[
\|T_n-\lambda n\|_p=O_p(n^{1-\delta/2}).
\tag{12}
\]
For p<1 the same conclusion follows by applying p=1. Consequently for any fixed \(\varepsilon>0\) and any L>0, using a sufficiently high p in (12),
\[
\mathbb P(T_n>(1+\varepsilon)\lambda n)=O_{\varepsilon,L}(n^{-L}).
\tag{13}
\]

Choose \(\varepsilon>0\) so small that \(\beta=2\gamma/((1+\varepsilon)\lambda)>1\). Combine (13) with the good lower-mass event and repeat the derivation of (9), now using \(T_n\le(1+\varepsilon)\lambda n\). The coefficient is \(1-\beta m/n\). The same induction, with exponent \(m\) rather than \(\delta m\), applies because \(\beta m>m\), \(2+(m-1)=m+1\), and \(2m\ge m+1\). Thus
\[
\mathbb E\|R_n\|_V^{2m}=O_m(n^{-m})\qquad(m\ge1).
\tag{14}
\]
All finite projective Lp norms are O(n^{-1/2}).

Repeat (11) with (14) to obtain \(\|s_n-\lambda n\|_p=O_p(\sqrt n)\); since \(X_n=s_n(v+R_n)\), Hölder and (5) give the first bound of (1):
\[
\|X_n-\lambda n v\|_p\le C_p\sqrt n+\|s_n\|_{2p}\|R_n\|_{2p}=O_p(\sqrt n)\quad(p\ge1).
\]
For p<1 use p=1. In particular \(\|T_n-\lambda n\|_p=O_p(\sqrt n)\).

For completeness, to handle count vectors note that \(\mathbb E_n\Delta C_{n+1}=D_a X_n/T_n\). Write \(Y_n=X_n-\lambda nv\) and \(J=D_a-\nu a'\). The exact conditional expected centered count increment is \(JY_n/T_n\). On \(T_n\ge c'n\), its Lp norm (with indicator of this event) is O(n^{-1/2}); on the complement the quantity is deterministically bounded since \(D_a X_n/T_n\) is a probability vector, and the probability of this event decays arbitrarily polynomially by (5). Summing conditional drifts has Lp norm O(\(\sqrt n\)); the remaining martingale of count increments also has Lp norm O(\(\sqrt n\)). This proves the second bound of (1).

## 4. Self-contained reduction to a deterministic-product martingale CLT

Let \(\mathcal Y_n=(Y_n,C_n-n\nu)\). The exact expected centered increment is
\[
\mathbb E_n(\mathcal Y_{n+1}-\mathcal Y_n)
=\mathcal M\mathcal Y_n/T_n.\tag{15}
\]
Indeed \(AX_n/T_n-\lambda v=(A-\lambda v a')Y_n/T_n\), and the count identity was just proved. Let \(\mathcal D_{n+1}\) be the joint increment \((\Delta X_{n+1},\Delta C_{n+1})\) minus its conditional expectation. These are martingale differences with uniformly bounded Lp norms for every finite p. They have conditional covariance \(\mathcal B_n\) obtained by mixing the fixed color laws with probabilities \(a_i X_{n,i}/T_n\).

Equation (1), the lower probability estimate (5), and boundedness of these probabilities imply
\[
a_i X_{n,i}/T_n\longrightarrow \nu_i
\quad\text{in all finite }L^p,\qquad
\mathcal B_n\longrightarrow \mathcal B\ \text{in }L^1.\tag{16}
\]
For example on \(T_n\ge c'n\) the probability differences have Lp bound \(O_p(n^{-1/2})\) by (1), and on the complement use boundedness and (5). The covariance is a continuous bounded polynomial of those probabilities and the finite color moments.

For n≥1, linearize the denominator in (15):
\[
\mathcal Y_{n+1}=\left(I+\frac{\mathcal M}{\lambda n}\right)\mathcal Y_n
 +\mathcal D_{n+1}+\mathcal E_n,
\quad
\mathcal E_n=\mathcal M\mathcal Y_n(1/T_n-1/(\lambda n)).
\tag{17}
\]
For every p≥1, \(\|\mathcal E_n\|_p=O_p(n^{-1})\). On \(T_n\ge c'n\) this follows from
\(\|\mathcal E_n\|\le C\|Y_n\||T_n-\lambda n|/n^2\)
and (1) with exponent 2p. On the complementary event the true drift \(\mathcal M\mathcal Y_n/T_n\) is uniformly bounded (it is the difference between a finite mixture of expected increments and the fixed equilibrium mean), and the other term \(\mathcal M\mathcal Y_n/(\lambda n)\) has uniformly bounded L^{2p} norm by (1). Hölder and arbitrary polynomial failure probability make both contributions \(O_p(n^{-1})\), or faster. Negative diagonal increments and very small possible positive masses therefore pose no hidden inverse-moment assumption.

The subspace spanned by v is invariant under M, with \(Mv=0\). Modulo this subspace M induces the same map as A, so its remaining eigenvalues are the non-Perron eigenvalues of A. Hence the eigenvalues of \(\mathcal M\) are those of M plus q zeros; all have real part strictly below \(\lambda/2\).

Choose \(b\in(0,1/2)\) strictly greater than the maximal real part of the spectrum of \(\mathcal M/\lambda\). For n≥j≥1 let
\[
P(n,j)=\prod_{k=j}^{n-1}\left(I+\frac{\mathcal M}{\lambda k}\right),\qquad P(n,n)=I.
\]
The factors commute. There is a fixed constant with
\[
\|P(n,j)\|\le C(n/j)^b\quad(1\le j\le n),\tag{18}
\]
and for each \(\eta>0\) uniformly over \(j/n\in[\eta,1]\),
\[
P(n,j)-(j/n)^{-\mathcal M/\lambda}\longrightarrow0.\tag{19}
\]
For j≥J sufficiently large to have \(\|\mathcal M/(\lambda j)\|\le1/2\), expand each matrix logarithm, so the product equals
\(\exp((\mathcal M/\lambda)\sum_{k=j}^{n-1}k^{-1}+O(1/j))\)
with commuting error of bounded norm O(1/j). The harmonic sum is \(\log(n/j)+O(1/j)\). A Jordan form or the exponential semigroup bound gives norm at most \(C(n/j)^b\), since b strictly exceeds the maximal real eigenvalue part and thus absorbs all logarithmic powers. This proves (18) for j≥J and (19); the finitely many earlier factors, possibly singular, can be bounded by their product norms for j<J. No inverse of these early matrices is needed.

Iterating (17) from n=1,
\[
\mathcal Y_n=P(n,1)\mathcal Y_1+
\sum_{k=1}^{n-1}P(n,k+1)\mathcal D_{k+1}
+\sum_{k=1}^{n-1}P(n,k+1)\mathcal E_k.
\]
The initial term has Lp norm \(O(n^b)=o(\sqrt n)\). By (18), Minkowski and the error bound, the last sum has Lp norm at most
\(C_p n^b\sum_{k\ge1}k^{-1}(k+1)^{-b}=O_p(n^b)=o(\sqrt n)\).
Thus it is enough to prove the multivariate martingale CLT for the middle term divided by \(\sqrt n\).

Its conditional covariance sum is
\[
V_n=n^{-1}\sum_{k=1}^{n-1}P(n,k+1)\mathcal B_k P(n,k+1)'.
\]
By (18), boundedness of \(\mathcal B_k\), and \(2b<1\), the part \(k<\eta n\) has norm bounded by \(C\eta^{1-2b}+o(1)\), uniformly in the random outcomes. By (16), replacing \(\mathcal B_k\) by \(\mathcal B\) for \(k\ge\eta n\) has L1 error tending to zero. Then (19) and Riemann sums identify that part's limit as the integral in (2) restricted to \([\eta,1]\). The integrand near zero is bounded in norm by \(Ct^{-2b}\), so taking \(\eta\downarrow0\) proves \(V_n\to\mathcal\Sigma\) in probability (indeed in L1).

For any fixed linear functional of the joint vector the normalized triangular-array martingale differences satisfy Lindeberg's condition: \(\max_k\|P(n,k+1)/\sqrt n\|\le C n^{b-1/2}\to0\); their squared coefficient norms sum to O(1) by (18); and their unweighted differences have uniformly bounded conditional (2+δ)-moments for some δ>0. The conditional sum of squared contributions larger than any fixed threshold is therefore bounded by a constant times the maximum coefficient norm to the power δ times the sum of squared coefficient norms, tending to zero. The standard martingale triangular-array CLT (or its scalar version and Cramér–Wold) gives the stated Gaussian limit. Degenerate linear functionals simply have zero limiting variance and converge to zero; no nondegeneracy requirement is needed.

Finally (1) for arbitrary moments yields uniform integrability of every positive power of \(n^{-1/2}\|\mathcal Y_n\|\), and hence convergence of every continuous polynomial moment and every positive absolute moment under (2). The Gaussian mean is zero, yielding the mean conclusion and covariance conclusion (3) by first and second moment convergence. The upper left block of (2) is the displayed Σ, since the upper left block of the exponential is \(t^{-M/\lambda}\) and its upper right block is zero.

## 5. Why this genuinely includes nonbalanced models

The proof never assumes constant replacement mass. For instance the two-color deterministic replacement intensity matrix with unit activities and columns \((2,1)'\) and \((1,1)'\) has unequal total increments 3 and 2; the expected activity changes differ between colors, so it is not balanced even in expectation. It is irreducible and positive, with eigenvalues \((3\pm\sqrt5)/2\); the smaller is below half the larger. Every increment is nonnegative and tenability automatic from any nonzero initial state. Our result applies, as it does to arbitrarily many colors, random unbounded increments with all finite moments, and permissible tenable diagonal subtractions.

If desired, the covariance integral may be rewritten as an ordinary Lyapunov equation: put \(D=\mathcal M/\lambda-I/2\), whose spectrum has strictly negative real parts. Substitution \(t=e^{-u}\) gives \(\mathcal\Sigma=\int_0^\infty e^{uD}\mathcal B e^{uD'}\,du\). Hence \(D\mathcal\Sigma+\mathcal\Sigma D'=-\mathcal B\), the unique solution (the difference of two solutions is carried by the stable semigroup to zero). This is an exact finite-dimensional way to calculate the limiting covariance.

## 6. Source, prior and scope

- S. Janson, *Mean and variance of balanced Pólya urns*, Adv. Appl. Probab. 52 (2020), 1224–1248, https://doi.org/10.1017/apr.2020.38 ; https://arxiv.org/abs/1602.06203 . Problem 1.2 (published/preprint §1) explicitly asks for comparable results for nonbalanced urns.
- S. Janson and N. Pouyanne, *Moment convergence of balanced Pólya processes*, https://arxiv.org/abs/1606.07022 . Its introduction also asks for extension beyond balance; it proves all-moment normal convergence for the small balanced case. Their prior method combines distributional results and moment estimates.
- S. Janson, *Functional limit theorems for multitype branching processes and generalized Pólya urns*, Stochastic Processes Appl. 110 (2004), 177–245, https://doi.org/10.1016/j.spa.2003.12.002 . The known nonbalanced distributional CLT and joint draw-count CLT, including Theorem 3.21, are explicitly acknowledged rather than claimed new. The proof here derives the stated strict-small result directly after the moment bootstrap.
- S. Janson, *Moments of balanced Pólya urns*, J. Theor. Probab. 38 (2025), article 75, https://doi.org/10.1007/s10959-025-01447-4 ; https://arxiv.org/abs/2505.14198 . Broad moment bounds in balanced case. Its Problem 1.1 reiterates the broad nonbalanced moment question. Its discussion notes a known negative diagonal unbalanced urn example from Janson's *Almost sure and moment convergence for triangular Pólya urns*, Example 14.2, where the limit has infinite mean. Thus a completely unrestricted unbalanced moment-convergence statement is false; the irreducibility/strict-small hypotheses here are important.
- C. Desmarais, *Moments of Pólya urns balanced in expectation*, arXiv:2603.17804 (March 2026), https://arxiv.org/abs/2603.17804 . Explicitly extends previous moment results to expectation-balanced urns. The present class does not require expectation balance, even for deterministic increments with distinct activities of replacement. Its scope is narrower in other respects (strict-small irreducible matrix), and we do not claim containment of all Desmarais results.
- Standard martingale square-function bounds and martingale triangular-array CLT are established tools (e.g. P. Hall and C. C. Heyde, *Martingale Limit Theory and Its Application*, 1980). The proof above states the needed moment bound, conditional variance convergence and Lindeberg checks rather than leaving a stochastic approximation theorem's hypotheses implicit. Earlier stochastic approximation analyses of heterogeneous/unbalanced Friedman urns are adjacent distributional work; no claim of novelty of using stochastic approximation broadly.

Conventional literature searches as of 26 December 2026 for the source Problem 1.2, nonbalanced small irreducible urn moment convergence, unbalanced urn all moments, stochastic approximation moment bounds and direct 2025/2026 source papers returned the known balanced results, Desmarais expectation-balanced extension, triangular counterexample and earlier distributional results. No exact all-finite-moment theorem in the stated arbitrary nonbalanced strictly small irreducible class appeared in those results. Repository search for source ID 1602.06203 returned no result. This is a conventional search, not an exhaustive priority certification.

The proposed new mechanism is the two-stage projective moment bootstrap: arbitrary polynomial control of the random total activity is first obtained without using its asymptotic value, then its asymptotic linear rate enables the sharp spectral contraction. This is what prevents a random denominator or rare low-growth event from destroying moment convergence. The critical and large cases are addressed in the linked companions under the same irreducible all-finite-moment assumptions. Reducible and endpoint finite moment assumptions remain outside this program. Do not advertise this as a complete unrestricted solution of the original broad open question.
