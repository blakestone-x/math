# Elimination of the zero branch by a bulk-seeded capped comparison

Use the setting of the [stationary mass-centered limit proof](../4345-stationary-left-wave-dichotomy/stationary-wave.md) and of batches 4320, 4324, 4342. In integer lattice coordinates let \(F_t\) be the rightmost position, \(m_t\) the leftmost, \(L=\log_2N\), and \(W_t=\sum_i2^{X_i(t)}\) the absolute additive mass. Define
\[
 c_t=\lfloor \log_2(W_t/N)-2\log_2L\rfloor.
\]

**Theorem.** The stationary sequence \(m_t-c_t\) is tight on both sides as \(N\to\infty\). Consequently every subsequential stationary mass-centered local profile has probability one on the nonzero, parity-pure exact period-two family, with the continuous phase and translated minima described in 4342. There is no escape of the ordinary count mass below the microscopic mass frame. This does not recover equality of full-space expected trim in limits or the fine-speed constant.

The upper bound was proved by total discarded count and the \(O(L^{-2})\) expected one-step discarded additive mass fraction. We now prove the previously missing lower tightness using a bulk-seeded unselected strip comparison. The ordinary quantile tightness relative to \(m_t\) from the [stationary Liouville proof](../4345-stationary-left-wave-dichotomy/stationary-wave.md) is an essential ingredient.

## 1. Typical starts and a small bulk subfamily

Normalize \(F_0=0\). For any target exceptional probability \(\varepsilon>0\), by reciprocal tightness of \(W_0/L^2\) and the stationary weighted sine law, there are fixed \(q_->0,q_+<\infty,f_*>0\) such that, for all sufficiently large N with probability at least \(1-\varepsilon\),
\[
 q_-\le W_0/L^2\le q_+,\qquad
 \sum_{-.6L\le X_i(0)\le-.4L}2^{X_i(0)}\ge f_* W_0 .
\]
Choose a fixed \(\eta>0\) small enough that \(2\eta<f_*q_-\) and that the uniform upper expectation bound below is at most \(N/4\). In each such start choose a deterministic (given the configuration) subfamily of bulk particles whose total initial mass \(W_*\) satisfies \(\eta L^2\le W_*\le2\eta L^2\): accumulate roots in a specified order until reaching \(\eta L^2\), the last root contributes at most one, and the bulk total is sufficient.

Run an independent unselected forest from this subfamily, killing lineages on hitting either endpoint of the strip
\[
 -A<X<U,\qquad A=\lfloor L\rfloor,\quad U=-\lfloor .2L\rfloor .
\]
Write \(C_s\) for its ordinary live count at integer time \(s\). The endpoint width \(B=A+U\sim .8L\); initial seed distances \(d=X_i(0)+A\) from the left endpoint satisfy \(.39L\le d\le .61L\) for sufficiently large L and are separated by order L from both endpoints. The integers here are absolute positions in the old front frame.

## 2. Uniform count expectation and positive terminal fraction

Under the critical additive tilt, many-to-one in the killed strip gives exactly
\[
 E C_s=\sum_{\rm seed\ roots}2^{X_i(0)}\, 2^A
   \sum_{z=1}^{B-1}2^{-z}p_s^{(0,B)}(d_i,z),
\]
where \(p_s^{(0,B)}\) is the simple symmetric walk transition killed upon hitting 0 or B.

