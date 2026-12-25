# Fixed-horizon online increasing subsequences in every dimension: a CLT for every mean-near-optimal policy and exact optimal variance

**Independently mathematically reviewed, 25 December 2026.** This companion uses the separately independently checked scalar-volume mean comparison theorem for deterministic horizons and all dimensions. The exact second-order manuscript passed two independent mathematical reconstructions by Predual3 and Predual2; the latter authored the related mean companion, not the CLT, as disclosed in the audit. The reviews specifically preserve the distinction between universal distributional convergence under a small initial expected gap and variance convergence requiring the stronger loss-control conditions. Audit receipts accompany this release. No assertion of external acceptance, formal certification, or verified implementation performance.

## 1. Statement, scope, and prior

Let \(d\ge1\). Observe \(n\) iid uniform points in \([0,1]^d\) sequentially, choosing irreversibly an increasing subsequence in the strict coordinatewise order. Policies may depend on all previous observations and on independent randomization, but not on future observations. Start from a deterministic feasible last point \(s=s_n\), whose remaining orthant volume is \(w_n=\prod_{j=1}^d(1-s_j)\); let \(x_n=nw_n\to\infty\). A known continuous product distribution reduces to this setup by the probability integral transform. Let \(L_n\) be the selected length under a policy, and \(V_n(w_n)\) the optimal expected length. Put
\[
 \alpha=\frac1{d+1},\qquad C=[(d+1)!]^{-\alpha},\qquad
 c=\frac{C}{\alpha},\quad b=-\frac{d}{2(d+1)(d+2)},\quad
 a_d=\frac{2}{(d+1)(d+2)}.
\]
The companion mean theorem gives uniformly all \(k,w\)
\[
 V_k(w)=c(kw)^\alpha+b\log(1+kw)+O_d(1), \tag{1}
\]
and the adaptive product-volume rule accepting feasible candidates with relative log-volume loss \(y\le[C((k-1)w)^\alpha]^{-1}\) when \(k>1\) has a uniformly bounded gap in (1). At \(k=1\) it accepts every feasible candidate.

**Theorem A (universality across mean-near-optimal policies).** For any sequence of nonanticipating policies whose expected gap from optimum satisfies
\[
 V_n(w_n)-\mathbb E L_n=o(x_n^{\alpha/2}),
 \tag{2}
\]
one has the central limit theorem
\[
 \frac{L_n-cx_n^\alpha-b\log(1+x_n)}{x_n^{\alpha/2}}
    \Longrightarrow N(0,a_dc).
 \tag{3}
\]
In particular this holds for every \(O(1)\)-optimal policy, with no Markov assumption, no regularity assumptions on its acceptance regions, and no Poissonization. One may replace the displayed centering by \(\mathbb E L_n\), \(V_n(w_n)\), or just \(cx_n^\alpha\).

**Theorem B (exact variance for optimal and explicit policies).** For the optimal Bellman policy, and for the indicated explicit product-volume policy (from every \(x_n\to\infty\)),
\[
 \mathbb E\left[\left(\frac{L_n-cx_n^\alpha-b\log(1+x_n)}
                     {x_n^{\alpha/2}}\right)^2\right]
 \longrightarrow a_dc,\qquad
 \operatorname{Var}L_n\sim a_dc\,x_n^\alpha. \tag{4}
\]
The same conclusion holds for policies with a uniform bounded conditional expected continuation gap at every history, and a uniform bound on the actual single-step lost test gain as precisely specified in §7.

The variance conclusion does not follow from an \(O(1)\) initial expected gap alone: there are such policies with the same CLT (3) and asymptotic variance coefficient \(a_dc+c^2\) at \(w_n=1\), by a deliberate rare aborted run (§8). Thus the distinction between distributional universality and second-moment universality is essential.

