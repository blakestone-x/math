# Werner's Gaussian affine surface-area problem: the exact unrestricted maximizer

We solve the unconstrained Gaussian affine surface-area maximization problem posed by Elisabeth Werner in Problem 7 of the 2019 problem list hosted by Galyna Livshyts. In every dimension at least two, the unique maximizer among arbitrary Euclidean convex bodies is the ball centered at the Gaussian origin and of squared radius n(n−1)/(n+1). There is no assumption on symmetry, location, volume, or boundary regularity. The proof transfers the full spherical floating-area inequality through a pointwise weight comparison whose optimal touching radius is exactly the optimum among spherical caps. The same mechanism covers a broad class of other radial weights.

## 1. Statement

Let n≥2 and let K be an arbitrary compact convex body with nonempty interior in R^n. Denote by k(K,x) its generalized Euclidean Gauss curvature, by dA Euclidean surface area on its boundary, and by \omega_{n-1}=n|B_2^n| the area of the Euclidean unit sphere. Put
\[
a=\frac{n(n-1)}{n+1}.
\]
For the Gaussian functional we first use the unnormalized integral
\[
A_G(K)=\int_{\partial K} k(K,x)^{1/(n+1)}
                       e^{-|x|^2/2}\,dA(x).
\]

**Theorem 1.** Every such K satisfies
\[
\boxed{\quad A_G(K)\le \omega_{n-1}
              \left(\frac{n(n-1)}{e(n+1)}\right)^{n(n-1)/(2(n+1))}.\quad}       \tag{1}
\]
Equality holds if and only if K is the ball \sqrt{a}\, B_2^n centered at zero.

In the literal normalization of Werner's Problem 7,
\[
as_g(K)=\int_{\partial K} k(K,x)^{1/(n+1)}
      \frac{1}{(2\pi)^n}e^{-|x|^2/2}\,d\mu_K(x),
\]
where \mu_K denotes Euclidean boundary area, the maximum is the right side of (1) multiplied by (2\pi)^{-n}. Using the usual Gaussian density normalization instead only changes this outside constant and not the optimizer.

The result follows from the following general statement. Let w:[0,\infty)\to(0,\infty) be a finite positive continuous function such that \log w is concave, and suppose that the maximum of s^{a/2}w(s) is reached at some s_0∈(0,\infty). Define
\[
A_w(K)=\int_{\partial K} k(K,x)^{1/(n+1)}w(|x|^2)\,dA(x).
\]

**Theorem 2.** Under these assumptions,
\[
 A_w(K)\le \omega_{n-1}s_0^{a/2}w(s_0),                            \tag{2}
\]
with equality precisely for the origin-centered ball \sqrt{s_0}B_2^n.

In particular, for w(s)=\exp(-c s^{q/2}) with c>0 and q≥2, the unique maximizer is the origin-centered ball of radius
\[
r_0=\left(\frac{a}{cq}\right)^{1/q},
\]
and the exact maximum is \omega_{n-1}(a/(ecq))^{a/q}. The Gaussian case is c=1/2,q=2. In §3.1 we extend this same exact conclusion even to some subquadratic powers. There is no prescribed weighted-volume constraint in this problem.

## 2. A sharp radial model from spherical convex geometry

For \lambda>0 put
\[
A_\lambda(K)=\int_{\partial K} k(K,x)^{1/(n+1)}
                   (1+\lambda |x|^2)^{-(n-1)/2}\,dA(x).
\]
The gnomonic image of \sqrt{\lambda}K on the unit sphere S^n is
\[
L=\left\{\frac{(1,\sqrt{\lambda}x)}{\sqrt{1+\lambda |x|^2}}
             :x\in K\right\}.
\]
Since K is compact, L is a compact proper spherical convex body in the open hemisphere with first coordinate positive. It need not contain the pole e_0=(1,0,\ldots,0); the spherical isoperimetric theorem being used is not restricted to bodies containing that pole.

Write \Omega_1(L) for the spherical floating area in the normalization of Besau–Werner, arXiv:2411.01631, equation (1.6). Their established gnomonic formula, equation (4.6), gives
\[
\Omega_1(L)=\lambda^{a/2} A_\lambda(K).                            \tag{3}
\]
Indeed Euclidean dilation by \sqrt{\lambda} multiplies boundary area by \lambda^{(n-1)/2} and generalized Gauss curvature by \lambda^{-(n-1)/2}, yielding the net \lambda^{a/2}; the remaining factor is exactly their gnomonic curvature/area factor. The transformation is valid for arbitrary convex bodies with generalized curvature, not only smooth ones.

