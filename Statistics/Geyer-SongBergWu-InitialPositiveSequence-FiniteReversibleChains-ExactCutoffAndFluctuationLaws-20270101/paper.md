# Exact cutoff and fluctuation laws for Geyer's initial positive sequence estimator on finite reversible chains

Blake Stone — January 1, 2027

## Abstract

Geyer's initial positive sequence (IPS) estimator is a standard automatic truncation rule for Markov-chain Monte Carlo long-run variance. Song, Berg and Wu (2026) establish consistency, logarithmic cutoff scaling and a near-parametric convergence-rate bound under geometric ergodicity. We determine its exact asymptotic fluctuation law for every nonconstant observable of a stationary finite irreducible aperiodic reversible chain. If the observable has nonzero spectral radius \(\rho\), the first nonpositive adjacent autocovariance pair lies within a tight integer window around \(\log n/(4|\log\rho|)\). Its full lattice-phase subsequential law is the first sign crossing of an exponential trend plus a stationary Bartlett Gaussian field. The estimator is asymptotically normal at the sharper rate \(\sqrt{n/\log n}\), with explicit variance \(2\sigma^4/|\log\rho|\), and this Gaussian limit is independent of the cutoff's subsequential limit. If the observable's spectral radius is zero, the cutoff instead has an exact geometric limiting distribution and the variance estimator has a generally non-Gaussian root-\(n\) limit comprising an independent Gaussian term and a positive run of independent Gaussian pairs. The proof gives a direct triangular blocking central limit theorem for logarithmically growing empirical autocovariance lags and uses reversibility at both ends of a path in the zero-spectrum case.

## 1. Definitions and main result

Let \(X_t\), \(t\in\mathbb Z\), be a stationary Markov chain on a finite state space with transition matrix \(P\), strictly positive stationary law \(\pi\), and assume irreducibility, aperiodicity and reversibility. We observe times \(0,\ldots,n-1\). Let \(g\) be any real nonconstant observable. Write \(Y_t=g(X_t)-\pi(g)\), \(\gamma_k=\mathbb E[Y_0Y_k]\) for all integer \(k\) (thus \(\gamma_{-k}=\gamma_k\)), and
\[
 S=\sigma^2=\sum_{k\in\mathbb Z}\gamma_k>0 .
\]
The positivity follows either from the spectral formula below or from finite-state mixing and the reversible variance formula. The notation \(S^2=\sigma^4\) denotes the square of the long-run variance, not the fourth moment.

Define the biased-by-\(n\) empirical autocovariance, as in the standard IPS rule,
\[
 \widehat\gamma_k=\frac1n\sum_{t=0}^{n-1-k}
             (Y_t-\bar Y)(Y_{t+k}-\bar Y),\qquad 0\le k<n,
 \quad \bar Y=\frac1n\sum_{t=0}^{n-1}Y_t.
\]
Set \(\widehat\Gamma_j=\widehat\gamma_{2j}+\widehat\gamma_{2j+1}\) for pairs fully observed in the sample. Let \(J_n\) be the first \(j\ge0\) with \(\widehat\Gamma_j\le0\); if none exists among the fully observed pairs, set \(J_n=\lfloor n/2\rfloor\). The last retained index is \(J_n-1\), and define
\[
 \widehat S_n=-\widehat\gamma_0+
                   2\sum_{j=0}^{J_n-1}\widehat\Gamma_j .
 \tag{1}
\]
This is the initial positive sequence estimator of Geyer [G] with the stated boundary convention. A strictly negative rather than nonpositive stopping rule has the same limits below. Defining the estimator any fixed way on the event \(J_n=0\) also does not affect the limits; our displayed formula is unambiguous there.

Use the spectral decomposition of the self-adjoint operator \(P\) on \(L^2(\pi)\) and let \(a_\lambda\ge0\) be the squared norm of the centered observable's projection onto its real eigenspace of eigenvalue \(\lambda\). Irreducibility and aperiodicity give \(|\lambda|<1\) for all nonconstant eigenspaces, and \(\sum_\lambda a_\lambda=\gamma_0>0\). Thus
\[
 \gamma_k=\sum_\lambda a_\lambda\lambda^{|k|},\quad
 S=\sum_\lambda a_\lambda\frac{1+\lambda}{1-\lambda},\quad
 \Gamma_j=\sum_\lambda a_\lambda(1+\lambda)\lambda^{2j}.
 \tag{2}
\]
At zero exponent use \(0^0=1\) in this formula. Write \(\rho=\max_{a_\lambda>0}|\lambda|\).

