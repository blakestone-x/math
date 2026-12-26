# Exact essential norm and temporal norm jump of inward two-mode switching semigroups

**Verification update (26 December 2026):** two independent internal mathematical audits passed. Original audited source SHA256 `d5dda6f50b07a2ba064cd2153cd1e074527d2b9e7dcd66ac0fcba7e65b34782d`; editorial status/credit only, proof unchanged. External validation and comprehensive priority provisional.

Companion to the endpoint classification candidate for Kurasov–Mugnolo–Wolf, arXiv:1812.07788, https://arxiv.org/pdf/1812.07788, Remark 4.10. No new named count, expert validation, definitive priority or accepted erratum. Classical compact integral-kernel and transport arguments are prior methods. This companion gives the exact essential norm at every time and the exact size of the norm-continuity failure. Positive-rate exponential uniform convergence is already a consequence of general PDMP work by Benaïm–Le Borgne–Malrieu–Zitt, arXiv:1204.4143 Theorem 4.6; this is a different operator-norm refinement.

## Statement

In the normalized open interval (0,1), consider the two affine inward velocities F_1(x)=-bx, F_2(x)=d(1-x), b,d>0, with continuous nonnegative bounded switch rates λ,μ on [0,1]. Strict positivity anywhere is not needed for this companion. Let T_t be the forward probability-preserving semigroup on L1((0,1)×{1,2}) with mass norm. Write
\[
p_1(t,x)=\exp[-\int_0^t\lambda(xe^{-bu})du],\qquad
p_2(t,x)=\exp[-\int_0^t\mu(1-(1-x)e^{-du})du],\quad
m(t)=\max_{i,x\in[0,1]}p_i(t,x).
\]
Then for every t≥0 its essential norm (distance to compact linear operators) is exactly
\[
\|T_t\|_{\rm ess}=m(t).
\]
For any two distinct nonnegative times t,s,
\[
\|T_t-T_s\|_{\rm ess}=
\max_{i,x\in[0,1]}(p_i(t,x)+p_i(s,x)).
\]
For every finite t≥0,
\[
\lim_{h\to0,\;t+h\ge0,\;h\ne0}\|T_{t+h}-T_t\|_{1\to1}=2m(t).
\]
In particular at t=0 the right limit is 2. The essential exponential growth bound exists and is
\[
\lim_{t\to\infty}\frac1t\log\|T_t\|_{\rm ess}
=-\min(\lambda(0),\mu(1)).
\]
These claims are strictly more precise than quasi-compactness and eventual norm-continuity assertions. The companion uses the actual affine source transport, without extra differentiability of rates.

## Proof

Decompose T_t=S_t+K_t into the exactly zero-switch contribution S_t and all contributions with at least one switch K_t. The no-switch forward maps are the affine pushforwards of p_i(t,x) multiplied by the starting density, separately for each mode. They are transport operators with norm m(t) since the flow maps are injective and change of variables preserves mass. The functions p_i are jointly continuous in (t,x), on compact time intervals including time zero.

### Compactness and norm-continuity of the positive-switch part

Fix t>0 and exactly n≥1 switches. Starting mode i determines the entire alternating sequence of mode labels. The vector of ordered jump times 0<s_1<...<s_n<t has a density on the simplex given by the product of the n rates evaluated at each pre-jump coordinate and the exponential of minus the total integrated rates over all n+1 dwell intervals. This follows by conditioning successively on the time of the next jump and the final no-jump event; equivalently by the thinning construction. The weight is jointly continuous in the starting coordinate and ordered times, including the closure of the simplex, because the affine flows and rates are continuous. The weight is bounded by M^n where M=max(||λ||∞,||μ||∞).

Hold the first n-1 times fixed and vary only the last time r=s_n over (s_{n-1},t), putting s_0=0 for n=1. The final coordinate y is a smooth strictly monotone function of r. Indeed if z is the location at the last switch from mode j to mode k, its derivative is
\[
\frac{\partial y}{\partial r}
= \partial_z\phi_k(t-r,z)(F_j(z)-F_k(z)).
\]
Here φ_k is the affine deterministic flow. The identity follows from differentiating the two composed flows, using the flow relation F_k(φ_k(u,z))=∂_zφ_k(u,z)F_k(z). Since |F_1(z)-F_2(z)|=bz+d(1-z)≥min(b,d) for all z∈[0,1] and ∂_zφ_k=e^{-rate_k(t-r)}, the magnitude is bounded below by e^{-max(b,d)t}min(b,d)>0. Thus changing variables from r to y gives a density: the continuous jump-time weight divided by this derivative magnitude at the unique inverse r, inside the interval swept by the two end positions, zero outside. It is bounded uniformly in starting x and previous times by M^n e^{max(b,d)t}/min(b,d).

