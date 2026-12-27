# Critical Wright–Fisher efficiency: sharp extinction, logarithmic reflected diffusion and a pathwise correction

Private frozen candidate, 27 December 2026. Author proof only, pending independent mathematical/source and priority review. No claim to external acceptance.

## 1. Source and precise scope

González Casanova, Miró Pina and Pardo, *The Wright–Fisher model with efficiency*, Theoretical Population Biology 132 (2020), 33–46, DOI 10.1016/j.tpb.2020.02.003; arXiv:1902.07359v4, https://arxiv.org/pdf/1902.07359v4. Theorem 1 Eq(1.2), physical PDF p4, gives the M1 diffusion
\[
 dX_t=-\alpha X_t(1-X_t)dt+\sqrt{X_t(1-X_t)(1-\kappa X_t)}\,dB_t .
\]
Section 3.1, Theorem 3 and Corollary 1 and paragraph immediately after, physical p18, leave the critical case \(\kappa=1,\alpha=1/2\): they conjecture that the ASEG block count is null recurrent and \(X_t\to0\) almost surely. The intended diffusion starting point is \(x\in(0,1)\); \(x=1\) is absorbing and excluded. The original Lemma 1, p8 and p18, supplies moment duality \(E_x X_t^n=E_n x^{Z_t}\), with birth/death rates
\[
 \lambda_n=\alpha n+\tfrac12 n(n-1),\quad
 \mu_n=\tfrac12 n(n-1),\quad n\ge1.
\]
In particular the state space is positive integers, not a population process absorbed at zero. Use the SDE normalization (and displayed Q in the source Lemma 1 proof), whose second derivative generator coefficient is one-half of the squared diffusion coefficient; the arXiv generator display (2.7) on p14 omits this factor, whereas its SDE and dual rates agree with the normalization used here.

A material subsequent source is Berzunza Ojeda and Pardo, *Branching processes with pairwise interactions*, ALEA 22 (2025) 711–748, DOI 10.30757/ALEA.v22-28, https://alea.impa.br/articles/v22/22-28.pdf; arXiv:2009.11820. Their Proposition 5.7(ii) p741 already gives \(X_t\to0\) a.s. in the infinite-scale case, including this example with doubled generator. Thus qualitative diffusion convergence is prior; their Theorem 1.13(ii) p720, however, claims almost-sure divergence of the BPI process when the scale integral is infinite. This assertion is false at the present null-recurrent boundary, as proved below. Theorem 1.13(ii) is correct with divergence in probability, which is what the valid moment-duality argument establishes. This is a specific mathematical correction to the printed statement, not a claim that an erratum has been accepted.

The source 2020 argument already covers positive recurrence for \(\alpha<1/2\) and transience for \(\alpha>1/2\); classical birth-death recurrence and invariant-measure criteria are standard. Berzunza Ojeda–Pardo cite a 2025+ work-in-progress by González Casanova, Kersting and Pardo, *Branching processes with interactions: the critical cooperative regime*, for related broad qualitative results, and the 2026 SPA paper by Berzunza Ojeda–Pardo on coming down from infinity explicitly leaves critical speed questions. Conventional searches for that exact work, this model, critical survival, Rayleigh, and logarithmic diffusion found no specific quantitative theorem below; unpublished/inaccessible priority remains uncertain. On current main exact repo source IDs 1902.07359 and 2009.11820, source title, ASEG title searches returned no overlapping package; author-name hits only unrelated conditioned trees. Indexed aiXiv, Left to Solve, AI Proof Watch and specialist registry queries gave no exact hits, not exhaustive direct registry coverage. Do not claim first proof of qualitative objects.

## 2. Main statements

Write \(\phi,\Phi\) for standard normal density and CDF. For every \(b\in\mathbb R\), let \(\alpha_T\ge0\) vary so that \(\sqrt T(\alpha_T-1/2)\to b\), and keep \(\kappa=1\). Superscript \(T\) denotes the model at this fixed parameter throughout each experiment. Define
\[
 C_b=2(\phi(b)-b\Phi(-b))>0,\qquad
 \tau=\inf\{t:X_t=0\}.
\]
For every fixed \(x\in(0,1)\), \(y=-\log(1-x)\), and fixed positive integer \(n\):