**Theorem 1 (positive spectral radius).** Suppose \(0<\rho<1\), put \(a=-\log\rho>0\), and define
\[
 A=\sum_{|\lambda|=\rho}a_\lambda(1+\lambda)>0,\qquad
 m_n=\left\lfloor\frac{\log n}{4a}\right\rfloor,\qquad
 \theta_n=\sqrt n\,\rho^{2m_n}\in[1,\rho^{-2}).
 \tag{3}
\]
Let
\[
 F(r)=\sum_{h\in\mathbb Z}\gamma_h\gamma_{h+r}.
\]
Take iid standard real Gaussians \((\xi_i)_{i\in\mathbb Z}\) and let \(G_i=\sum_h\gamma_h\xi_{i+h}\); this is a stationary Gaussian field with covariance \(F(j-i)\). Define \(H_j=G_{2j}+G_{2j+1}\). For every \(\theta\in[1,\rho^{-2}]\) let
\[
 J_\theta=\inf\{j\in\mathbb Z:H_j+A\theta \rho^{2j}\le0\}. \tag{4}
\]
This is a finite integer almost surely. We have \(J_n-m_n=O_{\mathbb P}(1)\). Along every subsequence on which \(\theta_n\to\theta\),
\[
 \left(\sqrt{\frac n{\log n}}(\widehat S_n-S),\ J_n-m_n\right)
       \ \Longrightarrow\ (Z,J_\theta),
 \quad Z\sim N(0,2S^2/a),\quad Z\ \text{independent of }J_\theta .
 \tag{5}
\]
In particular the centered estimator's Gaussian limit (first coordinate) holds for the full sequence. Its rate is sharp, in the sense that the normalized limit is nondegenerate. The cutoff formula specifies all possible phase subsequential laws without treating the highly correlated adjacent pair noises as independent.

**Theorem 2 (zero spectral radius).** Suppose \(\rho=0\), equivalently \(Pg= \pi(g)\mathbf1\). Put \(v=\gamma_0=S\), \(d_k=\mathbb E[Y_0^2Y_k^2]\) for \(k\ge1\), and
\[
 D_0=\sum_{h\in\mathbb Z}\operatorname{Cov}(Y_0^2,Y_h^2).
\]
Let independent centered Gaussians \(U_0,U_1,H_1^0,H_2^0,\ldots\) have variances \(D_0,d_1,d_{2j}+d_{2j+1}\), respectively, allowing a variance of zero in \(U_0\) or \(U_1\). Each of the \(H_j^0\) has strictly positive variance. Let \(J=\inf\{j\ge1:H_j^0\le0\}\). Then \(J\) is geometric on \(1,2,\ldots\), with \(\mathbb P(J=k)=2^{-k}\), and
\[
 \left(\sqrt n(\widehat S_n-v),\ J_n\right)
 \ \Longrightarrow\
 \left(U_0+2U_1+2\sum_{j=1}^{J-1}H_j^0,\ J\right).
 \tag{6}
\]
The first coordinate is not Gaussian: the independent positive-run sum is nonconstant and nonnegative with a mass at zero. This theorem includes iid output, but does not assume the observations are independent or that the chain itself has no nonzero eigenvalues. Only the observable's spectral radius is zero.

For iid centered output of variance \(v>0\) and fourth moment \(\mu_4\) (in particular bounded iid output here), \(D_0=\mu_4-v^2\), \(d_k=v^2\), and the independent positive-run component is a geometric sum of iid half-normal variables of scale \(\sqrt2 v\) times two. Its limiting mean is \(4v/\sqrt\pi\), and the full limiting variance in (6) is \(\mu_4+11v^2+16v^2/\pi\). These are properties of the limiting distribution, not unproved convergence of finite-sample moments.

## 2. Source and distinction

Geyer [G, Theorems 3.1–3.2] establishes the population shape constraints \(\Gamma_j\ge0\), monotonicity and convexity for reversible chains, proposes the initial sequence estimators, and proves their asymptotic conservativeness. Song–Berg–Wu [SBW], Journal of Econometrics (November 2026), DOI 10.1016/j.jeconom.2026.106352, establish consistency and a near-parametric \(O_{\mathbb P}(\log n/\sqrt n)\) rate under geometric ergodicity in the available publisher abstract/preview. Their preview also discusses logarithmic scaling of cutpoints with \(c_0=-0.5/\log(1-\delta_\gamma)\) in lag units. Our \(J_n\) counts pairs, so its first-order scale in (3) is consistent with converting lags to half as many pairs. The published article's full text was not available in the checked preview, so we make no unverified detailed claim about its internal theorems. The exact tight lattice window, phase sign-process law, joint Gaussian independence and sharp fluctuation laws here are the stated separate results and apply to the restricted finite-state setting. Classical Bartlett covariance formulas and spectral variance estimators are credited; we provide direct uniform-logarithmic-lag covariance and blocking arguments to justify the random cutoff comparison.

## 3. Uniform autocovariance covariance estimates

We first prove the probability estimates needed for the growing-lag central limit laws. All constants can depend on the fixed chain and observable.

By irreducibility and aperiodicity on a finite state space, the transition probabilities converge to stationarity uniformly in total variation at a geometric rate. For example some power of the stochastic matrix is strictly positive, yielding a Doeblin contraction; or use its finite-state spectral representation. Consequently for two bounded functions of observations in time intervals separated by \(h\) steps, their covariance is bounded by \(C r^h\) times their supremum norms, for constants \(C<\infty,0<r<1\). The joint law of a succession of \(q\) disjoint observation blocks with gaps at least \(h\) differs in total variation from the product of their marginal laws by at most \(Cq r^h\). This follows by conditioning on the observations through the end of the previous block and using the Markov property and the uniform convergence bound for the first observation in the next block. Telescoping these \(q-1\) conditional discrepancies proves the claimed product bound. We use the bounded observable \(Y_t\) throughout.

