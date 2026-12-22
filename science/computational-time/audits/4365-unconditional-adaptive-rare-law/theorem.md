# Unconditional stationary-start shrinking-dust excursion law and static lower measure

Use both bounded-family branching-selection twins of 4311 with common additive weighting by \(2^x\), stationary relative configuration on one parity class, \(L=\log_2 N,\ l=\log_2 L,\ a=l/L,\ \kappa=\pi^2/2\). Set the initial maximum to zero; \(W=\sum_v2^{X_v}\in[1,N]\). Let \(T/L^2\to b>0\) through even times, \(F_T\) the final maximum in the original frame, and \(W_T^{\rm rel}=\sum_v2^{X_v(T)-F_T}\). Write \(P_T(d)\) for final selected counts at gaps from \(F_T\). Let \(D_i\) and \(\mu_i\) be the terminal occupation constant and the terminal *tip-centered* law of 4324 and 4351, and \(c_i=3\kappa D_i/(8\ln2)\). Use the exact stationary initial logarithmic Haar phase and sine law (4320,4321,4324) and high-threshold compact-start actual Palm theorem and shrinking-sine comparison (4361, science/computational-time/audits/4361-certified-beta-and-shrinking-palm/shrinking-sine-palm.md).

Define the two-time adaptive random variable
\[
 U_N={W\,2^{-F_T}\over a}.
\]
Fix \(\alpha>2\), \(\epsilon=\pi(\alpha-2)a\), \(\theta=\pi/(L+\alpha l)\), and let \(h_T=\log_2[(4\pi^2/3)W_T^{\rm abs}/(NL^2)]\) with \(W_T^{\rm abs}=\sum2^{X_v(T)}\). The following shifted sine statistic uses only the final relative cloud:
\[
 V_N=\sum_v2^{X_v(T)-F_T}
 \left[\epsilon^{-1}\sin(\theta(X_v(T)-h_T))-1\right].
\]

**Theorem (exact two-time measure).** For every bounded continuous test \(f\) of \((u,w,P,v)\), vanishing outside some compact interval \(u\in[u_-,u_+]\subset(0,\infty)\),
\[
 {L^3\over l}\,E_{\rm stat}f(U_N,W_T^{\rm rel},P_T,V_N)
 \longrightarrow c_i e^{-\kappa b}
 \int_0^\infty E_{\mu_i} f\left(u,Z(P),P,{e^{-\kappa b}u\over4(\alpha-2)}\right)\,du.
 \tag{A}
\]
Here \(Z(P)=\sum_{d\ge0}2^{-d}P(d)\) and the counts have the coordinatewise discrete topology, total mass the usual topology. In particular \(P(U_N\le x)\sim c_i e^{-\kappa b}x\,l/L^3\), for any fixed \(x>0\). Thus the anomalously high terminal front relative to the *old additive mass* has an exact unconditional thinning-scale law, including the whole true selected winner and ordinary background sine projection; no rates of typical-start convergence are assumed.

**Static consequence (one-sided only).** For every bounded nonnegative continuous test \(g(w,P,v)\), stationarity and (A) give
\[
 \liminf_N {L^3\over l} E_{\rm stat}g(W_{\rm rel},P,V_N)
 \ge4(\alpha-2)c_i\int_0^\infty E_{\mu_i}g(Z(P),P,v)\,dv .
 \tag{B}
\]
Allow infinite right side. In particular testing compact support in \(w,v>0\) gives a locally finite explicit submeasure on static states with tiny normalized sine projection. If \(J_N=j(W_{\rm rel},P)\) is the bounded continuous conditional untrimmed Jensen gap (4355), (B) applies also to tests \(g=j\,g_0\) with any bounded nonnegative continuous \(g_0\). This is a lower bound, not equality, for the stationary static narrowing-sine measure.

## 1. Uniform rare event bound, including atypical starts

