# Narrow spectral clusters cannot force square-root polynomial degree: a logarithmic-cylinder obstruction to Musco–Musco–Sidford's proposed strengthening

Blake Stone — 1 January 2027

## Abstract

Musco, Musco and Sidford proved that stable polynomial approximation to \(1/x\) on only \(O(\log^2\kappa)\) tiny spectral intervals can require a degree growing as a fixed positive power of the condition parameter \(\kappa\), and asked whether the exponent can be raised to \(1/2\) up to logarithms. The current Open Problems in Numerical Linear Algebra collection records this precise question as IE-56. We prove that the proposed strengthening is false. For every fixed \(C>0\) and every fixed \(b>1\), there are \(\delta_C>0\) (allowed also to depend on \(b\)) and \(A_C<\infty\) such that every union of at most \(C\log^2\kappa\) intervals of radius \(\kappa^{-b}\), centered in \([\kappa^{-1},1]\), admits a real polynomial approximating \(1/x\) there to absolute error \(1/6\) with degree at most
\[
 A_C\kappa^{1/2-\delta_C}(\log\kappa)^3.
\]
In particular no fixed constant in the \(O(\log^2\kappa)\) allowance can achieve a worst-case lower bound \(\widetilde\Omega(\sqrt\kappa)\) at the width \(\kappa^{-4}\) specified in IE-56. The mechanism is conformal invariance: in logarithmic coordinates the obstacles occupy extremely short intervals on one ray. A positive proportion of unit longitudinal shells have at most \(O_C(\log\kappa)\) obstacles. Each such shell strictly improves the weighted Brownian crossing factor over that of a fully absorbing slit. The improvements multiply over order \(\log\kappa\) shells. A finite-gap residual-polynomial theorem of Christiansen–Simon–Zinchenko converts the resulting Green-function lower bound to a polynomial upper bound. No claim about actual floating-point conjugate-gradient iteration counts is made.

## 1. Exact source and result

In Musco–Musco–Sidford [1, arXiv:1708.07788v2, 18 November 2024], Theorem 3 proves a lower bound of order \(\kappa^c\) for the degree of a polynomial approximating \(1/x\) uniformly on tiny intervals around only \(O(\log\kappa\log(1/\eta))\) eigenvalues, for some fixed \(c\ge1/5\). In the discussion after Corollary 4 and at the start of Appendix D they expressly propose tightening the bound to nearly \(\kappa^{1/2}\), and in Appendix D analyze a continuous potential-function argument. Their actual finite-precision CG discussion carefully distinguishes the approximation obstruction from a lower bound on the actual algorithm. We address only the former.

Townsend's current *Open Problems in Numerical Linear Algebra* [2], canonical entry IE-56 (last checked 30 December 2026), formulates the exact question:
for \(\eta=\kappa^{-4}\), can one choose \(O(\log^2\kappa)\) centers \(\lambda_i\in[\kappa^{-1},1]\) such that every polynomial with uniform approximation error strictly less than \(1/6\) to \(1/x\) on the union of the intervals \([\lambda_i-\eta,\lambda_i+\eta]\) has degree \(\widetilde\Omega(\sqrt\kappa)\)?
Here the notation allows a fixed logarithmic loss in the lower bound, but not a fixed power loss. We give a negative answer with the quantifiers in this literal formulation.

**Theorem 1.** Fix real constants \(C>0\) and \(b>1\). There are constants \(\delta=\delta(C,b)\in(0,1/2)\), \(A=A(C,b)<\infty\), and \(\kappa_0(C,b)\), such that the following holds for every \(\kappa\ge\kappa_0\). For every collection of \(1\le N\le C(\log\kappa)^2\) centers \(\lambda_i\in[\kappa^{-1},1]\), set
\[
 \eta=\kappa^{-b},\qquad
 E=\bigcup_{i=1}^N[\lambda_i-\eta,\lambda_i+\eta].
 \qquad \text{(1)}
\]
There is a real polynomial \(p\) of degree at most
\[
 A\kappa^{1/2-\delta}(\log\kappa)^3
 \qquad \text{(2)}
\]
such that
\[
 \max_{x\in E}|p(x)-1/x|<1/6.
 \qquad \text{(3)}
\]
Repeated centers and overlapping or touching intervals cause no problem (one may merge their union into closed interval components). For \(N=0\) the approximation condition is vacuous. All logarithms in the proof are natural.