For \(k,l\ge0\) and integer shift \(h\), let
\[
 C(k,l,h)=\operatorname{Cov}(Y_0Y_k,Y_hY_{h+l}).
\]
Centering and the fourth-order joint cumulant identity give
\[
 C(k,l,h)=\gamma_h\gamma_{h+l-k}+
          \gamma_{h+l}\gamma_{h-k}+
          \kappa(0,k,h,h+l),                              \tag{7}
\]
where for four times \(t_1,\ldots,t_4\), \(\kappa\) is their fourfold centered product expectation minus the three pair-product expectations. These formulas remain valid when some indices coincide.

Here is a useful uniform estimate on the cumulant. Arrange the four times in nondecreasing order, including repeats, and split across a largest consecutive time gap. Its length is at least one third of the diameter \(d_4=\max t_i-\min t_i\). If the split is one observation versus three, the product expectation differs from zero (its split expectation) by at most \(C r^{d_4/3}\) by the separated-block covariance estimate and centering. Every pair-product subtraction has a factor crossing that gap, also \(O(r^{d_4/3})\). If the split is two versus two, the product expectation differs from the corresponding within-group pair product by this same bound, and the other two pair products cross the gap. Thus in all cases
\[
 |\kappa(t_1,t_2,t_3,t_4)|\le C r^{d_4/3}.                \tag{8}
\]
For repeated times with zero gaps the bound follows simply from boundedness if \(d_4=0\). It follows that
\[
 \sum_{k,l\ge0,\ h\in\mathbb Z}(1+|h|)
          |\kappa(0,k,h,h+l)|<\infty .                   \tag{9}
\]
Indeed the diameter containing zero bounds \(k,|h|,|h+l|\), hence also \(l\) up to twice the diameter; polynomially many triples have diameter at most any integer. Exponential decay proves the sum. Further, \(\gamma_k\) is exponentially decaying by (2) or the mixing estimate. Formula (7) gives
\[
 \sup_{k,l\ge0}\sum_h|C(k,l,h)|<\infty,\qquad
 \sum_h(1+|h|)|C(k,l,h)|\le C(1+k+l).
 \tag{10}
\]
For the second inequality, bound one factor in each pair product by the uniform bound on \(\gamma\) and sum the other with exponential decay; for the shifted factor \(\gamma_{h-k}\), write \(|h|\le|h-k|+k\). The cumulant is bounded by (9).

Let \(\widehat\gamma^0_k=n^{-1}\sum_{t=0}^{n-1-k}Y_tY_{t+k}\) be the true-centered empirical autocovariance. Its expectation is \((1-k/n)\gamma_k\). Counting the pairs of summation times of difference \(h\), their number \(N_n(k,l,h)\) differs from \(n\) by at most \(C(k+l+|h|)\) (or the trivial bound \(n\)). Thus (7), (10) prove
\[
 \begin{split}
 n\operatorname{Cov}(\widehat\gamma^0_k,\widehat\gamma^0_l)
  &=F(l-k)+F(k+l)+Q(k,l)+O((1+k+l)/n),\\
 Q(k,l)&=\sum_h\kappa(0,k,h,h+l), \qquad
 \sum_{k,l\ge0}|Q(k,l)|<\infty .
 \end{split} \tag{11}
\]
The covariance error is uniform over \(0\le k,l<n\). Indeed \(n\operatorname{Cov}\) equals \(\sum_h[N_n(k,l,h)/n]C(k,l,h)\); bound the difference from \(\sum_h C(k,l,h)\) by (10). Summing the two product terms in (7) yields the two \(F\) terms in (11). The unapproximated finite-sample covariance also obeys \(\sup_{k,l<n} n|\operatorname{Cov}|\le C\) directly from the first bound in (10), a fact used for the early cutoff.

The sequence \(F\) is even and exponentially decaying up to a harmless linear factor, and absolutely summable. In particular
\[
                    \sum_{r\in\mathbb Z} F(r)=S^2.       \tag{12}
\]
This uses absolute summability of \(\gamma\) to interchange sums. Equations (7)–(12) are the Bartlett covariance mechanism with explicit uniform errors at logarithmic and fixed lags.

Finally sample-mean centering is negligible at the scales needed. Direct expansion gives
\[
 \widehat\gamma_k-\widehat\gamma^0_k
   =-(1+k/n)\bar Y^2+
       \frac{\bar Y}{n}
       \left(\sum_{t=0}^{k-1}Y_t+\sum_{t=n-k}^{n-1}Y_t\right).
 \tag{13}
\]
Here for \(k=0\) the two sums are empty. By absolute summability of covariances, \(\bar Y=O_{\mathbb P}(n^{-1/2})\). Thus uniformly over \(k\le C\log n\) the centering error is \(O_{\mathbb P}(n^{-1})\); the second term in (13) is bounded by \(2\|Y\|_\infty k|\bar Y|/n\). For a sum of \(O(\log n)\) such terms this remains \(O_{\mathbb P}(\log n/n)\). The difference of the expectations of the true-centered empirical autocovariances from their population values is also negligible in our linear combinations: \(\sum_{k\ge0} k|\gamma_k|<\infty\).