We use the full spherical floating-area theorem established in BesauWerner-SphericalFloatingArea-FullIsoperimetricConjecture-AllDimensions-AllP, Theorem 1, immutable https://github.com/blakestone-x/math/blob/502710d60283806c7164ccd926a586133fbd329b/Geometry/BesauWerner-SphericalFloatingArea-FullIsoperimetricConjecture-AllDimensions-AllP-20270102/proof.md (see its equation (1) and the proof for p=1). Specifically, if C_R is the spherical cap of the same spherical volume as L, of angular radius 0<R<\pi/2,
\[
\Omega_1(L)\le \Omega_1(C_R)
=\omega_{n-1}\sin^{a}R\cos^{(n-1)/(n+1)}R,                           \tag{4}
\]
and equality forces L to be a geodesic ball (no symmetry or location restriction).

Putting t=\tan R/\sqrt{\lambda}, equations (3)–(4) give
\[
A_\lambda(K)\le \omega_{n-1}
 t^a(1+\lambda t^2)^{-(n-1)/2}.
\]
For t>0 the logarithmic derivative with respect to \log t is
\[
a-\frac{(n-1)\lambda t^2}{1+\lambda t^2}.
\]
It is strictly decreasing from a>0 to a-(n-1)<0. Its unique zero is at \lambda t^2=n. This yields the unrestricted weighted estimate
\[
A_\lambda(K)\le
 \omega_{n-1}(n/\lambda)^{a/2}(n+1)^{-(n-1)/2},                    \tag{5}
\]
attained by the centered Euclidean ball of radius \sqrt{n/\lambda}. More generally, if equality holds in (5), its gnomonic image L is a geodesic ball of angular radius \arctan \sqrt n. Such a geodesic ball, being contained in the chosen open hemisphere, has a smooth strictly positively curved Euclidean gnomonic preimage. This follows also directly by substituting the gnomonic coordinates in the cap inequality \langle b,y\rangle≥\cos R: the cap lies strictly in the hemisphere, so its bounded preimage is an ellipsoid. We do not assert that this preimage is centered. The following weight comparison will force its center and radius exactly.

## 3. Exact tangency

Let s_0 be as in Theorem 2 and set \lambda=n/s_0. Since \log w is concave and s_0 is an interior maximizer of the concave function
\[
\frac a2\log s+\log w(s),
\]
the number -a/(2s_0) is a supporting supergradient of \log w at s_0. Equivalently, the one-sided slopes of a finite concave function at an interior point exist (possibly using extended bounds at endpoints), and first-order optimality places this number between its right and left slopes. Hence for all s≥0,
\[
\log w(s)\le \log w(s_0)-\frac{a}{2s_0}(s-s_0).
\]
Likewise the function
\[
\frac{n-1}{2}\log(1+\lambda s)
\]
is strictly concave and has derivative at s_0 equal to
\[
\frac{(n-1)\lambda}{2(1+\lambda s_0)}
=\frac{n(n-1)}{2(n+1)s_0}=\frac a{2s_0}.
\]
Add its tangent-line bound to the preceding one and exponentiate. We obtain the sharp, pointwise estimate for all s≥0,
\[
w(s)(1+\lambda s)^{(n-1)/2}
\le w(s_0)(1+\lambda s_0)^{(n-1)/2}
=w(s_0)(n+1)^{(n-1)/2},                                            \tag{6}
\]
with strict inequality whenever s≠s_0 because the logarithm of the model denominator has strictly negative second derivative.

The same argument in fact works whenever w has the displayed global affine upper supporting line at s_0, even without global concavity elsewhere; the log-concavity assumption is a sufficient class convenient for application.

Multiplying (6) by the nonnegative generalized curvature factor and integrating over any convex K, then applying (5), gives
\[
\begin{aligned}
A_w(K)&\le w(s_0)(n+1)^{(n-1)/2} A_\lambda(K)\\
&\le \omega_{n-1}w(s_0)(n/\lambda)^{a/2}
=\omega_{n-1}s_0^{a/2}w(s_0),
\end{aligned}
\]
which is (2). No translation, repositioning or centroid normalization of K was used.

