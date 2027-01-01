# Exact equilibrium energy fluctuations for deterministic chaotic heat dynamics

Blake Stone — January 1, 2027

## Abstract

For the deterministic pinned harmonic chain with rapidly evolving chaotic magnetic forces introduced by Canestrari, Liverani and Olla, we identify the equilibrium fluctuation field at its diffusive timescale. The energy-shell fluctuations converge to the stationary mean-zero Ornstein–Uhlenbeck heat field, with exact static susceptibility \(1/2\) in the source's two-component energy normalization and decay governed by its macroscopic diffusivity. In the sufficient fast regime \(\varepsilon_N\le N^{-\alpha}\), \(\alpha>12\), we prove the finite-dimensional and time-integrated distribution limits, also conditionally on the magnetic histories in probability. If \(\alpha>24\), every finite set of smooth test functions converges jointly in the uniform continuous-path topology on compact time intervals, again conditionally in probability. The proof uses conditional Gaussian quadratic forms, a quantitative law for the propagator trace under the actual deterministic dynamics, and a dyadic conditional quadratic-chaos chaining estimate. The result is at equilibrium and in the stated fast-parameter regimes, not a nonequilibrium fluctuation theorem.

## 1. Source model, prior work and statement

Canestrari–Liverani–Olla [1], *Heat equation from a deterministic dynamics*, Inventiones Mathematicae **245**, 1437–1504 (2026), derive the macroscopic heat law for the **expected** energy profile of a pinned planar harmonic chain with a rapidly evolving deterministic chaotic magnetic field. Their corrected arXiv version 5 (November 2026) is the version used here. The missing probability law is identified in their actual p. 12 discussion. The companion [2] proves a probability-level law for bounded-temperature initial states under stronger fast-scale regimes, by a stochastic covariance trace martingale and a dimension-uniform deterministic smooth weak approximation. Here we use that result and extend to equilibrium *fluctuations*, not merely a law of large numbers.

The equilibrium Ornstein–Uhlenbeck limit for stochastic oscillator systems is classical and important prior art. Fritz–Nagy–Olla [4] study a different stochastic energy/deformation conserving chain; Erignoux–Simon [5] prove the equilibrium heat-fluctuation limit for a mass-disordered harmonic chain with degenerate conservative stochastic noise. Komorowski–Olla–Simon [3] provide a recent stochastic scalar-flip LLN and identify extension to the deterministic chaotic model as a prospective direction. The result here concerns the specified purely deterministic magnetic histories of [1], conditional as well as annealed, and does not claim the first general harmonic-chain equilibrium fluctuation theorem.

We retain the notation of [1,2]. Let \(x\in\mathbb T_N\), \(q_x,p_x\in\mathbb R^2\) and
\[
 \dot q_x=p_x,\qquad
 \dot p_x=\Delta q_x-\omega_0^2q_x+
                 \varepsilon_N^{-1/2} b(\theta_x^{\varepsilon_N}(s))Jp_x,
 \quad
 \theta_x^\varepsilon(s)=f^{\lfloor s/\varepsilon\rfloor}(\theta_x).
 \tag{1}
\]
Here \(\omega_0>0\) is fixed, \(f,b\) and the positive correlation parameter \(\gamma\) satisfy the assumptions of [1, Eqs. (2.1)–(2.6)] in corrected v5. The variables \(\theta_x\) are independent with the stationary fast density \(\rho_\star\), independent of the mechanical initial state. The total energy is
\[
 e_x=\tfrac12(|p_x|^2+|q_x-q_{x-1}|^2+\omega_0^2|q_x|^2),
 \qquad\sum_xe_x=N.
\]
With \(K_N=\omega_0^2 I-\Delta\), in the energy coordinates \(X=(K_N^{1/2}q,p)\in\mathbb R^{4N}\) this energy shell is \(\|X\|^2=2N\). Let \(X(0)\) be uniform on that Euclidean sphere. This is the mechanical microcanonical Liouville equilibrium law (the measure induced by \(\delta(\mathcal E_N-N)\,dq\,dp\), normalized to a probability; its linear energy-coordinate change has constant Jacobian and gives the uniform sphere, not Euclidean surface area on the physical ellipsoid), independent of all fast coordinates. Since every mechanical propagator is orthogonal in these energy coordinates, conditionally on any initial fast configuration the law of the mechanical state at every time separately is still uniform on that sphere. We use no mixing assumption on the mechanical flow itself.

Put \(\bar\varphi_N=N^{-1}\sum_x\varphi(x/N)\), \(\bar\varphi=\int_{\mathbb T}\varphi\), and for real \(\varphi\in C^\infty(\mathbb T)\) define the shell fluctuation
\[
 Z_N(t,\varphi)=\frac1{\sqrt N}\sum_x\varphi(x/N)
                      (e_x(X(N^2t))-1).
 \tag{2}
\]
In particular \(Z_N(t,1)=0\) identically. Define the heat coefficient, in the source normalization,
\[
 \kappa=\frac D{2\gamma},\qquad
 D=\frac{2}{2+\omega_0^2+\omega_0\sqrt{\omega_0^2+4}},
 \qquad P_t=\exp(\kappa t\partial_u^2)
 \tag{3}
\]
on the unit torus with Lebesgue probability measure.

Let \(Z\) denote the centered stationary mean-zero generalized Gaussian process with covariance
\[
 E[Z(t,\varphi)Z(s,\psi)]
       =\tfrac12 \langle\varphi-\bar\varphi,
                        P_{|t-s|}(\psi-\bar\psi)\rangle_{L^2(\mathbb T)}.
 \tag{4}
\]
This is the stationary Ornstein–Uhlenbeck heat field
\(dZ=\kappa\partial_u^2 Z\,dt+\sqrt{\kappa}\,\partial_u dW\)
on the nonconstant modes, with white space-time noise and zero total mode. Equivalently in an orthonormal real Fourier basis its nonzero modes are independent stationary scalar OU processes of drift \(-\kappa(2\pi k)^2\) and variance \(1/2\); the constant mode vanishes. This description gives an unambiguous law without a choice of stochastic distributional notation.