## 4. A direct logarithmic-window triangular central limit lemma

The following simple blocking lemma allows both single high-lag autocovariances and sums of logarithmically many lags in the same joint limit.

Let \(\ell_n=O(\log n)\) be a nonnegative integer and let \(u_{nk}\) be deterministic real coefficients, \(0\le k\le\ell_n\), with \(\sum_k|u_{nk}|=O(\sqrt{\log n})\). Set
\[
 W_n=\sqrt n\sum_{k=0}^{\ell_n}u_{nk}
                (\widehat\gamma^0_k-\mathbb E\widehat\gamma^0_k).
\]
If \(\operatorname{Var}(W_n)\to\sigma_W^2\) is finite, then \(W_n\Rightarrow N(0,\sigma_W^2)\), with the degenerate normal allowed. The same holds with \(\widehat\gamma_k-\gamma_k\) in place of the centered true-mean empirical values.

To prove it, by appending a stationary future (or using the two-sided stationary chain) approximate \(W_n\) by \(n^{-1/2}\sum_{t=0}^{n-1}Z_{nt}\), where
\[
 Z_{nt}=\sum_{k=0}^{\ell_n}u_{nk}(Y_tY_{t+k}-\gamma_k).
\]
The difference is bounded deterministically by
\(C n^{-1/2}\sum_k k|u_{nk}|=O((\log n)^{3/2}/\sqrt n)=o(1)\).
The variables \(Z_{nt}\) are centered, stationary in \(t\) for fixed \(n\), and bounded by \(C\sqrt{\log n}\). Moreover (10) yields
\[
 \sum_h|\operatorname{Cov}(Z_{n0},Z_{nh})|
     \le C\left(\sum_k|u_{nk}|\right)^2=O(\log n).
 \tag{14}
\]
Partition the time indices into big blocks of length \(b_n=\lfloor n^{1/4}\rfloor\) separated by gaps of length \(g_n=\ell_n+\lceil C_0\log n\rceil\), discarding a possible terminal fragment. Choose \(C_0\) large enough that \(r^{g_n-\ell_n}\le n^{-4}\), where \(r\) is a uniform geometric mixing constant. The number of discarded indices is \(O(n g_n/b_n+b_n+g_n)\). By (14), the variance of their omitted contribution divided by \(n\) tends to zero, since it is at most this cardinality times \(O(\log n)/n\).

Each big-block sum is a function of observations through the end of the time block plus \(\ell_n\) additional observations. Therefore these underlying observation blocks are separated by gaps at least \(g_n-\ell_n\). By §3 their joint distribution differs from that of independent blocks having the same marginal distributions by \(O(n r^{g_n-\ell_n})=o(1)\) in total variation. To compare variances, each block sum is bounded by \(C b_n\sqrt{\log n}\), so the total absolute covariance of all distinct block sums, divided by \(n\), is at most
\[
 C\frac{(n/b_n)^2 b_n^2\log n}{n} r^{g_n-\ell_n}
       =o(1).
\]
We used the separated-block expectation bound for each pair, since non-adjacent blocks are separated at least as far as adjacent ones. Thus the independent-block normalized sum has variance tending to \(\sigma_W^2\), using the omitted variance bound, the assumed finite variance limit for \(W_n\), and Cauchy–Schwarz to compare with the retained sum. Each independent block sum, divided by \(\sqrt n\), is bounded by \(C b_n\sqrt{\log n}/\sqrt n=o(1)\). The elementary Lindeberg central limit theorem for independent triangular rows now gives the asserted normal law, or convergence to zero in mean square when the variance limit is zero. Total-variation approximation and the omitted contribution finish the proof for the original dependent chain. The replacement by sample-centered values follows from (13) and the \(\ell^1\) bound on the coefficients, and the replacement of the expectations by \(\gamma_k\) follows from \(\max|u_{nk}|\le C\sqrt{\log n}\) and \(\sum k|\gamma_k|<\infty\), both multiplied by the appropriate \(n^{-1/2}\). Cramér–Wold applies to any finite collection of such triangular combinations.

This proof avoids an assumption that fixed-lag autocovariance CLTs can automatically be used at growing lags, or a uniform high-dimensional normal approximation beyond the logarithmic scale needed here.

## 5. Positive-radius cutoff: exact tightness and phase law

Assume \(0<\rho<1\). Finite spectral support and (2) give for all \(j\ge0\)
\[
 \Gamma_j\ge A\rho^{2j},\qquad
 \frac{\Gamma_j}{\rho^{2j}}\longrightarrow A,            \tag{15}
\]
where \(A\) is (3). Negative eigenvalues are not discarded: their contribution to \(\Gamma_j\) has positive multiplier \(1+\lambda\). Thus both positive and negative spectral extremes enter \(A\). Terms with smaller absolute eigenvalues vanish in the ratio.

### 5.1 Lower cutoff bound

