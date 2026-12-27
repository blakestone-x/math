# Exact finite-band harmonic-bath thermalization criterion: joint time-size spectral clusters and the two persistent bound modes

Candidate for independent mathematical and source audit, 2026-12-27. No external priority, peer-review, device or implementation claim.

## 1. Exact source and distinction

Qun Wei, S. Taylor Smith and Roberto Onofrio, *Equilibrium states of a test particle coupled to finite size heat baths*, Phys. Rev. E 79 (2009) 031128, DOI 10.1103/PhysRevE.79.031128; arXiv:1003.5051v2, https://arxiv.org/pdf/1003.5051. Their Eq. (1) is the single-bath harmonic model below; §III explicitly studies the time-sampled bare test-particle energy histogram with initially independent Boltzmann bath oscillators and arbitrary finite frequency bandwidth. The zero-initial-energy test case is included explicitly in Figure 6 and surrounding text. They numerically observe approximate Boltzmann thermalization and describe spectral dependence. They also acknowledge recurrence at fixed finite bath and conjecture qualitatively interpolation between zero and infinite bandwidth. We do not interpret this qualitative conjecture as a precise mathematical equality, nor contradict their finite-time approximate numerics. The present theorem gives a sharp exact criterion for convergence to the bath's actual temperature and identifies a rigorous obstruction for their explicit uniform finite-band distribution. The time-dependent alternating two-bath model Eq. (11) is not included.

Important prior: Alex V. Plyukhin, *Nonergodic Brownian oscillator*, Phys. Rev. E 105 (2022) 014121, DOI 10.1103/PhysRevE.105.014121, arXiv:2201.07694, already establishes nonthermalization from localized vibrational modes, with explicit bounded-upper-spectrum kernels and cyclostationary limits. Also *Thermalization is typical in large classical and quantum harmonic systems*, arXiv:2409.06489, Phys. Rev. Research DOI 10.1103/h9fj-ylgm, establishes typicality and many-mode criteria for harmonic systems and several initial ensembles, including microcanonical. These mechanisms are prior. The specific theorem below concerns initially cold central oscillator with independent canonical bath, empirical continuous-time energy distribution of a single realization (in probability), arbitrary simultaneous time and dimension scalings, an exact mean deficit, the spectral-cluster criterion, and a full exact atom test for this displacement-coupled model. Standard spectral resolvent/Friedrichs operator methods, Gaussian regression and classical Wiener atom formulas are prior tools; Maruyama's Gaussian spectral ergodicity criterion is related background. No first discovery of bound modes, thermalization or harmonic normal modes is claimed.

## 2. Model and exact theorem

Set Boltzmann constant one and write bath temperature Θ>0. For N oscillators with positive masses m_i and positive squared frequencies s_i, central mass M>0 and bare angular frequency Ω>0, take the exact single-bath Hamiltonian
\[
H= P^2/(2M)+M\Omega^2Q^2/2
 +\sum_{i=1}^N[p_i^2/(2m_i)+m_i s_i(q_i-Q)^2/2].
\]
Equal bath masses give the source model. Introduce mass-normalized central position x_0=√M Q, momentum v_0=P/√M, bath positions x_i=√m_i q_i, velocities v_i=p_i/√m_i, and a_i=√(m_i/M). Then
\[
H=\tfrac12|v|^2+\tfrac12x^T K_N x,
\quad x^TK_Nx=\Omega^2 x_0^2+\sum_i s_i(x_i-a_i x_0)^2.
\]
Thus K_N is real symmetric positive definite. Let ν_N be its central spectral probability measure at e_0 on squared frequencies: ν_N=Σ_λ w_λ δ_λ with w_λ=||E_λ e_0||², grouping all eigenspace degeneracies. All λ>0. Let μ_N be the pushforward of ν_N by λ↦√λ; call these positive normal frequencies (not uncoupled bath frequencies).

Initial central Q=P=0, and bath positions/momenta independently drawn from their free Gibbs distributions at Θ, equivalently x_i∼N(0,Θ/s_i), v_i∼N(0,Θ), independent over i and coordinate type. This is exactly the source's canonical distribution of independent oscillators (Boltzmann energy and uniform phase) and cold central test case. Frequencies/masses may be deterministic or random, with the probability statements conditional on them.

