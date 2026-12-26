# Companion: fixed-origin spreading for time heterogeneous KPP under convergent prefix mean or sublinear cumulative drawdown

26 December 2026. Two independent cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 1fd825bc7a0a129270611171939ee99b6d2c92ca8b44311b08f39cb8afb948f2. Grouped with the identical-four-mean counterexample, not a second claimed named solve. Priority provisional; no outside peer review or full formal verification claimed. This result covers the full source Hypothesis 2.1, not merely logistic reaction. Classical homogeneous KPP spreading and comparison are explicitly credited.

## 1. Primary problem and prior distinction

G. Nadin and L. Rossi, *Propagation phenomena for time heterogeneous KPP reaction-diffusion equations*, J. Math. Pures Appl. 98 (2012), 633–653, DOI 10.1016/j.matpur.2012.05.005, arXiv:1104.3686, https://arxiv.org/pdf/1104.3686. Direct primary p5 Hypothesis2.1 and p9 Proposition2.6, Open Problem1 and Example1 checked. Proposition2.6 proves lower invasion with speed \(2\sqrt{\underline \mu_+}\) in terms of the least uniform interval mean and an upper front bound in terms of the cumulative mean. Example1 explicitly gives growth coefficient with cumulative limit2 but least uniform interval mean1 and greatest3. Open Problem1 asks for ray limits in the intermediate interval. The exact displayed inequalities omit the factor2/square roots; our theorem gives the behavior in terms of actual speed, hence applies whenever the literal ray is strictly below or above the correct threshold. We do NOT claim a conclusion at the threshold itself, or substitute a corrected printed formulation. The earlier exact two-coefficient companion provides nonconvergent vs invading examples at the same four mean summaries when the prefix mean does not converge.

The significant distinction here is **fixed initial time** (time zero) and only convergence of the ordinary cumulative average, with no uniformity over shifts, no stationary ergodicity, and merely the original measurable time dependence. Uniform-in-starting-time spreading theorems do not imply this stronger fixed-origin speed in media with different least and greatest means. In fact the source Example1 is recovered with exact speed \(2\sqrt2\), although its least and greatest uniform means are different.

Important related prior checked directly: R. B. Salako and W. Shen, *Long time behavior of random and nonautonomous Fisher–KPP equations. Part I. Stability of equilibria and spreading speeds*, arXiv:1806.01354, https://arxiv.org/pdf/1806.01354. Theorem1.2 compact-initial spreading interval is defined uniformly in shifts \(s\in\mathbb R\) (source p4), Theorem1.5 deterministic nonautonomous spread bounds likewise uniform over shifts using least/greatest means (p6). Theorem1.4 obtains the ordinary-average propagation speed for front-like half-line occupied initial data in the stationary ergodic setting, instead of arbitrary compact support in arbitrary deterministic bounded measurable time environment. Their paper's results are not claimed new and this distinction is essential. Freidlin–Gärtner random stationary spreading theory and the classical homogeneous theory of Aronson–Weinberger are also prior. Salako–Shen's shift-uniform lower endpoint remains compatible with the higher fixed-origin speed proved here.

Additional direct literature screen: time-heterogeneous prey-predator spread with diffusion, J. Differential Equations (2023), PII S1468121823000937, explicitly defines the uniform mean and invokes an earlier scalar nonautonomous KPP theorem for that assumption. Jin–Zhou arXiv:2606.15226v2 §2 Definition2.1 assumes uniform mean even for their much more general nonlocal asymmetric kernel model. Neither provides this deterministic merely-prefix-convergent local PDE scope; we do not claim their nonlocal or system results. Search queries for exact source/problem, convergent prefix mean/Cesàro mean, and drawdown did not locate an identical general theorem. Existing general homogenization or stationary-ergodic special cases may overlap when their hypotheses apply; no first priority claim. Exact prior repo search 1104.3686 was empty prior to the parent counterexample; this is intentionally a companion to that same program, and current manuscript should not be counted separately. No repo edits or external announcements.

## 2. Full statements

