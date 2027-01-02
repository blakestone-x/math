# Log-free matching estimation and simultaneous time-uniform sparse-objective risk in imperfectly observed networks

January 2, 2027. Short companion; distinct from medium-time induced giant connectivity. Candidate for independent review.

## 1. Source and statement

D. Aldous and X. Li, *A framework for imperfectly observed networks*, J. Stat. Phys. (2018), DOI [10.1007/s10955-017-1838-3](https://doi.org/10.1007/s10955-017-1838-3), [actual author PDF](https://www.stat.berkeley.edu/~aldous/Papers/aldous_li.pdf), §3, pp. 7–13, study maximum-weight matching in a graph observed through independent rate-\(w_e\) Poisson edge counts \(N_e(t)\). For even \(n\), their matching family consists of all perfect matchings of the complete vertex set, assigning weight zero to absent edges. The target \(\Gamma_1(w)\) is the maximum of the matching weights.

Their Proposition 1, printed p. 8, Eqs. (6)–(7), controls the errors of the repeated-edge estimator \(\Gamma_2\), which counts an observed edge only if its count is at least two. Under the bound \(w_e\le1\), its normalized expected negative error is at most \(t^{-1/2}+(1+\log t)/(2t)\), and under the stronger maximum total interaction rate \(w_v\le1\), its normalized expected positive error is \(O(t^{-1/2}\log t)\). They explicitly note that the order \(t^{-1/2}\) is best possible on the single-edge example. Their §3 also motivates \(\Gamma_2\) as preferable to the naive estimator for diffuse networks at modest times. Xiang Li's Berkeley Ph.D. dissertation, *Inference on graphs: from probability methods to deep neural networks*, Chapter 4, Eqs. (4.5)–(4.6), [institutional PDF](https://escholarship.org/content/qt29k2m4p2/qt29k2m4p2_noSplash_231b87bce5d79fe18983da4e3f854ecf.pdf), repeats the logarithmic upper estimate.

Here a simple Euclidean comparison removes that logarithmic loss for both estimators, strengthens the result to root mean-square error, requires only a bound on the **average** total interaction rate, and treats simultaneously every sparse linear graph objective, with a time-uniform version. The method does not attempt relative accuracy for sparse, diffuse targets whose value itself tends to zero, nor refute the source's specific relative-error motivation at fixed modest observation times. It is an additive uniform-risk theorem in the same large-\(t\) regime as Proposition 1.

For a finite set of possible edges \(E\), let \(w_e\ge0\) and \(W=\sum_{e\in E} w_e\). For any \(t>0\) write
\[
             \widehat w_e(t)=N_e(t)/t,\qquad
             \widetilde w_e(t)=N_e(t)\mathbf1_{\{N_e(t)\ge2\}}/t .
\]
Let \(\mathcal A\) be a nonempty collection of subsets of \(E\) all of size at most \(k\). Define
\[
                  F_{\mathcal A}(w)=\max_{A\in\mathcal A}
                                             \sum_{e\in A}w_e .
\]
All extrema are finite. The same statements below hold for minima, and for weighted linear objectives with coefficient vectors of Euclidean norm at most \(\sqrt{k}\) (not necessarily indicators). There is no restriction on the cardinality of the objective family other than finiteness of the indicator coordinate set, and no computational complexity assumption.

**Theorem 1 (simultaneous sparse objective risk).** For every rate vector and every \(t>0\),
\[
 \mathbb E\left[\sup_{\mathcal A}
          |F_{\mathcal A}(\widehat w(t))-F_{\mathcal A}(w)|^2\right]
                         \ \le\ kW/t,                         \tag{1}
\]
where the supremum is over all nonempty sparse families as specified. For the repeated-edge estimator one has
\[
 \mathbb E\left[\sup_{\mathcal A}
          |F_{\mathcal A}(\widetilde w(t))-F_{\mathcal A}(w)|^2\right]
                    \ \le\ (1+2e^{-3/2})kW/t.               \tag{2}
\]
For the ordinary empirical rates, an all-times simultaneous version is
\[
 \mathbb E\left[\sup_{t\ge T}\sup_{\mathcal A}
          |F_{\mathcal A}(\widehat w(t))-F_{\mathcal A}(w)|^2\right]
                          \ \le\ 4kW/T \qquad(T>0).           \tag{3}
\]
The bounds are for the same single observation of the Poisson processes, even if a family is selected using the data. Thus they give, by Markov's inequality, simultaneous confidence bounds over all these choices, including arbitrary data-dependent observation times \(t\ge T\) in (3). For every possible finite graph on \(n\) vertices, write \(\overline D=2W/n\) for the average total rate. For the normalized maximum matching weight and either estimator, (1)–(2) imply
\[
 \left\|\frac{\Gamma_1(\widehat w(t))-\Gamma_1(w)}{n}\right\|_{L^2}
                   \le\frac12\sqrt{\overline D/t},             \tag{4}
\]
\[
 \left\|\frac{\Gamma_1(\widetilde w(t))-\Gamma_1(w)}{n}\right\|_{L^2}
          \le\frac12\sqrt{(1+2e^{-3/2})\overline D/t}.         \tag{5}
\]
In the source's terminology \(\Gamma_1(\widetilde w(t))=\Gamma_2(G^{\mathrm{obs}}(t))\). Consequently, under the source's stronger normalization \(\max_v w_v\le1\), both its positive and negative normalized mean errors are \(O(t^{-1/2})\) for either estimator, uniformly over the number of vertices. The same holds under \(\overline D\le1\) alone. The all-times \(L^2\) bound for the supremum in (4) is \(\sqrt{\overline D/T}\).

**Theorem 2 (sharp uniform statistical order).** Let \(t\ge1\). On the class of all finite weighted networks with average total rate at most one, no estimator (even using all Poisson arrival times up to \(t\)) can have uniformly normalized expected absolute maximum-matching-weight error smaller than \(c/\sqrt t\), for an absolute \(c>0\). The same lower bound holds on the smaller maximum-vertex-rate-bounded class. Thus both estimators above attain the minimax order uniformly in network size, without a logarithmic factor. The lower bound is witnessed at \(n=2\), not asserted as a dimension-specific minimax lower bound with \(n\to\infty\).

## 2. Deterministic support-function comparison

For every two rate vectors \(z,w\in\mathbb R^E\), and every allowed family,
\[
 |F_{\mathcal A}(z)-F_{\mathcal A}(w)|
       \le \max_{A\in\mathcal A}|\langle\mathbf1_A,z-w\rangle|
       \le \sqrt{k}\|z-w\|_2 .                               \tag{6}
\]
The first inequality follows by evaluating each maximum at a maximizer of the other, and the second by Cauchy–Schwarz. The same reasoning applies to minima, or to a supremum over any bounded collection of coefficient vectors with norms at most \(\sqrt k\) (whether the supremum is attained is immaterial, using approximation). In particular the upper bound does not depend on the family, so it remains valid for the simultaneous supremum in (1). Taking all possible indicator families poses no measurability issue, since \(E\) is finite; equivalently the largest error over families equals the maximum error over a single indicator chosen from all subsets of size at most \(k\).

This elementary Euclidean comparison is the only structural ingredient. It avoids separate estimates for large and small edge weights, an entropy union bound over matchings, and any assumption on local compactness or diffuseness.

For each edge the empirical rate is unbiased and has variance \(w_e/t\), hence
\[
                     \mathbb E\|\widehat w(t)-w\|_2^2=W/t .
\]
Take (6) squared and averaged to prove (1). If \(\mu=t w_e\) and \(N\sim\operatorname{Poisson}(\mu)\), the corresponding repeated-edge squared error before dividing by \(t^2\) is exactly
\[
 \begin{split}
 \mathbb E(N\mathbf1_{\{N\ge2\}}-\mu)^2
 &= \mathbb E(N-\mu-\mathbf1_{\{N=1\}})^2\\
 &= \mu+\Pr(N=1)(2\mu-1)\\
 &= \mu[1+(2\mu-1)e^{-\mu}]\\
 &\le (1+2e^{-3/2})\mu .
 \end{split}                                                  \tag{7}
\]
The multiplier \((2\mu-1)e^{-\mu}\) has derivative \((3-2\mu)e^{-\mu}\), attaining its global maximum \(2e^{-3/2}\) at \(3/2\). The case \(\mu=0\) gives zero directly. Summing (7) over all edges and applying (6) proves (2). Both estimators are therefore controlled in RMS, not only in mean absolute difference.

For a matching, the number of edges is at most \(\lfloor n/2\rfloor\); for the complete perfect-matching family when \(n\) is even it is exactly \(n/2\). Substitute \(k\le n/2\) and \(W=n\overline D/2\) in (1)–(2) and divide by \(n^2\), giving (4)–(5). Mean absolute error and each one-sided mean error are no larger, by Cauchy–Schwarz. More generally the same estimate applies to any forest weight maximum, spanning-tree weight minimum or maximum, bounded-size motif edge-weight sum extremum, and degree-capped edge subgraph objective, when the admissible sets have a stated edge count bound, even if their optimizing sets are chosen from the data. This is an additive risk statement about the objective value; it does not assert reconstruction of the maximizing edge set.

## 3. Reverse martingale and all-time sparse comparisons

There is a sharp simplification for using the whole observation history. For \(0<s<t\) and each edge, conditional on \(N_e(t)=j\), the count \(N_e(s)\) is binomial \(\operatorname{Bin}(j,s/t)\). This is the standard homogeneous Poisson split and is independent of all arrival increments strictly after \(t\). Define the decreasing filtration
\[
 \mathcal G_t=\sigma\{N_e(t), N_e(v)-N_e(t):
                           e\in E,\ v\ge t\}.
\]
It is decreasing because \(N_e(u)\) and all increments after \(u\ge t\) can be recovered from the data in \(\mathcal G_t\). Independence across edges and of disjoint time increments gives exactly
\[
       \mathbb E[\widehat w(s)-w\mid\mathcal G_t]
                                      =\widehat w(t)-w.
\]
Thus the centered empirical rate vector is a reverse martingale. This does not require knowing \(w\) to calculate the empirical vector; the assertion is an identity of conditional expectations for every fixed true parameter.

Take any finite increasing list of deterministic times \(T=t_0<t_1<\cdots<t_m\). Reverse their order to obtain an ordinary square-integrable vector-valued martingale with final vector \(\widehat w(T)-w\). Its Euclidean norm is a submartingale by conditional Jensen. The usual \(L^2\) Doob maximal inequality yields
\[
 \mathbb E\max_{0\le j\le m}\|\widehat w(t_j)-w\|_2^2
                            \le4\mathbb E\|\widehat w(T)-w\|_2^2
                            =4W/T.
\]
Exhaust a countable dense subset of \([T,\infty)\) containing \(T\) by finite subsets and use monotone convergence. The Poisson paths are right continuous and locally finite almost surely; since \(T>0\), each empirical rate path is right continuous as well. On that event the supremum over the dense subset equals the supremum over all times \(t\ge T\), by approaching any fixed \(t\) from the right. It follows that the displayed estimate holds for the full all-time supremum. Apply (6) pointwise in family and time to obtain (3), including the simultaneous confidence interpretation.

This time-uniform argument does not invoke optional stopping for a reverse martingale at a forward stopping time. Rather, the probability-one supremum bound directly dominates every data-dependent time in the indicated deterministic range. For example, for any \(\delta\in(0,1)\), simultaneously for all families and all \(t\ge T\), the absolute error is at most \(2\sqrt{kW/(T\delta)}\) with probability at least \(1-\delta\). The unknown total rate \(W\) can be replaced by any supplied valid upper bound, such as \(n/2\) in the normalized class. No claim of an exact confidence sequence boundary is made.

## 4. Minimax lower order in the source's uniform-size formulation

Consider \(n=2\) and one possible edge with unknown rate \(w\le1\). Its maximum matching value is just \(w\), so the desired normalized target is \(w/2\). Let \(w_0=1/2\), \(w_1=1/2+1/(4\sqrt t)\), \(t\ge1\). Both satisfy every source rate normalization. For the Poisson arrival processes on \([0,t]\), conditional on the total count the ordered arrival times have the same distribution (ordered independent uniforms on \([0,t]\)) under either rate. Therefore observing the whole trajectory does not give a testing advantage over observing the count; the joint likelihood ratio depends only on the count. The relative entropy of the two observation laws \(P_0,P_1\) is exactly
\[
                D(P_0\|P_1)
                     =t[w_0\log(w_0/w_1)+w_1-w_0]
                     \le t(w_1-w_0)^2/w_1\le1/8 .
\]
The first inequality follows from \(\log x\le x-1\), applied to \(x=w_0/w_1\). Pinsker's inequality gives \(\|P_0-P_1\|_{\rm TV}\le1/4\). For any possibly randomized estimator \(T\) of the normalized target, classify its output according to the nearer of \(w_0/2,w_1/2\), breaking a tie in a fixed way. On a classification error its absolute estimation error is at least half the separation
\[
                          \Delta=(w_1-w_0)/2=1/(8\sqrt t).
\]
Every such binary test has sum of its two error probabilities at least \(1-\|P_0-P_1\|_{\rm TV}\ge3/4\). (Independent randomization cannot improve this bound.) Hence
\[
                  \max_{i=0,1}\mathbb E_i |T-w_i/2|
                    \ge \Delta(3/4)/4
                    =3/(128\sqrt t).
\]
This proves Theorem 2 and, in combination with (4), gives the exact uniform minimax order for all network sizes. It is consistent with the authors' observation that the single-edge graph gives the \(t^{-1/2}\) scale, but supplies the lower bound for arbitrary estimators, not just the two empirical procedures. It does not assert a sharp minimax constant.

## 5. Prior and scope

The actual Aldous–Li primary Proposition 1 and the corresponding Xiang Li dissertation Chapter 4 were read directly. The printed logarithmic bound and single-edge remark are credited. The elementary support-function Lipschitz estimate, Poisson variances and split identity, Doob inequality and two-point statistical testing are classical tools, none claimed new. Our application gives a shorter additive RMS estimate than the paper's split-by-weight argument, removes the logarithm, weakens maximum to average degree, and makes arbitrary sparse-objective and time-uniform simultaneous inference explicit. It neither claims fixed-time diffuse relative-error improvement nor addresses the separate first-passage inference obstruction.

The [already independently audited January 2, 2027 Aldous–Li medium-time giant spectral/connectivity theorem](https://github.com/blakestone-x/math/blob/ef9803718649be7035043254a79ee691f2c363d9/Probability/AldousLi-ImperfectlyObservedNetworks-MediumTimeGiantSpectralGap-BidirectionalSharpLogObservation-CutPeeling-20270102/proof.md) treats a wholly different functional and does not use this argument. Earlier own Dec. 24 Bayesian and frequentist spectral-gap stopping rules also concern different spectral functionals. Fresh direct searches (January 2, 2027), including title, source Proposition 1, estimator rate, and broad Poisson weighted sparse-linear optimization aliases, returned the original paper, its expanded dissertation chapter and unrelated graph matching work, not an equivalent previous exact risk theorem for this model. A fresh WRS title-only raw index of 14,045 records and AIRR title-and-abstract catalog of 5,387 records (normalized unordered topic intersections) yielded no exact match; the only WRS result was imperfectly observed bandits, a different model. The own repository check found only unrelated spectral-gap stopping/observation-time results. This is a scoped prior check, not exhaustive world priority.

Three independent cold mathematical audits (director, combinatorics and discovery) completed without a gap. No claim of formalization or exhaustive priority.