Fix an integer \(R\ge1\). For \(0\le j\le m_n-R\), the expectation of the true-mean empirical pair differs from \(\Gamma_j\) by at most \(C(j+1)\rho^{2j}/n\), since each constituent autocovariance is bounded in absolute value by \(\gamma_0\rho^{2j}\) (for \(j=0\) including the lag-zero term), using (2). The relative error is \(o(1)\) uniformly there by (15). By (13) the sample-mean correction is uniformly \(o_{\mathbb P}(n^{-1/2})\), which for each fixed \(R\) is negligible compared with the minimum population pair \(\Gamma_{m_n-R}\ge A\theta_n\rho^{-2R}/\sqrt n\).

Equation (10) and the direct uniform covariance bound following (11) give \(\operatorname{Var}(\widehat\Gamma^0_j)\le C/n\) uniformly there. Except on a probability-\(o(1)\) event accounting for centering, a nonpositive empirical pair at one of these indices must have true-mean fluctuation in magnitude at least \(\Gamma_j/2\) for sufficiently large \(n\). The union bound and Chebyshev therefore give
\[
 \limsup_{n\to\infty}\mathbb P(J_n<m_n-R)
   \le \limsup_n\frac Cn\sum_{j=0}^{m_n-R}\rho^{-4j}
   \le C'\rho^{4R}.                                     \tag{16}
\]
No consecutive-lag independence or high-dimensional CLT is asserted here. In particular the cutoff cannot occur appreciably earlier than \(m_n\).

### 5.2 Finite-dimensional high-lag field

For each fixed integer \(r\), \(k_n(r)=2m_n+r\) is an eventually valid positive index of order \(\log n\). From (11), for any two fixed integers \(r,s\),
\[
 n\operatorname{Cov}(\widehat\gamma^0_{k_n(r)},
                        \widehat\gamma^0_{k_n(s)})
       \longrightarrow F(s-r).
\]
Indeed \(k_n(r)+k_n(s)\to\infty\), \(F\) decays, \(Q(k,l)\to0\) when both indices tend to infinity by absolute summability, and the finite-sample error tends to zero. The triangular lemma of §4 and Cramér–Wold imply that for any fixed finite set of offsets,
\[
 \big(\sqrt n(\widehat\gamma_{2m_n+r}-\gamma_{2m_n+r})\big)_r
       \ \Longrightarrow\ (G_r)_r,                      \tag{17}
\]
where \(G_r=\sum_h\gamma_h\xi_{r+h}\) as in Theorem 1. Its series converges absolutely almost surely: \(\sum_h|\gamma_h|\mathbb E|\xi_{r+h}|<\infty\), and all integer \(r\) may be handled by a countable intersection of probability-one events. This realizes the entire limiting covariance field without invoking an independent approximation for adjacent lags.

In particular, along any phase subsequence \(\theta_n\to\theta\),
\[
    \big(\sqrt n\,\widehat\Gamma_{m_n+j}\big)_j
      \ \Longrightarrow\
    \big(H_j+A\theta\rho^{2j}\big)_j                      \tag{18}
\]
on every fixed finite set of integer offsets. Here (15) supplies the deterministic mean, and \(H_j=G_{2j}+G_{2j+1}\). The variance of \(H_j\) is \(\sum_h(\gamma_h+\gamma_{h-1})^2>0\): if it vanished then \(\gamma_h=-\gamma_{h-1}\) for every integer \(h\), impossible under exponential decay with \(\gamma_0>0\). Thus each sign boundary for the limiting finite vectors has probability zero, whether or not the joint law is singular. The sequence \(H_j\) is stationary and ergodic: it is a measurable factor of the iid Gaussian sequence under the shift by two places, which is ergodic. In particular for every fixed \(\eta>0\), the event \(H_j<-\eta\) has positive probability and occurs infinitely often as \(j\to+\infty\). This also follows by approximating the convolution by finite windows of iid inputs and the ergodic theorem; no nonspecific Gaussian mixing hypothesis is needed.

### 5.3 Upper cutoff bound and phase law

For each fixed sufficiently large positive \(j_0\), choose for example \(\eta>0\) such that \(A\rho^{-2}\rho^{2j_0}<\eta\). On \(J_n>m_n+R\) (where \(R\ge j_0\)), every empirical pair at offsets \(j_0,\ldots,R\) is positive. Along any subsequence in \(n\), pass further to a phase-convergent subsequence, possible by (3). Then (18) implies the limsup probability of this event is at most
\[
          \mathbb P(H_j\ge-\eta\ \forall j_0\le j\le R).
\]
The bound is independent of the limiting phase. By the ergodicity conclusion this expression tends to zero as \(R\to\infty\). As every subsequence admits such a further phase-subsequence, this proves the upper tail tightness for the original sequence, and with (16), \(J_n-m_n=O_{\mathbb P}(1)\). The no-negative sentinel at the largest fully observed pair is irrelevant on a tight window near \(m_n\).

For the infinite Gaussian field in (4), as \(j\to-\infty\) its deterministic positive trend tends to infinity. Chebyshev and the geometric series bound the probability of any nonpositive pair with \(j<-R\) by \(C\rho^{4R}\), uniformly over \(\theta\in[1,\rho^{-2}]\). As \(j\to+\infty\), the trend tends to zero, so ergodicity gives a nonpositive pair almost surely eventually. Thus \(J_\theta\) is finite on both sides. On a fixed finite window of offsets \([-R,R]\), (18) and the absence of Gaussian mass on any sign boundary give convergence in distribution of the first nonpositive offset, with a deterministic special symbol for no crossing in that window. Use (16) and the upper tightness for the empirical cutoff and the analogous tails for the Gaussian field, then send \(R\to\infty\). This gives
\[
                     J_n-m_n\Rightarrow J_\theta
\]
on every phase subsequence. The statement is unchanged if zero is not counted as a stopping sign, since the limiting finite-dimensional thresholds have probability zero.

