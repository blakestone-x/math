# Exact global heat–fidelity optimization for driven thermal qubits: coherence cannot improve the high-fidelity Pareto frontier

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `2beb783c73bf14c4fcf08a4663b371316ee8a2644b590edc57e0a8112aa7aaa0`. No external peer review or settled priority. The [full-fidelity exact-time Ohmic companion](low.md) extends the stated high-fidelity result to all targets in that specific source bath. This manuscript retains its own general scope.
Independently internally audited companion, Dec 26 2026, to *Vu-Saito-Finite-Time-Quantum-Landauer-Erasure-Reliability-Conjecture-Exact-All-Driven-Qubit-Bath-Optimal-Fidelity-Review-20261226.md* (10,869B). Same source program, no additional named solve count. Primary Vu–Saito PRL128.010602 arXiv2106.05743v3 Eq11–12, p3–5 studies joint heat and fidelity optimization numerically; explicit conjecture in parent only reliability λ=0. Here prove the exact all-coherent-drive reduction for high-fidelity targets and evaluate the scalar minimum for their bounded Ohmic gap model, not merely a bound on dissipated heat. Prior Mukherjee et al. arXiv1307.7964 Eq15 fixed amplitude-damping radial method, Liu et al. arXiv2412.04883 PRL134.100401 Eq4–7 diagonal fixed-axis heat functional/Euler–Lagrange optimization and unbounded-gap asymptotics fully credited. Our distinct proof is the global dominance over arbitrary axis driving (not inferred simply from a positive coherence lower bound), fixed lower+upper gap treatment and exact scalar global minimization. No hardware or general non-Markovian claim.

## 1. Scope and theorem
As parent, start \(\rho(0)=I/2\) and let target pure state have Bloch vector g_*. Inverse temperature β>0, instantaneous energy gap \(\epsilon(t)\in[E_-,E_+]\), \(0\le E_-<E_+<\infty\), arbitrary measurable energy eigenaxis ground direction \(\mathbf g(t)\) (in source restricted to an xz plane containing g_*), instantaneous Hamiltonian \(H=-\epsilon\mathbf g\cdot\sigma/2\). Set \(s(\epsilon)=\tanh(\beta\epsilon/2)\). Down/up jump rates \(\Gamma(\epsilon)(1+s)/2,\Gamma(\epsilon)(1-s)/2\) with continuous positive total Γ on this gap interval. At \(\epsilon=0\), the same chosen-axis generator is defined by continuity of rates and operator formula (if allowed), not an arbitrary degenerate Davies prescription. Source E_->0 avoids this issue. Ohmic source \(\Gamma(\epsilon)=\alpha\epsilon\coth(\beta\epsilon/2)\), extended at zero by \(2\alpha/\beta\) if gap zero allowed. Pure dephasing along current axis of bounded nonnegative rate is permitted and contributes no heat; no additional unrelated drive Hamiltonian in heat definition.

Heat dissipated to bath \(Q=-\int_0^T\operatorname{tr}(H\dot\rho)dt\), exactly source Eq2, and endpoint work quench costs not counted as heat. This is the source weak-coupling time-local model, detailed balance; all controls throughout satisfy gap bound; fixed initial/end gap and orientation can be imposed at isolated endpoints (quench allowed as original paper). Squared fidelity \(F(\rho(T),|g_*\rangle)=(1+\mathbf r(T)\cdot\mathbf g_*)/2\), \(\mathbf r\) Bloch vector. Write target fidelity \(F_*= (1+R_*)/2\), with \(0<R_*<s_+=s(E_+)\); and \(s_-=s(E_-)\).

**Theorem A.** If \(R_*\ge s_-\), the minimal heat among all measurable, possibly coherence-generating driving protocols of prescribed duration T and fidelity ≥F_* equals the infimum over nondecreasing radial protocols \(\mathbf r(t)=R(t)\mathbf g_*\) with fixed target ground axis, ending at exactly R_*. Such a protocol is specified by a measurable gap function \(\epsilon(R)\) on [0,R_*] with
 \[
 v(\epsilon,R)=\Gamma(\epsilon)(s(\epsilon)-R)>0\quad\text{a.e. }R,\quad
 \int_0^{R_*}\frac{dR}{v(\epsilon(R),R)}\le T.
 \tag{1}
 \]