For fixed previous times with s_{n-1}<t, as the starting point x varies, both interval endpoints move continuously, the inverse on the open image interval is continuous jointly in x,y, and the displayed weights are continuous. Therefore for x approaching x_0, the final-coordinate density converges pointwise for all y except the two limiting interval endpoints, and converges in L1 by dominated convergence. Integrating over the previous time simplex preserves L1 continuity. The kernel of the exactly-n-switch transition is consequently an L1-continuous function of the starting point over [0,1], with values in the finite direct sum of the final-mode L1 spaces. Its compactness as an operator on L1 follows explicitly: uniform continuity in x allows replacement of that kernel by finitely many representative columns on a sufficiently fine finite partition of [0,1]. This gives finite-rank operators converging in operator norm; for each input the error is bounded by the maximal L1 column error times its norm. Handle both starting modes by direct sum.

The same argument proves joint L1 continuity of the kernel in (t,x) on t>0. To fix the previous-time integration region while varying t, change all previous time variables to s_j/t in the fixed unit simplex and include the Jacobian factor t^{n-1}. The last variable change to final coordinate is unchanged. All bounds are uniform on any compact positive time interval. Thus the exactly-n-switch operator is norm continuous for t>0 by compact-parameter uniform continuity of its columns. The total weight for n switches is at most M^n t^n/n!, uniformly over starting point and mode, so the operator series of n≥1 terms converges in norm uniformly on compact time intervals. K_t is compact for each t>0, and norm continuous there. At t=0 set K_0=0; its norm is at most the probability of at least one jump, bounded by 1-e^{-Mt}, so it is norm continuous there as well.

### Essential norm and distance of the deterministic contributions

For any t and initial interior x_0 and mode i, take disjoint nondegenerate intervals I_n shrinking towards x_0, and normalized probability indicators f_n on them in that mode. For t fixed, the affine images of I_n are disjoint. Continuity of p_i gives ||S_tf_n||→p_i(t,x_0). Thus the pairwise distances of S_t f_n tend to 2p_i(t,x_0) as distinct indices tend to infinity. For every compact C, the sequence Cf_n has a Cauchy subsequence, which implies ||S_t-C||≥p_i(t,x_0) by the triangle inequality. Take the supremum over interior x_0 and modes, equal by continuity to m(t). The opposite bound is ||S_t||=m(t) and C=0. Since K_t is compact, this proves the exact essential norm.

Now t≠s. For interior x_0 in either mode, the two deterministic flow images φ_i(t,x_0), φ_i(s,x_0) are distinct, since the velocities are strictly nonzero in the interior. Choose all I_n in a sufficiently small neighborhood so that the t-images and s-images lie in disjoint fixed neighborhoods. Within either one the images for different n are disjoint by injectivity. The vectors (S_t-S_s)f_n consequently have pairwise disjoint supports for distinct n, and their norms tend to p_i(t,x_0)+p_i(s,x_0). The same compact-subsequence argument gives the lower bound for the essential norm of the difference. For the upper bound, for any signed f=(f_1,f_2),
\[
\|(S_t-S_s)f\|_1\le
\sum_i\int_0^1(p_i(t,x)+p_i(s,x))|f_i(x)|dx
\le \max_{i,x}(p_i(t,x)+p_i(s,x))\|f\|_1.
\]
The compact differences K_t-K_s do not change essential norm. This proves the second assertion.

The full norm distance is at least its essential norm, and at most the same deterministic upper bound plus ||K_t-K_s||. Joint continuity of p_i on compact time intervals and norm continuity of K_t prove the limit exactly 2m(t) (also from the right at zero). This explicitly quantifies the source's failure of eventual norm continuity while preserving ordinary strong continuity.

Finally φ_1(u,x)→0 and φ_2(u,x)→1 uniformly for x∈[0,1]. Consequently λ(φ_1(u,x))→λ(0) uniformly, μ(φ_2(u,x))→μ(1) uniformly; continuity of rates suffices. Integrating over u and using uniform Cesàro convergence gives -log p_1(t,x)/t→λ(0) uniformly in x, and likewise for mode2. Taking the maximum of survival probabilities gives the stated essential growth rate exactly.

## Scope and relationship

This proves compact regularization of the entire positive-number-of-switches contribution, not full density smoothing of T_t: the nonzero unswitched affine transport survives at every finite time. It proves exact essential norm and temporal norm jumps even for rates vanishing in the interior, but does not import the previous recurrence classification to those additional reducible cases. With strict interior positivity, the previous companion's complete recurrence and TV classification applies and quasi-compactness is equivalent to positivity of both attracting endpoint rates. This new proof gives the exact exponential essential decay rate even when the norm convergence rate of the full semigroup is slower due to isolated eigenvalues. It does not claim the precise spectral gap or a device-specific time constant. The source question is strictly mathematical; general compact transport decompositions are well established and priority of these exact expressions remains provisional.