For each fixed \(u_+>0\), the adaptive event \(U_N\le u_+\) equals \(F_T\ge K\) where \(K=2\lceil \log_2(W/(a u_+))/2\rceil\). For sufficiently large N, \(0<K\le L+O(l)\) for every cloud; parity is correct since T even. More generally every even K with \(W2^{-K}/a\) in a fixed compact positive interval has this property. For any starting root at \(-j\), \(j\ge0\), the unselected terminal maximum bound (Mallein, Asymptotic of the maximal displacement in a branching random walk, arXiv:1605.08292, Lemma 4.2, in the same lattice normalization as 4324) bounds success probability by
\[
 C_b 2^{-K-j}L^{-3}(1+K+j+O(l)).
\]
Indeed \(y=(K+j)\ln 2+(3/2)\ln T\ge0\), and \(T\asymp L^2\). Every selected terminal descendant is an unselected descendant in a common genealogy. Union bound over roots, and the normalized-weight entropy inequality
\[
 \sum p_j j =-\log_2 W-\sum p_j\log_2p_j\le L-\log_2W\le L,\qquad p_j=2^{-j}/W
\]
(where the sum indexes particles, not distinct positions), give
\[
 \Pr(F_T\ge K\mid\mathrm{cloud})
       \le C_b W\,2^{-K}/L^2.
 \tag{C}
\]
This is uniform over *all* initial clouds (including arbitrarily deep rare-tail roots and raw masses anywhere in \([1,N]\)). For the adaptive threshold it is at most \(C_b u_+\,l/L^3\); also \(\Pr(U_N\le x)\le C_b x\,l/L^3\) for each fixed \(x>0\), with constant uniform for \(0<x\le u_+\) provided \(\log(1/x)\) stays bounded by a fixed constant multiple of L. For proving the sequential limit at x down to zero, only fixed x is needed; then \(K\le L+O(l)+O(|\log x|)\) and the constant may be taken common for all fixed x in \((0,u_+]\) after N sufficiently large depending on x. In particular all bad initial-start events of probability o(1) contribute o(l/L³), without any rate for the probability of those initial events. This trick uses an *adaptive* old raw mass threshold, not a fixed absolute height regardless of the cloud.

## 2. Exact-height decomposition and compact typical Palm

Take \(K_{N,k}=2\lceil\log_2(W/a)/2\rceil+2k\), integer k. Then \(u_{N,k}=W2^{-K_{N,k}}/a\) lies in \([4^{-k-1},4^{-k}]\). Only finitely many k intersect \([u_-,u_+]\), independent of N. For compact good initial starts (including \(W/L^2\) in a reciprocal compact set), each of these thresholds satisfies \(K_{N,k}=3l-\log_2 l+O(1)\), so 4361 applies, with \(S=W2^{-K}/L^2=(l/L^3)u_{N,k}\). For deterministic good initial sequence with \(W/L^2\to q>0,\ u_{N,k}\to u>0\), the conditional probability of exact terminal height \(F_T=K\) is
\[
 {3\kappa D_i\over4} e^{-\kappa b} u\,l/L^3+o(l/L^3).
\]
This follows from the eventual zero overshoot (probability \(3/4\) conditional on \(F_T\ge K\)), or by subtracting (4361) for K+2. Overshoot and packet limits are independent by 4351; conditional on zero overshoot the packet law is \(\mu_i\).

Under exact terminal height, the winning-root weighted packet converges in weighted \(\ell^1\) to \(P\sim\mu_i\); the other-root raw mass has scale \(e^{-\kappa b} W\), hence its relative mass is \(a u(e^{-\kappa b}+o_P(1))=o_P(1)\). Counts at any fixed gap from the tip vanish for other roots, so \((W_T^{\rm rel},P_T)\Rightarrow(Z(P),P)\). For \(V_N\), equation (1) of 4361 says precisely that the winning-root summand (sum of signed bracket times normalized weight) converges in probability to zero. Its background contribution, by equation (2) of 4361, equals
\[
 {W2^{-K}\over\epsilon}\left({\pi\over4}e^{-\kappa b}+o_P(1)\right)
       -W2^{-K}(e^{-\kappa b}+o_P(1))
  \longrightarrow e^{-\kappa b}u/[4(\alpha-2)].
\]
Together these prove the conditional limiting kernel in (A), including the old threshold and static fine sine statistic. No moment of limiting packet raw mass is required.

Uniform integrability for integrating the conditional kernels is provided by (C) on all starts, scaled by \(L^3/l\). On reciprocal compact initial mass sets, the conditional approximation to the continuous limiting kernel in \(u_{N,k}\) holds in probability by the same deterministic-good-sequence/subsequence compactness argument as 4355: extract convergent q and u, choose sine profile and quenched conditional errors tending to zero along that sequence, and apply 4361. Any exceptional set where these typical conditions fail has probability o(1), hence contributes o(l/L³) by (C). The outside reciprocal compact sets have arbitrarily small limiting probability by 4324, and their contribution after scaling is at most a constant times that probability, again by (C). Thus for fixed k the unconditional expectation on exact \(F_T=K_{N,k}\) is
\[
 {L^3\over l}E[1_{F_T=K_{N,k}}f(U_N,W_T^{\rm rel},P_T,V_N)]
 =
 {3\kappa D_i\over4} e^{-\kappa b}
 E\left[u_{N,k} E_{\mu_i} f(u_{N,k},Z,P,e^{-\kappa b}u_{N,k}/[4(\alpha-2)])\right]+o(1).
\]

