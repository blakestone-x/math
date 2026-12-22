# The isolated raw log reward at small breakout scale

Take the one-window *raw* additive log gain at τ+bL², relative to deterministic no-entrance background \(\exp[-\kappa(\tau/L²+b)]W\), from [the actual raw-terminal law and compact moment bounds](../4340-raw-mass-and-whole-amplitude/raw-terminal.md). Let \(u=\tau/L²\), \(Q=W/L²\), \(\omega=\lim 2^K/L³\) along a threshold-aligned sequence, and \(\rho_b=e^{\kappa b}\mathfrak f_b\), with \(\mathfrak f_b=4\sum_{n\ge1,\;n\ {\rm odd}} e^{-\kappa n²b}\). With compact initial reciprocal-Q and typical profile cuts, first let N→∞. The compact-expansion limit of its L-scaled hit-weighted expected isolated reward is
\[
 \mathcal I_i(\omega)=\frac{C_i}{2\omega}\int_0^{b_0}\kappa e^{-\kappa u}\int Q\,\mathbb E\log(1+\omega\rho_b e^{\kappa u}A_i/Q)\,\mu_i(dQ)\,du,
\]
where \(\mu_i\) is the unconditioned limiting stationary mass law from 4324, and \(A_i\) is the true whole-packet amplitude, independent of the limiting initial mass and time under the compact rare weighting. A formula after expanding cutoffs in this limit is not a uniform finite-N untruncated assertion.

As \(\omega\downarrow0\), first apply the 4340 small-scale formula at \(s=\omega\rho_b e^{\kappa u}/Q\). The Q-weight and C_i cancel in the leading terms. In the leading integral, \(\log_2 Q\bmod1\) is Haar, even after deterministic shifts, so \(\gamma_i\) averages to \(\bar\gamma_i=\int_0^1\gamma_i\). Therefore
\[
 \mathcal I_i(\omega)=\frac{\kappa\rho_b}{2}
 \left[b_0\big(\log_2(1/\omega)-\log_2\rho_b+
      \mathbb E_{\mu_i}\log_2 Q+\bar\gamma_i+\lambda_i\big)
       -\frac{\kappa b_0^2}{2\log 2}\right]
 +O\big(\omega(1+|\log\omega|)^3\big).
\]
For the error, the law \(Q=2^U E/(\kappa D_i)\) has a bounded density near zero and exponential upper tail. For \(Q\le c\omega\) use \(\log(1+sA)\le \log(1+s)+\log(1+A)\), which makes its hit-weighted contribution \(O(\omega)\); the missing leading expansion terms there are \(O(\omega)\) by integrating \(|\log(Q/\omega)|\). For \(Q>c\omega\) choose c large enough for the small-s theorem; integrate its hit-weighted remainder \(C\omega Q^{-1}(1+|\log(Q/\omega)|)^2\). Intermediate Q∈[cω,1] gives a cubic logarithm and Q≥1 integrable tails.

Since \(E\log_2 Q = 1-\log_2(\kappa D_i)-\gamma_{\rm Euler}/\log2\), the two models' isolated constant difference has sign of
\[
 \bar\gamma_A-\bar\gamma_B+\lambda_A-\lambda_B-\log_2(D_A/D_B).
\]
The Euler terms also cancel by \(\bar\gamma_i=\bar\beta_i+\gamma_{\rm Euler}/\log2\). Both microscopic gaps are strictly positive, but the mass-scale term is strictly negative. Do not infer the sign without new estimates. More importantly even this sequential-limit isolated constant is not fine speed: no-hit drift, particularly a quantitative lower selection-wall law, and recurrence/overlap on L³ time remain. The compact-cutoff order, integration error, and arithmetic phase cancellation were checked independently.
