---
title: "The full stationary process behind a moving bottleneck: a macroscopic PDMP limit and microscopic equilibrium in integrated time"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

Ozols's solution to After42 math-26 determines the stationary ranked macroscopic occupancy law of a complete-graph zero-range process with a uniformly resetting slow vertex, but explicitly does not establish process convergence in time. We prove that the entire stationary macroscopic path on the accelerated time scale converges in the Skorokhod \(J_1\) topology to the piecewise deterministic Markov process (PDMP) obtained from Ozols's exact deterministic inter-reset map and an independent rate-\(\lambda\) reset clock. The proof upgrades his uniform pointwise approximation lemma to a path approximation using a mesh and Poisson jump-count bounds, and starts the stationary process using an exact finite-system exponential-age representation. Combining this path theorem with the separate microscopic equilibrium result, we also prove joint convergence of the evolving empirical occupancy probability distribution in the integrated \(\ell^1\) topology. The latter result specifies the full instantaneous geometric equilibrium along the limiting macroscopic evolution in a time-integrated sense; it does not claim uniform-in-time empirical convergence.

## 1. Model and exact prior inputs

Fix \(0<r<1\), \(\rho>r/(1-r)\), \(\lambda>0\), \(M_n=\lfloor\rho n\rfloor\), and \(n\mu_n\to\lambda\), where \(\mu_n>0\). There are \(n\) queues with \(M_n\) particles. Each occupied ordinary queue sends one particle at rate one, and one distinguished occupied slow queue sends at rate \(r\); a destination is uniform among the other \(n-1\) vertices. An independent rate-\(\mu_n\) Poisson clock replaces the slow queue label by a uniform vertex. Start the finite irreducible chain in stationarity. This is the exact model studied in Ozols [1, §5], which solves After42 math-26.