The model is the final multidimensional question in A. Arlotto, Y. Wei, X. Xie, *An adaptive O(log n)-optimal policy for the online selection of a monotone subsequence from a random sample*, Random Structures & Algorithms 52 (2018), 41–53, DOI [10.1002/rsa.20728](https://doi.org/10.1002/rsa.20728), [arXiv:1605.03998v2](https://arxiv.org/abs/1605.03998), §6 physical PDF p.11. Their question about the logarithmic gap is answered in the companion; this manuscript goes further to fluctuation laws for deterministic horizons. Arlotto, Nguyen and Steele, *Optimal online selection of a monotone subsequence: a central limit theorem*, SPA125 (2015), 3596–3622, earlier prove the optimal one-dimensional fixed-sample CLT with variance asymptotic \(\sqrt{2n}/3\). We do not claim this result new. Gnedin and Seksenbayev's one-dimensional Poisson results and general multidimensional extension remark, discussed in §9, are also prior. The proposed distinction here is the explicit deterministic-horizon all-dimensional limit, the law for **every** sufficiently mean-near-optimal policy, and the precise second-moment distinction, not an original one-dimensional optimal or Poisson CLT.

## 2. A test potential and deterministic summability

At any time with \(k\) observations remaining including the upcoming one, let \(w\) be the current residual volume and put \(x=kw\), \(t=(k-1)w=x-w\). Given the past, the new observation is feasible with probability \(w\). Conditional on feasibility its relative remaining volume \(r\) satisfies \(Y=-\log r\sim\Gamma(d,1)\) with density
\[
 \rho(y)=y^{d-1}e^{-y}/(d-1)!,\qquad y>0.
\]
If it is accepted then the next scalar state \(x'\) is \(tr\), and if rejected \(x'=t\). In either case \(x'\le t\le x\), since the time horizon counts every observation. With a feasible candidate all future accepted points remain in the current feasible orthant. Conditional on the present history the number of future points in this orthant is binomial with parameters \(k,w\), so its conditional second moment is at most \(x+x^2\), independent of which policy is used.

Choose a nondecreasing continuous test potential \(F:[0,\infty)\to\mathbb R\) equal to \(ct^\alpha+b\log t\) for all sufficiently large \(t\), for instance constantly extended below a cutoff where the formula is strictly increasing. Its difference from \(ct^\alpha+b\log(1+t)\) is uniformly bounded. It follows from (1) that
\[
 \sup_{k,w}|V_k(w)-F(kw)|\le K_0<\infty. \tag{5}
\]
The companion Bellman expansion (with tunable \(K=0\)) gives, putting
\[
 g(t,y)=1+F(te^{-y})-F(t),\qquad
 G(t)=\int_0^\infty (g(t,y))_+\,\rho(y)dy,
\]
the asymptotic
\[
 G(t)=Ct^{\alpha-1}+b/t+O_d(t^{-1-\alpha})
      =F'(t)+O_d(t^{-1-\alpha}). \tag{6}
\]
We recall the relevant calculation so as to make the fluctuation estimates explicit. With \(h(t)=1/(Ct^\alpha)\), replacing \(y\) by \(h u\) gives, uniformly for bounded \(u\),
\[
 F(t)-F(te^{-hu})
  =u+h(bu-\alpha u^2/2)+O_d(h^2). \tag{7}
\]
The unique positive-gain threshold is \(H(t)=h(t)(1+O_d(h(t)))\). Indeed \(F\) is strictly increasing in its large-argument interval and the gain is eventually negative when \(te^{-y}\) falls below that interval, and the derivative with respect to \(u\) in (7) tends uniformly to one near 1. Integration of the positive gain over \(0\le u\le H/h\) gives zeroth and first coefficients \(1/[d(d+1)]\) and \((1+\alpha/2)/(d+2)-(1+b)/(d+1)\). Multiplying by \(h^d/(d-1)!\), using \(h^{d+1}=(d+1)!/t\), gives the leading coefficient \(C\) and next coefficient \(-db-d/(2(d+2))=b\), which is (6). The analytic local threshold and integrand expansions have ordinary bounded Taylor remainders on a fixed compact interval, so the error in (6) is a bound for all sufficiently large \(t\), not a formal asymptotic only.

Since \(F''(t)=O_d(t^{\alpha-2})\), Taylor expansion for every \(w\in[0,1]\) and \(t\) above a fixed large cutoff gives
\[
 |wG(t)-[F(t+w)-F(t)]|
 \le C_1 w t^{-1-\alpha}.
 \tag{8}
\]
For the finite step error use \(w^2 t^{\alpha-2}\le w t^{-1-\alpha}\) since \(\alpha\le1/2\) and \(t\ge1\). All constants hereafter can depend on \(d\) and on a fixed cutoff, never on \(n,w_n\) or the policy.

Choose a fixed large \(T\ge1\) such that (6)–(8) and local threshold estimates used below hold whenever \(t\ge T\). Follow the path while the upcoming step has \(t\ge T\). Stop just before the first step with \(t<T\); if the sample horizon ends earlier, the remaining state is zero. Since \(x'\le t\), these are exactly an initial random block of large steps. Stopping is determined by the history before the next observation and is thus a predictable stopping rule for the per-observation sums. At stopping the remaining state \(x_*\le T+1\), including the possibility that the initial state already meets this bound.

The pathwise sum of the remainders (8) over all large steps is bounded absolutely by a finite constant independent of every path. Indeed the intervals \([t,t+w]=[x-w,x]\) in the scalar volume-horizon variable have disjoint interiors along the path: the next state is at most \(t\). For any decreasing power \(f(u)=u^{-\beta}\), \(t\ge T,\ w\le1\), the inequality \(w f(t)\le (1+1/T)^\beta\int_t^{t+w}f(u)du\) holds, by comparison of the endpoints. Therefore
\[
 \sum_{\rm large} w t^{-1-\alpha}
 \le C_2\int_T^\infty u^{-1-\alpha}du<\infty. \tag{9}
\]
This is the critical deterministic bound; a naive sum over the calendar step index with uncontrolled volume would not establish the result.

## 3. Test-optimal marks and martingale representation for arbitrary policies

On each large step define the test-optimal acceptance indicator \(I^*\): it is one exactly if the candidate is feasible and \(g(t,Y)>0\). Let \(I\) be the actual policy's selection indicator, zero on infeasible candidates. Put
\[
 Z=1_{\{\mathrm{feasible}\}}(g(t,Y))_+,\qquad
 \ell=Z-I g(t,Y)\ge0,
 \tag{10}
\]
where on infeasible points the right product is interpreted as zero. The value \(Z\) is a hypothetical immediate gain computed in the **actual current state**, not a counterfactual trajectory under another policy. Because \(F\) is nondecreasing, \(0\le Z\le1\). The lost test gain \(\ell\) is zero for agreement with \(I^*\) and equals \(|g|\) for a mismatch (irrelevant ties have zero gain). For policy randomization the identity is pathwise after including the decision randomness. We use the natural filtration of previous observations and any randomness already used, and require that future observations remain iid and independent of it. Conditional on the preceding history \(\mathcal F\), 
\[
 EZ\mid\mathcal F=wG(t),\qquad EI^*\mid\mathcal F=p=w\int_0^{H(t)}\rho(y)dy.
\]
Thus \(M=Z-E[Z\mid\mathcal F]\) is a martingale difference bounded in absolute value by one.

For the actual scalar next state \(x'\), the identity
\[
 I+F(x')-F(x)
   = I g(t,Y)-[F(t+w)-F(t)]
   = M-\ell+\{wG(t)-[F(t+w)-F(t)]\} \tag{11}
\]
holds on every large step, both for acceptance and rejection. Telescoping over the large block and adding the selected count from the remaining small block gives the exact representation
\[
 L_n-F(x_n)=\mathcal M_n-\mathcal L_n+\mathcal E_n,\qquad
 \mathcal M_n=\sum_{\rm large}M,\quad
 \mathcal L_n=\sum_{\rm large}\ell\ge0,\quad
 \sup_n E|\mathcal E_n|^2<\infty. \tag{12}
\]
Here the pathwise cumulative bracket error in (11) is bounded by (8)–(9), the terminal potential \(F(x_*)\) is bounded, and the small-block selected count is dominated conditionally by \(\mathrm{Bin}(k_*,w_*)\) whose second moment is at most \((T+1)+(T+1)^2\). This remains valid for arbitrary policy/history-dependent decisions; the unused observations after a finite predictable stopping index are still iid, by conditioning on the stopping index and history. For a path with no large step the same bounds hold directly. Fill all following increments of \(\mathcal M_n\) with zero to have a standard \(n\)-step array.

The martingale sum has mean zero. From (5), (12) and the assumed expected policy gap \(\Delta_n=V_n(w_n)-E L_n\ge0\),
\[
 E\mathcal L_n
 =F(x_n)-E L_n+E\mathcal E_n
 \le K_1+\Delta_n. \tag{13}
\]
In particular under (2) we have \(\mathcal L_n=o_P(x_n^{\alpha/2})\) by Markov, and also convergence to zero in \(L^1\) after that scaling. This step requires only the *initial* gap (2), not that each continuation is near optimal.

## 4. Quadratic variation and the number of test acceptances

For large \(t\),
\[
 p=w\,h(t)^d/d!\,(1+O_d(h(t)))\le C_3 w t^{\alpha-1}.
 \tag{14}
\]
The same disjoint-interval argument as (9) with power \(1-\alpha>0\) gives a deterministic pathwise bound
\[
 \sum_{\rm large}p \le C_4 x_n^\alpha. \tag{15}
\]
The bound remains true with \(C_4(T')^\alpha\) restricted to states \(t\le T'\), for any \(T'\ge T\), by limiting the integration range to \(T'+1\). Given the preceding history, \(EM^2\le EZ^2\le p\); hence \(E\mathcal M_n^2\le C_4x_n^\alpha\). From (12), (13) and \(F(x_n)\sim c x_n^\alpha\) it follows that
\[
 L_n/x_n^\alpha\longrightarrow c
 \quad\text{in probability}, \tag{16}
\]
since \(\mathcal M_n/x_n^\alpha\to0\) in \(L^2\), the nonnegative loss is of mean \(o(x_n^{\alpha/2})+O(1)\), and \(\mathcal E_n\) is bounded in \(L^2\).

We next prove that the sum of the conditional test-acceptance probabilities has the same limit. From (7) and the exact derivative
\[
 \frac{\partial}{\partial y}[F(t)-F(te^{-y})]
    = C (te^{-y})^\alpha+b
\]
when the argument is large, the set of feasible \(y\) satisfying \(|g(t,y)|\le\delta\), \(0<\delta\le1/2\), is contained in an interval of length \(C_5\delta h(t)\) inside \([c_5 h(t), C_6 h(t)]\), uniformly all \(t\ge T\), after increasing the fixed cutoff if needed. Indeed at the rescaled \(u\) endpoints of a fixed interval about \([1/2,3/2]\) the monotone decrement spans \([1-\delta,1+\delta]\) for all sufficiently large \(t\), and it has derivative in \(u\) bounded below by a positive constant throughout a slightly wider compact interval. The small-argument extension has decrement strictly greater than \(3/2\), so creates no second band. The gamma density is bounded there by \(C h^{d-1}\) and the actual feasibility factor is \(w\), hence
\[
 P(\mathrm{feasible},\,|g|\le\delta\mid\mathcal F)
       \le C_7\delta\,p. \tag{17}
\]
The positive \(p\) is comparable to \(w h^d\) uniformly for \(t\ge T\); if \(w=0\), there is no large step.

For any mismatch outside the band, \(\ell>\delta\). The expected number of mismatches of actual and test indicators over large steps is therefore bounded by
\[
 E\sum_{\rm large}|I-I^*|
      \le (K_1+\Delta_n)/\delta + C_7\delta\, C_4 x_n^\alpha.
 \tag{18}
\]
For any fixed \(\delta>0\) the first term is \(o(x_n^\alpha)\) by (2). Divide by \(x_n^\alpha\), take limsup and then \(\delta\downarrow0\). This proves the normalized number of mismatches tends to zero in \(L^1\). Note that mismatches at infeasible observations cannot occur; there is no artificial unit mass at zero gain in the band bound. Actual policies need not have threshold acceptance sets.

The sum \(\sum_{\rm large}(I^*-p)\) is another bounded martingale difference sum of second moment at most \(E\sum p=O(x_n^\alpha)\). The number of actual accepted observations outside the large block is uniformly bounded in \(L^2\). It follows from (16), (18) and this martingale bound that
\[
 \sum_{\rm large}p/x_n^\alpha\longrightarrow c
 \quad\text{in probability and in }L^1, \tag{19}
\]
the \(L^1\) conclusion from the deterministic uniform upper bound (15).

## 5. Exact conditional variance ratio

The conditional second moment of the test gain is
\[
 EZ^2\mid\mathcal F
 =w\int_0^{H(t)}g(t,y)^2\rho(y)dy.
\]
Use \(y=h(t)u\), the uniform expansion (7), and the cutoff ratio \(H/h\to1\). The integrand \(g^2\to(1-u)^2\) uniformly on bounded rescaled intervals. Thus, uniformly for all large \(t\) and all \(w>0\), 
\[
 \frac{EZ^2\mid\mathcal F}{p}
 \longrightarrow d\int_0^1 (1-u)^2u^{d-1}du
 =\frac{2}{(d+1)(d+2)}=a_d.
 \tag{20}
\]
In the expression \(d\int\), the denominator integral is \(\int_0^1u^{d-1}du=1/d\); evaluating this beta integral gives the displayed coefficient. The square of the conditional mean has relative size at most \(p\) since \(0\le Z\le I^*\), and \(p\le C_3 t^{\alpha-1}\to0\) uniformly in \(w\le1\). It follows that the conditional variance ratio \(E[M^2\mid\mathcal F]/p\to a_d\).

Terms from the bounded state-size interval \(T\le t\le T'\) contribute at most a fixed \(O((T'+1)^\alpha)\) by (15) restricted to that interval. The remaining terms have variance ratio uniformly within an error tending to zero as \(T'\to\infty\). Using (19) and (15) gives
\[
 \frac{\langle\mathcal M_n\rangle}{x_n^\alpha}
 = \frac{1}{x_n^\alpha}\sum_{\rm large} E[M^2\mid\mathcal F]
 \longrightarrow a_dc
 \quad\text{in probability and in }L^1. \tag{21}
\]
This applies to every policy meeting initial gap (2), not merely the explicit threshold policy.

## 6. Central limit theorem

Apply the standard triangular-array martingale CLT (e.g. Hall and Heyde, *Martingale Limit Theory and Its Application*, 1980, conditional variance formulation) to \(\mathcal M_n/x_n^{\alpha/2}\). The individual array increments are bounded by \(x_n^{-\alpha/2}\to0\), giving conditional Lindeberg directly. Their cumulative conditional variance converges to the deterministic positive constant \(a_dc\) by (21); it is deterministically bounded uniformly by (15). Hence
\[
 \mathcal M_n/x_n^{\alpha/2}\Longrightarrow N(0,a_dc).
\]
This is an ordinary martingale CLT with a deterministic variance, requiring no stable convergence or assumption that filtrations of different policies are coupled across rows. From (12), (13) and (2), \(\mathcal L_n/x_n^{\alpha/2}\to0\) in \(L^1\), \(\mathcal E_n/x_n^{\alpha/2}\to0\) in \(L^2\). Slutsky gives (3), as \(F(x_n)\) differs from the displayed centering by \(O(1)\). Equivalence of mean/optimal/leading-order centerings follows from (1), (2), and \(\log(1+x)=o(x^{\alpha/2})\). This proves Theorem A including any deterministic starting volumes \(w_n\) with \(nw_n\to\infty\).

## 7. Actual second moments under uniform continuation gaps

Assume the policy has a uniform bounded conditional expected gap from optimum at **every** history, for the remaining problem determined by that history (with all future choices made using the actual continuation strategy, possibly history dependent). More precisely for all histories with \(k\) remaining observations and residual volume \(w\), its conditional expected future selected count is at least \(V_k(w)-K_2\). Also assume its per-step realized loss \(\ell\) on large steps is at most a fixed constant \(K_3\). Then
\[
 E\mathcal L_n^2=O(1). \tag{22}
\]

To prove this, apply the representation (12) afresh conditional on any such history and with its own remaining horizon and current volume. All pathwise residual bounds and conditional small-block second moment bounds are uniform over histories, so (13) implies that the conditional expected sum of all **future** large-step losses is bounded by \(K_4\), after every observation. This applies also when the remaining process has stopped its large block, in which case future large losses are zero. In particular, the initial expected total loss is \(O(1)\). Enumerating the finitely many observation indices with future zero losses after stopping, condition on the filtration just after observation \(i\) (so \(\ell_i\) is measurable) to obtain
\[
 E\left(\sum_i\ell_i\right)^2
 =\sum_i E\ell_i^2+2\sum_i E[\ell_i E(\sum_{j>i}\ell_j\mid\mathcal F_i)]
 \le (K_3+2K_4) E\sum_i\ell_i=O(1).
\]
This proves (22). Our argument uses actual expected continuation gaps; an unconditional average gap at the initial state cannot justify this conditional bound.

For the optimal Bellman policy the uniform continuation gap is zero. Its per-step loss is also bounded: if \(g_V=1+V_{k-1}(wr)-V_{k-1}(w)\), its chosen action is optimal for \(g_V\). At any mismatch with \(I^*\), \(g_V\) and \(g\) have opposite weak signs (with arbitrary tie actions), so \(\ell=|g|\le|g-g_V|\le2K_0\) by (5). For the explicit product-volume rule of the companion, its continuation gap bound is uniform by that theorem, and its only mismatches with the \(F\)-test threshold occur between \(h(t)\) and \(H(t)=h(t)(1+O(h(t)))\). By (7) the gain there is uniformly bounded (indeed of order \(h(t)\) for large \(t\)). Thus both policies meet the assumptions.

Now (21) implies \(E\mathcal M_n^2/x_n^\alpha=E\langle\mathcal M_n\rangle/x_n^\alpha\to a_dc\). The error \(-\mathcal L_n+\mathcal E_n\) in (12) has bounded \(L^2\)-norm by (22) and §3. Cauchy–Schwarz shows that the mixed term divided by \(x_n^\alpha\) tends to zero, since \(E\mathcal M_n^2=O(x_n^\alpha)\); the squared error divided by \(x_n^\alpha\) also vanishes. Hence the squared centered and scaled selected length has the second-moment limit \(a_dc\). Its mean after scaling tends to zero by (1) and the bounded optimality gap. This proves (4), including the variance asymptotic and the stated strong-continuation class.

For \(d=1\), \(a_d=1/3\) and \(c=\sqrt2\), agreeing with the known optimal fixed-horizon variance and CLT. For \(d=2\), the variance is asymptotic to \((1/6)(3/6^{1/3})n^{1/3}\); the fluctuation scale is \(n^{1/6}\). The variance-to-mean ratio tends to \(2/[(d+1)(d+2)]\).

## 8. Why an initial mean gap is not enough for variance

Take the standard initial volume one and a policy which always rejects the first observation. If its first coordinate is at most \(n^{-\alpha}\), reject every remaining point. Otherwise run the optimal policy for the remaining \(n-1\) independent points from the unchanged zero state. This is a nonrandomized nonanticipating policy; the first coordinate provides a Bernoulli event of probability \(p_n=n^{-\alpha}\) independently of the remaining points. If \(L^*_{n-1}\) denotes the optimal-policy length, the law of the resulting \(L_n\) is the mixture \(0\) with probability \(p_n\) and \(L^*_{n-1}\) otherwise. Its gap from \(V_n(1)\) is bounded: \(V_n(1)-V_{n-1}(1)\le1\) (one additional observation cannot improve expected optimal length by more than one; restrict an optimal \(n\)-step policy to its first \(n-1\) decisions) and \(p_n V_{n-1}(1)=O(1)\) by (1). Thus Theorem A yields the same CLT. But
\[
 \operatorname{Var}L_n
 =(1-p_n)\operatorname{Var}L^*_{n-1}
    +p_n(1-p_n)V_{n-1}(1)^2
 \sim (a_dc+c^2)n^\alpha
\]
by (4) for the optimal policy and (1) for its mean. It does not meet the uniform continuation requirement on the aborted exceptional histories. This proves a precise obstruction to claiming that all bounded-mean-gap policies share the same variance merely because they share a CLT.

## 9. Source and novelty qualifications

The companion mean theorem is the deterministic-horizon strengthening of Arlotto–Wei–Xie's §6 multidimensional adaptive-gap question, DOI10.1002/rsa.20728, arXiv:1605.03998v2. Baryshnikov–Gnedin, *Sequential selection of an increasing sequence from a multidimensional random sample*, Ann. Appl. Probab.10 (2000),258–267, DOI10.1214/aoap/1019737672, already prove the all-dimensional leading expected length. Seksenbayev, Acta Appl. Math.174 (2021),6, DOI10.1007/s10440-021-00424-3, provides the one-dimensional fixed-horizon logarithmic expansion, bounded gap rules and comparison method. These are not new. The companion mean comparison proof supplies (1) and the all-state constant-gap policy for our argument.

Arlotto–Nguyen–Steele, SPA125 (2015),3596–3622, *Optimal online selection of a monotone subsequence: a central limit theorem*, contains the one-dimensional optimal fixed-sample CLT and its variance. Bruss–Delbaen's prior Poisson limit theorem and Gnedin–Seksenbayev, *Asymptotics and renewal approximation in the online selection of increasing subsequence*, Bernoulli27(3) (2021), DOI10.3150/20-BEJ1294, arXiv:1904.11213, supply refined one-dimensional Poisson asymptotics and CLT. Gnedin–Seksenbayev, *Diffusion approximations in the online increasing subsequence problem*, SPA139 (2021),298–320, DOI10.1016/j.spa.2021.06.001, arXiv:2001.02249, treats structured near-optimal Poisson strategies and joint functional limits. Gnedin's 2019 CIRM lecture slides p.23 https://www.cirm-math.fr/RepOrga/1940/Slides/Gnedin.pdf explicitly mention the extension of Poisson asymptotics and CLT methods to multidimensional marks; that observation is credited and must not be represented as an unsolved broad claim. Our result is for deterministic observation counts, gives a dimension-explicit variance constant, and permits arbitrary adapted policies under only the expected-gap condition (2) for distributional convergence, with an additional sharp caveat for second moments. It does not assert a joint functional multidimensional process limit.

Conventional exact-topic search for multidimensional fixed-horizon online increasing subsequence CLT and near-optimal policy variance retrieved these sources and adjacent quicker-selection literature, without a matching arbitrary-policy deterministic-horizon theorem. Direct WRS supplemental search of 12,447 works by a separate research lane returned zero for exact source IDs 1605.03998, 1904.11213, 2001.02249 and phrase multidimensional online increasing subsequence central limit theorem; broader online increasing subsequence returned only an unrelated spanning-tree greedy result. Priority provisional despite the two internal mathematical reviews. The general martingale CLT and potential-based martingale decompositions are classical ingredients, not claimed novel.
