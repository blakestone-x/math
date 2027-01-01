# Poisson extremes and spatial marks at the square-root spectral bottom of the Sabot–Zeng operator

Blake Stone — January 1, 2027.

## Abstract

For the supersymmetric random Schrödinger operator on the lattice with constant or independent identically distributed positive couplings, we derive the joint extreme-eigenvalue and macroscopic spatial law at the bottom of its spectrum. In dimensions one and two this holds at every fixed positive coupling, it also holds for all iid positive finite couplings in dimension one without any moment assumption, and for all iid positive finite-mean couplings in dimension two. In higher dimensions it holds throughout the explicit strong-disorder range of Disertori–Rapenne–Rojas-Molina–Zeng. If the side length of a finite principal box tends to infinity and its volume is \(V\), the eigenvalues multiplied by \(V^2\) converge to a Poisson point process on the half-line, with mean number in \([0,x]\) equal to \(c\sqrt x\), where \(c\) is the exact square-root integrated-density-of-states coefficient. The joint empirical distribution of eigenstate masses over the macroscopic box converges to the corresponding spatially homogeneous marked Poisson process; in particular the marks may be taken to be the eigenfunction barycenters. The mechanism is an edge-specific conditional Minami bound, followed by comparison of positive resolvents at *negative* energies, so variable-energy finite-volume localization is not required. We use the new indexed zero-energy Green estimates, the known potential density, and the exact square-root IDS theorem. Classical Poisson spectral-statistics and Minami arguments are explicitly antecedent; the conclusion here concerns this particular correlated potential and singular spectral bottom, not the independent Anderson model.

## 1. Statement

Let \(W>0\) be constant, and let \(\beta\) have the stationary Sabot–Zeng potential law on \(\mathbb Z^d\). We use the unnormalized operator
\[
 H=2\operatorname{diag}\beta-W A,                                     \tag{1}
\]
with nearest-neighbor adjacency \(A\). It is nonnegative, and it is self-adjoint on its diagonal multiplication domain because the hopping is bounded. The normalized operator in [D, Eq. (10)] is \(H/W\). The almost sure bottom of the spectrum is zero. For finite \(F\subset\mathbb Z^d\), \(H_F\) denotes the principal compression, with no extra diagonal boundary term. This is the *simple* restriction in [D, Eqs. (7)–(9)].

