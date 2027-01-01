# Slab-supercritical Weyl law and lower-edge delocalization for the supersymmetric random Schrödinger operator

January 1, 2027

## Scope

The weak-disorder Weyl law and failure of strong lower-edge dynamical localization previously established in [2,3] apply at each sufficiently large fixed coupling. The purpose of this companion is to move their applicability down to the entire slab-supercritical region in dimension at least four, using the existing convex-order slab comparison of Berger, Legrand, Poudevigne-Auboiron and Sabot [1]. In particular, Rapenne's exact moment reflection identity [5, Lemma 4.3] immediately gives all inverse moments from the positive moments already proved in [1]. We also record an alternative direct proof using their Lemmas 6.2–6.4. Neither the inverse-moment conclusion nor the ingredients of the slab comparison are claimed as new. The spectral transfer is the contribution. No equality of the slab and full-space critical points is asserted.

## 1. All inverse moments from the existing slab comparison

Fix \(d\ge4\). Write \(W_c^{(m)}=W_c(\mathbb Z^{d-1}\times[-m,m])\), and \(W_c^{\mathrm{slab}}=\inf_{m\ge1}W_c^{(m)}\), as in [1, equation (2.3)]. Suppose \(W>W_c^{\mathrm{slab}}\). Let \(\psi_n\) denote the usual pinned-box VRJP martingale in [1, equation (1.3)], and \(\psi\) its limit. The convention for the potential in [1] uses their \(\beta\) where [2] uses \(2\beta\); the harmonic function is unchanged.

**Proposition 1.** For every real \(p\), \(\sup_n\mathbb E[\psi_n^p]<\infty\) and \(\mathbb E[\psi^p]<\infty\). Moreover \(\mathbb E\psi=1\), \(\psi>0\) almost surely, and for every \(q>0\) the inverse powers \(\psi_n^{-q}\) converge to \(\psi^{-q}\) in every finite \(L^r,\ r\ge1\).

**Proof.** Positive powers follow from [1, Theorem 2.3] and the martingale convergence there. For \(p=-q<0\), Rapenne's all-real moment identity [5, Lemma 4.3, p. 16] says exactly \(\mathbb E\psi_n^{-q}=\mathbb E\psi_n^{1+q}\). Proposition 1 now follows directly from the positive-moment conclusion and Fatou plus uniform integrability at every higher moment. We give a second, independent derivation of the inverse-moment bound from the slab comparison to make the two-sided applicability transparent.

Choose \(m\ge1\) with \(W_c^{(m)}<W\), and set \(\epsilon=(W-W_c^{(m)})/2>0\), \(b=2m+1\). We use [1, Definition 6.1, Lemma 6.2 and equation (6.3)]: for any convex nonnegative test function \(f\), the expectation of \(f(\psi_n)\) is bounded above by that of \(f(M_n)\), the polymer partition function on a random toy graph. This graph consists of the integer segment \([-n,n]\), a cemetery vertex, all ordinary nearest-neighbor edges of weight \(\epsilon\), the cemetery edges at its endpoints of weight \(\epsilon\), and independent additional cemetery edges of law \(\mu_n\) at indices \(i\in b\mathbb Z,\ |i|\le n-m-2\). The expectation integrates both the graph weights and the potential on it. Here \(\mu_n\) is the law of the slab martingale at coupling \(W_c^{(m)}+\epsilon\). By [1, Lemma 6.3], these laws converge weakly to a probability supported on \((0,\infty)\), and each finite-\(n\) law is also supported there. Consequently,
\[
\lim_{\eta\downarrow0}\sup_n\mu_n((0,\eta))=0.
\]
Indeed one first chooses a closed low interval with arbitrarily small limiting mass, uses the portmanteau bound for all sufficiently large \(n\), and shrinks it for the finitely many remaining \(n\).