1. Critical ASEG (\(\alpha=1/2\)) is conservative and null recurrent. Its invariant measure normalized to mass one at state 1 is exactly \(1/k\), \(k\ge1\). From every positive integer it returns to 1 infinitely often a.s.; yet it diverges to infinity in probability. The critical diffusion hits zero in finite time a.s. and remains there, with infinite expected extinction time. Both parts of the original 2020 conjecture hold (diffusion convergence also previously implied by 2025 Proposition 5.7).

2. Sharp (including critical-window) survival:
\[
 \sqrt T\,P_x(\tau^{T}>T)\to y C_b .
\]
Moreover conditionally on survival,
\[
 \frac{-\log(1-X^{T}_T)}{\sqrt T}\Longrightarrow V_b,
 \qquad
 P(V_b\in dr)=\frac{2r\phi(r)e^{-br-b^2/2}}{C_b}\,dr,\quad r>0.
\]
In particular \(V_0\) is Rayleigh, and \(C_0=\sqrt{2/\pi}\). This survival includes paths that never hit zero when \(b<0\); no claim that extinction is a.s. for each subcritical row.

3. For every fixed positive integers \(n,k\),
\[
 \sqrt T\,P_n(Z_T^{T}=k)\to C_b/k.
\]
This is a local limit on fixed states, not a uniform local theorem for all growing integers.

4. For any deterministic initial counts \(n_T\ge1\) with \(\log n_T/\sqrt T\to a\ge0\),
\[
 \left(\frac{\log Z^{T}_{Ts}}{\sqrt T}:s\ge0\right)
 \Longrightarrow
 \big(\Gamma(a+B_s+bs):s\ge0\big)
\]
in local Skorokhod \(J_1\), where \(\Gamma(w)(s)=w(s)+\sup_{r\le s}[-w(r)]_+\) is reflection on the nonnegative half-line. For fixed initial \(n\) at criticality the one-time law is half normal; \(\log Z_t/\sqrt t\Rightarrow |N(0,1)|\). Positive fixed-order moments of the sup on bounded time intervals also converge under the stated deterministic initial scaling. This is a dynamic logarithmic limit, not a finite-population Wright–Fisher count approximation.

These are one program, not several independent source-conjecture counts.

## 3. Null recurrence and the later pathwise statement

For any fixed finite \(\alpha\ge0\), nonexplosion follows by the standard stopped Lyapunov calculation for \(f(n)=n\): \(Q f(n)=\lambda_n-\mu_n=\alpha n\), hence \(E_n Z_{t\wedge \sigma_m}\le n e^{\alpha t}\), \(\sigma_m=\inf\{t:Z_t\ge m\}\), giving \(P(\sigma_m\le t)\le n e^{\alpha t}/m\). On any finite set the rates are bounded. Therefore the chain is conservative, with the same proof rowwise.

At criticality \(\lambda_n=n^2/2,\mu_n=n(n-1)/2\), so irreducibility and detailed balance give \(\pi_1=1,\pi_n=1/n\). Every finite invariant probability must satisfy the same birth-death detailed-balance recurrence: the stationary flux is constant across edges and zero at the first state. The total harmonic mass diverges. The conductances are \(c_n=\pi_n\lambda_n=n/2\); the series of resistances \(2/n\) diverges. Equivalently (without invoking electrical terminology), the harmonic function \(h(n)=H_{n-1}=\sum_{j=1}^{n-1}1/j\), \(h(1)=0\), satisfies \(Qh=0\) for \(n\ge2\). On the finite interval from 1 to \(m\), optional stopping gives
\[
 P_n(\sigma_m<\sigma_1)=h(n)/h(m)\to0 .
\]
The finite killed chain leaves each such interval a.s. (finite irreducible nearest-neighbor rates); hence the event of avoiding 1 forever has probability zero. The conservative strong Markov chain then returns to 1 infinitely often, with return times tending to infinity. It is recurrent with no invariant probability, therefore null recurrent.