Let \(d\ge1\). Consider
\[
\partial_t u-\Delta u=f(t,u),\qquad x\in\mathbb R^d,\quad t>0,
\]
with nontrivial continuous compactly supported \(0\le u_0\le1\). Use the original source Hypothesis2.1: \(f(t,0)=f(t,1)=0\) for a.e. t; essentially uniform strict positivity for every fixed u∈(0,1); measurable/bounded in t and uniformly Lipschitz on [0,1] and C¹ near zero; \(\mu(t)=f_u(t,0)\) satisfying
\[
f(t,u)\le\mu(t)u\quad(0\le u\le1),\qquad
f(t,u)\ge\mu(t)u-Cu^{1+\rho}\quad(0\le u\le\delta)
\tag{1}
\]
for C>0, \(\rho,\delta\in(0,1]\), a.e. t. By uniform Lipschitz, μ is bounded, and by the upper bound and strict positivity at a fixed interior u, \(\mu_0:=\operatorname{ess\,inf}_{t\ge0}\mu(t)>0\). All standing comparisons are legitimate in the original source regularity class.

Define the cumulative growth integral
\[
M(t)=\int_0^t\mu(s)ds,
\quad 
D_a(t)=\sup_{0\le r\le t}\{M(r)-ar\}-(M(t)-at)
=\sup_{0\le r\le t}\left[a(t-r)-\int_r^t\mu(s)ds\right]\ge0 .
\tag{2}
\]
Here a>0 is any reference linear growth rate. The quantity \(D_a(t)\) is the maximum cumulative shortfall relative to growth a across intervals ENDING at t; its normalization is macroscopic, not a worst mean over arbitrary shifts.

**Theorem A, general sublinear-drawdown sufficient criterion.** If \(D_a(t)=o(t)\) as \(t\to\infty\), then for every \(0\le c<2\sqrt a\),
\[
\lim_{t\to\infty}\inf_{|x|\le ct}u(t,x)=1.
\tag{3}
\]
This lower theorem in fact applies to any nonzero continuous bounded datum \(0\le u_0\le1\), by choosing a smaller compact bump.

**Theorem B, exact fixed-origin speed under ordinary prefix convergence.** If only
\[
M(t)/t\longrightarrow a\in(0,\infty)
\tag{4}
\]
with no shift-uniform assumption, then the actual spreading speed from compact data is \(2\sqrt a\):
\[
\begin{cases}
\inf_{|x|\le ct}u(t,x)\to1,&0\le c<2\sqrt a,\\
\sup_{|x|\ge ct}u(t,x)\to0,&c>2\sqrt a.
\end{cases}
\tag{5}
\]
In particular all rays not exactly at this speed have the asserted limit, also for any direction and in all dimensions. This is compatible with least/greatest uniform means unequal to a. We make no statement for the critical ray \(c=2\sqrt a\); no general conclusion about Bramson corrections or delays; and no universal characterization when the drawdown criterion fails.

More generally if \(a_+=\limsup M(t)/t<\infty\), then the upper bound holds for \(c>2\sqrt{a_+}\) irrespective of drawdown (the source upper bound). If the lower drawdown criterion holds for \(a_*\), one obtains the explicit two bounds \([2\sqrt{a_*},2\sqrt{a_+}]\), with equality in particular in (4). The earlier positive comparison model has liminf5, limsup9 and \(D_5(t)=o(t)\), while the negative model has macroscopic drawdown at a=5, as computed in §6 below. Thus the new criterion explains their difference. It is **sufficient** only, not claimed necessary.

## 3. Drawdown-absorbing lower subsolution under all of Hypothesis2.1

