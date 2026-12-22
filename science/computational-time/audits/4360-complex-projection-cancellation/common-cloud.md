# Common-cloud complex projection drift agrees below the fine-speed scale

Use the two bounded lattice sibling laws of 4311. For any cloud \(x_1,\ldots,x_N\in\mathbb Z\), write \(W=\sum_i2^{x_i}\), \(\alpha_i=2^{x_i}/W\), \(P_2=\sum_i\alpha_i^2\), and fix any initial-measurable real reference \(h\) and frequency \(\theta\). Let \(A_i=2B_i+D_i/2\) be the raw family mass mark and \(C_i=2B_i-D_i/2\) its signed counterpart, where \(B_i,D_i\) count bright and dark children. In either model \(A_i\in\{1/2,4\}\) with common probabilities \(6/7,1/7\), and \(E[C_i\mid A_i]=A_i-1\): conditional on a poor family this is \(-1/2\), and for a rich family its conditional mean bright and dark counts are \(7/4,1\), giving signed mark \(3\). Marks of different parents are conditionally independent.

The candidate projection and raw mass, divided by the old \(W\), are
\[
 Z=\sum_i\alpha_i e^{i\theta(x_i-h)}(A_i\cos\theta+i C_i\sin\theta),
 \qquad U=\sum_i\alpha_i A_i.
\]
Let \(D_\theta\) be the discarded projection divided by \(W\), and actual discarded raw mass \(R\) divided by \(W\). The retained pair is \(z=Z-D_\theta,\ S=U-R\). Since every parent has at least one child of weight at least half its own, rightmost selection gives \(1/2\le S\le U\le4\), and \(|z|\le S\).

Let \(f:\mathbb C\to\mathbb R\) be any fixed twice continuously differentiable real function on a neighborhood of the closed disk of radius 10. In particular one can use the smooth regularization \(f_\varepsilon(\zeta)=\frac12\log(\varepsilon^2+|\zeta|^2)\) for fixed \(\varepsilon>0\). Put
\[
 F_f(z,w)=\log w+f(z/w).
\]
Then uniformly over all clouds, origins \(h\), and real frequencies \(\theta\), the conditional expected retained log functional satisfies the common-cloud comparison
\[
 \big|E_A[F_f(z,S)\mid\text{cloud}]-E_B[F_f(z,S)\mid\text{cloud}]\big|
 \le C_f\left(\sin^2\theta\, P_2+\sqrt{\log N/N}\right)
\]
for \(N\ge2\). The same bound holds for increments relative to any initial-measurable common functional. In particular, integration of this pointwise difference under either stationary cloud law gives \(O_f(L^{-4}+\sqrt{\log N/N})=o(L^{-3})\) at \(|\theta|=O(1/L)\), using \(E P_2=O(L^{-2})\) from the stationary moment theorem and \(L=\log_2 N\).

## Deterministic complex trim approximation

Let \(H(v)\) be the all-candidate upper-tail count divided by \(N\), and \(g(v)\) its conditional mean, common across the two models by equality of first-generation displacement means. Then the discarded upper-tail count divided by \(N\) is \((H(v)-1)_+\), since selection clips at one. Define \(a_v=2^v e^{i\theta(v-h)}\); its difference satisfies \(|a_v-a_{v-1}|\le(3/2)2^v\). Discrete summation by parts (each discarded child at \(x\) contributes \(\sum_{v\le x}(a_v-a_{v-1})=a_x\)) gives
\[
 D_\theta=\frac NW\sum_{v\in\mathbb Z}(a_v-a_{v-1})(H(v)-1)_+.
\]
The deterministic approximation
\[
 d_\theta=\frac NW\sum_{v\in\mathbb Z}(a_v-a_{v-1})(g(v)-1)_+
\]
is common. The corresponding raw deterministic trim is \(r=d_0\), exactly the trim functional of the uniform raw drift theorem (the choice of \(h\) is immaterial at \(\theta=0\)). The normalized deterministic mean candidate measure has total mass 1 in raw weight, so its smallest-count trim defines a nonnegative measure with raw mass \(0\le r\le1\); it follows that \(|d_\theta|\le r\).

Conditional Hoeffding over at most \(2N+1\) threshold patterns gives \(\sup_v|H(v)-g(v)|\le\delta_N=C\sqrt{\log N/N}\) except with probability \(O(N^{-10})\) for a sufficiently large fixed \(C\). Every nonzero positive-part term on either side satisfies \(2^v\le4W/N\), because candidate raw mass is at most \(4W\) and its deterministic mean is \(W\). Thus on this event the complex trim approximation error is bounded by a constant times \(\delta_N\), by the difference bound and the geometric sum over all relevant levels. On its complement \(|D_\theta|\le R\le4\), \(|d_\theta|\le1\), so unconditionally on the conditional family randomness
\[
 E[|D_\theta-d_\theta|+|R-r|\mid\text{cloud}]=O(\delta_N).
\]
This estimate is uniform over \(\theta,h\), with no assumption on the stationary shape.

