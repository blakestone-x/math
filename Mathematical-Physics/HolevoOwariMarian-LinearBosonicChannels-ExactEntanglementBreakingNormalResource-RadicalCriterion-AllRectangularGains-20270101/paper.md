# Entanglement breaking for arbitrary rectangular linear bosonic gains: exact normal-resource criterion and the sharp radical obstruction

## Abstract

For finite-mode linear bosonic channels with arbitrary real rectangular gain \(X\), entanglement breaking is equivalent to the multiplier belonging to the pointwise-continuous closure of convex sums of products of ordinary state characteristic functions, with the second factor evaluated on \(X^{T}z\). This is the familiar approximate teleportation mechanism expressed as a noise-resource criterion, with the old covariance and teleportation identities credited. The new point is exactly when the closure can be removed uniformly over all entanglement-breaking channels of a fixed gain. It can be removed if and only if the active input label space \(\operatorname{im}X^T\) is symplectic, where the zero space is included. In that case every such channel admits an actual normal separable density operator resource whose joint Weyl characteristic recovers the multiplier exactly; no energy bound is assumed. For a nonzero radical, we construct an explicit entanglement-breaking channel of that same gain admitting no such normal resource. The obstruction is quantitative in the sense of a strict quadratic energy inequality for every normal resource component: the missing classical center would have to be measured by an ideal sharp quadrature, which cannot be a deterministic quadrature of any normal resource state. The gain may be rectangular or singular, and the PPT commutator form need not be invertible. When the PPT form is nondegenerate, the theorem gives the exact corresponding symplectic-row separable-output characterization. The scalar-gain balanced and unbalanced beam-splitter specialization, complete finite Fock decision and explicit PPT non-EB example are treated in the companion [7].

## 1. Definitions and statement

Write \(J_k=\bigoplus_{j=1}^k\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\), \([R_j,R_\ell]=i(J_k)_{j\ell}\) and \(W_k(z)=e^{iz^TR}\) on \(k\) oscillator modes. Define \(\chi_\rho(z)=\operatorname{tr}\rho W_k(z)\). The displacement \(D_k(x)\) is chosen with \(D_k(x)^*R D_k(x)=R+x\). The transpose \(\Theta_k\) is taken in the Fock basis, with time reversal \(L_k=\operatorname{diag}(1,-1,\ldots,1,-1)\), and \(\Theta_k^*W_k(z)=W_k(L_k z)\). Parity \(\Pi_k\) sends \(R\) to \(-R\).

Let \(\Phi\) be a normal channel from \(n\) to \(m\) oscillator modes satisfying
\[
 \Phi^* W_m(z)=f(z)W_n(X^Tz),\qquad
 X:\mathbb R^{2n}\to\mathbb R^{2m},\quad f(0)=1 .
 \tag{1}
\]
The function \(f\) is continuous (divide the output characteristic of a vacuum input by the strictly positive Gaussian \(\chi_{\rm vac}(X^Tz)\)). No moment hypothesis is imposed. Entanglement breaking (EB) means that every bipartite output is separable, where separability is trace-norm closure of the convex hull of product states. Complete copositivity, or PPT, means \(\Theta_m\circ\Phi\) is CP, equivalently \(\Phi\circ\Theta_n\) is CP.

Define the set
\[
 {\cal R}_X=\left\{ f(z)=\operatorname{tr}\omega
   \big(W_m(z)\otimes W_n(X^Tz)\big):
       \omega\text{ a normal separable density operator on }m+n\text{ modes}
             \right\}.
 \tag{2}
\]
The second tensor factor has no missing transpose: the reference transpose and parity have been absorbed into the choice of resource. Every product resource gives \(\chi_\sigma(z)\chi_\eta(X^Tz)\). Call \(\overline{\mathcal R}_X^{\,c}\) the set of limits of sequences of finite convex combinations of such products, with pointwise convergence and limiting function continuous at zero and equal to one there. These restrictions on the topology exclude discontinuous singular characteristic functions. The finite-sum definition is equivalent to taking limits of (2) since normal separable states are trace-norm limits of finite product-state mixtures (and each mixed local state can be spectrally approximated by pure states).

**Theorem 1 (all gains).** Let \(Y=\operatorname{im}X^T\) in the input label space, with skew restriction \(J_n|_Y\).

(a) For all finite \(n,m\) and all real \(X\), the channel (1) is EB if and only if \(f\in\overline{\mathcal R}_X^{\,c}\).

(b) If \(Y\) is symplectic, meaning \(J_n|_Y\) is nondegenerate on \(Y\) (including \(Y=\{0\}\)), then
\[
                    \overline{\mathcal R}_X^{\,c}=\mathcal R_X.
 \tag{3}
\]
In particular EB is equivalent to exact representation (2). This includes every invertible square gain, even when the PPT form \(J_m+XJ_nX^T\) is singular, and also a class of rank-deficient or rectangular gains.

