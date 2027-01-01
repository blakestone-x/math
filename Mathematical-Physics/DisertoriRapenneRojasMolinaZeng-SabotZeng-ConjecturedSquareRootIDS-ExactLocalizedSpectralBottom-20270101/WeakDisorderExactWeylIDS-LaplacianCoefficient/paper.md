# Exact weak-disorder spectral-edge asymptotics for the Sabot–Zeng operator

## An answer to Disertori–Rapenne–Rojas-Molina–Zeng's Open Question 1

Blake Stone — January 1, 2027

## Abstract

In dimension \(d\ge3\), at every sufficiently large fixed constant coupling \(W\), the normalized Sabot–Zeng random Schrödinger operator has integrated density of states asymptotic to an effective-diffusion coefficient times \(E^{d/2}\). The coefficient approaches that of the free lattice Laplacian as \(W\to\infty\), with relative error \(O_d(W^{-1/2})\). This answers Open Question 1 of Disertori–Rapenne–Rojas-Molina–Zeng (J. Spectr. Theory 15, 2025, 487–531), whose weak-disorder bound \(O(E)\) left the exact asymptotic and matching lower bound open. The proof uses the ground-state transform by the positive martingale-limit field, the general-speed-measure random-conductance local limit theorem, and explicit moment control to anneal the spectral diagonal with its random speed multiplier. The diffusion coefficient comparison follows from the martingale bracket and previously established weak-disorder Green bound. We do not claim a joint uniform two-parameter limit or a result throughout the entire transient region.

## 1. Statement and source

Fix \(d\ge3\). With the positive stationary potential law of Sabot–Zeng [SZ, Proposition 1] and constant edge weight \(W>0\), put
\[
 \mathcal H=2\operatorname{diag}\beta-P^W,\qquad
 (P^W f)(x)=\sum_{y\sim x}W f(y),\qquad H_\beta=\mathcal H/W .
\]
The last operator is the normalization of [DRRZ, arXiv v4 Eq. (10)]. Each finite principal matrix is positive definite almost surely. Bounded hopping and real diagonal multiplication give a nonnegative self-adjoint operator with compact-support core. Its integrated density of states \(N(E,H_\beta)\) is the expectation of the root spectral distribution \(\langle\delta_o,{\bf1}_{[0,E]}(H_\beta)\delta_o\rangle\), by [DRRZ, Eq. (12)] and the finite-box ergodic trace identity. The elementary verification in [L, §6] for constant weights needs no localization.

For increasing finite boxes \(\Lambda_L\), let \(G_L=(\mathcal H_{\Lambda_L})^{-1}\), \(\eta_L(x)=W|\{y\sim x:y\notin\Lambda_L\}|\),
\(\psi_L=G_L\eta_L\) inside the box and 1 outside. The actual [SZ, Theorem 1] provides the almost-sure finite positive entrywise Green limit \(\widehat G=\lim_L G_L\) and the finite nonnegative martingale limit \(\psi=\lim_L\psi_L\), independent of exhaustion. The latter obeys \(\mathcal H\psi=0\) pointwise by [SZ, Theorem 2]; it is positive in transience by Theorem 1(iv) and Proposition 3. Below we establish positivity and sufficiently high moments at all large W directly from established field estimates.

Define
\[
 \omega_{xy}=\psi(x)\psi(y),\qquad \theta_x=\psi(x)^2,\qquad
 \mathcal L f(x)=\theta_x^{-1}\sum_{y\sim x}\omega_{xy}(f(y)-f(x)).
 \tag{1}
\]
For this random-conductance walk, denote its deterministic Brownian scaling covariance by \(C_d(W)\), and its diffusion matrix by \(D_d(W)=C_d(W)/2\). This is the convention in which ordinary jumps at rate one to each nearest neighbor have \(D=I\).