## Common-mark coupling and conditional Taylor comparison

Couple the common marks \(A_i\) of the two models exactly, sampling conditional family choices independently over parents. Define \(S_0=\max(1/2,U-r)\) from the coupled marks; it is common and belongs to \([1/2,4]\). Since the actual \(S\ge1/2\), \(|S-S_0|\le|R-r|\). Replace \((z,S)\) by \((Z-d_\theta,S_0)\). Both actual and approximated numerators have modulus at most 5, and both denominators are at least \(1/2\) and at most 4. Throughout this convex set their ratios have modulus at most 10; the fixed function \(F_f\) has uniformly bounded first derivatives. The replacement therefore costs \(O_f(\delta_N)\) in conditional expectation.

Now condition on all the \(A_i\). The conditional mean \(\bar Z\) of \(Z\) is common, because the means of \(C_i\) conditional on \(A_i\) agree. Bounded independent conditional sibling marks give
\[
 E[|Z-\bar Z|^2\mid (A_i),\text{cloud}]\le C\sin^2\theta\sum_i\alpha_i^2.
\]
The denominator \(S_0\) and deterministic \(d_\theta\) are fixed under this conditioning. Taylor-expand the real function of the complex numerator \(z\mapsto F_f(z,S_0)\) at \(\bar Z-d_\theta\), treating real and imaginary components as two real coordinates. The linear centered term has expectation zero and the bounded Hessian gives conditional remainder bounded by \(C_f\sin^2\theta P_2\). The center and entire interpolation segment remain in the indicated disk because \(|\bar Z|\le4\). Thus both models give the same common-mark term \(E F_f(\bar Z-d_\theta,S_0)\) within the stated errors. This proves the comparison.

## Scope

This is an explicit fixed-cloud reduction below the \(L^{-3}\) scale for a fixed smooth bounded-derivative regularization. The ordinary raw speed identity and its leading split are already known separately. Here one cannot infer equality of stationary projected drifts across the two models, whose invariant shape laws differ; rather any difference at the scale in question is carried by invariant shape measures when averaging the common reduced functional. A genuine unregularized complex logarithm at a potentially vanishing projection, or a regularization parameter tending to zero with \(N\), requires additional uniform control of its derivatives and small denominators. Nor is this a next-order speed calculation.

## Genuine log-amplitude corollary for subcritical frequencies

The regularization can be removed for every cloud when \(|\theta|L\le\pi-\eta\) with fixed \(0<\eta<\pi\). In fact normalize any cloud maximum to zero. Its weighted mass fraction strictly below \(-aL\), for \(a>1\), is at most \(N2^{-aL}/W_{\rm rel}\le N^{1-a}\), since \(W_{\rm rel}\ge1\). The remaining exponential phases lie on an arc of length at most \(a(\pi-\eta)\). Choose \(a>1\) so that this length is strictly less than \(\pi\), and rotate the arc midpoint to the positive real axis. The real projection of the remaining mass is bounded below by its mass times the positive cosine of the half-length; the omitted part changes it by at most \(N^{1-a}\). Thus the modulus of the normalized complex projection is bounded below by a fixed \(c_\eta>0\) for all clouds and all sufficiently large \(N\), independent of the real angular origin \(h\). Choose a smooth radial function agreeing with \(\log|\zeta|\) for \(|\zeta|\ge c_\eta\), smoothly extended near zero. The comparison then holds for the genuine log-amplitude increment, without artificial regularization on any actual selected or initial configuration. Its normalized shape term \(\ln|\sum_j\alpha_j e^{i\theta(x_j-h)}|\) is bounded for each such frequency, and in stationary shape its expected increment is zero, so the genuine log-amplitude increment has stationary mean equal to the raw speed.

The same argument is quantitative with \(\eta=\eta_L\downarrow0\), \(\eta_L\sqrt L\to\infty\), and \(a_L=1+\eta_L/(2\pi)\). Then the arc half-length has cosine of order \(\eta_L\), and \(N^{1-a_L}=\exp(-c\eta_LL)=o(\eta_L)\). The lower modulus is at least \(c\eta_L\); choose a smooth log-modulus extension with gradient \(O(\eta_L^{-1})\) and Hessian \(O(\eta_L^{-2})\) (constant inside a smaller disk and smoothly interpolated using a fixed scaled cutoff). The common-cloud integrated error is now
\[
 O(\eta_L^{-2}L^{-4}+\eta_L^{-1}\sqrt{\log N/N})=o(L^{-3}).
\]
This does not reach the critical-width fine-shift frequency where \(\pi-|\theta|L=O(\log L/L)\), nor prove the stationary-shape comparison needed for a speed difference.

Independent reconstruction verified the common raw-mark coupling, shared signed conditional mean, complex tail summation, regularization and subcritical unregularized corollary.