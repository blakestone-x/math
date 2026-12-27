# Full discrete superdiffusive functional limits and underdetermination of subdiffusive recurrence under the original innovation assumptions

Primary source: Conrado da Costa, Mikhail Menshikov, Vadim Shcherbakov, Andrew Wade, *Superdiffusive planar random walks with polynomial space-time drifts*, Stochastic Processes and their Applications 176 (2024), 104420, DOI 10.1016/j.spa.2024.104420, arXiv:2401.07813v2. Direct current source https://arxiv.org/html/2401.07813v2#S2 . Remark2.4(ii), following Theorem2.3, explicitly asks for weak convergence of \(n^{-\chi}X_n\) and identifies conditional vertical variance convergence (2.16) as a natural additional hypothesis. The Open Problem immediately before Remark2.7 asks for recurrence/transience classification in the nonsuperdiffusive parameter regime \(1+\gamma\le\alpha+2\beta\). We answer the first under precisely their suggested hypothesis in their full Theorem2.3 regime, and show the parameter-only version of the latter is underdetermined under their stated innovation assumptions in a broad strict-subdiffusive range. No assertion about the separate original barycentric excluded-volume process of §5 is made.

## 1. Exact source assumptions and theorem statements

Write \(Z_m=(X_m,Y_m)\in\mathbb R_+\times\mathbb R\), with fixed initial state and adapted to \(\mathcal F_m\). Parameters \(\alpha>-1,\beta,\gamma\ge0,\rho>0\). In the source notation,
\[
 \kappa_m=\frac{\rho|Y_m|^\gamma}{(1+X_m)^\alpha(1+m)^\beta},\quad
 X_{m+1}-X_m=\kappa_m+\xi^{(1)}_{m+1},\quad
 Y_{m+1}-Y_m=\xi^{(2)}_{m+1}.
\]
For \(\gamma=0\) interpret \(|y|^0=1\), as in source Example2.2. Their assumptions (B), (M), (E) are: \(\|\xi_{m+1}\|\le B<\infty\) almost surely; \(0\le E(\xi^{(1)}_{m+1}\mid\mathcal F_m)\le B1_{\{X_m\le B\}}\), \(E(\xi^{(2)}_{m+1}\mid\mathcal F_m)=0\); and \(P(|\xi^{(2)}_{m+1}|\ge\delta\mid\mathcal F_m)\ge\delta>0\). No Markov property, horizontal variance lower bound or independence between innovations is imposed.

Set
\[
 q=1+\alpha>0,\qquad \lambda=1+\gamma/2-\beta,\qquad
 \chi=\lambda/q.
\]
Assume throughout Theorems A–D below that \(1+\gamma>\alpha^++2\beta\), where \(\alpha^+=\max(0,\alpha)\), the exact regime of their Theorem2.3. This implies \(\lambda>0\) and \(\chi>1/2\).

**Theorem A (pathwise drift-functional equivalence).** Under (B), (M), (E) and this superdiffusive regime, almost surely
\[
 (1+X_m)^q=q\rho\sum_{k=0}^{m-1}(1+k)^{-\beta}|Y_k|^\gamma+o(m^\lambda).
 \tag{1}
\]
Moreover the error is uniform over all prefixes \(m\le NT\), divided by \(N^\lambda\), for every fixed \(T<\infty\). This requires no vertical variance limit.

