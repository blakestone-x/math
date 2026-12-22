# Exact L^-3 candidate log-motion variation for nonlinear periodic mass centers

Dec22. Use deepest static/entropy saturation and exact narrow log-Jensen coefficient in [4376](../4376-exact-shrinking-static-law/theorem.md), particularly UI \(\{L^2r/G_n\}\), and weighted P2 tail (19) of positive-log-projection §8. Fix α>2, \(\theta=\pi/(L+\alpha l)\), \(a=l/L\), linear \(h(W)=\log_2(C_0 W/(NL^2))\), \(C_0=4\pi^2/3\). Let \(g:\mathbb R\to\mathbb R\) be any fixed period-one Lipschitz real function (canonical continuous piecewise-smooth offset included). Define nonlinear center \(h_g(W)=h(W)+g(h(W))\). All uncut actual sine projections in either frame at candidate/selected positions are strictly positive, compact-ratio relative old sine by bounded g and floor ca (bounded shift adds O(θ)=o(a)). Denote projected Jensen gap, candidate log center motion and moving trim corrections for linear by \(D,M,Q\), nonlinear by \(D_g,M_g,Q_g\), with exact identity as before.

Write \(\varphi_N=\log_2[C_0/(NL^2)]\bmod1\). Along any subsequence \(\varphi_N\to\varphi\) on the phase circle, define
\[
\mathcal C_g(\varphi)=4c_i E_{\mu_i}[H(P)g(\varphi+\log_2 A)],\quad
\bar g=\int_0^1g(u)du,
\]
where terminal packet mass \(A=Z(P)\), entropy H(P), and \(c_i E H=\kappa/2\). Then actual finite-order variations are
\[
\boxed{\begin{aligned}
 L^3(E D_g-E D)&\longrightarrow \mathcal C_g(\varphi),\\
 L^3(E Q_g-E Q)&\longrightarrow -2\kappa\bar g,\\
 L^3(E M_g-E M)&\longrightarrow \mathcal C_g(\varphi)-2\kappa\bar g.
\end{aligned}}\tag{1}
\]
This concerns logarithmic projection (not the normalized sine rotation of 4359/4364), and applies to the **canonical** offset \(g(u)=5/3-2\,2^{-\{u\}}-\{u\}\), continuous across integers. The old packet phase entropy \(E[H(P)g(\varphi+\log_2 A)]\) is not replaced by Haar without proof; earlier phase-neutrality theorem concerns a different Peano entropy phase. The corrections cancel in exact speed identity. They don't alone determine absolute speed coefficient.

## 1. Exact phase-offset projection identity

Let \(\phi=h(W)\) in current state, raw candidate ratio U, raw selected ratio R, corresponding linear own phases \(\phi_U=h(WU),\phi_R=h(WR)\). Denote current normalized linear sine/cos by G,C and quotient \(q=C/G\); candidate linear old-frame sine/cos numerator divided by old W by \(S_U,C_U\) and quotient \(q_U=C_U/S_U\); selected fixed-old-frame similarly \(q_T\); candidate and selected own-linear-center quotients by \(q_U^{own},q_R^{own}\). All denominator sine numerators in W units ≥cG and ≤CG; \(|q|,|q_U|,|q_T|,|q_U^{own}|,|q_R^{own}|\le C/G\), \(G\ge ca\).

For any phase φ and ratio q in this range the exact logarithmic ratio of shifted to linear sine sums is
\[
\delta_g(\phi,q)=\log[\cos(\theta g(\phi))-q\sin(\theta g(\phi))].
\]
Thus, with E always stationary and conditional fresh expectation included as needed,
\[
\begin{aligned}
E D_g-E D &= E[\delta_g(\phi,q)-\delta_g(\phi,q_U)],\\
E Q_g-E Q &= E[\delta_g(\phi_U,q_U^{own})-\delta_g(\phi_R,q_R^{own})],\\
E M_g-E M &= E[\delta_g(\phi_U,q_U^{own})-\delta_g(\phi,q_U)].
\end{aligned}
\tag{2}
\]
Stationarity implies \(E\delta_g(\phi_R,q_R^{own})=E\delta_g(\phi,q)\), since g has period1 and integer translations preserve phase. This agrees exactly with last variation being sum of first two. Crucially (2) does not require differentiating g across its nondifferentiable points or expanding a nonlinear center shift in isolation.