**Theorem 1.** Suppose \(\varepsilon_N\le N^{-\alpha}\), \(\alpha>12\). Then:

(a) Every finite collection of \(Z_N(t_j,\varphi_j)\) at deterministic macroscopic times and smooth real tests converges jointly in law to the corresponding values of \(Z\) from (4).

(b) The conditional law in (a), given all the initial fast coordinates \(\theta_x\) (hence the entire deterministic magnetic histories), converges in probability to that same nonrandom Gaussian law, in the topology of weak convergence of probability measures.

(c) For every \(T<\infty\), the time-integrated field on \([0,T]\times\mathbb T\) converges in law to the corresponding space-time distribution of \(Z\), in every negative Sobolev Hilbert norm of order \(-r\), \(r>1\), defined by the real trigonometric basis in space and the real orthonormal cosine basis in time. The conditional laws given the initial fast coordinates converge in probability in the same space.

If in addition \(\alpha>24\), then:

(d) For every finite collection of smooth real spatial tests \(\varphi_1,\ldots,\varphi_\ell\), the path
\((Z_N(t,\varphi_1),\ldots,Z_N(t,\varphi_\ell))_{0\le t\le T}\)
converges in law in \(C([0,T],\mathbb R^\ell)\) to the corresponding OU test paths, and its conditional laws given the fast history converge in probability in that space.

The stated \(\alpha\) thresholds are sufficient and not asserted sharp. Part (d) is finite-test path convergence; we do not claim a full spatial-distribution continuous-path tightness estimate. The theorem is for the equilibrium shell and independent stationary fast preparation, not for inhomogeneous Gaussian states.

## 2. Energy quadratic matrices and a quantitative auxiliary trace law