**Theorem B (full joint functional limit and all moments).** Under the additional exact hypothesis (2.16) of the source,
\[
 E[(Y_{m+1}-Y_m)^2\mid\mathcal F_m]\ \longrightarrow\ \sigma^2
 \quad\hbox{in probability},
\]
one has on each compact time interval, in the Skorokhod \(J_1\) topology,
\[
 \left(N^{-\chi}X_{\lfloor Nt\rfloor},
       N^{-1/2}Y_{\lfloor Nt\rfloor}\right)_{t\ge0}
 \Longrightarrow
 \left(\left[q\rho\sigma^\gamma
           \int_0^t s^{-\beta}|B_s|^\gamma\,ds\right]^{1/q},
      \sigma B_t\right)_{t\ge0}, \tag{2}
\]
where \(B\) is standard Brownian motion. The limit paths are continuous. All positive moments of the normalized coordinate suprema on compact time intervals are uniformly bounded; consequently all fixed finite-dimensional mixed absolute moments converge, as do expectations of continuous polynomial-growth functionals for the uniform path metric on compact time intervals (whenever expressed on the continuous limit and on the discrete step paths). The same holds for linearly interpolated paths, with convergence in the continuous uniform topology. In particular source Example2.1 satisfies (2.16) with \(\sigma^2=1/2\), and the exact Flory-choice marginal Example2.5 \((\alpha,\beta,\gamma)=(1,0,1)\) has horizontal limit \((2\rho\sigma\int_0^t |B_s|ds)^{1/2}\). This is the discrete polynomial-drift model of §2, not the related genuinely self-interacting barycentric walk of §5.

