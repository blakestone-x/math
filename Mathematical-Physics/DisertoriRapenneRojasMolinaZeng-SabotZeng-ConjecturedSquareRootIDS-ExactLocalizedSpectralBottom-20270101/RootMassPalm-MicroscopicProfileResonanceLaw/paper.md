# Microscopic Palm profile and rank-one resonance law at the localized Sabot–Zeng spectral bottom

Blake Stone — January 1, 2027.

## Abstract

We characterize the environment and microscopic spectral profile observed when a low-energy spectral component of the localized Sabot–Zeng operator is selected by its mass at a fixed lattice root. The exact square-root density-of-states mechanism has an independent Gamma source at that root. Conditioning by local low-energy spectral weight tilts the remaining environment by the inverse square root of the squared norm of the normalized zero-energy Green column. Under that tilt, the normalized small source is exactly asymptotically the column norm squared times an independent \(\operatorname{Beta}(1/2,1)\) variable, which is also the limiting rescaled spectral energy. The entire local low-energy spectral calculus becomes a rank-one projection onto the normalized Green column in the strong operator topology, with its rescaled time evolution converging to the corresponding single-frequency phase. This determines a microscopic Palm profile, not merely the small-energy density and not an assertion about the individually ordered eigenstates of a finite box. It applies to the recurrent square-summable Green-column phase, including all constant couplings in dimensions one and two, and the iid random-weight regimes already established by the exact IDS papers.

## 1. Model, sampling law and theorem

We use the actual unnormalized nonnegative random Schrödinger operator on \(\ell^2(\mathbb Z^d)\),
\[
 H=2\operatorname{diag}\beta-P^W,\qquad
 (P^W f)_x=\sum_{y\sim x}W_{xy}f_y .
\]
For constant \(W_{xy}=W\) this is \(W\) times the normalized operator in Disertori–Rapenne–Rojas-Molina–Zeng [D, Eq. (10)]. The potential has the Sabot–Zeng law conditional on the weights. Let the root be \(o=0\). The results apply whenever the following already established recurrent localized inputs hold, and the positive finite coupling operator is essentially self-adjoint on finite-support functions:

* the normalized infinite zero-energy principal Green column \(U_x=\widehat G(o,x)/\widehat G(o,o)\) is strictly positive and belongs to \(\ell^2\) almost surely, with \(U_o=1\);
* \(g=1/\widehat G(o,o)=2\gamma>0\), where \(\gamma\sim\operatorname{Gamma}(1/2,1)\), is independent of the complete off-root environment
\[
           {\cal E}=\big((W_e)_e,(\beta_x)_{x\ne o}\big);
\]
* \(HU=g\delta_o\) in the pointwise local sense.

These are the precise assumptions verified in the exact IDS papers [L, §§2–4 and 7], [R, §§2–6]; the Gamma-source independence in the recurrent phase is [D, Appendix C, Proposition 22] in the constant-weight model. The random-weight version follows from the conditional law and the Green-column arguments of [R]. The model includes all fixed positive constant couplings in dimensions one and two, constant couplings in dimension at least three in the explicit range \(0<W<W_{\rm cr}(d)\) of [D, Eq. (15)], all iid positive finite couplings in dimension one, and iid positive finite-mean couplings in dimension two. Other couplings satisfying the stated inputs are also covered. We do not presume these inputs in a delocalized or critical regime.

Put
\[
 S=\|U\|_{\ell^2}^2\in[1,\infty),\qquad
 w_U=U/\sqrt S,\qquad
 \Pi_U=|w_U\rangle\langle w_U|.
\]
Below we explicitly identify \(U\) as an off-root measurable function, not an independent new random variable. Write \(\mu(d{\cal E})\) for the marginal off-root law. Define the tilted probability
\[
 \mu_*(d{\cal E})=\frac{S({\cal E})^{-1/2}}
                       {\mathbb E_\mu S^{-1/2}}\ \mu(d{\cal E}).     \tag{1}
\]
The denominator is finite and strictly positive.