Taking \(b=4\), the theorem contradicts the proposed IE-56 lower bound for every possible fixed implicit constant \(C\). Indeed \(\kappa^{-\delta}(\log\kappa)^{3+D}\to0\) for every fixed \(D\). Our estimate does not contradict [1, Theorem 3], which proves a smaller fixed-power lower bound. We do not determine the optimum exponent as a function of the fixed center budget \(C\), nor assert a uniform \(\delta\) independent of \(C\). The distinction is essential: the theorem does not exclude a half-power lower bound when the number of intervals is allowed to grow faster than a fixed multiple of \(\log^2\kappa\).

The core of the proof is a Green-function estimate that we establish in detail before importing a standard residual-polynomial bound.

## 2. A weighted Brownian crossing estimate

Write \(L=\log\kappa\), \(a=\kappa^{-1}\), and take \(\kappa\) large enough that \(\eta<a/2\). Then \(E\subset[a/2,2]\). Let \(g_E(z)\) denote the Green function with pole at infinity of \(\mathbb C\setminus E\), normalized by \(g_E(z)-\log|z|\to-\log\operatorname{cap}(E)\). Since \(E\) is a finite nonempty union of nondegenerate closed real intervals, it is regular for the Dirichlet problem: this function vanishes continuously on \(E\), and is positive and harmonic off \(E\).

We prove the following key estimate.

**Theorem 2.** With the assumptions of Theorem 1,
\[
 g_E(0)\ge c_{C,b}\,\kappa^{-1/2+\delta_{C,b}}
 \qquad \text{(4)}
\]
for some strictly positive \(c_{C,b}\) and \(\delta_{C,b}\in(0,1/2)\), uniformly over the choice of all centers.

### 2.1 Logarithmic coordinates and the full-slit baseline

Let \(Z_t\) be standard planar Brownian motion (both real coordinates independently standard Brownian motions, with generator \(\tfrac12\Delta\)). For a nonzero starting point, the conformal map \(z\mapsto\log z\), lifted continuously along the trajectory and then viewed modulo \(2\pi i\), takes Brownian motion, up to the usual increasing time change, to standard Brownian motion on the cylinder
\[
 {\mathcal Z}=\mathbb R\times(\mathbb R/2\pi\mathbb Z),\qquad
 z=e^{s+i\theta}.
 \qquad \text{(5)}
\]
There is no dependence on the conformal clock in hitting events. More explicitly, away from zero the real and imaginary components of a local analytic logarithm are continuous local martingales with equal quadratic variation and zero mutual covariation by the Cauchy–Riemann identities. Their common increasing clock gives two standard Brownian coordinates by the multidimensional martingale characterization; local branches fit by adding multiples of \(2\pi\) to the angular coordinate. A point is polar for planar Brownian motion, so a nonzero start never reaches zero. Alternatively one can localize to compact annuli, apply the conformal time change there, and then exhaust the annuli. Hitting an outer circle from an interior nonzero point corresponds to hitting the vertical line of its logarithmic radius. In cylinder coordinates this hitting time is almost surely finite: the first coordinate is ordinary one-dimensional Brownian motion. On each finite cylinder path before this hit, both coordinates are bounded in a lift, so the inverse map has a finite increasing conformal clock and avoids zero. This also justifies equality of the hitting laws, not only a formal change of generators.

The absorbing set on the cylinder is
\[
 {\cal A}=\{(s,0): e^s\in E\}.
 \qquad \text{(6)}
\]
Each of the original intervals in (1) maps to an interval of the real \(s\)-axis. Write \(\sigma_i=\log\lambda_i\). With \(\eta/\lambda_i\le\kappa^{-(b-1)}\to0\), the mean-value bound on the logarithm gives, for large \(\kappa\),
\[
 {\cal A}\subseteq
 \bigcup_{i=1}^N\{(s,0): |s-\sigma_i|\le\ell\},
 \qquad \ell=2\kappa^{-(b-1)}.
 \qquad \text{(7)}
\]
In particular each logarithmic obstacle is exponentially short in \(L\), with exponent \(b-1>0\).

