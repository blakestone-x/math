# Sharp order and logarithmic phase of stationary additive mass

Use either of the two bounded-offspring lattice laws from [4311](../4311-finite-height-boundary-barrier/theorem.md). In the invariant relative cloud write \(L=\log_2N\), \(W=\sum_i2^{-j_i}\), and let \(F_t\) be the integer front displacement at time \(t\), in units \(d=\log 2\). Write \(W_t\) for the mass after recentering at that front and \(R_t=2^{F_t}W_t/W\) for the ratio before recentering.

**Theorem.** \(W/L^2\) and \(L^2/W\) are tight. Moreover, the stationary phase \(\log_2(W/L^2)\bmod 2\) converges in distribution to the uniform law on the circle of length two. In particular, \(W/L^2\) cannot tend in probability to a positive deterministic constant. In fact every subsequential weak limit of \(W/L^2\) is atomless, since its continuous log-phase projection is uniform. Neither a limiting law for \(W/L^2\) on the positive real line nor a fine speed correction is asserted.

Use the [stationary sine profile](../4320-stationary-sine-profile/theorem.md), which also gives \(R_t\to e^{-\pi^2 b/2}\) in probability at \(t/L^2\to b>0\). Its proof uses only this ratio, so rounding \(t\) to an even integer does not change it. The [earlier mass theorem](../4318-stationary-weighted-depth/mass.md) gives \(\log_2W=O_{\mathbb P}(\log L)\).

## Upper tail of stationary mass

Take a sufficiently large fixed b (e.g. one may choose b=100), t=floor(bL²). Conditional on the initial cloud, select all seeds with j_i/L∈[1/4,1/2] in the heavier parity group; that group has weighted mass at least a fixed fraction of W with probability tending to one by the sine profile (in fact all offsets even in the stationary reachable class here). Let a=floor(3L/4), and K=log₂W−2log₂L−A rounded down and then lowered up to one further unit to ensure matching endpoint parity with this group and t. The large parameter A is fixed and positive before N→∞. Impose killing on contact with lower −a and upper K+1. Because log₂W=O_P(log L), K=o_P(L); on a set of initial clouds of probability tending to one, K/L→0 uniformly after imposing log₂ W≤√L, which holds with probability tending to one. The rank-coupling overflow probability ≤W2^a/N tends to zero uniformly under that bound.

The killed tilted walk from any chosen seed to K at t has point transition at least c_b/L². Indeed the strip has width M=a+K+1∼3L/4, the starting x measured from the upper wall is in [L/4+o(L),L/2+o(L)], and endpoint is at coordinate 1. The exact sine diagonalization gives (2/M)Σ_{r=1}^{M-1} sin(rπx/M)sin(rπ/M)cos(rπ/M)^t. With correct parity, group r with M−r; they contribute equally. The leading pair is ≥c_b/L². For r≤M/2 use |sin(rπ/M)|≤r sin(π/M), and for the eigenvalue ratio observe log cos(rπ/M)−log cos(π/M)≤−(r²−1)π²/(2M²) by tan x≥x, with a zero term at r=M/2 if needed. Since sin(πx/M)≥c₀, choosing b large makes the rest of the sum at most half the leading pair.

The single-seed killed endpoint count Z has E Z≥c_b 2^{-j_i-K}/L² by many-to-one, and E Z²≤C E Z uniformly, stronger than the earlier horizon-dependent estimate. For a child at y≤K with n remaining generations, the expected count =2^{y-K} times tilted transition; disregard lower killing and use the one-wall reflection upper bound C(K+1−y)/(n+1)^{3/2} for terminal site K at unit distance from the upper wall. Thus expected count ≤C/(n+1)^{3/2}, since sup_{r≥1} r2^{1-r}<∞. For each split family bound the expectation of ordered distinct pairs by ≤7C/(n+1)^{3/2} times its conditional expected final descendants, assigning the uniform estimate to one sibling and summing the other. Summing over split parents yields ≤7C EZ/(n+1)^{3/2} at each generation. The sum over n converges, proving the second-moment bound. By Cauchy–Schwarz, P(Z>0)≥c_b 2^{-j_i-K}/L². Independent seed union conditional on the initial cloud fails with probability at most exp(−c_b W2^{-K}/L²)≤exp(−c_b2^A) on the bulk-weight event. Rank coupling then yields
\[
 F_t\ge \log₂ W-2\log₂L-O_P(1).
\]
Since W_t=R_t W2^{-F_t} and R_t=O_P(1), the stationary marginal W_t has W_t/L²=O_P(1), as claimed for W.