Let \(G(t)=M(t)-at\) and \(S(t)=\sup_{0\le r\le t}G(r)\). Because μ is bounded, G is Lipschitz on each bounded interval (indeed globally); the running supremum is Lipschitz with the same constant and nondecreasing. To see Lipschitzness, for t'>t any new supremizer has r∈[t,t'], where \(G(r)\le G(t)+L(t'-t)\le S(t)+L(t'-t)\); old supremizers give S(t). Hence \(S'(t)\ge0\) a.e. The drawdown D=S−G is nonnegative Lipschitz, \(D(0)=0\), and
\[
a-D'(t)=\mu(t)-S'(t)\le\mu(t)
\quad\text{a.e. }t.
\tag{6}
\]
This relation holds also on intervals where μ crosses a and on times tied for the running supremum. No smoothness or renewal structure is needed.

Choose a constant K≥C so large that the positive equilibrium
\[
A=(a/K)^{1/\rho}\le\min(\delta,1).
\]
Pick a compact continuous nonzero \(w_0\) with \(0\le w_0\le u_0\) and \(w_0\le A\). Such a bump exists because u0 is continuous and nonzero. Let w be the autonomous solution
\[
w_t-\Delta w=aw-Kw^{1+\rho},\qquad w(0,x)=w_0(x).
\]
Comparison gives \(0\le w\le A\). Rescale \(w/A\) to obtain the homogeneous Fisher–KPP reaction \(az(1-z^\rho)\) with carrying capacity one and derivative a at zero. Classical homogeneous KPP spreading (Aronson–Weinberger, also the constant-μ case of source Proposition2.6) gives
\[
\inf_{|x|\le c't} w(t,x)\longrightarrow A
\quad\text{for every }c'<2\sqrt a,\ c'\ge0.
\tag{7}
\]
No time-heterogeneous theorem is invoked in (7).

Set
\[
v(t,x)=e^{-D(t)}w(t,x).
\]
Then \(0\le v\le A\le\delta\) and the chain rule is valid a.e. since D is Lipschitz. Direct calculation gives
\[
\begin{aligned}
v_t-\Delta v
 &= (a-D')v-K e^{\rho D}v^{1+\rho}\\
 &\le \mu(t)v-Cv^{1+\rho}\\
 &\le f(t,v).
\end{aligned}
\tag{8}
\]
Indeed (6) proves the first linear comparison, and K≥C, D≥0 prove the quadratic-power comparison. The last inequality is exactly the original near-zero lower bound. The derivative relation is valid in the strong/weak source sense; v bounded and regular as an autonomous parabolic solution times a Lipschitz scalar. With \(v(0)=w_0\le u_0\), uniform Lipschitz reaction comparison therefore yields
\[
u(t,x)\ge e^{-D_a(t)}w(t,x).
\tag{9}
\]
This is an exact deterministic lower comparison. If the drawdown is sublinear its amplitude may still decay to zero; the next step is necessary to upgrade it to limit1. We do not assume D bounded, nor replace the lower estimate by a constant without justification.

## 4. Amplifying the subexponential seed uniformly up to the interior speed

Fix any \(0\le c<2\sqrt a\). Choose \(\vartheta\in(0,1)\) so that \(c/(1-\vartheta)<2\sqrt a\), and put \(t_0=(1-\vartheta)t\). Fix any \(\eta\in(0,1)\); write \(U=1-\eta>0\).

There exists a number \(b_\eta>0\) such that, a.e. t and all \(u\in[0,U]\),
\[
f(t,u)\ge b_\eta\,u(1-u/U).
\tag{10}
\]
Indeed, the near-zero inequality in (1) and \(\mu_0>0\) yield \(f(t,u)\ge\frac12\mu_0 u\) for 0≤u≤δ_1 with δ_1 small positive. If U>δ_1, uniform Lipschitz in u and the positive essential infimum at each fixed u∈(0,1) imply a positive common lower bound for f over the compact interval [δ_1,U]: take finite neighborhoods where the Lipschitz variation is less than half the positive essential lower bound at their centers, and discard the finite union of exceptional null sets. As \(u\le1\), this also gives a positive common lower bound on f/u there. Pick b_\eta at most the resulting two lower bounds. If U≤δ_1 only the near-zero estimate is used. Since \(0\le1-u/U\le1\), (10) follows. In particular no linear lower behavior near the equilibrium 1 is assumed; η is fixed before the limit and then sent to zero.

Choose R sufficiently large that the first Dirichlet eigenvalue \(\lambda_R\) of −Δ on the ball B(0,R) is strictly less than b_\eta. Normalize its positive first eigenfunction φ_R to maximum1 at origin; by radial symmetry of the first eigenfunction and the elementary radial ODE it is radially decreasing, so \(\phi_R(0)=1\), \(0\le\phi_R\le1\), φ=0 on the boundary. Scaling balls gives \(\lambda_R=R^{-2}\lambda_1\).

For every target x with |x|≤ct and y∈B(x,R),
\[
|y|/t_0\le c/(1-\vartheta)+R/t_0.
\]
Choose c' fixed strictly between \(c/(1-\vartheta)\) and \(2\sqrt a\). For large t all such y lie within |y|≤c't0. By (7)–(9),
\[
u(t_0,y)\ge (A/2)e^{-D(t_0)}
\]
uniformly over every such target ball. Set \(a_0=\min(A/2,U/2)>0\), and
\(\alpha(0)=a_0e^{-D(t_0)}>0\). On the next \(\vartheta t\) units of time consider the scalar autonomous logistic ODE
\[
\alpha'=(b_\eta-\lambda_R)\alpha-(b_\eta/U)\alpha^2 .
\tag{11}
\]
The solution is positive and ≤U since its carrying capacity \(Q_R=U(1-\lambda_R/b_\eta)\) is in (0,U) and \(\alpha(0)\le U/2\). Define in B(x,R) the subsolution \(Z(s,y)=\alpha(s)\phi_R(y-x)\). Its initial condition is below the just-proved uniform seed. Its lateral boundary is zero, hence below u. Directly,
\[
\begin{aligned}
Z_s-\Delta Z
 &= b_\eta\alpha\phi_R-(b_\eta/U)\alpha^2\phi_R\\
 &\le b_\eta Z(1-Z/U)\\
 &\le f(t_0+s,Z).
\end{aligned}
\tag{12}
\]
The first inequality is exactly \(0\le\phi_R\le1\), and (10) applies because 0≤Z≤U. Comparison on the ball gives \(u(t,x)\ge\alpha(\vartheta t)\) for all |x|≤ct, with identical α depending on t but not on x.

Let \(B_R=b_\eta-\lambda_R>0\). The explicit solution to (11) is
\[
\alpha(s)=\frac{Q_R}{1+(Q_R/\alpha(0)-1)e^{-B_Rs}}.
\]
Since \(D(t)=o(t)\), one has \(\log(1/\alpha(0))=D(t_0)+\log(1/a_0)=o(t)\), and consequently the denominator correction at \(s=\vartheta t\) tends to zero. This also holds if α(0)>Q_R, when the correction is bounded in magnitude by the ordinary exponential. Thus
\[
\liminf_{t\to\infty}\inf_{|x|\le ct}u(t,x)\ge
U(1-\lambda_R/b_\eta).
\]
First let R→∞ with η, c, θ fixed; the bound tends to U. Then let η↓0. The upper bound u≤1 is automatic by comparison with the constant solution one. This proves (3).

The proof is deterministic within the exact source Hypothesis2.1 and is independent of any time ergodicity, stationarity or uniform lower time-window average (beyond the source's strictly positive pointwise essential lower growth). The order of limits here is t→∞ for every fixed η,R, then R→∞, then η→0; no uniform eigenvalue/margin estimates across η are tacitly required.

## 5. Convergent-prefix consequence and upper bound

If (4) holds, \(G(t)=M(t)-at=o(t)\). Then
\[
\sup_{0\le s\le t}|G(s)|=o(t):
\]
given ε>0 pick T with |G(s)|≤ε s for s≥T, use the finite maximum on [0,T], then divide by t. Hence \(S(t)-G(t)\le2\sup_{0\le s\le t}|G(s)|=o(t)\). Theorem A proves the lower bound of (5).

The corresponding upper bound is already in the source Proposition2.6, Eq.(2.17), and can also be verified immediately from the linear heat comparison. Suppose \(u_0\) is supported in B(0,R_0). For every κ>0 and any unit e,
\[
u(t,x)\le\exp\{\kappa R_0-\kappa x\cdot e+\kappa^2t+M(t)\}.
\tag{13}
\]
The initial exponential dominates u0 since u0≤1 and support condition, and solves the linear equation v_t−Δv=μ(t)v. The comparison is rigorous via the heat convolution for the linear upper bound, which avoids any condition at spatial infinity for the exponential itself. Set \(e=x/|x|\) for x≠0. For c>2√a choose κ=√a, then
\[
\sup_{|x|\ge ct}u(t,x)
\le \exp\{\kappa R_0+(-\kappa c+\kappa^2+a)t+o(t)\}\longrightarrow0 .
\]
More generally replace a by \(\limsup M(t)/t\) (positive and finite under source assumptions), with its limiting upper bound in the same exponent. This completes (5).

No assertion of upper speed for all noncompact initial data is made, since slow-decaying spatial tails can yield different speeds. Nor does ordinary mean convergence imply any uniform-in-time-start speed. The latter stronger property is expressly not needed here and is contradicted by arbitrarily long windows of a smaller growth rate.

## 6. Comparison with the earlier block witnesses and explicit source Example1

The preceding audited bad/good comparison uses \(\mu\in[1,9]\) with four summaries \((\underline\mu_+,\overline\mu_+,\liminf M(t)/t,\limsup M(t)/t)=(1,9,5,9)\).

For the bad sequence, at the end of a long low=1 block of length H_k, the suffix consisting solely of that block gives \(D_5(t)\ge4H_k\). Since t=A_k+2H_k and A_k/H_k→0, \(D_5(t)/t\ge2-o(1)\). Thus the sufficient criterion fails, consistent with the actual ray oscillation at speeds 4<γ<2√5 established independently. No converse is inferred.

For the good sequence, every suffix deficit satisfies
\[
\int_r^t(5-\mu(s))ds\le\int_0^t(5-\mu(s))_+ds=o(t)
\]
because the total low-time duration is sublinear, so \(D_5(t)=o(t)\). Theorem A recovers its whole interior invasion below 2√5. This confirms the new criterion is strictly beyond the sufficient least-uniform-mean lower speed2, even in the absence of a convergent ordinary mean.

In the original source Example1 (p9), growth is successively 3 and1 on equal stretches of length n and baseline2 otherwise, with cumulative mean2 but least uniform mean1 and greatest3. The normalizing source t_n grows quadratically, so fluctuations in the prefix integral about \(2t\) are O(n)=o(t), as also stated in the source. Theorem B proves exact speed \(2\sqrt2\) for compactly supported initial conditions in its actual coefficient (any source-admissible KPP reaction with that μ). The source upper/lower bounds alone gave interval [2,2√2]. The present proof narrows it to a point for a fixed-origin initial condition, while allowing arbitrarily long low windows that preclude any higher shift-uniform lower guarantee.

## 7. Optional exact time-change corollary (not separate count)

For scalar measurable time-dependent diffusivity \(q(t)\in[q_-,q_+]\), \(0<q_-\le q_+<\infty\), replace the source diffusion by \(u_t-q(t)\Delta u=f(t,u)\). Write \(\tau(t)=\int_0^t q(s)ds\), invert this strictly increasing bi-Lipschitz map, and \(U(\tau,x)=u(t(\tau),x)\). Its reaction becomes \(f(t(\tau),U)/q(t(\tau))\), satisfying all Hypothesis2.1 inequalities with modified constants, and its cumulative linear growth equals \(M(t(\tau))\). If the ordinary physical-time means \(\tau(t)/t\to q_*>0\) and \(M(t)/t\to a_*>0\), then the ordinary growth mean in diffusion time is \(a_*/q_*\). Applying (5) in τ units and rescaling physical time yields exact speed \(2\sqrt{q_*a_*}\). This only asserts uniformly positive scalar diffusivity, not spatially varying or anisotropic diffusion, and follows directly from the main theorem; the uniform-mean version is already classical and credited.

Cold audit targets: source Hypothesis2.1 exact general nonlinearities and literal vs intended speed; positivity and boundedness of μ0; AC running supremum and sign of derivative in (6); homogeneous reference equilibrium within δ; inequality (8) for nonlinear power; existence of uniform lower logistic envelope on compact sub-equilibrium interval; translated ball ODE subsolution sign and η,R order of limits; prefix convergence → sublinear sup; fixed-time-origin distinction and exact Salako–Shen prior scope. No claim of necessity of drawdown criterion or critical ray, no claim of outside peer review, and no extra named solve count.