Let \(E>0\). Given a realization of the operator set
\[
 P_E=1_{[0,E]}(H), \quad p_E=\|P_E\delta_o\|^2
          =\langle\delta_o,P_E\delta_o\rangle,\quad
 N(E)=\mathbb E p_E .
\]
Define the *root spectral-mass tilted probability* \(Q_E\) on environments by
\[
 \frac{dQ_E}{d\mathbb P}=\frac{p_E}{N(E)} .
\]
Here \(N(E)>0\) for every sufficiently small \(E>0\), as follows also from the proof. On this probability space, conditionally on the environment, draw \(\lambda\in[0,E]\) with the root spectral law
\[
       \frac{\langle\delta_o,1_{d\lambda}(H)\delta_o\rangle}{p_E},
       \qquad 0\le\lambda\le E .
\]
This means a conditional probability with the indicated Borel spectral measure; it does not require the infinite-volume spectrum to be pure point. The cases \(p_E=0\) have \(Q_E\)-probability zero and may be assigned any conditional law. Let \(X_E=\lambda/E\), \(Y_E=g/E\), and define \(v_E=P_E\delta_o/\sqrt{p_E}\) on the same event (arbitrary unit vector if \(p_E=0\)).

**Theorem.** As \(E\downarrow0\) the following statements hold.

1. The joint law of \(({\cal E},Y_E)\) under \(Q_E\) converges in total variation to the law obtained by taking \({\cal E}\sim\mu_*\), independently taking \(X\) with density \(1/(2\sqrt x)\) for \(0<x<1\), and putting \(Y=SX\). Equivalently \(({\cal E},g/(ES))\) has limiting product law \(\mu_*\otimes\operatorname{Beta}(1/2,1)\) in total variation. In particular this is total variation convergence of the entire off-root field, not just finitely many site variables.

2. Under the augmented law which also draws \(X_E\),
\[
 X_E-\frac{Y_E}{S}\longrightarrow0,\qquad
 |p_E-S^{-1}|\longrightarrow0,\qquad
 \|v_E-w_U\|_{\ell^2}\longrightarrow0
 \quad\hbox{in probability}.                                      \tag{2}
\]
The jointly limiting sampled scaled energy is therefore \(X\), independent of the tilted environment. The normalized projected wavefunction converges in \(\ell^2\) to \(w_U\), jointly with that energy and environment under the stipulated sampling law. In particular its squared-amplitude vector converges in \(\ell^1\) to \((U_x^2/S)_x\), by the Cauchy–Schwarz bound on differences of squared coordinates of unit vectors. No identification of \(v_E\) with an individually selected eigenfunction is assumed.

3. For every fixed \(z\in\ell^2(\mathbb Z^d)\),
\[
 \|(P_E-\Pi_U)z\|_{\ell^2}\longrightarrow0
       \quad\hbox{in }Q_E\hbox{-probability}.                       \tag{3}
\]
This also gives convergence in probability for the usual strong-operator metric on contractions obtained by testing a countable dense family. More generally, for each \(f\in C_c([0,\infty))\),
\[
  \|[f(H/E)-f(Y_E/S)\Pi_U]z\|\longrightarrow0
       \quad\hbox{in }Q_E\hbox{-probability}.                       \tag{4}
\]
For the time evolution restricted to the low-energy interval, for each finite \(T>0\) and every such \(z\),
\[
 \sup_{|\tau|\le T}
   \left\| \left[e^{-i\tau H/E}P_E-e^{-i\tau Y_E/S}\Pi_U\right]z\right\|
          \longrightarrow0
       \quad\hbox{in }Q_E\hbox{-probability}.                       \tag{5}
\]
These are strong limits (one fixed Hilbert-space test vector at a time), not operator-norm convergence, not an assertion that the rest of the low-energy spectrum disappears, and not unconditional dynamics in the original environment law.

The same proof recovers
\[
    N(E)\sim\sqrt{\frac2\pi}\,
             \mathbb E_\mu S^{-1/2}\sqrt E,                        \tag{6}
\]
the exact IDS coefficient in [L,R], now as the normalizing constant of the tilted law. All these conclusions concern \(H\) rather than \(H/W\). In the fixed-\(W\) normalized convention, an energy window \(E\) corresponds to the unnormalized window \(WE\), so \(g/E\) in these formulas is replaced by \(g/(WE)\).

## 2. Fixed-environment rank-one singular limit

We first prove the operator statement at fixed off-root environment, where all limits are deterministic. The dependence on the random scalar source is explicit.

Decompose the Hilbert space as the root coordinate plus its orthogonal complement. Write \(w=(W_{ox})_{x\ne o}\), a finitely supported vector. The compression \(A\) deleting the root is a self-adjoint nonnegative operator on the complementary space. To justify this also in the unbounded-weight setting, disconnect the root by subtracting its finite-rank bounded hopping to the other vertices. The resulting operator is self-adjoint on the same domain, and reduces the root subspace and its complement. The complementary restriction is \(A\), and its form is the original nonnegative form restricted to vectors vanishing at the root. Finite-support functions are a core for \(A\), since they are a core for the original operator and the removed coupling is bounded; the same is true after projection to the complement. Here these finite-rank couplings are bounded for each fixed environment, not uniformly in all environments.