## Lower tail of stationary mass

Use the finite-time upper tail for the unselected branching random walk in [Mallein, Lemma 4.2](https://arxiv.org/pdf/1605.08292#page=8) (also [Hu, Lemma 4.4](https://arxiv.org/pdf/1305.6448#page=19) in the opposite sign convention). In Mallein, restrict the crossing event to terminal time \(t\); for the physical displacement maximum \(M_t\) from a single zero seed it gives
\[
 \Pr\{M_t\ge-\tfrac32\log(t+1)+y\}\le C(1+y)e^{-y},\qquad y\ge0.
\]
Unlike the combined two-sided estimate in his Theorem 4.1, this upper bound applies to all \(y\ge0\). Its hypotheses (1.1)–(1.2) hold in both twins: expected offspring number is \(5/4\), total expected tilted mass is one, the tilted jump mean is zero and its variance is \(d^2\). Neither nonlattice increments nor asymptotic tail equivalence is used.

Let \(\mu=\sum_i 2^{-j_i}j_i/W\) and \(z=\lceil\log_2 W-2\log_2 L+A\rceil\) with \(A>0\) fixed, at \(t=\lfloor bL^2\rfloor\) as above. In seed \(i\) apply the above inequality with \(y_i=d(z+j_i)+\tfrac32\log(t+1)\ge0\) for all sufficiently large \(N\), and take a union bound over the full forest. Conditional on the starting cloud, the resulting upper bound on \(\Pr(F_t\ge z)\) is
\[
 C W2^{-z}(t+1)^{-3/2}
 \big(1+d z+d\mu+\tfrac32\log(t+1)\big).
\]
The entropy of the weights \(2^{-j_i}/W\) is \(\log W+d\mu\le\log N=dL\). Also \(W2^{-z}\le L^2 2^{-A}\). Therefore the bound is at most \(C_b(1+A)2^{-A}\) for all sufficiently large \(N\), uniformly in the starting cloud. As \(A\) can grow after \(N\to\infty\), this gives \(F_t\le\log_2W-2\log_2L+O_{\mathbb P}(1)\). Together with the lower displacement inequality proved above, \(F_t=\log_2W-2\log_2L+O_{\mathbb P}(1)\). Substitute in \(W_t=R_tW2^{-F_t}\), use the positive limit of \(R_t\), and invoke stationarity to obtain the two-sided tightness.

## The logarithmic phase

All normalized gaps in the reachable stationary class have even parity because the two jumps \(\pm1\) have the same parity and the class is reached from a cloud at one site. For even \(t\), \(F_t\) is even. Thus, with \(\Theta_t=\log_2(W_t/L^2)\bmod 2\),
\[
 \Theta_t=\Theta_0+\log_2R_t\pmod 2.
\]
Take even \(t\) with \(t/L^2\to b>0\). The increment on the right converges in probability to the deterministic rotation \(-\pi^2 b/(2\log 2)\pmod 2\). The two phase marginals agree by stationarity. For any subsequential limit of the initial phase, Slutsky's theorem shows that its law is invariant under this rotation. Arbitrary \(b>0\) supplies all rotations, so the only possible limit is the uniform circle law. A positive deterministic real-line limit of \(W/L^2\) would instead give a point-mass phase. This does not rule out multiple nondegenerate real-line limits or imply periodic fine speed.
