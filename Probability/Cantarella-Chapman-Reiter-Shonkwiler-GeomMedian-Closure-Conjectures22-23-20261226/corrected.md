# A weighted-median closure sampler that removes the length-heterogeneity bias

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `c8c87980327658eb02df0746a28337b4b8b7fcd1c8cdff614bb0f16bd66c5399`. No external peer review or settled priority. 

Companion to the exact Cantarella–Chapman–Reiter–Shonkwiler Conj22–23 manuscript (23017 bytes, SHA51c70f857236c4cfdbcc5a558a09affc9623831eee08140714da3d5f71fa69ce). Same source arXiv1806.00079 (J Phys A51 (2018) 434002), and same induced Riemannian closed polygon measure. The original geometric-median closure works in total variation only for asymptotically equilateral bounded length arrays (main theorem). Here we provide a corrected map with vanishing total-variation bias for every bounded positive length array. This is a probabilistic sampling theorem, not a runtime or experimental validation claim. Related but different prior is Cantarella–Schumacher CoBarS arXiv2310.19134, exact importance weighting for a Möbius/conformal-barycenter closure; we make no claim about the novelty of inverse chart machinery itself.

## The corrected map

Fix d≥2 and lengths a≤w_i≤b with fixed positive a,b. Given independent uniform directions u_i∈S^{d−1}, minimize the convex coercive function
\[
 \mathcal F(x)=\sum_{i=1}^n|u_i-w_i x|
             =\sum_i w_i|u_i/w_i-x|.
 \tag{C1}
\]
The minimizer is unique for almost every sample when n≥3: if two distinct minimizers, equality for each norm under convex interpolation forces all points u_i/w_i to lie on their common line. Almost surely the first two scaled points differ, and conditional on them a third independent uniformly distributed point on a sphere meets that line at at most two points, a null event. Coercivity follows from \(\mathcal F(x)\ge|x|\sum_iw_i-n\). If x is not a scaled sample point, its stationarity condition is
\[
 \sum_i w_i\frac{u_i-w_i x}{|u_i-w_i x|}=0.
\]
Thus the map
\[
 v_i=\frac{u_i-w_i x}{|u_i-w_i x|}
 \tag{C2}
\]
closes the prescribed edges w_i v_i. For definiteness accept the sample only when its unique minimizer satisfies |x|<1/b. This guarantees x is not u_i/w_i, because those points have norm 1/w_i≥1/b. The output is a subprobability P'_n on the closed fiber. Let Q_n be the normalized induced Riemannian measure for the original edge vectors, defined in the main theorem.

**Theorem.** As n→∞, P'_n has mass tending to one and its normalized law satisfies
\[
  d_{\rm TV}(P'_n/P'_n(M_n),Q_n)\to0
\]
uniformly over all such arrays. In the equilateral case w_i=w, replacing x by wx in (C1) gives exactly the original geometric-median closure; for heterogeneous weights the offsets are w_i x, rather than a common shift. No asymptotic equality of the lengths is needed.

## Proof

Use the bridge B_n and its exact coarea relation to Q_n from the main theorem, including its uniform weighted-sum LLT and concentration by two-half conditional density domination. In addition to the concentration matrices displayed there, the identical proof gives
\[
  n^{-1}\sum_i w_i^2 v_i v_i^\top - m_{2,n}I/d\to0
\]
in B_n probability, uniformly (each entry of each summand remains bounded). Here m_{2,n}=n^{-1}\sum_iw_i² lies in [a²,b²]. It suffices to prove along subsequences where m_{2,n}→m_2, because every sequence has such a further subsequence.

