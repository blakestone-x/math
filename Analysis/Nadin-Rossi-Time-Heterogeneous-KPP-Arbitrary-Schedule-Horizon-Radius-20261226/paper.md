# Arbitrary temporal KPP schedules: exact horizon radius and uniform cube-root bound

**Mathematical manuscript, 26 December 2026. Two independent cold mathematical and primary-source audits passed.** Frozen exact audit source SHA256: 6ba888b53487fcdea6cfde43a96af8ca8e3d151cfab558ad36b32824e8cbb703. Priority provisional; not externally peer-reviewed or fully formally verified. This is a stronger companion to the Nadin–Rossi Open Problem 1 two-coefficient counterexample and convergent-prefix-mean/drawdown theorem, not a separate named problem count. We supply a deterministic finite-horizon variational radius for the full source class, with a quantitative uniform inner error and constant outer error. The leading variational mechanism is explicitly credited to earlier time-inhomogeneous branching-process work; we claim no priority over that mechanism or established front laws.

## 1. Source, assumptions, prior and scope

Primary source: G. Nadin and L. Rossi, *Propagation phenomena for time heterogeneous KPP reaction-diffusion equations*, arXiv:1104.3686, https://arxiv.org/pdf/1104.3686, Hypothesis 2.1 and Proposition 2.6, with Open Problem 1 on PDF page 9. The latter concerns the limit along intermediate rays for compactly supported nonzero data. Its literal inequality is written in terms of the least and prefix means of the reaction derivative without square roots; the surrounding proposition uses speeds twice the square roots. Our result applies to every nonnegative ray speed, and does not require correcting that ambiguity.

Consider

\[
u_t=\Delta u+f(t,u)\quad\text{in }\mathbb R^d,\quad t\ge0,\qquad
u(0,x)=u_0(x).
\]

Here \(d\ge1\) is fixed, \(0\le u_0\le1\) is continuous, nonzero and compactly supported, with support in \(B(0,R_0)\). The temporal coefficient may be arbitrarily measurable. The full source KPP hypothesis gives, uniformly in time up to null sets:
* \(f(t,0)=f(t,1)=0\); \(f\) is uniformly Lipschitz on \([0,1]\); \(\operatorname{essinf}_t f(t,z)>0\) for every fixed \(0<z<1\).
* \(\mu(t)=\partial_u f(t,0)\) is measurable, and \(f(t,z)\le\mu(t)z\) for \(0\le z\le1\).
* There exist \(C,\rho,\delta>0\) such that \(f(t,z)\ge\mu(t)z-Cz^{1+\rho}\) for \(0\le z\le\delta\).

In particular \(m\le\mu(t)\le M\) a.e. for positive finite constants: the lower bound follows from positivity at \(z=1/2\) and the KPP upper bound; the upper bound follows from uniform Lipschitz continuity. All positivity and inequalities in \(z\) can be taken simultaneously a.e. by a countable dense set and uniform continuity. Standard bounded mild-solution comparison gives a unique solution in \([0,1]\), and \(u(t,\cdot)\ge P_tu_0\) for the heat semigroup.