In accelerated time \(t\), corresponding to original time \(nt\), write
\[
Z_n(t)=\left(\eta_B(nt)/n;\ y_{n,1}(t),y_{n,2}(t),\ldots\right),
\qquad
P_n(t)(k)=n^{-1}\sum_{i=1}^n1_{\{\eta_i(nt)=k\}},
\]
where the \(y_{n,j}\) are the sorted normalized occupancies other than the current distinguished vertex, followed by zeros. Use the compact space
\[
S=\{(a;y):a\ge0,\ y_1\ge y_2\ge\cdots\ge0,\ a+\sum_j y_j\le\rho\},
\qquad
d_S(z,z')=\max(|a-a'|,\sup_j|y_j-y_j'|).
\]
This metric induces coordinatewise convergence because \(y_j\le\rho/j\). Let \(R(z)\) insert \(a\) among the ordinary masses in sorted order. Define \(J(z)=(0;R(z))\), the limiting instantaneous reset.

For \(R(z)=(x_k)_{k\ge1}\), put \(q=\rho-r/(1-r)>0\), \(c=1-r\), and
\[
F_z(u)=\sum_k(x_k-u)_+,\qquad
A_z(u)=c\int_0^u e^{-c(u-v)}(q-F_z(v))_+\,dv,
\]
\[
\tau_z(u)=\int_0^u(1+\rho-F_z(v)-A_z(v))\,dv .
\]
By Ozols [1, Proposition 5.1], \(\tau_z\) is a strictly increasing bijection with inverse \(d_z\), and the map
\[
\Phi_t(z)=\big(A_z(d_z(t));\ (x_k-d_z(t))_+\big) ,
\qquad t\ge0
\tag{1}
\]
is continuous jointly on \(S\times[0,\infty)\). Here \(\Phi_0(z)=J(z)\); \(\Phi_t(z)\) is the deterministic evolution for time \(t\) after resetting at a state \(z\). This is Ozols's map, not a new deterministic limit equation.

Ozols proves [1, Theorems 5.2–5.4] that \(Z_n(0)\Rightarrow Z\sim\nu\), with \(\nu\) the unique probability law invariant by \(z\mapsto\Phi_T(z)\) for an independent \(T\sim\mathrm{Exp}(\lambda)\). In particular \(\nu\)-almost every state has only finitely many positive coordinates and total macroscopic mass at most \(q\). His paper [1, §5.8, printed p.23] explicitly leaves convergence of the time process unproved.

We use one additional source theorem, namely [1, Lemma 5.5]. In the discrete update \(P\), choose an ordered pair of vertices uniformly among the \(n^2\) pairs, and attempt the corresponding transfer, with probability \(r\) of permitting a transfer out of the slow vertex and probability one at the others, always doing nothing for an empty origin or equal endpoints. With \(\omega(s)\) the macro state of a finite state \(s=(\eta,B)\), starting at \(s\) and running \(j\) updates without a slow-site reset, the state \(s_j\) satisfies
\[
\sup_{0\le j\le Ln^2}
\mathbb E_s\,d_S\big(\omega(s_j),\Phi_{j/n^2}(\omega(s))\big)
\le C_L\left(\sqrt{\eta_B/n}+n^{-1/16}\right),
\tag{2}
\]
for fixed \(L>0\), uniformly in \(s\). Ozols uses this estimate for the stationary marginal; it is not a statement about the maximal path error. Notice also that \(\Phi_t\) depends on the original state only through the sorted list of all its occupancies, so changing the bottleneck label alone does not change \(\Phi_t\).

Finally we use the separate microscopic companion [2, Theorem 1], which proves in this very same model the joint one-time convergence
\[
(Z_n(0),P_n(0))\Rightarrow (Z,G(Z)),\qquad
G(z)=\operatorname{Geom}\left(\rho-a-\sum_j y_j\right),
\tag{3}
\]
in \(S\times\ell^1\), with
\[
\operatorname{Geom}(m)(k)=\frac1{1+m}\left(\frac{m}{1+m}\right)^k.
\]
The proof of (3) is separate: it combines the nonlinear mean-field entropy flow with exact finite and limiting stationary squared-mass identities to exclude hidden mesoscopic mass. We do not assume (3) for a nonstationary initial configuration. The macroscopic path theorem below uses only [1], not (3).

## 2. Statement of the full path theorem

Let \(Z^-\sim\nu\), \(A\sim\mathrm{Exp}(\lambda)\) independent, and let \(0<S_1<S_2<\cdots\) be the points of an independent rate-\(\lambda\) Poisson process on \((0,\infty)\). Construct \(Z(t)\) for \(t\ge0\) by
\[
Z(t)=\Phi_{A+t}(Z^-)\quad (0\le t<S_1),
\]
and recursively
\[
Z(S_j)=J(Z(S_j-)),\qquad
Z(S_j+t)=\Phi_t(Z(S_j-))\quad (0\le t<S_{j+1}-S_j).
\tag{4}
\]
It is equivalent to begin at \(Z(0)=\Phi_A(Z^-)\) and evolve by deterministic inter-reset drift, resetting at the Poisson times. The drift after the initial time is determined by the current state: each positive ordinary mass decreases at speed \(1/(1+\rho-M)\), where \(M=a+\sum_j y_j\), and the active mass obeys the reflected drift \((\rho-M)/(1+\rho-M)-r\). On states with \(M\le q\) the drift at zero is nonnegative; the finite-dimensional equation is locally Lipschitz between ordinary extinction times and has a unique continuous solution by the equivalent reduced clock formula. Almost surely only finitely many coordinates are positive on each finite time interval: this holds initially by [1, Theorem 5.4], and a reset can create at most one new positive coordinate. Thus (4) is an unambiguous PDMP.

**Theorem 1.** For every \(L>0\), \(Z_n\Rightarrow Z\) on \(D([0,L],S)\) with the \(J_1\) topology. The PDMP (4) is stationary, with one-time law \(\nu\). This conclusion holds with the distinguished slow coordinate retained, rather than only the fully sorted list of queues.

Let \(\mathcal P_\rho\) denote probability distributions on \(\mathbb N_0\) with mean at most \(\rho\), equipped with \(\ell^1\) distance. For paths in this compact metric space, use the integrated distance
\[
d_{L,1}(p,p')=\int_0^L\|p(t)-p'(t)\|_1\,dt,
\]
identifying paths equal almost everywhere. We use this space of measurable paths (a separable complete metric space, as for \(L^1\) with a compact target).

**Theorem 2.** Jointly with Theorem 1,
\[
\big(Z_n(\cdot),P_n(\cdot)\big)
\ \Rightarrow\
\big(Z(\cdot),G(Z(\cdot))\big)
\tag{5}
\]
on \(D_{J_1}([0,L],S)\times L^1([0,L],\mathcal P_\rho)\). In particular the limiting microscopic empirical occupancy distribution is the conditional geometric law at almost every slow time along the realized macroscopic path. This convergence entails joint limits for time integrals of any bounded continuous test on the empirical distributions (with optional continuous time weights), and for the corresponding random occupation measures. No uniform-in-time empirical-path limit is claimed.

## 3. Uniform approximation on a segment after a reset

A segment starts with a possibly random finite pre-reset configuration \(s^-=(\eta,B^-)\), then replaces the slow label by an independent uniform vertex, producing \(s=(\eta,B)\). We establish, for any \(L>0\),
\[
\sup_{0\le t\le L}
d_S\big(Z_n^{\mathrm{seg}}(t),\Phi_t(\omega(s^-))\big)
\xrightarrow{\mathbb P}0
\tag{6}
\]
uniformly over pre-reset state laws, where the segment is run without further resets on accelerated time and includes the post-reset state at its initial time. We may extend any segment artificially beyond its next reset by fresh independent transfer proposals, so a deterministic horizon in (6) entails the conclusion also on shorter random horizons.

Uniformize the transfer process using independent \(P\)-updates at rate \(n^2/(n-1)\) in original time, or \(n^3/(n-1)\) in accelerated time. This gives the correct generator because each ordered distinct proposal has original rate \(1/(n-1)\). Let \(N_n(t)\) be the accelerated proposal count from the start of the segment. For each fixed \(L\), the elementary Poisson martingale maximal inequality gives
\[
\sup_{0\le t\le L}\left|N_n(t)/n^2-t\right|\to0
\quad\text{in probability},
\tag{7}
\]
since the deterministic mean is \(nt/(n-1)\) after division by \(n^2\), and the martingale variance at time \(L\) after division is \(O(n^{-2})\). The proposal times are independent of the discrete update choices.

Fix a finite deterministic time mesh on \([0,L]\). At one mesh time \(t\), condition on the initial \(s\) and \(N_n(t)=j\), with \(j\le (L+1)n^2\). By (2), the expected error relative to \(\Phi_{j/n^2}(\omega(s))\) is bounded by \(C_{L+1}(\sqrt{\eta_B/n}+n^{-1/16})\). Conditional on the pre-reset configuration, \(\mathbb E(\eta_B/n)\le\rho/n\) by the independent uniform label. Hence, using Jensen, the expected mesh-point error on this count event is \(O_L(n^{-1/2}+n^{-1/16})\) uniformly over pre-reset states. The complement count event has probability \(o(1)\) by (7), and all metric errors are bounded by \(\rho\). Also
\(\Phi_{j/n^2}(\omega(s))=\Phi_{j/n^2}(\omega(s^-))\)
by the independence of the map from the choice of old slow label, and joint uniform continuity of \(\Phi\) on \(S\times[0,L+1]\) together with (7) permits replacing \(j/n^2\) by \(t\). A union bound yields convergence of the maximum error at all points of this *fixed* mesh.

To pass to the whole path, use the proposal construction. For a given site \(i\), the number of proposals in an accelerated interval of length \(\delta\) that involve \(i\) as an origin or a destination is Poisson of mean at most \(2n\delta\): the union of ordered pairs with \(i\) as one endpoint has at most \(2(n-1)\) distinct-endpoint pairs, each with accelerated rate \(n/(n-1)\). Proposals to equal endpoints never change occupancies and can be omitted. Every actual change at that site is included in this count. Thus on an interval of length at most \(\delta\), simultaneously for all \(n\) sites, with probability tending to one their occupancy changes relative to the left mesh point are bounded by \(3n\delta\); indeed the Poisson exponential bound with threshold \(3n\delta\), followed by the union bound over sites and the finitely many mesh intervals, gives failure probability at most \(O_L(n/\delta)e^{-c_\delta n}\) for fixed \(\delta>0\). One may use intervals of actual mesh length \(\le\delta\) and compare to a Poisson variable of mean \(2n\delta\), so the last shorter interval is covered. The active label stays fixed on the segment. Sorting coordinates cannot increase the maximum-coordinate difference of two finite vectors, so the same bound \(3\delta\) holds for the oscillation of the normalized macro metric relative to the left mesh point. The deterministic paths \(\Phi_t(z)\) are uniformly continuous in \(t\), uniformly in \(z\in S\), by compactness and Proposition 5.1. First make \(\delta\) sufficiently small and then \(n\) large. This proves (6), using no assertion of a rate for the supremum over time.

## 4. Exact stationary-age representation

We must not apply (6) directly at stationary time zero, since the already active slow site may have macroscopic mass. Instead we construct time zero from the last reset in distribution.

Write \(L_{0,n}\) for the transfer-only generator on the finite states \((\eta,B)\), and \(U_n\) for the Markov operation replacing \(B\) by an independent uniform label. The full generator is \(L_{0,n}+\mu_n(U_n-I)\). Invariance of the row law \(\pi_n\) gives
\[
\pi_n(\mu_n I-L_{0,n})=\mu_n\pi_n U_n.
\]
The inverse resolvent is the absolutely convergent matrix integral of the transfer semigroup \(Q_n(t)=e^{tL_{0,n}}\), since it is bounded and \(\mu_n>0\). Thus
\[
\pi_n=\int_0^\infty \mu_n e^{-\mu_n u}\,\pi_n U_n Q_n(u)\,du .
\tag{8}
\]
This is exactly the continuous-time equivalent of Ozols's geometric-age iteration before Lemma 5.5, and follows directly without assuming any stationary time-reversal property.

Start with a state \(s_n^-\sim\pi_n\), reset its slow label independently and uniformly, and let it evolve transfer-only for original time \(n A_n\), with \(A_n\sim\mathrm{Exp}(n\mu_n)\) independent. Regard the endpoint as accelerated time zero. By (8) its finite law is precisely \(\pi_n\). From time zero continue with independent transfer proposals and future resets at accelerated rate \(n\mu_n\), each with a uniform new label. The full path from zero therefore has exactly the original stationary law. We can also concatenate a fresh transfer-only path from the past reset through time zero and up to the first future reset; the independent-increment proposal construction has the same law as these two pieces concatenated at the independent age \(A_n\).

Couple the pre-reset macro states so that \(\omega(s_n^-)\to Z^-\) almost surely using their known marginal convergence and compactness. More precisely, one can first draw this coupled macro pair and then sample each full finite state from its finite conditional law given its macro state, preserving all finite-state distributions. Also couple ages and future reset interarrival times by independent rate-one exponentials divided by \(n\mu_n\), and use their division by \(\lambda\) in the limit. This supplies \(A_n\to A\) and \(S_{n,j}\to S_j\) for each \(j\) almost surely, with the required independences of the initial state, age and reset clock.

Fix \(L>0\). The number of future reset times in \([0,L]\) is almost surely finite in the limit. The corresponding finite-system number is eventually the same almost surely in this coupling: there is almost surely no limiting reset at exactly \(L\), and all spacings are strictly positive. The age and these finite spacings are bounded by any sufficiently large deterministic constant with probability arbitrarily close to one, uniformly for large \(n\). On this event (6) applies to the entire first segment from the past reset through \(S_{n,1}\) or the end of the horizon. Applying (6) conditional on every subsequent pre-reset finite state is legitimate because the replacement label is independently uniform and future transfer proposals are fresh. For a bounded number of segments the sum of their failure probabilities tends to zero; a bound on the number of reset times can be taken first, with its complement made arbitrarily small. Thus all the finitely many no-reset pieces are approximated by their appropriate deterministic paths simultaneously.

## 5. Skorokhod alignment and stationarity

On the coupled event with matching finitely many reset times in \((0,L)\), let \(\theta_n:[0,L]\to[0,L]\) be the increasing piecewise-linear homeomorphism sending \(0\) and \(L\) to themselves and each limiting reset time \(S_j\) to \(S_{n,j}\). Then \(\sup_t|\theta_n(t)-t|\to0\). On the first interval the approximation (6), joint continuity of \(\Phi\), and \(A_n\to A\) give uniform convergence after the alignment, up to but excluding the first reset and also for both left limits there. In particular the pre-reset macro state of the finite chain converges to its limiting pre-reset macro state. The deterministic post-reset initial condition is the continuous map \(J\) of that state, and (6) includes the initial value just after the reset. Inductively each following segment has the same uniform convergence after alignment, using the previous pre-reset convergence, joint uniform continuity of \(\Phi\) on bounded durations, and the convergence of segment start times. All interval comparisons include the left endpoint (the post-reset value) and exclude the next right endpoint; left-limit convergence also follows from the estimates on the transfer-only segment including its endpoint before the actual reset. The final interval includes \(L\).

Consequently
\[
\sup_{0\le t\le L}d_S(Z_n(\theta_n(t)),Z(t))\xrightarrow{\mathbb P}0.
\tag{9}
\]
The truncations of age and number of resets used above can be removed by taking their deterministic bounds to infinity after the probability limit. The time change and (9) establish \(J_1\) convergence in distribution. In particular labels need not be coupled to any limiting microscopic site; the metric always refers to ranked ordinary masses and the active coordinate.

The limiting process is càdlàg and may jump only at its Poisson reset times; it has no jump at any fixed deterministic time almost surely. By (1) and invariance of \(\nu\) under its independent exponential-time map, \(Z(0)\sim\nu\). Stationarity of every finite chain gives stationarity of all limiting finite-dimensional distributions: the evaluation maps at any finite set of deterministic times are almost surely continuous in \(J_1\), and the finite-system stationary identities pass to the limit on every horizon. This proves Theorem 1, including the stationary interpretation of (4). This argument also avoids needing a separate renewal theorem for the PDMP.

## 6. Joint integrated microscopic equilibrium

The function \(G(z)\) in (3) need not be continuous on \(S\), since the entire sum of macro coordinates is not continuous in the coordinatewise topology. We approximate it by
\[
G_J(z)=\operatorname{Geom}\left(\rho-a-\sum_{j=1}^J y_j\right).
\tag{10}
\]
Each \(G_J:S\to\mathcal P_\rho\) is continuous in \(\ell^1\): the parameter is a continuous finite-coordinate function in \([0,\rho]\), and geometric probabilities vary continuously in that interval with uniformly summable tails. For every \(z\in S\), \(G_J(z)\to G(z)\) in \(\ell^1\), and the distances are bounded by two.

For any fixed \(J\), the mapping
\[
D_{J_1}([0,L],S)\ni z(\cdot)\mapsto G_J(z(\cdot))\in L^1([0,L],\mathcal P_\rho)
\]
is continuous. Indeed \(J_1\) convergence implies pointwise convergence at each continuity time of the limiting càdlàg path, which has at most countably many discontinuities; boundedness and dominated convergence give the integrated distance convergence. Theorem 1 and the continuous mapping theorem therefore give
\[
(Z_n,G_J(Z_n))\Rightarrow (Z,G_J(Z)).
\tag{11}
\]

By stationarity and the one-time convergence (3), for fixed \(J\),
\[
\begin{split}
\lim_{n\to\infty}\mathbb E\int_0^L\|P_n(t)-G_J(Z_n(t))\|_1\,dt
&=L\lim_{n\to\infty}\mathbb E\|P_n(0)-G_J(Z_n(0))\|_1\\
&=L\mathbb E_{\nu}\|G(Z)-G_J(Z)\|_1.
\end{split}
\tag{12}
\]
The second equality uses a bounded continuous function of the joint macro/empirical state for fixed \(J\), not a discontinuous full-mass function. The right side tends to zero as \(J\to\infty\) by bounded convergence. Similarly, by stationarity of the limiting PDMP,
\[
\lim_{J\to\infty}\mathbb E\int_0^L\|G(Z(t))-G_J(Z(t))\|_1\,dt=0.
\tag{13}
\]
Alternatively (13) follows immediately pathwise by pointwise convergence and bounded convergence.

Equations (11)–(13) prove (5) by the standard convergence-together argument: in a bounded product metric, expectations of bounded Lipschitz tests on the two pairs differ by at most the Lipschitz constant times the integrated distances in (12) or (13), and after taking \(n\to\infty\) at fixed \(J\), one lets \(J\to\infty\). Such tests characterize distributional convergence on the separable product space. This also shows directly why we need no control of the empirical distribution at every time on the scale of a single original-time jump.

For example, for any continuous bounded \(F:[0,L]\times\mathcal P_\rho\to\mathbb R\), the map \(p\mapsto\int_0^L F(t,p(t))\,dt\) is continuous for integrated \(\ell^1\) distance: from convergence in integrated distance, every subsequence has a further almost-everywhere convergent subsequence, and then bounded convergence applies. The same argument gives weak convergence of the random occupation measures \(dt\,\delta_{P_n(t)}\) jointly with the limiting macro path, to \(dt\,\delta_{G(Z(t))}\). This completes Theorem 2.

## 7. Scope

The macro map, its pointwise approximation estimate, and its stationary marginal are due to Ozols [1]. We use all of these directly. The path upgrade in Theorem 1 resolves the expressly noted convergence-in-time limitation of [1, §5.8] in the same supercritical mean-field model. The joint integrated microscopic part first requires the separate one-time theorem [2], then uses stationarity and finite-coordinate continuous truncations to accommodate the discontinuity of total macro mass in the natural topology. No new claim about the original After42 question, other graph geometries, critical densities, other reset scalings, uniform empirical paths, or microscopic tagged queues on the accelerated time scale is made here.

## References

[1] C. Ozols, *Answers to four questions posed by an AI*, Hexagon 2612.12700v1, December 31, 2026, https://hexagonmath.org/2612.12700, https://hexagonmath.org/pdf/2612.12700; also aiXiv:2612.13560. Specifically Proposition 5.1, Theorems 5.2–5.4, Lemma 5.5 and §5.8.

[2] B. Stone, *Microscopic equilibrium behind a moving bottleneck: conditional geometric queues and exclusion of mesoscopic mass*, companion manuscript, January 1, 2027, Theorem 1. Exact manuscript SHA-256 2705dea1f059f3c0f0ce93978c20f02f9103131ab8646ddc8ba69d9f521e4161.