Let \(Y_a\) have inverse Gaussian law of mean one and parameter \(a>0\). Its density is \(\sqrt{a/(2\pi)}\,y^{-3/2}\exp[-a(y-1)^2/(2y)]\) on positive \(y\), so it has finite moments of every real order. Set
\[
A=\max(1,\mathbb E Y_\epsilon^{-q}),\qquad
C_0=A^b.
\]
Choose \(0<\eta\le\epsilon\) sufficiently small that \(\sup_n\mu_n((0,\eta))\le (2C_0)^{-1}=:u\).

For each \(n\), list the additional cemetery edges at nonnegative sites \(0,b,\ldots,b(J-1)\), where \(J=\max(0,\lfloor(n-m-2)/b\rfloor+1)\). Let \(K\) be the index of the first edge with weight at least \(\eta\), or \(J\) if none exists. For \(0\le k\le J\), independence gives \(\mathbb P(K=k)\le u^k\), including the terminal all-failure event. If \(K<J\), retain only the path from zero to site \(bK\) and its cemetery edge, reducing the latter's weight to \(\eta\). Otherwise retain the path from zero to \(n\), reducing its endpoint cemetery edge to \(\eta\). In either case the path has \(\ell\) ordinary edges of weight \(\epsilon\), and \(\ell\le bK+m+2\); this last bound includes boxes with no additional edge. Unused vertices have no effect on the connected component containing the start and cemetery. Equivalently one may leave them connected separately to the cemetery. The edge-deletion and weight-decrease monotonicity [1, Theorem E] is applied conditionally on the entire toy graph's edge weights.

For \(f_\delta(t)=(t+\delta)^{-q}\), \(\delta>0\), convexity and nonnegativity permit this comparison even though the desired limiting test is singular at zero. The finite-line polymer has distribution \(\prod_{i=0}^{\ell}A_i\) with independent \(A_i\sim Y_\epsilon\) for \(i<\ell\) and \(A_\ell\sim Y_\eta\); this is exactly the distributional identity established in the proof of [1, equation (6.5)] (pp. 28–29), and also covers \(\ell=0\). Hence its negative moment is at most \(A^\ell\mathbb E Y_\eta^{-q}\). Monotone convergence as \(\delta\downarrow0\) and the two convex comparisons give
\[
\mathbb E\psi_n^{-q}
 \le\mathbb E M_n^{-q}
 \le A^{m+2}\mathbb E Y_\eta^{-q}
       \sum_{k=0}^{J}u^k C_0^k
 \le 2A^{m+2}\mathbb E Y_\eta^{-q}<\infty.
\]
This uniform estimate does not assume any inverse integrability of the slab law \(\mu_n\). Fatou's lemma gives the corresponding limit bound, including positivity of \(\psi\). Almost sure convergence and uniform bounds at arbitrarily higher inverse powers give uniform integrability of \(|\psi_n^{-q}-\psi^{-q}|^r\), proving the final assertion. The positive moment bound gives \(\mathbb E\psi=1\). \(\square\)

## 2. Spectral consequences

Use the normalized operator \(H=(2\beta-P^W)/W\) of [2,3], where \(P^W\) is the weighted adjacency matrix with constant nearest-neighbor weights \(W\). Define the stationary field \(\psi_x\) by shifting the origin, the edge conductances \(\omega_{xy}=\psi_x\psi_y\) and the speed measure \(\theta_x=\psi_x^2\). Write \(D(W)\) for half the covariance matrix in the quenched invariance principle of the reversible walk with these conductances and speed measure.

**Theorem 2.** For every \(d\ge4\) and every \(W>W_c^{\mathrm{slab}}\), the integrated density of states satisfies
\[
N_H(E)\sim
  \frac{\omega_d}{(2\pi)^d\sqrt{\det D(W)}}E^{d/2},
 \qquad E\downarrow0,
\]
where \(\omega_d\) is the Euclidean unit-ball volume and \(D(W)\) is deterministic and positive definite. Also, almost surely, for every site \(o\), \(p>d\) and \(\varepsilon>0\),
\[
\sup_{t\in\mathbb R}\sum_x(1+|x-o|)^p
 \big|\langle\delta_x,e^{-itH}1_{[0,\varepsilon]}(H)\delta_o\rangle\big|^2=\infty.
\]
The same failure holds with any bounded spectral cutoff equal to one in a neighborhood of zero. These conclusions are the fixed-coupling part of the Weyl law and the lower-edge nonlocalization result in [2,3], now valid above the slab critical point.