Let Y_N(t)=(Ω x_0(t),v_0(t)), observed bare energy E_N(t)=|Y_N(t)|²/2. Let the random empirical energy law on a single trajectory up to horizon H>0 be
\[
\mathcal L_{N,H}=H^{-1}\int_0^H\delta_{E_N(t)},dt .
\]
Here and below H in a subscript is the time horizon, not the Hamiltonian.

Define the real 2×2 matrix
\[
R_N(t)=\begin{pmatrix}
\Omega^2\int\lambda^{-1}\cos(t\sqrt\lambda)d\nu_N&
\Omega\int\lambda^{-1/2}\sin(t\sqrt\lambda)d\nu_N\\
-\Omega\int\lambda^{-1/2}\sin(t\sqrt\lambda)d\nu_N&
\int\cos(t\sqrt\lambda)d\nu_N
\end{pmatrix}
\]
and
\[
A_{N,H}=H^{-1}\int_0^H\|R_N(t)\|_F^2dt.
\]
For any deterministic sequence of finite baths and horizons, with no need for bounded bands at this stage, the following equivalence holds:
\[
\mathcal L_{N,H}\Rightarrow\mathrm{Exp}(\text{mean }\Theta)
\quad\text{in probability}
\quad\Longleftrightarrow\quad A_{N,H}\longrightarrow0.
\tag{1}
\]
Here Ω and masses may vary with N, even Θ may be scaled out if fixed normalized energy E/Θ is used. For clarity the statements below take fixed Ω,Θ. In fact the mean empirical energy is exactly
\[
\mathbb E\int E,d\mathcal L_{N,H}(E)=\Theta(1-A_{N,H}/2).
\tag{2}
\]
The same sufficiency holds for deterministic uniformly bounded normalized central initial Y_N(0), if the bath is instead prepared in the corresponding conditional Gibbs distribution, meaning x_i−a_i x_0(0) and v_i independent thermal Gaussians. That extension does not assert the shifted preparation equals the source's independent unshifted bath at nonzero Q(0).

Under uniform positive lower and finite upper bounds on coupled normal frequencies and on Ω, define
\[
m_{N,H}=\sup_{x\in\mathbb R}\mu_N([x,x+H^{-1}]).
\]
There exist constants c,C>0 depending only on these frequency bounds such that
\[
c m_{N,H}^2\le A_{N,H}\le C m_{N,H}.
\tag{3}
\]
Consequently exact empirical thermalization in every joint bath-size and observation-time limit is equivalent to absence of a spectral cluster of resolution 1/H holding nonvanishing central spectral weight. This includes closely spaced distinct frequencies, degeneracies, arbitrary mass configurations and arbitrary time scales. It is not just an assertion about the number of bath oscillators.

For each fixed finite bath, infinite time average yields the exact positive deficit
\[
A_{N,\infty}=\frac12\sum_{\lambda\in\operatorname{supp}\nu_N}
w_\lambda^2(1+\Omega^2/\lambda)^2 .
\tag{4}
\]
With uniform frequency bounds, time-first then bath-size exact thermalization iff max_λ w_λ→0. This is an equivalence for the iterated convergences in probability of histograms; no assertion of a pointwise limit at finite size.

## 3. Gaussian regression, empirical law and necessity

For each finite bath the full Gibbs law μ^eq is Gaussian with independent position x∼N(0,Θ K_N^-1) and velocity v∼N(0,Θ I). Integrating the shifted bath positions in the energy factorization shows that the marginal Y(0) is N(0,Θ I_2), independent of all x_i−a_i x_0 and bath velocities. In particular
\[
\Omega^2\langle e_0,K_N^{-1}e_0\rangle=1.
\]
The initial condition specified above is exactly this full Gibbs law conditioned on central Y(0)=0, in the regular Gaussian conditional sense. The full Gibbs law is invariant under the linear Hamiltonian flow.

Under that invariant law, denote the central process by Z(t). Direct diagonalization of x(t)=cos(t√K)x(0)+K^(-1/2)sin(t√K)v(0) and its derivative gives
\[
\mathbb E[Z(t)Z(s)^T]=\Theta R_N(t-s).
\]
In particular R_N(0)=I, R_N(−t)=R_N(t)^T and ||R_N(t)||op≤1 by covariance Cauchy–Schwarz. The normalized position-position response has factor Ω²/λ, not the bare deterministic propagator cos. This distinction matters because equilibrium bath positions are correlated with central position, although shifted coordinates are independent.

