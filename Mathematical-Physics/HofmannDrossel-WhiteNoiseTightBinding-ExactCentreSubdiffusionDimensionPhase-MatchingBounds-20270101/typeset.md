# Sharp centre-of-mass subdiffusion exponents for white-noise tight-binding waves

Blake Stone — 1 January 2027

## Abstract

Hofmann and Drossel (2021, §3.3) report numerically and motivate phenomenologically that the mean-square centre-of-mass displacement of a one-dimensional white-noise tight-binding wave grows as the square root of time, even though the wave intensity itself spreads diffusively. We prove this sharp two-sided order for a site-started wave, and show its dimension transition: logarithmic growth in dimension two, and almost-sure convergence to a finite centre displacement in higher dimensions. The proof strengthens the two-copy collision resolvent estimate of [1] to a matching lower bound. The corrected-centre martingale's quadratic variation has a positive diagonal contribution proportional to the nearest-neighbor two-particle occupation population, while its finite off-diagonal contributions are of a provably smaller resolvent order in the recurrent dimensions. A nonnegative Laplace integral and a matching tail bound then yield the sharp cumulative quadratic variation, transferring to the actual wave centre by a bounded velocity correction. We do not claim a limit of the ratio to the indicated time power or logarithm.

## 1. Model and theorem

We use exactly the stochastic Schrödinger equation (1) of [1], with spatially independent diagonal white-noise potential of fixed strength \(\gamma>0\), translation-invariant real nearest-neighbor hopping \(J\ne0\), and initial state \(\psi_0=\delta_0\) on \(\mathbb Z^d\). Let \(m_j(t)=\langle\psi_t,X_j\psi_t\rangle\) denote its physical mean position in coordinate j. In [2, §3.3] the actual source states and reports the numerical observation \(\mathbb E\langle X\rangle^2\sim\sqrt t\) in this white-noise-potential unraveling in one dimension, together with a phenomenological explanation based on wave broadening and local coherence. [1] gives the rigorous matching upper-order bound and a full quenched almost-sure heat profile for the same model. Here we prove the other half of the observed nonclassical centre law, and the corresponding dimension-two logarithmic phase.

**Theorem.** For each fixed \(J\ne0,\gamma>0\), and \(d=1,2\), there are constants \(0<c<C<\infty,\ t_0<\infty\), such that for every coordinate j and \(t\ge t_0\),
\[
 c\, a_d(t)\le \mathbb E[m_j(t)^2]\le C\,a_d(t),\qquad
     a_1(t)=\sqrt t,\quad a_2(t)=\log(2+t).
\tag{1}
\]
For \(d\ge3\), each \(m_j(t)\) converges almost surely and in \(L^2\), by [1, Theorem 3]. Thus the unscaled centre of a site-started quantum wave has a recurrent-dimension divergence transition, although its full spatial intensity converges almost surely to the deterministic diffusive profile in every dimension [1, Theorem 1]. We prove the sharp two-sided orders in (1); an exact leading constant or centre fluctuation distribution remains unclaimed.

## 2. Matching relative-coordinate resolvent bounds

We retain the exact two-copy symmetric occupation basis and simultaneous-translation quotient of [1, §§3–4]. Let \(\mathcal O\) be the pair-orbit set, \(\widetilde L=\widetilde A-\widetilde\Gamma\) its exact bounded common-noise generator on \(\ell^2(\mathcal O)\), P the diagonal-orbit projection and Q its complement. Each diagonal orbit is a displacement \(r\in\mathbb Z^d/\{\pm1\}\), and the even extension of a diagonal field f is denoted \(\widehat f(r)\). The initial collision vector \(\eta\) is the unit diagonal orbit r=0. Recall \(P\widetilde A P=0\), \(\widetilde A^*=-\widetilde A\), and \(Q\widetilde\Gamma Q\ge\gamma I\). Write
\[
 \mathcal E_{\rm rel}(f)=
           \sum_{r\in\mathbb Z^d,\ |e|_1=1}
                           |\widehat f(r+e)-\widehat f(r)|^2.
\]
The lower occupation-edge inequality [1, Eq. (11)] has the matching upper:
\[
 c\mathcal E_{\rm rel}(f)
   \le \|Q\widetilde A P f\|^2
   \le C\mathcal E_{\rm rel}(f).
\tag{2}
\]
For clarity the upper follows directly from the same occupation edges: every nonzero off-diagonal entry of the commutator of a diagonal occupation field is a nearest-neighbor-in-occupation move between multisets obtained by moving exactly one particle by a lattice unit, with coefficient at most \(\sqrt2|J|\). Each diagonal-orbit representative can have at most \(4d\) such outgoing moves, and the resulting displacement changes from r to either r+e or r−e, up to reversal, which leaves \(\widehat f\) unchanged. Counting these entries gives the upper bound with dimension and hopping constants. The lower bound was proved by the injection of all relative nearest-neighbor moves with bounded multiplicity. Initially this holds on finite support and extends to the full Hilbert space by the bounded operators/forms.