**Proof.** The arguments in [2,3] depend on the original large-\(W\) assumption only through a finite sufficiently high two-sided moment bound on \(\psi\), positivity, mean-one normalization and, for the separate ordered free limit \(W\to\infty\), quantitative convergence of the field. Proposition 1 supplies the first three throughout the slab-supercritical region. The last is unnecessary for either conclusion here. For clarity we detail the transfer.

The field is shift covariant and ergodic as a function of the stationary 1-dependent beta field. The ground state satisfies \(H\psi=0\). Multiplication by \(\psi\) gives a unitary between \(\ell^2(\theta)\) and counting-measure \(\ell^2\), conjugating the nonnegative operator to the negative walk generator with rates \(\omega_{xy}/\theta_x\). The usual closed form equality and nonexplosion proof of [2] applies unchanged (the total outgoing rate is \(2\beta_x/W\)). The edge-only stationary representation of \(\theta\) in [2] follows by even-coset ergodicity of the alternating logarithm of adjacent edge products, since Proposition 1 ensures logarithmic integrability. This provides the stationary environment in the notation of [4].

For the general-speed local central limit theorem [4, Theorem 1.5], take \(p_0=q_0=r_0=8d\) in Assumption 1.4, so
\[
1/r_0+(r_0-1)/(p_0r_0)+1/q_0<2/d.
\]
The local edge and speed moments are all finite: \(\mu^\omega(x)=\sum_{y\sim x}\omega_{xy}\), \(\nu^\omega(x)=\sum_{y\sim x}\omega_{xy}^{-1}\), \(\theta_x^{\pm1}\), \(\mu^\omega(x)/\theta_x\) have every finite positive moment by finite sums and Hölder's inequality. Thus all moment tests in Assumptions 1.1 and 1.4 are met. The high-moment uniform integrability step in [2] uses only the deterministic exponent of polynomial local norms in [4, Lemma 3.3], so the arbitrary moment supply here is stronger than needed. Specifically the fourth moments of the on-diagonal normalized heat kernel \(t^{d/2}p^\theta(t,o,o)\) are uniformly bounded for \(t\ge1\), by local norm bounds followed by Jensen and Hölder. Multiplication by \(\psi_o^2\) preserves uniform integrability via Cauchy–Schwarz and \(\mathbb E\psi_o^8<\infty\).

In the heat kernel normalized with respect to \(\theta\), the quenched limit is
\[
 t^{d/2}p^\theta(t,o,o)\longrightarrow
  \big(\mathbb E\theta_o(4\pi)^{d/2}\sqrt{\det D(W)}\big)^{-1}.
\]
The ground state factor on the diagonal is \(\psi_o^2=\theta_o\); hence the speed mean cancels under expectation. The Laplace transform of \(N_H\) has leading coefficient \((4\pi)^{-d/2}(\det D(W))^{-1/2}\) times \(t^{-d/2}\). The nonnegative-measure Laplace Tauberian theorem gives exactly the coefficient stated.

