# Exact asymptotic reach from a weighted cloud under branching selection

Use either of the two lattice offspring laws from [4311](https://github.com/blakestone-x/math/blob/3085eff215298e0b3bb1b9ef9a64874cdce4bff5/science/computational-time/audits/4311-finite-height-boundary-barrier/theorem.md). Explicitly, with displacement \(\pm d\), \(d=\log 2\), the triples (number at \(+d\), number at \(-d\), probability numerator) are \((2,0,3),(1,4,1),(0,1,24)\) over 28 for A, and \((2,0,7),(0,8,1),(0,1,48)\) over 56 for B. The positive constants \(C_i\) are defined by \(2^r p_i(r)\to C_i\), where \(p_i(r)\) is the unrestricted single-seed probability of ever reaching \(rd\), as in [4313](https://github.com/blakestone-x/math/blob/09caa55bd9eb90add4f4394205aaf3aa0d03540d/science/computational-time/audits/4313-identical-marks-distinct-reach/theorem.md). Their strict separation \(C_A>C_B\) was verified in [4315](https://github.com/blakestone-x/math/blob/4040b5e8365704c8cf5339ecd383d46ea47d8527/science/computational-time/audits/4315-selected-seed-reach/reach-constants.md).

**Theorem.** In model \(i\), start from a deterministic cloud of \(1\) to \(N\) particles at sites \(-j_vd\), with integer \(j_v\ge0\). Retain the \(N\) rightmost children each generation, or all children if there are fewer. Let \(P_N(k)\) be the probability that a retained particle ever reaches \(kd\), for integer \(k\ge1\). Put
\[
 W=\sum_v2^{-j_v},\quad S=2^{-k}W,\quad
 W_{<a}=\sum_{j_v<a}2^{-j_v},\quad
 T_a=\frac{\sum_v2^{-j_v}(a-j_v)_+}{(a+k)W}
 \qquad(a\ge1\text{ integer}).
\]
There exists a deterministic sequence \(\varepsilon_i(k)\to0\), depending only on the law, such that uniformly in clouds, \(N\) and \(a\),
\[
 1-\exp[-(C_i-\varepsilon_i(k)) S T_a]
       -\frac{2^a W_{<a}}{N}
 \ \le P_N(k)\ \le\
 1-\exp[-(C_i+\varepsilon_i(k))S].
\tag{1}
\]
The lower bound can be clipped to zero if negative. In particular, if \(k\to\infty\) and \(S\to0\),
\[
 (C_i-o(1))T_a-\frac{W_{<a}}{W}\frac{2^{a+k}}{N}
   \ \le\ \frac{P_N(k)}{S}\ \le\ C_i+o(1).
\tag{2}
\]
If additionally \(k=o(\log N)\) and the offsets divided by \(\log N\) converge to zero under the probability weights \(2^{-j_v}/W\), then \(P_N(k)\sim C_i S\). Under the same sublogarithmic threshold and offset hypotheses, if instead \(S\to\lambda\in(0,\infty)\), then
\[
 P_N(k)\longrightarrow 1-\exp(-C_i\lambda).
\tag{3}
\]
For clouds identical in both models, (3) gives strict limits in this regime. In the rare regime the constants strictly differ after normalizing by the common \(S\). At thresholds \(k/\log_2N\to\gamma\in(0,1)\) the same estimate (2), with \(a=\lfloor(1-\gamma-\eta)\log_2N\rfloor\) and fixed \(0<\eta<1-\gamma\), gives a bound in terms of the actual weighted triangular statistic \(T_a\) with vanishing cap error, without assuming that statistic has a limit.

## Uniform single-line estimates

Both laws have expected counts \(1/4\) above and \(1\) below, so the tilt by \(e^{X}\) gives a simple symmetric walk on the \(d\)-lattice. Counting the first upper hit on each ancestral line via this tilt shows \(p_i(r)\le2^{-r}\): its expected count is \(2^{-r}\) times a walk hitting probability. In a strip whose distances from the upper wall are \(0,\ldots,K\), write \(u_r^{(K)}\) for the chance of an upper hit in a line started at distance \(r\) which never hit the lower wall before that success, and set \(f_r^{(K)}=2^r u_r^{(K)}\). Then \(f_0=1\), \(f_K=0\). With at most eight children, the union-versus-sum error at distance \(r\) is nonnegative and at most \(\binom82 2^{-2(r-1)}\): conditional on the displacement family, child subtrees are independent and each individual success probability is at most \(2^{-(r-1)}\). Therefore
\[
 0\le f_{r-1}^{(K)}-2 f_r^{(K)}+f_{r+1}^{(K)}
    \le 224\,2^{-r}.
\]
For \(b<r<K\), the difference between \(f_r^{(K)}\) and its affine interpolant from \(b\) to \(K\) is controlled by the Dirichlet Green kernel, with
\[
 0\le f_b^{(K)}\frac{K-r}{K-b}-f_r^{(K)}
 \le 224\frac{K-r}{K-b}\sum_{\ell>b}(\ell-b)2^{-\ell}
 = 448\,2^{-b}\frac{K-r}{K-b}.
\]
Here the kernel at \((r,\ell)\) is \((\min(r,\ell)-b)(K-\max(r,\ell))/(K-b)\), bounded by \((\ell-b)(K-r)/(K-b)\) in both orders of \(r,\ell\). For each fixed \(b\), \(f_b^{(K)}\uparrow 2^b p_i(b)\) since each successful lineage has a finite first-hit path. Given a tolerance, choose \(b\) large to control \(448\,2^{-b}\) and the difference between \(2^b p_i(b)\) and \(C_i\), then take \(k>b\) large so both \(f_b^{(K)}\) and \(K/(K-b)\) uniformly approximate their limits for \(K\ge k+1\). This yields
\[
 \delta_i(k)=\sup_{K>r\ge k}
 \left|\frac{2^r u_r^{(K)}}{1-r/K}-C_i\right|\longrightarrow0 .
\tag{4}
\]
Also \(\sup_{r\ge k}|2^r p_i(r)-C_i|\to0\). This proof of (4) is the strip argument of [4315](https://github.com/blakestone-x/math/blob/4040b5e8365704c8cf5339ecd383d46ea47d8527/science/computational-time/audits/4315-selected-seed-reach/theorem.md); it covers particles one step above the lower wall.

## Rank coupling and initial independence

For an upper bound, embed selection in a full unrestricted genealogical forest from all initial particles. Their independent success probabilities are \(q_v=p_i(k+j_v)\). Hence \(P_N(k)\le1-\prod_v(1-q_v)\).

For a lower bound, start an independent unrestricted forest only from the sites with \(j_v<a\), and kill a particle and its descendants at the first lower-wall hit \(-ad\). Do not kill at the upper wall in the coupling; stopping a successful line there would leave its first-hit event unchanged. Initially the killed cloud is dominated by the selected cloud in ordered ranks. Up to the first generation with more than \(N\) live particles in the killed cloud, match each killed particle to a distinct selected particle at least as high, draw one independent displacement family for each pair, and use independent draws for the other selected parents. For each surviving killed child a distinct selected-process child lies at least as high before selection; therefore top-\(N\) selection preserves ordered dominance whenever there are at most \(N\) live killed children. No claim is needed about the processes after overflow. The actual upper-hit chance in the killed forest, by independence between initial ancestors, is \(1-\prod_{j_v<a}(1-h_v)\), with \(h_v=u_{k+j_v}^{(a+k)}\).

Fill in the lower-wall-deleted descendants of the killed forest independently to form an unselected forest on the same surviving initial seeds. Its aggregate additive martingale \(Z_t=\sum_{|u|=t}e^{X_u}\) has initial value \(W_{<a}\), because \((1/4)e^d+e^{-d}=1\). At overflow more than \(N\) living particles each carry weight \(>2^{-a}\), so Doob's inequality bounds the overflow probability by \(2^a W_{<a}/N\). Thus, without any independence assumption for selected genealogies,
\[
 1-\prod_{j_v<a}(1-h_v)-2^a W_{<a}/N
 \ \le P_N(k)\le 1-\prod_v(1-q_v).
\tag{5}
\]

## Passing from products to intensities

By (4), \(\sum h_v \ge(C_i-o(1)) S T_a\), with uniform error in \(a\) and the cloud, since \(1-(k+j_v)/(a+k)=(a-j_v)/(a+k)\). Use \(\prod(1-h_v)\le\exp(-\sum h_v)\). Conversely, each \(q_v\le2^{-k}\), and \(\sum q_v\le(C_i+o(1))S\), so
\[
 -\log\prod_v(1-q_v)\le \frac{1}{1-2^{-k}}\sum_v q_v\le(C_i+o(1))S.
\]
These give (1), including the case that no starting particles lie above \(-ad\). Since \(0\le T_a\le1\), the lower exponential term is at least \((C_i-o(1))S T_a\) for \(S\to0\) by the Taylor bound, and the upper term is at most \((C_i+o(1))S\). This gives (2) after division by \(S>0\). For the sublogarithmic cases take \(a=\lfloor\tfrac12\log_2 N\rfloor\). Then \(a/(a+k)\to1\), while the weighted mean of \((1-j_v/a)_+\) tends to 1 by bounded convergence in probability, so \(T_a\to1\). The error in (2) is at most \(2^{a+k}/N=N^{-1/2+o(1)}\), and the error in (1) is at most \(S2^{a+k}/N\), tending to zero when \(S\to\lambda\).

The rare and Poisson statements are also conditional-in-probability statements for random initial clouds chosen independently of future offspring, provided the respective hypotheses on their weighted shapes and \(S\) hold in probability; this follows by applying the deterministic estimates conditionally. For Poisson intensity tending in probability to a deterministic finite \(\lambda\), boundedness also gives the unconditional limit (3). For rare events no unconditional relative asymptotic follows from a purely in-probability conditional relative asymptotic without further control of the random scale \(S\).

**Scope.** This extends 4315's one-advanced-seed result to a spatial cloud via its weighted triangular strip statistic. It provides no stationary shape estimate, renewal rule, stationary drift comparison, or speed correction. A fixed cap started from a dispersed cloud should not be conflated with stationarity. The proof and scope were independently reconstructed and checked internally; this is not external peer review.