Let \(u_*=U|_{o^c}\), so \(U=(1,u_*)\). The pointwise equation \(HU=g\delta_o\) gives \(Au_*=w\) weakly on finite-support tests, hence \(u_*\in D(A^*)=D(A)\) and \(Au_*=w\), since \(u_*\in\ell^2\) and \(w\) is finite support. As in [L, §3], \(A\) has trivial kernel. For completeness the ground-state form identity for every finitely supported \(f\) on the whole lattice is
\[
 \langle f,Hf\rangle
   =\sum_{\{x,y\}}W_{xy}U_xU_y
       \left|\frac{f_x}{U_x}-\frac{f_y}{U_y}\right|^2+g|f_o|^2 .
                                                                         \tag{7}
\]
This follows by substituting \(HU=g\delta_o\) into the diagonal terms; \(U_o=1\), and only finitely many summands are nonzero. For a vector in the kernel of \(A\), use finite-support approximants in its graph/form norm with value zero at the root, extend them by zero at the root, and apply (7). Their form energies tend to zero, and pointwise convergence follows from \(\ell^2\) convergence. Fatou applied to each nonnegative edge term gives that the ratio to \(U\) is constant along every edge. Since the root value is zero and the full lattice is connected, the vector is zero. This also proves uniqueness of a square-summable solution of \(Au_*=w\), and therefore its measurability from \({\cal E}\): explicitly
\[
        b_t=(A+t)^{-1}w=A(A+t)^{-1}u_*
                \longrightarrow u_* \quad\hbox{in }\ell^2
                \quad (t\downarrow0).                              \tag{8}
\]
The strong convergence follows from spectral calculus and \(\ker A=0\). The resolvents are measurable in the off-root field by finite-box form approximation as in [L,R]; alternatively measurability on finite-support matrix elements and separability give this assertion. Thus \(u_*\), \(S\), \(w_U\), and \(\Pi_U\) depend only on \({\cal E}\), as used in (1).

The root component of \(HU=g\delta_o\) implies that the root diagonal is \(g+\langle w,u_*\rangle\), a real scalar. For any source value \(h\ge0\) define the bounded root-diagonal perturbation
\[
 H_h=\begin{pmatrix}
       h+\langle w,u_*\rangle&-w^*\\-w&A
     \end{pmatrix}.                                                 \tag{9}
\]
Here the symbol \(H_h\) varies the root source, rather than denoting a normalized or different-coupling operator. For the actual environment \(H=H_g\). All \(H_h\) are self-adjoint on the common operator domain, and nonnegative for \(h\ge0\): identity (7) holds with \(h\) replacing \(g\) on the common core, and the bounded change preserves the form core. In particular the critical root-adjusted \(H_0\) has actual zero eigenvector \(U\).

The Schur complement of \(A+t\) for \(t>0\) is
\[
 \begin{aligned}
 h+r_t&=h+t+\langle w,u_*\rangle-\langle w,(A+t)^{-1}w\rangle,\\
 r_t&=t\big(1+\langle u_*,A(A+t)^{-1}u_*\rangle\big).
 \end{aligned}
\]
Consequently \(r_t/t\ge1\) and \(r_t/t\to S\). The full resolvent block inverse is the identity
\[
 (H_h+t)^{-1}
     = 0\oplus(A+t)^{-1}
        +\frac{|(1,b_t)\rangle\langle(1,b_t)|}{h+r_t}.              \tag{10}
\]
The first term is understood as zero on the root component. There is no use of a bounded inverse of \(A\) at zero.

Now let \(y>0\) be any fixed scale parameter and substitute \(h=Ey,\ t=Ea\), for any \(a>0\). Because \(E(A+Ea)^{-1}\to0\) strongly on the complement (by spectral calculus, \(\ker A=0\)), and (8) holds, (10) gives
\[
 \left(\frac{H_{Ey}}{E}+a\right)^{-1}
       = E(H_{Ey}+Ea)^{-1}
       \ \xrightarrow[E\downarrow0]{\rm strong}\
                \frac{|U\rangle\langle U|}{y+aS}
       = \frac{\Pi_U}{y/S+a}.                                      \tag{11}
\]
This is a rank-one *generalized resolvent limit*; the limit annihilates the orthogonal complement of \(U\). It is not claimed to be the resolvent of a densely defined self-adjoint operator on the full Hilbert space.