Uniformly for every seed and every \(s\ge0\) the inner sum is \(O(L^{-2})\). To prove this, for \(z\le .1L\) bound the kernel by the lower-half-line reflected kernel
\[
 p_s^+(d,z)=p_s(d-z)-p_s(d+z).
\]
If parities are incompatible this is zero. For \(s\ge1\) and compatible parity telescope z differences of the binomial mass at arguments \(k=d-z,d-z+2,\ldots,d+z-2\). These satisfy \(cL\le k\le CL\); the binomial ratio gives
\[
 p_s(k)-p_s(k+2)=p_s(k)\frac{2(k+1)}{s+k+2}
 \le C(k+1)s^{-3/2}e^{-c'k^2/s}.
\]
When \(k>s\) both masses are zero, and at \(k=s\) the same identity holds. The usual local Gaussian upper bound on the simple walk binomial mass used here follows, for instance, by splitting the walk into two nearly equal halves: in any decomposition yielding displacement k, one half has displacement at least k/2 in absolute value; use a Chernoff tail for that half and the \(C/\sqrt{s}\) maximum-atom bound (central binomial coefficient) for the other. The finitely many \(s=1\) cases can be included by changing C. Therefore
\[
 p_s^+(d,z)\le C zL s^{-3/2}e^{-c'L^2/s}\le C' z/L^2
\]
uniformly, since \(\sup_{h>0} h^{-3/2}e^{-c'/h}<\infty\). At \(s=0\) all contributions with \(z\le .1L\) vanish by the initial seed distances. For \(z>.1L\) the kernel is at most 1 and \(\sum 2^{-z}\) is exponentially small. This proves the uniform inner sum bound and hence
\[
 E C_s\le C W_*2^A/L^2\le2C\eta N.
\]
Fix \(\eta\) so this is at most \(N/4\).

Let \(T=\lfloor bL^2\rfloor\), with b a sufficiently large fixed positive number (the spectral bound below is uniform). At time T the inner sum is also bounded below by \(c_b/L^2\) for each seed; we can use just one of \(z=1,2\) compatible with its parity. Indeed, the exact Dirichlet kernel is
\[
 p_T^{(0,B)}(d,z)=\frac2B\sum_{j=1}^{B-1}
  \cos^T(\pi j/B)\sin(\pi j d/B)\sin(\pi j z/B).
\]
On compatible parity the \(j=1\) and \(j=B-1\) modes reinforce. For \(2\le j<B/2\), the absolute quotient of the paired term relative to the paired principal term is at most
\[
 c_0^{-1} j\,\exp[-\pi^2(j^2-1)T/(2B^2)],
\]
because the seed lies a fixed fractional distance inside the strip so \(\sin(\pi d/B)\ge c_0>0\), the inequality \(|\sin(j\theta)|\le j\sin\theta\) holds on \(0\le\theta\le\pi\), and integrating \((\log\cos x)'=-\tan x\le-x\) gives the eigenvalue ratio bound on this half of the spectrum. At \(j=B/2\) the eigenvalue is zero (T>0). Choose b so that the sum of these upper bounds is less than 1/2, uniformly for large L. The principal term for \(z=1\) or 2 is \(\asymp_b B^{-2}\): its \(T\)-th power eigenvalue remains bounded below by a positive constant depending on fixed b, and the sine of \(\pi z/B\) is order \(B^{-1}\). This yields the asserted lower bound. Since \(2^A\ge N/2\),
\[
 E C_T\ge c_b W_*2^A/L^2\ge c'_b\eta N .
\]
No diffusion approximation at a microscopic endpoint is used.

## 3. Count concentration uniformly over the entire window

For any fixed terminal time \(s\le T\) use the conditional expected terminal count as an exposure martingale through the generations. From one ancestor at an interior position x and any remaining time, the expected live count at terminal time is at most \(2^{A+x}\): every surviving particle has additive weight at least \(2^{-A}\), and the killed additive martingale has expectation at most \(2^x\). The contribution of each parent to the next martingale increment has conditional variance at most \(C 2^{2A+2x}\) since there are at most 8 children with shifts bounded by 1, and disjoint parents reproduce independently. In the strip \(x<U\), so
\[
 E\sum_{\text{killed live at time }j}4^x
 \le 2^U E\sum_{\text{killed live at time }j}2^x
 \le2^U W_* .
\]
Orthogonality of martingale increments therefore gives
\[
 \operatorname{Var}C_s\le C\, 2^{2A+U} W_*s
 \le C_bN^2\eta L^4\,2^{-.2L+1}.
\]
All estimates are conditional on the actual typical starting configuration and its deterministic chosen seeds. They depend on no independence among siblings within a family. Chebyshev and a union bound over \(0\le s\le T\) yield
\[
 \Pr(\max_{s\le T}|C_s-EC_s|>\delta N)
 \le C_{b,\eta,\delta} L^6 2^{-.2L+1}=o(1)
\]
for each fixed \(\delta>0\). In particular with probability \(1-o(1)\), \(C_s<N\) throughout, and \(C_T\ge\alpha N\) for a fixed \(0<\alpha<c'_b\eta/2\); choose \(\delta\le\min(1/4,c'_b\eta/2)\).

## 4. Transfer by rank comparison, then ordinary quantile tightness

The killed subforest is used as a rank lower comparison, **not** asserted to be contained in the genuine labeled selected genealogy. As in 4315, couple its ordered particles injectively to distinct selected particles at least as high, with corresponding families sharing their displacement draws. Initial roots are actual distinct particles. If all killed descendants number at most N, ordering the two offspring lists before selection and retaining the N highest in the actual system leaves an injective rank match for the killed children (drop any killed-barrier violations beforehand). Extra selected parents use independent reproduction draws. This remains a valid coupling because the killed reproduction families are independent conditional on the history (the matching is determined from past positions), and the selected marginals also use the correct independent family law. On a failure of the size cap break the coupling and continue the two original marginal laws; the high-probability cap estimate concerns the killed marginal regardless.

Thus the actual stationary selected cloud at T has at least \(\alpha N\) particles above \(-A\) with probability \(1-o(1)\) conditional on the typical starts. In the notation of ordinary quantile tightness, \(q_\alpha(T)\ge -A\). The stationary unconditional law gives \(q_\alpha(T)-m_T=O_P(1)\) for this fixed \(\alpha\), so \(m_T+A\) is lower tight except for the original arbitrarily small exceptional probability. The quantile bound need not hold conditional on the event of this comparison: simply union-bound its unconditional failure.

Meanwhile \(c_0+L=O_P(1)\) by reciprocal tightness of the rightmost-relative \(W_0/L^2\) with \(F_0=0\). The stationary diffusive raw-mass theorem of 4320 gives \(W_T/W_0\to e^{-\kappa b}\) in probability, so \(c_T-c_0=O_P(1)\) (integer rounding changes the logarithmic difference by at most one). Hence \(m_T-c_T\) is lower tight with arbitrarily small exceptional probability: for each desired tail probability first choose \(\varepsilon\) and the compact mass range, then fix \(\eta,\alpha>0\), then take a sufficiently large quantile-width cutoff and use the preceding bounds. By translation-equivariant stationarity this is lower tightness at time 0. Upper tightness was already proved by the discarded-count bound.

In the subsequential mass-centered Liouville theorem, positive probability of the zero profile would be equivalent to \(m_t-c_t\) escaping to \(-\infty\); the new tightness prohibits it. All stationary local limits are therefore exact nonzero period-two waves. The actual phase distribution (and any dependence on the macroscopic mass or tail) is not identified. A vanishing microscopic mass at an actual cutoff site may still make the support minimum of a local limit differ from the finite-N minimum mark. No speed correction or loss-expectation convergence follows merely from this local result.

Primary context: Bérard–Gouéré rank comparison ([arXiv:0811.2782](https://arxiv.org/abs/0811.2782) and [arXiv:0810.5567](https://arxiv.org/abs/0810.5567)), and the selection principle for continuous-time N-BBM ([arXiv:2407.05792](https://arxiv.org/abs/2407.05792)), a different model and different alignment. The proof above concerns the two discrete critical twin laws and uses their previously established stationary additive-weighted sine and raw-mass results.


Independent cold audits reconstructed the reflected and parity-resolved two-wall heat kernels, the terminal-count martingale variance, the rank coupling and the final stationary tightness transfer. This completes the classification of possible stationary local profiles, not the fine speed. No external peer review or priority claim is made.