The conditional zero-central process has the same law as the centered Gaussian process
\[
Y(t)=Z(t)-R_N(t)Z(0).
\]
Indeed Gaussian regression makes this entire residual process independent of Z(0), and its conditional law is the original process given Z(0)=0. Thus
\[
\operatorname{Cov}(Y(t),Y(s))=\Theta[R_N(t-s)-R_N(t)R_N(s)^T].
\tag{5}
\]
At t=s this is Θ(I−R_NR_N^T) positive semidefinite and bounded above by ΘI. Taking its trace/2 proves (2). This also gives uniformly bounded energy moments of every fixed order, for all finite baths and t, by diagonalizing the 2-dimensional covariance and comparing its eigenvalues to Θ. In particular E has second moment at most 2Θ².

To prove sufficiency in (1), let g be a bounded Lipschitz function on R². Couple Z(t) and Y(t) as above. Their averaged expectations differ by at most
\[
\operatorname{Lip}(g)\sqrt{\Theta}\, H^{-1}\int_0^H\|R_N(t)\|_Fdt
\le \operatorname{Lip}(g)\sqrt{\Theta A_{N,H}}.
\]
The expectation of g(Z(t)) is that of g under fixed N(0,Θ I_2), independent of t,N.

For jointly Gaussian (U,V), bounded Lipschitz g,h, the covariance bound
\[
|\operatorname{Cov}(g(U),h(V))|\le
\operatorname{Lip}(g)\operatorname{Lip}(h)\,\|\operatorname{Cov}(U,V)\|_*
\tag{6}
\]
holds, where nuclear norm suffices. Proof: interpolate the cross-covariance by θB, θ∈[0,1], keeping both marginals fixed. The covariance block is the convex combination of the given covariance and the independent block diagonal, hence positive semidefinite. For smooth bounded derivatives the Gaussian covariance differentiation identity follows by Gaussian integration by parts, giving derivative Σ B_ij E(∂_ig)(∂_jh), bounded by operator/nuclear duality; approximate Lipschitz functions by smoothing, and if needed add tiny independent Gaussian noise to remove singularity, passing to the limit. All vectors here are 2D, so nuclear norm ≤√2 Frobenius norm.

Apply (6) and (5) to g(Y(t)),g(Y(s)). The double mean of ||R_N(t−s)||F is at most
\[
2H^{-1}\int_0^H\|R_N(u)\|_Fdu\le2\sqrt{A_{N,H}}.
\]
The double mean of ||R_N(t)R_N(s)^T||F is bounded by (H^-1∫||R_N(t)||F)^2≤A_{N,H}. Therefore the variance of the single-trajectory average H^-1∫g(Y(t))dt tends to zero whenever A→0. Together with the expectation estimate this proves convergence in probability against all bounded Lipschitz tests.

For energy take g(y)=f(|y|²/2), f smooth compactly supported on R (or on [0,∞) with bounded derivative and compact support). Then g is globally bounded Lipschitz. Such f provide a countable convergence-determining family on the half-line, with tightness in probability supplied by the uniformly bounded expected energy. Explicitly, expected empirical mass beyond B is ≤Θ/B. This implies weak convergence in probability of random probability measures, with limit the exponential energy distribution of two independent variance-Θ Gaussian coordinates. For deterministic bounded conditional central initial Y(0)=y, add deterministic R_N(t)y to the same residual process; its Lipschitz-test time-average difference is at most Lip(g)|y|√A, so the asserted sufficiency remains valid.

For necessity at zero central start, suppose the energy empirical law converges weakly in probability to exponential, hence against each bounded truncation E∧B. Their expectation averages converge to the corresponding truncated exponential mean because the tests are bounded. Uniform second moment gives expected discarded contribution ≤2Θ²/B. Let B→∞. Equation (2) forces A→0. This argument addresses the actual single-trajectory histogram, not merely the ensemble instantaneous mean.

## 4. Spectral clusters and all observation horizons