For \(T_E=H_{Ey}/E\), equation (11) implies for every \(f\in C_0([0,\infty))\)
\[
              f(T_E)\ \xrightarrow{\rm strong}\ f(y/S)\Pi_U.       \tag{12}
\]
One direct proof avoids interpreting the limit as an ordinary resolvent: linear combinations of \((x+a)^{-1}\), \(a>0\), have uniformly dense span in \(C_0([0,\infty))\), by the locally compact Stone–Weierstrass theorem and the partial-fraction identity (same-parameter products obtained by uniform difference quotients). The family separates finite points, is nonzero at every finite point, and uniform closure is an algebra. Approximate \(f\) uniformly and use the contraction bound on the respective functional calculi. This proves (12).

For \(y\ne S\), the limiting atom \(y/S\) misses the cutoff \(1\). Then the strong convergence in (12) extends to \(f=1_{[0,1]}\), and similarly to \(f(x)=e^{-i\tau x}1_{[0,1]}(x)\) for each fixed \(\tau\). Indeed choose continuous compactly supported upper and lower cutoffs with difference supported in an arbitrarily small interval around \(1\), disjoint from \(y/S\). The squared norm of the difference between exact and approximating functions applied to a fixed test vector is bounded by that vector's quadratic spectral mass on the transition interval, which tends to zero by (12) applied to a continuous majorant with value zero at \(y/S\). The endpoint \(0\) causes no transition because the spectrum is nonnegative and the half-line cutoff is continuous there from within the domain. Thus for every fixed \(z\)
\[
 \begin{split}
 1_{[0,1]}(T_E)z&\longrightarrow1_{\{y<S\}}\Pi_U z,\\
 e^{-i\tau T_E}1_{[0,1]}(T_E)z
         &\longrightarrow1_{\{y<S\}} e^{-i\tau y/S}\Pi_U z .
 \end{split}                                                        \tag{13}
\]
The second convergence holds uniformly on \(|\tau|\le T<\infty\): the operators in the first term restricted by the spectral projector are Lipschitz in \(\tau\) with norm constant at most one, since the energies used lie in \([0,1]\), and the limit has the same bound when \(y<S\) and is zero otherwise. Use a finite time mesh and then let its mesh go to zero. The exceptions \(y=0\) and \(y=S\) can be omitted from Lebesgue integration in \(y\).

In particular let \(\sigma_{E,{\cal E},y}\) denote the local root spectral *measure of \(T_E\)* on \([0,\infty)\). On compactly supported continuous tests (12) gives
\[
 \sigma_{E,{\cal E},y}\longrightarrow S^{-1}\delta_{y/S}
        \quad\hbox{vaguely}.
\]
The coefficient \(S^{-1}\) is \(\langle\delta_o,\Pi_U\delta_o\rangle\), since \(U_o=1\). The rest of the mass of the probability \(\sigma_{E,{\cal E},y}\) may go to infinity on this scaled energy axis. For \(y\ne S\) its restriction to \([0,1]\) converges weakly to \(1_{\{y<S\}}S^{-1}\delta_{y/S}\). In particular its mass \(p_E({\cal E},Ey)\) converges to
\[
          p_0({\cal E},y)=S^{-1}1_{\{0<y<S\}}.                     \tag{14}
\]
If \(0<y<S\), \(1_{[0,1]}(T_E)\delta_o\to U/S\), and dividing by the square root of its squared norm in (14) gives
\[
               v_E({\cal E},Ey)\longrightarrow U/\sqrt S .
                                                                         \tag{15}
\]
This fixed-environment reasoning is valid on a full-measure set of off-root environments for *all* \(y>0\) with the indicated cutoff exception, because the same operator \(A\) and functions \(b_t,r_t\) determine the entire family (9). It does not require interchanging an exceptional set indexed by uncountably many source values.

## 3. Integrable uniform bound and exact change of measure

The key integration is over the independent Gamma source, with the off-root field fixed. Its density is
\[
         p_g(h)=\frac{e^{-h/2}}{\sqrt{2\pi h}},\qquad h>0.
\]
The local spectral inequality at the nonnegative edge, \(1_{[0,E]}(H_h)\le2E(H_h+E)^{-1}\) in operator order, and the root entry of (10) give
\[
       0\le p_E({\cal E},Ey)
              \le\frac{2E}{Ey+r_E}\le\frac2{1+y}.                  \tag{16}
\]
This is a uniform deterministic estimate for every fixed off-root environment in the admissible set, regardless of \(S\) or other coefficients. It controls the large-source sector; a merely pointwise Schur limit would not suffice for the following conditioning.