Define the nonnegative angular test function
\[
 h(\theta)=\sin(\theta/2),\qquad 0\le\theta\le2\pi,
 \quad h(0)=h(2\pi)=0.
 \qquad \text{(8)}
\]
It is continuous and well-defined as a function on the circle and is positive off the slit. Consider first the full absorbing slit \(\theta=0\) for all \(s\), rather than just (6). In its complement we use the strip \(0<\theta<2\pi\). Start standard independent longitudinal and angular Brownian motions at \((s,\theta)\), and let \(\tau_1\) be the first time the longitudinal motion hits \(s+d\), for a fixed \(d>0\), and \(\zeta\) the first angular exit from \((0,2\pi)\). The one-dimensional killed semigroup satisfies
\[
 \mathbb E_\theta[h(\Theta_t);\,\zeta>t]
       =e^{-t/8}h(\theta)
\]
because \(h''=-h/4\) with zero endpoint values. This can also be derived directly by the bounded stopped martingale \(e^{t/8}h(\Theta_t)\) on finite time intervals. Independence and the usual one-dimensional hitting-time Laplace transform \(\mathbb E[e^{-q\tau_1}]=e^{-d\sqrt{2q}}\) give
\[
 \mathbb E_{s,\theta}[h(\Theta_{\tau_1});\,\tau_1<\zeta]
            =e^{-d/2}h(\theta).
 \qquad \text{(9)}
\]
The Laplace transform here follows, for example, from the exponential Brownian martingale stopped at the level \(d\) (or the bounded solution of \(u''/2=qu\) on the left half-line with boundary value one). Formula (9) is exact. In particular for a unit shell the baseline factor is
\[
 \rho=e^{-1/2}\in(0,1).
 \qquad \text{(10)}
\]
As the actual absorbing set is contained in the full slit, all the surviving paths in (9) are also legitimate for the actual set.

### 2.2 A good shell has a strict uniform gain

We now quantify the extra contribution from allowing paths to cross the slit. A unit logarithmic shell is \([s,s+1]\) in the first coordinate. Fix a constant \(H>0\), independent of \(\kappa\); call the shell good if it contains at most \(H L\) of the centers \(\sigma_i\) in its half-open longitudinal interval \([s,s+1)\), counted with multiplicity. We will prove that there is a number \(\varepsilon_H>0\), depending only on \(H,b\), such that, for all large \(\kappa\), every good shell satisfies
\[
 \mathbb E_{s,\theta}
   [h(\Theta_{\tau_1});\,\tau_1<\tau_{\cal A}]
 \ge(\rho+\varepsilon_H)h(\theta),\qquad 0\le\theta<2\pi.
 \qquad \text{(11)}
\]
Here \(\tau_1\) is the first hitting time of \(s+1\), and \(\tau_{\cal A}\) the first hitting time of (6). We can and do decrease \(\varepsilon_H\) so that \(\rho+\varepsilon_H<(1+\rho)/2<1\). Even for bad shells the same inequality with \(\varepsilon_H=0\) holds by (9).

All constants in the good-shell construction are fixed in \(\kappa\). To avoid any assumptions on the locations or separations of the obstacle centers, we first find a small window with sufficiently few obstacles.

Choose an integer \(J=J(H,b)\) large enough that
\[
 H/J\le (b-1)/1000,
 \qquad \text{(12)}
\]
increasing \(J\) if necessary to at least two. Place \(J\) equally spaced candidate centers
\[
 c_j=s+\tfrac14+\frac{j-1/2}{2J},\qquad j=1,\ldots,J,
 \quad R=\frac1{10J}.
 \qquad \text{(13)}
\]
The enlarged intervals \([c_j-2R,c_j+2R]\) are pairwise disjoint, because successive centers differ by \(1/(2J)>4R\). They all lie in \((s+1/4,s+3/4)\): the extreme centers have margin \(1/(4J)>2R\). Choose one \(c=c_j\) for which at most \(HL/J\) centers \(\sigma_i\) lie in its enlarged interval. This is possible by the good-shell hypothesis and disjointness. For \(\kappa\) large, \(\ell<R\), and thus every obstacle meeting the Euclidean disk \(B((c,0),R)\), in the local flat cylinder coordinates (one may use angular coordinate in \((-R,R)\)), has center in that enlarged interval. Centers outside the shell cannot meet that disk.