**Theorem C (iid-vertical functional iterated-log cluster set).** In addition to Theorem A's assumptions, suppose the vertical increments are iid centered with variance \(\sigma^2\) (the original boundedness still holds). Then, writing \(L_N=2\log\log N\) for \(N\ge3\), the almost-sure cluster set on \([0,1]\) of the normalized paths
\[
 \left(\frac{X_{\lfloor Nt\rfloor}}{N^\chi L_N^{\gamma/(2q)}},
       \frac{Y_{\lfloor Nt\rfloor}}{\sqrt{N L_N}}\right)
\]
in the uniform metric is precisely
\[
 \left\{\left(\left[q\rho\sigma^\gamma
    \int_0^t s^{-\beta}|f(s)|^\gamma ds\right]^{1/q},\sigma f(t)\right)_{0\le t\le1}:
 f(0)=0,\ f\text{ absolutely continuous},\
 \int_0^1 |f'(s)|^2ds\le1\right\}. \tag{3}
\]
These normalized paths are relatively compact in the uniform metric on bounded functions; equivalently for interpolated paths in the continuous metric. For \(\gamma>0\), the liminf of normalized \(X_N\) is zero and the limsup is the positive finite variational constant obtained by maximizing the integral in (3). For \(\gamma=1,\beta=0\), that integral's maximum is exactly \(1/\sqrt3\), giving limsup \((q\rho\sigma/\sqrt3)^{1/q}\). In particular the original \((\alpha,\beta,\gamma)=(1,0,1)\) choice has exact limsup constant \((2\rho\sigma/\sqrt3)^{1/2}\) at scale \(N^{3/4}(2\log\log N)^{1/4}\). This applies to Example2.1, whose vertical increments have constant conditional distribution and are iid. The underlying functional LIL is classical Strassen; his original work also gives integrated absolute-power functionals, credited below.

**Theorem D (zero vertical power exact strong law).** If \(\gamma=0\), already under Theorem A's assumptions with no variance limit,
\[
 N^{-\chi}X_N\longrightarrow
 \left(\frac{q\rho}{1-\beta}\right)^{1/q}\quad\hbox{a.s.}
\]
This is a discrete counterpart of the continuum Gradinaru–Offret strong limit cited in source Example2.6.

**Theorem E (broad underdetermination of recurrence classification).** For every
\[
 \alpha\ge0,\quad \gamma\ge0,\quad
 \frac{\gamma+1}{2}<\beta\le1+\frac{\gamma}{2},\quad \rho>0, \tag{4}
\]
the very same parameters and fixed initial state \(Z_0=(0,0)\) admit two processes satisfying all original assumptions (B),(M),(E), with the same iid simple symmetric vertical walk \(Y\). In one, \(X_m\to\infty\) almost surely, so both \(X,Z\) are transient. In the other, \(Z_m=(0,0)\) infinitely often almost surely, so both \(X,Z\) are recurrent in the exact source sense. The constants in (B),(E) may be taken the same (e.g. \(B=2,\delta=1/2\)). All these parameters belong to the source nonsuperdiffusive open range, indeed \(\lambda\in[0,1/2)\) and \(\chi<1/2\). Thus no classification based only on \(\alpha,\beta,\gamma,\rho\) is possible under the literal assumptions; any meaningful classification must distinguish the horizontal innovation law or add hypotheses. This is not a complete necessary-and-sufficient classification of every process in the subdiffusive range, or a claim that recurrence cannot be classified given actual nondegenerate horizontal dynamics.

## 2. Proof of the pathwise transform (Theorem A)

We use two directly established source statements: Theorem2.3 yields \(X_m=m^{\chi+o(1)}\) almost surely, and Proposition3.1 gives \(\max_{k\le m}|Y_k|=m^{1/2+o(1)}\) logarithmically. In particular for every positive \(\varepsilon\), eventually almost surely \(m^{\chi-\varepsilon}\le X_m\le m^{\chi+\varepsilon}\) and \(|Y_m|\le m^{1/2+\varepsilon}\). All pathwise estimates below use these inequalities on their countable intersection, and the \(o(1)\) exponent for signed powers of \(1+X_m\) is legitimate since it is eventually positive and tends to infinity.

Put \(U_m=1+X_m\) and \(f(u)=u^q\). For large \(m\),
\[
 \frac{\kappa_m}{U_m}
 =\frac{\rho|Y_m|^\gamma}{(1+m)^\beta U_m^q}
 \le m^{-1+o(1)}
\]
in the upper-bound sense, since \(q\chi=\lambda=1+\gamma/2-\beta\). Together with bounded innovations and \(\chi>0\), this implies \(|X_{m+1}-X_m|/U_m\to0\) almost surely; it remains true even when \(\chi>1\) permits large absolute drift increments. Taylor's theorem on \([U_m/2,3U_m/2]\), valid eventually and for every \(q>0\) including concave powers, gives
\[
 U_{m+1}^q-U_m^q
 =qU_m^{q-1}(\kappa_m+\xi^{(1)}_{m+1})+R_m,\qquad
 |R_m|\le C_q U_m^{q-2}(\kappa_m+B)^2.
\]
In particular \(qU_m^{q-1}\kappa_m=q\rho(1+m)^{-\beta}|Y_m|^\gamma\) exactly. The error satisfies almost surely
\[
 |R_m|\le m^{\lambda-2+o(1)}+m^{\lambda-2\chi+o(1)}
\]
up to constants: for the first term use \(U_m^q(\kappa_m/U_m)^2\); the second is \(O(U_m^{q-2})\). Both exponents after summation are strictly smaller than \(\lambda\) since \(\lambda>0\), \(2\chi>1\); explicitly choose a small fixed power margin so that the sums of the errors either grow with exponent \(<\lambda\), or logarithmically, or stay bounded. The finitely many pre-Taylor increments are finite (and may be defined as their actual differences). Thus \(\sum_{m<N}|R_m|=o(N^\lambda)\) a.s.

Write \(\mu_m=E(\xi^{(1)}_{m+1}\mid\mathcal F_m)\), \(\zeta_{m+1}=\xi^{(1)}_{m+1}-\mu_m\). The predictable mean \(\mu_m=0\) eventually almost surely by (M) and \(X_m\to\infty\), so its contribution to \(q\sum U_m^{q-1}\xi^{(1)}_{m+1}\) is a finite random constant. The centered contribution is a martingale sum with bounded innovation \(|\zeta_{m+1}|\le2B\). Its rescaled martingale series
\[
 \sum_{m\ge0}\frac{q U_m^{q-1}\zeta_{m+1}}{(m+1)^\lambda}
\]
has finite sum of conditional variances almost surely, because those variances are bounded by a constant times
\[
 U_m^{2(q-1)}(m+1)^{-2\lambda}=m^{-2\chi+o(1)}.
\]
Since \(2\chi>1\), the standard martingale convergence theorem with almost surely finite predictable quadratic variation (by localization) implies convergence of the series. Kronecker's lemma with increasing scale \(m^\lambda\) gives \(q\sum_{m<N}U_m^{q-1}\zeta_{m+1}=o(N^\lambda)\) almost surely. Every finite-time increment is integrable, e.g. bounded innovations and the finite deterministic recursion bound at fixed time guarantee this; localization covers the random asymptotic constants.

Summing Taylor's identity proves (1). The uniform-prefix statement follows immediately: if an error \(e_m/m^\lambda\to0\) a.s. and \(\lambda>0\), then \(\sup_{m\le NT}|e_m|/N^\lambda\to0\), since finitely many early indices vanish after rescaling and all later errors are bounded by arbitrarily small multiples of \(m^\lambda\). Theorem D follows as the special case \(\gamma=0\) from \(\sum_{k<N}(1+k)^{-\beta}\sim N^{1-\beta}/(1-\beta)\); here \(\lambda=1-\beta>0\).

## 3. Joint weak convergence, exact all-order moment bound (Theorem B)

Write \(v_m=E[(Y_{m+1}-Y_m)^2\mid\mathcal F_m]\). The source's suggested (2.16) yields \(v_m\to\sigma^2\) in probability. Uniform boundedness \(0\le v_m\le B^2\) makes this \(L^1\) convergence, so for each \(T<\infty\),
\[
 N^{-1}\sum_{m<NT}|v_m-\sigma^2|\longrightarrow0
 \quad\hbox{in }L^1.
\]
Thus the scaled predictable quadratic variation converges uniformly on compact intervals in probability to \(t\sigma^2\). Ellipticity implies \(\sigma^2\ge\delta^3>0\), and bounded increments give the Lindeberg condition. The usual martingale functional CLT (the same principle cited by source Remark2.4(ii)) gives \(N^{-1/2}Y_{\lfloor Nt\rfloor}\Rightarrow\sigma B_t\) in \(D\) on compact intervals. The fixed initial \(Y_0\) disappears.

Define the nondecreasing integrated path-sum process
\[
 A_N(t)=N^{-\lambda}\sum_{k<\lfloor Nt\rfloor}(1+k)^{-\beta}|Y_k|^\gamma
 =\frac1N\sum_{k<\lfloor Nt\rfloor}
 \left(\frac{1+k}N\right)^{-\beta}
 \left|\frac{Y_k}{\sqrt N}\right|^\gamma .
\]
On any interval bounded away from zero the continuous-mapping theorem plus Riemann sums gives uniform functional convergence jointly with the vertical path to \(\sigma^\gamma\int s^{-\beta}|B_s|^\gamma ds\). More explicitly, in a Skorokhod representation the vertical paths converge uniformly on compacts to the continuous Brownian path, and the truncated weighted integrand then converges uniformly away from zero; the deterministic mesh Riemann sum also converges uniformly in its terminal limit. To remove the truncation, source Lemma3.3 gives \(E|Y_k|^\gamma\le C(1+k)^{\gamma/2}\), with the trivial statement for \(\gamma=0\). Therefore
\[
 E A_N(\eta)\le C N^{-\lambda}
       \sum_{k< N\eta}(1+k)^{\lambda-1}
 \le C'(\eta+1/N)^\lambda .
\]
Since \(\lambda>0\) and \(A_N\) is nondecreasing, the entire discarded contribution vanishes in probability in the iterated limit \(\eta\downarrow0\). The limiting Brownian weighted integral near zero has expectation \(O(\eta^\lambda)\) by Gaussian moments. This proves joint functional convergence of \((A_N,N^{-1/2}Y)\) on every compact time interval with continuous limit. Uniform-prefix approximation (1) and continuous nonnegative power transformation \(u\mapsto u^{1/q}\) yield (2), since \((1+X_{\lfloor Nt\rfloor})/N^\chi\) differs from \(X_{\lfloor Nt\rfloor}/N^\chi\) uniformly by \(N^{-\chi}\). The continuity of the limit similarly gives convergence of the polygonal interpolations: in a Skorokhod representation maximal jumps of the step paths tend to zero, so interpolation has the same continuous limit.

The horizontal limit is strictly positive at every fixed \(t>0\) almost surely if \(\gamma>0\), and is nondegenerate: the Brownian integral is finite by its expectation and has unbounded support because Brownian motion has positive probability to remain arbitrarily large in absolute value on a fixed subinterval away from zero. For \(\gamma=0\) it is deterministic.

**No \(\varepsilon\)-loss in moments.** Source Lemma4.3 bounds the conditional increment of \(X_m^p\), on \(X_m\ge 1+2B\), by \(C X_m^{p-1}\kappa_m+C X_m^{p-2}\), and by a constant on the complementary bounded region. This is their exact lemma using Prop.4.1 to control large drift jumps; we import it, rather than assume bounded horizontal increments. Take \(p>\max(q,2,1/\chi)\), set \(V_m=1+E X_m^p\); then \(E(1+X_m)^p\le C_p V_m\). Hölder's inequality with exponents \(p/(p-q)\) and \(p/q\), together with source Lemma3.3 applied to vertical moment \(\gamma p/q\), yields
\[
 V_{m+1}-V_m
 \le C(1+m)^{\gamma/2-\beta}V_m^{1-q/p}
       +CV_m^{1-2/p}+C
 = C(1+m)^{\lambda-1}V_m^{1-q/p}+CV_m^{1-2/p}+C.
\]
Indeed on the large-\(X\) region \(X_m^{p-1}(1+X_m)^{-\alpha}\le C(1+X_m)^{p-q}\), and the remaining bounded region is covered by the source lemma.

Compare inductively to \(K(1+m)^{p\chi}\). If \(V_m\) is at most that value, the first term is at most \(C K^{1-q/p}(1+m)^{p\chi-1}\), since \(\lambda=q\chi\). The second is at most \(C K^{1-2/p}(1+m)^{p\chi-2\chi}\le C K^{1-2/p}(1+m)^{p\chi-1}\), since \(2\chi>1\); the constant term is also bounded on this scale since \(p\chi>1\). Choose \(K\) sufficiently large, including \(V_0\), so that \(C(K^{1-q/p}+K^{1-2/p}+1)\le Kp\chi\). By convexity
\[
 K[(2+m)^{p\chi}-(1+m)^{p\chi}]\ge Kp\chi(1+m)^{p\chi-1},
\]
which closes the induction. Thus \(E X_m^p\le C_p(1+m)^{p\chi}\), no arbitrary \(m^\varepsilon\). Since \(X\) is a nonnegative submartingale by (M) and positive drift, Doob's \(L^p\) inequality controls its maximum up to \(NT\) by the corresponding terminal \(p\) moment. The same reasoning with \(|Y_m|\), source Lemma3.3, and Doob gives the normalized vertical maximum bound. Choosing \(p\) arbitrarily large and lowering exponents by Hölder proves all stated uniform moment bounds. Consequently convergence in distribution plus uniform integrability proves convergence of all fixed mixed absolute moments and continuous polynomial-growth path functional expectations whenever the functional is continuous in the uniform metric (the continuous limit and Skorokhod representation give uniform path convergence). This completes Theorem B.

## 4. Functional iterated-logarithm cluster set (Theorem C)

With iid bounded centered vertical increments of variance \(\sigma^2\), Strassen's classical functional law of the iterated logarithm applies to \(Y_{\lfloor Nt\rfloor}/(\sigma\sqrt{N L_N})\): its almost-sure sup-metric cluster set is exactly the unit Cameron–Martin ball in (3), and the normalized paths are relatively compact. Step and interpolated paths have the same cluster set because their jumps are uniformly \(O((NL_N)^{-1/2})\). V. Strassen, *An invariance principle for the law of the iterated logarithm*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 3 (1964), DOI 10.1007/BF00534910, already gives this principle and integrated absolute-power random-walk LIL examples; no claim to have discovered that mechanism is made.

The ordinary iid LIL yields a pathwise bound \(|Y_k|\le C(\omega)\sqrt{k\log\log k}\) eventually. Hence for \(k\le N\eta\), using monotonicity of \(\log\log\) for sufficiently large \(k\), the discarded weighted path-sum after scaling by \(N^\lambda L_N^{\gamma/2}\) is at most \(C(\omega)\eta^\lambda+o(1)\). The finitely many smaller \(k\) contribute \(o(1)\). For every Cameron–Martin path in (3), Cauchy–Schwarz gives \(|f(s)|\le\sqrt s\), and so the continuum discarded contribution is uniformly \(O(\eta^\lambda)\). Truncation away from zero and Riemann sums as in §3 then show that along every vertical cluster subsequence the scaled integrated sums converge uniformly to the corresponding weighted continuum integral. For any subsequence, vertical relative compactness provides a further convergent subsequence, so no extra cluster points occur. Pathwise approximation (1), divided by \(N^\lambda L_N^{\gamma/2}\), has uniformly vanishing error; applying the nonnegative power map proves exactly (3).

For \(\gamma>0\), the zero function in the Cameron–Martin ball yields zero liminf; the positive finite limsup arises from maximizing a continuous functional on this compact ball (truncation shows continuity). For \(\gamma=1,\beta=0\), maximizing \(\int_0^1|f(s)|ds\) gives
\[
 \int_0^1 |f(s)|ds
 =\int_0^1\int_0^s (|f|)'(r)\,dr\,ds
 =\int_0^1(1-r)(|f|)'(r)\,dr\le 1/\sqrt3
\]
by absolute continuity, the energy inequality for \(|f|\), and Cauchy–Schwarz. Equality is realized at \(f(s)=\sqrt3(s-s^2/2)\), whose derivative has squared integral one. The asserted limsup constants follow.

## 5. The parameter-only recurrence classification is underdetermined

Fix any \(\alpha,\beta,\gamma,\rho\) in (4). Use \(Y_m\) an iid nearest-neighbor simple symmetric walk on \(\mathbb Z\), started at zero, independent of any fresh horizontal randomizing variables. In the first construction, simply set \(X_0=0\), \(\xi^{(1)}_{m+1}=0\), so \(X_{m+1}=X_m+\kappa_m\). This stays nonnegative and nondecreasing; all source innovation assumptions hold. We show it diverges almost surely.

The sum \(\sum_{m\ge0}(1+m)^{-\beta}|Y_m|^\gamma\) diverges almost surely for \(\beta\le1+\gamma/2\), including equality. For strict inequality this also follows from source Proposition3.1's path-sum exponent. Here is a direct dyadic proof covering equality as well. Let \(N=2^k\). Conditional on the past through \(N\), choose the sign of \(Y_N\) (choose positive if zero). With probability bounded below uniformly in the past and all sufficiently large \(N\), the signed vertical increment over the first half of \([N,2N]\) is at least \(2\sqrt N\), by the ordinary iid CLT and symmetry. Independently, on the second half-block the maximum absolute cumulative vertical increment is at most \(\sqrt N\) with probability at least \(1/2\) by Kolmogorov's maximal inequality (variance \(N/2\)). On the resulting event \(|Y_m|\ge\sqrt N\) for all integer times in the last half-block, so the corresponding sum is at least \(c N^{1+\gamma/2-\beta}\ge c>0\). The conditional probability of this event has a fixed positive lower bound on disjoint dyadic blocks, hence infinitely many successes occur almost surely by conditional Borel–Cantelli. For \(\gamma=0\) the divergence is simply the deterministic harmonic-or-larger sum, also covered by the convention. If the nondecreasing process \(X_m\) were bounded on a sample path, \((1+X_m)^{-\alpha}\) would be bounded below by a positive pathwise constant, and the divergence just proved would force \(\sum_m\kappa_m=\infty\), a contradiction. Thus \(X_m\to\infty\), and since \(\|Z_m\|\ge X_m\), both are transient.

We construct a second process with the same parameters and the same initial state, this time recurrent in both coordinates jointly. Keep \(X_m\) a nonnegative integer. When \(\kappa_m>1/2\), set its increment to \(\lfloor\kappa_m\rfloor\) or \(\lceil\kappa_m\rceil\) by stochastic rounding with mean \(\kappa_m\) (integer values are deterministic). These increments are nonnegative. When \(0\le\kappa_m\le1/2\) and \(X_m\ge1\), choose increments \(+1,-1,0\) with probabilities \(1/4+\kappa_m/2,\ 1/4-\kappa_m/2,\ 1/2\), respectively. When \(0\le\kappa_m\le1/2\) and \(X_m=0\), choose \(+1\) or \(0\) with probability \(1/2\) each. Then \(X_m\ge0\) always and defines an innovation \(\xi^{(1)}_{m+1}=\Delta X_m-\kappa_m\) with magnitude at most \(3/2\). Its conditional mean is zero except at zero when \(\kappa_m\le1/2\), where it is \(1/2-\kappa_m\in[0,1/2]\). Together with the iid symmetric vertical increments of magnitude one, the paired norm is at most \(\sqrt{(3/2)^2+1}<2\); hence (B),(M),(E) hold with \(B=2,\delta=1/2\). The deterministic first construction also meets those same constants. All fresh horizontal random variables are independent of the entire vertical walk.

We now prove recurrence of the second construction, taking care of the conditioning and the transition law at the boundary. Given a vertical path \(y=(y_m)\), put \(b_m=\rho|y_m|^\gamma(1+m)^{-\beta}\). Because \(\alpha\ge0\), \(\kappa_m\le b_m\) for every possible horizontal trajectory. Under the law of the vertical walk,
\[
 E\sum_{m\ge0} b_m^2
 \le C\sum_{m\ge0}(1+m)^{\gamma-2\beta}<\infty
\]
by its Gaussian-scale moment bounds (or source Lemma3.3), since \(2\beta>\gamma+1\). Thus for almost every fixed vertical path \(\sum b_m^2<\infty\) and some finite integer \(N=N(y)\) satisfies \(b_m\le1/2\) for all \(m\ge N\). After this time the rounding branch is never used, regardless of the horizontal states.

For such a fixed \(y\), start a reference reflected lazy symmetric walk at any fixed integer \(x\ge0\) at time \(N\). At positive states its probabilities for \(+1,-1,0\) are \(1/4,1/4,1/2\), and at zero its probabilities for \(+1,0\) are \(1/2,1/2\). This is exactly the absolute value of a signed lazy symmetric walk started at \(x\). Relative to this reference, the actual conditional horizontal path kernel after time \(N\) has one-step likelihood ratios \(1+2\kappa_m,\ 1-2\kappa_m,\ 1\) at positive states and ratio 1 for both possible transitions at zero. These are nonnegative, including the permitted zero ratio at \(\kappa_m=1/2\), and have conditional mean one. Their conditional second moment at positive states is
\[
 \tfrac14(1+2\kappa_m)^2+\tfrac14(1-2\kappa_m)^2+\tfrac12
 =1+2\kappa_m^2\le1+2b_m^2,
\]
and at zero is one. The finite-path likelihood-ratio products are thus nonnegative martingales in the reference horizontal filtration, with second moments bounded by \(\prod_{m\ge N}(1+2b_m^2)<\infty\). They converge in \(L^1\), and their limit is a density of the actual conditional tail law relative to the reference law (equality on every finite cylinder by the martingale identities, then on the generated path sigma-field). Absolute continuity in this direction suffices; no assertion of two-way equivalence is required.

Finally, for every fixed integer time \(N\) and fixed horizontal start \(x\), the joint reference signed lazy horizontal walk and the independent vertical simple symmetric walk form a centered irreducible finite-variance random walk on \(\mathbb Z^2\), hence are recurrent. Their increments are products of horizontal \(\{-1,0,1\}\) and vertical \(\{-1,1\}\) choices, generate \(\mathbb Z^2\), and have nondegenerate covariance. Periodicity of the vertical coordinate does not affect recurrence. The classical planar recurrence theorem (e.g. Chung–Fuchs/Gaussian local limit theorem) implies their simultaneous visits to \((0,0)\) are infinite almost surely, from any initial signed state and vertical state. Taking the absolute value of the horizontal coordinate retains all these simultaneous visits. By Fubini, for almost every complete vertical path \(y\), the conditional reference reflected horizontal walk from \(x\) at time \(N\) visits zero simultaneously with \(y_m=0\) infinitely often. The pairs of deterministic \(N\) and \(x\ge0\) are countable, so one full-measure set of vertical paths has this property for all such pairs. Intersect it with the full-measure square-summability event established above. On every such path one may choose its particular finite \(N(y)\), and condition on any actual integer state \(X_N=x\) and previous horizontal history; the future horizontal construction uses fresh independent uniforms, so the just-proved conditional absolute continuity applies with that start. Hence the actual conditional horizontal tail has infinitely many simultaneous zeros with \(y\) almost surely, for every such start. Integrating over the past and over the vertical path proves \(Z_m=(0,0)\) infinitely often a.s. This is recurrence of the second construction and completes Theorem E.

The source open question is therefore not a parameter-only phase diagram under the literal assumptions, at least on the broad range (4). To avoid overclaiming, a classification depending on the complete horizontal innovation law or strengthened uniform horizontal conditions remains open here; and the complementary nonsuperdiffusive regimes are not classified. The examples do not contradict the superdiffusive Theorem2.3, since \(1+\gamma\le\alpha+2\beta\) is strict in these counterexamples.

## 6. Prior attribution and verification scope

The original discrete source Theorem2.3 supplies the logarithmic exponent (used as input, not claimed new), Prop.3.1 its vertical logarithmic estimate, Lemma3.3 exact vertical moments and Lemma4.3 the horizontal conditional increment estimates. Remark2.4(ii) itself suggests the martingale functional CLT and a Brownian integral; the precise discrete drift transform, functional limit, and no-\(\varepsilon\) moment bound are proved here. Material continuum prior is Miha Brešar, Conrado da Costa, Aleksandar Mijatović, Andrew Wade, *Superdiffusive limits for Bessel-driven stochastic kinetics*, arXiv:2401.11863 (initial 2024, current Sept2026 revised title *Superdiffusive limits for stochastic kinetics driven by self-similar drifts*), https://arxiv.org/abs/2401.11863 . The original 2024 paper explicitly cites this as continuum relative. Its Lemma 4.6, equation (4.21), also supplies the underlying moment recursion; the no-epsilon supersolution induction is the refinement here. Its stochastic diffusion limits are not claimed new; the theorem here is for the actual discrete recurrence (2.1)–(2.6) with arbitrary dependence of horizontal/vertical innovations permitted by the source. Source also credits Gradinaru–Offret for exact continuum one-coordinate asymptotics. Strassen's 1964 functional LIL and integrated random-walk examples are credited for the LIL mechanism. The horizontal recurrence counterexample uses standard absolute continuity of bounded square-summable bias and classical planar recurrence; the new point is their joint application to the literal source assumptions and broad underdetermination. No general classification of the actual low-drift processes with stronger hypotheses is claimed.

Direct current arXiv v2 and published 2024 journal text verified. Live mathematics repository exact source queries for 2401.07813, title and author combination returned no matches. Current indexed conventional and focused registry searches for the exact source and discrete weak limit returned the source's own question and the related continuous-time diffusion work rather than an exact matching discrete result; prior status is provisional, not settled originality. Two independent internal mathematical/source audits passed; specialist priority remains provisional. No external submission, outside acceptance or Lean verification claim.