**Theorem.** For every \(d\ge3\) there exists finite \(W_d\) such that for every fixed \(W\ge W_d\),
\[
 \boxed{\quad N(E,H_\beta)\sim
   \frac{\operatorname{vol}(B_1^d)}
        {(2\pi)^d\sqrt{\det D_d(W)}} E^{d/2}
                               \quad(E\downarrow0).\quad} \tag{2}
\]
The diffusion matrix is positive definite and, by lattice symmetries, a scalar matrix. It satisfies
\[
 (1-O_d(W^{-1/2}))I\preceq D_d(W)\preceq I
                    \quad(W\to\infty). \tag{3}
\]
In particular for the free lattice Laplacian \(2d-P\), with IDS \(N_\Delta\),
\[
 \lim_{W\to\infty}\lim_{E\downarrow0}
         \frac{N(E,H_\beta)}{N_\Delta(E)}=1 .
 \tag{4}
\]
The leading coefficient in (2) converges to the free coefficient with the rate in (3).

The literal source question is [DRRZ, Open Question 1, arXiv v4 printed p.9, published p.494]. They ask for exact low-energy asymptotics at weak disorder and whether they approach the Laplacian IDS. Their Eq. (20), Proposition 21 and published Eq. (1.12) prove \(N(E,H_\beta)\le C_d E\) for sufficiently large W; the discussion explicitly leaves a matching lower bound and exact asymptotic open. Our conclusion answers these two clauses in the specified sufficiently weak-disorder regime, with ordered limits. No claim is made about intervening critical parameters.

## 2. High moments and weak-disorder field convergence