For the 2025 ALEA theorem set its parameters \(c=b_1=\pi_1=1,d=0\), all other offspring rates zero. This is precisely twice our critical generator. Its Example 2.4 p725 identifies this critical cooperative family, with parameter \(\rho=1\); its diffusion has drift \(-u(1-u)\) and squared coefficient \(2u(1-u)^2\). Its scale derivative from the definition in Section 1 is a positive constant times \((1-u)^{-1}\), thus \(S(\theta;1)=\infty\). Theorem 1.13(ii) applies literally and asserts \(P_z(\lim_{t\to\infty}Z_t=\infty)=1\), contradicted by the infinitely many visits to 1 above. No limiting-measure issue changes this pathwise counterexample.

Its Proposition 5.7(ii) correctly yields \(U_t\to0\) a.s. for this initial \(u\in(0,1)\). More generally under that proposition's hypotheses and valid moment duality, \(E_z u^{Z_t}=E_u U_t^z\to0\), so for fixed \(k\), \(P_z(Z_t\le k)\le u^{-k} E_z u^{Z_t}\to0\). This proves divergence in probability, not almost surely. The printed Eq(6.1) p742 inserts the unestablished random limit of the count inside expectation. The explicit recurrent example rules out that step. The correction to divergence in probability is independent of the new quantitative estimates.

## 4. Exact extinction clock representation

Fix \(\alpha=1/2+\delta\), where \(\delta\) may have either sign. On \(0<X<1\), apply Itô to \(Y=-\log(1-X)\):
\[
 dY=-\delta(1-e^{-Y})dt+\sqrt{1-e^{-Y}}\,dB_t .
\]
Starting at \(y>0\), this equation has the following time-change representation. Let \(W_s=y+B_s-\delta s\), \(\sigma=\inf\{s:W_s=0\}\). Define for \(0\le s<\sigma\)
\[
 K(s)=s+D(s),\qquad D(s)=\int_0^s (e^{W_r}-1)^{-1}dr .
\]
The calendar process is \(Y_t=W_{\ell(t)}\) with inverse clock \(\ell\) before absorption, and \(Y_t=0\) after \(K(\sigma)\) if \(\sigma<\infty\). This is the standard Brownian time-change: the time inverse has derivative \(1-e^{-Y_t}\) before absorption, and the martingale bracket is that same operational time. The representation can be constructed first on compact interior intervals and then extended. Here there is no finite-time upper explosion because \(\ell(t)\le t\) and \(W\) has finite continuous paths on compacts. At approach to zero the terminal clock is finite whenever the extra \(D(\sigma)\) is finite and \(\sigma<\infty\); this follows from the bound below for all sufficiently small \(|\delta|\). Under inverse map \(X=1-e^{-Y}\) the constructed process solves the source SDE, with 0 absorbing, so uniqueness of the source strong solution identifies its law. If \(\sigma=\infty\), \(K(s)\ge s\to\infty\) and the process never hits 0. Thus actually \(\tau=\sigma+D(\sigma)\) with the infinite-time convention.

The zero-drift killed Brownian transition density on \(z>0\) is
\[
 p_s^0(y,z)=\frac1{\sqrt s}\left[\phi((z-y)/\sqrt s)-\phi((z+y)/\sqrt s)\right].
\]
The drift-\(\mu\) killed density (\(\mu=-\delta\)) equals \(e^{\mu(z-y)-\mu^2s/2}p_s^0(y,z)\), by the finite-time Brownian change of drift or reflection. Integrating the zero-drift kernel in \(s\) gives \(2\min(y,z)\); e.g. it is the Green kernel solving the half-line Dirichlet second-derivative inverse, or integrate the Gaussian difference directly. Consequently for \(|\delta|\le1/4\),
\[
 E_y D(\sigma)
 \le 2e^{y/4}\int_0^\infty \frac{\min(y,z)e^{z/4}}{e^z-1} dz
 =:L_y<\infty .
\]
Near 0 the integrand is bounded, near infinity it decays exponentially. This bound includes nonabsorbing operational paths, since occupation integrates over \([0,\sigma)\). For \(\delta=0\) the constant can even be bounded independently of y by \(2\int_0^\infty z/(e^z-1)dz=\pi^2/3\). Brownian \(\sigma<\infty\) a.s. at zero drift, hence critical finite absorption, with infinite mean since \(\tau\ge\sigma\) and driftless Brownian hitting time has infinite mean.