Its heat is \(Q=\frac12\int_0^{R_*}\epsilon(R)dR\). Any remaining time can be spent at equilibrium radius R_* and gap \(E_{\rm eq}(R_*)=2\operatorname{atanh}R_*/\beta\), with no heat. For every coherent protocol meeting the fidelity target, there exists a noncoherent protocol of this form with no greater heat. The same equality with time *at most T*, rather than prescribed duration T, holds for all \(0<R_*<s_+\) without \(R_*\ge s_-\). With E_-=0, the prescribed-duration result holds for every nontrivial feasible target. Source E_->0 restricts our prescribed-duration theorem to high-fidelity targets, explicitly; no claim for exact prescribed duration and R_*<s_-.

**Theorem B (Ohmic actual bounded-gap model).** For R_*≥s_- and fixed T, or at-most T with any R_*>0 and active time constraint as detailed below, the exact optimal trajectory and heat are the scalar minimization above. Put \(g(E,R)=\alpha E[1-R\coth(\beta E/2)]\) with continuous zero-gap convention. Fastest feasible time
 \[
 T_{\min}(R_*)=\int_0^{R_*}\frac{dR}{g(E_+,R)}
 =-\Gamma_+^{-1}\log(1-R_*/s_+)
 \tag{2}
 \]
by parent theorem (also direct). At equality T=T_min, maximum-gap quench is optimal and gives Q=E_+R_*/2. For T>T_min and R_*≥s_-, choose \(\lambda>0\) so that
 \[
 \epsilon_\lambda(R)=\arg\min_{\substack{E_-\le E\le E_+\\g(E,R)>0}}
 \left[E+\frac{\lambda}{g(E,R)}\right],
 \qquad
 \int_0^{R_*}\frac{dR}{g(\epsilon_\lambda(R),R)}=T.
 \tag{3}
 \]
Then exact minimum \(Q_{\min}(T,F_*)=\frac12\int_0^{R_*}\epsilon_\lambda(R)dR\).
At each radius the minimizer unique and determined by simple scalar endpoint test or interior equation
 \[
 g(E,R)^2/\partial_Eg(E,R)=\lambda .
 \tag{4}
 \]
This globally solves the high-fidelity Pareto frontier (target fidelity constrained below, heat minimized) for the source model, not all possible scalar-weighted optima if their optimal target lies below s_-. In particular at source βE_-=0.4, \(s_-=\tanh(.2)\), so covers fidelity \(F_*\ge(1+\tanh(.2))/2\approx .5987\), including all practical near-unity targets. The maximal attainable fidelity is strictly below1 at finite T and finite gap. If T<T_min there is no feasible protocol. No claim finite slew rate or prescribed continuous ramps attain identical optimum (quench/measurable source controls).

## 2. Exact heat and radial derivatives
Set R=|\mathbf r|, c=\mathbf r\cdot\mathbf g/R when R>0. Direct dissipator computation as in parent yields
 \[
 \dot R=\Gamma(\epsilon)[s(\epsilon)c-\tfrac{R}{2}(1+c^2)]-D_\phi,
 \quad D_\phi\ge0,
 \qquad \dot Q=\frac{\epsilon\Gamma(\epsilon)}2(s(\epsilon)-Rc).
 \tag{5}
 \]
Hamiltonian rotation does not affect radius or heat, and dephasing along instantaneous axis gives D_\phi≥0, no longitudinal contribution to heat. Formula for heat follows H=−εg·σ/2, −tr(H dotρ)=ε g·dot r/2. Hence for all R>0
 \[
 \dot Q-\frac{\epsilon}2\dot R
 =\frac{\epsilon\Gamma}2\left[s(1-c)+\frac R2(1-c)^2\right]
 +\frac\epsilon2D_\phi\ge0.
 \tag{6}
 \]