For \(L\in\mathbb N\), put \(\Lambda_L=\{1,\ldots,L\}^d\), \(V=L^d\), and let \(\lambda_{1,L}\le\cdots\le\lambda_{V,L}\) be the eigenvalues of \(H_{\Lambda_L}\), repeated by multiplicity. Choose real orthonormal eigenvectors \(v_{j,L}\). Write
\[
 {\cal N}(E)=\mathbb E\langle\delta_0,1_{[0,E]}(H)\delta_0\rangle .
\]
Let \(W_{\rm cr}(d)=\max(W_c(d),W'_c(d))\) be the explicit parameter in [D, Eq. (15)].

**Theorem 1 (constant couplings).** Suppose either \(d=1\) or \(2\) and \(W>0\) is arbitrary, or \(d\ge3\) and \(0<W<W_{\rm cr}(d)\). Let
\[
 c=\lim_{E\downarrow0}{\cal N}(E)/\sqrt E
   =\sqrt{\frac2\pi}\,\mathbb E\left[\left(\sum_{x\in\mathbb Z^d}U_x^2\right)^{-1/2}\right]>0,       \tag{2}
\]
where \(U\) is the positive normalized zero-energy Green column, \(U_0=1\). Define the point measure
\[
 \xi_L=\sum_{j=1}^{V}\delta_{V^2\lambda_{j,L}}
\]
on \([0,\infty)\). Then \(\xi_L\) converges in law, for the vague topology, to a Poisson point process with mean measure
\[
 \nu([0,x])=c\sqrt x\quad(x\ge0).                                   \tag{3}
\]
Equivalently the unfolded process \(\sum_j\delta_{cV\sqrt{\lambda_{j,L}}}\) converges to the unit-rate Poisson process on \([0,\infty)\). For each fixed \(k\ge1\),
\[
 cV\sqrt{\lambda_{k,L}}\ \Longrightarrow\ \operatorname{Gamma}(k,1),  \tag{4}
\]
jointly for every finite set of \(k\), with the corresponding Poisson arrival-time law. In particular
\[
 \lim_{L\to\infty}\mathbb P\{V^2\lambda_{1,L}>x\}=e^{-c\sqrt x},
 \qquad x\ge0.                                                       \tag{5}
\]

There is also a marked version. Set \(Q=[0,1]^d\) and
\[
 {\cal M}_L=\sum_j\sum_{x\in\Lambda_L}|v_{j,L}(x)|^2
                       \delta_{(x/L,V^2\lambda_{j,L})},
 \qquad
 b_{j,L}=\sum_{x\in\Lambda_L}(x/L)|v_{j,L}(x)|^2\in Q.                \tag{6}
\]
Both the random positive measure \({\cal M}_L\), and the point measure \(\sum_j\delta_{(b_{j,L},V^2\lambda_{j,L})}\), converge to the Poisson point process on \(Q\times[0,\infty)\) with deterministic intensity
\[
 dq\ \nu(de).                                                        \tag{7}
\]
Here \(dq\) is Lebesgue probability measure on the unit cube. Thus ordered low eigenstates have independent uniform macroscopic marks, independent of their limiting unfolded energies. The eigenfunction mass of each fixed ordered low eigenstate concentrates on this macroscopic scale: for each fixed \(k\),
\[
 \sum_x |x/L-b_{k,L}|^2 |v_{k,L}(x)|^2\ \longrightarrow\ 0
       \quad\hbox{in probability}.                                  \tag{8}
\]
No maximal-amplitude-site or microscopic profile claim is made. These assertions concern actual finite principal-volume spectra, not eigenvalues of the infinite operator, where the meaning of ordering at an accumulation edge would differ.

For the normalized operator \(H/W\), replace \(c\) everywhere by \(\sqrt Wc\). No uniformity as \(W\to\infty\) is claimed.

## 2. Finite marginal and elementary square-root bounds

We first record the exact conditional law which supplies both the one-level and two-level estimates. For an arbitrary nonempty finite set \(F\) the marginal density of \(\beta_F\) is the wired-boundary *law*, with matrix \(H_F\) and external vector \(\eta_i=W\#\{j\notin F:j\sim i\}\). Its support is \(H_F>0\), and its density is proportional to
\[
 1_{H_F>0}\frac{\exp[-(\langle1,H_F1\rangle+
                \langle\eta,H_F^{-1}\eta\rangle-2\langle1,\eta\rangle)/2]}
                   {\sqrt{\det H_F}}.                               \tag{9}
\]
This is [D, Eq. (5), general finite law in Theorem 4], and [SZ, Proposition 3 and the finite marginals]. All these restrictions are positive definite almost surely. The Laplace transform [D, Eq. (3)] also gives independence of the potential vectors on any finite family of sets with no edge joining distinct sets: each edge factor involves at most one of these sets, hence the joint transform factors exactly. This is independence of the actual marginal restrictions, not an artificial independent resampling.

Fix \(i\in F\); write the block matrix
\[
 H_F=\begin{pmatrix}2\beta_i&-w^*\\-w&B\end{pmatrix},\qquad
 B=H_{F\setminus\{i\}},\qquad
 Y=2\beta_i-w^*B^{-1}w .
\]
In the singleton case use empty matrices and zero terms. Conditionally on \(\beta_{F\setminus\{i\}}\), \(Y>0\) has density
\[
 p_a(y)=\frac1{\sqrt{2\pi y}}\exp\!\left[-\frac{(y-a)^2}{2y}\right],
 \qquad a=\eta_i+w^*B^{-1}\eta_{F\setminus i}\ge0.                    \tag{10}
\]
Indeed \(\det H_F=y\det B\); the first quadratic expression in (9) is \(y\) plus an off-site function, and the inverse quadratic expression is \(a^2/y\) plus an off-site function, by the Schur inverse. The change from \(\beta_i\) to \(y\) has constant Jacobian. Normalizing \(y^{-1/2}\exp[-(y+a^2/y)/2]\) gives \(\sqrt{2\pi}e^{-a}\). This is precisely [D, Lemma 16, Eqs. (69)–(73)], with the additional explicit \(\eta_i\) term at a possible boundary site. The inverse of the symmetric positive definite matrix with nonpositive offdiagonal entries is entrywise nonnegative: write \(H_F=D_F-WA_F\) with strictly positive diagonal \(D_F\); the symmetric nonnegative matrix \(D_F^{-1/2}WA_F D_F^{-1/2}\) has spectral radius less than one by positive definiteness and Perron–Frobenius, and use its Neumann expansion. This proves \(a\ge0\). In particular
\[
                     p_a(y)\le(2\pi y)^{-1/2}                       \tag{11}
\]
uniformly in all fixed off-site potentials in the support.

For \(t>0\), \(R_F(t)=(H_F+t)^{-1}\). Its \(i,i\) entry, by the Schur formula and \(0<(B+t)^{-1}\le B^{-1}\) in quadratic-form order, satisfies
\[
 R_F(t)_{ii}
  =\big(Y+t+w^*[B^{-1}-(B+t)^{-1}]w\big)^{-1}
  \le(Y+t)^{-1}.                                                    \tag{12}
\]
The inequality (11) gives the conditional estimate
\[
 \mathbb E[tR_F(t)_{ii}\mid\beta_{F\setminus i}]
 \le \frac1{\sqrt{2\pi}}\int_0^\infty \frac{t}{y+t}y^{-1/2}dy
 =\sqrt{\frac\pi2}\sqrt t .                                         \tag{13}
\]
This applies to every finite shape and every site with a constant independent of \(W,F\) in the unnormalized convention.

For \(P_F(E)=1_{[0,E]}(H_F)\), the scalar inequality \(1_{[0,E]}(\lambda)\le2E/(\lambda+E)\) on \(\lambda\ge0\) implies
\[
 \mathbb E[P_F(E)_{ii}\mid\beta_{F\setminus i}]\le C\sqrt E ,
 \qquad C=\sqrt{2\pi}.
\]
Let \(N_F(E)=\operatorname{Tr}P_F(E)\), and interpret the empty matrix count as zero. Thus
\[
 \mathbb E N_F(E)\le C|F|\sqrt E.                                   \tag{14}
\]
The same conditional bound yields an edge Minami estimate:
\[
 \boxed{\quad
   \mathbb E[N_F(E)(N_F(E)-1)]\le C^2|F|(|F|-1)E .
       \quad}                                                       \tag{15}
\]
To prove it, eigenvalue interlacing for deletion of a coordinate gives \(N_F(E)-1\le N_{F\setminus i}(E)\) pointwise. Since \(P_F(E)_{ii}\ge0\),
\[
 \begin{aligned}
 N_F(E)(N_F(E)-1)
 &=\sum_{i\in F}P_F(E)_{ii}(N_F(E)-1)\\
 &\le\sum_{i\in F}P_F(E)_{ii}N_{F\setminus i}(E).
 \end{aligned}
\]
Condition each summand on the off-site potentials, bound the first conditional factor by \(C\sqrt E\), and apply (14) to the actual marginal on \(F\setminus i\). Thus neither single-site independence nor a linear density bound is used. The restriction to an interval starting at the nonnegative spectral edge is important to this particularly direct argument.

The polynomial discriminant of the finite matrix is not identically zero in its diagonal coordinates (choose diagonals separated by more than \(4dW\)). Absolute continuity of (9) therefore gives almost sure simplicity for each finite matrix. This justifies unambiguous eigenstate masses in (6); none of the eigenvalue count arguments actually require simplicity.

## 3. Zero-energy comparison

For the regimes in Theorem 1 there exist fixed \(s\in(0,1)\), \(C_1,m>0\), such that for every translated odd-sided cube \(B\)
\[
 \mathbb E[H_B^{-1}(x,y)^s]\le C_1e^{-m|x-y|_1},
 \qquad x,y\in B.                                                   \tag{16}
\]
In \(d=2\) this is the first estimate of [WZ, Theorem 2, Eq. (2)] for the actual principal inverse, at every \(W>0\). In \(d=1\), [D, Theorem 7, Eq. (39)] gives exponential decay of \(\mathbb E[(H_B^{-1}(x,y)/H_B^{-1}(x,x))^{1/2}]\) for all \(W>0\). By (10)–(11), \(\mathbb E H_B^{-1}(x,x)^{1/4}\) is uniformly bounded. Cauchy–Schwarz and Jensen then give (16) with \(s=1/8\): the ratio power \(1/4\) is bounded in expectation by the square root of its power \(1/2\) expectation. The same proof works throughout \(W<W_c(d)\), using the same theorem. Throughout \(W<W'_c(d)\) one has (16) directly from [D, Corollary 9, Eq. (43)], the wired-law version of their Theorem 8. Their union is exactly \(W<W_{\rm cr}(d)\). These are fixed-coupling estimates, with no dependence on cube size.

We compare the positive resolvents of a nested pair: a cube \(B\subset F\) for finite \(F\), or \(F=\mathbb Z^d\). In the infinite case define \(R_F(t)=(H+t)^{-1}\); it has nonnegative entries, and finite principal resolvents increase entrywise to it along exhaustions. To see this without any uniform bound on the diagonal potential, first use the nonnegative finite Neumann expansion as above. Its paths with all vertices in a smaller subset are included in the larger expansion. Along an exhaustion the finite resolvents converge strongly on finitely supported vectors to the infinite resolvent: their forms plus \(t\|\cdot\|^2\) are the restrictions of the closed positive form of \(H\) to growing finite subspaces, and finitely supported vectors are a form core (diagonal form plus bounded hopping). Equivalently the solution of the finite resolvent variational problem is the orthogonal projection in the positive form norm of the infinite solution onto that subspace, and the projections converge. Thus the path inequalities pass to infinite entries. Also \(\|R_F(t)\|\le1/t\), and \(R_B(t)(x,u)\le H_B^{-1}(x,u)\) entrywise, by the finite nonnegative path formula or the identity \(H_B^{-1}-R_B(t)=tH_B^{-1}R_B(t)\).

Let \(\partial_{\rm e}B\) be the set of ordered boundary edges \((u,v)\) with \(u\in B,v\notin B,u\sim v\). The resolvent identity across the hopping boundary gives, for \(x\in B\),
\[
 0\le t\big(R_F(t)_{xx}-R_B(t)_{xx}\big)
 =t W\!\!\sum_{\substack{(u,v)\in\partial_{\rm e}B\\v\in F}}\!\!
                 R_B(t)_{xu} R_F(t)_{vx}.
\]
The equality in the infinite case follows either by bounded finite-rank boundary coupling or the exhaustion limit. Since \(tR_F(t)_{vx}\le1\) and \(tR_F(t)_{xx}\le1\), the left side is at most
\[
 \min\left(1,W\sum_{(u,v)\in\partial_{\rm e}B} H_B^{-1}(x,u)\right).
\]
For \(z\ge0,\ 0<s<1\), use \(\min(1,z)\le z^s\) and subadditivity of the power. Writing \(D_B(x)=\min_{u\text{ on inner boundary}}|u-x|_1\), (16) gives
\[
 \mathbb E[t(R_F(t)_{xx}-R_B(t)_{xx})]
   \le C_2 |\partial_{\rm e}B|e^{-mD_B(x)}.                           \tag{17}
\]
Independently the left side is bounded by \(C_3\sqrt t\), for finite \(F\) by (13) and for infinite \(F\) by the monotone finite resolvent limit and (13). This comparison is uniform for every \(t>0\), and uses the inverse at zero only on \(B\). It imposes no uniform positive-energy spectral estimate near resonant eigenvalues.

## 4. Independent block approximation at the extreme scale

For each \(L\), take an odd integer \(\ell=\ell_L\) with \(\ell\sim L^{1/2}\), let \(K=\lfloor L/(\ell+1)\rfloor\), and partition the first \(K(\ell+1)\) lattice coordinates into successive length-\(\ell\) intervals separated by one unused coordinate. Their Cartesian products are \(K^d\) congruent odd-sided cubes \(B\), mutually separated by at least one unused layer; thus no edge joins distinct cubes. The fraction of sites not covered tends to zero:
\[
 (K\ell/L)^d\longrightarrow1 .
\]
Write \(\mathscr B_L\) for this family, \(q_B\in Q\) for the geometric center of \(B\) divided by \(L\), and \(n_B=\ell^d\). The matrices \(H_B\) are independent and identically distributed under the actual stationary marginal law. Set
\[
 \xi'_L=\sum_{B\in\mathscr B_L}\sum_{\lambda\in\sigma(H_B)}
                          \delta_{V^2\lambda},
 \qquad
 {\cal M}'_L=\sum_{B\in\mathscr B_L}\sum_{\lambda\in\sigma(H_B)}
                          \delta_{(q_B,V^2\lambda)} .
\]
Let \(r_L=\lceil A_0\log V\rceil\) where \(A_0\) is chosen sufficiently large that \(m A_0>3\). A site in \(B\) is called interior if \(D_B(x)\ge r_L\). The unused sites and the noninterior sites together have \(o(V)\) cardinality: the unused fraction is \(o(1)\), and the total inner boundary-strip fraction is \(O(r_L/\ell)\).

Fix \(a>0\) and use \(t=a/V^2\). Introduce the continuous kernel
\[
 k_a(e)=\frac{a}{e+a}\quad(e\ge0).
\]
The trace identity \(\xi_L(k_a)=\sum_{x\in\Lambda_L}tR_{\Lambda_L}(t)_{xx}\) and the corresponding block identity, together with (17), give
\[
 0\le\mathbb E[\xi_L(k_a)-\xi'_L(k_a)]\longrightarrow0.               \tag{18}
\]
In fact, the interior error is at most \(C V\ell^d e^{-mr_L}=o(1)\), since \(|\partial_{\rm e}B|\le 2dn_B\le2dV\); the other \(o(V)\) sites contribute at most \(C\sqrt a/V\) each. Exactly the same summation with \(F=\mathbb Z^d\) gives
\[
 0\le V\mathbb E[tR_H(t)_{00}]-\mathbb E[\xi'_L(k_a)]
           \longrightarrow0.                                      \tag{19}
\]
Here stationarity replaced the sum over the full box by its cardinality times one diagonal expectation.

With the spatial marks the same comparison is valid against \(h(q)k_a(e)\) for every continuous \(h\in C(Q)\), even if signed. Indeed the trace on the full box is \(\sum_x h(x/L)tR_{\Lambda_L}(t)_{xx}\). Replacing full diagonals by block diagonals costs in expected absolute value at most \(\|h\|_\infty\) times the error in (18); positivity supplies the pointwise comparison. Replacing \(h(x/L)\) on each block by \(h(q_B)\) costs at most its modulus of continuity at distance \(\sqrt d\,\ell/L\), times \(\xi'_L(k_a)\). By (13) its expectation is bounded by \(C\sqrt a\), uniformly in \(L\). Consequently
\[
       {\cal M}_L(hk_a)-{\cal M}'_L(hk_a)\longrightarrow0
                \quad\hbox{in }L^1.                                \tag{20}
\]

We explain the extension from these resolvent tests to the usual compactly supported continuous tests, so that no growing-window approximation is implicit. On the compactified half-line \([0,\infty]\), the functions
\[
 r_a(e)=k_a(e)/k_1(e)=\frac{a(1+e)}{a+e},\qquad r_a(\infty)=a
\]
have uniformly dense linear span in \(C([0,\infty])\). Indeed \(r_1=1\), and for \(a\ne1\) their span contains \((e+a)^{-1}\). Thus it separates points. The uniform closure of their span is an algebra: products of distinct reciprocal kernels use the partial-fraction identity, and products at the same parameter follow by uniform difference quotients with parameters tending to that parameter (including parameter 1 by continuity). Stone–Weierstrass applies. For \(f\in C_c([0,\infty))\), the function \(f/k_1\) extends continuously by zero at \(\infty\), so \(f\) is approximable by finite linear combinations of \(k_a\) with weighted error at most \(\varepsilon k_1\). Likewise any \(f\in C_c(Q\times[0,\infty))\) divided by \(k_1(e)\) extends continuously to the product compactification, and the finite sums of \(h(q)r_a(e)\) are dense by the same algebra argument. Since the expected \(k_1\) mass of either random measure is uniformly bounded by (13), (18) and (20) prove
\[
      \xi_L(f)-\xi'_L(f)\to0,\qquad
      {\cal M}_L(g)-{\cal M}'_L(g)\to0
      \quad\hbox{in }L^1                                           \tag{21}
\]
for all the respective compactly supported continuous tests. Here and below \(C_c\) on the half-line includes functions possibly nonzero at zero.

## 5. Identification of the mean and Poisson limit

The square-root IDS theorem [S, Theorem and §7] gives (2) in each stated regime. It refers to the same principal-compression convention and the unnormalized operator (1). The corresponding Stieltjes relation can also be obtained directly from (2). As \(V\to\infty\), the scaled measures \(V\,d{\cal N}(e/V^2)\) converge vaguely to \(d(c\sqrt e)\). The bound \({\cal N}(E)\le C\sqrt E\) follows from the infinite extension of (13) and the scalar spectral inequality; it holds for all positive \(E\). Integration by parts gives, for fixed \(a>0\),
\[
 \begin{aligned}
  V\,\mathbb E[tR_H(t)_{00}]
    &=\int_0^\infty k_a(e)\,V\,d{\cal N}(e/V^2)\\
    &\longrightarrow \int_0^\infty k_a(e)\,d(c\sqrt e)
      =\frac{\pi c}{2}\sqrt a .                                    \tag{22}
 \end{aligned}
\]
In detail after integration by parts the integrand is \(a(a+e)^{-2}V{\cal N}(e/V^2)\), dominated by \(Ca\sqrt e/(a+e)^2\), integrable at both endpoints. There is no atom at zero in the expected infinite law by (13); the endpoint at infinity vanishes by the finite distribution mass. Combining (19), (22), the weighted dense approximation in §4, and the uniform \(k_1\) bounds proves
\[
         \mathbb E\xi'_L\ \longrightarrow\ \nu
         \quad\hbox{vaguely},\qquad \nu([0,e])=c\sqrt e.              \tag{23}
\]
This step does not infer convergence on shrinking energy windows merely from existence of the thermodynamic IDS; it proves exactly the needed moving-window statement. In particular the expected number on any fixed compact half-line interval converges, since the limit has no atoms, and uniform compact-mass bounds hold. For the marked mean, the identical law of all \(H_B\) and (23) imply for product tests \(h(q)f(e)\)
\[
 \mathbb E{\cal M}'_L(hf)
   =\left(\frac1{K^d}\sum_B h(q_B)\right)\mathbb E\xi'_L(f)
   \longrightarrow\left(\int_Q h(q)\,dq\right)\nu(f).                \tag{24}
\]
The center sums are a Riemann sum with mesh \((\ell+1)/L\to0\) and uncovered boundary fraction tending to zero. Density of product tests and uniform compact-mass estimates extend (24) to all compactly supported continuous functions.

It remains to prove that independent blocks rarely contain two of the extreme eigenvalues. Fix \(M<\infty\) and let \(J_B=N_B(M/V^2)\). Equations (14),(15) give
\[
 \max_B \mathbb E J_B\le C\sqrt M\, n_B/V=o(1),
 \qquad
 \sum_B\mathbb E[J_B(J_B-1)]
       \le C^2 M K^d n_B^2/V^2=o(1).                                \tag{25}
\]
The latter is \(O(n_B/V)\) since \(K^d n_B\le V\). In particular block superposition is an infinitesimal array of independent, asymptotically single-point measures on every compact energy range.

For completeness let \(g\ge0\) be continuous on \(Q\times[0,\infty)\) with support in energy \([0,M]\). Define \(p_B=1-\mathbb E e^{-{\cal M}'_{L,B}(g)}\), where the block subscript means the contribution of that block alone. On \(J_B\le1\), \(1-e^{-{\cal M}'_{L,B}(g)}\) equals the sum over its points of \(1-e^{-g}\). On \(J_B\ge2\) the absolute difference is at most \(J_B\le J_B(J_B-1)\), because the elementary inequality \(1-\prod_j(1-a_j)\le\sum_j a_j\) holds for \(a_j\in[0,1]\). Equation (25) therefore yields
\[
 \sum_B p_B=\mathbb E{\cal M}'_L(1-e^{-g})+o(1)
              \longrightarrow \int_Q\int_0^\infty(1-e^{-g(q,e)})\,\nu(de)dq .
\]
Moreover \(\max_B p_B\le\max_B\mathbb E J_B\to0\), and \(\sum_Bp_B\) is bounded. Independence implies
\[
 \mathbb E e^{-{\cal M}'_L(g)}
          =\prod_B(1-p_B)
          \longrightarrow
          \exp\left[-\int_Q\int_0^\infty(1-e^{-g(q,e)})\,\nu(de)dq\right].           \tag{26}
\]
This is the Poisson random measure Laplace functional. The uniform expected mass bound on every compact set gives tightness of these random Radon measures for the vague topology (apply Markov to a countable compact exhaustion and choose growing mass bounds); uniqueness of their Laplace functionals identifies the limit. By (21) and the fact that \(u\mapsto e^{-u}\) is 1-Lipschitz for \(u\ge0\), the same result holds for \({\cal M}_L\), which is a positive measure rather than an integer-valued one. Taking \(g(q,e)=f(e)\) proves the unmarked statement because \(Q\) is compact and the marginal of \({\cal M}_L\) in energy is precisely \(\xi_L\). The transformation \(e\mapsto c\sqrt e\) carries \(\nu\) to Lebesgue measure, including the zero endpoint. Equations (4),(5) follow from the standard arrival times of the unit Poisson process, or directly from convergence of the point counts on each compact interval with atomless endpoints. To justify fixed ordered arrivals globally, first choose \(M\) so the limiting probability of fewer than \(k\) points on \([0,M]\) is arbitrarily small, then apply convergence on that compact interval. This also proves the joint ordered version.

## 6. Actual barycenter marks and macroscopic localization

We finish with the relation between the measure of eigenstate masses and a genuine one-point mark for each eigenstate. It is not necessary to assume a priori that the eigenfunctions are localized uniformly over extreme spectral windows.

Here is a deterministic observation. Suppose a sequence of finite positive measures on \(Q\times[0,\infty)\), each of the form
\[
 \rho_n=\sum_j m_{j,n}\otimes\delta_{e_{j,n}},
 \quad m_{j,n}\text{ probability measures on }Q,
\]
converges vaguely to a locally finite point measure \(\rho=\sum_j\delta_{(q_j,e_j)}\) with simple energy coordinates (all distinct), none at zero. Suppose also that the finite measures' energy marginals are the corresponding point counts, as in the display. Choose finite \(M>0\) such that \(\rho(Q\times\{M\})=0\). Then the energy-marginal counts on \([0,M]\) converge and, being integers, equal the limiting count eventually. The ordered energy coordinates on that compact range converge to their limiting coordinates: isolate each of the finitely many distinct energies by disjoint small intervals with boundary missing the limit. Each contains precisely one energy eventually, and all other energy points in \([0,M]\) vanish eventually. For each such limiting atom choose a compactly supported continuous energy function equal to one on a neighborhood of it, and zero on neighborhoods of all the other limiting atoms in the selected range, with support in an interval containing just that atom. Eventually its integral against \(\rho_n\) with any continuous spatial multiplier is exactly integration against the one corresponding \(m_{j,n}\). Vague convergence proves \(m_{j,n}\Rightarrow\delta_{q_j}\). Hence the barycenters converge to \(q_j\), and their total spatial variances converge to zero since \(Q\) is compact and \(q\mapsto|q|^2\) is continuous. This proves convergence of the associated barycenter point measures on finite ranges and of ordered individual spatial variances whenever there are sufficiently many limiting points. The same reasoning handles a sequence with arbitrary behavior outside the selected compact range since each test has compact support.

For the Poisson random measure (26) energy points are distinct almost surely: the intensity has no energy atoms, and on a compact interval the finite list of points has iid coordinates conditional on its count. Also zero and each fixed positive \(M\) carry no atom almost surely. The random measures \({\cal M}_L\) converge in the space of Radon measures on the locally compact second-countable space \(Q\times[0,\infty)\), with its metrizable vague topology; this space is Polish. The deterministic observation therefore applies under a Skorokhod representation of convergence in law (or the equivalent continuous mapping argument on the class with integer energy marginal). First use bounded energy ranges with endpoints outside the limiting support, then let \(M\to\infty\) for the ordered states. It proves exactly the barycenter point convergence and (8), since convergence in law to the deterministic value zero implies convergence in probability. Conditional on the limiting energies their marks are iid uniform in \(Q\) by the product intensity, which also proves the joint interpretation asserted after (8).

## 7. Scope, prior inputs and references

The exact conditional density (10) is classical for this model, and the ordinary Minami and Poisson spectral-statistics mechanisms are not asserted to be new. Minami's iid Anderson result [M] and the general localized-regime/edge results of Germinet–Klopp [GK1,GK2] are the principal antecedents. The present proof needs neither a bounded single-site density nor a linear Wegner estimate, nor an application of positive-energy localization to every changing finite-volume spectral window. It uses only the edge-specific square-root conditional resolvent estimate, interlacing, finite-range independence, zero-energy fractional-moment decay, and the exact IDS coefficient. In particular the square-root coefficient and the all-coupling two-dimensional zero decay are indispensable antecedents, not claims reproduced as new. The spectral/spatial Poisson limit and actual finite box minimum law are distinct conclusions.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the vertex reinforced jump process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349. https://arxiv.org/pdf/1507.07944v4 . Potential law, finite marginals and nonnegativity.

[D] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531. https://arxiv.org/pdf/2211.10268v4 ; https://ems.press/journals/jst/articles/14298632 . Actual Eqs. (3),(5),(7)–(10), Theorem 4, Lemma 16 Eqs. (69)–(73), Theorems 7 and 8 and Corollary 9; their Theorem 1 and the p.9 discussion give the logarithmic-loss background to [S].

[WZ] J. Wang and X. Zeng, *Exponential decay of fractional moments in the H^{2|2} model on Z^2*, arXiv:2610.10982v2 (October 22, 2026). https://arxiv.org/pdf/2610.10982v2 . Actual Eq. (2) and first bound of Theorem 2.

[S] B. Stone, *Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model*, January 1, 2027. https://github.com/blakestone-x/math/blob/0e4a9c94a66d7b245b4b725441f80ce1fccea768/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/paper.md . Exact unnormalized coefficient and regimes, especially its Eq. (4) and entrywise Green-column mechanism. This paper is a logical dependency.

[M] N. Minami, *Local fluctuation of the spectrum of a multidimensional Anderson tight binding model*, Commun. Math. Phys. 177 (1996), 709–725. https://doi.org/10.1007/BF02099519 .

[GK1] F. Germinet and F. Klopp, *Spectral statistics for random Schrödinger operators in the localized regime*, J. Eur. Math. Soc. 16 (2014), 1967–2031. https://arxiv.org/abs/1011.1832 ; https://ems.press/journals/jems/articles/11822 .

[GK2] F. Germinet and F. Klopp, *Enhanced Wegner and Minami estimates and eigenvalue statistics of random Anderson models at spectral edges*, author preprint https://webusers.imj-prg.fr/~frederic.klopp/papiers/min_imp3.pdf . Classical spectral-edge Poisson results for Anderson models are antecedent; they are not claimed to be new here.

The preceding proof concerns the specified correlated potential and constant couplings; Section 8 extends it to the indicated random-coupling regimes. The proof leaves open the point process in the nonlocalized or critical higher-dimensional regimes and makes no universality claim there. The exact conclusions are compatible with the distinct transient lower-edge Weyl behavior. No experimental, numerical simulation, or hardware claim is used.

## 8. Random-coupling extension, including moment-free one-dimensional laws

We now use the actual unbounded random-coupling operator, with iid edge weights \(0<W_{xy}<\infty\) and, conditionally on the entire array \(W\), the Sabot–Zeng auxiliary potential. Replace (1) by
\[
       H=2\operatorname{diag}\beta-P^W,\qquad
       (P^W u)_x=\sum_{y\sim x}W_{xy}u_y .
\]
All statements use this unnormalized operator; for random weights there is no scalar normalization by \(W\). The definition of the IDS, local eigenvectors and marks is otherwise the same.

**Theorem 2 (iid couplings).** Every conclusion (3)–(8) of Theorem 1 holds for (a) dimension one with *any* iid strictly positive finite coupling law, without finite positive or negative moments, or (b) dimension two with any iid strictly positive finite-mean coupling law. The coefficient is the exact positive constant (2) for this random-weight model, with expectation over both the coupling and the auxiliary potential. In dimension one there is the independent-perpetuity representation
\[
 c=\sqrt{2/\pi}\ \mathbb E[(1+T_++T_-)^{-1/2}],
 \qquad T_\pm=\sum_{j\ge1}\prod_{k=1}^j (B_k^\pm)^2,
\]
where the two arms are independent iid sequences, and \(B\) conditional on the coupling \(w\) has the inverse-Gaussian density
\[
 \sqrt{w/(2\pi)}\,b^{-3/2}\exp[-w(b+b^{-1}-2)/2],\qquad b>0.
\]
These constants and the almost sure self-adjoint infinite operator follow from [R, Theorem, §2, §5–6] cited below. The random-weight point process is the additional assertion here. In particular this is not an extrapolation from constant-\(W\) physics or from gamma-distributed couplings.

**Proof.** We show explicitly the inputs to the preceding proof that need adjustment.

*Conditional local estimates and independence.* Conditionally on the full infinite edge-weight field, the actual marginal on any finite region has exactly (9), with \(w\) in the Schur complement the vector of local edge weights and \(\eta_i=\sum_{j\notin F:j\sim i}W_{ij}\). This is the conditional finite-weight law [SZ] used and spelled out in [R, §2]. For each realization all sums are finite, no moment assumption is necessary, and the positive definiteness and Schur argument are unchanged. Thus the inequalities (13)–(15) hold even conditionally on the *full* \(W\), uniformly in it. In particular for every finite region \(F\) and \(i\in F\),
\[
                \mathbb E[tR_F(t)_{ii}\mid W]\le C_3\sqrt t.          \tag{27}
\]
To see (15) condition first also on \(\beta_{F\setminus i}\); the count for the principal minor depends only on that potential and the already fixed weights. Use the marginal law on \(F\setminus i\) for the second (14) factor. Conditional absolute continuity likewise gives finite-matrix simplicity: for each fixed array of finite internal hopping values choose sufficiently separated positive diagonals to show the discriminant is not the zero polynomial.

For the block independence, the full conditional Laplace transform of the potential on a union of finite sets with test coordinates \(\lambda_x\ge0\) (and zero test coordinates elsewhere) is
\[
 \prod_x(1+\lambda_x)^{-1/2}
 \prod_{\{x,y\}}
 \exp[-W_{xy}(\sqrt{1+\lambda_x}\sqrt{1+\lambda_y}-1)] .
\]
Only edges incident to the union contribute. If distinct blocks have no joining edge, this factors as a product of transforms for each single block, and each factor depends only on the weights on edges incident to its own block. In particular the conditional law of the potential vector on each block depends only on this incident set of weights. The sets of incident edges for distinct blocks are disjoint (an edge incident to both would be a joining edge). Conditional independence and iid weights therefore imply that their joint arrays of internal weights and local potentials are independent without conditioning, and by stationarity the finite block matrices are identically distributed. This is exactly the independence needed for (25)–(26), including when the blocks are separated by just one unused layer.

*Operator and positive comparison.* For arbitrary iid positive finite couplings in any dimension, [R, §2] proves almost sure essential self-adjointness of this operator on finite-support functions using the proper intrinsic path metric with lengths \(\min(1,1/W_{xy})\), without imposing bounded hopping or moment assumptions. The operator is nonnegative from its principal compressions. Its operator core is therefore a form core: approximate vectors in the operator domain in the graph norm, which dominates the nonnegative square-root form norm by the spectral theorem, and then use that the operator domain is itself a form core. Consequently the positive finite principal resolvents increase entrywise to the infinite resolvent as in §3. The finite path expansion and Schur arguments work separately for any realization of the weights: the finite symmetric nonnegative adjacency matrix scaled by the potential diagonal has spectral radius less than one by positive definiteness, regardless of their sizes. For the infinite comparison, pass finite boundary identities to exhaustion limits; the boundary of each fixed finite \(B\) contains finitely many edges with finite weights. In particular (27) extends to infinite \(F\) by monotone convergence also in conditional expectation. The trace identities are valid, and the analogue of (17) starts from
\[
 0\le t(R_F(t)_{xx}-R_B(t)_{xx})
 \le \min\left(1,\sum_{(u,v)\in\partial_{\rm e}B}
                  W_{uv}H_B^{-1}(x,u)\right).                       \tag{28}
\]
Thus only the expectation of this boundary expression needs a new estimate; no global deterministic upper hopping bound is assumed.

*Dimension two with finite mean.* Our all-weight planar localization theorem [P, Theorem 1, displayed Eq. (2)] gives, for every \(0<p<1/2\), constants depending on the coupling law and on \(p\) such that
\[
 \mathbb E[H_B^{-1}(x,u)^p]\le C_pe^{-m_p|x-u|_1}
\]
for every finite region of the lattice, under precisely the conditional wired potential marginal above. Choose \(0<s<1/4\). Then
\[
 \begin{aligned}
 \mathbb E[(W_{uv}H_B^{-1}(x,u))^s]
 &\le (\mathbb E W_{uv}^{2s})^{1/2}
                 (\mathbb E H_B^{-1}(x,u)^{2s})^{1/2}\\
 &\le C'e^{-m_{2s}|x-u|_1/2}.
 \end{aligned}
\]
The finite mean guarantees the fractional weight moment; no independence of the weight and the Green matrix is asserted or needed. The subadditive \(s\)-power applied to (28) gives exactly (17), with different constants. Thus a sufficiently large logarithmic buffer \(r_L\) suffices for every step of §4. The exact strictly positive IDS coefficient for this whole class is [R, §5 and Theorem], applied to the same operator. Hence all remaining arguments in §§5–6 are unchanged.

*Dimension one without any moments.* Here a moment bound on \(W\) cannot be assumed, and the preceding Cauchy–Schwarz step would not be valid. Instead the explicit joint tree representation in [R, §6] supplies the two independent iid ratio sequences with conditional density in the theorem. Let \(U_x=\widehat G(o,x)/\widehat G(o,o)\), where \(\widehat G\) is the increasing zero-energy principal Green limit. Their proof constructs this field with
\[
 \widehat G(o,x)=U_x/g,\qquad g\sim p_0\ \text{independent of the ratio arrays and }W ,
 \qquad \mathbb E U_x^s=q_s^{|x|},\quad q_s=\mathbb E B^s<1,
\]
for \(0<s<1\). The strict inequality is pointwise conditional on each finite positive \(w\) by strict Jensen and \(\mathbb E[B\mid w]=1\); integrating gives strict inequality also for any original iid law. For \(0<s<1/2\), the independent Gamma source has finite inverse \(s\)-moment by (11). Thus for \(m=-\log q_s>0\),
\[
             \mathbb E[\widehat G(x,u)^s]\le C e^{-m|x-u|} ,
\]
using stationarity to move the root. The finite-matrix monotonicity gives the same upper bound for \(H_B^{-1}(x,u)\) uniformly in finite \(B\). This argument does not invoke moments of the couplings themselves.

Let \(r_L=\lceil A_0\log V\rceil\) and take \(mA_0>4\). For each interval block \(B\), let \(A_B\) be the event that both of its two exterior edge weights are at most \(\exp(mr_L/(2s))\). On \(A_B\), the expectation of the difference in (28) at a site with \(D_B(x)\ge r_L\) is at most
\[
  \sum_{(u,v)\in\partial_{\rm e}B} 
           e^{mr_L/2}\ \mathbb E[H_B^{-1}(x,u)^s]
         \le 2C e^{-mr_L/2} .
\]
The other event is measurable in the coupling field alone; it has probability at most \(2\mathbb P\{W>\exp(mr_L/(2s))\}\to0\) because the coupling is finite almost surely. Crucially on that event we use (27) instead of bounding the resolvent difference by one:
\[
 \mathbb E[1_{A_B^c}\,t(R_F(t)_{xx}-R_B(t)_{xx})]
 \le C_3\sqrt t\,\mathbb P(A_B^c)
 \le 2C_3\sqrt t\,\mathbb P\{W>\exp(mr_L/(2s))\}.
\]
Both inequalities are uniform in the translated blocks and in the containing finite or infinite \(F\). At the extreme scale \(t=a/V^2\), summing over all interior sites makes their sum \(o(1)\), since \(V e^{-mr_L/2}=o(1)\) and \(V\sqrt t=\sqrt a\). The boundary and unused sites again have \(o(V)\) number and use (27). This proves (18)–(20) without a finite positive or negative coupling moment. The exact coefficient and perpetuities come from [R, §6], and the same weighted test approximation, independence and edge Minami bounds prove all the claimed energy and spatial limits. \(\square\)

Additional immutable dependencies:

[R] B. Stone, *Exact square-root IDS criterion for the Sabot–Zeng random potential with arbitrary iid couplings*, January 1, 2027, https://github.com/blakestone-x/math/blob/446857cf84cb5e593051db1c871395e7f29602c2/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/ArbitraryIidCouplings-ExactSquareRootIDS-Criterion/paper.md . Actual §2 operator and finite laws, §5 planar all finite mean, §6 tree representation, independent Gamma and perpetuity coefficient. The classical finite-tree inverse-Gaussian mixing law of Sabot–Tarrès (JEMS 17 (2015), 2353–2378, remark after Theorem 2, p.2358) is an explicitly inherited antecedent to the one-dimensional field calculation; no first tree-factorization claim is made.

[P] B. Stone, *Planar LERRW all-weight finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027, https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md . Actual Theorem 1, Eq. (2), uniform random-coupling fractional-moment localization. Its antecedent Wang–Zeng constant-coupling method and the Basu–Dhar–Kozma–Velusamy question are credited there and not re-proved here.

We do not claim that arbitrary infinite-mean iid couplings in dimension two have the same spectral process, because the currently used planar localization and positive square-root coefficient inputs were proved for finite-mean laws. The moment-free dimension-one result uses the separate tree factorization and conditional truncation argument, rather than presuming that finite mean can be dropped from the planar theorem.
