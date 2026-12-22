# Exact weighted-cloud reach at sublogarithmic targets

Use either of the explicit offspring laws in [4311](../4311-finite-height-boundary-barrier/theorem.md), with integer displacements \(\pm1\) in units \(\log 2\). Let a deterministic initial cloud of at most \(N\) particles have offsets \(j_v\ge0\) behind its front at zero. Use \(L=\log_2 N\), \(W=\sum_v2^{-j_v}\), \(p_v=2^{-j_v}/W\), \(S=2^{-k}W\), and
\[
 H_N=\sum_v p_v(1-j_v/L)_+.
\]
Write \(P_N(k)\) for the probability the selected process ever hits the positive integer level \(k\). The constants \(C_i\) are the two unequal single-seed reach constants [computed and bounded in 4315](../4315-selected-seed-reach/reach-constants.md).

**Theorem.** If \(k\to\infty\) and \(k=o(L)\), then, uniformly over clouds with \(S\le M\) for each fixed \(M<\infty\),
\[
 P_N(k)=1-\exp(-C_i S H_N)+o(S).
\]
In particular \(P_N(k)/S=C_iH_N+o(1)\) in the rare regime \(S\to0\). In the stationary cloud of either law, whenever \(k-2\log_2 L\to\infty\) and \(k=o(L)\), the conditional ratio \(P_N(k)/(W2^{-k})\) converges in probability to \(C_i/2\). In fact for any \(k\to\infty\), \(k=o(L)\), the stationary conditional chance equals \(1-\exp[-(C_i/2)W2^{-k}]+o_{\mathbb P}(1)\). The two constants differ, but this does not compare stationary speed or unnormalized probabilities between models.

## Lower bound

Take \(a_-=\lfloor L-k-\sqrt L\rfloor\), positive for all large \(N\). Apply the [independently audited multiseed strip bound](../4317-weighted-cloud-reach/theorem.md) with lower wall \(-a_-\) and upper target \(k\). Its cap error is at most \(S2^{a_-+k}/N=o(S)\). The exact truncated-strip factor is
\[
 T_{a_-}=\sum_v p_v\frac{(a_--j_v)_+}{a_-+k}=H_N+o(1),
\]
uniformly in clouds, as \(a_-/L\to1\) and \(k/L\to0\). Indeed, changing the cutoff changes the positive part by at most the change in cutoff, and these numerators are at most \(a_-\). Exponentiation is Lipschitz on nonnegative intensities, giving the desired lower inequality with \(o(S)\) error.

## Upper bound

Fix \(b>0\), let \(T=\lfloor bL^2\rfloor\), and put \(a_+=\lceil L+6\log_2 L\rceil\). Start the unselected full forest from the same cloud and realize the selected process inside it by top-\(N\) pruning.

First charge every selected particle at time at most \(T\) that touches or crosses the lower wall \(-a_+\) for the first time in its ancestry; include initially discarded-below-wall particles at time zero in this charge (they are **not** discarded from the actual process). There are at most \(N\) charged particles per time. At a charged site, the conditional chance of any descendant ever hitting \(k\), even without selection, is at most \(2^{-a_+-k}\) by critical additive martingale. Conditional expectations and the union bound thus charge at most \((T+1)N2^{-a_+-k}=o(S)\) uniformly since \(W\ge1\). This charge also covers arbitrarily late hits descended from any such early ancestor.

Any hit by time \(T\) not yet charged is an upper hit in the unrestricted lower-killed forest. The independent seeds yield probability \(1-\prod_v(1-u_v)\), where the [uniform strip estimate](../4317-weighted-cloud-reach/theorem.md) gives \(u_v=(C_i+o(1))2^{-k-j_v}(a_+-j_v)_+/(a_++k)\) and \(u_v\le2^{-k}\). Thus this contribution is bounded above by \(1-\exp(-C_i S H_N)+o(S)\); here \(T_{a_+}=H_N+o(1)\) and the error between the negative log of the product and the sum of its probabilities is \(O(2^{-k}S)\).

For a first hit after \(T\) still not charged, its time-\(T\) ancestor has remained strictly within the two walls \((-a_+,k)\) in the full forest. From any such ancestor at site \(x\), the chance of an eventual hit by a descendant is at most \(2^{x-k}\), again via the additive martingale. Sum over these ancestors, enlarging to the full two-wall killed forest. By the tilted simple symmetric walk many-to-one identity, the resulting probability bound is at most
\[
 S \max_{0<r<a_++k}\mathbb P_r(\tau_{\{0,a_++k\}}>T).
\]
The [uniform killed-walk limit](../4320-stationary-sine-profile/two-wall-constraints.md), for strip width asymptotic to \(L\), bounds its limsup after division by \(S\) by the maximum Brownian survival in \((0,1)\) at time \(b\). The sine series bounds this by \(C e^{-\pi^2 b/2}\) for \(b\ge1\). Take \(N\to\infty\) at each fixed \(b\), then \(b\to\infty\). This makes the combined upper error \(o(S)\), including hits at unbounded times.

## Specialization to stationarity

The [sharp stationary mass bound](mass-and-phase.md) gives \(S=o_{\mathbb P}(1)\) when \(k-2\log_2 L\to\infty\). The [stationary sine profile](../4320-stationary-sine-profile/theorem.md) gives
\[
 H_N\longrightarrow\int_0^1(1-x)\frac{\pi}{2}\sin(\pi x)\,dx=\frac12
\]
in probability. Apply the deterministic estimate conditionally on the cloud. For the absolute conditional estimate without a bound on \(S\), restrict first to \(S\le M\), where the bounded-intensity result applies and replacing \(H_N\) by \(1/2\) gives \(o_{\mathbb P}(1)\). On \(S>M\) the same strip lower bound has cap error at most \(W2^{-\sqrt L}=o_{\mathbb P}(1)\), by the [sharp mass theorem](mass-and-phase.md), and \(T_{a_-}\to1/2\). Hence on \(S>M\), both the true probability and the claimed approximation differ from one by at most \(e^{-cM}+o_{\mathbb P}(1)\), with \(c>0\) fixed. Let \(M\to\infty\). For target heights \(k=2\log_2 L+O(1)\) rounded to integers, \(W2^{-k}\) and its reciprocal are tight. Its mass factor has an asymptotically uniform logarithmic phase and cannot be replaced by a positive deterministic constant on scale \(L^2\). It is the shape-corrected coefficient \(C_i/2\), not the shallow-seed coefficient \(C_i\). What this does **not** prove is a renewal or excursion-frequency relation that would convert this ever-hit probability with a random initial intensity into a fine correction to long-run speed.

The bound was reconstructed independently with a longer time cutoff and then simplified to the two-wall argument above; both calculations were checked internally.