Write
\(\delta_g(\phi,q)=-\theta g(\phi)q+\mathcal E(g(\phi),q)\).
For any bounded real b and q of indicated size, denominator \(1+O(\theta/G)=1+O(1/l)\). Elementary derivatives with respect to scalar b and q give
\[
|\partial_q\mathcal E|\le C\theta^2/G,\quad
|\partial_q^2\mathcal E|\le C\theta^2,\quad
|\partial_b\mathcal E|\le C\theta^2/G^2 .
\tag{3}
\]
For example the last is exactly \(-\theta(1+q^2)\sin(\theta b)/[\cos(\theta b)-q\sin(\theta b)]\). Uniformity holds along all interpolation segments between phase values and q values used here. This proves the needed small remainder difference even when absolute remainder may be bigger.

## 2. Conditional candidate ratio drift, deepest saturation

Let \(\lambda=\cos\theta\); conditional means \(E S_U=\lambda G,\ E C_U=\lambda C\). For moderately high parent x≥log₂W−K l with fixed K large, sine of either child is O(a); lower parents p² sum ≤L^-K. Thus \(\operatorname{Var}(S_U|cloud)\le C a^2P_2+\eta\), \(\operatorname{Var}(C_U|cloud)\le CP_2\), with η arbitrarily inverse polynomial by choosing K. From
\[
q_U-q=\frac{(C_U-\lambda C)-q(S_U-\lambda G)}{S_U}
\]
the numerator has conditional mean zero. Replace \(1/S_U\) by \(1/S_U-1/(\lambda G)\) inside conditional expectation, and apply Cauchy-Schwarz using \(S_U\asymp G\). This yields
\[
|E[q_U-q|cloud]|\le C a P_2/G^2+\eta',\quad
E[(q_U-q)^2|cloud]\le C P_2/G^2+\eta'
\tag{4}
\]
since a/G bounded, η' still arbitrarily inverse polynomial. Taylor using (3) at fixed φ and (4) bounds signed conditional expected remainder difference by \(C\theta^2 P_2/G^2+\eta''\). Weighted tail (19) gives \(E P_2/G^2=O(1/(a L^2))\), by Stieltjes integration down to deterministic floor; hence remainder o(L^-3). Thus first line of (2) equals
\[
\theta E[g(\phi)(q_U-q)]+o(L^{-3}).
\tag{5}
\]

The conditional signed statistic \(a g(\phi)E[q_U-q|cloud]\) is dominated by \(C a^2P_2/G^2+\eta\le C D+\eta\) by high-sine variance lower bound, and its fresh realization bounded (q size ≤C/a). Deepest D saturation therefore removes all states outside exhausting adaptive compact windows for this signed test. On exact terminal high events at \(a=l/L\) shrinking scale, raw relative mass \(w\to A\), non-tip ordinary raw background divided by a in tip units tends to v, whole winner packet closeness and fresh marks give with \(b=\pi(\alpha-2), c=\pi/4\)
\[
a q\Rightarrow-\frac A{bA+c v},\qquad
a q_U\Rightarrow-\frac{\widetilde A}{b\widetilde A+c v}.
\]
Phase \(\phi=h(W)\bmod1=\varphi_N+\log_2w\bmod1\), since tip integer, so g tends \(g(\varphi+\log_2A)\). Full signed mixture/saturation with intensity \(c_i\,dv\,\mu_i(dP)\) gives
\[
L^2 E[g(\phi)(q_U-q)]
\to c_i\int_0^\infty E_P\left[g(\varphi+\log_2 A)
 E_Y\left({A\over b A+c v}-{\widetilde A\over b\widetilde A+c v}\right)\right]dv .
\tag{6}
\]
This conditional integrand is nonnegative before multiplying by g, since \(t/(bt+c v)\) concave. Conditional absolute bound by \(C\operatorname{Var}(\widetilde A)/(A+v)^2\le Cj(P,v)\) follows by its second derivative \(-2bc v/(bt+c v)^3\). Thus the packet-v integral is finite. Integrating in v on [0,R] conditional on fixed packet yields
\[
c^{-1}E_Y\left[A\ln((bA+cR)/(bA))-\widetilde A\ln((b\widetilde A+cR)/(b\widetilde A))\right]\to H(P)/c
\]
as \(R\to\infty\): log R and log b terms cancel by mean, residual upper log terms vanish for fixed A. Therefore (6) equals \(c_i E[Hg(\varphi+\log_2A)]/c\). Multiply (5) by L³ and \(L\theta\to\pi\) gives first line (1).

