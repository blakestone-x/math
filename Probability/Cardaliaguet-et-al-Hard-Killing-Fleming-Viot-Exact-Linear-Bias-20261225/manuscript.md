# Exact positive-time first-order bias of hard-killing Fleming–Viot particles and sharpness of the weak 1/N rate

**Internally reviewed mathematical manuscript, December 25, 2026.** The exact predecessor (SHA256 cc8dbafeeb36a293e2481622aa9f2a11359c0dd27c3274a94e49a97169f7a6b9) received two independent mathematical PASS reviews (director and independent cold reviewer Predual2). The mathematical statements and proofs remain unchanged in this reviewed version. Internal review is not external peer acceptance. We give a nontrivial example establishing sharpness in the explicit problem of Cardaliaguet–Cirant–Jackson–Souganidis, Remark 1.3 of arXiv:2609.22561v2, and a general fixed-positive-time bias formula for smooth bounded domains. The result concerns a **linear** observable at a fixed positive time, so it is not merely the empirical-sampling variance of a nonlinear observable at time zero. We use the prior hard-killing fluctuation theorem of Cérou–Delyon–Guyader–Rousset and supply the moment control and first-order ratio calculation.

## 1. Model, source, and statements

Let \(D\subset\mathbb R^d\) be a bounded smooth connected domain, and let \(Q_t\) be the semigroup of Brownian motion killed upon exit from D, with generator \(\frac12\Delta\) and Dirichlet boundary conditions. Fix an initial probability \(m\) on D. Write
\[
 \gamma_t(g)=m Q_t g,\quad p_t=\gamma_t(1)>0,\quad
 \eta_t(g)=\gamma_t(g)/p_t .
\]
Here \(p_t\) denotes the deterministic survival probability and \(\eta_t\) the normalized killed law (corresponding to the normalized heat flow in [1]).

The Fleming–Viot system of N≥2 particles starts from iid m, moves by independent Brownian motions between boundary hits, and at every hit replaces the dying particle at the location of a uniformly chosen other particle. Denote its empirical measure by \(\eta_t^N\), its total number of branchings through time t by \(J_t^N\), and set
\[
 P_t^N=(1-1/N)^{J_t^N},\qquad
 \gamma_t^N(g)=P_t^N\eta_t^N(g).
\]
Nonexplosion and absence of simultaneous hits are standard for this smooth bounded domain model [2, §2.3 Proposition 2.11]; terminal deterministic times are almost surely not jump times. These statements also follow from the original model recalled in [1, §1.1]. In particular \(P_t^N>0\) almost surely at finite t.