Let
\[
 I_c=[c-R/4,c+R/4],\qquad
 {\cal U}_c=\{(c,0)+R(\cos\varphi,\sin\varphi):\ \pi/4\le\varphi\le3\pi/4\}.
 \qquad \text{(14)}
\]
We first show that the average over \(x\in I_c\) of the probability of exiting the disk through the upper arc \({\cal U}_c\) without hitting \({\cal A}\) is bounded below by a fixed positive number.

Indeed for an arbitrary start \((x,0)\) in this interval, the usual disk Poisson kernel for planar Brownian motion gives an unrestricted probability at least \(1/8\) to exit through \({\cal U}_c\). To see the numerical lower bound, in the unit disk the density relative to uniform angle for starting radius at most \(1/4\) is at least
\[
 \frac{1-1/16}{(1+1/4)^2}=\frac35,
\]
and the arc has fraction \(1/4\) of the perimeter, giving \(3/20>1/8\).

For each obstacle associated to a center \(\sigma_i\in[c-2R,c+2R]\), its portion on the axis is contained in the closed disk \(B((\sigma_i,0),\ell)\) by (7). The local disk of radius \(R\) is contained in the disk of radius \(3R\) about \((\sigma_i,0)\). Thus the probability to hit this obstacle before leaving the local disk is at most the probability to hit the \(\ell\)-disk about \(\sigma_i\) before leaving the \(3R\)-disk about \(\sigma_i\). If the start has distance \(d=|x-\sigma_i|>\ell\), this latter probability is
\[
 \frac{\log(3R/d)}{\log(3R/\ell)},
 \qquad \text{(15)}
\]
by optional stopping of the harmonic radial logarithm in the annulus. If \(d\le\ell\), use one as the bound. For all starts in \(I_c\) we have \(d<3R\). Hence in both cases the displayed logarithmic ratio (with infinity allowed at \(d=0\)) is an integrable upper bound for the probability as a function of \(x\). In particular
\[
 \begin{split}
 \frac1{|I_c|}\int_{I_c}
    \Pr_{(x,0)}(\text{hit this obstacle before leaving the disk})\,dx
 &\le \frac{2}{R\log(3R/\ell)}
                \int_{-3R}^{3R}\log(3R/|u|)\,du\\
 &= \frac{12}{\log(3R/\ell)}
 \le \frac{24}{(b-1)L}
 \qquad \text{(16)}
 \end{split}
\]
for all sufficiently large \(\kappa\), by the definition of \(\ell\). The disk construction uses the cylinder only within an isometric Euclidean neighborhood, since \(R<1\).

The union bound summed over the at most \(HL/J\) centers in the enlarged interval now bounds the averaged probability of hitting any actual obstacle before disk exit by
\[
 \frac{24H}{J(b-1)}\le\frac{24}{1000}<\frac1{16}.
 \qquad \text{(17)}
\]
This includes starting at an absorbing point, where the bad event occurs at time zero. If \(v(x)\) denotes the probability, starting at \((x,0)\), of leaving the disk at a point of \({\cal U}_c\) before hitting \({\cal A}\), then (14)–(17) prove
\[
 \int_{I_c}v(x)\,dx\ge |I_c|/16.
 \qquad \text{(18)}
\]
No independence between obstacle hits has been asserted. The average logarithmic capacity estimate is what permits \(O(L)\) obstacles per shell, and the fixed choice of \(J\) yields a strictly positive gain even when the absolute center-density constant \(H\) is arbitrarily large but fixed.

We next ensure that the incoming Brownian motion can reach the axis in this small interval with a probability density uniformly proportional to its baseline angular weight.