## 3. Moving trim offset variation

Let r raw discarded fraction relative old W, and \(D_s,D_c\) discarded sine/cos numerators divided by old W, both in fixed-old linear frame. Direct ratio identity
\[
q_U-q_T=\frac{D_c S_U-C_U D_s}{S_U(S_U-D_s)}.
\]
All discarded x are ≤\(\log_2W_T-L=h(W)+2l+O(1)\) uniformly. At x≥h−Kl their sine magnitude ≤Ca, and very deep weighted sine tail exponentially in l times \(L^{-2}\) by count bound (choose K as large as needed). Hence \(|D_s|\le C a r+\eta\), \(|D_c|\le r\), giving
\[
|q_U-q_T|\le C r/G+\eta',
\]
with negligible inverse-polynomial η' after divisions. The own-center quotient map under angle shift d is \(T_d(q)=(q\cos d+\sin d)/(\cos d-q\sin d)\), with \(\partial_q T_d=1/(\cos d-q\sin d)^2=1+O(\theta/G)\) for shifts |d|≤Cθ, and \(\partial_d T_d=1+T_d(q)^2\le C/G^2\). Candidate and selected linear shifts are \(\theta\log_2 U,\theta\log_2 R\), differing by O(θr). Therefore
\[
q_U^{own}-q_R^{own}=(q_U-q_T)+O(\theta r/G^2+\eta'),
\]
and all these differences are bounded by \(Cr/G+\eta'\). Phase difference satisfies \(|g(\phi_U)-g(\phi_R)|\le Cr\) because g Lipschitz and |lnU−lnR|≤Cr.

Using UI \(L^2r/G\) and \(a/G\) bounded with convergence in probability to zero, we have \(L^2 a E[r/G^2]\to0\). Consequently the linear-own correction error above, multiplied in mean by L², tends to zero (\(\theta/a=O(1/l)\)). For the phase difference term, \(|(g(\phi_U)-g(\phi_R))q_U^{own}|\le C(r/G)|G q_U^{own}|\), with latter factor bounded and converging in ordinary probability to zero: ordinary sine→c, cosine→0, bounded fresh families with P2→0 and center shift bounded. UI therefore shows this piece has \(L^2\)-scaled expectation tending to zero.

For the remainder \(\mathcal E\) in (3), going between candidate own and selected own changes q by ≤Cr/G+η' and b=g by O(r), so mean remainder difference is bounded by \(C\theta^2 E r/G^2+\eta''=o(L^{-3})\) using the same UI. Thus second line (2) reduces to
\[
E Q_g-E Q =-\theta E[g(\phi_R)(q_U-q_T)]+o(L^{-3}).
\]
Under ordinary stationary probability, \(S_U\to c,\ C_U\to0,\ D_c/r\to1,\ D_s/r\to0\) on nonzero trim by weighted local cutoff and geometric tails of 4358, and \(r\to0\). The displayed exact ratio formula gives \((q_U-q_T)/r\to1/c\) (set arbitrary on probability-vanishing r=0). The UI bound \(|q_U-q_T|\le Cr/G+\eta'\) and (4) fixed-pad UI imply expectation convergence for the scaled term with bounded phase weight. Current phase h(W) mod1 tends Haar; conditional on this phase the limiting scaled raw trim Y has mean κ/2 by 4349's two equiprobable phases, and \(\phi_R-\phi\to0\) in probability. Therefore \(L^2E[g(\phi_R)(q_U-q_T)]\to(\kappa/(2c))\bar g\). Multiply by −\(L\theta\to-\pi\) to obtain −2κ \(\bar g\). Third formula now immediate from exact (2) stationarity.

This derivation works for Lipschitz (not necessarily differentiable) g and thus includes canonical \(g(u)=5/3-2\,2^{-\{u\}}-\{u\}\). Its mean is \(7/6-1/\ln2\), so the canonical moving trim differs from linear by exactly \(2\kappa(1/\ln2-7/6)L^{-3}+o(L^{-3})\). This finite difference does not specify either absolute trim constant; a finer signed-distance trim estimate could identify the canonical constant separately. Prior context as in earlier positive log projection and alpha-motion notes, no external originality assertion; Independent reconstruction verified the exact shifted-sine log ratio, conditional drift/Taylor bound, D-weighted saturation and trim/UI limit, including Lipschitz offsets at a kink. No actual speed coefficient claimed.