## 6. Sharp variance-estimator CLT and joint independence

For positive \(\rho\), put \(L_n=2m_n-1\), which tends to infinity with \(L_n/\log n\to 1/(2a)\). Consider the deterministic rectangular lag-window estimator
\[
 S_n^{\rm det}=\widehat\gamma_0+2\sum_{k=1}^{L_n}\widehat\gamma_k .
 \tag{19}
\]
It equals (1) with \(J_n\) replaced by \(m_n\). Its population truncation bias has magnitude \(O(\rho^{L_n})=O(n^{-1/2})\) by (2)–(3). The centering and biased denominator corrections are negligible at scale \(\sqrt{n/L_n}\) by (13) and absolute summability of \(k|\gamma_k|\). Thus we can first use the true-centered empirical autocovariances centered at their expectations.

Apply (11) to the variance of the normalized deterministic estimator. Its weights in §4 are \(1/\sqrt{L_n}\) at lag zero and \(2/\sqrt{L_n}\) at positive lags at most \(L_n\); their \(\ell^1\) norm is \(O(\sqrt{\log n})\). The contribution of the \(F(l-k)\) part between positive lags is
\[
 \frac4{L_n}\sum_{k,l=1}^{L_n}F(l-k)
   =4\sum_{|r|<L_n}\left(1-\frac{|r|}{L_n}\right)F(r)
   \ \longrightarrow 4S^2
\]
by (12). All terms involving lag zero vanish after normalization: the sums of \(F(r)\) and \(Q(0,r)\) in that row are bounded, and the finite-sample errors vanish. The \(F(k+l)\) part has bounded absolute double sum for positive lags, since \(\sum_r |r|\,|F(r)|<\infty\). The \(Q\) part is absolutely summable by (9). Their contributions divided by \(L_n\) therefore vanish. Finally the \(O((1+k+l)/n)\) error in (11) contributes \(O(L_n^2/n)=o(1)\) after summing with the normalized weights. We obtain
\[
 \operatorname{Var}\left(\sqrt{\frac n{L_n}}
   \big(\widehat\gamma^0_0+2\sum_{k=1}^{L_n}\widehat\gamma^0_k\big)\right)
 \longrightarrow 4S^2 .
\]
The triangular lemma and negligible corrections prove
\[
 \sqrt{\frac n{L_n}}(S_n^{\rm det}-S)
                      \Rightarrow N(0,4S^2).            \tag{20}
\]
This is the usual rectangular spectral variance scaling, here obtained with its precise constant and the specific logarithmic bandwidth rather than assumed for an adaptive estimate.

This convergence holds jointly with (17), and its Gaussian limit is independent of the finite-dimensional \(G_r\) limits. To see it, consider covariance with a fixed high-lag centered autocovariance at lag \(l=2m_n+r\), normalized by \(\sqrt n\). Formula (11) gives the covariance as
\[
 \frac1{\sqrt{L_n}}\sum_{k=0}^{L_n}w_k
   \left[F(l-k)+F(l+k)+Q(k,l)+O((1+k+l)/n)\right],
 \quad w_0=1,\ w_k=2\ (k>0).
\]
The sums of the two \(F\) terms are bounded by absolute summability of \(F\), the \(Q\) term by absolute double summability, and the error by \(O(L_n^2/n)\). The covariance is consequently \(o(1)\). For any finite linear combination of the deterministic normalized statistic and fixed-offset high-lag statistics, the weights still have logarithmic support and \(\ell^1=O(\sqrt{\log n})\); the joint covariance limits just computed give the hypotheses of §4. Cramér–Wold yields the joint Gaussian law with zero cross covariance, proving independence.

It remains to transfer from deterministic to IPS truncation. On the event \(|J_n-m_n|\le R\), the two estimators differ only in at most \(2R\) adjacent autocovariance pairs whose indices are within \(R\) of the deterministic center. Each of their empirical \(\sqrt n\)-scaled values is tight by (17)–(18) and the bounded phase interval; this holds even without taking a phase subsequence, since all phases are bounded and the centered limits (17) do not need a phase. Thus for every fixed \(R\) the difference is \(O_{\mathbb P}(n^{-1/2})\) on that event. Cutoff tightness, then taking \(R\) large, gives
\[
               \widehat S_n-S_n^{\rm det}=O_{\mathbb P}(n^{-1/2}).
 \tag{21}
\]
In particular it is negligible relative to the scale \(\sqrt{L_n/n}\). The joint convergence with the cutoff follows by the same finite-window sign-crossing argument as §5.3 applied jointly with (20). The Gaussian limit in (20) is independent of every fixed finite collection of limit high-lag \(G_r\)'s; a common limiting coupling is therefore an independent Gaussian and the full countable stationary field defining (4). Truncation to finite offset windows gives the asserted independence of the limiting cutoff, and the tail bounds of §5 remove the truncation. Equations (20)–(21), \(L_n/\log n\to1/(2a)\), and the positive \(S\) give (5). Marginal convergence follows for the whole sequence (20)–(21), not only along fixed phase subsequences. This proves Theorem 1.