Use the strip before its first exit in the angular coordinate, and additionally kill the longitudinal Brownian motion upon leaving \((s-1,s+1)\). The first angular exit time \(\zeta\) is independent of the longitudinal motion. As shown above,
\[
 \Pr_\theta(\zeta>1)\ge \mathbb E_\theta[h(\Theta_1);\,\zeta>1]
       =e^{-1/8}h(\theta).
\]
From every interior angular position \(\theta'\in(0,2\pi)\), the probability to exit in the following unit time is at least
\(\Pr(B_1\ge2\pi)>0\), where \(B_1\) is a standard normal increment: continuity forces an upward exit if that increment occurs. By the Markov property,
\[
 \Pr_\theta(1<\zeta\le2)\ge c_* h(\theta)
 \qquad \text{(19)}
\]
with a numerical \(c_*>0\) independent of all parameters.

For the longitudinal motion started at \(s\), the density at time \(t\) restricted to not yet leaving \((s-1,s+1)\) is the killed interval heat kernel. It has a strictly positive uniform lower bound \(c_{**}\) for \(1\le t\le2\) and terminal positions \(x\in[s+1/4,s+3/4]\). This standard elementary fact can be checked directly without uniform estimates on an expanding domain: translate by \(-s\) and consider the fixed interval \((-1,1)\). The unconstrained Gaussian density at \((t,x)\) has a positive minimum on the indicated compact range. Conditional on its endpoint \(x\), the Brownian bridge differs from the linear interpolation \(u\mapsto (u/t)x\) by a centered bridge of duration \(t\). The straight interpolation stays in \([0,3/4]\), so a centered bridge with sup absolute value \(<1/8\) stays inside \((-1,1)\). By the time-rescaling of bridges, the probability of this event is bounded below by the strictly positive probability that a unit centered Brownian bridge has sup norm \(<1/(8\sqrt2)\). Strict positivity is the usual Brownian bridge small-ball property (also follows from the killed heat kernel at zero in that fixed interval, or from independent short Brownian increments conditioned to remain in smaller interior bands). This proves the asserted uniform density lower bound.

By independence, the law of the longitudinal position at the first angular exit, restricted to \(1<\zeta\le2\) and survival of the extra longitudinal boundaries, dominates
\[
 c_*c_{**}\, h(\theta)\,dx,\qquad
      x\in[s+1/4,s+3/4].
 \qquad \text{(20)}
\]
The exit might be through either \(0\) or \(2\pi\) in the strip. On the cylinder both exits are the same axis location \((x,0)\), and after this stopping time the future cylinder Brownian motion has the same law in either case. Every path counted by (20) has not previously hit the axis, hence has not hit \({\cal A}\); it has also not yet hit the next longitudinal boundary \(s+1\), since we required longitudinal survival. We now restrict to \(x\in I_c\), and continue into the disk constructed above. At the first exit of the disk through the upper arc (without hitting \({\cal A}\)), the angular coordinate lies in \([R/\sqrt2,R]\), and the first coordinate \(s'\) lies strictly between \(s\) and \(s+1\). The path has still not hit the next boundary. Starting there, follow the full-slit survival event until hitting \(s+1\), as in (9); its angular-weighted expectation is
\[
 e^{-(s+1-s')/2}h(\theta')\ge
     \rho\sin(R/(2\sqrt2)) >0
 \qquad \text{(21)}
\]
uniformly on this upper arc. All resulting trajectories are legitimate actual survivors because: the first stage stayed off the axis until its first exit; the second stage avoided the actual obstacles by definition; and the third stage again stays off the entire axis. They are disjoint from all the original baseline survivors of (9), since they hit the axis at the first stage before reaching \(s+1\).

The strong Markov property at the first angular exit and the disk exit, followed by (18), (20), and (21), gives an extra weighted expectation at least
\[
 \rho\sin(R/(2\sqrt2))\,c_*c_{**}h(\theta)
                  \int_{I_c}v(x)\,dx
 \ge \rho\sin(R/(2\sqrt2))\,c_*c_{**}\frac{R}{32}\,h(\theta).
 \qquad \text{(22)}
\]
This is a strictly positive multiplier independent of \(\kappa\), the shell position, and every individual obstacle location. Taking it, or any smaller positive number satisfying the harmless restriction after (11), as \(\varepsilon_H\) establishes (11) for all interior angles. At the endpoints the right side is zero and the inequality is automatic, even when the start is itself absorbed. All uses of unrestricted Brownian paths, including possible longitudinal backtracking in the third stage, are valid because the full slit was imposed as an additional killing condition on that stage; it never permits hitting an actual obstacle in another shell. This completes the good-shell estimate.

### 2.3 Multiplication over the logarithmic radial scales

Take
\[
 s_0=\log(a/2)=-L-\log 2,\qquad
 m=\lceil L+\log4\rceil,\qquad
 s_j=s_0+j\quad(0\le j\le m).
 \qquad \text{(23)}
\]
The radius \(e^{s_0}=a/2\) lies strictly below \(E\) for large \(\kappa\) (since \(\lambda_i-\eta\ge a-\eta>a/2\)). The final radius \(R_{\rm out}=e^{s_m}\) lies in \([2,2e)\), beyond \(E\). Choose \(H=4C+1\), and use the good-shell test for each of the \(m\) disjoint half-open shells. The total number of centers is at most \(C L^2\), so the number of bad shells (each contains more than \(HL\) centers) is less than \(CL/H<L/4\). Since \(m=L+O(1)\), for all large \(\kappa\) at least \(m/2\) shells are good. Centers on shell boundaries are assigned to precisely one half-open shell and are not missed by the strictly interior candidate windows.

For each shell define a positive subprobability transition kernel \(K_j\) on angular positions: from log radius \(s_j\) it is the law of the angle at first hitting \(s_{j+1}\), with the trajectory killed if it first reaches \({\cal A}\). A path might backtrack to much smaller radii before that hit; the kernel is defined using all such paths, so no artificial one-directional stochastic assumption is needed. The strong Markov property at successive first hitting times gives
\[
 \mathbb E_{s_0,\theta}[h(\Theta_{\tau_m});\,\tau_m<\tau_{\cal A}]
        =(K_0K_1\cdots K_{m-1}h)(\theta),
 \qquad \text{(24)}
\]
where \(\tau_m\) is the first hitting time of \(s_m\). This ordered composition is valid since continuous longitudinal trajectories hit each intervening level in order. The kernels preserve inequalities between nonnegative functions.

Every shell satisfies \(K_jh\ge\rho h\), and for good shells we proved \(K_jh\ge(\rho+\varepsilon_H)h\). Applying these pointwise inequalities from right to left in (24) gives
\[
 \mathbb E_{s_0,\theta}[h(\Theta_{\tau_m});\,\tau_m<\tau_{\cal A}]
 \ge \rho^m(1+\varepsilon_H/\rho)^{m/2}h(\theta).
 \qquad \text{(25)}
\]
This is the key multiplicative strict improvement over a full slit. No stochastic independence of radial-shell excursions is used.

For planar Brownian motion started at zero, the first hitting point of the initial circle of radius \(a/2\) is uniform by rotational invariance, and this occurs before it can reach \(E\). Because \(0\le h\le1\) and the initial angular average of \(h\) is \(2/\pi\), (5), (24)–(25) and the strong Markov property imply
\[
 \Pr_0(\tau_{R_{\rm out}}<\tau_E)
   \ge \frac2\pi e^{-m/2}(1+\varepsilon_H/\rho)^{m/2}
   \ge c_{C,b}\kappa^{-1/2+\delta_{C,b}},
 \qquad \text{(26)}
\]
where
\[
 \delta_{C,b}=\frac12\log(1+\varepsilon_H/\rho)>0.
 \qquad \text{(27)}
\]
The restriction on \(\varepsilon_H\) after (11) ensures in particular \(\delta_{C,b}<1/2\). The second bound in (26) uses only \(m=L+O(1)\), with a fixed multiplicative constant.

### 2.4 From survival to the Green function

For sufficiently large \(\kappa\), \(E\subset[0,1+\eta]\). Monotonicity of the Green function with respect to its compact absorbing set, by the harmonic maximum principle, gives
\[
 g_E(z)\ge g_{\overline B(0,1+\eta)}(z)
       =\log(|z|/(1+\eta))
       \quad (|z|>1+\eta).
\]
Thus on \(|z|=R_{\rm out}\ge2\), \(g_E\) is bounded below by a numerical positive constant (e.g. \(\log(4/3)\) for \(\eta\le1/2\)). The harmonic stopped-process identity inside the outer disk, with zero boundary values on \(E\), yields
\[
 g_E(0)=
 \mathbb E_0[g_E(Z_{\tau_{R_{\rm out}}});
                       \tau_{R_{\rm out}}<\tau_E]
 \ge \log(4/3)\Pr_0(\tau_{R_{\rm out}}<\tau_E).
 \qquad \text{(28)}
\]
This identity can be obtained by stopping the bounded harmonic martingale up to smaller interior domains and passing to the boundary using continuity of \(g_E\) on \(E\) and on the outer circle. Equivalently it is the Dirichlet representation of the bounded harmonic function in that finite disk with the slit intervals removed; the exit time from the disk is almost surely finite. Combining (28) with (26) proves (4).

## 3. Uniform conversion to a real polynomial

We now use the known finite-gap residual-polynomial bound, rather than derive an asymptotic polynomial statement for a fixed set and silently interchange limits in the varying sets (1).

For a nonempty compact set \(K\subset\mathbb R\) of positive logarithmic capacity and a real point \(x_*\notin K\), let \(q_{K,x_*,d}\) be the real polynomial of degree at most \(d\) minimizing the supremum norm on \(K\) subject to \(q(x_*)=1\). Existence, uniqueness and reality, and sharper alternation properties, are classical; we use the quantitative estimate of Christiansen, Simon and Zinchenko [3, Theorem 3.10, equations (3.16)–(3.17), see (1.5) and (3.22)–(3.26)]. For a regular finite union of intervals it implies
\[
 \|q_{K,x_*,d}\|_K
 \le 2\exp\{\operatorname{PW}(K,x_*)-d\,g_K(x_*)\}.
 \qquad \text{(29)}
\]
Here \(\operatorname{PW}(K,x_*)\) is the Parreau–Widom constant with the finite pole \(x_*\). The source defines it as the ordinary Parreau–Widom sum of the reciprocal compact set \(\{(z-x_*)^{-1}:z\in K\}\), where each bounded complementary real interval contributes the maximum of that compact set's Green function. This is a finite sum for finite-gap real sets, since all of the critical points are real and there is precisely one in each bounded gap. The source covers the connected interval case with equality for its normalized factor (the usual Chebyshev formula). The weaker upper bound (29) is valid for all such finite-gap sets and all \(d\ge1\). We import this established theorem exactly; no new Totik–Widom theorem is claimed.

For \(K=E\), \(x_*=0\), let \(F=\{1/x:x\in E\}\). It is a nonempty regular finite union of at most \(N\) closed intervals, contained in \([1/2,2\kappa]\) for large \(\kappa\). We claim
\[
 \operatorname{PW}(E,0)=\operatorname{PW}(F)
    \le A'_b\, N\log\kappa .
 \qquad \text{(30)}
\]
Indeed the inverse image of any original interval centered at \(\lambda_i\) under \(x\mapsto1/x\) is an interval of length
\[
 \frac{1}{\lambda_i-\eta}-\frac{1}{\lambda_i+\eta}
   =\frac{2\eta}{\lambda_i^2-\eta^2}\ge2\eta,
\]
because \(\lambda_i\le1\) and the denominator is positive for large \(\kappa\). The logarithmic capacity of a real interval of length \(d_0\) is \(d_0/4\); monotonicity of capacity gives \(\operatorname{cap}(F)\ge\eta/2\). For every real \(z\) in the convex hull of \(F\) but outside \(F\), the standard equilibrium-measure representation of the Green function is
\[
 g_F(z)=\int_F\log|z-y|\,\omega_F(dy)-\log\operatorname{cap}(F),
 \qquad \text{(31)}
\]
where \(\omega_F\) is its equilibrium probability measure. All distances in the integral are bounded by \(2\kappa\), so
\[
 g_F(z)\le\log(2\kappa)+\log(2/\eta)
        = (b+1)L+\log4.
 \qquad \text{(32)}
\]
Every bounded gap is contained in that convex hull, including its ordinary Green-function critical point, and there are at most \(N-1\) gaps. Equations (30)–(32) follow immediately. In the interval case the sum is empty. There is no requirement of a lower bound on distances between consecutive interval components; arbitrarily close components only improve these estimates.

Combining (4), (29), and (30) gives
\[
 \|q_{E,0,d}\|_E
 \le 2\exp\{A'_{C,b}L^3-c_{C,b}d\,\kappa^{-1/2+\delta_{C,b}}\}.
 \qquad \text{(33)}
\]
Thus by choosing a sufficiently large constant \(A=A(C,b)\) and the integer
\[
 d=\lceil A\kappa^{1/2-\delta_{C,b}}L^3\rceil
 \qquad \text{(34)}
\]
we obtain \(\|q_{E,0,d}\|_E< a/12\) for all sufficiently large \(\kappa\), uniformly over every permitted choice of centers. The degree bound absorbs the ceiling by enlarging its constant. Define
\[
 p(x)=\frac{1-q_{E,0,d}(x)}{x}.
 \qquad \text{(35)}
\]
This is a real polynomial, not merely a rational function, because \(q_{E,0,d}(0)=1\). Its degree is at most \(d-1\). Since \(x\in E\) implies \(x\ge a-\eta>a/2\) for sufficiently large \(\kappa\), one has
\[
 |p(x)-1/x|=\frac{|q_{E,0,d}(x)|}{x}
          <\frac{a/12}{a/2}=\frac16.
\]
This proves Theorem 1, including the strict error threshold in the source.

## 4. Consequences, exact scope and references

The result disproves the literal IE-56 proposal, including the implicit existential choice of the fixed constant in \(O(\log^2\kappa)\). For each fixed choice of that constant the upper exponent in (2) is strictly less than \(1/2\). The proof only requires \(b>1\), so in particular works for the source's \(b=4\). Neither an optimal value of the exponent as a function of \(C\) nor a matching lower bound for this full family is proved. The uniformly positive but potentially very small \(\delta_{C,b}\) comes from (12), (22) and (27); it is not claimed to remain bounded away from zero when the allowed number of intervals per logarithmic scale tends to infinity.

The older theorem [1] establishing the \(\kappa^{1/5}\)-or-better lower bound remains intact. Our result explains why its suggested sharpening to nearly the Chebyshev half-power cannot hold when the finite-precision interval width is a fixed reciprocal power of \(\kappa\) and the count of spectral centers stays within a fixed multiple of \(\log^2\kappa\). The proof uses geometry of the sparse spectral set, not properties of an actual recurrence, and in particular does not resolve whether those lower polynomial bounds can be realized by actual finite-precision CG iterates (the distinct IE-55 question).

The Brownian potential estimate is the new component. Conformal invariance, the disk Poisson kernel, the logarithm for annulus hitting probabilities, and Markov composition are classical tools, as is the finite-gap residual-polynomial theorem used in (29). The argument avoids needing to discretize the critical continuous potential density, whose near-singular losses motivated the original conjectural sharpening.

- [1] C. Musco, C. Musco and A. Sidford, *Stability of the Lanczos Method for Matrix Function Approximation*, arXiv:1708.07788v2 (18 November 2024), https://arxiv.org/pdf/1708.07788, Theorem 3 and Lemma 12, discussion after Corollary 4 (PDF p.6), and Appendix D (printed pp.48–50). Original polynomial lower bound and proposed nearly half-power strengthening explicitly credited.
- [2] A. Townsend, *Open Problems in Numerical Linear Algebra*, canonical IE-56, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/linear-systems-and-elimination/IE-56/README.md, directly consulted 1 January 2027. The exact center count, interval width, absolute error threshold and target degree lower bound are stated there, with literature check through 30 December 2026. The formulation is explicitly editorial after [1]. Separate IE-55 asks about actual round-to-nearest CG iterations and is not answered here.
- [3] J. S. Christiansen, B. Simon and M. Zinchenko, *Asymptotics of Chebyshev Polynomials, V. Residual Polynomials*, Ramanujan J. 61 (2023), 251–278, arXiv:2008.09669, https://arxiv.org/pdf/2008.09669. Actual primary Theorem 3.10 and equations (3.14)–(3.17), (3.22) and (3.26), directly consulted; see also the connected interval remark. The finite-gap Totik–Widom upper bound and two-pole reciprocal Parreau–Widom identity are imported, not claimed as new.
- Classical Brownian harmonic measures and conformal time changes are used only in the elementary explicit forms proved or recalled in §2. Standard logarithmic-potential theory supplies interval capacity, monotonicity/Dirichlet representation, and (31).

The exact literal IE-56 source and primary [1]–[3] were directly read. Broad current author/source and stable-inverse-approximation queries located [1] and adjacent spectral approximation literature but no general upper degree bound with an exponent strictly below \(1/2\) for the full fixed-center-budget target. Raw WRS 14,045 and AIRR 5,212 metadata and cached own broad aliases were searched without an exact match. The fresh complete own repository tree at 2de7a1b2aec86661447bc7fabbddac05f23d86fb was checked on 1 January 2027; broad Musco and IE-56 aliases gave no exact match (only the distinct IE-54 pole problem). Three independent internal mathematical cold reviews reconstructed the logarithmic-cylinder estimate, the strict good-shell gain and residual-polynomial conversion, and found no gaps. These reviews are not external refereeing or formal verification.
