# Relative local-arc equivalence for small displacement, including local knots

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `5aedc184cefb54825f4b147f19ce5ff9083b3bf0f743d372f5d18dfab0f0f7f3`. No external peer review or settled priority. 

Companion to the exact Conjecture22–23 geometric-median closure manuscript (SHA 51c70f857236c4cfdbcc5a558a09affc9623831eee08140714da3d5f71fa69ce), same source Cantarella–Chapman–Reiter–Shonkwiler arXiv1806.00079, §6 Conj23. This strengthens the absolute total variation statement for short arcs to uniform relative probability equivalence for the actual local knot event in the source, including rare events. Separately internally audited appendix, no independent named-problem count.

Let d≥2 be fixed, a≤w_i≤b fixed positive bounds, A any selection of k=o(n) indices, and C=[n]\A. Under the independent product sphere probability σ^A let F_A(v_A)=∑_{i∈A}w_i v_i. Let Q_{n,A} be the marginal of normalized induced Riemannian volume for the weighted closed polygon. For any sequence η_n→0,
\[
 \operatorname*{ess\,sup}_{v_A:\ |F_A(v_A)|\le\eta_n\sqrt n}
 \left|\frac{dQ_{n,A}}{d\sigma^A}(v_A)-1\right|\to0.
 \tag{A1}
\]
Convergence is uniform over the choices of A and bounded length arrays, in the sequential sense of the stated k=o(n) and η_n→0. For an event E_n measured by this selected arc, supported in that displacement region, (A1) yields
\[
 Q_{n,A}(E_n)=(1+o(1))\sigma^A(E_n)
\]
uniformly in such events, including those whose probability tends to zero arbitrarily fast; if the product probability is zero, the closed probability is zero by absolute continuity.

Proof. We use the main theorem's notation and its uniform local central limit estimate (3) for densities p_D of weighted sums over index blocks. On the displayed displacement region,
\[
 p_C(-F_A(v_A))/p_{[n]}(0)=1+o(1)
\]
uniformly: both densities have their Gaussian central values times 1+o(1), |F_A|=o(√n), and \(\sum_{i\in C} w_i^2/\sum_{i=1}^n w_i^2\to1\). This is the bridge marginal RN derivative (main Eq5). In particular the conditioning density p_C(-F_A)≥c n^{-d/2} for n large, uniformly on the region.

It remains to control the source's Riemannian volume, not merely the bridge. Write B_n for the full weighted-sum bridge and \(J_w=\sqrt{\det\sum_i(I-v_iv_i^\top)}\) for the coarea Jacobian in the weighted edge metric (main Eq6). Its marginal RN derivative relative to σ^A is the bridge marginal derivative times
\[
 \frac{E_{B_n}[J_w\mid v_A]}{E_{B_n}J_w}.
 \tag{A2}
\]
The denominator divided by n^{d/2} tends to \(((d-1)/d)^{d/2}\) by the main bridge concentration argument. We show the same for the conditional numerator uniformly on the displacement region.

Split C into two halves C_1,C_2 of linear size. Given v_A, the remaining C coordinates have the weighted bridge to level −F_A. For each half, their conditional marginal relative to independent sphere product is bounded by
\[
 \frac{\sup_y p_{C_2}(y)}{p_C(-F_A)}\le C_0
\]
(and symmetrically for the other half). This conditional formula follows by the same exact block disintegration/coarea argument as the main Eq5; both blocks have densities, and conditional high-block critical values occur only on null sets. Uniform denominator positivity and uniform numerator upper bound are precisely the local CLT. Thus under these conditional distributions, Chebyshev concentration of the unconditioned half empirical covariance matrices transfers with constant C_0. Adding the two half estimates shows uniformly in v_A on the region, in conditional probability,
\[
 n^{-1}\sum_{i\in C}v_iv_i^\top-\frac{|C|}{nd}I\to0.
\]
The selected A matrix sum divided by n has operator norm ≤k/n=o(1) deterministically, so total n^{-1}\sum_i v_iv_i^\top→I/d uniformly in conditional probability. The bounded continuous determinant expression \(0\le J_w/n^{d/2}\le1\) (each matrix sum operator norm ≤n) therefore has expectation tending to the same constant \(((d-1)/d)^{d/2}>0\) uniformly. This proves (A2) tends uniformly to one, and establishes (A1).

Two consequences:

* For k=o(√n), \(|F_A|\le bk=o(√n)\) for every tuple. Thus the entire marginal density approaches one in essential supremum, and every selected-arc event has relative 1+o(1) agreement, even without a displacement restriction.
* For any k=o(n), the source's r-local knot event satisfies \(|F_A|\le2r\), since the two endpoints of the translated arc lie on the boundary of a single ball of radius r (the defining knotted ball-arc pair). Hence for \(r=o(\sqrt n)\), in particular bounded or shrinking r as in the source's small-radius regime, (A1) gives the full relative probability conclusion
\[
 K^{\rm Pol}(n,w,k,r)=(1+o(1))K^{\rm Arm}(n,w,k,r).
\]
No lower bound on the local knot probability is needed, and if it is zero our exact absolute continuity makes both zero. This uses only the subarc event as defined by the source and does not make a claim about other definitions requiring the entire remaining chain to avoid the ball.

The source's Conj23 is thus established in its direct relative interpretation for bounded positive lengths, k=o(n), small r (more generally r=o(√n)). This is independent of the heterogeneous failure of Conj22 for global closure distributions. No extension to unbounded weights or increasing d, no external review or priority claim.