## 7. Zero-radius case: reversible martingale differences

Suppose \(\rho=0\). Then the centered observable lies in the zero eigenspace, \(P(g-\pi(g))=0\), and by (2) all positive-lag autocovariances vanish. Moreover \(Y_t\) is a martingale difference sequence in forward time relative to the chain's natural history: \(\mathbb E[Y_t\mid X_s,s<t]=P(g-\pi(g))(X_{t-1})=0\). Reversibility makes the reversed stationary process Markov with the same transition matrix \(P\), so this also holds in backward time relative to the future observations. Both directions matter for the following exact covariance calculation.

For \(k,l\ge1\), consider \(\mathbb E[Y_0Y_kY_hY_{h+l}]\). If the chronological earliest time appears once, its conditional expectation given the later observations vanishes by the backward martingale difference property. If the latest time appears once, the same follows from forward martingale differences. In either case the expectation is zero. The only possibility with neither extremum unique is exactly two distinct time positions each appearing twice, since the four factors include two pairs of distinct times. Because each pair is ordered in positive time, this requires \(h=0,\ l=k\). Its product expectation is then \(\mathbb E[Y_0^2Y_k^2]=d_k\). As positive-lag autocovariances have zero expectation, we have the exact formula
\[
 C(k,l,h)=1_{\{h=0,\ l=k\}}\,d_k\qquad(k,l\ge1).
 \tag{22}
\]
Similarly \(\operatorname{Cov}(Y_0^2,Y_hY_{h+l})=0\) when \(l\ge1\): with one repeated time and two distinct times, at least one extremum appears once. The mean product subtraction vanishes as \(\gamma_l=0\). For \(k=l=0\), the sum of covariances is \(D_0\) by definition, finite by geometric mixing and nonnegative as the limiting variance of \(n^{-1/2}\sum(Y_t^2-v)\).

Apply §4 for arbitrary fixed finitely many lags and use (22), or directly use its covariance counting. The resulting joint limit is
\[
  \big(\sqrt n(\widehat\gamma_0-v),
         \sqrt n\,\widehat\gamma_1,\ldots,
         \sqrt n\,\widehat\gamma_K\big)
  \Rightarrow (U_0,U_1,\ldots,U_K),                       \tag{23}
\]
where these are independent centered Gaussians with \(\operatorname{Var}(U_0)=D_0\) and \(\operatorname{Var}(U_k)=d_k\) for \(k\ge1\). Some individual variances can vanish; the proof uses joint Gaussian convergence, so zero covariance is sufficient for independence including degenerate coordinates.

For every \(j\ge1\), \(d_{2j}>0\). Choose a state \(s\) with \(g(s)-\pi(g)\ne0\), which has positive stationary mass. There is some state \(t\) with \(P(s,t)>0\). By reversibility \(P(t,s)>0\); this remains valid if \(s=t\). A path alternating these two states returns to \(s\) in \(2j\) steps, with positive probability. Thus the event \(X_0=X_{2j}=s\) has positive probability, on which \(Y_0^2Y_{2j}^2>0\), proving the assertion. Consequently the Gaussian pair variables \(H_j^0=U_{2j}+U_{2j+1}\), \(j\ge1\), are mutually independent with strictly positive variances, and are independent of \(U_0,U_1\).

The true first pair is \(\Gamma_0=v>0\), so its empirical value is positive with probability tending to one. At all subsequent fixed pairs, (23) gives the independent \(H_j^0\) limiting signs. For each fixed \(R\ge1\), the limiting probability of no nonpositive pair among \(j=1,\ldots,R\) is \(2^{-R}\), since all these centered nondegenerate normal variables are positive independently with probability \(1/2\). This proves tightness of \(J_n\) and its geometric limit on \(1,2,\ldots\). More strongly, truncate the candidate first crossing and estimator at a fixed \(R\); on the event that the crossing occurs before then, their joint limit follows by applying (23) and the almost-sure continuity of the sign-and-sum map away from zero. The Gaussian and empirical tail probabilities tend to zero as \(R\to\infty\), establishing (6).

Indeed \(J_n\ge1\) with probability tending to one, and (1) then equals \(\widehat\gamma_0+2\widehat\gamma_1+2\sum_{j=1}^{J_n-1}\widehat\Gamma_j\), with \(v=S\). The first two limiting Gaussian terms are independent of the positive run. The run is zero precisely when \(J=1\), an event of probability \(1/2\), and it is strictly positive on \(J>1\). It is independent of \(U_0+2U_1\). The sum cannot be Gaussian: if it were, dividing its characteristic function by that of the independent Gaussian factor would force the positive-run component itself to be Gaussian (or degenerate), contradicting its nonconstant law supported on \([0,\infty)\) with an atom at zero. The same reasoning covers zero variance of one or both of the Gaussian terms. This proves Theorem 2, including the boundary stopping convention.