## 5. Critical-window survival and conditional law

Now let \(\delta_T=\alpha_T-1/2\), \(\sqrt T\delta_T\to b\). For every fixed \(c>0\), integrate the killed density at operational time \(cT\), or use the standard drifted Brownian hitting formula:
\[
 P_y(\sigma>cT)
 = \Phi((y-\delta_T cT)/\sqrt{cT})
    - e^{2\delta_T y}\Phi((-y-\delta_T cT)/\sqrt{cT}).
\]
Taylor expansion, using \(\sqrt T\delta_T\to b\), gives
\[
 \sqrt T P_y(\sigma>cT)
 \longrightarrow \frac{2y}{\sqrt c}\{\phi(b\sqrt c)-b\sqrt c\,\Phi(-b\sqrt c)\}.
\]
The limit is positive and continuous in \(c>0\). With any fixed \(0<\eta<1\),
\[
 P(\sigma>T)\le P(\tau>T)\le P(\sigma>(1-\eta)T)+P(D(\sigma)>\eta T).
\]
The final probability is at most \(L_y/(\eta T)=o(T^{-1/2})\). Multiply by \(\sqrt T\), let \(T\to\infty\), then \(\eta\downarrow0\). This proves survival with constant \(y C_b\). In particular, since \(\{\sigma>T\}\subset\{\tau>T\}\), the symmetric difference has probability \(o(T^{-1/2})\).

For the operational endpoint on \(\{\sigma>T\}\), the killed density also gives for \(r>0\)
\[
 \frac{T}{y} p_T^{-\delta_T}(y,r\sqrt T)
 \longrightarrow 2r\phi(r)e^{-br-b^2/2}.
\]
To justify integration, use Gaussian mean-value estimate for the difference \(\phi(r-y/\sqrt T)-\phi(r+y/\sqrt T)\), bounded after multiplication by \(\sqrt T/y\) by \(C(1+r)e^{-r^2/4}\) for large T fixed y. Drift tilt bounded by \(C e^{(|b|+1)r}\), integrable against the Gaussian. Therefore \(W_T/\sqrt T\mid\sigma>T\) has limiting density the displayed numerator divided by \(C_b\). Its integral is \(C_b\), using \(\int_0^\infty r\phi(r+b) dr=\phi(b)-b\Phi(-b)\). The limit has no atom at zero.

To replace endpoint by \(Y_T\), work on \(\{\sigma>T\}\); then \(\tau>T\) and \(0\le T-\ell(T)\le D(\sigma)\). Outside an unconditional event of probability \(O(1/(\eta T))\), \(\ell(T)\in[(1-\eta)T,T]\). For fixed tolerance \(\varepsilon>0\), the Brownian increment drift over this final interval is bounded by \(\eta |\delta_T|\sqrt T\) after division by \(\sqrt T\), and is less than \(\varepsilon/2\) for sufficiently small fixed \(\eta\) and large T. Brownian oscillations on the final interval, conditional on \(\mathcal F_{(1-\eta)T}\), are independent increments; on survival to T we also survived to \((1-\eta)T\). Thus
\[
 P(\sigma>T,\sup_{s\in[(1-\eta)T,T]}|W_s-W_T|>\varepsilon\sqrt T)
 \le P(\sigma>(1-\eta)T)\,P(2\sup_{r\le\eta T}|B_r|>\varepsilon\sqrt T/2).
\]
Divide by the survival asymptotic and let \(\eta\downarrow0\); the Brownian factor tends to zero. The extra event is negligible by the same Markov bound, and replacing survival \(\sigma>T\) by \(\tau>T\) costs an event \(o(T^{-1/2})\). Hence the conditional endpoint statement is proved. Notice why an unconditional time-change error merely \(o(1)\) would not suffice for this rare conditioning.