Changing \(h=Ey\), for every \(E>0\)
\[
 \frac{N(E)}{\sqrt E}
   =\frac1{\sqrt{2\pi}}\int\mu(d{\cal E})
          \int_0^\infty p_E({\cal E},Ey)\,y^{-1/2} e^{-Ey/2}\,dy .
\]
The bound \(2y^{-1/2}/(1+y)\) is integrable on \((0,\infty)\), so (14) and dominated convergence yield
\[
 \begin{aligned}
  \frac{N(E)}{\sqrt E}
    &\longrightarrow\frac1{\sqrt{2\pi}}\int\mu(d{\cal E})
                      S^{-1}\int_0^S y^{-1/2}dy\\
    &=\sqrt{2/\pi}\int S^{-1/2}\,d\mu .
 \end{aligned}
\]
This proves (6), including positivity of the denominator for small \(E\).

The joint law of \(({\cal E},Y_E)\) under \(Q_E\) has density relative to \(\mu(d{\cal E})\,dy\)
\[
  \frac{\sqrt E}{\sqrt{2\pi}\,N(E)}\,
       p_E({\cal E},Ey)y^{-1/2}e^{-Ey/2}.
\]
It converges in \(L^1(\mu\otimes dy)\), by the same dominating integrand and positive asymptotic normalizer, to
\[
 \frac{1}{2\mathbb E_\mu S^{-1/2}}\,
          S^{-1}1_{\{0<y<S\}}\,y^{-1/2}.                            \tag{17}
\]
Therefore the convergence of probability measures is in total variation. With \(y=Sx\) the limiting joint probability is exactly
\[
      \frac{S^{-1/2}}{\mathbb E_\mu S^{-1/2}}\ \mu(d{\cal E})
            \ \frac{1_{(0,1)}(x)\,dx}{2\sqrt x}.                    \tag{18}
\]
The measurable transformation \(({\cal E},y)\mapsto({\cal E},y/S)\) does not increase total variation. This proves assertion 1. In particular the underlying off-root distribution is tilted by the inverse root-column norm, not by its reciprocal squared norm; the extra power comes from integrating the source up to \(S\).

## 4. Joint spectral energy, microscopic profile and operator limit

We carefully transfer deterministic statements to the changing environmental measure. Set \(dQ_E/d(\mu\otimes dy)=q_E\) as in §3, with pointwise limit \(q_0\) given in (17). For any measurable test losses \(0\le\ell_E({\cal E},y)\le1\) such that \(\ell_E\to0\) for \(\mu(d{\cal E})\,dy\)-almost every \(({\cal E},y)\) satisfying \(0<y<S\), one has
\[
    \int\ell_E\,dQ_E
        \le \|q_E-q_0\|_{L^1}+\int\ell_E q_0\,d(\mu\otimes dy)
        \longrightarrow0,                                         \tag{19}
\]
by dominated convergence. Thus one need not assert uniform convergence in the off-root environment. All operator/vector losses below are measurable by the spectral calculus and separability; for time suprema use a countable dense mesh and continuity.

By (14),(15) and (19), applied to truncated absolute errors, \(p_E\to S^{-1}\) and \(\|v_E-w_U\|\to0\) in \(Q_E\)-probability. This also proves the claimed convergence of the full squared-amplitude vectors:
\[
 \sum_x \big||v_E(x)|^2-|w_U(x)|^2\big|
       \le (\|v_E\|+\|w_U\|)\|v_E-w_U\|
       =2\|v_E-w_U\|.
\]
For \(0<y<S\), the conditional probability distribution of the selected scaled energy is \(\sigma_{E,{\cal E},y}\) restricted to \([0,1]\) divided by its mass. By (14) that mass has positive limit, and the weak convergence proved after (13) shows the conditional normalized law converges to \(\delta_{y/S}\). For the augmented laws, use in (19) the conditional expected loss \(\int \min(1,|x-y/S|)\,\sigma_{E,{\cal E},y}(dx)/p_E\) over \(0\le x\le1\), assigning any bounded loss if \(p_E=0\). It vanishes pointwise on \(0<y<S\), so the unconditional loss tends to zero. Thus \(X_E-Y_E/S\to0\) in probability for the augmented laws.