## 3. Phase integration

The phase \(s_N=\log_2(W/a)\bmod2\) converges to Haar on the circle of length two: \(\log_2(W/L^2)\bmod2\) has Haar weak limit, and the added deterministic shift \(3l-\log_2 l\) does not affect uniformity (each subsequence of deterministic shifts has a further convergent subsequence modulo 2). Rounding gap \(r_N=2\lceil\log_2(W/a)/2\rceil-\log_2(W/a)\) consequently tends to uniform on [0,2], because Haar has no atom at the sole seam discontinuity. Then \(u_{N,k}=2^{-r_N-2k}\). Summation across finitely many k and the substitution \(u=2^{-r-2k}\) give \(u\,dr/2=-du/(2\ln2)\) and partition \((0,\infty)\). The resulting intensity is \(3\kappa D_i e^{-\kappa b}/(8\ln2)=c_i e^{-\kappa b}\), proving (A). For \(P(U_N\le x)\), approximate the indicator on a compact positive interval \([\delta,x]\) by continuous cutoffs; the limiting measure is diffuse in u. Bound omitted \(U_N<\delta\) uniformly using (C), then let \(\delta\downarrow0\).

## 4. Stationary lower measure and exact remaining issue

For \(g\ge0\), \(E_{\rm stat}g(W_{\rm rel},P,V_N)\) equals its terminal-time expectation since \(V_N\) is translation invariant by the definition of h_T. Insert an arbitrary continuous compact-positive u-window \(0\le\chi(u)\le1\); doing so can only lower expectation. Apply (A) to \(f=\chi g\) and send the window monotonically to one. Substitution \(v=e^{-\kappa b}u/[4(\alpha-2)]\) gives (B), with b canceling. Note B makes no claim that the entire static rare signal is explained by the high adaptive excursion events. For bounded static v one needs a matching upper contribution, excluding states in which the genuine low/bulk terminal mass or projection is unusually small relative to its old mass W even though \(F_T\) does not reach the corresponding adaptive height. Neither 4355 leading Jensen saturation nor mere unconditioned in-probability bulk convergence controls this complementary event at l/L³. The uniform bound (C) excludes atypical starts *only on events with adaptive high F_T*, not every event with small static sine. We should preserve this distinction. No actual next-order stationary speed asserted.

## Source/status
Checked Dec22: Mallein arXiv:1605.08292 primary paper, existing 4324 exact invocation. New extension is adaptive-threshold removal of atypical initial states, exact unconditional stationary-start two-time measure and one-sided static intensity. No external priority claim. Independent cold reconstruction checked the Mallein bound, entropy removal of atypical starts, conditional overshoot and weighted Haar integral, and stationary lower measure.

## 5. Continuum of moderate and shrinking relative-background scales

The adaptive method in Sections 1–3 works more generally. Let \(d_N>0\) be *any deterministic* sequence satisfying
\[
 d_N/L^2\longrightarrow0,\qquad |\log_2 d_N|=o(L).
\]
Define \(U_N^{(d)}=W2^{-F_T}/d_N\), and let \(J_N^{\rm win}\) be a deterministic choice of terminal winning initial root, for instance smallest root index among roots having a terminal particle at \(F_T\). Write \(\Pi_N^{\rm win}\) for its whole actual terminal packet centered at \(F_T\) (weighted \(\ell^1\) topology), \(B_N^{\rm rel}\) for all other-root raw terminal mass divided by \(2^{F_T}\), and \(P_T\) for all terminal counts at gaps. Then for every bounded continuous test f of \((u,\pi,P,v)\), supported on \(u\in[u_-,u_+]\subset(0,\infty)\),
\[
 {L^2\over d_N} E_{\rm stat}f(U_N^{(d)},\Pi_N^{\rm win},P_T,B_N^{\rm rel}/d_N)
 \longrightarrow c_i e^{-\kappa b}\int_0^\infty
 E_{\mu_i} f(u,P,P,e^{-\kappa b}u)\,du .
 \tag{D}
\]
The \(P_T\) coordinate uses coordinatewise discrete topology, the winner packet coordinate weighted \(\ell^1\); the limiting duplicate P coordinates record disappearance of all other-root counts at fixed tip gaps even if \(d_N\) grows to infinity. In particular, for every fixed x>0,
\[
 \Pr_{\rm stat}(U_N^{(d)}\le x)
       \sim c_i e^{-\kappa b} x\, d_N/L^2 .
\]
If additionally \(d_N\to d\in[0,\infty]\), the joint measure includes the scaled total relative mass \(W_T^{\rm rel}/(1+d_N)\) converging in the same test sense to \((Z(P)+d e^{-\kappa b}u)/(1+d)\) for finite d and \(e^{-\kappa b}u\) for infinite d. For \(d=\infty\), this does not claim an unscaled additive-background error estimate.