## 6. Local ASEG transition probabilities

With fixed \(n\ge1,x\in(0,1)\), \(X_T^n\) vanishes on extinction. Conditionally on survival, \(Y_T/\sqrt T\) converges to a law strictly positive a.s., so \(Y_T\to\infty\) in conditional probability, and \(X_T^n=(1-e^{-Y_T})^n\to1\) in conditional probability and bounded conditional mean. Moment duality therefore gives
\[
 \sqrt T E_n x^{Z_T^T}
 =\sqrt T E_x (X_T^T)^n
 \longrightarrow C_b[-\log(1-x)]
 = C_b\sum_{k\ge1}\frac{x^k}{k}.
\]
To extract coefficients without assuming analytic convergence, fix \(r<1\). Nonnegative coefficients of \(f_T(z)=\sqrt T E_n z^{Z_T^T}\) give \(|f_T(z)|\le f_T(r)\) on \(|z|\le r\), bounded uniformly for large T by the established real-axis limit. The family is analytic locally uniformly bounded on the unit disk; every subsequence has a further locally uniformly convergent subsequence by Montel, whose unique limit is the displayed analytic function by its values on \((0,1)\). Thus the full family converges locally uniformly, and Cauchy coefficient extraction gives \(\sqrt T P_n(Z_T^T=k)\to C_b/k\). In particular critical fixed-state probabilities vanish although the process returns infinitely often a.s.

## 7. Functional reflected logarithmic limit

The following direct chain proof does not rely on endpoint duality. Set \(h(n)=H_{n-1}\) and \(\delta=\alpha-1/2\); for \(n\ge2\), upward increment \(1/n\), downward increment \(-1/(n-1)\). Their generator drift is exactly
\[
 Qh(n)=\delta+\tfrac12 1_{\{n=1\}} ,
\]
including state 1 where jump increment 1 and rate \(\alpha\). The square-jump rate \(v_\alpha(n)\) is
\[
 v_\alpha(1)=\alpha,\qquad v_\alpha(n)
 =\frac{\lambda_n}{n^2}+\frac{\mu_n}{(n-1)^2}
 =1+\frac{\delta}{n}+\frac1{2(n-1)},\quad n\ge2.
\]
Thus \(v_\alpha\) is bounded uniformly for all rows with \(\alpha\) near \(1/2\), and tends uniformly to 1 at large n. Nonexplosion was proved. Localizing at finite levels and using this uniform square-rate bound gives a square-integrable càdlàg martingale \(M\), with jumps bounded by 1 and bracket \(\int_0^t v_\alpha(Z_s)ds\), in the exact decomposition
\[
 h(Z_t)=h(n_T)+M_t+\delta t+L_t,\qquad L_t=\tfrac12\int_0^t1_{\{Z_s=1\}}ds .
\]
The stopped martingales converge in local \(L^2\): their brackets are bounded, and the bracket for their difference tends to zero by nonexplosion and dominated convergence. The finite-variation drift passes pathwise. As \(h\ge0\), \(L\) is continuous nondecreasing, starts at 0, and it increases only when \(h=0\), the exact Skorokhod formula gives
\[
 h(Z)=\Gamma(h(n_T)+M+\delta\,\cdot).
\]
This characterization remains valid for càdlàg drivers, since reflection solves the deterministic nonnegative regulator problem and the displayed \(L\) satisfies complementarity. Downward jumps never cross below zero.

We need show time spent at fixed small states is negligible on calendar scale T, uniformly through the critical window. On a fixed horizon \(s\le S\), the reflection formula, bounded square-rate and Doob imply \(E\sup_{s\le S} h(Z_{Ts})=O(\sqrt T)\), and \(E L_{TS}=O(\sqrt T)\), since \(h(n_T)=O(\sqrt T)\) and \(T|\delta_T|=O(\sqrt T)\). Hence the expectation of occupation time of state 1 is \(O(\sqrt T)\).