P. Cardaliaguet, M. Cirant, J. Jackson and P. E. Souganidis, *Uniform in time weak convergence for a Fleming–Viot particle system with hard killing*, [arXiv:2609.22561v2](https://arxiv.org/pdf/2609.22561v2), September 29, 2026, Theorem 1.1 and Remark 1.2 (physical pp3–4), establish an O(1/N) weak error uniformly in time for sufficiently smooth observables \(G(\eta_t^N)\) and compactly interior-supported m. Remark 1.3 (physical p4) explicitly notes the lack of an example confirming sharpness of this rate in the hard-killing Fleming–Viot model.

For fixed \(T>0\), and \(f,g\in C_b(D)\), denote the polarized covariance of the centered unnormalized CLT in [2, Theorem 2.6] by
\[
 \mathcal C_T(f,g)=
 p_T^2\operatorname{Cov}_{\eta_T}(f,g)
 -p_T^2\log(p_T)\eta_T(f)\eta_T(g)
 -2\int_0^T p_s \operatorname{Cov}_{\eta_s}(Q_{T-s}f,Q_{T-s}g)\,dp_s .
 \tag{1}
\]
The last integral is a Stieltjes integral against the nonincreasing continuous survival probability. In particular \(dp_s\) is **negative**. All quantities are bounded at fixed T and p_T>0.

**Theorem 1 (fixed-time first-order linear bias).** For every such finite T and every bounded continuous f,
\[
 \lim_{N\to\infty} N\big[E\eta_T^N(f)-\eta_T(f)\big]
  = -\frac{\mathcal C_T(1,f-\eta_T(f))}{p_T^2}.
 \tag{2}
\]
No uniform-in-T assertion of this exact coefficient is made. The initial law m may be any probability on the open domain; in particular the formula applies to the interior-supported laws of [1].

**Theorem 2 (sharpness example).** Take \(D=(0,1)\), \(T=1\) (indeed any fixed positive T works), \(f(x)=\sin(3\pi x)\), and let \(m_\delta\) be the probability law with density proportional to
\[
 \sin(\pi x)\,1_{\{\delta\le x\le1-\delta\}} .
\]
For all sufficiently small fixed \(\delta>0\), the limit in (2) is strictly positive. Therefore for the smooth linear observable \(G(\mu)=\int f\,d\mu\) and this admissible initial law, the positive-time weak error is asymptotic to a strictly positive constant times 1/N in absolute value. In particular the uniform O(1/N) rate of [1, Theorem 1.1] cannot be improved to o(1/N) over its stated class, even if attention is restricted to linear observables and time bounded away from zero. This directly supplies the example requested in Remark 1.3. The source's Theorem 1.1 applies to this G, since f is smooth on the closed interval, its linear functional derivative is smooth and bounded, and higher measure derivatives vanish (or after a conventional normalization are immaterial bounded constants). The support of \(m_\delta\) is compactly contained in D. The truncation parameter is fixed before N tends to infinity.

## 2. The prior CLT and new fourth-moment control

The hard-killing CLT of F. Cérou, B. Delyon, A. Guyader and M. Rousset [2, arXiv:1709.06771v1 Theorem 2.6, physical p7] gives convergence in distribution of
\[
 \sqrt N(\gamma_T^N(g)-\gamma_T(g))
\]
to a centered Gaussian of variance \(\mathcal C_T(g,g)\). In §2.3 Propositions 2.9–2.11 the authors verify the assumptions for regular elliptic diffusions in smooth bounded domains with \(g\in C_b(D)\), including the constant one on D (extended by zero at the cemetery). Thus Brownian motion here is covered. By applying this theorem to all linear combinations, Cramér–Wold yields joint convergence for any finite list of such test functions with covariance (1), by polarization. This is prior fluctuation theory. The ratio in (2) additionally requires convergence of second moments and control of a possibly small denominator; convergence in law alone is insufficient. We now prove the required fourth-moment bound.

Fix a bounded \(g\in C_b(D)\), let \(a=\|g\|_\infty\), and put \(q_s(x)=Q_{T-s}g(x)\) for \(s<T\). This bounded backward heat solution vanishes at the boundary, is smooth on each strip \(s\le T-\varepsilon\), and satisfies \(\partial_s q_s+\frac12\Delta q_s=0\). Define
\[
 M_s=P_s^N\eta_s^N(q_s),\quad
 A_s=P_s^N\eta_s^N(q_s^2),\quad
 B_s=\int_0^s P_u^N\eta_u^N(|\nabla q_u|^2)\,du,\qquad 0\le s<T.
\]
Suppress the dependence of these three processes on N and g for readability. We have \(|M_s|\le a\) and \(0\le A_s\le a^2\).

Between branchings, Itô's formula shows that M has zero drift, while A has drift exactly \(dB_s\), since the backward heat equation makes the drift of \(q_s^2\) equal to \(|\nabla q_s|^2\). At a branching time before T the dying particle has value zero of \(q_s\) and \(q_s^2\). Conditional on the information at this boundary hit immediately before the uniform parent selection, the mean of the selected surviving parent's value of either of these functions is \(N/(N-1)\) times its pre-branching empirical mean. If this function is h and the parent's value is h_parent, the jump of the corresponding weighted mean is
\[
 \frac{P_{s-}^N}{N}\big[(1-1/N)h_{\rm parent}-\eta_{s-}^N(h)\big].
 \tag{3}
\]
Its conditional expectation is zero. This verifies that M is a local martingale, hence a true martingale by boundedness on each compact strip. It also gives \(A=A_0+L+B\) there for a local martingale L and continuous increasing B. No additional compensator for the branching times is needed in this decomposition: each marked jump has zero conditional mean at the boundary stopping time and the system has finitely many such jumps almost surely on a bounded interval.

We need a uniform second-moment bound on B. Localize the martingale L and B at bounded stopping times \(\tau\le T-\varepsilon\) so the expectations below are justified; in particular \(E B_\tau=E(A_\tau-A_0)\le a^2\). The product rule for continuous finite-variation B gives
\[
 E B_\tau^2
 =2E\int_0^\tau B_s\,dB_s
 =2E\int_0^\tau B_s\,dA_s
 =2E\left[B_\tau A_\tau-\int_0^\tau A_s\,dB_s\right]
 \le2a^2 E B_\tau\le 2a^4.
 \tag{4}
\]
For the middle equality the stopped stochastic integral against L has zero expectation, by further localizing its quadratic variation if necessary. All terms other than the martingale are nonnegative or uniformly bounded where used. Fatou as localization is removed gives this bound for \(B_{T-\varepsilon}\). Monotone convergence as \(\varepsilon\downarrow0\) yields \(E B_{T-}^2\le2a^4\). Thus possible growth of gradients of q at the terminal time near the boundary is accounted for, not assumed uniformly bounded on the entire strip to T.

The continuous part of the quadratic variation of M is
\[
 [M]^c_s=N^{-1}\int_0^s(P_u^N)^2\eta_u^N(|\nabla q_u|^2)\,du
 \le B_s/N .
\]
By (3) its branching jump magnitude is at most \(2aP_{s-}^N/N\). At the l-th branching \(P_{s-}^N=(1-1/N)^{l-1}\). Hence the full sum of squared jumps up to T is deterministically at most
\[
 \frac{4a^2}{N^2}\sum_{l\ge1}(1-1/N)^{2(l-1)}
 =\frac{4a^2}{2N-1}\le\frac{4a^2}{N}.
 \tag{5}
\]
By the Burkholder–Davis–Gundy inequality for martingales with jumps at fourth moment, (4)–(5) imply \(E|M_{T-\varepsilon}-M_0|^4\le C a^4/N^2\), with absolute C. At T the particles are almost surely in the open domain and T is not a branch time; nonexplosion and continuity between jumps imply \(M_{T-\varepsilon}\to\gamma_T^N(g)\). For bounded continuous g on D, \(Q_u g(x_u)\to g(x)\) as \(u\downarrow0,x_u\to x\in D\), by the interior continuity of g and Brownian localization. Bounded martingale convergence gives the exact unbiasedness \(E\gamma_T^N(g)=E M_0=\gamma_T(g)\), and Fatou the fourth-moment bound on its deviation from \(M_0\).

Finally \(M_0=N^{-1}\sum_i Q_Tg(X_i(0))\) is an iid bounded sample mean. Expanding the fourth centered moment gives \(\,E|M_0-\gamma_T(g)|^4\le C a^4/N^2\). The inequality \((x+y)^4\le8(x^4+y^4)\) therefore proves
\[
 E|\gamma_T^N(g)-\gamma_T(g)|^4\le C_0\|g\|_\infty^4/N^2.
 \tag{6}
\]
This is the only additional integrability estimate needed; in particular no fourth-moment convergence is inferred solely from the CLT. The bound covers \(g=1\) on D, despite its cemetery discontinuity, by the fixed-time interior limit argument.

## 3. Ratio expansion and proof of Theorem 1

Set \(f_c=f-\eta_T(f)\), \(p=p_T>0\), \(P=P_T^N\), \(Z_N=\gamma_T^N(f_c)\), \(\Delta_N=P-p\). The exact unnormalized unbiasedness gives \(E Z_N=0\). Also \(\gamma_T(f_c)=0\). The joint CLT and (6) imply
\[
 N E[Z_N\Delta_N]\longrightarrow \mathcal C_T(f_c,1).
 \tag{7}
\]
Indeed the pair \((\sqrt N Z_N,\sqrt N\Delta_N)\) converges jointly in law to a centered Gaussian vector by Cramér–Wold. Their product has uniformly bounded second moment by Cauchy–Schwarz and (6), hence is uniformly integrable.

The exact pointwise algebraic identity is
\[
 \frac{Z_N}{P}
 =\frac{Z_N}{p}-\frac{Z_N\Delta_N}{p^2}
  +\frac{Z_N\Delta_N^2}{p^2P}.
 \tag{8}
\]
On the event \(P\ge p/2\) the last term has expected absolute magnitude \(O_{p,f}(N^{-3/2})\), by Cauchy–Schwarz using \(E Z_N^2=O(1/N)\) and \(E\Delta_N^4=O(N^{-2})\). On the complement the exact bound \(|Z_N/P|=|\eta_T^N(f_c)|\le\|f_c\|_\infty\) applies, and \(|\Delta_N|\le1\); by Markov and (6) this complement has probability \(O_p(N^{-2})\). Thus the expectation of the remainder in (8) is o(1/N). Taking expectations, using \(Z_N/P=\eta_T^N(f_c)\), and then (7), proves (2).

## 4. Nonzero linear bias on the interval

Take \(D=(0,1)\) and first, only for calculation, the exact quasi-stationary distribution \(\nu(dx)=(\pi/2)\sin(\pi x)\,dx\). The principal eigenfunction is \(h(x)=\sin(\pi x)\) with eigenvalue \(\lambda_1=\pi^2/2\). Self-adjointness of the killed heat semigroup gives \(\eta_s=\nu\) and \(p_s=e^{-\lambda_1 s}\) for this initial law. With \(f(x)=\sin(3\pi x)\), the third eigenvalue is \(\lambda_3=9\pi^2/2\) and
\[
 \nu(f)=0,\qquad Q_u f=e^{-\lambda_3 u}f.
\]
For any \(u>0\), the survival function \(x\mapsto Q_u1(x)\) is symmetric about \(1/2\) and strictly increasing on \((0,1/2)\). One elementary proof uses the parabolic maximum principle: given \(0<x<y\le1/2\), set \(b=(x+y)/2<1/2\) and compare \(Q_u1(2b-z)-Q_u1(z)\) for \(0<z<b\). It solves the heat equation with zero initial data in that interval, zero boundary at b and strictly positive boundary value \(Q_u1(2b)>0\) at zero for u>0. The maximum principle and its strict version give positivity at z=x. Thus the monotonicity is strict without using a uniform initial derivative at the boundary.

On \((0,1/3)\cup(2/3,1)\) the product hf is positive, and on \((1/3,2/3)\) negative, with integral zero by orthogonality. Subtract the constant \(Q_u1(1/3)\) inside its integral against hf. Monotonicity and symmetry imply the resulting integrand is strictly negative almost everywhere away from the sign-change points: the first factor is negative on the positive hf set and positive on the negative hf set. Therefore
\[
 \operatorname{Cov}_\nu(Q_u1,Q_uf)
 =e^{-\lambda_3 u}\frac\pi2\int_0^1 h(x)f(x)Q_u1(x)\,dx<0.
 \tag{9}
\]
Both terms outside the integral in (1) for \(g=1\), \(f_c=f\), vanish, since constant 1 has zero covariance at T and \(\nu(f)=0\). The remaining term is
\[
 \mathcal C_T(1,f)=-2\int_0^T p_s\operatorname{Cov}_\nu(Q_{T-s}1,Q_{T-s}f)\,dp_s<0,
\]
since the covariance is negative for all \(s<T\) and \(dp_s=-\lambda_1 e^{-\lambda_1 s}ds<0\). Hence the coefficient in (2) is strictly positive for the exact QSD calculation.

To meet the compact support hypothesis of [1], now replace \(\nu\) by \(m_\delta\), its normalized restriction to \([\delta,1-\delta]\). These converge in total variation to \(\nu\). For fixed T, sub-Markov contraction gives uniform total-variation convergence of the unnormalized measures \(m_\delta Q_s\) to \(\nu Q_s\) on \(0\le s\le T\). Survival probabilities converge uniformly, bounded below by a positive constant there for small δ, so the normalized measures do as well. The signed Stieltjes measures \(dp_s\) on \([0,T]\) converge in total variation: they are the negatives of the distributions of killed lifetime restricted to \([0,T]\), and the Markov kernel from starting state to lifetime contracts total variation. All integrands in (1) are bounded at fixed T, and with \(f_c=f-\eta_T(f)\) their convergence under this perturbation is uniform in s by the same total-variation and contraction bounds. Thus \(\mathcal C_T(1,f_c)\) is continuous at the original initial law in this total-variation approximation. It remains strictly negative for every sufficiently small fixed δ>0. Theorem 1 then gives Theorem 2.

This proves a strictly nonzero first-order bias at actual positive time for a linear observable. In particular the example cannot be explained by initial empirical variance of a nonlinear test at time zero.

## 5. Priority and scope

[1] Pierre Cardaliaguet, Marco Cirant, Joe Jackson, Panagiotis E. Souganidis, *Uniform in time weak convergence for a Fleming–Viot particle system with hard killing*, [arXiv:2609.22561v2](https://arxiv.org/pdf/2609.22561v2), Remark 1.3 physical p4, Theorem 1.1 physical p3, Remark 1.2 physical pp3–4. Their uniform-in-time upper bound is prior and not rederived here. Their explicit missing sharp-rate example is supplied by Theorem 2; no claim to new uniform-in-time exact expansions.

[2] Frédéric Cérou, Bernard Delyon, Arnaud Guyader, Mathias Rousset, *A Central Limit Theorem for Fleming–Viot Particle Systems with Hard Killing*, Annales de l'Institut Henri Poincaré, Probabilités et Statistiques 56 (2020), DOI [10.1214/19-AIHP976](https://doi.org/10.1214/19-AIHP976), [arXiv:1709.06771v1](https://arxiv.org/pdf/1709.06771v1). Theorem 2.6 physical p7, Corollary 2.7 physical p8, smooth diffusion Propositions 2.9–2.11 physical pp9–10; §3.5 Proposition 3.13 gives a prior L² bound. Their unnormalized unbiased martingale representation and covariance are explicitly prior. Our additional fourth-moment control and exact first-order ratio expectation justify the bias, and the interval eigenfunction computation gives a nonzero example. No novelty claimed for the classical martingale inequalities, heat equation, or quasi-stationary law.

Adjacent prior: Pierre Del Moral and Ajay Jasra, *A sharp first order analysis of Feynman–Kac particle models, Part I: Propagation of chaos*, Stochastic Processes and their Applications 128 (2018), 332–353, DOI [10.1016/j.spa.2017.04.007](https://doi.org/10.1016/j.spa.2017.04.007), gives first-order expansions and upper/lower bias bounds for discrete-time Feynman–Kac particle approximations. That important prior is not a continuous-time Brownian hard-killing boundary-cloning sharpness example. We do not claim novelty for the general idea of first-order particle bias.

Direct prior source check and indexed queries on hard-killing Fleming–Viot first-order weak bias and sharpness of 1/N rate returned [1], [2], and adjacent uniform-in-time propagation and CLT works, not the exact linear bias example. Direct WRS exact 2609.22561, author and hard-killing first-order bias queries returned zero; internal repository exact source ID zero. These checks are provisional. Two independent internal mathematical audits passed, including the covariance sign, fourth-moment estimate and rare denominator event, and compact-support transfer. The direct WRS/internal gate was completed as described above; supplemental catalog coverage is not asserted as exhaustive. No external peer review or formal verification is claimed.
