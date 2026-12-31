# Counterexamples to the weighted Brock inequality with a fixed radial center

## Abstract

We give connected bounded Lipschitz domains with an interior radial center and smooth nonincreasing concave radial potentials for which the first positive weighted Steklov eigenvalue stays bounded below, but that of the centered ball of equal weighted volume converges to zero. Consequently the reciprocal-sum inequality posed as Question A by Mao–Zhang fails in every Euclidean dimension at least two, as does the previously asserted (n−1)-term version for the fixed-center formulation. The mechanism is an anti-Gaussian product density on a box: a one-dimensional weighted Hardy estimate yields a uniform trace gap despite the rapidly growing density.

## 1. Source and precise statement

J. Mao and S. Zhang, *Brock-type isoperimetric inequality for Steklov eigenvalues of the Witten-Laplacian*, arXiv:2404.07412v1, https://arxiv.org/pdf/2404.07412, define the weighted Steklov problem by their equation (1.1):

(Δ−∇φ·∇)u=0 in Ω,    ∂_νu=σu on ∂Ω.

The quadratic energy is ∫_Ω |∇u|² e^(−φ) dx and the boundary mass is ∫_∂Ω |u|² e^(−φ) dS. Their Property I (p.4) requires φ to be a function of distance from a point o in the convex hull of Ω, nonincreasing and concave as a function of that distance; in Euclidean and hyperbolic space they further take o to be the origin. Theorem 1.1 (p.4) asserts for bounded Lipschitz Euclidean domains and the ball B_R(o) of equal weighted volume that the sum of the first n−1 positive reciprocal eigenvalues is at least (n−1)/σ_1(B_R(o)). Question A (p.9) asks for the same inequality with n instead of n−1, also in hyperbolic space. Corollary 1.2 asserts the first eigenvalue alone is maximized by the centered ball.
Prior attribution: Zixuan He, *A shifted disk reverses the weighted Brock comparison*, WRS-P002204, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002204/v/1/paper.pdf, Theorem 1, equations (4) and (5), already gives the negative answer to the Euclidean two-dimensional Question A and first-eigenvalue comparison using a disk translated by (1/2,0) and the same potential −a|x|². His bounds σ_1(shifted disk)≥1/(2000√a) and σ_1(centered ball)<8/a also imply unbounded separation for every reciprocal-sum length in dimension two. The new scope here is the elementary product-box proof giving a uniform positive spectral gap, a stronger O(1/a) ratio in every Euclidean dimension, and failure of the asserted (n−1)-term inequality in all dimensions. No first negative answer or first unbounded separation in the plane is claimed.

We disprove all of these statements in the Euclidean setting with a strict and unbounded multiplicative separation. More precisely, for every integer n≥2, for each a≥2 let

I_a=(-1/a,1),   Ω_a=I_a^n,   φ_a(x)=−a|x|².

Let R_a>0 be determined by

∫_{Ω_a} exp(a|x|²) dx = ∫_{B_{R_a}(0)} exp(a|x|²) dx.

Denote the positive eigenvalues by σ_j(Ω_a;φ_a), j≥1, and similarly on the ball. There exist constants c_n,C_n>0 independent of a such that

σ_1(Ω_a;φ_a) ≥ c_n,                                         (1)
σ_1(B_{R_a}(0);φ_a) ≤ C_n/a                                 (2)

for all sufficiently large a (the lower bound (1) holds for every a≥2). Hence, for every fixed integer k≥1,

[Σ_{j=1}^k σ_j(Ω_a;φ_a)^(−1)] / [k σ_1(B_{R_a}(0);φ_a)^(−1)]
≤ C_n/(c_n a) → 0.                                          (3)

The potential is smooth on all of R^n, equals the nonincreasing concave function −a r² of distance from the origin, and the origin lies in the actual interior of Ω_a. The domains are connected bounded Lipschitz convex boxes. In particular the hypotheses of the cited Euclidean statements are fulfilled, even with the stronger interior-center condition.

## 2. A one-dimensional weighted gap

Put w_a(t)=exp(at²) and F_a(t)=∫_{−1/a}^t w_a(s)ds, for t∈[−1/a,1]. We first establish

sup_t F_a(t)/w_a(t) ≤ C/√a                                 (4)

for an absolute constant C, all a≥2.