(c) If \(Y\) has a nonzero radical, then the inclusion in (3) is strict. For this very gain \(X\) there exists a normal EB channel with multiplier \(f\in\overline{\mathcal R}_X^{\,c}\setminus\mathcal R_X\). The counterexample may be chosen Gaussian, and requires no unbounded input-energy approximation to define the actual EB channel. This is a failure of the particular ordinary-resource representation (2), not a failure of general measure-and-prepare representability.

(d) For a nondegenerate PPT form
\[
                               S=J_m+XJ_nX^T,
 \tag{4}
\]
choose a real \(C\) with \(C J_m C^T=S\). The channel is PPT if and only if \(f(z)=\chi_\tau(C^Tz)\) for a unique normal state \(\tau\) on \(m\) modes, by the usual Weyl CP test. Let \(A=C^{-1}\), \(B=C^{-1}X\). The row \([A\,B]\) has canonical symplectic Gram \(J_m\) and extends to a full real symplectic transformation on the combined \(m+n\) modes. Then (2) is equivalent to saying \(\tau\) is the first \(m\)-mode reduced output of this transformation applied to a normal separable input. When \(Y\) is symplectic there is no closure in this statement; in other cases use the continuous-characteristic closure. If (4) is singular, (2) is still meaningful and (a)--(c) remain valid; we do not replace the resulting degenerate CCR form by an ordinary \(m\)-mode state.

The closure criterion (a) is an explicit consequence of the classical continuous-variable teleportation/measure-and-prepare mechanism, not a claim of first asymptotic simulation. Holevo's general EB representation [1,2], covariant phase-space measurement theory [1], Marian--Marian's arbitrary-resource characteristic factorization [3], and the covariant-channel teleportation simulation [4] are antecedents. Owari et al. [5, Appendix A, Lemma 4] already give the unit-gain non-Gaussian PPT multiplier criterion; the general Weyl multiplier CP criterion is standard [6]. The new structural statements are the removal of the closure exactly for symplectic active label subspaces, the actual normal separable resource on that class without energy hypotheses, and the necessity of the closure for every gain with a radical. The Gaussian EB theory of [1, Theorem 2] already allows sharp measurements in its decomposition; the distinction here concerns the special resource form (2) with both factors normal.

## 2. Closure criterion for arbitrary rectangular gain

We prove (a), including the requested normality of the limits. The standard covariant phase-space POVM on \(n\) modes with normal seed \(\beta\) is
\[
 M_\beta(dx)=(2\pi)^{-n}D_n(x)\beta D_n(x)^*dx .
\]
It is normalized by Weyl orthogonality. Its measurement law on \(\rho\) has characteristic
\[
 \int e^{iu^Tx}\operatorname{tr}[\rho M_\beta(dx)]
                         =\chi_\rho(u)\chi_\beta(-u).
 \tag{5}
\]
To verify (5) one can use the Hilbert-Schmidt Wigner overlap formula
\(\operatorname{tr}\rho D(x)\beta D(x)^*=(2\pi)^n\int W_\rho(y)W_\beta(y-x)\,dy\).
For finite Fock matrices all integrals converge and ordinary Fourier convolution gives (5); passage to arbitrary normal states follows by trace-norm approximation and contraction of measurements. Using \(\beta=\Pi_n\eta\Pi_n^*\), prepare \(D_m(Xx)\sigma D_m(Xx)^*\) on outcome \(x\). The channel so obtained is normal EB, with characteristic
\[
              \chi_\rho(X^Tz)\chi_\sigma(z)\chi_\eta(X^Tz).
 \tag{6}
\]
Thus every finite convex sum of the factors in (2) is the multiplier of a normal EB channel.

We recall a useful convergence argument rather than assume that pointwise Weyl tests already give trace-norm convergence. The \(k\)-mode Husimi probability law \(Q_\rho\) (measurement by the vacuum seed) has characteristic \(\chi_\rho(z)e^{-|z|^2/4}\). A family of states is relatively trace-norm compact exactly when its Husimi laws are tight. The reverse direction is the only nontrivial one: the effect
\[
 M_R=(2\pi)^{-k}\int_{|x|\le R}|x\rangle\langle x|dx
\]
is a compact positive trace-class operator with \(0\le M_R\le I\). If all \(\operatorname{tr}\rho M_R\ge1-\delta\), choose a finite-rank spectral projection \(P\) with \(M_R\le P+\tfrac12(I-P)\). The inequality \(\operatorname{tr}\rho(I-P)\le2\delta\), together with
\(\|\rho-P\rho P\|_1\le2\sqrt{\operatorname{tr}\rho(I-P)}\), gives uniform finite-dimensional compression. The compression estimate follows by factoring \(\rho^{1/2}\) and Hilbert-Schmidt Cauchy--Schwarz. Compactness in the forward direction follows by measurement contraction in trace/total variation norm. Hence pointwise convergence of normal characteristic functions to a function continuous at zero and normalized implies trace-norm convergence to a unique normal state: apply the classical Lévy continuity theorem to the Husimi characteristic functions, obtain tightness and subsequential trace-norm convergence, and use uniqueness of the Weyl characteristic to identify all limits.