For any x with |x|<1/b and regular closed tuple v, put q_i=w_i²|x|², z_i=w_i x·v_i and
\[
 r_i=\sqrt{1-q_i+z_i²}-z_i,\qquad u_i=w_i x+r_i v_i.
\]
Then u_i are unit vectors, r_i>0, and x is the unique minimizer of (C1) by stationarity and convexity. Indeed nonuniqueness would force all scaled points u_i/w_i collinear on a line containing the minimizer, hence v_i collinear, contrary to regularity. Conversely every accepted regular output gives this inverse chart. Accepted outputs that are collinear would imply each scaled point on their common line through x, a product-null event as already established. Thus the chart on |x|<1/b and the regular fiber describes the accepted arm measure up to null sets. Its local invertibility and smoothness follow from the positive-definite weighted Hessian
\[
 H'(x,v)=\sum_i \frac{w_i²}{r_i}(I-v_iv_i^\top).
\]
The exact sphere area Jacobian at fixed x is
\[
 J_i'=\frac{r_i^{d-1}}{\sqrt{1-q_i+z_i²}}.
\]
The same local-coordinate coarea Jacobian proof as main §4 applies without modification: fixed-x ray chart (v_i→u_i) has product determinant ∏J_i', and derivative of the constraint F(v(x,u))=∑w_i v_i in x at fixed u is −H', because v_i changes by −w_i(I−v_iv_i^\top)dx/r_i. Canceling the constraint-coordinate volume factor gives exact density relative to B_n,
\[
 f_n'(v)=p_{[n]}(0)
  \int_{|x|<1/b}\det H'(x,v)\prod_iJ_i'(x,v_i)\,dx,
 \qquad E_{B_n}f_n'=P'_n(M_n)\le1.
\]
No assumption about acceptance probability enters.

For fixed R, restrict the integral to |x|≤R/√n, write x=t/√n, and call it f_n^{\prime R}. As in main §5, Taylor expansion is uniform on this t-ball and all bounded weight arrays:
\[
 \sum_i\log J_i'
 =-\frac{d-1}{\sqrt n}t\cdot\sum_iw_iv_i
 -\frac{d-2}{2}m_{2,n}|t|²
 -\frac12 t^\top(n^{-1}\sum_iw_i² v_iv_i^\top)t
 +O_R(n^{-1/2}).
\]
The first term is identically zero on the closed fiber. Thus the limiting exponent is \(-m_2(d-1)^2 |t|²/(2d)\), uniformly over |t|≤R in bridge probability. Because r_i=1+O_R(n^{-1/2}), the rescaled Hessian H'/n converges uniformly in t in bridge probability to \(m_2(d-1)I/d\), using the weighted-squared covariance concentration. The uniform LLT gives \(n^{d/2}p_{[n]}(0)\to(d/(2\pi m_2))^{d/2}\). Hence
\[
 f_n^{\prime R}\to L_R:=
 \left(\frac d{2\pi m_2}\right)^{d/2}
 \left(\frac{m_2(d-1)}d\right)^d
 \int_{|t|\le R}e^{-m_2(d-1)^2|t|²/(2d)}dt
\]
in bridge probability. The local integration and uniform errors give this directly; no near-boundary estimates needed. By the elementary Gaussian integral L_R↑1 as R→∞. Since f'_n≥f_n^{\prime R} and E f'_n≤1, the bound E min(1,f'_n)≥E min(1,f_n^{\prime R}) gives liminf E min(1,f'_n)≥L_R. Let R→∞: E min(1,f'_n)→1. This implies both E f'_n→1 and, after normalization, total variation to B_n tends to zero (equivalently E|f'_n−1|→0 by identity |y−1|=1+y−2min(1,y)). The bridge differs from Q_n by vanishing total variation via the main coarea concentration. Subsequence compactness now proves the assertion over all bounded arrays, and also the stated uniformity: failure of uniformity would supply a sequence of arrays violating the sequential result.

## Interpretation

The original source closure is biased for heterogeneous weights because its ray product has a residual unweighted linear term, which gives a nontrivial limiting tilt. The corrected offsets are proportional to length, so the linear term is the weighted closure constraint and cancels exactly. Both maps are solutions of convex geometric median minimization problems (with different input radial scalings); the corrected map produces asymptotically unbiased samples from the actual induced Riemannian closed-polygon volume, and rejection probability tends to zero. This is independent of CoBarS's exact Möbius reweighting algorithm.

The acceptance restriction is a deliberate measurable safeguard ensuring the inverse geometry. We do not claim that the map on exceptional samples outside the accepted region has any particular distribution, that its numerical implementation is efficient at finite n, exact unbiasedness for finite n, or that unbounded length ratios/increasing d are covered. No expert review or priority settled.