If t≤0, then the integration interval has length at most 1/a, w_a(s)≤exp(1/a)≤e for its points, and w_a(t)≥1. The ratio is at most e/a. If t≥0, the negative part contributes at most e/a as well. For the nonnegative part, when t>0,

∫_0^t exp[−a(t²−s²)]ds
≤ min(t, ∫_0^t exp[−at(t−s)]ds)
≤ min(t,1/(at))
≤ 1/√a,

where t²−s²≥t(t−s). At t=0 this part is zero. Thus C=e+1 works.

Let v∈H¹(I_a) and let m_a(v)=(∫_{I_a} v w_a)/(∫_{I_a} w_a). For each finite a the weight is bounded above and below on this interval, so all usual traces and integration by parts for H¹ functions are valid. Set g(t)=v(t)−v(1), using the continuous one-dimensional representative. Since g(1)=0 and F_a(−1/a)=0, integration by parts gives

∫ g²w_a = −2∫ gg'F_a
≤ 2C/√a · (∫ g²w_a)^(1/2)(∫ |v'|²w_a)^(1/2).

If the left side is zero the desired estimate is immediate; otherwise divide and square. A mean minimizes the squared deviation from constants, so

∫_{I_a}|v−m_a(v)|² w_a ≤ (4C²/a)∫_{I_a}|v'|² w_a.         (5)

This is a weighted Poincaré inequality with constant uniform after multiplication by a.

Write W_a(x)=exp(a|x|²)=∏_{i=1}^n w_a(x_i). The one-dimensional probability measure proportional to w_a can be tensorized. For clarity the variance decomposition for a product probability measure is

Var_{X,Y} f = E_Y Var_X(f|Y) + Var_Y(E_X f).

Apply (5) to the first term and use Jensen's inequality on derivatives of the conditional mean in the second term, then induct on the number of coordinates. This gives, after multiplying back by the product normalizing factor,

∫_{Ω_a}|u−m_Ω(u)|² W_a ≤ (4C²/a)∫_{Ω_a}|∇u|² W_a,          (6)

where m_Ω(u) is the W_a-weighted volume mean. One can first apply this argument to smooth u on the closed box and pass to H¹ by standard density; for each fixed a the weighted norms are equivalent to the ordinary ones on this bounded box.

## 3. Weighted boundary trace with constants controlled in a

Both endpoints of I_a have adjacent inner intervals of length 1/a. For either endpoint b∈{−1/a,1}, let J_b be that subinterval. On all of I_a,

|d/dt log w_a(t)| = 2a|t| ≤ 2a.

Therefore w_a(b)/w_a(t)≤e² throughout J_b. For v∈H¹(I_a), by the fundamental theorem of calculus, Cauchy–Schwarz and (r+s)²≤2r²+2s², for t∈J_b,

|v(b)|² ≤ 2|v(t)|²+(2/a)∫_{J_b}|v'|² ds.

Average over t∈J_b and multiply by w_a(b); use the weight ratio bound to get

w_a(b)|v(b)|²
≤ 2e²[a∫_{J_b}|v|²w_a + a^(−1)∫_{J_b}|v'|²w_a].          (7)

Apply (7) to u along each coordinate line and integrate the other coordinates with their product weights. Summing the two faces for each coordinate, with intersections of lower dimension irrelevant for surface measure, yields

∫_{∂Ω_a}|u|²W_a dS
≤ 4e²[n a ∫_{Ω_a}|u|² W_a dx
       + a^(−1)∫_{Ω_a}|∇u|²W_a dx].                         (8)

Here we used the safe bound that each endpoint interval lies in I_a, so each coordinate energy occurs at most twice. The inequalities extend from smooth functions to H¹ on the Lipschitz box using the ordinary trace theorem for each fixed finite a; their displayed constants are independent of the norm-equivalence constants.

Apply (8) to u−m_Ω(u) and then (6). Since a≥2,

∫_{∂Ω_a}|u−m_Ω(u)|² W_a dS
≤ 4e²[4n C²+1]∫_{Ω_a}|∇u|²W_a dx.                         (9)

Suppose now u has weighted boundary mean zero, i.e. ∫_{∂Ω_a} u W_a dS=0. For any constant m, expanding the square gives

∫_{∂Ω_a}|u−m|²W_a dS=∫_{∂Ω_a}|u|²W_a dS + |m|²∫_{∂Ω_a}W_a dS.

Thus its boundary norm is no greater than the left side of (9). Taking the infimum of the energy divided by boundary norm over nonzero-boundary-trace functions of boundary mean zero proves (1), for example with c_n=[4e²(4n C²+1)]^(−1).

This variational principle is the ordinary first positive weighted Steklov principle for positive smooth weights on bounded connected Lipschitz domains, obtained by minimizing energy among same-trace extensions (the minimizer is weighted harmonic). Constants constitute the zero eigenspace. Compactness of the trace map yields discrete positive spectrum. It is also the variational formulation used in the source. No uniform ellipticity as a varies is required for this argument; the uniform lower estimate is expressly supplied by (4)–(9).

## 4. The comparison ball has small eigenvalue

The radius R_a exists uniquely since the weighted ball volume is continuous, strictly increasing from zero to infinity. The box lies in B_{√n}(0), so R_a≤√n. On the strip [1−1/a,1], at²≥a−2. Consequently

∫_{Ω_a} W_a dx ≥ a^(−n) exp[n(a−2)].

But if R_a≤√n/2 then

∫_{B_{R_a}} W_a dx
≤ |B_{√n/2}| exp(an/4),

which is strictly smaller than the displayed box lower bound for all sufficiently large a. Therefore √n/2<R_a≤√n eventually.

Let R=R_a. Use the explicit trial function

u(x)=x_1 · min(2/R, 1/|x|),    u(0)=0.

It is Lipschitz on the ball (it equals 2x_1/R for |x|≤R/2 and x_1/|x| for |x|≥R/2, with matching traces). Its weak gradient has norm at most 2/R almost everywhere: in the inner region this is exact, while in the outer region the derivative is the tangential projection of e_1 divided by |x|. On the spherical boundary u(x)=x_1/R and the boundary weight is constant. Consequently the weighted boundary mean vanishes by symmetry and

∫_{∂B_R}u²W_a dS = (1/n)∫_{∂B_R}W_a dS.

By the same Rayleigh principle,

σ_1(B_R;φ_a)≤ (4n/R²) (∫_{B_R} W_a dx)/(∫_{∂B_R} W_a dS).

In polar coordinates, cancel the unit sphere area in the last ratio to obtain

[∫_0^R r^(n−1) exp(ar²)dr]/[R^(n−1)exp(aR²)]
≤ ∫_0^R exp[−aR(R−r)]dr
≤ 1/(aR).

We used r^(n−1)≤R^(n−1) and R²−r²≥R(R−r). Hence

σ_1(B_R;φ_a)≤4n/(aR³)≤32/(a√n)

eventually. This proves (2), and monotone ordering of the positive eigenvalues together with (1) gives (3).

## 5. Interpretation of the fixed-center issue

The filtration of mass at a single endpoint in each product coordinate yields a uniform weighted boundary trace gap. The equal-volume centered ball instead has all angular directions equivalent, very large boundary mass relative to bulk mass, and bounded-energy angular trial functions. This is why the centered ball need not maximize the weighted first eigenvalue.

The actual source's §3 proof begins at p.14 by introducing transplanted radial-angular trial functions and selecting a suitable origin by a Brouwer centering argument. In an unweighted Euclidean or hyperbolic space that geometric recentering is legitimate by isometry invariance. For a specified nonconstant radial potential, it does not in general preserve the radial representation of the *same* weight about the newly selected origin. For our potential −a|x|², the origin is uniquely determined as the radial center. Its translation to any nonzero point changes the weight and thus the eigenvalue problem and weighted volume. The counterexamples prove that one cannot use the unweighted center-selection conclusion in the stated fixed-weight theorem. They do not dispute the classical unweighted Brock inequality, or establish a negative statement for any formulation in which the weight itself is allowed to change with the transplanted center.

The recent unweighted related work of You–Zhang, *Reciprocal sums of Neumann eigenvalues in non-Euclidean space forms*, arXiv:2606.27848v1, addresses a different eigenvalue problem and relies on an available Weinberger center. It is useful context but does not supply a fixed radial-weight center. The present result concerns Euclidean weighted Steklov eigenvalues only; it does not require a hyperbolic counterexample to answer the Euclidean clause of Question A.

## Reference

J. Mao and S. Zhang, *Brock-type isoperimetric inequality for Steklov eigenvalues of the Witten-Laplacian*, arXiv:2404.07412v1 (April 11, 2024), equation (1.1), Property I, Theorem 1.1 and Corollary 1.2 (p.4), Question A (p.9), §3 (p.14). https://arxiv.org/abs/2404.07412.