In coordinates \(X\), denote by \(E_{x,N}\) the symmetric positive semidefinite matrix for the local energy \(e_x=X^{\mathsf T}E_{x,N} X\). Then \(\sum_x E_{x,N}=I/2\), and translation covariance gives \(\operatorname{Tr}E_{x,N}=2\) since the dimension is \(4N\). Put
\[
 M_N(\varphi)=\sum_x\varphi(x/N)E_{x,N},\qquad
 M_N^\circ(\varphi)=M_N(\varphi)-\tfrac12\bar\varphi_N I .
 \tag{5}
\]
In particular \(\operatorname{Tr}M_N(\varphi)=2N\bar\varphi_N\), \(\operatorname{Tr}M_N^\circ(\varphi)=0\), \(\|M_N(\varphi)\|_{\rm op}\le\tfrac12\|\varphi\|_\infty\). The fluctuation (2) is
\(N^{-1/2}X(N^2t)^{\mathsf T}M_N^\circ(\varphi)X(N^2t)\).
We will need the following coordinate estimate for smooth tests:
\[
 M_N(\varphi)=\tfrac12
      \operatorname{diag}(\Phi_N,\Phi_N)+O_{\rm op}(N^{-1}),\qquad
 \Phi_N=\operatorname{diag}_{x}(\varphi(x/N)I_2),
 \tag{6}
\]
where the constant is bounded by \(C\|\varphi'\|_\infty\). In particular
\[
 \frac1N\operatorname{Tr}(M_N(\varphi)M_N(\psi))
     =\frac1N\sum_x\varphi(x/N)\psi(x/N)+O(N^{-1})
 \tag{7}
\]
for fixed smooth tests.

For clarity, write \(D_N\) for the periodic backward difference, with \(K_N=D_N^{\mathsf T}D_N+\omega_0^2 I\). The position block of (5) without centering is
\(\frac12K_N^{-1/2}(D_N^{\mathsf T}\Phi_N D_N+\omega_0^2\Phi_N)K_N^{-1/2}\).
The momentum block is \(\Phi_N/2\). The one-step shift commutators with \(\Phi_N\), and hence \([D_N,\Phi_N]\) and \([K_N,\Phi_N]\), have norm \(O(\|\varphi'\|_\infty/N)\). The integral representation of \(K_N^{-1/2}\) and \(\omega_0^2I\le K_N\le(\omega_0^2+4)I\) give the same commutator bound for \(K_N^{-1/2}\): the resolvent formula bounds its integrand by \(C N^{-1}\|\varphi'\|_\infty s^{-1/2}(\omega_0^2+s)^{-2}\). Commuting the multiplication matrix to the left thus gives (6). In (7) the leading trace is \(4\sum_x(\varphi(x/N)\psi(x/N)/4)\), and the operator norm of the product error is \(O(N^{-1})\) in dimension \(4N\). This also establishes its continuum Riemann-sum limit.

Write \(U_N(s_2,s_1)\) for the orthogonal mechanical propagator for the fast history from physical time \(s_1\) to \(s_2\), and \(U_N(s)=U_N(s,0)\). Our main auxiliary variable is
\[
 T_N(t,s;\varphi,\psi)
 =\frac1N\operatorname{Tr}\left(
        M_N(\varphi)U_N(N^2t,N^2s)
                   M_N(\psi)U_N(N^2t,N^2s)^{\mathsf T}\right),
 \qquad t\ge s .
 \tag{8}
\]
It is a function of the fast coordinates alone. For fixed \(\varphi,\psi\), its absolute value is bounded uniformly, e.g. by \(4\|M_N(\varphi)\|_{\rm op}\|M_N(\psi)\|_{\rm op}\).

**Lemma 2 (propagator trace law).** In the regime \(\alpha>12\), for every fixed smooth real \(\varphi,\psi\) and finite \(T\),
\[
 \sup_{0\le s\le t\le T}
 E_\theta\big|T_N(t,s;\varphi,\psi)
                 -\langle\varphi,P_{t-s}\psi\rangle\big|^2
 \longrightarrow0 .
 \tag{9}
\]
The supremum here is outside expectation. We additionally have a shrinking-threshold estimate. Write
\[
 R_N(T)=C_T(1+N^2)\varepsilon_N^{1/6}
                         (1+\log(1/\varepsilon_N))^2 ,
 \tag{10}
\]
the deterministic comparison scale of [2]. Let \(d_N\) be positive with \(d_N\to0\),
\[
 d_N\gg N^{-1/2},\qquad d_N\gg R_N(T).
 \tag{11}
\]
Then there are constants \(C_0,c,C>0\), depending on the fixed tests, model and \(T\) but not on \(N,t,s\), such that for sufficiently large \(N\),
\[
 \sup_{0\le s\le t\le T}
 P_\theta\big(|T_N(t,s;\varphi,\psi)
                    -\langle\varphi,P_{t-s}\psi\rangle|>C_0d_N\big)
 \le C\exp(-cNd_N^2)+C d_N^{-3}R_N(T).
 \tag{12}
\]

*Proof.* We first establish this for an interval from physical time zero of any length at most \(N^2T\). Choose a fixed \(b>\|\psi\|_\infty+1\), and define a positive auxiliary Gaussian covariance in energy coordinates
\[
 C_N^\psi=\frac{M_N(\psi)+bI}{c_N},\qquad
 c_N=\bar\psi_N+2b>0 .
 \tag{13}
\]
It is uniformly positive and bounded, and \(\operatorname{Tr}C_N^\psi=2N\) by (5). Independently of the fast preparation, take \(g\sim N(0,C_N^\psi)\) and normalize it to \(\sqrt{2N}g/\|g\|\). This is an auxiliary initial law within [2], not the equilibrium state used for the final field. For a fixed fast history let
\[
 F_N(t,g,\theta)=\frac{(\sqrt{2N}g/\|g\|)^{\mathsf T}
       U_N(N^2t)^{\mathsf T}M_N(\varphi)
       U_N(N^2t)(\sqrt{2N}g/\|g\|)}{N}.
\]
Its unnormalized conditional expected value (with \(g\) in place of the rescaled vector) is
\[
 m_N(t,\theta)
   =\frac{T_N(t,0;\varphi,\psi)+2b\bar\varphi_N}{c_N}.
 \tag{14}
\]
This uses only cyclicity, \(\operatorname{Tr}M_N(\varphi)=2N\bar\varphi_N\), and the orthogonality of \(U_N\).

We require the source mean theorem with a simple quantitative initial profile. The block estimate (6) makes \(C_N^\psi\) within \(O_{\rm op}(N^{-1})\) of
\(\frac1{2c_N}\operatorname{diag}(\Psi_N+2bI,\Psi_N+2bI)\), where here the sampled multiplication \(\Psi_N\) denotes the values of \(\psi\), not the source initial error parameter. The unnormalized expected local energy is
\[
 \operatorname{Tr}(E_{x,N} C_N^\psi)
     =\frac{\psi(x/N)+2b}{c_N}+O(N^{-1})
 \tag{15}
\]
uniformly in \(x\). To verify it directly, every \(E_{x,N}\) has rank at most six and bounded norm from the local quadratic, so the operator error in the covariance changes its trace pairing by \(O(N^{-1})\). For the approximating diagonal covariance, the kinetic trace is one half the two-component local covariance trace. The potential trace involves \(D_N K_N^{-1/2}(\Psi_N+2bI)K_N^{-1/2}D_N^{\mathsf T}+\omega_0^2K_N^{-1/2}(\Psi_N+2bI)K_N^{-1/2}\); the commutator estimates used for (6) move the sampled multiplication to the left with \(O(N^{-1})\) operator error, and the remaining operator is exactly \(I\), since the periodic difference commutes with \(K_N\). The kinetic and potential contributions are thus equal to \((\psi(x/N)+2b)/(2c_N)\) each, up to \(O(N^{-1})\).

The shell normalization changes the expected initial empirical test by \(O(N^{-1/2})\) uniformly for tests of sup norm at most one, by [2, Eq. (19)] or the following elementary inequality valid for any orthogonal \(V\) and symmetric \(M\):
\[
 \left|\frac{(\sqrt{2N}g/\|g\|)^{\mathsf T}V^{\mathsf T}MV
                  (\sqrt{2N}g/\|g\|)-g^{\mathsf T}V^{\mathsf T}MVg}{N}\right|
 \le\|M\|_{\rm op}\frac{|\|g\|^2-2N|}{N}.
 \tag{16}
\]
For this bounded Gaussian covariance the right side has square expectation \(O(\|M\|_{\rm op}^2/N)\). In particular the limiting initial auxiliary density is
\((\psi+2b)/c\), \(c=\bar\psi+2b\). For the \(k\)-th Fourier test, the initial expected-profile discrepancy is bounded by \(C(N^{-1/2}+(1+|k|)/N)\), by (15),(16), the Riemann approximation for the smooth \(\psi\) times that Fourier mode, and \(c_N=c+O(N^{-1})\). Thus the source initial error (their Eq. (2.12), summed with the seventh inverse frequency powers) is \(O(N^{-1/2})\). The source Theorem 2.7 applies to this auxiliary law, since its fast density is product stationary and the mechanical state has been normalized to the shell. In particular, using their \(\beta_*=\min(1,\alpha/6-1)=1\) for \(\alpha>12\), we obtain uniformly in terminal macroscopic time \(t\ge0\)
\[
 \left|E_{\theta,g} F_N(t,g,\theta)
            -\frac{\langle\varphi,P_t(\psi+2b)\rangle}{c}\right|
 \le C_{\varphi,\psi}\left(N^{-1/2}+N^{-1}(\log N)^2\right).
 \tag{17}
\]
By (16) the difference between \(E_g F_N(t,g,\theta)\) and \(m_N(t,\theta)\) is at most \(C_{\varphi,\psi}N^{-1/2}\) uniformly in the fast history, because orthogonality preserves all bounds. It follows from (14),(17) and \(c_N=c+O(N^{-1})\) that the expectation of \(T_N(t,0;\varphi,\psi)\) differs from the asserted trace target by \(O(N^{-1/2}+N^{-1}(\log N)^2)\), uniformly in \(t\ge0\). Also [2, deterministic variance bound (32)] gives
\(\operatorname{Var}(F_N)\le C(N^{-1}+R_N(T))\) for \(t\le T\). The variance of its conditional \(g\)-mean is at most this by the law of total variance, and (16) controls the mean replacement. This proves
\[
 \sup_{0\le t\le T}
 E_\theta|T_N(t,0;\varphi,\psi)-\langle\varphi,P_t\psi\rangle|^2
           \le C(N^{-1}+R_N(T)+N^{-2}(\log N)^4)\to0 .
 \tag{18}
\]

We next prove (12) for intervals from zero. The Gaussian concentration bounds of [2, Section 2] are uniform also at small thresholds \(d\in(0,1]\) satisfying \(d\gg N^{-1/2}\). More explicitly, for any deterministic orthogonal \(V\), the unnormalized initial quadratic Gaussian centered at its trace mean has tail at \(d\) bounded by \(2\exp(-cNd^2)\): diagonalize its matrix in standard normal coordinates, use
\(\log E\exp(\tau\sum_i b_i(\xi_i^2-1))\le C\tau^2\sum b_i^2\) for \(|2\tau b_i|\le1/2\), the bounded operator norm and \(\sum b_i^2=O(N)\), and a parameter proportional to \(d\). The norm-square term in (16) obeys the same estimate. Therefore even conditionally on any fixed fast history,
\[
 P_g(|F_N(t,g,\theta)-m_N(t,\theta)|>d)
            \le C e^{-cNd^2}.
 \tag{19}
\]
Here one may adjust the constant in the threshold or exponent; the trace mean is unnormalized and the inequality (16) makes this comparison direct.

The auxiliary Brownian-rotation stochastic comparator's unconditional Gaussian energy quadratic also obeys
\(P(|F_N^{\rm stoch}-E F_N^{\rm stoch}|>d)\le C e^{-cN d^2}\)
when \(d\gg N^{-1/2}\). This is exactly the proof of [2, Theorem 2]: the conditional trace martingale bracket is \(O(1/N)\) deterministically, giving the exponential bound at every threshold; conditional Gaussian quadratic and normalization estimates as just shown add the same tail, and the shift of the mean upon shell normalization is \(O(N^{-1/2})\). Its expectation differs from the deterministic auxiliary mean by \(O(R_N(T))\) by the smooth weak comparison [2, Theorem 3] applied to the quadratic.

Choose a scalar smooth cutoff which is zero inside distance \(d\) of the deterministic auxiliary mean, one outside distance \(2d\), and takes values in \([0,1]\). Applied to the bounded quadratic on the radius-two \(Y\)-ball, its \(C^3\) multilinear derivative norm is at most \(C d^{-3}\) for \(d\le1\). Indeed the first three scalar cutoff derivatives are \(O(d^{-j})\) and the quadratic has dimension-uniform smooth norms. At each terminal time use that cutoff in the weak approximation [2, Eq. (13)]. If \(d=d_N\) satisfies (11), the comparator tail (allowing a fixed fraction of \(d_N\) for the mean difference) proves
\[
 P_{\theta,g}(|F_N-E_{\theta,g}F_N|>2d_N)
 \le C e^{-cNd_N^2}+C d_N^{-3}R_N(T).
 \tag{20}
\]
By the triangle inequality with (19), the same type of bound with threshold \(3d_N\) holds for \(|m_N(t,\theta)-E_{\theta,g}F_N|\) under the fast law alone. Finally (14),(17) and \(d_N\gg N^{-1/2}\) give (12) from zero, with a constant \(C_0\). For the Gaussian trace comparison in (19) no probability conditioning on mechanical variables at later times is used; it concerns just the fixed auxiliary initial Gaussian.

For general intervals, the fast preparation at any physical grid time \(j\varepsilon_N\) has the same product stationary distribution as at zero. The relative propagator starting at that grid time and run for any prescribed duration has the law of a propagator from zero for that duration. For nongrid endpoints replace the initial physical time \(N^2s\) by its preceding grid time \(s_\varepsilon\). Replace the terminal physical time \(N^2t\) by \(s_\varepsilon+N^2(t-s)\) so the duration is unchanged. Both endpoints have moved by less than \(\varepsilon_N\). The short intervening propagators differ from identity in operator norm by \(C\sqrt{\varepsilon_N}\), because the deterministic skew coefficient in energy coordinates has norm at most \(C/\sqrt{\varepsilon_N}\) and its propagator norm is one. The composition identity for propagators thus changes the relative \(U\) in (8) by at most \(C\sqrt{\varepsilon_N}\), uniformly in the fast history and endpoints. Boundedness of the two test matrices and dimension \(4N\) show its normalized trace changes by at most this order. The heat target depends only on the duration, unchanged. This error tends to zero in (9) and is \(o(d_N)\) in (12) because \(\alpha>12,\ d_N\gg N^{-1/2}\). Applying the from-zero estimates to the replaced interval proves (9),(12). \(\square\)

The quantitative trace law also holds, with exactly the same interpretation and bounds, if in (8) both test matrices are replaced by \(M_N^\circ\) from (5), and their limit is
\(\langle\varphi-\bar\varphi,P_{t-s}(\psi-\bar\psi)\rangle\).
Indeed the identity terms can be computed exactly by orthogonality and the trace identity (5): the centered trace is \(T_N(t,s;\varphi,\psi)-\bar\varphi_N\bar\psi_N\). The respective continuum subtraction is \(\bar\varphi\bar\psi\); their difference is \(O(N^{-1})\) for smooth tests.

## 3. Conditional Gaussian finite-dimensional limits and the shell correction

Represent the equilibrium uniform sphere by
\[
 X(0)=\frac{\sqrt{2N}\,g}{\|g\|},\qquad
 g\sim N(0,I_{4N}/2),\quad g\text{ independent of }\theta.
 \tag{21}
\]
The ratio \(r_N=2N/\|g\|^2\) tends to one in probability, even in \(L^2\) for large \(N\), by the elementary Gaussian norm law (one only needs convergence in probability). By orthogonality,
\[
 Z_N(t,\varphi)=r_N W_N(t,\varphi),\qquad
 W_N(t,\varphi)=N^{-1/2}g^{\mathsf T}A_N(t,\varphi)g,\qquad
 A_N(t,\varphi)=U_N(N^2t)^{\mathsf T}
                    M_N^\circ(\varphi)U_N(N^2t).
 \tag{22}
\]
The matrices \(A_N\) are symmetric, traceless and uniformly bounded in operator norm for fixed tests. Conditional on \(\theta\), the variables in (22) are quadratic forms of one Gaussian, with exact zero mean for \(W_N\). The shell fluctuations also have exact zero conditional mean since the uniform sphere covariance is \(I/2\). This centering removes the conserved total mode from the outset; it is not a post hoc subtraction of a random mean.

For any finite set of real coefficients \(u_j\), smooth tests \(\varphi_j\) and times \(t_j\), put \(A=\sum_j u_j A_N(t_j,\varphi_j)\). Conditionally on the fast history, diagonalize the real symmetric \(A\) with eigenvalues \(a_l\). The linear combination of the unnormalized fluctuations is
\(\sum_l (a_l/(2\sqrt N))(\xi_l^2-1)\), where the \(\xi_l\) are independent standard normals; \(\sum_l a_l=0\). Expansion of the characteristic function (or the logarithm of the product of the individual centered Gaussian-square characteristic functions) gives
\[
 \log E_g\!\left[\exp\!\left(i\sum_j u_j W_N(t_j,\varphi_j)\right)
                    \mid\theta\right]
 =-\frac{1}{4N}\operatorname{Tr}(A^2)+O(N^{-1/2}),
 \tag{23}
\]
uniformly in the history for fixed coefficients and tests. Indeed \(\max_l|a_l|\le C\), \(\sum_l a_l^2\le4NC^2\), and the Taylor remainder is bounded by \(C N^{-3/2}\sum_l |a_l|^3=O(N^{-1/2})\). The logarithm here is defined by the sum of the expansions of the near-one factors and needs no global branch choice.

For \(t\ge s\), the composition identity \(U_N(N^2t)=U_N(N^2t,N^2s)U_N(N^2s)\) gives
\[
 N^{-1}\operatorname{Tr}(A_N(t,\varphi)A_N(s,\psi))
 =N^{-1}\operatorname{Tr}\left(M_N^\circ(\varphi)
       U_N(N^2t,N^2s)M_N^\circ(\psi)
                    U_N(N^2t,N^2s)^{\mathsf T}\right).
 \tag{24}
\]
This trace depends only on the relative fast history, not the earlier mechanical trajectory. Lemma 2 and its centered version make it converge in probability to
\(\langle\varphi-\bar\varphi,P_{t-s}(\psi-\bar\psi)\rangle\).
For the opposite ordering the same expression with the tests exchanged has identical limiting value by self-adjointness of \(P_t\).

Substitution into (23) proves, by the conditional characteristic functions, the finite-dimensional Gaussian limit with covariance (4), including the factor \(1/2\): the exponent is \(-\frac12\sum_{i,j}u_i u_j [\frac1{2N}\operatorname{Tr}(A_i A_j)]\). This is also consistent with the exact finite sphere covariance. In fact if \(v\) is uniform of radius \(\sqrt{2N}\) in dimension \(d=4N\), rotational invariance gives
\[
 E[v_i v_j v_k v_l]=
      \frac{(2N)^2}{d(d+2)}(\delta_{ij}\delta_{kl}+
                    \delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk}).
\]
For traceless \(A,B\), this implies
\(N^{-1}E[(v^{\mathsf T}A v)(v^{\mathsf T}B v)]
    =\frac{2}{4N+2}\operatorname{Tr}(AB)\),
asymptotic to \(\frac1{2N}\operatorname{Tr}(AB)\). Thus the zero total-energy constraint removes only the constant mode with the specified normalization.

For precision about the conditional statement, all conditional second moments for fixed tests and time collections are bounded independently of the history by the Gaussian trace formula or the displayed sphere identity and bounded operator norms. Thus the conditional finite-dimensional laws are tight uniformly in the history. For any subsequence in \(N\), choose a further subsequence along which the finite set of covariance traces in (24) converges almost surely (from convergence in probability). On this subsequence (23) gives conditional convergence of the unnormalized finite-dimensional probabilities by the ordinary characteristic function theorem, for almost every sequence of histories. The independent-of-history norm \(r_N\to1\) in probability; conditional tightness of the \(W_N\) vector and \(|r_N-1|\to0\) transfer the weak limit to \(Z_N\) by the usual Slutsky argument, without assuming their independence. This subsequence criterion proves convergence in probability of the conditional laws to the deterministic Gaussian law. Taking expectations proves annealed convergence as well. This establishes parts (a),(b) of Theorem 1.

## 4. Space-time distribution limit

For any real smooth \(\Phi(t,u)\) on \([0,T]\times\mathbb T\) consider the time-integrated unnormalized observable
\[
 \int_0^T W_N(t,\Phi(t,\cdot))\,dt
  =N^{-1/2}g^{\mathsf T}A_N[\Phi]g,\qquad
 A_N[\Phi]=\int_0^T A_N(t,\Phi(t,\cdot))\,dt .
\]
This matrix is symmetric traceless with norm bounded by \(C T\|\Phi\|_\infty\). Its normalized trace inner products with another such matrix are integrals of (24). For each fixed pair \(t,s\) the centered trace converges in probability by Lemma 2, and is uniformly bounded by \(C\|\Phi\|_\infty\|\Psi\|_\infty\). Thus convergence is also in \(L^1\) over fast histories for each fixed pair. Fubini and dominated convergence give convergence of their double integral in \(L^1\). The same argument as (23) therefore proves conditional joint Gaussian convergence in probability for arbitrary finite collections of these integrals. It gives exactly the integrated covariance of (4), and multiplication by the shared \(r_N\) transfers the statement to \(Z_N\) by conditional tightness and Slutsky as above.

Here is a concrete Hilbert-space interpretation. Fix \(T>0\), take the real cosine basis on \([0,T]\) orthonormal in \(L^2\) (including the constant) and a real trigonometric basis of \(L^2(\mathbb T)\), each member uniformly bounded in sup norm over its frequency (with a fixed factor depending on \(T\)). For \(r>1\), use the negative Sobolev norm
\[
 \|F\|_{-r}^2=\sum_{j,k}(1+j^2+k^2)^{-r}
                  |\langle F,e_j\otimes f_k\rangle|^2
 \tag{25}
\]
with the usual repeated real sine/cosine labels; a choice of the constant factor in time frequencies gives an equivalent norm. Conditional individual-time second moments of \(Z_N(t,f_k)\) are bounded uniformly in \(N,k,\theta,t\) by the exact sphere covariance and \(\|f_k\|_\infty=O(1)\). Cauchy-Schwarz in time implies every coefficient in (25), evaluated by integration of \(Z_N(t,e_j(t) f_k)\), has uniformly bounded conditional second moment. The weights in (25) sum finitely for \(r>1\). Hence the fields define elements of this Hilbert space almost surely, with bounded conditional expected squared norm. Given \(r'>1\), choose \(1<r<r'\). The embedding from order \(-r\) to \(-r'\) is compact (its diagonal singular weights tend to zero), so Markov's inequality yields tightness in order \(-r'\) uniformly in the fast histories. The same argument applies to the Gaussian target (4), which defines the corresponding distribution-valued random element. Its finite coefficient laws are precisely the integrated Gaussian limits just proved.

A countable coefficient family separates points and determines laws in this separable Hilbert space. For any subsequence take a further subsequence on which convergence of all finite coefficient laws holds almost surely (by diagonalization over countably many finite families and convergence in probability). Uniform conditional tightness and uniqueness of the limit imply weak convergence of the conditional Hilbert-space laws almost surely along that further subsequence. This proves conditional convergence in probability in the order-\(-r'\) topology, equivalently for every \(r'>1\), and taking expectations proves annealed convergence. This establishes (c). No time-path topology at this stage is required.

## 5. Conditional test-path tightness for \(\alpha>24\)

We prove the stronger path statement for a fixed smooth real spatial test \(\varphi\); finitely many tests then follow by union bounds and joint finite-dimensional convergence. It suffices to work first with \(W_N\) in (22).

### 5.1. Uniform covariance metric on a dyadic grid

Choose \(a>0\) so small that \(a<1/2\) and \(3a<\alpha/6-4\). This is possible exactly in the claimed sufficient regime \(\alpha>24\). Put \(d_N=N^{-a}\). By the same monotonicity near zero used in [2] to control its comparison scale, (10) obeys
\[
 R_N(T)=O_T(N^{2-\alpha/6}(\log N)^2).
\]
Thus \(d_N\gg N^{-1/2}\), \(d_N\gg R_N(T)\), and
\[
 N^2 d_N^{-3} R_N(T)\to0 .
 \tag{26}
\]
For \(T>0\), let \(J_N\) be the smallest integer for which the dyadic mesh length \(T2^{-J_N}\le N^{-2}\). Then \(2^{J_N}=O_T(N^2)\) and \(J_N=O_T(\log N)\). Consider all adjacent dyadic pairs at levels \(j=0,1,\ldots,J_N\), with endpoints \(lT2^{-j}\), \((l+1)T2^{-j}\). Their total count is at most \(2^{J_N+1}=O_T(N^2)\). Apply the centered version of (12) with \(\varphi=\psi\) to all these pairs and take a union bound. By (26) and \(N^2e^{-cNd_N^2}\to0\), except on an event of fast-history probability tending to zero, every such trace differs from its limit by at most \(C d_N\). Denote this good-history event by \(\mathcal H_N\).

For an adjacent pair \(t,s\) at level \(j\), let \(B=A_N(t,\varphi)-A_N(s,\varphi)\). Since \(\operatorname{Tr}A_N(t,\varphi)^2=\operatorname{Tr}(M_N^\circ(\varphi)^2)\) exactly,
\[
 \frac1N\operatorname{Tr} B^2
 =\frac2N\operatorname{Tr}(M_N^\circ(\varphi)^2)
       -\frac2N\operatorname{Tr}(A_N(t,\varphi)A_N(s,\varphi)).
\]
By (7) and centering the first normalized trace converges to
\(\|\varphi-\bar\varphi\|_{L^2}^2\) with error \(O(N^{-1})\); on \(\mathcal H_N\) the second is within \(C d_N\) of \(\langle\varphi-\bar\varphi,P_{|t-s|}(\varphi-\bar\varphi)\rangle\). The heat contraction gives
\[
 0\le\|v\|_2^2-\langle v,P_\ell v\rangle
          \le\kappa\ell\|v'\|_2^2,\qquad v=\varphi-\bar\varphi,
\]
by integration of its derivative or Fourier expansion. Therefore on \(\mathcal H_N\),
\[
 \frac1N\operatorname{Tr} B^2\le C_\varphi(2^{-j}+d_N)
 \tag{27}
\]
simultaneously for every adjacent pair in the grid family. No all-pairs bound over the whole time square is needed.

### 5.2. Quadratic-chaos chaining

Conditionally on any history, \(W_N(t,\varphi)-W_N(s,\varphi)\) is a traceless centered Gaussian quadratic of the matrix \(B\). Its eigenvalues are uniformly bounded in absolute value. The exact Gaussian-square moment calculation gives, for some constant \(c>0\),
\[
 P_g\big(|W_N(t,\varphi)-W_N(s,\varphi)|>u\mid\theta\big)
 \le2\exp\left[-c\min\!\left(\frac{u^2}{v},u\sqrt N\right)\right],
 \qquad v=N^{-1}\operatorname{Tr}B^2 .
 \tag{28}
\]
To verify (28), use the product formula for the moment generating function of the weighted centered squares with coefficients \(b_l/(2\sqrt N)\). Its logarithm is at most \(C\lambda^2 v\) for \(|\lambda|\le c_0\sqrt N\) by the bounded eigenvalues. The exponential Markov inequality at a parameter proportional to \(\min(u/v,\sqrt N)\) gives the two regimes in (28), also for the negative direction; the case \(v=0\) is a zero increment. This proof is fully conditional and uses no independence between different increment variables.

For each level \(j\ge1\), set
\[
 a_{j,N}=A\left(\sqrt{j(2^{-j}+d_N)}+j/\sqrt N\right)
\]
with \(A\) a sufficiently large constant. Given a history in \(\mathcal H_N\), (27),(28) show the probability that a specified adjacent level-\(j\) increment exceeds \(a_{j,N}\) is at most \(2e^{-c_A j}\), where \(c_A\) can be made larger than \(2\log2\) by choosing \(A\) large. Thus for every \(j_0\ge1\), uniformly on good histories,
\[
 P_g(\exists j_0\le j\le J_N,\ \text{an adjacent level-}j
       \text{ increment exceeding }a_{j,N}\mid\theta)
 \le C\sum_{j\ge j_0}2^j e^{-c_A j}.
 \tag{29}
\]
On the complement, any two points of the finest grid within \(T2^{-j_0}\) have fluctuation difference at most \(C\sum_{j=j_0}^{J_N} a_{j,N}\). To see this, approximate each of them by its preceding dyadic grid point at level \(j_0\), successively dropping binary digits; each refinement crosses at most one adjacent edge at the new level. The two level-\(j_0\) predecessors are equal or adjacent. The resulting chain uses at most two adjacent edges of each refinement level and one at the base level. Therefore
\[
 \sum_{j=j_0}^{J_N} a_{j,N}
 \le C_A\left(\sum_{j\ge j_0}\sqrt{j\,2^{-j}}
             +\sqrt{d_N}\,J_N^{3/2}+J_N^2/\sqrt N\right).
 \tag{30}
\]
The last two terms tend to zero for fixed \(a>0\), since \(J_N=O(\log N)\). The first tends to zero as \(j_0\to\infty\). The right side of (29) also tends to zero as \(j_0\to\infty\), uniformly over \(N\) and the good histories.

### 5.3. From grid to continuous paths

The exact mechanical energy flux identity used in [2, Eq. (35)] also holds for the unnormalized equilibrium Gaussian \(g\), whose conserved total energy is \(\|g\|^2/2\). With \(r_x=q_x-q_{x-1}\), the physical local derivative is \(p_x\cdot r_{x+1}-p_{x-1}\cdot r_x\); the magnetic force does no work. Cauchy-Schwarz bounds the sum of absolute current magnitudes by \(C\|g\|^2\). Thus summation by parts with a smooth spatial test of discrete gradient \(O(N^{-1})\) bounds the physical derivative of the unnormalized spatial-average energy by \(C\|g\|^2/N^2\), and its macroscopic derivative by \(C\|g\|^2\). The trace-centering contribution to \(W_N\) in (22) is time-independent. Hence its macroscopic derivative in absolute value is at most \(C\sqrt N\|g\|^2\), or \(O_P(N^{3/2})\), uniformly for any fast history (the Gaussian norm \(\|g\|^2/N\) is tight independently of that history). The trajectories are absolutely continuous through cell switching times. With grid mesh \(O(N^{-2})\), the maximum discrepancy from the nearest grid value is therefore \(O_P(N^{-1/2})\), uniformly conditionally on all histories. The same conclusion follows after shell normalization with its deterministic energy.

By (29),(30) and the grid-to-path bound, for every \(\eta>0\),
\[
 \lim_{\delta\downarrow0}\limsup_{N\to\infty}
  \sup_{\theta\in\mathcal H_N}
 P_g\left(\sup_{\substack{0\le t,s\le T\\ |t-s|\le\delta}}
       |W_N(t,\varphi)-W_N(s,\varphi)|>\eta\ \middle|\ \theta\right)=0 .
 \tag{31}
\]
At time zero each \(W_N(0,\varphi)\) is tight by the Gaussian quadratic variance formula, uniformly in history. Thus the conditional continuous-path laws are tight along sequences of good histories in the sense of the usual Arzelà–Ascoli probability modulus criterion. To be explicit, choose successively smaller \(\delta\)'s in (31) for a sequence of error thresholds decreasing to zero and summable probability bounds, and choose a compact range at time zero; intersections of these modulus bounds form compact subsets of \(C([0,T])\). Finitely many early indices can be ignored or treated separately. Since \(\mathcal H_N\) has probability tending to one, annealed tightness follows immediately. Conditional tightness for the shell paths follows from multiplying by \(r_N\to1\) in probability on the same Gaussian space; tight sup norms and the \(r_N\) norm law, uniform in histories, imply the difference of the two continuous paths tends to zero in probability along any good-history sequence. Finite collections of tests use the intersections of their finitely many good events and the same argument in \(\mathbb R^\ell\).

Every annealed path-law limit is therefore determined by its finite-dimensional distributions from part (a) and is the continuous OU test law of (4). To obtain the conditional assertion, consider any subsequence of \(N\) and choose a further subsequence such that the complement of the joint good-history event has summable probabilities, and the conditional finite-dimensional laws at every finite set of rational times in \([0,T]\) converge almost surely by a diagonal subsequence using part (b). Along that further subsequence the histories lie eventually in the good events almost surely. The conditional modulus tightness (31) then applies to that sequence of histories; every conditional continuous-path subsequential limit has the prescribed Gaussian distributions on rational times, which uniquely determine the continuous law. Thus the conditional path laws converge almost surely along that further subsequence, and hence in probability along the original sequence. This proves (d) and finishes Theorem 1.

## 6. Interpretation and scope

The covariance (4) has no conserved constant Fourier mode because the mechanical initial law is microcanonical with total energy exactly \(N\); the static susceptibility \(1/2\) comes from the four real energy coordinates per site and the source normalization of unit mean energy. The macroscopic drift is exactly the source heat diffusivity. The field is Gaussian because, after conditioning on the entire deterministic fast history, the only randomness is the initial isotropic Gaussian direction. Orthogonality alone would not make the multitime covariance deterministic; Lemma 2 is the crucial propagator trace homogenization statement. Likewise the continuous path result uses a quantitative shrinking-threshold trace estimate and conditional quadratic-chaos chaining, not simply the individual-time energy LLN or an annealed covariance.

The conditional limit here means convergence in probability of laws with respect to the stationary fast initial preparation. It is not asserted as an almost-sure limit along the full sequence \(N\). The fast-exponent thresholds are sufficient for the stated estimates and not claimed sharp; no result is claimed in a fixed-\(\varepsilon\) regime. The finite-test path conclusion is not a full \(C([0,T],H^{-r})\) field statement, while the space-time distribution limit for \(\alpha>12\) is in the explicitly defined negative Sobolev Hilbert spaces. No non-equilibrium fluctuation theorem is asserted; the auxiliary nonconstant covariance is used solely to identify/estimate the equilibrium propagator traces.

## References

[1] G. Canestrari, C. Liverani, S. Olla, *Heat equation from a deterministic dynamics*, Inventiones Mathematicae **245**, 1437–1504 (2026), DOI 10.1007/s00222-026-01429-1, corrected arXiv v5 https://arxiv.org/abs/2310.13338v5 . Exact mean result Theorem 2.7, Eqs. (2.1)–(2.14), p. 12 discussion, and normalization/standard families as used in [2].

[2] B. Stone, *From deterministic chaotic harmonic dynamics to the heat equation in probability*, January 1, 2027. Companion manuscript, particularly Theorem 2 (Gaussian trace concentration and low-rank martingale), Theorem 3 / Eq. (13) (dimension-uniform smooth weak comparison), Eq. (19) (shell normalization), Eq. (30) (comparison scale), Eq. (32) (deterministic energy variance), and Section 6 (bounded-temperature initial class and energy-coordinate commutators). Immutable published companion: https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Mathematical-Physics/CanestrariLiveraniOlla-KomorowskiOllaSimon-DeterministicHeatEquation-ProbabilityHydrodynamics-BoundedTemperatureInitialData-20270101/paper.md . This is the exact previously frozen same-program companion, not a separate claim of novelty for its estimates.

[3] T. Komorowski, S. Olla, M. Simon, *The hydrodynamic limit for the energy transport in a stochastically perturbed harmonic chain of oscillators*, September 2026, https://arxiv.org/abs/2609.11229 . Its Theorem 2.7 and Corollary 2.8 prove the time-integrated LLN for the different stochastic velocity-flip model and its introduction explicitly expects extension to other noises/chaotic dynamics.

[4] J. Fritz, K. Nagy, S. Olla, *Equilibrium Fluctuations for a System of Harmonic Oscillators with Conservative Noise*, Journal of Statistical Physics **122** (2006), 399–415, DOI 10.1007/s10955-005-8070-2. Classical stochastic equilibrium fluctuation antecedent for a different energy/deformation conserving model; no first generic OU limit claim is made here.

[5] C. Erignoux, M. Simon, *Equilibrium fluctuations for the disordered harmonic chain perturbed by an energy conserving noise*, Electronic Journal of Probability **24** (2019), paper 143, DOI 10.1214/19-EJP399, https://arxiv.org/abs/1402.3617v7 . They prove diffusive equilibrium energy fluctuations for the disordered harmonic chain with stochastic degenerate conservative perturbations; the deterministic chaotic magnetic model and our conditional law are different.

Exact-source and author searches and the broad deterministic chaotic magnetic heat-equilibrium-fluctuation scope identified [1] without this fluctuation theorem; stochastic classical results [4,5] and the contemporary stochastic LLN [3] are credited. The specific contribution is the deterministic equilibrium fluctuation theorem with conditional fast-history law, propagator trace method, and finite-test path analysis in the stated sufficient fast regimes, not the first general harmonic-chain Ornstein–Uhlenbeck limit.