These facts give the joint limit with the environment, for example in its countable-coordinate product topology and the norm topology of \(\ell^2\). One way to make the assertion precise without requiring continuity of the map \({\cal E}\mapsto w_U\) is to use total variation of \(({\cal E},Y_E/S)\). Its measurable image \(({\cal E},Y_E/S,w_U,S^{-1})\) also converges in total variation to the corresponding image of (18). Replacing the latter displayed variables by \(X_E,v_E,p_E\) incurs a distance tending to zero in probability by the just proved results. The usual convergence-together principle in the product metric then gives the stated joint convergence in law. In particular the macroscopic environment sampled at low spectral energy tends to the root-adjusted environment with source zero: \(g=EY_E\to0\) in probability, since \(Y_E\) is tight by assertion 1 and the limiting \(Y=SX\) is finite almost surely. The root potential is \(\tfrac12(\langle w,u_*\rangle+g)\), so any fixed-site potential/weight marginals can be included in that joint conclusion. This is a root-biased environmental statement, not the law of an arbitrary uniformly selected infinite-volume eigenvalue.

For (3),(4),(5), the deterministic losses for a fixed vector \(z\) converge to zero on \(0<y<S\) by (12),(13), including the compact time uniformity. Truncate each norm loss at one and apply (19). This proves convergence in probability in all these formulas. For the stated strong-operator metric choose a countable dense sequence of unit vectors, say \(z_j\), with metric \(\sum_{j\ge1}2^{-j}\min(1,\|(P_E-\Pi_U)z_j\|)\). The finite partial sums tend to zero in probability by (3), and the tail is deterministically bounded by \(2^{-J}\). This proves the metric conclusion. No operator-norm claim follows: far-away low-energy components can remain in the interval and are not tested by any fixed finite collection of vectors.

## 5. Source relation and limitations

The ordinary Gamma-source decomposition, ground-state identity, Schur complement and exact square-root IDS coefficient are not claimed as new here. The new conclusion is their joint conditional consequence for the entire off-root environment, rescaled spectral/source variables and microscopic local spectral projection. In particular it uses a change of probability by spectral mass, not conditioning on an eigenvalue event at a uniformly chosen site and not simply conditioning the independent source to be small. The difference is the factor \(S^{-1}\) of root mass and the moving source threshold \(g<ES\), producing the exact \(S^{-1/2}\) tilt. The rank-one limit describes the selected local spectral response even in an infinite-volume pure-point region with arbitrarily many other eigenvalues in the window. It does not assert a globally isolated eigenvalue, a finite-box microscopic eigenfunction-center law, full localization in a previously unresolved nonlocalized phase, or a physical device prediction.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the vertex reinforced jump process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, https://arxiv.org/pdf/1507.07944v4 . The construction, recurrence and Green-column identities.

[D] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, https://arxiv.org/pdf/2211.10268v4 . Appendix C Proposition 22, exact recurrent Gamma-source independence; Eq. (10) normalization and historical square-root edge problem.

[WZ] J. Wang and X. Zeng, *Exponential decay of fractional moments in the H^{2|2} model on Z^2*, arXiv:2610.10982v2, https://arxiv.org/pdf/2610.10982v2 . The all-constant-coupling planar zero-energy localization input.

[L] B. Stone, *Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model*, January 1, 2027, https://github.com/blakestone-x/math/blob/0e4a9c94a66d7b245b4b725441f80ce1fccea768/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/paper.md . §§2–4 and 7: constant-coupling localized input, off-root operator proof, positive-resolvent Schur limit and exact coefficient. The present result depends logically on that proof and strengthens its local spectral consequences.

[R] B. Stone, *Exact square-root IDS criterion for the Sabot–Zeng random potential with arbitrary iid couplings*, January 1, 2027, https://github.com/blakestone-x/math/blob/446857cf84cb5e593051db1c871395e7f29602c2/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/ArbitraryIidCouplings-ExactSquareRootIDS-Criterion/paper.md . §§2–6: moment-free self-adjointness, recurrent source criterion, planar finite mean and one-dimensional arbitrary iid positive couplings. The underlying tree inverse-Gaussian law and historical transient conditional laws are credited there.

The independent content here is the exact root-spectral-mass tilted probability and local rank-one response limit. We do not claim the first use of a root spectral measure as a sampling law in random-operator theory, or a first rank-one perturbation identity.