The established wired field satisfies \(\psi_L(x)=e^{u_x}\), [DRRZ, Proposition 20]. Actual [DRRZ, Theorem 27, Eq. (94)] gives
\[
 \mathbb E\cosh(u_x-u_y)^m\le2
\quad(d\ge3,\ W\ge W'_0(d),\ 0<m\le W^{1/8}),
 \tag{5}
\]
all x,y in the finite box and all pinning choices. This is the DSZ theorem credited in their statement, extended there to arbitrary pinning and \(d\ge3\). Their Lemma 26, Eq. (93), gives at a wired boundary site y,
\[
 \mathbb E\cosh(u_y)^m\le2,\qquad m\le W/2.
 \tag{6}
\]
For any fixed \(M>0\), take \(W\) large enough that \(2M\le W^{1/8},W/2\). By \(\cosh(a+b)\le2\cosh a\cosh b\) and Cauchy–Schwarz, (5),(6) yield \(\mathbb E\cosh(u_x)^M\le2^{M+1}\), and hence
\[
 \sup_{L,x}\mathbb E[\psi_L(x)^M+\psi_L(x)^{-M}]
          \le2^{2M+2}. \tag{7}
\]
Fatou with \(0^{-M}=\infty\) proves \(\psi(x)>0\) almost surely and the same bound for \(\psi(x)^{\pm M}\). We choose one sufficiently large finite M below *before* choosing \(W_d\); this is not a claim that every moment exists at one fixed W.

For \(M>2\), (7) gives uniform integrability of \(\psi_L,\psi_L^2\). The [SZ, Theorem 1(ii)] martingale bracket, restated in [DRRZ, Proposition 20(2),(3)], gives
\[
 \mathbb E\psi_L(o)=1,\qquad
 \mathbb E\psi_L(o)^2=1+\mathbb E G_L(o,o).
 \tag{8}
\]
Indeed the martingale \(\psi_L(o)^2-G_L(o,o)\) starts at 1 in the empty-set initialization. We use the exact bound from the *proof* of [DRRZ, Proposition 21, printed pp.37–38 following Eq. (88)],
\[
 \mathbb E\widehat G(o,o)\le C_d/W\qquad(W\ge W_0(d)).
 \tag{9}
\]
Their transformed quadratic form is bounded uniformly by a finite free Green value, with a prefactor \(1/W\) from the unnormalized operator; this is the stronger bound underlying their normalized \(O(E)\) IDS estimate, not merely the weaker \(L^2\)-martingale remark afterward. Monotone and uniform-integrability convergence in (8) now prove
\[
 \mathbb E\psi(o)=1,\qquad
 \mathbb E(\psi(o)-1)^2=\mathbb E\widehat G(o,o)\le C_d/W . \tag{10}
\]
Thus as W increases the field tends to 1 in the sense of these uniform squared-moment estimates; no such convergence was assumed.

The potential law is stationary and one-dependent, hence mixing under translations tending to infinity by finite-cylinder approximation. The exhaustion-independent field \(\psi\) is a measurable translation-equivariant function of it and is also stationary, mixing and ergodic, including under the even-parity sublattice. The conductance law in (1) inherits stationarity and ergodicity.

## 3. Ground state and exact heat trace

Using \(\mathcal H\psi=0\), for finite-support f,
\[
 H_\beta(\psi f)(x)=\sum_{y\sim x}\psi(y)(f(x)-f(y))
                          =-\psi(x)\mathcal Lf(x). \tag{11}
\]
Multiplication \(Tf(x)=\psi(x)f(x)\) is a unitary from \(\ell^2(\theta)\) to ordinary \(\ell^2\) and maps finite-support subspaces onto themselves. The associated quadratic form on finite-support f is
\(\langle f,-\mathcal Lf\rangle_{\ell^2(\theta)}
=\sum_{\{x,y\}}\omega_{xy}|f(x)-f(y)|^2\).
Consequently the closure is exactly the form of \(H_\beta\) under T, by its compact-support core. Finite principal matrix semigroups similarly correspond to the walk killed on leaving the finite set. Exhaustion gives the infinite Friedrichs semigroup, and increasing killed-path events recover the ordinary walk. To check nonexplosion directly, its total jump rate at x is \(2\beta_x/W\) by the harmonic equation. The one-coordinate potential is reciprocal inverse Gaussian, [SZ, Proposition 1; DRRZ, text after Eq. (9)], so has exponential upper tail. Shell union bounds and Borel–Cantelli give \(\beta_x\le K_\beta\log(2+|x|_1)\) almost surely. After k nearest-neighbor steps the distance from the start is at most k; the successive holding times thus dominate independent rate-one exponentials divided by a fixed realization-dependent constant times \(\log(2+k)\). Their sum diverges by the strong law applied to the indicators of exponentials at least one. Thus the walk does not explode.

The source [AT, §1.1] defines its heat kernel as
\(p^\omega_\theta(t,x,y)=\Pr^\omega_x(X_t=y)/\theta_y\).
The unitary transform and the semigroup identity give exactly
\[
 \langle\delta_o,e^{-tH_\beta}\delta_o\rangle
       =\Pr^\omega_o(X_t=o)=\theta_o p^\omega_\theta(t,o,o). \tag{12}
\]
Indeed \(T^{-1}\delta_o=\delta_o/\psi(o)\); its norm in \(\ell^2(\theta)\) is one. The random speed multiplier in (12) is essential for the correct averaged constant.

For literal applicability of [AT] we justify that \(\theta\) is a measurable shift-covariant function of the edge environment \(\omega\) alone. On the bipartite lattice the edge products leave an apparent alternating scalar freedom. But \(\log\psi\) is integrable by (7), and along an even-length path from o to an even-parity x the alternating sum of the edge logarithms (last edge positive) equals \(\log\psi(x)-\log\psi(o)\). Average these measurable differences over even-parity sites in expanding boxes. By ergodicity under the even-parity sublattice, the limit is \(\mathbb E\log\psi(o)-\log\psi(o)\). The first term is deterministic for each fixed W. Thus \(\psi(o)\), and by translation each \(\psi(x)\), is measurable in \(\omega\) on a translation-invariant full-measure set. The speed function defined there by \(\psi(x)^2\), and off that set by 1, is shift covariant. This checks the actual environment requirement in [AT].

## 4. Quenched local limit and the required weighted annealing

Let \(\mu_x=\sum_{y\sim x}\omega_{xy}\), \(\nu_x=\sum_{y\sim x}\omega_{xy}^{-1}\), denoting the source's local conductance sums. Choose \(p=q=r=8d\), which satisfy [AT, Assumption 1.4]
\[
 1/r+(r-1)/(pr)+1/q<2/d.
\]
The corresponding moments \(\mathbb E[(\mu_o/\theta_o)^p\theta_o]\), \(\mathbb E\nu_o^q\), \(\mathbb E\theta_o^{-1}\) and \(\mathbb E\theta_o^r\) are finite by sufficiently large (7), Hölder and finite degree. In fact \(\mu_o/\theta_o=\sum_{y\sim o}\psi_y/\psi_o\), \(\nu_o=\sum_{y\sim o}(\psi_o\psi_y)^{-1}\). Moreover \(\mathbb E\omega_e^p+\mathbb E\omega_e^{-q}<\infty\) by the same estimate, and \(\mathbb E\theta_o<\infty\), \(0<\mathbb E[\theta_o/\mu_o]<\infty\) since \(\theta_o/\mu_o\le\psi_o/\psi_y\) for any one neighbor y. Together with positivity, stationarity and ergodicity, these check all three parts of [AT, Assumption 1.1] and the explicit edge moments of Theorem 1.2. Their Theorem 1.2 gives the deterministic nondegenerate diffusion covariance \(C_d(W)\). Their Theorem 1.5 is the general-speed-measure quenched local limit: uniformly in \(1\le t\le4\),
\[
 n^d p^\omega_\theta(n^2t,o,o)\longrightarrow
    (\mathbb E\theta_o)^{-1}(2\pi t)^{-d/2}
                                      (\det C_d(W))^{-1/2}
 \quad\text{almost surely}. \tag{13}
\]

One cannot simply multiply a quenched local limit by \(\theta_o\) and take expectations, even if an unweighted annealed limit is known. We prove the required uniform integrability from the actual maximal estimate [AT, Lemma 3.3, printed pp.24–25, based on Proposition 3.1]. For the chosen p,q,r it gives finite constants \(c_1,c_2,\kappa'=\kappa'(d,p,q,r)>0\) such that
\[
 \sup_{1\le t\le4} n^d p^\omega_\theta(n^2t,o,o)
 \le c_1\|1\vee\theta^{-1}\|_{1,B(n)}
               (A_4^\omega(c_2n))^{\kappa'}, \tag{14}
\]
where their Eq. (3.1) defines
\[
 A_4^\omega(R)=
 \|1\vee(\mu/\theta)\|_{p,B(R),\theta}\,
 \|1\vee\nu\|_{q,B(R)}\,
 \|1\vee\theta\|_{r,B(R)}\,
 \|1\vee\theta^{-1}\|_{q,B(R)}.
 \tag{15}
\]
The unweighted norms are spatial averages to the inverse power. The source [AT, §1.5] uses both the weight-normalized and the cardinality-normalized weighted norms; either is bounded, for \(g\ge0\), by
\[
 (|B|^{-1}\sum_{x\in B}g(x)^p\theta_x)^{1/p}
 (1+|B|^{-1}\sum_{x\in B}\theta_x^{-1})^{1/p}.
 \tag{16}
\]
For the weight-normalized version use \((|B|^{-1}\sum\theta_x)^{-1}\le|B|^{-1}\sum\theta_x^{-1}\), and for the other omit the extra factor.

Choose
\(M=\max(8,\lceil1000(1+\kappa')\max(p,q,r)\rceil)\)
in (7), and \(W_d\) large enough for (7) at M and (9). Every factor on the right of (14)–(16) is bounded by a finite power at most one of \(1+\) a spatial average of one of
\[
 \theta^{-1},\quad(1+\mu/\theta)^p\theta,\quad
 (1+\nu)^q,\quad(1+\theta)^r,\quad(1+\theta^{-1})^q .
\]
There are at most six factors after (16). Taking the fourth power and Hölder with six factors requires moments of these fields of order at most \(24(1+\kappa')\). These moments are finite uniformly over W large by (7): each field is bounded by a finite sum of one- or two-site products of powers of ψ, individual exponents in absolute value at most \(2\max(p,q,r)+2\). For example the second field is bounded by a constant times \(\psi_o^2+\sum_{y\sim o}\psi_o^{2-p}\psi_y^p\), the third by a constant times \(1+\sum_{y\sim o}\psi_o^{-q}\psi_y^{-q}\). Hölder for the two-site products is covered by M. For any such stationary nonnegative field F and exponent \(k\ge1\),
\[
 \mathbb E(1+|B|^{-1}\sum_{x\in B}F_x)^k
 \le\mathbb E(1+F_o)^k
\]
by Jensen and stationarity, uniformly over B. Powers less than one are bounded by the first moment. These estimates give a uniform fourth-moment bound on the left of (14), uniformly over n. This argument requires no mixing rate or independence of ψ and no integrable supremum over n.

Cauchy–Schwarz and \(\mathbb E\theta_o^4<\infty\) then give the sufficient weighted bound
\[
 \sup_n\mathbb E\left[
 \left(\theta_o\sup_{1\le t\le4}n^d
                             p^\omega_\theta(n^2t,o,o)\right)^2\right]
                         <\infty. \tag{17}
\]
Thus these products are uniformly integrable. For arbitrary real \(\tau\to\infty\) take \(n=\lfloor\sqrt\tau\rfloor\), \(t=\tau/n^2\to1\), in \([1,4]\) for all large τ. Equations (12),(13),(17) now give
\[
 \lim_{\tau\to\infty}\tau^{d/2}\mathbb E
     \langle\delta_o,e^{-\tau H_\beta}\delta_o\rangle
 =\frac{\mathbb E\theta_o}{\mathbb E\theta_o}
      (2\pi)^{-d/2}(\det C_d(W))^{-1/2}
 =(4\pi)^{-d/2}(\det D_d(W))^{-1/2}. \tag{18}
\]
The speed mean cancels exactly. No independence between the on-diagonal heat kernel and speed is used.

## 5. Exact IDS from the heat trace

Let \(\rho\) be the averaged spectral probability measure. By (18), its Laplace transform is asymptotic to \(b\tau^{-\alpha}\), with \(\alpha=d/2\), \(b=(4\pi)^{-d/2}(\det D_d(W))^{-1/2}\). For completeness define rescaled measures \(\lambda_\epsilon(A)=\epsilon^{-\alpha}\rho(\epsilon A)\), with Laplace transforms converging to \(bt^{-\alpha}\) at each \(t>0\). They are locally bounded by comparison with their transform at one. The tail contribution for \(x>R\) at t has limsup bounded by \(e^{-tR/2}b(t/2)^{-\alpha}\), by comparison with the transform at \(t/2\). Thus each vague subsequential limit has transform \(bt^{-\alpha}\). This determines the measure uniquely: weight candidates by \(e^{-x}\) to obtain finite measures, push forward by \(z=e^{-x}\in(0,1]\), and use equality of all polynomial moments from the transforms at positive integers. The unique candidate has density \(b x^{\alpha-1}/\Gamma(\alpha)\). It has no atoms at the endpoints of \([0,1]\), so evaluating that compact interval gives
\(\rho([0,\epsilon])/\epsilon^\alpha\to b/\Gamma(1+\alpha)\).
The identity \(\operatorname{vol}(B_1^d)=\pi^{d/2}/\Gamma(1+d/2)\) proves (2), including both upper and lower leading terms.

## 6. The large-coupling coefficient

Use the [ADS, §2.2 and Propositions 2.3,2.5] coordinate corrector as the orthogonal projection of the coordinate cocycle onto the solenoidal edge-energy subspace. Their covariance formula, divided by the mean speed per [ADS, Remark 1.5] or [AT, Remark 1.3], gives the diffusion variational formula
\[
 v^TD_d(W)v=(\mathbb E\theta_o)^{-1}
      \inf_\chi \mathbb E\sum_{i=1}^d
                    \omega_{o,o+e_i}(v_i+\chi_i)^2 . \tag{19}
\]
Here χ ranges over the energy-norm closure of stationary gradients of bounded local functions. The sign of χ is immaterial. In [ADS, Proposition 2.5] the covariance sums over all \(2d\) oriented edges; stationarity and cocycle antisymmetry give twice the forward-edge energy, canceled by \(D_d=C_d/2\). This checks the factor in (19).

Gradients have zero mean by stationarity, and the property passes to the closure by Cauchy–Schwarz with \(\mathbb E\omega^{-1}<\infty\) (also the explicit mean-zero corrector statement in [ADS, Proposition 2.3]). For each term, weighted Cauchy–Schwarz gives \(v_i^2\le\mathbb E\omega_i(v_i+\chi_i)^2\,\mathbb E\omega_i^{-1}\). Taking χ=0 for the upper bound gives
\[
 \frac1{\mathbb E\theta_o}\sum_i
           \frac{v_i^2}{\mathbb E\omega_{o,o+e_i}^{-1}}
 \le v^TD_d(W)v
 \le\frac1{\mathbb E\theta_o}\sum_i v_i^2\mathbb E\omega_{o,o+e_i}
 \le |v|^2 . \tag{20}
\]
The last step uses \(\mathbb E\psi_o\psi_{e_i}\le\mathbb E\psi_o^2=\mathbb E\theta_o\). The diffusion matrix is invariant under coordinate permutations and reflections of the stationary environment, and is therefore scalar. The bounds work even without using that symmetry.

Equation (10) gives \(\mathbb E\theta_o=1+O_d(W^{-1})\). Further
\[
 |(\psi_o\psi_{e_i})^{-1}-1|
   \le\frac{|\psi_o-1|}{\psi_o\psi_{e_i}}
                       +\frac{|\psi_{e_i}-1|}{\psi_{e_i}}.
\]
Cauchy–Schwarz, (10), and uniform inverse fourth moments from (7) show that the expectation of the right side is \(O_d(W^{-1/2})\). Hence \(\mathbb E\omega_{o,o+e_i}^{-1}=1+O_d(W^{-1/2})\). Substituting into (20) proves (3) and the stated coefficient rate. The free lattice symbol is \(2\sum_i(1-\cos k_i)=|k|^2+O(|k|^4)\) near its unique zero on the momentum torus, and normalized Fourier measure is \((2\pi)^{-d}dk\). Scaling \(k=\sqrt E\,z\) gives \(N_\Delta(E)\sim\operatorname{vol}(B_1^d)(2\pi)^{-d}E^{d/2}\). This proves (4) in the claimed order.

## 7. Sources and attribution

[DRRZ] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, DOI https://doi.org/10.4171/JST/545 , https://ems.press/journals/jst/articles/14298632 . Actual primary https://arxiv.org/pdf/2211.10268v4 , Open Question 1 printed p.9, Eq. (20), Proposition 20(2),(3), Proposition 21 proof pp.37–38, Lemma 26 Eq. (93), Theorem 27 Eq. (94). Their earlier \(O(E)\) upper bound and all high-order field estimates are directly credited.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, https://arxiv.org/pdf/1507.07944v4 , Proposition 1, Theorems 1–2, Proposition 3. Positive Green and martingale limits and harmonic equation.

[DSZ] M. Disertori, T. Spencer and M. R. Zirnbauer, *Quasi-diffusion in a 3D supersymmetric hyperbolic sigma model*, Comm. Math. Phys. 300 (2010), 435–486, DOI https://doi.org/10.1007/s00220-010-1117-5 , https://arxiv.org/abs/0901.1652 . Theorem 1 credited as the exact high-moment antecedent in [DRRZ, Theorem 27].

[AT] S. Andres and P. A. Taylor, *Local limit theorems for the random conductance model and applications to the Ginzburg–Landau \(\nabla\phi\) interface model*, J. Stat. Phys. 182 (2021), article 35, DOI https://doi.org/10.1007/s10955-021-02705-5 , https://arxiv.org/pdf/1907.05311 . Actual Assumptions 1.1,1.4, Theorems 1.2,1.5,1.7, Proposition 3.1 Eq. (3.1), Lemma 3.3 and Proposition 3.2. The weighted local limit and polynomial local-norm estimate are established there; their application here to the random speed multiplier in (12),(17),(18) is the new step.

[ADS] S. Andres, J.-D. Deuschel and M. Slowik, *Invariance principle for the random conductance model in a degenerate ergodic environment*, Ann. Probab. 43 (2015), 1866–1891, DOI https://doi.org/10.1214/14-AOP921 , https://arxiv.org/pdf/1306.2521 . Theorem 1.3, Remarks 1.5–1.6, §2.2 and Propositions 2.3,2.5 give the covariance and zero-mean corrector.

[L] B. Stone, *Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model*, January 1, 2027, immutable companion https://github.com/blakestone-x/math/blob/0e4a9c94a66d7b245b4b725441f80ce1fccea768/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/paper.md . The finite-box IDS identification applies independently of localization in the constant-weight setting.

The source/current screen directly located the original Open Question 1 and established RCM and supersymmetric moment theorems, not an exact earlier weak-disorder IDS asymptotic for this operator. The general local limit and homogenization principles are not new. The advance is verifying their applicability to this specific operator and identifying the exact averaged low-energy coefficient, with its weak-disorder limit. No assertion of full phase-transition uniqueness, critical behavior or all-band localization is made.