**Prior and distinction.** The leading constrained path optimization is not new in branching-process theory. Mallein, *Maximal displacement of a branching random walk in time-inhomogeneous environment*, arXiv:1307.4496, https://arxiv.org/pdf/1307.4496, §1.2, Eq. (1.5)–(1.6) and Proposition 1.1 give an integrated prefix-budget optimization and complementary-slackness characterization for a macroscopic smooth family of branching random walks. Fang–Zeitouni, *Slowdown for time inhomogeneous branching Brownian motion*, arXiv:1205.1769, https://arxiv.org/abs/1205.1769, treats macroscopically varying decreasing variances and already identifies the cube-root displacement correction. Alban–Bovier–Gros–Hartung, *From 1 to infinity: The log-correction for the maximum of variable-speed branching Brownian motion*, EJP 30 (2025), DOI 10.1214/25-EJP1287, arXiv:2405.03580v2, https://arxiv.org/pdf/2405.03580, Introduction Eq. (1.4), explicitly records the leading integral of the square root of the derivative of the concave majorant of the variance profile. For the logistic special case, the backward-time McKean representation uses branching rate \(\mu(T-s)\) at backward time \(s\), and the change to unit branching clock \(b=H_T(s)\) changes the variance cumulative to \(V(b)=2H_T^{-1}(b)\). Its least concave majorant equals \(2\ell_T^{-1}(b)\), where \(\ell_T\) is defined below: inversion reverses the order and transforms a positive increasing convex function into a concave one. The endpoint values agree, and the converse follows by inverting the increasing concave envelope, whose slopes are positive. The branching-process leading integral \(\int_0^{H_T(T)}\sqrt{2\widehat V'(b)}\,db\) thus becomes exactly \(2\int_0^T\sqrt{\ell_T'(s)}\,ds\). This is explicit prior credit for the variational geometry. Classical Freidlin and Evans–Souganidis large-deviation/Hamilton–Jacobi methods for KPP fronts also precede this article; we make no claim to originate variational front characterization.

Salako–Shen, *Long time behavior of random and nonautonomous Fisher-KPP equations. Part I*, arXiv:1806.01354v2, https://arxiv.org/abs/1806.01354, establishes shift-uniform spreading interval bounds and sharper average-speed laws for frontlike data under its assumptions. These do not themselves identify the moving horizon radius for every measurable rate and compactly supported datum of the full Nadin–Rossi class. Direct primary formula comparison (including the above exact BBM formula) found no matching result for the present uniform non-asymptotic-in-profile deterministic PDE statement. This is a provisional prior screen, not a claim that no earlier result can exist.

The distinctive mathematical content here is the direct deterministic PDE proof, valid simultaneously for all horizons and arbitrarily varying measurable schedules, all fixed spatial dimensions, and the general source KPP nonlinearity, with no fixed-profile macroscopic convergence, no differentiability of \(\mu\), and no logistic branching representation. We identify the macroscopic radius and give a universal cube-root upper bound on the inner delay. We do not give an exact subleading constant or resolve every ray lying exactly on the limiting threshold.

## 2. Horizon variational radius

For \(T>0\), let

\[
H_T(s)=\int_{T-s}^T\mu(t)\,dt,\quad 0\le s\le T,
\]

and let \(\ell_T\) be its greatest convex minorant (GCM) on this interval. Define