For \(0<z\le1\), put \(u(z)=(z-\widetilde L)^{-1}\eta\), \(u_P=Pu,\ u_Q=Qu\). Define \(A=Q\widetilde A P\) as a map from P to Q for this section, and
\[
 K_z=z+Q\widetilde\Gamma Q-Q\widetilde A Q,\qquad
 M_z=zI_P+A^*K_z^{-1}A.
\]
Then exact Schur elimination from [1, Eq. (12)] gives
\[
 u_Q=K_z^{-1}Au_P,\quad M_z u_P=\eta.
\tag{3}
\]
Uniformly on the indicated z range,
\(\|K_z^{-1}\|\le\gamma^{-1}\) and \(\operatorname{Re}\langle h,K_z^{-1}h\rangle\ge c\|h\|^2\); the latter follows by taking \(w=K_z^{-1}h\) and using \(\operatorname{Re}\langle K_zw,w\rangle\ge\gamma\|w\|^2\), \(\|K_z\|\le C\). Thus, writing \(B_z\) for the bounded positive operator on P with quadratic form
\[
 \langle f,B_z f\rangle=z\|f\|^2+\mathcal E_{\rm rel}(f),
\tag{4}
\]
we have
\[
 \operatorname{Re}\langle f,M_z f\rangle\ge c\|B_z^{1/2}f\|^2,\qquad
 |\langle h,M_z f\rangle|
     \le C\|B_z^{1/2}h\|\,\|B_z^{1/2}f\|.
\tag{5}
\]
The first estimate uses the lower inequality in (2), and the second the upper in (2), Cauchy–Schwarz and \(\|K_z^{-1}\|\le\gamma^{-1}\). Constants are independent of z.

For each z, \(B_z\ge zI>0\) is invertible. Hence \(T_z=B_z^{-1/2}M_zB_z^{-1/2}\) is a bounded operator with numerical real part at least cI and operator norm at most C. Its inverse exists because the same real-part lower bound holds for its adjoint, so its range is closed and dense. Furthermore
\[
 c'\|h\|^2\le\operatorname{Re}\langle h,T_z^{-1}h\rangle
                   \le C'\|h\|^2,
\]
where the lower estimate is the same inverse accretivity calculation as for \(K_z\), and the upper follows by inverse norm. Since \(M_z^{-1}=B_z^{-1/2}T_z^{-1}B_z^{-1/2}\), this gives the two-sided diagonal resolvent comparison
\[
 c'\langle\eta,B_z^{-1}\eta\rangle
 \le \operatorname{Re}\langle\eta,u(z)\rangle
 \le C'\langle\eta,B_z^{-1}\eta\rangle .
\tag{6}
\]

The first quantity on the right and left is comparable to the usual lattice point Green function
\[
 F_d(z)=\int_{[-\pi,\pi]^d}\frac{d\theta}{(2\pi)^d}
  \frac1{z+\sum_{\ell=1}^d(1-\cos\theta_\ell)} .
\tag{7}
\]
Indeed the even extension identifies P with the even-function subspace of \(\ell^2(\mathbb Z^d)\) with norm squared between half and all of the full norm squared, and (4) has the full even lattice derivative sum. The squared operator norm of point evaluation \(f\mapsto f(0)\) in its energy norm is exactly \(\langle\eta,B_z^{-1}\eta\rangle\), by Cauchy–Schwarz with \(B_z^{1/2}\) and equality at \(B_z^{-1}\eta\). Fourier Cauchy–Schwarz gives its upper bound \(C F_d(z)\), as in [1]. For the lower bound take the even full-lattice Fourier function with transform \(1/(z+\sum_\ell(1-\cos\theta_\ell))\); for z>0 it is square summable and even, its value at zero is \(F_d(z)\), and its energy norm in (4) is at most \(C F_d(z)\) by Parseval. Its evaluation ratio gives the desired lower. Radial integration near zero yields \(F_1(z)\asymp z^{-1/2}\), \(F_2(z)\asymp\log(1/z)\) as z↓0, with both bounds; for \(d\ge3\) it has a finite positive limit.

