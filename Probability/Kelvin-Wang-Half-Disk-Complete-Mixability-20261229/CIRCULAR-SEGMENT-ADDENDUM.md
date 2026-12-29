# Addendum: Complete mixability of circular segments near the half-disk

**December 29, 2026.** Companion to *Complete mixability of the half-disk by adaptive tail peeling*. The result below is restricted to a small two-sided band of cuts; it is not a resolution of Wang's convex-body problem in general.

## Theorem

For every real \(a\) with \(|a|\le 3/125=0.024\), put
\[
 K_a=\{(x,t)\in\mathbb R^2:x^2+t^2\le1,\ t\ge a\}.
\]
The uniform probability law on \(K_a\) is \(n\)-completely mixable for every integer \(n\ge3\). The same holds for any nonsingular affine image of \(K_a\).

Here complete mixability means that \(n\) random vectors with this common law can be coupled to have a constant sum; independence is not required. The constant is \(n\) times the centroid. The negative cuts are included even though the cross-section radius is not monotone over their full height interval.

## Proof

### 1. Height distribution and bounds

Write \(f(t)=\sqrt{1-t^2}\), \(Z_a=\int_a^1 f(t)\,dt\), \(m_a=Z_a^{-1}\int_a^1 tf(t)\,dt\), and \(S=3m_a\). The height of a uniform point has density \(f/Z_a\), and its conditional horizontal coordinate given height \(t\) is uniform on \([-f(t),f(t)]\).

Using \(3.14<\pi<22/7\), we have \(Z_a>0.761\) and \(m_0=4/(3\pi)<0.425\). Subtracting the centered first-moment integral at cut zero gives
\[
 |S-4/\pi|\le
 \frac{3|a|(|a|+m_0)}{Z_a}
 <\frac{3(0.024)(0.449)}{0.761}<0.0425 .
\]
Consequently \(1.230<S<1.317\). If \(a\ge0\), truncation increases the mean, so also \(S\ge4/\pi>14/11\).

We use two facts: the concave-density complete-mixability theorem of Puccetti–Wang–Wang (Theorem 4.2, cited below), and the conditional polygon coupling in the accompanying half-disk manuscript. The latter says that if nonnegative radii \(r_i\) satisfy \(\max_i r_i\le\sum_{j\ne i_*}r_j\), the centered uniform intervals \([-r_i,r_i]\) admit a measurable coupling summing to zero. For completeness, select planar vectors \(v_i\) of lengths \(r_i\) closing to a polygon. Their projections on an independent uniformly distributed unit sphere direction in \(\mathbb R^3\) have uniform interval marginals and sum zero. The polygon vectors may be selected measurably, for instance by the compact solution graph argument in that manuscript.

### 2. Remove a balanced upper-tail component

Fix \(c=0.998\), \(\delta=1-c=0.002\), \(k=3/2\), and \(\tau=\int_c^1 f(t)\,dt\). Draw \(t\) with density \(f(t)/\tau\) on \([c,1]\), and conditionally draw \(U\) uniformly on \([-kf(t),kf(t)]\). Define three heights
\[
 t_1=t,\qquad t_2=(S-t)/2+U,\qquad t_3=(S-t)/2-U
\]
and permute them uniformly. At the null endpoint \(t=1\), take \(U=0\).

Since \(k^2(1-c^2)<(0.095)^2\), we have \(kf(t)<0.095\). Both lower heights therefore belong to \((0.020,0.2545)\). For \(a\ge0\) the improved bound \(S>14/11\) places both above \(0.041\). In particular they exceed the cut for every permitted \(a\).