For a finite measure η on the real line and signed or complex weights as needed, let Fourier transform be ηhat(t)=∫e^{itω}η(dω). The triangular average identity is
\[
\frac1H\int_{-H}^H(1-|t|/H)|\widehat\eta(t)|^2dt
=\iint\operatorname{sinc}^2(H(\omega-\omega')/2)\,d\eta(\omega)d\overline\eta(\omega').
\tag{7}
\]
This follows by integrating the elementary triangular Fourier transform, Fubini with finite total variation. For positive η it is nonnegative and the kernel is pointwise nonnegative. For signed/complex η the RHS is bounded above by the same kernel applied to its total variation.

For a probability η with maximum interval mass m at scale 1/H, the RHS is at least c m² (restrict to any maximizing or approximating interval, where |H(ω−ω')|≤1). Also for any fixed ω, partition the other frequencies by signed intervals of width 1/H about ω: each has mass ≤m; the sinc-square is at most C/(1+j²) on the j-th interval away from origin. Sum to obtain upper bound C m. For any complex η whose variation is bounded by a constant times a base probability μ, the same upper bound holds with m of that probability and the constant squared.

Apply this to symmetric frequency probability μ_sym=(μ_N+reflection μ_N)/2, whose transform is R22(t)=∫cos(tω)dμ_N. The triangular average is bounded above by 2 times the unweighted time mean of R22², hence by 2A. Since an interval on the positive-frequency axis carrying near-maximal mass m contributes at least m/2 to μ_sym, the lower bound A≥c m² follows. The other three matrix entries are transforms of signed or real symmetric frequency measures with densities relative to μ_sym bounded by constants, because frequencies and Ω have uniform positive finite lower/upper bounds. For instance the sine term is the transform of the signed odd extension divided by i. The unweighted average from 0 to H of the squared modulus is bounded by twice a suitable triangular average on [-2H,2H] (on [-H,H] triangular weight ≥1/2 and normalization differs only by an absolute factor). At scale 1/(2H) the maximum interval mass is at most m, and for μ_sym it is also at most m since each reflected component has at most m. Summing upper estimates gives (3). No nonresonance or minimal frequency-spacing assumptions whatsoever are used.

For fixed bath, products of sin/cos at distinct positive frequencies have Cesàro mean zero. Grouped equal frequencies have squared-sine and squared-cosine means 1/2. Summing the four entries' squared means yields exactly (4). At fixed finite N the time empirical measure exists for each initial outcome: the finitely many normal phases traverse a one-parameter subgroup of a torus, whose time average on continuous functions is Haar on its orbit closure by the elementary Fourier character argument; energy is a continuous function of these phases. No rational independence is needed. Therefore the time-first interpretation of the probability limit uses actual finite-bath time-average random laws (bounded tests converge almost surely by this argument), and the necessity/sufficiency estimates survive taking H→∞ at fixed N. A_{N,∞} comparable to Σw², which tends to zero iff max w→0.

If ν_N converges weakly with common compact support bounded away from zero, then R_N(t)→R(t) uniformly on fixed compact time intervals (e.g. equicontinuity and pointwise weak convergence). Hence A_{N,H}→A_H for every fixed H. For any limiting ν, the limit of A_H as H→∞ equals
\[
\frac12\sum_{\lambda:\nu\{\lambda\}>0}\nu\{\lambda\}^2(1+\Omega^2/\lambda)^2.
\tag{8}
\]
For detail, expand each sine/cos square as double integral of sums of cosines of frequency differences and frequency sums. The time means converge pointwise to zero except on the frequency diagonal, where difference cosine has mean one; positive frequency lower bound rules out zero sums. Uniform bounded coefficients and dominated convergence yield the displayed formula, diagonal mass being sum of atom masses squared. This is the bath-size-first criterion in terms of limit atoms, as opposed to the time-first criterion in terms of finite-bath atom weights. One can realize the infinite-bath central residual process directly via a centered Gaussian process with stationary covariance ΘR(t-s) (positive definiteness follows by limits of finite-bath covariance matrices) and subtract R(t)Z(0). The continuous version on compact time intervals exists from uniform frequency bounds and Gaussian fourth moment increment estimates. The finite-bath central processes converge weakly in C([0,H],R²) by finite-dimensional covariance convergence and these same uniform increment estimates (Gaussian fourth moments O(|t-s|⁴)). The energy empirical law on a fixed compact interval is a continuous functional for this path topology under weak measures. Thus bath-size-first claims concern an actual central process and its empirical laws, not just a scalar mean. Its long-horizon criterion is proved directly by the same Gaussian arguments. A limiting atom need not by itself show a nonvanishing finite-bath IPR if it arises through a collapsing cluster rather than a single isolated eigenvalue. We do not interchange the two orders without additional information. If the limiting measure is atomless and H_N→∞ then m_{N,H_N}→0 by tightness and a compactness/Portmanteau argument: otherwise centers of intervals with a fixed positive mass have a convergent subsequence and every fixed closed neighborhood of the limiting center has that mass. Its shrinking intersection is an atom. Thus atomlessness ensures all diverging joint horizons.

## 5. Exact continuum spectral atom classification in the source scaling

Consider fixed Ω>0, bath squared frequencies in [a,b] with 0<a<b<∞, total ratio ξ_N=Σ_i m_i/M→ξ>0 and normalized weighted measure ρ_N=ξ_N^(-1)Σ_i(m_i/M)δ_{s_i}→ρ weakly on [a,b]. In particular the source's equal-mass scaling ξ=Nm/M with a fixed finite band and iid bath frequencies gives this weak convergence almost surely with ρ the law of squared frequency. No assumption of statistical randomness is necessary.

All coupled spectra live in a common compact positive interval. Indeed the triangular transform T_N x=(x_0,(x_i−a_i x_0)_i) and its inverse both have operator norm at most 1+√ξ_N by the triangle inequality. Therefore K_N=T_N^T diag(Ω²,s_i)T_N has min eigenvalue at least min(Ω²,a)/(1+√ξ_N)^2 and max at most max(Ω²,b)(1+√ξ_N)^2. In particular all preceding compact-frequency estimates apply.

The Schur complement gives central resolvent
\[
\langle e_0,(K_N-z)^{-1}e_0\rangle=1/F_N(z),
\quad F_N(z)=\Omega^2-z+\xi_N\int s\,d\rho_N(s)-\xi_N\int\frac{s^2}{s-z}d\rho_N(s)
=\Omega^2-z-\xi_N z\int\frac{s}{s-z}d\rho_N(s).
\tag{9}
\]
Here z is nonreal (real resolvent points also allowed). The right side is well-defined: for Im z>0, Im F_N(z)<0. Weak convergence gives pointwise F_N→F with ξ,ρ substituted, and then ν_N→the central spectral measure ν with transform 1/F. One can prove this by compact subsequential weak convergence and uniqueness of Stieltjes transforms (or moment extraction at infinity). Precisely the limiting bounded self-adjoint positive operator on R⊕L²(ρ) is
\[
K(x_0,h)=( (\Omega^2+\xi\int s d\rho)x_0-\sqrt\xi\int sh(s)d\rho,quad s h(s)-\sqrt\xi,s x_0).
\]
Its quadratic form is Ω²|x_0|²+∫s|h(s)−√ξ x_0|² dρ, so it has the same positive compact spectral bounds and Schur resolvent. Complexify when applying the spectral theorem.

**Exact atom test for every compactly supported probability ρ on [a,b].** A real λ has positive atom ν{λ} iff both
\[
J(\lambda):=\int\frac{s^2}{(s-\lambda)^2}d\rho(s)<\infty,qquad
\Omega^2-\lambda+\xi\int s\,d\rho-\xi\int\frac{s^2}{s-\lambda}d\rho=0.
\tag{10}
\]
The first integral is defined as infinity if there is an atom at s=λ (since s≥a>0); it ensures the absolute convergence of the last integral by Cauchy–Schwarz. Its weight is exactly
\[
\nu\{\lambda\}=\frac1{1+\xi J(\lambda)}.
\tag{11}
\]
Proof: in the continuum eigenvector equation, any eigenvector with nonzero central coordinate x0 must obey (s−λ)h(s)=√ξ s x0. If ρ has atom at λ, this forces x0=0, impossible. Otherwise L² existence requires finite J and h(s)=√ξ s x0/(s−λ) a.e. The central equation then gives exactly (10). Conversely under both conditions this vector exists and is an eigenvector, normalized by norm²=|x0|²(1+ξ J). The eigenspace with nonzero central component is one-dimensional in this representation because ρ has no atom at λ; if it has an atom at λ all eigenvectors there have zero central coordinate. The spectral projection weight at e0 is therefore (11). This test is valid also for singular or mixed ρ, without a claim about its continuous spectral type. In a real gap of supp ρ, F is smooth and strictly decreasing:
\[
F'(\lambda)=-1-\xi\int s^2/(s-\lambda)^2d\rho<0 .
\]
Hence each gap has at most one root, with existence iff its strict one-sided endpoint values straddle zero; endpoints themselves are included precisely by (10), not by informal sign interpolation.

**Uniform or positive-edge continuous band.** If ρ has density bounded below by a positive constant near both edges a,b, and suppρ=[a,b], then
\[
F(0)=\Omega^2>0,\qquad F(a-)=-\infty,\quad F(b+)=+\infty,\quad F(+\infty)=-\infty.
\]
The divergent signs follow directly from the simple-pole integral in (9), since s²≥a² near either edge; at infinity F=−λ+O(1). Strict monotonicity gives exactly one root λ_-∈(0,a) and one λ_+∈(b,∞). The two atoms have strictly positive weights w_-,w_+ by (11). If density is positive and locally bounded below throughout the interior, every λ∈[a,b] has J(λ)=∞, so these are the only central atoms. The uniform distribution of ordinary frequencies ω∈[√a,√b] used in the source has squared-frequency density proportional to s^(-1/2), positive throughout this compact band, hence satisfies these hypotheses. The result also covers their square/inverse-square frequency densities because a>0.

For finite baths with all s_i∈[a,b], F_N→F uniformly on compact real neighborhoods of the outer roots separated from the band, including derivatives, by weak convergence and bounded equicontinuous integrands. Strict sign straddle gives respective unique F_N roots converging to λ_±, and exact finite Schur eigenvector formula gives weights converging to w_±. Indeed on an interval disjoint from [a,b], every finite root yields an eigenvector via the same Schur formula and differentiating denominator gives (11) with ρ_N,ξ_N. All remaining finite spectral mass has weak atomless limit when density is positive locally throughout the band: remove these two atoms and use convergence of their locations and weights; the limiting residual is atomless by the exact atom classification. Consequently the maximum grouped finite residual weight tends to zero, and its squared weights' sum tends to zero. This proves equality of both iterated mean-deficit limits in the actual source's continuous positive band:
\[
\lim_{N\to\infty}A_{N,\infty}=\lim_{H\to\infty}\lim_{N\to\infty}A_{N,H}
=\frac12\sum_{\pm} w_\pm^2(1+\Omega^2/\lambda_\pm)^2>0 .
\tag{12}
\]
In fact the same limit holds for arbitrary simultaneous H_N→∞: isolate the two converging normal-frequency atoms with fixed distinct frequencies separated from the residual support, and apply (3)'s upper bound to the residual Fourier integrals after removal. Residual cluster mass at resolution 1/H_N tends to zero by atomlessness and weak convergence; squared cross terms in the time means vanish by Cauchy–Schwarz. For the two atoms direct trigonometric averaging holds uniformly as their frequencies and differences stay bounded away from zero. Hence (12) is the joint limit too. If only positive edge density is assumed without interior lower bound, both persistent outliers still prove a strictly positive obstruction and a uniform joint lower bound by (3), but additional embedded atoms are not excluded and equality (12) of only two contributions is not asserted.

Thus for any fixed nonzero mass ratio ξ and any fixed central frequency Ω>0, the literal bounded positive-density band cannot produce exact bath-temperature exponential bare-energy empirical thermalization in a diverging bath-size and time limit, even when Ω is inside the bath band. This is a mathematical statement about the unforced, cold-start model, not a statement about other bath preparations, infinite-band limits, noisy dissipative baths, or empirically indistinguishable approximate thermalization. Very small bound-mode weights can produce extraordinarily small mathematical deficits; no quantitative measurement claims.

## 6. Prior limits and review disposition

Exact repository ID 1003.5051 returned no match before this investigation. Conventional targeted author/title searches and indexed SauersML, aiXiv, Hexagon, LeftToSolve exact identifier searches revealed no exact matching empirical joint-resolution criterion; these are not exhaustive direct specialist archive checks. The general relation between localized modes and failure of pointwise thermalization is firmly prior (Plyukhin, above), and many-mode thermalization/typicality is likewise prior (2025 paper above). Distinguish present exact empirical histogram equivalence, arbitrary joint horizons, and compact-band atom thresholds/deficit in the exact source preparation. The source's qualitative finite-band interpolation is not formally disproved; strict exact bath-temperature thermalization is stronger than its reported numerical near-agreement. No claim about source's fitted temperature at moderate sampling times or about the switching model. No public action before independent review.