Consequently the collision Laplace scalar satisfies
\[
 cF_d(z)\le u_P(0)=\langle\eta,u(z)\rangle\le C F_d(z).
\tag{8}
\]
Its reality and nonnegativity are the exact physical collision identity from [1, Eq. (10)]. More generally, every diagonal orbit component of u is real nonnegative: at time t the corresponding component of \(e^{t\widetilde L}\eta\) is the sum of nonnegative two-copy diagonal density entries, and u is its exponentially weighted time integral by contraction. In particular \(u_P(e_j)\ge0\). From (5) and (3), or directly the real energy identity of [1, Eq. (13)], we also have
\[
 \mathcal E_{\rm rel}(u_P)\le C F_d(z),\qquad
 \|u_Q\|\le C\sqrt{F_d(z)} .
\tag{9}
\]
Here the second follows using \(u_Q=K_z^{-1}A u_P\) and (2). Since one nearest-neighbor difference appears in the lattice energy,
\[
 |u_P(e_j)-u_P(0)|\le C\sqrt{F_d(z)}.
\tag{10}
\]
For d=1,2, \(F_d(z)\to\infty\); hence (8),(10) imply \(u_P(e_j)\ge c' F_d(z)\) for sufficiently small z. This is the needed local two-particle population estimate; it does not assume a classical random walk microscopic evolution.

## 3. Exact quadratic variation and its population component

Recall from [1, §7] the bounded velocity observable \(V_j=i[H,X_j]=iJ(T_{e_j}-T_{-e_j})\), the real martingale
\[
 N_j(t)=i\sqrt\gamma\sum_x\int_0^t
                      \langle\psi_s,[P_x,V_j]\psi_s\rangle\,dW_x(s),
\]
and the exact corrected-centre relation
\[
 m_j(t)=\gamma^{-1}(v_j(0)-v_j(t))+\gamma^{-1}N_j(t),
 \quad v_j(t)=\langle\psi_t,V_j\psi_t\rangle ,
\tag{11}
\]
with \(m_j(0)=0\) for the site-started state. The velocities are uniformly bounded. The actual quadratic variation density of this martingale is
\[
 \frac{d[N_j]_t}{dt}=4\gamma J^2
       \sum_x (a_x(t)-a_{x-e_j}(t))^2,\qquad
 a_x(t)=\operatorname{Re}(\overline{\psi_t(x)}\psi_t(x+e_j)).
\tag{12}
\]
To verify the coefficient, \(\langle[P_x,V_j]\rangle
 =\overline{\psi_x}(V_j\psi)_x-\overline{\overline{\psi_x}(V_j\psi)_x}
 =2iJ(a_x-a_{x-e_j})\); its product with \(i\sqrt\gamma\) is real, yielding (12). All these bounded-operator martingale identities are already justified in [1], including the integrability of the centre X_j and the finite time covariance.

We now express (12) in the two-copy orbit density \(R_t=e^{t\widetilde L}\eta\). Expand the real expression (all sums absolutely convergent by \(\sum|\psi|^2=1\) and Cauchy–Schwarz):
\[
 \sum_x(a_x-a_{x-e_j})^2
 =2\sum_x a_x^2-2\sum_x a_x a_{x-e_j},
 \quad
 2 a_x^2=|\psi_x|^2|\psi_{x+e_j}|^2+
                        \operatorname{Re}(\overline{\psi_x}^2\psi_{x+e_j}^2).
\tag{13}
\]
The first term summed over x, after expectation, is half the diagonal orbit population for relative displacement \(e_j\). In fact the two-copy symmetric occupation amplitude at \(\{x,x+e_j\}\) is \(\sqrt2\,\psi_x\psi_{x+e_j}\); its squared amplitude is twice the displayed product. Pushforward by simultaneous translation gives precisely \((R_t)_P(e_j)\), according to [1, Eq. (8)]. The second term of (13) is an off-diagonal two-copy matrix element between \(\{x+e_j,x+e_j\}\) and \(\{x,x\}\). For the cross term in (13), writing out the two real parts gives four products (up to conjugation):
\[
 |\psi_x|^2\psi_{x+e_j}\overline{\psi_{x-e_j}},
    \qquad \overline{\psi_x}^{\,2}\psi_{x+e_j}\psi_{x-e_j},
      \qquad\text{their complex conjugates}.
\]
The first compares the distinct occupations \(\{x,x+e_j\}\) and \(\{x,x-e_j\}\); the second compares \(\{x+e_j,x-e_j\}\) and \(\{x,x\}\). No Gaussian assumption is made: these are exact components of the rank-one symmetric two-copy density, with deterministic factors at most one from the normalized occupation basis. Since \(e_j\ne0\) and \(e_j\ne-e_j\) on the infinite lattice, all these matrix elements belong to distinct-ket/bra off-diagonal orbit types. Each of the finitely many forms has a translation orbit independent of x. Consequently there exists a fixed finitely supported vector \(\zeta_j\in Q\ell^2(\mathcal O)\), depending just on the chosen coordinate and occupation normalization, such that the expected nonnegative rate \(q_j(t)=\mathbb E\,d[N_j]_t/dt\) obeys
\[
 q_j(t)=4\gamma J^2\left(\tfrac12(R_t)_P(e_j)+
                                      \operatorname{Re}\langle\zeta_j,Q R_t\rangle\right).
\tag{14}
\]
More explicitly, choosing orbit representatives relative to the summation site 0, its three real coefficients are \(+1\) on \([(\{e_j,e_j\},\{0,0\})]\), \(-1/2\) on \([(\{0,e_j\},\{0,-e_j\})]\), and \(-1/\sqrt2\) on \([(\{e_j,-e_j\},\{0,0\})]\). The latter factors follow from the \(\sqrt2\) normalized amplitude for each distinct-site two-particle occupation. This gives the stated real pairing in (14); the coefficients may be combined if any representatives name the same orbit. Its exact norm is immaterial, but it is finite and independent of t and z. No sign information for the off-diagonal correction is assumed.

Taking the Laplace transform of (14), using \(u(z)=(z-\widetilde L)^{-1}\eta\) and (9),(10), gives
\[
 \int_0^\infty e^{-zt} q_j(t)\,dt
 =4\gamma J^2\left(\tfrac12 u_P(e_j)+
                                     \operatorname{Re}\langle\zeta_j,u_Q\rangle\right)
 \ge c F_d(z)-C\sqrt{F_d(z)} .
\tag{15}
\]
The integration of each orbit component is valid by contraction of the orbit semigroup and z>0. For d=1,2 the right hand side is at least \(c'F_d(z)\) for sufficiently small z. The corresponding upper bound follows from [1, Eq. (18)]: \(q_j(t)\le C\mathbb E\operatorname{IPR}(t)\), so its Laplace transform is at most \(CF_d(z)\) by [1, Eq. (14)]. Thus (15) supplies a genuinely positive leading-order lower estimate on the centre's martingale noise in both recurrent dimensions, not only the collision density. The off-diagonal term is exactly bounded at a smaller scale rather than dropped heuristically.

## 4. From nonnegative Abelian lower bound to true cumulative growth

Let \(Q_j(T)=\mathbb E[N_j(T)^2]=\int_0^T q_j(t)dt\) by the Itô isometry. It is nondecreasing. By [1, Theorem 2] and the inequality \(q_j(t)\le C\mathbb E\operatorname{IPR}(t)\), \(Q_j(T)\le C a_d(T)\) for \(T\ge2\), in d=1,2. Equation (15) and the comparison (7) show for sufficiently large T,
\[
 \int_0^\infty e^{-t/T}\,dQ_j(t)\ge c a_d(T).
\tag{16}
\]
We prove the matching cumulative lower bound without assuming a Tauberian exact asymptotic. For any fixed \(A>1\), integration by parts over \([AT,\infty)\), using the upper bound and nonnegative measure, gives
\[
 \int_{AT}^{\infty} e^{-t/T}\,dQ_j(t)
 \le T^{-1}\int_{AT}^{\infty}e^{-t/T} Q_j(t)\,dt
 \le C\int_A^\infty e^{-s} a_d(Ts)\,ds .
\tag{17}
\]
The first boundary term at infinity vanishes by the polynomial or logarithmic upper bound, and the term at AT is negative and can be discarded. For d=1 the last integral equals \(\sqrt T\int_A^\infty e^{-s}\sqrt s\,ds\). For d=2, \(a_2(Ts)=\log(2+Ts)\le \log(2+T)+\log s\) when \(s\ge1\), so the last integral is bounded by \(a_2(T)e^{-A}+\int_A^\infty e^{-s}\log s\,ds\). Choose A fixed large enough that the right side in either dimension is at most \(c a_d(T)/2\) for all sufficiently large T. In (16) the remaining integral over \([0,AT]\) is at most \(Q_j(AT)\) by nonnegativity. Hence \(Q_j(AT)\ge(c/2)a_d(T)\). Replacing \(AT\) by t and using comparability \(a_d(t/A)\ge c_A a_d(t)\) for large t yields
\[
 Q_j(t)\asymp a_d(t),\qquad d=1,2.
\tag{18}
\]
No monotonicity of the pointwise rate \(q_j(t)\) or sharp asymptotic constant is inferred.

Finally (11) gives
\[
 \left|\|m_j(t)\|_{L^2}
           -\gamma^{-1}\|N_j(t)\|_{L^2}\right|
                  \le 2\gamma^{-1}\|V_j\|_{\rm op}.
\]
Since (18) diverges in d=1,2, a bounded correction cannot change its order. Squaring after taking t sufficiently large proves both inequalities in (1). In d≥3 the already proved bounded integrated collision estimate and martingale convergence of [1, §7] give the stated finite centre limit. This completes the theorem.

## References and checks

[1] B. Stone, *Almost-sure diffusion of white-noise quantum waves and dimension-dependent centre motion*, January 1, 2027. Preceding manuscript, actual symmetric occupation covariance quotient, diagonal Schur and collision upper estimate (§§3–4), centre corrected martingale identity (§7). Immutable paper: https://github.com/blakestone-x/math/blob/4e3fc91f8bc3c3f5d44bc0c9533611902e0a13d5/Mathematical-Physics/SchenkerHofmannDrossel-WhiteNoiseTightBinding-AlmostSureQuantumDiffusion-TwoCopyCollisionBounds-20270101/paper.md . The new contribution is the matching diagonal resolvent lower and the positive diagonal martingale quadratic-variation comparison.

[2] M. Hofmann, B. Drossel, *Dephasing versus collapse: Lessons from the tight-binding model with noise*, New J. Phys. 23 (2021), 103025, DOI 10.1088/1367-2630/ac2ae2, https://arxiv.org/abs/2109.08533. Actual §3.3 numerical observation of \(\sqrt t\) mean-square centre growth and heuristic explanation, which in turn credits earlier random-medium directed-wave numerical/scaling work [18,19] in their bibliography. We prove the two-sided order, not an asymptotic constant or new numerical discovery.

[3] J. Schenker, *Diffusion in the mean for an ergodic Schrödinger equation perturbed by a fluctuating potential*, Commun. Math. Phys. 339 (2015), https://arxiv.org/abs/1406.4932. Actual Conjecture 1.3 is the bounded colored-potential quenched diffusion question. It is distinct from the white-noise-only centre theorem here.

The result is confined to a site-started wave and fixed nonzero nearest-neighbor hopping and fixed positive diagonal Hamiltonian white-noise strength. There is no claim for colored potentials, measurement collapse unravelings, static disorder, or interacting electrons. The one-dimensional exact exponent here is a rigorous proof of the numerical/heuristic order already credited in [2], not the first identification of the phenomenon. The new dimension-two logarithmic order is for the same explicit white-noise model. Direct source §3.3 and its directed-wave numerical/scaling antecedents were checked, along with current and repository searches for the exact common-noise model; no matching rigorous two-sided centre order in the stated model was located. The numerical/scaling prediction is fully credited.


Independent mathematical audit: two independent reviewers and a separate complete verification reconstructed the relative Schur-form comparability, comparison of nearest-neighbor diagonal with the collision diagonal, exact three off-diagonal quadratic-variation coefficients, positive Abelian bound and tail subtraction, and bounded velocity correction. No substantive mathematical blocker.

Reproducible finite checks: `HofmannDrossel-WhiteNoiseCentre-OrbitMatching-NumericalDiagnostic-20270101.py` (2316 bytes, SHA-256 5ed3c3fede2dc62018b36f65feee698a29529c0ee7b4d89df01803252451c759) and reference output `HofmannDrossel-WhiteNoiseCentre-OrbitMatching-NumericalDiagnostic-20270101.txt` (677 bytes, SHA-256 e7178ea6ca6e0134cd35379dfea1dc92b63302edc8e58d1455104171e6421aa5). Run `OPENBLAS_NUM_THREADS=1 python HofmannDrossel-WhiteNoiseCentre-OrbitMatching-NumericalDiagnostic-20270101.py`. The independently assembled direct quadratic variation divided by \((4\gamma J^2)\) and the exact occupation-orbit expression both give 0.049763131584 on the tested random state; finite resolvent checks are positive. These verify finite algebraic conventions, not the infinite-volume estimates.