\[
k_T(t)=\sqrt{\ell_T'(T-t)}\quad(0<t<T),\qquad
R(T)=2\int_0^T k_T(t)\,dt,\qquad R(0)=0.
\]

Derivatives can be chosen with monotone representatives, changing no integral. The exact horizon identities are

\[
\begin{aligned}
R(T)&=\inf_{\substack{k>0\\k\text{ nonincreasing}}}
  \int_0^T\left(k(t)+\frac{\mu(t)}{k(t)}\right)dt\\
&=\sup\left\{\int_0^T v(t)\,dt:\ v\ge0\text{ measurable},\
 \int_r^T v(t)^2/4\,dt\le\int_r^T\mu(t)dt
 \quad\forall r\in[0,T]\right\}.
\end{aligned}
\tag{1}
\]

The first extremum is attained by \(k_T\), the second by \(v=2k_T\). All suffix constraints in (1) are essential in general; the total budget alone may give an erroneous radius.

Here are full details of the GCM facts used. For a continuous \(H\) on a compact interval, minimize convex combinations of values \(H(s_i)\) over finite point sets with barycenter \(s\). For any fixed finite set the minimum is attained with at most two nonzero weights, by linear programming with two independent equality constraints (or eliminate a coefficient along an affine dependence, in the direction not increasing the objective). Thus the infimum is the minimum over chords with endpoints \(a\le s\le b\), including the point \(s\); compactness and continuity give attainment. Combining finite convex combinations proves convexity as a function of \(s\), and Jensen's inequality shows it dominates every convex minorant. At either endpoint the only combination is that endpoint, so \(\ell=H\) there. If \(\ell(s)<H(s)\), an attaining chord has \(a<s<b\). Convexity implies equality at its endpoints and affineness on \([a,b]\): subtract the chord's affine function, and use the nonpositive convex function with an interior zero. Hence \(\ell\) is affine on every component of \(\{H>\ell\}\), with contact endpoints.

Since the slopes of all secants of \(H_T\) lie in \([m,M]\), the convex minorant also has all slopes in \([m,M]\). For example, \(H_T(0)+ms\) and \(H_T(T)-M(T-s)\) are affine minorants; their endpoint values match the corresponding endpoints of \(\ell_T\), and convexity bounds every interior slope below by \(m\) and above by \(M\). Thus both functions are Lipschitz. Their derivatives agree a.e. on the contact set because a Lipschitz function vanishing on a measurable set has derivative zero a.e. there (at each differentiability point that is a density point, take difference quotients along the zero set). On the open gaps \(\ell_T'\) is constant.

For the infimum in (1), one may clip any positive nonincreasing \(k\) pointwise to \([\sqrt m,\sqrt M]\), preserving monotonicity and not increasing the integrand, because \(z+\mu/z\) decreases below \(\sqrt\mu\) and increases above it. Reverse time, writing \(h(s)=k(T-s)\), nondecreasing and bounded away from zero. Stieltjes integration by parts gives

\[
\int_0^T \frac{H_T'(s)-\ell_T'(s)}{h(s)}\,ds
=-\int_{(0,T)}(H_T-\ell_T)(s)\,d(1/h)(s)\ge0.
\]

There are no endpoint terms because \(H_T-\ell_T\) vanishes at the endpoints. The arithmetic-geometric mean inequality now gives

\[
\int_0^T(h+H_T'/h)\,ds\ge
\int_0^T(h+\ell_T'/h)\,ds\ge2\int_0^T\sqrt{\ell_T'}\,ds.
\]

Take \(h=\sqrt{\ell_T'}\). The second inequality is equality. The first is equality too: on the contact set the derivatives agree, and on each open gap \(h\) is constant and the integral of \(H_T'-\ell_T'\) is zero. The countably many gap integrals may be summed because all quantities are bounded. This proves the first identity.

For the supremum, \(2k_T\) is feasible since every suffix cost is \(\ell_T(T-r)\le H_T(T-r)\). Conversely, for any feasible \(v\), use \(v\le k+v^2/(4k)\). With \(F(r)=\int_r^T(\mu-v^2/4)\ge0\) and \(w=1/k\) nondecreasing bounded,

\[
\int_0^T w(\mu-v^2/4)=w(0)F(0)+\int_{(0,T)}F\,dw\ge0,
\]

with endpoint values chosen by one-sided limits. Therefore \(\int v\le\int(k+\mu/k)\); choose \(k_T\) to obtain the second identity.

Useful exact consequences, for \(T>S\ge0\), are

\[
2\sqrt m\,T\le R(T)\le2\sqrt M\,T,\qquad
2\sqrt m(T-S)\le R(T)-R(S)
\le C_0(T-S),\quad C_0=\sqrt m+M/\sqrt m.
\tag{2}
\]

The simple pointwise feasible speed \(2\sqrt m\) and constant dual value \(k=\sqrt M\) give the first bounds. The lower increment follows by concatenating the optimal feasible control on \([0,S]\) with \(v=2\sqrt m\) on \((S,T)\): every old suffix remains feasible and every appended suffix is feasible. For the upper increment append \(k=\sqrt m\) to the optimal nonincreasing dual control on \([0,S]\). In particular \(R\) is increasing and globally Lipschitz. Further useful inequalities are

\[
2\int_0^T\sqrt{\mu(t)}\,dt\le R(T)
\le2\sqrt{T\int_0^T\mu(t)\,dt}.
\tag{3}
\]

Indeed \(v=2\sqrt\mu\) is feasible, while the right bound is attained in the constant-\(k\) dual restriction.

## 3. Uniform sharp macroscopic position theorem

For every \(\eta\in(0,1)\), there are finite constants \(K_\eta,T_\eta\) depending on the source constants, initial datum, dimension and level, but not on the temporal schedule otherwise, such that

\[
\inf_{|x|\le R(T)-K_\eta T^{1/3}}u(T,x)\ge1-\eta
       \quad(T\ge T_\eta),
\tag{4}
\]

and, for every \(T>0,\ x\in\mathbb R^d\),

\[
u(T,x)\le
\min\left(1,\exp\{-\sqrt m(|x|-R_0-R(T))\}\right).
\tag{5}
\]

In particular the exterior level-\(\eta\) bound holds for
\(|x|\ge R(T)+R_0+m^{-1/2}\log(1/\eta)\). The dependence on the source constants includes the uniform positivity profile of \(f\) on compact subintervals of \((0,1)\); no uniformity over nonlinearities losing that positivity is asserted.

### 3.1 Upper bound

Fix \(T\), a unit direction \(e\), and a positive nonincreasing finite-step function \(k\) on \([0,T]\) taking values at least \(\sqrt m\). Define the continuous piecewise absolutely continuous offset

\[
b(t)=R_0+\int_0^t(k(s)+\mu(s)/k(s))\,ds.
\]

On a phase with constant \(k=k_*\), the function \(w(t,x)=\exp\{-k_*(x\cdot e-b(t))\}\) solves \(w_t=\Delta w+\mu(t)w\) a.e. in time. If the initial solution at the beginning of that phase is bounded by \(\min(1,w)\), comparison with the linear equation yields the same bound throughout, using also \(u\le1\). The comparison with an unbounded exponential on one halfspace is justified directly by the Gaussian heat kernel: \(P_s w\) is finite everywhere and equals the explicit exponential solution times the reaction integrating factor. For the bounded mild solution, \(f(t,u)\le\mu(t)u\) and the linear-semigroup variation-of-constants formula give the claimed inequality without requiring a bounded exponential supersolution.

Initially the bound holds by the support assumption. At a jump to a smaller \(k\), the clipped exponential increases pointwise for the same \(b\): it equals one to the left of the offset and increases to the right. Hence the bound propagates phase by phase. At time \(T\), on the side \(x\cdot e\ge b(T)\), it yields \(u(T,x)\le e^{-\sqrt m(x\cdot e-b(T))}\).

Approximate \(k_T\) by upward finite-value mesh quantization, with mesh tending to zero. The approximations remain nonincreasing finite-step representatives and converge uniformly outside irrelevant endpoint values; their dual costs converge to \(R(T)\) by bounded convergence. Thus the clipped bound with offset \(R_0+R(T)\) follows in every direction. Choose \(e=x/|x|\) if \(x\ne0\); at \(x=0\) the bound is simply \(u\le1\). This proves (5).

### 3.2 Lower bound: reserve time, uniform slack and tube construction

Fix \(\eta\in(0,1)\) and write \(\varepsilon=T^{-2/3}\). All steps below are for sufficiently large \(T\) (uniform with the specified common constants). Put \(L=K_0T^{1/3}\), where \(K_0>0\) is chosen so that the first Dirichlet eigenvalue in the ball of radius \(L\) satisfies

\[
\lambda_L=\lambda_1(B(0,1))/L^2\le (m/4)\varepsilon.
\tag{6}
\]

Let \(\phi_L\) be the positive first Dirichlet eigenfunction on that ball, with \(\max\phi_L=\phi_L(0)=1\) by radial symmetry and monotonicity. Fix a constant \(A>0\) to be selected in the amplification step, and use the earlier horizon \(S=T-A T^{1/3}\). Eventually \(0<L<S<T\). Define \(k_S\) by the horizon formula. Its downward mesh quantization \(\widehat k\), with mesh \(\varepsilon\), is nonincreasing, takes finitely many values, and satisfies \(\sqrt m/2\le\widehat k\le k_S\le\sqrt M\) and \(0\le k_S-\widehat k\le\varepsilon\) a.e.

The available displacement at reduced speed is

\[
2(1-\varepsilon)\int_0^S\widehat k
\ge R(S)-C_1T^{1/3}\ge R(T)-(C_0 A+C_1)T^{1/3},
\tag{7}
\]

where e.g. \(C_1=2+2\sqrt M\). The second inequality is (2). Choose \(K_\eta>C_0 A+C_1\). For an arbitrary target \(x\) within the ball in (4), choose a unit direction \(e=x/|x|\) (any direction for zero), and choose \(q\in[0,1-\varepsilon]\) so that

\[
v(t)=2q\widehat k(t), \qquad X(t)=e\int_0^t v(s)\,ds,\qquad X(S)=x.
\]

This is possible by (7), including \(q=0\) at the origin. The speed is nonnegative, nonincreasing, finite-step, and bounded by \(v_{\max}=2\sqrt M\). Crucially all suffix integrals have a uniform slack:

\[
\begin{aligned}
\int_r^S(\mu-v^2/4)
&\ge \int_r^S (\mu-q^2 k_S^2)\\
&\ge (1-q^2)\int_r^S k_S^2
\ge m\varepsilon(S-r)\qquad(0\le r\le S),
\end{aligned}
\tag{8}
\]

by feasibility of \(2k_S\), and \(1-q^2\ge\varepsilon\) for \(0<\varepsilon\le1\).

Start the tube comparison at \(t_*=L\). Put

\[
\delta_T=(m/4)\varepsilon,\quad
g(t)=\mu(t)-v(t)^2/4-\lambda_L-\delta_T,\quad
G(t)=\int_{t_*}^t g(s)\,ds,
\]
\[
D(t)=\max_{t_*\le r\le t}G(r)-G(t).
\]

The function \(D\) is nonnegative and Lipschitz, and \(-D'(t)\le g(t)\) a.e. since the running maximum of a Lipschitz function is Lipschitz and nondecreasing. By (6) and (8), every suffix \(\int_r^S g\ge(m/2)\varepsilon(S-r)\), so \(D(S)=0\). No analogous constraint is necessary on prefixes, and \(D(t)\) may be arbitrarily large earlier; the construction retains the needed small seed without assuming a uniform bound on intermediate \(D\).

Let \(a_0=e^{-C' L}\) with a fixed sufficiently large \(C'>0\) chosen below. On the moving ball \(B(X(t),L)\) use

\[
Z(t,y)=a_0\exp\{-D(t)-(L/2)\operatorname{Var}_{[t_*,t]}v\}
       \exp\{-v(t)(y-X(t))\cdot e/2\}\phi_L(y-X(t)).
\tag{9}
\]

Here \(\operatorname{Var}_{[t_*,t]}v\) denotes total variation of the scalar step speed since \(t_*\), not a variance; it is at most \(v_{\max}\). Choose right-continuous step representatives in the interior, with the last value extended to \(S\) by its left limit. At a speed jump of size \(|\Delta v|\), the first exponential amplitude multiplies by \(e^{-L|\Delta v|/2}\). The second exponential can increase by at most \(e^{L|\Delta v|/2}\) on the same ball. Hence the post-jump \(Z\) is no greater than the pre-jump \(Z\) pointwise, making concatenation of comparison legitimate.

For the initial seed, choose a positive-mass compact subset where \(u_0>0\). The heat Gaussian formula and \(|X(t_*)|\le v_{\max}L\) show that \(P_Lu_0(y)\ge e^{-C_{\mathrm{seed}}L}\) for every \(|y|\le(v_{\max}+1)L\) and all sufficiently large \(L\). Indeed the squared distance in the exponential is at most a constant times \(L^2\), the Gaussian denominator is a power of \(L\), and the positive mass is fixed. Choose \(C'\) so large that \(C'-v_{\max}/2>C_{\mathrm{seed}}+1\). Then \(Z(t_*,y)\le u(t_*,y)\) throughout the initial moving ball, using \(u\ge P_tu_0\). Increasing \(T_\eta\) if necessary, \(Z\le e^{-(C'-v_{\max}/2)L}\le\delta\) and \(CZ^\rho\le\delta_T\) on every subsequent ball, because \(D\) and total variation are nonnegative and the exponential decay in \(L\) dominates \(T^{-2/3}\).

Within each constant-speed phase write \(z=y-X(t)\) and \(\psi(z)=e^{-v z\cdot e/2}\phi_L(z)\). Direct differentiation yields

\[
(-v\partial_e-\Delta)\psi=(\lambda_L+v^2/4)\psi.
\]

The time logarithmic derivative of the amplitude is \(-D'(t)\le g(t)\) a.e. within that phase. Consequently

\[
Z_t-\Delta Z
\le(\mu(t)-\delta_T)Z
\le\mu(t)Z-CZ^{1+\rho}\le f(t,Z).
\]

Both \(D\) and the coefficients are absolutely continuous or measurable as appropriate. The spatial function is smooth inside the ball and vanishes on its lateral boundary; comparison follows by transforming each constant-speed strip to a fixed moving-coordinate cylinder, with bounded drift and the uniformly Lipschitz nonlinearity. Application of the usual weak parabolic comparison is justified by testing the positive part of \(Z-u\); the bounded drift does not spoil the Gronwall estimate. At each of the finitely many jumps, the one-sided ordering already proved starts the next comparison. Thus \(u\ge Z\) on the actual moving ball throughout.

At the final tube time \(S\), use \(D(S)=0\), \(\operatorname{Var}v\le v_{\max}\), and the lower bound \(e^{-v(S)z\cdot e/2}\ge e^{-v_{\max}L/2}\) for \(|z|\le L\). It follows that

\[
u(S,y)\ge e^{-C''L}\phi_L(y-x)\quad(|y-x|\le L),\qquad
C''=C'+v_{\max}.
\tag{10}
\]

This estimate is uniform over the entire target ball, even though one may use a different auxiliary tube for each \(x\). The tube need not follow a trajectory of the nonlinear front; it is merely a family of valid pointwise comparisons in the same fixed solution.

### 3.3 Amplification at the target

Let \(U=1-\eta/2\). There is \(b_\eta>0\) such that

\[
f(t,z)\ge b_\eta z(1-z/U)\quad(0\le z\le U)
\tag{11}
\]

a.e. in time. For small \(z\), the source lower bound gives \(f(t,z)\ge (m/2)z\); on the remaining compact interval away from 0 and 1, uniform positivity follows from the individual positive essential infima and a finite Lipschitz net. Taking \(b_\eta\) sufficiently small yields (11).

Use the fixed ball \(B(x,L)\) over \([S,T]\). Starting at \(\alpha(S)=e^{-C''L}\), solve

\[
\alpha'=(b_\eta-\lambda_L)\alpha-\frac{b_\eta}{U}\alpha^2 .
\]

For large \(T\), the positive carrying value is \(Q_L=U(1-\lambda_L/b_\eta)\), and \(\alpha(S)<Q_L<U\). Since \(0\le\phi_L\le1\),

\[
(\alpha\phi_L)_t-\Delta(\alpha\phi_L)
=b_\eta\alpha\phi_L-\frac{b_\eta}{U}\alpha^2\phi_L
\le b_\eta\alpha\phi_L(1-\alpha\phi_L/U)
\le f(t,\alpha\phi_L).
\]

Initial ordering is (10); boundary ordering is trivial. At the center \(x\), comparison and the explicit logistic solution give

\[
u(T,x)\ge\alpha(T)=
\frac{Q_L}{1+(Q_L e^{C''L}-1)e^{-(b_\eta-\lambda_L)(T-S)}}.
\]

Choose \(A>2C''K_0/b_\eta+1\) once. Since \(T-S=A T^{1/3}\), for large \(T\) the denominator tends to one uniformly and the numerator tends to \(U>1-\eta\). All constants are independent of the target \(x\). This proves (4).

## 4. Consequences for the original open question

For a fixed level \(a\in(0,1)\), the actual superlevel set \(\{x:u(T,x)\ge a\}\) is sandwiched between two concentric balls of radii \(R(T)-O_a(T^{1/3})\) and \(R(T)+O_a(1)\). To see the outer inclusion strictly, apply (5) with exterior level \(a/2\); for the inner inclusion take \(\eta\le1-a\). In particular its Hausdorff distance from \(B(0,R(T))\), closed balls understood, is at most \(O_a(T^{1/3})\). This does not require radial or symmetric initial data.

Define

\[
c_-=\liminf_{T\to\infty}R(T)/T,\qquad
c_+=\limsup_{T\to\infty}R(T)/T.
\]

Then every direction \(e\) and every \(\gamma\ge0\) satisfy:
* if \(\gamma<c_-\), then \(u(T,\gamma T e)\to1\);
* if \(\gamma>c_+\), then \(u(T,\gamma T e)\to0\);
* if \(c_-<\gamma<c_+\), then the lower and upper limits are 0 and 1, respectively.

These statements follow by applying (4) and (5) with arbitrary fixed \(\eta>0\), and taking subsequences separated at linear scale in the third case. Every fixed-level inner and outer spreading speed consequently has the exact same liminf and limsup, respectively. Rays at \(c_-\) or \(c_+\) are not decided by these bounds alone. For finer moving rays the direct bounds explicitly suffice once their distance inside the moving radius exceeds all fixed required cube-root constants, or their outside distance diverges.

The earlier drawdown work established the exact common speed \(2\sqrt a\) whenever \(T^{-1}\int_0^T\mu\to a>0\). This is also an immediate corollary of the horizon formula: in reverse time, \(\sup_{s\in[0,T]}|H_T(s)-as|=o(T)\), by uniform prefix error over that interval. The GCM is trapped between \(as\pm o(T)\), since the lower affine line is a minorant and the GCM lies below \(H_T\). The rescaled convex functions \(\ell_T(Ts)/T\) converge uniformly to \(as\), so their monotone derivatives converge to \(a\) on every compact subinterval of \((0,1)\) by upper/lower difference quotient inequalities. Bounded convergence using the slope bounds gives \(R(T)/T\to2\sqrt a\). This direct consequence applies without a convergent moving-window mean.

For arbitrary schedules, the two inequalities in (3) show the importance of ordering, not just averaging the rate. As a simple exact illustration, let a horizon consist of two equal halves, with rates 9 then 1. The reversed cumulative slopes 1 then 9 increase, so it is already convex and \(R(T)=4T\). If the two halves are instead 1 then 9, the reversed cumulative is concave, its GCM is the chord of slope 5, and \(R(T)=2\sqrt5\,T\). Both horizons have identical total linear growth. A schedule with superlinearly growing 9-then-1 pairs of equal lengths has subsequences dominated by a high-only block (radius quotient tending to 6) and by a complete high-low pair (quotient tending to 4), by the feasible and dual controls in (1) changing the preceding negligible history at most a bounded amount per unit time. This also recovers the core mechanism of the previously frozen counterexample to a universal intermediate-ray limit.

## 5. Scope and verification notes

* The proof is elementary comparison plus one-dimensional convex-envelope duality. No BBM approximation or stochastic model is used in the PDE theorem, no asymptotic profile is assumed, and no regularity of \(\mu\) beyond measurability and the uniform positive bounds is needed.
* Constant reaction rates yield the classical linear speed; the cube-root bound is only a universal inner error bound, not a claim that all schedules have a nonzero cube-root correction. The earlier BBM results include much sharper subleading laws under additional profile hypotheses, and we credit them.
* The result is for compactly supported data and the original temporally homogeneous-in-space KPP diffusion. It does not classify generalized transition waves, does not assert existence of all critical-ray limits, and does not generalize to arbitrary spatial heterogeneity or degenerate coefficients.
* Two independent cold reviews checked the direction of the nonincreasing dual, reversal of the suffix budget, moving-tube subsolution at jumps and uniform source amplification. Contextual prior includes Maillard–Zeitouni’s variable-speed BBM and backward inhomogeneous KPP link, and Zlatoš, Virtual Linearity for KPP Reaction-Diffusion Equations, Theorem 1.2 (https://mathweb.ucsd.edu/~zlatos/Papers/KPP_linearity.pdf). Neither the already-known leading variational mechanism nor the cube-root phenomenon is claimed new. Exact deterministic arbitrary measurable schedule bounds are our scope.