For iid centered output, \(d_k=v^2\) for every \(k\ge1\) and \(D_0=\mu_4-v^2\). In an independent centered Gaussian sequence, signs are independent of magnitudes. Hence the run length \(N=J-1\) is independent of the half-normal magnitudes used in the sum, and has \(\mathbb E N=1\), \(\operatorname{Var}N=2\). A half-normal of scale \(\sqrt2 v\) has mean \(2v/\sqrt\pi\) and variance \(2v^2(1-2/\pi)\). The mean of the twice-scaled run is therefore \(4v/\sqrt\pi\), and its variance is \(4[2v^2(1-2/\pi)+2(2v/\sqrt\pi)^2]=8v^2+16v^2/\pi\). The independent terms \(U_0+2U_1\) have variance \(\mu_4-v^2+4v^2=\mu_4+3v^2\), giving the announced total. These quantities require only the limiting Gaussian construction; no exchange of limits and moments of the original estimator is used.

## 8. Exact two-state check and scope

For a symmetric two-state chain with values \(Y=\pm1\) and transition probability to remain in the same sign \((1+\lambda)/2\), let \(-1<\lambda<1\). It has \(\gamma_h=\lambda^{|h|}\). If \(\lambda\ne0\), \(\rho=|\lambda|\), \(A=1+\lambda\) and \(S=(1+\lambda)/(1-\lambda)\). The convolution in (11) is explicit:
\[
 F(r)=\lambda^{|r|}
           \left(|r|+1+\frac{2\lambda^2}{1-\lambda^2}\right).
 \tag{24}
\]
For \(r\ge0\), split the sum over \(h\) into the interval \(-r\le h\le0\), with \(r+1\) equal terms \(\lambda^r\), and the two geometric tails; evenness handles \(r<0\). Thus the covariance of the Gaussian pair field is
\[
 \operatorname{Cov}(H_0,H_j)
              =2F(2j)+F(2j+1)+F(2j-1).
\]
This example verifies that negative eigenvalues alter the trend coefficient and Gaussian correlations but still have the same paired exponential cutoff scale. The asymptotic variance in (5) is \(2[(1+\lambda)/(1-\lambda)]^2/|\log|\lambda||\). If \(\lambda=0\), the output is iid Rademacher, the limit variance is \(12+16/\pi\) and its mean \(4/\sqrt\pi\) by (6). The asymptotic regimes at fixed nonzero \(\lambda\) versus fixed zero \(\lambda\) are different; no joint limit with \(\lambda=\lambda_n\to0\) or growing state space is asserted.

All results concern fixed finite chains started in stationarity, real nonconstant scalar observables and the explicitly specified initial positive sequence estimator. We do not claim limits for the multivariate, initial-monotone or initial-convex variants, for arbitrary nonreversible models, for nonstationary or slow-mixing chains, or a general result under geometric ergodicity with unbounded observables. The finite-state boundedness permits the direct blocking proof and the exact observable spectral expansion. The sharp convergence rate in Theorem 1 is in probability/distribution, not a claim of almost-sure normalized fluctuation. Evaluating a cutoff at a deterministic asymptotic bandwidth is not itself novel; the essential work here is the tight integer cutoff window, exact phase-dependent Gaussian crossing law and independence from the aggregate variance limit, together with the qualitatively different exact zero-spectral-radius law.

## References

[G] Charles J. Geyer, *Practical Markov Chain Monte Carlo*, Statistical Science 7 (1992), 473–483, especially Theorems 3.1–3.2 in the original treatment of initial sequence estimators (and the expanded discussion in the paper). https://projecteuclid.org/journals/statistical-science/volume-7/issue-4/Practical-Markov-Chain-Monte-Carlo/10.1214/ss/1177011137.full . See also Geyer's description of the initial positive/monotone/convex methods in *Introduction to MCMC*, Handbook of Markov Chain Monte Carlo, §1.10.2, https://si.biostat.washington.edu/sites/default/files/modules/Geyer-MCMC.pdf .

[SBW] Hyebin Song, Stephen Berg, Wei Biao Wu, *Consistency and convergence rate bounds of initial sequence type variance estimators for reversible Markov chains*, Journal of Econometrics, November 2026, DOI 10.1016/j.jeconom.2026.106352. Official publisher preview https://www.sciencedirect.com/science/article/pii/S0304407626001727 and author publication list https://hsong1.github.io/publications/ . The consistency, logarithmic scaling/near-parametric bound and characterization of truncation in the accessible abstract/preview are antecedents; the paper's paywalled full text was not independently inspected.

[Bartlett] M. S. Bartlett, *On the theoretical specification and sampling properties of autocorrelated time-series*, Supplement to the Journal of the Royal Statistical Society 8 (1946), 27–41. Classical covariance of empirical autocovariances; formula (11) is proved directly here with uniform finite-state errors.

[BS] Stephen Berg, Hyebin Song, *Efficient shape-constrained inference for the autocovariance sequence from a reversible Markov chain*, Annals of Statistics 51 (2023), 2440–2470, DOI 10.1214/23-AOS2335. Related moment least-squares variance estimation, not the IPS estimator considered here.