Suppose now \(f_j\to f\) as in the definition of \(\overline{\mathcal R}_X^{\,c}\). The EB channels of (6) and their finite mixtures have, on any input state \(\rho\), output characteristics tending pointwise to
\(\chi_\rho(X^Tz)f(z)\), continuous at zero and normalized. The preceding argument shows these output states converge in trace norm, and if (1) is a prescribed channel with multiplier \(f\), the limit is its output. On any bipartite trace-class operator, convergence follows by trace-norm approximation by finite sums of product trace-class operators; for the simple tensors, use the one-system trace-norm convergence and extend to arbitrary trace-class inputs by linear decomposition into positive operators. Normal channels tensored with the identity are trace-norm contractions, so the approximation is uniform in the sequence. Closedness of the separable state set now proves that \(\Phi\) is EB. This argument also constructs the normal CPTP limit if one starts only with the multiplier sequence: the trace-norm limit map is trace preserving and linear, and all finite auxiliary matrix extensions are positive by norm convergence, so it is CP. Its trace-class formulation yields a normal dual map. No uniform energy cutoff or infinite-energy state is needed.

Conversely let \(\Phi\) be EB. Use \(n\) two-mode squeezed vacuum pairs \(\gamma_r\) of finite squeezing \(r\ge0\), with input system \(A\) and reference \(B\), both of \(n\) modes. Their EPR characteristic is
\[
              \operatorname{tr}\gamma_r[W_n(u)\otimes W_n(-L_nu)]
                         =\exp(-e^{-2r}|u|^2/2).
 \tag{7}
\]
This follows from the commuting quadratures \(R_A-L_nR_B\), of covariance \(e^{-2r}I\). Put \(\omega_r=(\Phi\otimes{\rm id})(\gamma_r)\), a normal separable state on \(m+n\) modes. Partial transpose on \(B\) followed by parity on \(B\) produces another normal separable state \(\widetilde\omega_r\). This is justified on separable states through normal product-state integrals [2], not by asserting that partial transpose is a bounded map on the whole infinite-dimensional trace class. Then (1) and (7) give
\[
 \begin{aligned}
 f_r(z)
 &=\operatorname{tr}\widetilde\omega_r
             [W_m(z)\otimes W_n(X^Tz)]\\
 &=\operatorname{tr}\omega_r
             [W_m(z)\otimes W_n(-L_nX^Tz)]\\
 &=f(z)\exp(-e^{-2r}|X^Tz|^2/2).
 \end{aligned}
 \tag{8}
\]
Thus \(f_r\in{\cal R}_X\) and \(f_r\to f\) pointwise. For each \(r=j\) approximate \(\widetilde\omega_j\) within \(1/j\) in trace norm by a finite mixture of pure products; their joint characteristic values differ from \(f_j\) by at most \(1/j\) uniformly in \(z\). Therefore \(f\in\overline{\mathcal R}_X^{\,c}\). This completes (a). The same characteristic identities are behind teleportation simulation, but (8) itself does not establish existence of a single limiting **normal separable resource**. That is the separate compactness issue resolved next.

## 3. Exact normal resources when the sampled input labels are symplectic

Suppose \(Y=\operatorname{im}X^T\) is symplectic of dimension \(2q\), \(0\le q\le n\). By symplectic linear algebra there is a symplectic basis of the input label space whose first \(2q\) vectors span \(Y\): choose a basis on \(Y\) and extend using the symplectic orthogonal complement. Changing input Weyl coordinates by the corresponding fixed metaplectic transformation is harmless, since normal pure/mixed states are bijected by this unitary. In those coordinates \(X^Tz\) has only its first \(2q\) entries possibly nonzero, and
\[
                           X^Tz=(B^Tz,0),\qquad
                     B:\mathbb R^{2q}\to\mathbb R^{2m}
                   \ \text{injective}.
 \tag{9}
\]
The case \(q=0\) is immediate: the channel is a replacement \(\rho\mapsto\sigma\), and \(f=\chi_\sigma\) with an arbitrary second seed. Hence assume \(q>0\). The characteristic of the input resource depends only on its reduced \(q\)-mode density; any such density can be realized by appending a pure vacuum spectator state. It is therefore enough to prove (3) for reduced gains (9).