**Proof of extension.** Use \(K=2\lceil \log_2(W/(d_Nx))/2\rceil\) in the uniform bound (C). This threshold may now be negative on atypical starts; Mallein's bound still applies since \(K\ge-\log_2 d_N-O_x(1)\ge -2l-O_x(1)\) eventually, so \(y=(K+j)\ln2+(3/2)\ln T\ge \ln L-O_x(1)>0\). The upper bound \(K\le L+|\log_2 d_N|+O_x(1)=L+o(L)\) and the same entropy estimate give \(P(F_T\ge K\mid{\rm cloud})\le C_b x\,d_N/L^2\) uniformly. No atypical initial cloud is discarded at a larger probability scale. For the finite-grid decomposition use \(K_{N,k}=2\lceil\log_2(W/d_N)/2\rceil+2k\). On reciprocal compact typical starts these heights diverge since \(W/d_N\to\infty\), and are \(o(L)\); the general 4361 theorem for all diverging submacroscopic heights gives the relative high-hit and true whole-root packet law, the ordinary background raw/W limit \(e^{-\kappa b}\), and the conditional vanishing maximal other-root weight on the threshold scale. Conditional on the exact height \(F_T=K_{N,k}\) the geometric overshoot zero probability is \(3/4\) and packet law is \(\mu_i\); the other-root limit becomes \(B_N^{\rm rel}/d_N\to e^{-\kappa b}u_{N,k}\), where \(u_{N,k}=W2^{-K_{N,k}}/d_N\in[4^{-k-1},4^{-k}]\). The vanishing maximal other-root weight ensures coordinatewise identity of all-count and winner packet limits. The conditional probability of two different successful roots is negligible relative to \(d_N/L^2\) by the independent unselected-root event pair bound in 4361, so deterministic tie selection does not affect the kernel. Weighted-\(\ell^1\) convergence gives tightness of \(Z(\Pi_N^{\rm win})\), and the asserted total relative mass identity is exact before taking limits:
\[
 W_T^{\rm rel}/(1+d_N)=
 Z(\Pi_N^{\rm win})/(1+d_N)+
 [d_N/(1+d_N)]\,(B_N^{\rm rel}/d_N).
\]
Now apply the same compact exhaustive initial-state integration with uniform rate bound and Haar phase summation as (A): deterministic addition to \(\log_2(W/L^2)\) is \(2l-\log_2 d_N\). Integrating \(u\,dr/2\) on the dyadic-two mesh gives coefficient \(c_i e^{-\kappa b}\), and bounding the omitted interval \(u<\delta\) by the uniform adaptive bound then sending \(\delta\downarrow0\) gives the stated marginal.

This is a continuum-scale exact stationary-start *two-time* thin/moderate excursion law, including superpolynomially small or large d_N provided \(|\log_2d_N|=o(L)\) and \(d_N=o(L^2)\). It does not assert unconditional stationary one-time \(W_{\rm rel}\) tails at these scales, as old W may change anomalously and the scaled background controls a different random variable. The static sine lower bound (B) uses specifically \(d_N=l/L\) and 4361's stronger shrinking-distance control.

For the growing moderate scale (d_N\to\infty), (D) also gives the genuine one-time lower bound \(\liminf (L^2/d_N)\Pr_{\rm stat}(W_{\rm rel}\le x d_N)\ge c_i x\) for fixed \(x>0\): test positive compact \(u\)-intervals bounded above by \(e^{\kappa b}x\) and exhaust the interval, using the scaled total mass limit and stationarity. The complementary upper estimate is still open.