On this low interval \(|f'(z)|<0.27\): equivalently \((0.2545)^2 < (0.27)^2[1-(0.2545)^2]\). Hence
\[
 |f(t_2)-f(t_3)|\le 2k(0.27)f(t_1)<f(t_1)
\]
whenever \(t_1<1\), and the weak inequality holds at \(t_1=1\). Also \(f(t_2)+f(t_3)>1\ge f(t_1)\). Thus the three radii satisfy the triangle inequalities, and the three heights always sum to \(S\).

### 3. Exact removed marginal and concavity of the residual

The exchangeable tail coupling has common height marginal of mass one. Multiplying it by \(3\tau\) gives the upper-tail density \(f\mathbf 1_{[c,1]}\) plus the low density
\[
 B(z)=\frac1k\int_0^\delta
 \mathbf 1_{\{|x-s/2|\le k\sqrt{2s-s^2}\}}\,ds,\qquad
 x=z-(S-1)/2.
\]
Indeed each of the two conditional low-height densities equals \(1/(2kf(t))\) on its interval, canceling the high-height density's factor \(f(t)\) upon integration. The low density has mass \(2\tau\); the entire removed marginal measure has mass \(3\tau\) and first moment \(S\tau=3\tau m_a\), since the exchangeable heights have constant sum \(S\).

The intervals
\[
 I_s=[s/2-k\sqrt{2s-s^2},\ s/2+k\sqrt{2s-s^2}]
\]
are strictly nested for \(0<s\le\delta\), because their left derivative is \(1/2-k(1-s)/\sqrt{2s-s^2}<0\) and their right derivative is positive. For \(x\in I_\delta\), the least \(s\) with \(x\in I_s\) is the smaller root of
\[
 (k^2+1/4)s^2-(x+2k^2)s+x^2=0.
\]
Explicitly,
\[
 \sigma(x)=
 \frac{x+2k^2-2k\sqrt{k^2+x-x^2}}{2(k^2+1/4)},
 \qquad B(z)=\frac{\delta-\sigma(x)}k.
\]
Outside \(I_\delta\) (in the translated coordinate \(x\)), \(B=0\). It is continuous at the endpoints. On the interior, using \(4(k^2+x-x^2)+(1-2x)^2=4k^2+1\), differentiation gives
\[
 B''(z)=-(k^2+x-x^2)^{-3/2}.
\]
Here \(|x|\le\delta/2+kf(c)<0.096\); in particular \(k^2+x-x^2>2\). The derivative jumps of \(B\) at the two support endpoints are nonnegative: from zero to a nonnegative value at the left and from a nonpositive value to zero at the right. Thus, as a distributional inequality, \(B''\ge-2^{-3/2}\,dz\).

Define the residual \(f_{\rm res}=f-B\) on \([a,c]\), zero elsewhere. On this interval \(f''=-(1-t^2)^{-3/2}\le-1\), so \(f_{\rm res}\) is concave on its support, including the endpoints of the low-density band. Moreover \(f\ge f(c)>0.063\), whereas \(0\le B\le\delta/k<0.002\); the residual is strictly positive throughout the interval. Its mass is \(Z_a-3\tau>0\) and its normalized mean remains \(m_a\).

The scalar concave-density theorem now supplies three residual heights with constant sum \(S\); no monotonicity is required. We next verify that *all* such triples in \([a,c]\) satisfy the radius triangle inequalities.

### 4. Residual radius inequalities, including negative heights

Sort the residual heights as \(p\le q\le r\) with \(p+q+r=S\). If \(r\le S/2\), each absolute height is at most \(\max\{0.024,S/2\}<0.659\). Each radius exceeds \(0.7\), so every pair of radii has sum more than \(1\).

If \(r\ge S/2\), then \(r>0.615\) and \(r\) has the greatest absolute height (negative heights have absolute value at most \(0.024\)). Thus \(f(r)\) is the smallest radius. Both other absolute heights satisfy
\[
 |p|,\ |q|\ \le S-r-a:
\]
for nonnegative heights this follows from \(p\le q=S-r-p\le S-r-a\); for negative heights it follows from \(|a|\le0.024<S-c-a\), since \(S-c-a>1.230-0.998-0.024>0.20\). This absolute-value check is necessary when \(a<0\).

Therefore both \(f(p)\) and \(f(q)\) are at least \(f(S-r-a)\). Concavity of \(f\) on \([0,1]\) implies concavity in \(r\) of
\[
 g(r)=f(r)+f(S-r-a),\qquad r\in[S/2,c].
\]
At \(r=S/2\), both arguments are at most \(0.6825\), so \(g(r)>1.4\). At \(r=c\), the second argument is less than \(1.317-0.998+0.024=0.343\), giving
\[
 g(c)>0.063+0.939>1,
\]
where \(f(c)>0.063\) and \(f(0.343)>0.939\) follow by squaring. Both arguments remain in \([0,1]\) throughout. Consequently \(g(r)>1\) on the full interval, and the sum of the two smallest radii exceeds even the maximal possible radius \(1\).

Apply the conditional polygon coupling to the tail and residual height triples. The resulting planar sums are both \((0,S)\). Mixing these couplings with weights \(3\tau/Z_a\) and \(1-3\tau/Z_a\) restores exactly the original height density, while the conditional horizontal marginals remain uniform. This proves the theorem for \(n=3\).

### 5. Four or more copies

For every \(n\ge4\), use the scalar concave-density theorem on the original \(f/Z_a\) to find \(n\) heights with sum \(nm_a\). The radius chord gives
\[
 f(t)\ge f(a)\frac{1-t}{1-a},\qquad a\le t\le1.
\]
Since \(m_a<1.317/3=0.439\), we have
\[
 \frac{m_a-a}{1-a}
 < \frac{0.439+0.024}{1+0.024}<0.475,\qquad
 f(a)>0.999.
\]
For any index \(i\), summing the chord bound over the other \(n-1\) indices yields
\[
 \sum_{j\ne i} f(t_j)
 \ge f(a)\left[n-1-\sum_{j\ne i}\frac{t_j-a}{1-a}\right]
 >0.999[n-1-0.475n]\ge0.999(1.1)>1 .
\]
Thus the polygon inequalities hold for every height configuration. The conditional polygon coupling gives \(n\) uniform points in \(K_a\) summing to \((0,nm_a)\), as required.

Finally, a nonsingular affine map preserves uniform measures and carries a constant sum to the sum at the transformed centroid. \(\square\)

## Scope, references and verification

- R. Wang, *Current open questions in complete mixability*, arXiv:1411.6190v3, Section 2.5, Open Problem 5 ([source](https://arxiv.org/abs/1411.6190v3)).
- G. Puccetti, B. Wang, R. Wang, *Advances in complete mixability*, Theorem 4.2 ([primary PDF](https://www.math.uwaterloo.ca/~wang/papers/2012Puccetti-Wang-Wang-JAP.pdf)). The scalar result holds for a concave density on its support, without monotonicity.
- The accompanying half-disk manuscript, pinned at [91cbc4b5](https://github.com/blakestone-x/math/blob/91cbc4b59640cd67511f17d4f69632f10abf2863/Probability/Kelvin-Wang-Half-Disk-Complete-Mixability-20261229/manuscript.tex), supplies the adaptive peeling method and conditional polygon lemma. The present extension uses a modified spread and tail cutoff, and covers both sides of the diameter.
- The current [Left to Solve entry](https://lefttosolve.com/p/finance-convex-body-complete-mixability) lists the half-disk special case and recent family claims; [aiXiv](https://aixiv.online/problems/wangs-question-on-complete-mixability-of-uniform-laws-on-convex-bodies) records Shmalo's December 17 partial bound \(n\ge Cd\), not a three-copy theorem. Exact comparisons with some recent special-family manuscripts, including Kulhia's frusta claims, remain incomplete; no absolute priority assertion is made.
- A nonzero cut is not merely a nonsingular affine image of the half-disk. Any such map carrying its open circular boundary arc into the target circular arc must preserve the entire circle (the polynomial equation holds identically on the source arc), and hence be a Euclidean isometry of the circle. A diameter must then remain a diameter.

**Internal verification:** the independent nonauthor reconstructed the proof, including the absolute-value bound for negative heights, and executed 23 exact rational inequalities using BigInt. Reproducible checker: [circular-segment-checker.js](circular-segment-checker.js), supplied alongside this addendum. The analytic proof, not the finite arithmetic checks alone, proves the result. This is a companion to the half-disk packet, not a claim about all circular segments or all convex bodies.