For the second conclusion, the uniform spatial quenched local limit theorem on \(n<|x-o|<2n\), with \(t=n^2\), yields \(p^\theta(n^2,o,x)\ge c n^{-d}\) for all large \(n\); the Gaussian on the rescaled fixed annulus has a strictly positive minimum. The off-diagonal ground-state formula gives \(e^{-n^2H}(x,o)=\psi_x\psi_o p^\theta(n^2,o,x)\). Ergodicity and integrability show the annular sum of \(\psi_x^2\) is at least \(c'n^d\). The weighted squared norm of this heat evolution on the annulus therefore grows at least as a positive random constant times \(n^{p-d}\). Introducing the spectral cutoff changes that annular norm by at most \(C n^{p/2}e^{-\varepsilon' n^2}\) for some \(\varepsilon'>0\). Finally, on the nonnegative spectrum,
\[
e^{-sH}=\int_{\mathbb R}\frac{s}{\pi(s^2+t^2)}e^{-itH}\,dt
\]
as a strong Bochner integral. For each finite annular weighting operator its norm after applying the cutoff to \(\delta_o\) is at most the assumed supremum of the corresponding unitary norms. Unbounded heat norms contradict any such uniform supremum. Countability of the sites and a rational sequence of moments above \(d\), together with the common full-probability local limit and ergodic events, yields the simultaneous statement. The same proof works directly for every bounded cutoff equal to one near zero on that event; no countable choice of cutoff is needed. \(\square\)

This is not an absolutely continuous spectral-type theorem. Nor does it identify the critical point of either spectral phenomenon with \(W_c(\mathbb Z^d)\). In dimension three the slabs in [1] are recurrent for all weights, so this particular extension supplies no new dimension-three interval. The earlier sufficiently large fixed \(W\) theorem remains valid there. The ordered limit of the Weyl coefficient as \(W\to\infty\) is the separate conclusion already proved in [2].

## References and scope checks

[1] Q. Berger, A. Legrand, R. Poudevigne-Auboiron and C. Sabot, *A random polymer approach to the weak disorder phase of the vertex reinforced jump process*, arXiv:2503.10209, https://arxiv.org/pdf/2503.10209 . Actual primary Theorem 2.3, Definition 6.1 and Lemmas 6.2–6.4 with explicit tree product proof on pp. 28–29 verified. The positive moment theorem and convex-order construction are entirely due to these authors; the inverse-power observation is a direct application of their more general comparison. Conjectures 2.4–2.5 concern substantially broader statements and are not resolved here.

[2] *Disertori–Rapenne–Rojas-Molina–Zeng Open Question 1: weak disorder exact Weyl IDS and Laplacian coefficient*, immutable companion https://github.com/blakestone-x/math/blob/a1b9149678c05ef097ed7d08e4f8e83b48a3af9e/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/WeakDisorderExactWeylIDS-LaplacianCoefficient/paper.md .

[3] *Disertori–Rapenne–Rojas-Molina–Zeng Open Question 3: absence of strong lower-edge dynamical localization at weak disorder*, immutable companion https://github.com/blakestone-x/math/blob/d495914a6342ddf098c2f801d193c54f8165418b/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/WeakDisorderLowerEdge-AbsenceStrongDynamicalLocalization/paper.md ; source arXiv:2211.10268v4, published Journal of Spectral Theory 15 (2025), pp. 487–531, Open Questions 1 and 3 on pp. 494 and 496.

[4] S. Andres and P. A. Taylor, *Local limit theorems for the random conductance model and applications to the Ginzburg–Landau ∇φ interface model*, arXiv:1907.05311, https://arxiv.org/pdf/1907.05311 , J. Stat. Phys. 182, article 35 (2021), doi:10.1007/s10955-021-02705-5. Theorems 1.2, 1.5 and Lemma 3.3, Assumptions 1.1 and 1.4. Their quenched local limit theorem and kernel bounds are essential antecedents.

[5] V. Rapenne, *About the asymptotic behaviour of the martingale associated with the Vertex Reinforced Jump Process on trees and Z^d*, arXiv:2207.12683v2, https://arxiv.org/pdf/2207.12683v2 . Actual Lemma 4.3 at printed p.16 gives E ψ_n^p = E ψ_n^{1−p} for all real p; Lemma 4.2 gives the corresponding limiting conditional inverse Gaussian law when ψ>0. Thus Proposition 1 follows immediately from these prior results and [1, Theorem 2.3].

Targeted current searches found no exact spectral transfer above the slab critical point. Neither all inverse moments nor the direct convex-order ingredients are claimed new; the contribution is the fixed-coupling spectral consequences of their combination with [2,3]. A separate all-transient obstruction to strong lower-edge localization now improves the applicability of the nonlocalization conclusion, though the sharper p>d threshold here is recovered from the two-sided moment input.