For each fixed \(j\ge2\), consider \(g_j(n)=(h(n)-h(j))_+\). Its generator is zero on \(n<j\), is \(\lambda_j/j=j/2+\delta_T>0\) on \(n=j\), and equals \(\delta_T\) for \(n>j\). This remains true for \(n=j+1\) since the downward step to \(j\) lands exactly at the cutoff. Jump magnitudes of \(g_j\) are bounded by those of \(h\), so its Dynkin martingale is again square integrable by the same localization. Taking expectation gives
\[
 (j/2+\delta_T) E \int_0^{TS}1_{\{Z_s=j\}} ds
 \le E g_j(Z_{TS}) +|\delta_T|TS =O_j(\sqrt T),
\]
where the initial \(g_j(n_T)\ge0\) was discarded. For any fixed finite K the expected occupation time in states \(\le K\) is \(O_K(\sqrt T)\).

It follows that uniformly on \(0\le s\le S\), the rescaled martingale bracket converges in probability to s:
\[
 \sup_{s\le S}\left|\frac1T\langle M\rangle_{Ts}-s\right|
 \le \frac{C}{T}\int_0^{TS}1_{\{Z_u\le K\}}du
 + S\sup_{\substack{j>K\\ \alpha\ {\rm in\ row\ range}}}|v_\alpha(j)-1|.
\]
Take T large followed by K large. Rescaled jumps bounded by \(T^{-1/2}\) give Lindeberg automatically. The martingale functional central limit theorem yields \(M_{T\cdot}/\sqrt T\Rightarrow B\) in local \(J_1\). The reflection map is Lipschitz in uniform norm and continuous in \(J_1\) at continuous paths. Since \(h(n)-\log n\) bounded uniformly by elementary integral bounds for the harmonic sum, \(h(n_T)/\sqrt T\to a\) and the same uniform error vanishes processwide. Also \(\sqrt T\delta_T\to b\). Continuous mapping proves the claimed functional limit.

For moments of the supremum, for every fixed \(p\ge2\), the standard martingale moment inequalities for bounded jumps give
\[
 E\sup_{u\le TS}|M_u|^p\le C_p[(C TS)^{p/2}+C TS].
\]
Indeed the predictable rate of the \(p\)-th absolute jump moment is at most the square-jump rate, and the predictable bracket is deterministically bounded by \(C TS\). The reflection formula bounds \(h(Z)\) supremum by \(h(n_T)+2\sup|M|+2|\delta_T|TS\). Therefore for each finite real \(q>0\), choose \(p>q,p\ge2\); the normalized path suprema have bounded \(p\)-th moments for \(T\ge1\), ensuring uniform integrability of their \(q\)-th powers. Since the limit paths are continuous, their suprema on a fixed S are continuous functionals, proving all positive fixed-order sup-moment convergence. For \(a=b=0\) reflected Brownian motion has the law of absolute Brownian motion; in particular the one-time half-normal limit follows. The local-state law of Section 6 concerns fixed initial n, whereas this functional limit allows growing deterministic initial counts.

## 8. Interpretation and boundaries

The critical ASEG is neither trapped in a finite stationary law nor tending pathwise to infinity. It keeps returning to one but its typical count is exponentially large on a square-root calendar-time logarithmic scale. Its time marginal at every fixed state is of order \(t^{-1/2}/k\). In the efficiency diffusion, survival is rare of order \(t^{-1/2}\), while survivors are near the absorbing endpoint 1 on an exponential distance scale and their logarithmic distance, divided by \(\sqrt t\), is Rayleigh. The exact near-critical window is \(\alpha-1/2\asymp t^{-1/2}\), governing both reflected count dynamics and drifted Brownian-killed survival.

Only M1, \(\kappa=1\), with the original continuous-time diffusion and ASEG dual, is claimed. No theorem for the finite Wright–Fisher reproduction populations uniformly in their size, M2, general pairwise interaction processes, or joint \(\kappa_T\uparrow1\) has been asserted. No prior-work priority is declared settled.