Consider the space \(\mathcal P(\mathbb R^{2m})\) of ordinary probability measures with its weak topology, a Polish space. For normal pure states \(p\) on \(m\) modes and \(q'\) on \(q\) modes, let \(\mathscr L_B(p,q')\) be the law of \(U+B V\), where \(U,V\) are independent with respective Husimi laws \(Q_p,Q_{q'}\). Its characteristic is
\[
 \widehat{\mathscr L_B(p,q')}(z)=
       \chi_p(z)\chi_{q'}(B^Tz)
                 \exp[-(|z|^2+|B^Tz|^2)/4].
 \tag{10}
\]
The smoothing factor is fixed, strictly positive, independent of the two states. In particular the smoothed law determines the unsmoothed multiplier uniquely. This does not require (4) to be nondegenerate or a passive physical realization; the sum here is just an ordinary sum of independent Husimi random vectors.

**Lemma 1.** If independent pairs \(U_j,V_j'\) have \(U_j+V_j'\) tight in Euclidean space, there exist deterministic \(a_j\) with \(U_j-a_j\) and \(V_j'+a_j\) both tight. If \(V_j'\) is supported on a fixed linear subspace \(F\), the choices \(a_j\) can be made in \(F\).

For the first assertion choose \(R_0\) so \(\mathbb P(|U_j+V_j'|\le R_0)\ge9/10\) uniformly. Conditioning on \(V_j'\) gives an \(a_j\) with \(\mathbb P(|U_j-a_j|\le R_0)\ge4/5\). Independence gives
\[
    \tfrac45\mathbb P(|V_j'+a_j|>R+R_0)
                 \le \mathbb P(|U_j+V_j'|>R),
\]
proving tightness of the second translated family. Choose now a fixed \(R_1\) with probability at least \(4/5\) for \(|V_j'+a_j|\le R_1\), and the symmetric inequality gives tightness of the first translated family. If \(V_j'\in F\), then tightness of \(V_j'+a_j\) implies that \(P_{F^\perp}a_j\) is uniformly bounded: its norm is deterministic and at most the translated vector norm. Replace each \(a_j\) by \(P_Fa_j\); the modifications are uniformly bounded and preserve tightness.

**Lemma 2.** The set \(\mathscr K_B=\{\mathscr L_B(p,q'):p,q'\text{ pure}\}\) is weakly closed in \(\mathcal P(\mathbb R^{2m})\).

Indeed take a weakly convergent sequence of these laws. Apply Lemma 1 to \(U_j,B V_j\) with \(F=\operatorname{im}B\). Displace \(p_j\) by \(-a_j\); displace \(q'_j\) by \(B^{-1}a_j\), which exists uniquely in the reduced input space since \(a_j\in F\) and \(B\) is injective. These translations cancel in (10). The corresponding two Husimi families are tight: for the second, boundedness of the inverse \(B^{-1}:F\to\mathbb R^{2q}\) converts the tightness of \(BV_j+a_j\). The compactness criterion in Section 2 yields subsequences converging in trace norm to pure states \(p,q'\); rank-one density operators are closed under trace-norm convergence, since purity is trace-norm continuous. Then (10) converges pointwise to the characteristic of \(\mathscr L_B(p,q')\), which must be the weak limit. This proves closedness in the metrizable weak topology, so \(\mathscr K_B\) is itself Polish. The map \((p,q')\mapsto\mathscr L_B(p,q')\) is continuous, by measurement contraction and convolution.

Let now \(f\) be a pointwise normalized continuous limit of convex mixtures of pure-resource multipliers. Multiplication by the Gaussian factor in (10) associates probability measures \(\lambda_j\) which converge weakly by the classical Lévy continuity theorem to a probability \(\lambda\). For each \(j\), write \(\lambda_j\) as barycenter of a finite-support probability \(\nu_j\) on \(\mathscr K_B\) using its pure-product mixture.

We show these representing probabilities are tight on \(\mathscr K_B\), using only tightness of the average laws. For \(\varepsilon>0\) choose increasing closed Euclidean balls \(K_\ell\) with \(\sup_j\lambda_j(K_\ell^c)\le\varepsilon 2^{-2\ell}\). Markov's inequality gives, outside a set of \(\nu_j\)-probability at most \(\varepsilon\sum_{\ell\ge1}2^{-\ell}\le\varepsilon\), the simultaneous restrictions
\[
                         \mu(K_\ell^c)\le2^{-\ell}\quad(\ell\ge1).
 \tag{11}
\]
The set of all probability laws satisfying (11) is uniformly tight and weakly closed: \(K_\ell^c\) is open, and the map \(\mu\mapsto\mu(K_\ell^c)\) is lower semicontinuous by Portmanteau. Thus by Prokhorov it is compact, and its intersection with the closed \(\mathscr K_B\) is compact. This proves \(\{\nu_j\}\) tight. A subsequence converges weakly to a probability \(\nu\) on \(\mathscr K_B\).

For every bounded continuous \(\varphi\) on Euclidean space, \(\mu\mapsto\int\varphi\,d\mu\) is bounded continuous in the weak topology. Hence
\[
                  \int\varphi\,d\lambda
                          =\int_{\mathscr K_B}\int\varphi\,d\mu\,d\nu(\mu).
 \tag{12}
\]
In particular testing \(\varphi(x)=e^{iz^Tx}\) and dividing by the nonzero Gaussian factor recovers \(f\) from the integral of the pure-product multipliers corresponding to \(\nu\).

For actual normal realization, apply the Jankov--von Neumann selection theorem to the continuous surjection from the Polish pairs of pure states onto \(\mathscr K_B\). A universally measurable choice \(\mu\mapsto(p(\mu),q'(\mu))\) is measurable for the completion of \(\nu\). The trace-class Bochner integral
\[
                        \omega'=\int p(\mu)\otimes q'(\mu)\,d\nu(\mu)
 \tag{13}
\]
is a normal density operator, separable by approximation by simple mixtures, and has multiplier \(f\) by (10),(12). To restore the original input space, append a vacuum on the \(n-q\) spectator modes to the second factor and conjugate by the inverse of the fixed metaplectic coordinate change used for (9). This constructs exactly (2). It demonstrates normality and separability, not just existence of an abstract state on a Weyl algebra.

We have proved (3) and (b). In particular arbitrary anisotropic invertible square gains are included, with no additional assumption on the symplectic definiteness of the sum or difference forms. Opposite translations are only a compactness adjustment; they do not change the multiplier. No uniform energy boundedness of the individual states or of the resulting resource (13) is claimed.

## 4. Sharp counterexample for every nonzero radical

Suppose now \(Y\) has dimension \(2q+c\), with radical dimension \(c>0\). Choose symplectic input coordinates so that \(Y\) consists of the labels of \(q\) complete canonical modes and one position label from each of \(c\) further modes. This is the standard presymplectic normal form: split \(Y\) as nondegenerate \(2q\)-dimensional subspace plus its isotropic radical; take symplectic duals of each radical basis vector in the symplectic orthogonal complement of the first subspace, and extend to a symplectic basis of the input space. Necessarily \(q+c\le n\). As in Section 3, all calculations in these coordinates describe the original channel by fixed input unitary conjugation; the property of being representable using normal factors is unchanged.

Let \(\xi=(R,Q)^T\), where \(R\) is the column of quadratures of the \(q\) complete modes and \(Q\) is the column of commuting positions of the \(c\) center modes. They commute between the two groups. Then \(X\) on the active coordinates is a full-column-rank real matrix
\[
       B=[B_q\,B_c],\qquad
       G=B^TB=
           \begin{pmatrix} A&C\\ C^T&D\end{pmatrix}>0,
 \tag{14}
\]
with inactive columns zero in the label formula; specifically \(W_n(X^Tz)=e^{iz^TB\xi}\) in these coordinates. If \(q>0\), \(A>0\) and the Schur complement
\(K=D-C^TA^{-1}C\) is strictly positive. If \(q=0\) interpret \(A,C\) as empty and \(K=D>0\).

Let \(h_A\) be the bottom of the positive quadratic quantum Hamiltonian \(R^T A R\), with symmetric ordering (real symmetric \(A\) makes this unambiguous), on the \(q\) full modes; if \(q=0\) set \(h_A=0\). Williamson's positive-matrix symplectic diagonalization and its metaplectic representation show that this bottom is finite, is achieved by a pure centered Gaussian \(\eta_A\), and equals the sum of the positive Williamson frequencies of \(A\), in the convention \([Q,P]=i\). In particular \(\operatorname{tr} A V_{\eta_A}=h_A\), where \(V\) is the real symmetric centered covariance. In the empty case use the scalar state.

We need the following strict variance bound.

**Lemma 3.** For every normal input state \(\eta\) with finite second moments of the active quadratures \(\xi\), if \(c>0\) then
\[
       \operatorname{tr}\big(G\,V_\eta(\xi)\big)
                       \ \ge\ h_A+\operatorname{tr}\big(K\,V_\eta(Q)\big)
                       \ >\ h_A.
 \tag{15}
\]

To prove it, first trace out unused input modes. In the Schrödinger representation for the \(c\) additional modes, the joint position \(Q\) is multiplication by \(x\in\mathbb R^c\). The joint position law of a normal state is absolutely continuous: in its countable spectral decomposition as vectors in
\(\mathcal H_q\otimes L^2(\mathbb R^c)\), it is a sum of the squared \(\mathcal H_q\) norms of the wavefunctions, with the spectral weights. The same decomposition gives a measurable positive trace-class density
\[
      T(x)=\sum_j p_j|\psi_j(x)\rangle\langle\psi_j(x)|,\qquad
      \int\operatorname{tr}T(x)\,dx=1,
 \tag{16}
\]
where summation is in trace norm almost everywhere by the integrability of the nonnegative traces. All quadratic expectations of the \(R\) variables and of \(Q\) used below follow by Tonelli or Cauchy--Schwarz on these fibers. For unbounded positive quadratic forms this follows first from finite cutoffs of the spectral decomposition and monotone convergence of their nonnegative form energies. The assumed finite second moments ensure integrability of all cross terms.

Set \(\bar R=\mathbb E_\eta R\) and \(\bar Q=\mathbb E_\eta Q\). Since the \(R\) and \(Q\) groups commute, on each classical fiber \(Q=x\) the centered full quadratic form is exactly
\[
 \begin{aligned}
 (\xi-\bar\xi)^TG(\xi-\bar\xi)
 ={}&
 \big(R-\bar R+A^{-1}C(x-\bar Q)\big)^T A
       \big(R-\bar R+A^{-1}C(x-\bar Q)\big)\\
 &+(x-\bar Q)^TK(x-\bar Q).
 \end{aligned}
 \tag{17}
\]
Real scalar shifts of all quadratures of \(R\) are implemented by Weyl displacements. Consequently the first term in (17) is bounded below by \(h_A I\) as a quadratic form on every fiber, independently of \(x\) and the means. Multiplying by the positive trace-class density (16) and integrating gives the non-strict inequality in (15), since the expectation of the left side is \(\operatorname{tr}(G V_\eta(\xi))\). If \(q=0\) the first term is absent and the same assertion is immediate. Finally the position law has a Lebesgue density of total mass one; with \(c>0\) it cannot be a point mass. Thus \(\operatorname{tr}V_\eta(Q)>0\), and \(K>0\) makes the final inequality strict. In fact the covariance of \(Q\) is positive definite since any affine hyperplane has Lebesgue measure zero, but only the strict trace bound is needed.

Construct an actual normal EB channel of the original gain as follows (in the adapted coordinates). Measure on the \(q\) complete modes the covariant POVM with seed \(\Pi_q\eta_A\Pi_q^*\), and on the \(c\) further modes simultaneously their sharp positions \(Q\); discard unused modes. These POVMs commute because the groups concern distinct modes. Let the columns of classical outcomes be \(u\in\mathbb R^{2q}\), \(v\in\mathbb R^c\). Prepare the \(m\)-mode vacuum displaced by \(B_q u+B_c v\), for the given output. This is a normal measure-and-prepare channel: the joint input POVM is normalized, the displaced-vacuum state is trace-norm continuous in its classical outcomes, and the standard measure-and-prepare integral gives a normal EB channel. Equations (5) and the spectral characteristic of the sharp positions give its multiplier
\[
                        f_*(z)=\chi_{0_m}(z)\,
                                      \chi_{\eta_A}(B_q^Tz),
 \tag{18}
\]
where the second factor is one if \(q=0\). Its input characteristic is exactly \(\chi_\rho(X^Tz)\), since the characteristic of the joint measurement's outcome is the input characteristic on the commuting tensor groups multiplied by the seed multiplier for the \(q\)-mode covariant measurement. Thus the gain is the specified \(X\), not a modified rank-deficient example. This is a Gaussian channel; no new Gaussian EB criterion is claimed.

For each output coordinate basis vector \(e_i\), \(f_*(te_i)\) is an ordinary scalar characteristic function. It is the law of a sum of independent centered vacuum and \(\eta_A\) quadratures in (18). Summing its variances over \(i=1,\ldots,2m\) gives
\[
                               m+h_A,
 \tag{19}
\]
since \(\operatorname{tr}V_{0_m}=m\) and
\(\operatorname{tr}B_q^TB_q V_{\eta_A}=\operatorname{tr} A V_{\eta_A}=h_A\).
All these scalar moments are finite. By (a) the multiplier belongs to \(\overline{\mathcal R}_X^{\,c}\); directly one can also approximate (18) by product resources replacing the sharp positions by independent squeezed vacua on the \(c\) center modes with position covariance tending to zero and using vacuum on spectators. This convergence is pointwise, with no energy claim for the squeezed resources.

We prove that (18) cannot belong to \(\mathcal R_X\). Suppose it did. Every normal separable state admits a probability integral of ordinary pure product states [2]; the argument also works with mixed product factors. Thus for each coordinate \(e_i\), its scalar ordinary noise law under \(f_*\) would be a mixture of laws of independent sums
\[
             Z_i=S_i+T_i,\qquad
             S_i=e_i^TR_{\rm out}\text{ in state }\sigma,\quad
             T_i=e_i^TB\xi\text{ in state }\eta .
\]
Here different coordinates need not be jointly classical; the variance argument is separately scalar and then summed, so no nonexistent classical joint distribution of noncommuting variables is assumed.

Finite second moment of the mixture implies that for almost every component all \(2m\) scalar sums have finite second moments. Each summand in each independent pair then has finite second moment: if \(S,T\) are independent and \(\mathbb E(S+T)^2<\infty\), pick \(M>0\) with \(\mathbb P(|T|\le M)>0\); on \(|S|\ge2M,|T|\le M\), \(|S+T|\ge |S|/2\), and independence gives integrability of \(S^2\) on its tail. Interchange \(S,T\) for the other summand. It follows that the output state has finite variances in every quadrature, and the input state has finite variances of the active \(\xi\), because \(B\) has a left inverse. More explicitly, each active linear field is a fixed linear combination of the \(2m\) fields \(e_i^TB\xi\). Finite squared expectation of a field in a normal state is finiteness of the Hilbert-Schmidt norm of that field applied to the state square root, or equivalently the corresponding sum on a spectral decomposition. Cauchy--Schwarz for the fixed finite linear combination gives finiteness for the active fields, using the common natural finite-field form domains and the closed real self-adjoint linear fields. For clarity, the last domain fact follows from the Weyl relations: on the intersection of the domains of the finitely many self-adjoint linear fields \(F_i\), the difference quotient at \(t=0\) of the product \(\prod_i e^{it a_i F_i}\) is \(i\sum_i a_iF_i\) by telescoping the product and using strong continuity of each unitary. The Weyl relation identifies that product with \(e^{itF}\) times a scalar phase \(e^{O(it^2)}\), where \(F\) is the linear field with the summed label. Stone's domain criterion therefore places every such vector in \(\operatorname{Dom}F\) and identifies its action with the sum. Apply this argument to each vector in a spectral decomposition of the normal state, and then use the finite squared-norm sum.

The additive variance rule for the independent scalar components, followed by the law of total variance for each coordinate, now gives
\[
 \sum_{i=1}^{2m}\operatorname{Var}_{f_*}(i)
 \ \ge\ \int\big[
       \operatorname{tr}V_\sigma(R_{\rm out})
        +\operatorname{tr}(G V_\eta(\xi))
               \big]\,d\nu(\sigma,\eta).
 \tag{20}
\]
Here the means of the two components may individually vary without a common bound; the law of total variance concerns the finite-variance sum \(Z_i\) and its conditional mean, so this is harmless. The integrands on the right are nonnegative and finite almost everywhere by the argument just given. For every normal output \(\sigma\) with finite variances, \(\operatorname{tr}V_\sigma\ge m\): each pair has \(\operatorname{Var}Q+\operatorname{Var}P\ge1\), by the uncertainty relation or by displacing its mean to zero and using \((Q^2+P^2)/2\ge1/2\). Lemma 3 gives \(\operatorname{tr}(G V_\eta)>h_A\) in every component. Thus the integral in (20) is strictly larger than \(m+h_A\): its integrand exceeds that constant almost surely and a nonnegative measurable strictly positive function has strictly positive integral. This contradicts (19). Hence \(f_*\notin\mathcal R_X\). Statement (c) follows for every gain whose sampled labels have a radical, including any number of complete and commuting sampled modes.

The argument deliberately concerns the representation (2). The channel itself is EB and has a perfectly valid sharp-quadrature-plus-covariant measurement realization. What fails is representing that exact multiplier as a normal separable two-factor characteristic. In resource language, the ideal classical center is not an ordinary normal deterministic quadrature; existence of arbitrarily squeezed approximations cannot turn it into one. This is the sharp obstruction distinguishing (a) from (b).

## 5. PPT state interpretation and relation to the scalar companion

For any \(X\), the Weyl operator matrix test gives the CP condition for a map (1): the matrix with entries
\[
       f(z_k-z_j)e^{iz_j^T(J_m-XJ_nX^T)z_k/2}
\]
must be positive for every finite list, and the normalized continuous characteristic criterion is sufficient in the regular finite CCR representation. For \(\Phi\circ\Theta_n\), replace \(X\) by \(XL_n\), so its condition is instead the form \(J_m+XJ_nX^T\) in (4). These are classical linear bosonic positivity conditions [5,6]; in particular we do not claim a new known CP/PPT criterion. When \(S\) is nondegenerate, choose an invertible real \(C\) with \(CJ_mC^T=S\) by skew-form congruence. The usual quantum Bochner theorem gives a unique ordinary normal density operator \(\tau\) with (4)'s normalization \(f(z)=\chi_\tau(C^Tz)\).

The row
\[
                              [A\ B]=[C^{-1}\ C^{-1}X]
\]
has canonical symplectic Gram
\(A J_m A^T+B J_n B^T=C^{-1}S C^{-T}=J_m\). A symplectic basis extension finishes it to a symplectic transformation of \(m+n\) modes; its metaplectic unitary followed by partial trace produces from any two-system input \(\omega\) a first output with characteristic
\[
              \chi_{\mathrm{out}}(w)=\operatorname{tr}\omega
                          [W_m(A^Tw)\otimes W_n(B^Tw)].
\]
Put \(w=C^Tz\). Then \(A^Tw=z\), \(B^Tw=X^Tz\), and this is exactly (2). Therefore the EB criterion is the appropriate separable-input output condition, with actual realization if \(Y\) is symplectic, and closure otherwise. In the degenerate case \(S\) need not be represented by such an ordinary canonical state. Nonetheless (2) remains an exact joint characteristic on the original normal Hilbert spaces in the symplectic-\(Y\) case, even then. No arbitrary extra representation assumption enters (a)--(c).

For \(X=gI\) with \(g>0\), \(S=(1+g^2)J_m\), choose \(C=\sqrt{1+g^2}I\). The row becomes \([\sqrt{T}I,\sqrt{1-T}I]\), \(T=1/(1+g^2)\), and \(Y\) is the full symplectic space. The exact closed reduced separable-output family is precisely the beam-splitter family in the companion [7]. That companion further establishes finite Fock face rigidity, exact semialgebraic EB decision, and a two-photon strictly Wigner-positive example giving a robust PPT/not-EB gain interval. Neither the present general theorem nor the scalar companion asserts that arbitrary non-Gaussian PPT channels are EB.

## References and scope

[1] A. S. Holevo, *Entanglement-breaking channels in infinite dimensions*, Problems of Information Transmission 44 (2008), 171--184, arXiv:0802.0235. https://arxiv.org/abs/0802.0235 . Actual §3, Propositions 2--3 describe invertible-gain Gaussian phase-space observables and sharp Gaussian observables; §4 Theorem 2 is the Gaussian EB covariance criterion. The general EB measure-prepare result and classical Gaussian specialization are credited.

[2] A. S. Holevo, M. E. Shirokov, R. F. Werner, *Separability and entanglement-breaking in infinite dimensions*, arXiv:quant-ph/0504204. https://arxiv.org/abs/quant-ph/0504204 . Normal separable product-state integral representation; countable decompositions are not assumed.

[3] P. Marian, T. A. Marian, *Continuous-variable teleportation in the characteristic-function description*, Physical Review A 74 (2006), 042306, arXiv:quant-ph/0607087v2. https://arxiv.org/abs/quant-ph/0607087 . Actual §II Eq. (2.13) arbitrary-resource characteristic factorization.

[4] S. Pirandola, R. Laurenza, C. Ottaviani, L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nature Communications 8 (2017), 15043, https://doi.org/10.1038/ncomms15043 . Covariant channel teleportation and continuous-variable asymptotic resource simulation.

[5] M. Owari, M. B. Plenio, E. S. Polzik, A. Serafini, M. M. Wolf, *Squeezing the limit: quantum benchmarks for the teleportation and storage of squeezed states*, New Journal of Physics 10 (2008), 113014, arXiv:0808.2260. https://arxiv.org/abs/0808.2260 . Actual Appendix A Lemmas 2--4, CP and covariant unit-gain PPT multiplier characterization.

[6] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics 20 (2018), 113012, arXiv:1806.11042. https://arxiv.org/abs/1806.11042 . Standard finite-mode Weyl multiplier positivity and Gaussian-unitary approximations.

[7] Companion, *Non-Gaussian scalar-gain bosonic channels: exact PPT and entanglement-breaking classifications through beam-splitter states* (2027), Sections 3--5. [Immutable companion](https://github.com/blakestone-x/math/blob/488226004906554862c88899de3dc2f7aa8070a9/Mathematical-Physics/HolevoVanHerstraetenCerf-He-NonGaussianBosonicChannels-ExactPPTEntanglementBreakingBeamSplitterCharacterization-FiniteFockDecision-20270101/paper.md). The scalar proof has independent mathematical checks; the present proof of normal-resource closure is extended using ordinary Husimi probability topology, which is essential for arbitrary non-passive gains and for degenerate PPT forms.

Proof status: complete analytical proof, independently cold-checked, no moment assumptions in its EB classification or closure theorem. The strict counterexample is a normal Gaussian measure-and-prepare channel of each specified radical gain; the resource obstruction is exact, not a claim that a Gaussian EB law itself was previously unknown. Direct primary Holevo, Owari and Marian PDFs were inspected, and current/raw searches retrieved these and the related finite-dimensional or scalar Wigner works, not the sharp all-gains normal-resource criterion. Independent cold reconstructions checked the exact normal-state closure, Husimi compactness and translations, separable barycenter, and the strict radical obstruction. The independent current-source/registry check found no matching all-rectangular-gain normal-resource criterion in the retrieved sources. Earlier Gaussian EB, covariant teleportation, infinite-dimensional separability, and scalar results are explicitly credited. No computer-assisted or formal-kernel verification is claimed.