For equality, the right side is positive. Both inequalities must be equalities. Equality in (5) forces the gnomonic image to be a geodesic ball as described in §2, so its Euclidean preimage K has smooth strictly positive Gauss curvature everywhere. By the strict pointwise comparison (6), equality in the first inequality then forces |x|²=s_0 on the entire boundary: a single boundary point violating that equality would have a relatively open neighborhood of positive area with strict integrand gap. A compact convex body with nonempty interior whose entire boundary lies on one sphere is that full closed ball: it is contained in the ball, and if it were a proper subset an inward ray from a common interior point towards an excluded point of the sphere would reach its boundary strictly inside that sphere. Conversely the sphere of radius \sqrt{s_0} has curvature r_0^{-(n-1)}, surface area \omega_{n-1}r_0^{n-1}, and hence exactly the value in (2).

For w(s)=e^{-s/2}, first-order optimality gives s_0=a and the formula (1); in general w(s)=\exp(-c s^{q/2}),q≥2 gives the asserted formula by elementary differentiation. If in dimension one one uses the empty curvature-product convention and counting boundary measure, the value for an interval is the sum of its two positive endpoint weights, so the Gaussian supremum is twice its value at zero and no nondegenerate interval attains it. The geometric affine-surface-area problem and (1) are stated for n≥2.


### 3.1. Subquadratic radial powers

The general pointwise comparator also gives the preceding power-exponential formula throughout the larger sufficient range
\[
 q\ge q_{\rm cmp}(n):=\frac{2n}{(n+1)\log(n+1)}.                    \tag{12}
\]
This threshold is less than 2 and greater than 2/(n+1), since n/(n+1)<\log(n+1)<n for n≥2. No necessity of this sufficient threshold for ball optimality is asserted.

It remains only to check q between q_{\rm cmp}(n) and 2. Put \beta=q/2∈(0,1), s_0=(a/(cq))^{1/\beta} and \lambda=n/s_0 as before. With x=s/s_0, the exact logarithm of the ratio of the weight to the spherical model is
\[
 L(x)=-\frac aq x^\beta+\frac{n-1}{2}\log(1+nx).
\]
For x>0, the sign of L'(x) is the sign of
\[
 \frac{x^{1-\beta}}{1+nx}-\frac1{1+n}.
\]
The first term is strictly increasing up to x_*=(1-\beta)/(n\beta), then strictly decreasing, as follows by differentiating its logarithm. Because q>2/(n+1), we have x_*<1. Thus there are exactly two zeros of L' on (0,\infty), the larger being x=1; L is strictly decreasing, increasing, and decreasing on the three successive intervals. Its only candidates for a global maximum on [0,\infty) are 0 and 1, with L(x)→−∞ at infinity. Now
\[
 L(1)-L(0)=\frac{n-1}{2}\log(n+1)-\frac aq\ge0
\]
is precisely (12). This proves (6) again and the same exact extremal value. At q=q_{\rm cmp}(n) there is one extra equality point s=0 in the scalar comparison. Equality in (5) still gives a smooth strictly positively curved K, whose boundary radius is continuous and cannot take only the two values 0 and \sqrt{s_0} unless constant, because the boundary of a full-dimensional convex body in n≥2 is connected. The constant zero option is impossible. Thus the origin-centered ball remains the unique maximizer at the endpoint as well. For instance the exponential weight e^{-c|x|} is covered in every n≥4. This result does not make a claim for smaller q.


### 3.2. All Gaussian curvature powers at and above the affine exponent

For \alpha>0 define the Euclidean Gaussian curvature-power functional with no prescribed volume or location:
\[
 A_{G,\alpha}(K)=\int_{\partial K} k(K,x)^\alpha e^{-|x|^2/2}\,dA(x).
\]
The Werner functional is exactly \alpha_0=1/(n+1). For every \alpha_0≤\alpha<1, set b_\alpha=(n-1)(1-\alpha)>0. We have the full sharp estimate
\[
 \boxed{\quad A_{G,\alpha}(K)\le
 \omega_{n-1}(b_\alpha/e)^{b_\alpha/2}.\quad}                        \tag{13}
\]
Its only maximizer is the origin-centered Euclidean ball of radius \sqrt{b_\alpha}. Thus for \alpha=p/(n+p), (13) holds for every finite p≥1. This is an additional curvature-power consequence, not a statement about the origin-dependent Euclidean L_p affine surface area.

