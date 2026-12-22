# The stationary future maximum, centered by the observed initial mass

Start either of the stationary fixed-size [lattice models](../4311-finite-height-boundary-barrier/theorem.md) with front at zero. Put \(L=\log_2N\), \(W=\sum_i2^{-j_i}\) for the initial additive mass, and \(M_N=\sup_{t\ge0}F_t\) for the future integer front maximum. The known speed is negative for all sufficiently large \(N\) in these models, so this maximum is almost surely finite.

**Theorem.** For each fixed real \(y\),
\[
 \lim_{N\to\infty}\Pr(M_N-\log_2 W\le y)
 = \int_0^1 \exp\!\left[-\frac{C_i}{2}\,2^{-y-u}\right]\,du,
\]
where \(C_i\) is the single-line reach constant for the law. This is an unconditional limiting distribution for the specified stationary-initialized maximum after centering by the measured initial mass. The limiting distribution in A is a translate of that in B by \(\log_2(C_A/C_B)>0\).

## Proof

Because the front moves in steps of size one, the event in the theorem is exactly the failure to hit the integer threshold \(k=\lfloor\log_2 W+y\rfloor+1\), once \(k>0\). By [mass tightness and its reciprocal](../4321-stationary-maximum-and-mass/mass-and-phase.md), \(k=2\log_2 L+O_{\mathbb P}(1)\), so \(k\to\infty\) and \(k=o(L)\) in probability. The proof of [the conditional maximum law](../4321-stationary-maximum-and-mass/theorem.md) is uniform over deterministic clouds with bounded intensity and with \(k\) in any deterministic interval whose lower end tends to infinity and whose upper end is \(o(L)\). This follows from the uniform strip asymptotic, the two clipped cutoff errors, and the uniform spectral survival bound at fixed diffusive time. Therefore it applies after conditioning on the cloud, with the above threshold chosen as a function of that cloud: with probability tending to one the threshold lies between \(\log_2 L\) and \(3\log_2 L\), and its intensity is bounded deterministically by \(2^{-y}\). Consequently
\[
 \Pr(M_N-\log_2W\le y\mid \text{cloud})
 = \exp\!\left[-\frac{C_i}{2}\,2^{-y-1+\{\log_2W+y\}}\right]+o_{\mathbb P}(1).
\]
There is no conditional independence assertion after selection; the exponential comes from the sandwich by killed independent initial lines.

The mass theorem proves \(\log_2(W/L^2)\bmod2\) converges to Haar measure on the circle. Reduction modulo one gives Haar measure on the unit circle. Translating it by the possibly varying \(2\log_2 L+y\) preserves convergence to Haar: either take a convergent further subsequence of the deterministic rotations on the compact circle, or use Fourier coefficients, whose magnitudes are unaffected by rotation. Thus the fractional part in the display converges to a uniform variable on \([0,1]\) (the representative map's discontinuity has Haar measure zero). The bounded conditional probabilities can be averaged, and changing variables \(u\mapsto1-u\) gives the stated integral. Its dependence on \(C_i2^{-y}\) gives the claimed translation. The integral is continuous in \(y\), tends to zero as \(y\to-\infty\), and tends to one as \(y\to\infty\), so these are genuine limiting distribution functions.

This is an ever-hit observable from stationarity, not a count or duration law of independent excursion attempts. In particular no conclusion about the fine speed offset follows.
