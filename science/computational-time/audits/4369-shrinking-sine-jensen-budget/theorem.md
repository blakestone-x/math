# Unregularized shrinking-sine reproduction Jensen lower budget

Dec 22. Use twins 4311, bounded width speed theorem 4285, exact terminal entropy theorem 4355, shrinking-sine comparison 4361, and unconditional adaptive rare law 4365. The following proves a sharp natural lower candidate for global near-critical sine reproduction loss, together with the necessary positive total frame-and-trim correction. It does not yet prove equality of static shrinking measure or next-order speed.

Let \(L=\log_2N,\ l=\log_2 L,\ a=l/L,\ \kappa=\pi^2/2,\ \alpha>2,\ \epsilon=\pi(\alpha-2)a,\ \theta=\pi/(L+\alpha l),\ \lambda=\cos\theta\). Work in physical raw coordinates \(2^x\), \(W=\sum2^x,\ h=\log_2[W/(NL^2)]\); constant bounded additive shift in h makes no difference. At a stationary cloud define
\[
 S=\sum_v2^{X_v}\sin(\theta(X_v-h)), \qquad G=S/W.
\]
Use \(S_U\) for the untrimmed one-generation candidate raw sine in the same old frame h, \(S_T\) for the true selected next raw sine still in old h, and \(S'\) for its sine in the recomputed current mass frame \(h'\). Then for all sufficiently large N all four projections are positive on every configuration and every offspring outcome. Define
\[
 J_s=-E[\log(S_U/(\lambda S))\mid\text{cloud}]\ge0 .
\]
The average obeys the rigorous lower bound
\[
 \liminf_{N\to\infty}{L^3\over l}E_{\rm stat}J_s
       \ \ge\ 2\kappa(\alpha-2).
 \tag{1}
\]
The combined frame-plus-trim logarithmic correction has a necessary strictly positive lower budget:
\[
 \liminf_{N\to\infty}{L^3\over l}E_{\rm stat}
       \left[\log(S_T/S_U)+\log(S'/S_T)\right]\ge 2\kappa.
 \tag{2}
\]
In particular one cannot drop both terms at fine scale, even though they vanish at leading \(L^{-2}\) scale. The lower constants are independent of model. No upper bound matching (1) or (2) is claimed.

## 1. Deterministic positivity and bounded candidate ratios

For any cloud, \(X\le\log_2W=h+L+2l\), and the total normalized weight of \(X<h+l\) is at most \(N2^{h+l}/W=1/L\). On the remaining weighted mass, the angle \(\theta(X-h)\) lies in \([\theta l,\pi-\theta(\alpha-2)l]\); its sine is at least \(c_\alpha a>0\). The normalized absolute negative contribution from \(X<h\) is bounded by \(N2^h/W=L^{-2}\). Consequently \(G\ge c'_\alpha a\) for all large N, as well as \(G\le1\).

Each parent has raw marked mass multiplier in \([1/2,4]\). Shifting its descendants' angles by at most \(\theta\) changes numerator, measured relative to that parent's raw mass, by at most \(4\theta\). Therefore \(S_U/W\) is between \((1/2)G-C L^{-2}-4\theta\) and \(4G+C L^{-2}+4\theta\). Since \(G\ge c'_\alpha a\) and \(\theta/a=O(1/l)\), the conditional ratio \(S_U/(\lambda S)\) lies in a fixed compact positive interval. Many-to-one gives \(E S_U=\lambda S\) exactly conditional on cloud; Jensen proves \(J_s\ge0\) and the logarithm is uniformly bounded. For the selected raw mass ratio \(R=W'/W\in[1/2,4]\), the lower bound follows by each parent having ≥one child at displacement at least −1 and selection choosing the top N, the upper bound from all untrimmed candidates. Thus \(|h'-h|\le 2\) and \(|S_T-S'|\le2\theta W'\), while \(S'\ge c'_\alpha a W'\) by the same deterministic argument. Both \(S'\) and \(S_T\) are positive, and all logged ratios in (2) are well-defined and integrable. Each step has bounded raw mass-log increment and \(G\in[c'_\alpha a,1]\).

## 2. Adaptive rare-event transfer for fresh sine reproduction

Start stationarity at generation zero, tip zero, old raw mass \(W_0\). Fix even \(T/L^2\to b>0\) and even adaptive thresholds \(K_k=2\lceil\log_2(W_0/a)/2\rceil+2k\), \(u_k=W_0 2^{-K_k}/a\). Restrict k to finitely many and work first on compact typical initial starts. The actual selected terminal Palm theorem gives conditional on exact terminal height \(F_T=K_k\) the weighted entire winning-root packet \(P\to\mu_i\), independent of zero overshoot, and other-root raw mass/W0→\(e^{-\kappa b}\). The full sine law 4361 gives
\[
 S/(\epsilon 2^{F_T}) \ \Rightarrow\ A+v,\qquad
 A=Z(P),\quad v=e^{-\kappa b}u/[4(\alpha-2)],
\]
along \(u_k\to u>0\). Here S is now the generation-T old sine (own mass center at T). In fact the winning-root weighted absolute error \(\sum_{d}2^{-d}P_N(d)|\sin(\theta(\cdot-h_T))/\epsilon-1|\to0\) in conditional probability. This follows verbatim from 4361's short marked subtree where the ratio tends uniformly to one and its omitted-siblings estimates (raw mass and first absolute distance divided by l). In particular replacing each winner's weight by its sine-weight/ε incurs o_P(1) in weighted \(\ell^1\), even for bounded fresh random multipliers.

For the other-root background we need that no *individual* particle has macroscopic weight relative to \(W_0\), not just relative to \(2^{F_T}\). This stricter statement follows by independent unrestricted-root event charging. For an arbitrary fixed \(\eta>0\) take even \(K' = 2\lceil \log_2(\eta W_0)/2\rceil\) (round down instead if needed to cover strict threshold \(\eta W_0\)). By Mallein's direct terminal bound, summed over all initial roots, the unrestricted terminal hit probability at \(K'\) is \(O_{b,\eta}(L^{-2})\) on reciprocal compact starts; indeed \(K'=2l+O_\eta(1)\) and the bound of 4365 gives \(C_b W_0 2^{-K'}/L^2\). For each possible winning initial root j, its unrestricted terminal event at K is necessary; the event that any other initial root reaches K' is independent of it. Summing across j, the joint probability is bounded by \(O_{b,\eta}(L^{-2})\sum_jP(E_j)=O_{b,\eta}(L^{-2}S_{\rm rare})\), where \(S_{\rm rare}=W_0 2^{-K}/L^2\) and the direct terminal bound also gives \(\sum_jP(E_j)=O(S_{\rm rare})\). Divide by the exact-height event probability asymptotically positive times \(S_{\rm rare}\). This proves conditional other-root maximal individual weight/W0→0. Every selected candidate is a subset of the relevant unrestricted genealogies, so no assumption about automatic label retention enters this bound.

Conditional on actual terminal cloud and its root labels, fresh families are independent. Their expected sine numerator in old frame is exactly λ times the current numerator. For other-root candidates, variance of centered fresh sine divided by \(W_0^2\) is bounded by a constant times other-root maximum individual weight/W0 times other-root raw mass/W0; hence tends to zero in conditional probability. The raw ratio is tight by Palm transfer. Chebyshev with truncation on product-variance bound therefore gives background candidate sine/W0→\((\pi/4)e^{-\kappa b}\), the same limit as old background. Thus its contribution on ε\(2^F\) scale tends to v.

For winning-root candidates, fresh reproduction gives each raw packet particle a mark \(Y\in[1/2,4]\) with mean one. The extra sine angle change per child is \(O(\theta)\), which after dividing by ε and multiplying by tight packet total is \(O_P(\theta/\epsilon)=o_P(1)\). The absolute weighted-distance estimate above handles the previous sine-weight deviation even after bounded random marks. The marked packet converges jointly with the old packet to \((P,\widetilde A)\), \(\widetilde A=\sum_{d,\ell\le P(d)}2^{-d}Y_{d,\ell}\), with conditional independent marks. Standard finite-depth truncation in weighted \(\ell^1\) justifies this (the marks are uniformly bounded). On the conditional exact-height event we therefore have
\[
 (S/(\epsilon2^F), S_U/(\epsilon2^F))
   \Rightarrow (A+v,\widetilde A+v).
\]
Since \(\lambda\to1\) and the logged ratio lies in a fixed compact positive interval, conditional expectation of the negative log ratio converges to
\[
 j(P,v)=\ln(A+v)- E_Y\ln(\widetilde A+v)\ge0 .
\]
Conditioning on labels at time T only affects the old cloud; tower property means that the conditional average is exactly \(E[J_s(C_T)\mid F_T=K]\). No external moment of A is used.

## 3. Integrate and saturate lower intensity

The uniform adaptive bound of 4365 lets one integrate the preceding conditional limit across reciprocal compact typical initial starts, then remove all exceptional starts at the rare scale (the logged ratio is uniformly bounded and \(J_s\ge0\)). On each exact height, scaled intensity tends to \((3\kappa D_i/4)e^{-\kappa b}u\) as before. Haar phase in \(\log_2(W_0/a)\bmod2\) and finite exact-height windows give the lower bound for any testing window in u, then exhaust positive u by monotone nonnegative lower bounds. By stationarity of the terminal cloud,
\[
 \liminf (L^2/a) E J_s \ge c_i e^{-\kappa b}
       \int_0^\infty E_{\mu_i}j\!\left(P,{e^{-\kappa b}u\over4(\alpha-2)}\right)du
   =4(\alpha-2)c_i\int_0^\infty E_{\mu_i}j(P,v)\,dv.
\]
The terminal entropy normalization 4355 says \(\int_0^\infty E_{\mu_i}j(P,v)dv=4\ln2/(3D_i)\). Since \(c_i=3\kappa D_i/(8\ln 2)\), this proves (1).

## 4. Exact one-generation log identity

Because \(\ln S' -\ln S=\ln(W'/W)+\ln G'-\ln G\), stationarity of G and raw mass speed gives \(E[\ln S'-\ln S]=v_N\). Telescoping through S_U and S_T and taking conditional expectations yields
\[
 v_N=\ln\lambda-E J_s+
 E\left[\ln(S_T/S_U)+\ln(S'/S_T)\right].
\]
In physical natural-log units the bounded third-order width theorem 4285 gives \(v_N=-\kappa/L^2+6\kappa l/L^3+o(l/L^3)\) while \(\ln\lambda=-\kappa/L^2+2\kappa\alpha l/L^3+o(l/L^3)\). Combine with (1) to obtain (2), independent of α. This is not an equality for either term individually.

## 5. Why a matching upper bound requires new information

The formal intermediate-dust calculation predicts the precise compensating positive coefficient \(2\kappa\) in (2). On bounded tip mass A, diffuse old background raw B, and B≫a, raw sine amplitude approximately \((\pi/4)B+\epsilon A\). Its fresh moving-center correction to first order in θ is approximately
\[
 {\theta\over\ln2} E_Y
 \left[{\widetilde A\ln((\widetilde A+B)/(A+B))\over (\pi/4)B+\epsilon\widetilde A}\right].
\]
On \(a\ll B\ll1\) this behaves like \(\theta H(P)/[(\pi/4)B\ln2]\), where \(H=E\widetilde A\ln\widetilde A-A\ln A\). With nominal rare measure \(c_i dB\,\mu_i/L^2\), integration from a to fixed gives \(c_i E H\,(\theta/(\pi/4))\log_2(1/a)/L^2\sim2\kappa a/L^2\). This heuristic explains coefficient exactly and suggests saturation of (1), but the integral ranges over *intermediate* dust scales beyond the fixed-B leading rare measure and static shrinking-dust law is one-sided only. Additionally the trim logarithm upper bound based on deterministic negative-sine tails is only \(C L^{-3} E(1/G)\); the current quantitative inverse padded projection bound does not give \(E(1/G)=o(l)\), and no rate yet establishes a negligible trim gain on the anomalous small-projection states. Thus neither the movement integral nor trim can presently be bounded above by the required budget with existing ingredients. The exact lower budget (1),(2) records the obstruction without claiming saturation.

Source status: uses published repo 4285/4355/4361/4365; Mallein arXiv:1605.08292 terminal bound already verified for these bounded lattice laws. New consequence concerns actual selected unregularized near-critical sine, not external priority. No claim of external priority. Independent reconstruction checked deterministic projection positivity, uniformly bounded fresh mark ratio, independent-root charge at height near log₂W, weighted packet absolute-error transfer, entropy normalization, and the log identity.