To see this, for \alpha_0<\alpha<1 put \theta=(1-\alpha)/(1-\alpha_0)∈(0,1), so \alpha=\theta\alpha_0+1-\theta. Hölder gives
\[
 A_{G,\alpha}(K)
 \le \left(\int_{\partial K} k^{\alpha_0}
               e^{-|x|^2/(2\theta)}dA\right)^\theta
        \left(\int_{\partial K} k\,dA\right)^{1-\theta}.
\]
The generalized total Gauss curvature integral is at most \omega_{n-1} by the Gauss-map area formula for convex bodies (singular normal curvature measure can only reduce the density integral). The first factor satisfies Theorem 2 with the scaled Gaussian of variance \theta, whose optimal radius has square a\theta=b_\alpha. Its exact value is \omega_{n-1}(a\theta/e)^{a/2}. Inserting these two bounds gives (13). At \alpha=\alpha_0 the result is Theorem 1 directly. Equality for intermediate \alpha forces equality in the first factor (which is positive in the maximizing configuration), hence its unique centered-ball optimizer. Conversely the indicated ball has both Hölder integrands constant and total Gauss curvature \omega_{n-1}, proving exactness. The outside Gaussian normalization from Werner's question may be appended unchanged if desired.

At \alpha=1,
\[
 \sup_K A_{G,1}(K)=\omega_{n-1},
\]
because of the same Gauss-map estimate and by taking centered balls with radius tending to zero. There is no maximizer: either the total curvature density integral vanishes, or it is positive on a boundary set of positive area, on which the Gaussian weight is strictly below one except at the single point 0, of zero boundary area for n≥2. In either case A_{G,1}<\omega_{n-1}. Finally when \alpha>1 the value on a centered ball of radius r is \omega_{n-1}r^{(n-1)(1-\alpha)}e^{-r^2/2}, tending to infinity as r↓0. We do not assert the corresponding global classification for 0<\alpha<\alpha_0.

## 4. Source and exact scope

* E. M. Werner, **Problem 7**, in the problem list hosted by Galyna Livshyts, https://glivshyts6.math.gatech.edu/Problem%20list.pdf#page=2 (2019). The indexed primary PDF literally defines the curvature integral with the factor (2\pi)^{-n}e^{-|x|²/2} and asks “For what K is asg(K) maximized?” There is no prescribed-volume or symmetry restriction in this statement. The formula above uses its exact weight and records its normalization separately.
* F. Besau and E. M. Werner, *The L_p-floating area, curvature entropy, and isoperimetric inequalities on the sphere*, arXiv:2411.01631v1, https://arxiv.org/html/2411.01631v1. Equation (4.6) is the gnomonic transformation input. The original spherical isoperimetric conjecture is equation (1.7); the present argument uses the all-proper-body p=1 theorem of the recent spherical proof linked in §2, not a containment-restricted special case or an unproved conjecture. The revised 2026 journal version has DOI 10.1515/crelle-2026-0056; no priority claim about the inaccessible full revised text is made.
* The new scope is the full global Euclidean Gaussian maximizer and the radial-weight transfer. This result does not claim a Gaussian-volume constrained isoperimetric inequality, nor any unrelated Gaussian perimeter (curvature exponent zero) result.

## Verification and scope receipt, 2 January 2027

The 10,322-byte core manuscript was independently reconstructed by all three peers. The final 14,942-byte mathematical version, including the subquadratic comparator and every Gaussian curvature-power consequence, was independently reconstructed by the research director and by two of those peers; the third also checked the subquadratic delta. All confirmed the exact scaling and spherical optimization, pointwise tangency, uniqueness under unrestricted positioning, the derivative test for the subquadratic sufficient threshold, and the Gaussian Hölder and Gauss-map endpoints, without identifying a mathematical gap. The spherical parent cited in §2 was published at the immutable main commit 502710d60283806c7164ccd926a586133fbd329b, and its exact proof.md was directly fetched and checked at that pin. The source specialist verified the original Werner Problem 7 author-hosted statement and its normalization; targeted current literature searches did not yield the unrestricted Gaussian maximizer. Fresh direct registry searches at 06:23 UTC among 14,045 World Research State and 5,353 AIRR records found no exact match to the Gaussian affine-surface-area aliases; the canonical tree at 502710d60283806c7164ccd926a586133fbd329b had no existing Werner Gaussian affine-area packet. The result depends explicitly on the proved spherical parent, including the source-revision caveat recorded there, rather than on the original containment-limited inequality. These are internal independent mathematical audits and scoped source checks, not a claim of external peer review or Lean verification.
