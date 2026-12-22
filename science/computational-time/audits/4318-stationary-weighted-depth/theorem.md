# Stationary additive weight occupies macroscopic offsets

In either of the two [4311](../4311-finite-height-boundary-barrier/theorem.md) offspring models, use the stationary normalized cloud from [the mass theorem](mass.md). Write \(L=\log_2N\), \(p_i=2^{-j_i}/W\) for additive sampling weights on the integer gaps \(j_i\) behind the front, and \(\mu=\sum_i p_i j_i\).

**Theorem.** For either model,
\[
 \liminf_{N\to\infty} \mathbb E[\mu/L]\ \ge\ \frac{1}{\sqrt{2\pi e}}.
\]
In particular, there are constants \(\epsilon,c>0\) such that, for all large \(N\), with probability at least \(c\) the cloud assigns additive-weight fraction at least \(c\) to gaps at least \(\epsilon L\). Thus the additive-weighted shallowness hypothesis in [the exact multi-seed reach theorem](../4317-weighted-cloud-reach/theorem.md) fails in stationarity, even when its rare-intensity hypothesis holds. Neither the stationary profile nor the speed correction is solved.

## Proof

For each initial cloud let p_i=2^{-j_i}/W and μ=Σp_i j_i. Set t=floor(b L²) for any fixed b>0, and h=ceil(log₂ W+4log₂ L+2). Take G to be no unselected lineage reaching h by t. Conditional on the initial cloud, p=P(G^c)≤W2^{-h}≤L^{-4} by the critical additive martingale. Embed the selected process in the full forest by discarding children after each generation. In absolute integer coordinates let R=Σ_{selected at t}2^{X_u}/W. Conditional E R≤1 by the unselected martingale. On G the whole selected process is contained in the upper-killed forest and E[R·1_G]≤S, where
[
S=\sum_i p_i\,\Pr_{-j_i}\{\tau_h>t\}
]
for the tilted simple symmetric walk, by upper-killed many-to-one. Conditional log Jensen on G and G^c separately gives
[
 E[\log R\mid\mathrm{cloud}]\le (1-p)\log\frac{S}{1-p}+p\log\frac1p
 \le \log S+O(L^{-4}\log L).
]
Indeed distance h+j_i≥1, and the simple symmetric reflection identity gives S≥c_b/L uniformly (single central binomial mass at the least starting distance), so the factor (1-p) costs at most O(p log L). When p=0 use the standard zero convention. R is strictly positive because offspring are nonempty and all jumps bounded. The centered mass is stationary, so E log R = d v_N t if v_N is speed in integer units; in physical units this is simply physical v_N times t. The leading bounded-tail speed law therefore gives
[
\liminf E\log S \ge -\frac{\pi^2b}{2},\qquad
\liminf E S \ge e^{-\pi^2 b/2}.
]
By [the leading law](../4309-universal-relative-ground-energy/theorem.md) with tilted variance d² and bounded family marks, physical v_N = −(π²/2)d²/(log N)² (1+o(1)), and L=(log N)/d, so normalization is exact.

By upper-wall reflection, survival for any integer distance r=h+j_i is a sum of exactly r occupied-parity masses of the unrestricted walk in the inclusive interval [1−r,r], hence ≤r·max_x p_t(x). The central binomial estimate gives max_x p_t(x)=(sqrt(2/π)+o(1))/sqrt(t). The mass upper theorem gives E h/L→0 by bounded convergence, since log₂W≤L deterministically. It follows for every b>0 that
[
 \liminf E\frac{\mu}{L} \ge \sqrt{\frac{\pi b}{2}} e^{-\pi^2 b/2}.
]
In particular b=1/π² gives liminf E[μ/L]≥1/sqrt(2πe) ≈ 0.24197. This does assert average genuine macroscopic weight, not just moment leakage: for fixed M>1,
[
 \sum_{j_i>ML}p_i(j_i/L)\le \frac{N}{W}\sup_{u>ML}(u/L)2^{-u}\le (M+o(1))N^{1-M},
]
because W≥1. For ε>0 small, μ/L≤ε+MΣ_{j_i≥εL}p_i+o(1) pointwise. Taking expectations then using 0≤Σ_{j_i≥εL}p_i≤1, there exist absolute ε,c>0 such that stationary probability ≥c carries additive-weight fraction at least c at depths ≥εL for all sufficiently large N. The hypothesis in the multiseed shortcut thus fails for both twins. To exploit seeded reach in stationarity, use the full log-scale weighted profile, not a pointlike initial condition. This does not determine the profile shape, renewal, or the fine stationary speed.

The wall estimate and stationary logarithmic comparison were independently reconstructed and checked; this is an internal mathematical audit, not external peer review.

A normal approximation sharpens the numerical lower bound if desired. Uniform Berry–Esseen applied to the same reflection interval gives survival \(2\Phi(r/\sqrt{t})-1+O(t^{-1/2})\), uniformly in integer \(r\ge1\), where \(\Phi\) is the standard normal CDF (shifting the lower endpoint by one costs \(O(t^{-1/2})\)). This function of \(r/\sqrt{t}\) is increasing and concave on the nonnegative half-line. Jensen over the cloud and the starting index therefore also gives, for every \(b>0\),
\[
 \liminf_{N\to\infty}\mathbb E[\mu/L]\ \ge\
 \sqrt b\,\Phi^{-1}\big((1+e^{-\pi^2 b/2})/2\big).
\]