As in parent, if \dot R>0, necessarily s(ε)>R (if s=R max aligned drift0, if s<R the completed-square upper is negative). Therefore \(\dot R\le v(\epsilon,R)\) in every positive radius-increase moment. The parent comparison also proves \(R(t)\le u_+(t)<s_+<1\) for Ohmic source; for general Γ its envelope comparison similarly gives R(t)<s_+ in every finite time. The radius is absolutely continuous with a.e. derivative (on radius-zero set derivative0 a.e.).

Let S(R)=binary entropy with eigenvalues (1±R)/2, natural logarithm. \(S'(R)=-\operatorname{atanh}R\). The entropy production rate
 \[
 \sigma(t)=\beta\dot Q(t)+\frac{d}{dt}S(R(t))
          =\beta\dot Q(t)-\operatorname{atanh}R(t)\,\dot R(t)\ge0
 \tag{7}
 \]
is pointwise nonnegative by detailed balance and Spohn inequality for instantaneous stationary Gibbs state (classical semigroup relative entropy contraction via differentiating at time zero also enough); full rank holds because radius<s_+<1. This is exactly conventional source entropy production; no claim it is newly established. If pure dephasing added, it preserves Gibbs and also obeys inequality. For completeness, for each fixed t let \(\mathcal L_t\) generator preserve π_t, apply monotonicity of quantum relative entropy under e^{u\mathcal L_t} and derivative at u=0, obtaining \(-\mathrm{Tr}(\mathcal L_t\rho)(\log\rho-\log\pi_t)\ge0\). Since \(\log\pi_t=-\beta H_t-\log Z_t\), trace zero and derivative entropy formula yield (7). At an instantaneous Hamiltonian quench state unchanged, Q and S unchanged, so no additional entropy-production jump.

## 3. Removing all coherent detours and backtracking, without assuming heat itself nonnegative
Suppose an admissible protocol meets the target. Then R(T)≥R_*. Define its capped running maximum
 \[
 M(t)=\min\{R_*,\max_{0\le u\le t}R(u)\}.
 \]
For any absolutely continuous R, M is absolutely continuous nondecreasing (increase on a collection of disjoint intervals bounded by variation of R there) and for a.e. t with \(M'(t)>0\), one has R(t)=M(t)<R_* and \(R'(t)=M'(t)>0\). Indeed where R<M, running maximum is locally constant to the right and differentiability gives M'=0; on equality set R−M=0, derivatives coincide a.e. by the usual derivative-on-level-set fact. The cap only makes M'=0 after first attainment R_*. Thus M(0)=0,M(T)=R_*.

Use the one-dimensional monotone area/change-of-variable formula. For almost every radius r∈(0,R_*) there is a unique record time t(r)=inf{t:M(t)≥r} with M(t(r))=r, derivatives exist, and \(w(r):=M'(t(r))=R'(t(r))>0\). Plateau values countable (disjoint positive-length intervals), null derivative-bad set has null M-image by absolute continuity, and the image of {M'=0} is null by monotone area formula. More explicitly, for any nonnegative measurable φ,
 \[
 \int_0^{R_*}\phi(t(r))dr
    =\int_0^T\phi(t)M'(t)dt
 \tag{8}
 \]
(up to null sets; it follows first for time intervals from monotone M then monotone class). This formula also gives the integration of 1/w over record radius; it equals elapsed time on {M'>0}≤T. No maximal path differentiability or regularity of inverse beyond monotone change of variables required.

At each such r let E_orig(r)=ε(t(r)). Since original R increases, (5) and parent bound give
 \[
 0<w(r)\le v(E_{\rm orig}(r),r).
 \]
Pick the smallest allowed gap \(\widehat E(r)\) with \(v(\widehat E(r),r)\ge w(r)\). This set is compact nonempty by original gap, and \(\widehat E(r)\le E_{\rm orig}(r)\). The choice is measurable: for any fixed b, condition \(\widehat E\le b\) is equivalent to \(\max_{E\in[E_-,b]}v(E,r)\ge w(r)\), continuous in r before comparison with measurable w. Define arbitrary values on negligible exceptional radius sets, e.g. E_+ since r<R_*<s_+. The chosen speed is positive and
 \[
 T'=\int_0^{R_*}\frac{dr}{v(\widehat E(r),r)}
 \le\int_0^{R_*}\frac{dr}{w(r)}
 =\int_{\{M'>0\}}dt\le T.
 \tag{9}
 \]
It is finite. Invert increasing time function \(\widehat t(r)=\int_0^r v^{-1} ds\) to obtain monotone \(\widehat R(t)\) attaining R_* at T'. The velocity v is bounded above by a constant (compact gap and radius), so \(\widehat t\) strictly increasing with derivative bounded below, inverse Lipschitz, and inverse derivative equals v a.e. (null-set change via absolutely continuous \widehat t). Fixed ground axis g_* with gap \widehat E(\widehat R(t)) realizes exactly that trajectory from I/2 under scalar Lindblad dynamics (linear population equation with bounded measurable prescribed gap). No real-time measurement/feedback needed.

Entropy production per radius along new diagonal path is \(\beta\widehat E(r)/2-\operatorname{atanh}r\), nonnegative since v>0 implies \(\widehat E>E_{\rm eq}(r)\). By (6) on original positive records and (8),
 \[
 \begin{aligned}
 \widehat\Sigma
 &=\int_0^{R_*}\big(\beta\widehat E(r)/2-\operatorname{atanh}r\big)dr\\
 &\le \int_{\{M'>0\}}\big(\beta\epsilon(t)/2-\operatorname{atanh}R(t)\big)R'(t)dt\\
 &\le\int_{\{M'>0\}}\sigma(t)dt\le\Sigma.
 \end{aligned}
 \tag{10}
 \]
The last inequality is exactly why discarded nonrecord excursions cannot invalidate the comparison despite the possibility of negative heat on some of those excursions. Compare entropy production, not bare heat. Endpoint S(0)−S(R_*)≤S(0)−S(R(T)) since R(T)≥R_* and S decreasing. Since βQ=Σ+S(0)−S(R(T)), Eq10 gives \(\widehat Q\le Q\). This holds for general continuous positive Γ and pure dephasing. If R_*≥s_-, equilibrium gap at target lies in allowed interval, so keep fixed axis and that gap for T−T' exactly, preserving radius and zero entropy production/heat. For exact endpoints on prescribed final Hamiltonian, switch field at final instant without state change. If R_*<s_-, this holding construction is not generally available, and we claim only time-at-most-T there. Conversely any diagonal radius path described in (1) is a valid protocol, so equality of global and scalar infima follows. This rigorously establishes Theorem A.

## 4. Ohmic global scalar minimizer
In source bosonic Ohmic model, \(\Gamma(E)=\alpha E\coth(\beta E/2)\), so \(g(E,R)=\alpha[E-R f(E)]\), \(f(E)=E\coth(\beta E/2)\). For R<1,
 \[
 0<f'(E)=\coth x-x\operatorname{csch}^2 x<1,
 \quad f''(E)=\beta\operatorname{csch}^2x\,(x\coth x-1)>0,\quad x=\beta E/2>0.
 \]
The two bounds on f' follow \sinh x\cosh x>x and \sinh x(\cosh x-\sinh x)=(1-e^{-2x})/2<x. Convexity f'' follows x coth x>1, from \tanh x<x. These extend at zero continuously where needed. Thus \(g_E=\alpha(1-R f')>0,\ g_{EE}=-\alpha R f''\le0\). On admissible positive-speed interval E>E_eq(R), clipped by allowed gaps, the function \(1/g\) is strictly convex, since \((1/g)''=2g_E^2/g^3-g_{EE}/g^2>0\), strictly decreasing. Therefore for each λ>0, E+λ/g is strictly convex, diverges approaching zero-speed boundary, and has unique minimizer. At allowed lower E_- with g>0, choose it if derivative \(1-\lambda g_E/g^2\ge0\); at upper E_+, choose it if derivative≤0; otherwise unique interior zero, Eq4. Numeric evaluation is a one-dimensional root at each R, not local optimality guess. Continuity of minimizer in (λ,R) for λ>0 follows uniqueness and compactness, since a minimizing sequence has positive speed bounded away from zero locally by comparison with E_+ (uniformly feasible for R≤R_*<s_+). 

For fixed R, minimum speed reciprocal is nonincreasing as λ increases: comparing objectives at two minimizers and adding inequalities gives \((\lambda_2-\lambda_1)(1/g_2-1/g_1)\le0\). Thus \(\mathcal T(\lambda)=\int_0^{R_*}1/g(\epsilon_\lambda(R),R)dR\) is continuous nonincreasing on λ>0 by compact positive-speed bound on compact λ intervals. As λ→∞, ελ→E_+ (indeed equals E_+ uniformly in R for λ exceeding the finite bound sup_{R≤R_*} g(E_+,R)^2/g_E(E_+,R)); \(\mathcal T=T_{\min}\). As λ↓0, ελ(R) tends to \(E_{\rm lo}(R)=\max(E_-,E_{\rm eq}(R))\), by objective comparison with a gap arbitrarily close above lower admissible endpoint. If R_*>s_-, v at E_lo=0 on positive-length radius interval, so time diverges by monotone convergence; if R_*=s_->0, g(E_min,R)=Γ(E_min)(s_--R) and its reciprocal integral diverges logarithmically approaching R_*. If E_-=0 then s_-=0<R_* by premise. Thus every T>T_min is attained by some finite λ>0. No uniqueness of λ needed if plateau of \mathcal T (the minimizer gap function remains unique pointwise).

Finally, for any other admissible measurable E(R) with time≤T, pointwise Lagrange-minimality and integration give
 \[
 \int_0^{R_*} E(R)dR+\lambda\int_0^{R_*}g(E(R),R)^{-1}dR
 \ge\int_0^{R_*}\epsilon_\lambda(R)dR+\lambda T .
 \]
Hence its heat ≥one-half optimal gap integral. This is a global certificate, not a necessary Euler–Lagrange equation alone. At T=T_min, each g(E,R)≤g(E_+,R), so the only feasible time-optimal radial gap E_+ a.e. and heat as stated. If at-most T and R_*<s_-, \(\mathcal T(0+)=\int_0^{R_*}g(E_-,R)^{-1}dR<∞\); for T at least that value choose constant E_-, and for T between Tmin and that value same λ argument. These address all at-most-horizon targets. Exact-time low targets R_*<s_- remain outside this companion; no assertion of globally optimizing every λ in original combined objective over arbitrary fidelities. Note T_min formula and all rates preserve units with \hbar=k_B=1 as source.

## 5. Priority and reason for result
Primary source direct arXiv2106.05743v3 Eq11 instantaneous bosonic jump operators, Eq12 combined cost, p4 βε lower/upper range and explicit reliability conjecture; no proof therein of exact global no-coherence Pareto. Liu–Huang–Zhang–He arXiv2412.04883 direct p2 explicitly fixes commuting orientation by previous coherence/dissipation findings, then gives heat functional and scalar EL algebraic relation; we credit that classical variational method in full. Mukherjee et al. arXiv1307.7964 §III Eq15 already gives angular radial-speed formula in fixed cooling channel. The added result here is a rigorous all-direction global domination proof via running radius records and entropy-production accounting, plus exact finite-gap constrained global scalar solution. It does not say their broad positive coherence-cost inequality alone implied the new domination, and avoids assuming discarded excursions have nonnegative heat. Conventional source searches did not identify this exact all-coherent reduction; priority provisional and independent review required. No physical experiment or commercial claim.
