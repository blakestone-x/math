# Hyperbolic weighted Steklov counterexamples with an interior radial center

## Abstract

We extend the all-dimensional anti-Gaussian fixed-center Euclidean counterexample to hyperbolic space. For every dimension n≥2, the first positive weighted Steklov eigenvalue of certain geodesically convex bounded Lipschitz domains remains bounded below uniformly, while that of the centered geodesic ball of equal weighted volume is O(1/a). Thus no positive dimension-dependent factor can salvage either the proposed n-term or the asserted (n−1)-term reciprocal-sum comparison in either space form.

## 1. Scope

The source is J. Mao–S. Zhang, *Brock-type isoperimetric inequality for Steklov eigenvalues of the Witten-Laplacian*, https://arxiv.org/abs/2404.07412, Question A (p.9), Property I (p.4), Theorem 1.3 and Corollary 1.4 (p.5). Here we disprove the hyperbolic clause quantitatively. Our companion Euclidean counterexample gives the same estimates by an exact product measure.

Prior attribution: Zixuan He, *A shifted disk reverses the weighted Brock comparison*, WRS-P002204, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002204/v/1/paper.pdf, Theorem 1 already disproves the Euclidean two-dimensional Question A and first-eigenvalue comparison using an offset disk and potential −a|x|², and his estimates also imply unbounded separation in that dimension. The all-dimensional product-box result strengthens that separation to O(1/a); the extension here treats all hyperbolic dimensions. No first negative answer to the Euclidean question is claimed.

Fix n≥2 and let ℍ^n have curvature −1. Choose Klein ball coordinates x∈B_1⊂R^n centered at o=0, where geodesic segments are Euclidean straight chords and d(o,x)=atanh|x|. For example, these are the coordinates x=X_spatial/X_0 on the unit hyperboloid, so the inverse chart is X=(1,x)/√(1−|x|²).

Choose a positive L<1/(4√n), fixed. For a≥max(2,2/L), use the coordinate box Ω_a=(-1/a,L)^n and the global smooth radial potential φ_a(p)=−a d(o,p)². The box lies in the Euclidean coordinate ball of radius 1/4, and hence in a fixed compact subset of the Klein chart. It is geodesically convex, Lipschitz, connected and bounded, with origin interior. The squared distance is smooth globally in hyperbolic space, and φ_a is nonincreasing concave as a function of radial distance. Thus every explicit source hypothesis holds.

We prove, for constants c_n,C_n>0 independent of a and R_a the radius of the centered ball of equal weighted volume,

σ_1(Ω_a;φ_a)≥c_n,    σ_1(B_{R_a}(o);φ_a)≤C_n/a              (1)

eventually. Consequently, for every integer k≥1 the ratio of the first k reciprocal sum to k/σ_1(B_{R_a};φ_a) is ≤C_n/(c_n a), uniformly in k. The same source-specific contradiction and no-multiplicative-salvage result hold in hyperbolic space.

## 2. Coordinate density and uniform one-dimensional estimates

The Klein chart Riemannian metric and volume density are

g_x(v,v)=|v|²/(1−|x|²)+(x·v)²/(1−|x|²)²,
J(x)=(1−|x|²)^(-(n+1)/2).

These formulas follow by differentiating the displayed hyperboloid chart and using the Lorentz metric; the first matrix has eigenvalue (1−r²)^(-2) in the radial direction and (1−r²)^(-1) in the tangential directions, so its determinant gives J. The weighted coordinate volume density is

W_a(x)=exp(a[atanh r]²) J(x),  r=|x|.

On the whole box it is smooth and positive. Differentiation gives

∂_{x_i} log W_a(x)=x_i H_a(r),
H_a(r)=2a atanh(r)/(r(1−r²))+(n+1)/(1−r²),

with the continuous value at r=0. Since 0≤r≤1/4 on the box, there is a constant K_n independent of a such that

2a≤H_a(r)≤K_n a.                                            (2)

In the following, every constant is independent of a and of the other fixed coordinates. Write I=(-1/a,L), and for any fixed coordinate i and other coordinates y, let w(t) be W_a with x_i=t and those other coordinates y. Relation (2) implies:

* For t≥0, ∂_t log w(t)≥2at; for s≤t≤0 the derivative is negative with magnitude at most K_n a|s| along the negative part. In particular w(s)/w(0)≤exp(K_n/(2a)) for −1/a≤s≤0.
* On all of I, |∂_t log w(t)|≤K_n a·max(L,1/a)≤K_n a.

For F(t)=∫_{−1/a}^t w(s)ds, these imply

sup_t F(t)/w(t)≤C_n/√a,    F(L)/w(L)≤C_n/a.                 (3)

Indeed, when t≤0, w(t)≥w(0) and the negative integration part has length at most 1/a and ratio bounded by exp(K_n/(2a)). When t≥0 the negative part contributes at most exp(K_n/(2a))/a (since w(t)≥w(0)); the positive part is bounded by

∫_0^t exp[−a(t²−s²)]ds ≤ min(t,1/(at)) ≤1/√a

for t>0. At t=L the sharper bound min(L,1/(aL)) gives F(L)/w(L)≤C_n/a. All constants can depend on the fixed L.

Let J_*=[L−1/a,L]. On J_* the ratio of any two weights is at most exp(K_n), by the log-derivative bound. In particular

∫_I w ≤ (C_n/a) w(z)  for all z∈J_*.                        (4)

The same weight-ratio bound holds on the left endpoint strip [−1/a,0].

For v∈H¹(I), the integration by parts argument with v−v(L), F'=w and (3) gives

∫_I|v(t)−v(L)|² w(t)dt ≤ (C_n/a)∫_I|v'|²w.                 (5)

This extends to every anchor z∈J_*:

∫_I |v(t)−v(z)|² w(t)dt ≤ (C_n/a)∫_I |v'|² w.               (6)

Indeed, the squared difference is bounded by twice the sum of squared differences from v(L). For the constant difference v(L)−v(z), Cauchy–Schwarz gives |v(L)−v(z)|²≤(1/a)∫_{J_*}|v'|². Multiplying by ∫_I w and using (4) plus the bounded ratio of w(z) to w(s), s∈J_*, bounds this constant-difference term by (C_n/a²)∫_{J_*}|v'|²w. Combining with (5) proves (6). These estimates are uniform for every choice of the other coordinates and for all anchors, even though W_a is not a product density.

## 3. Nonproduct weighted Poincaré inequality

We claim

∫_{Ω_a}|u−m_Ω(u)|² W_a dx ≤ (C_n/a)∫_{Ω_a} |∇_Eucl u|²W_a dx,   (7)

where m_Ω denotes the W_a-weighted volume mean and ∇_Eucl is the coordinate Euclidean gradient.

First take u smooth on the closed box. Let z=(z_1,...,z_n) have independent coordinates uniform on J_*, of density a (its length is 1/a). Replace x coordinates in the order 1,...,n, setting x^(i)=(z_1,...,z_i,x_{i+1},...,x_n). Then

|u(x)−u(z)|² ≤ n∑_{i=1}^n |u(x^(i−1))−u(x^(i))|².

For the i-th term, integrate against W_a(x) dx and average over z. The squared difference depends on x_i,...,x_n and z_1,...,z_i, not the removed x_1,...,x_{i−1} or the unused z_{i+1},...,z_n. Holding the relevant variables fixed, integrate the original x_1,...,x_{i−1} in order and apply (4) successively to their conditional coordinate densities. This gives the bound

∫_{I^{i−1}} W_a(x) dx_1···dx_{i−1}
 ≤ (C_n/a)^(i−1) W_a(z_1,...,z_{i−1},x_i,...,x_n).          (8)

Each application of (4) is valid with the remaining coordinates held fixed, including previously inserted anchors. The independent uniform anchor densities for z_1,...,z_{i−1} multiply this bound by a^(i−1), canceling the powers of a in (8). The averaging over z_{i+1},...,z_n contributes one. Next integrate x_i and apply (6) to v(t)=u(z_1,...,z_{i−1},t,x_{i+1},...,x_n), with anchor z_i∈J_*. The resulting bound is independent of z_i, so its probability average contributes one. We obtain for the i-th term

(C_n')^(i−1)(C_n/a)
∫_{J_*^{i−1}×I^{n−i+1}} |∂_i u(y)|² W_a(y)dy
≤ (C_n''/a)∫_{Ω_a}|∂_i u|²W_a.

Sum over i. Since the volume mean minimizes squared deviation from constants, for each z,

∫_{Ω_a}|u−m_Ω(u)|²W_a≤∫_{Ω_a}|u−u(z)|²W_a.

Averaging and using the preceding bounds proves (7). Smooth density extends this to H¹ for each fixed a since W_a is positive and bounded above and below on the box, with no claim of uniform equivalence in a.

The compact chart metric comparability from §2 implies |∇_Eucl u|²≤C_n |∇_g u|² throughout Ω_a. Thus the right of (7) is also bounded by (C_n/a) times the actual weighted hyperbolic energy.

## 4. Boundary trace and first positive eigenvalue

In any coordinate i the two endpoint strips have length 1/a and uniform weight ratio, as above. The one-dimensional fundamental theorem and Cauchy–Schwarz give

w(b)|v(b)|²≤C_n[a∫_{J_b}|v|²w + (1/a)∫_{J_b}|v'|²w]

for either endpoint b and its adjacent strip J_b, just as in the Euclidean proof. Integrating along all coordinate faces and summing yields

∫_{∂Ω_a}|u|²W_a dS_Eucl
≤ C_n[a∫_{Ω_a}|u|²W_a dx+(1/a)∫_{Ω_a}|∇_Eucl u|²W_a dx].

The actual weighted boundary measure e^(−φ_a)dS_g is bounded above by a constant times W_a dS_Eucl: both J and the metric-induced face area density are bounded above and below on the fixed chart compactum. Similarly the coordinate Euclidean energy is controlled by hyperbolic energy. Thus

∫_{∂Ω_a}|u|²e^(−φ_a)dS_g
≤ C_n[a∫_{Ω_a}|u|²e^(−φ_a)dv_g+
         (1/a)∫_{Ω_a}|∇_g u|² e^(−φ_a)dv_g].                (9)

Apply (9) to u−m_Ω(u), then use (7). If u has actual weighted hyperbolic boundary mean zero, subtracting a constant can only increase its squared weighted boundary norm; the expansion is exactly the same as in the Euclidean case. Hence

∫_{∂Ω_a}|u|² e^(−φ_a)dS_g ≤ C_n∫_{Ω_a}|∇_g u|²e^(−φ_a)dv_g.

The Rayleigh variational characterization in the weighted mean-zero boundary class gives the first assertion of (1). All quantities are the original source geometric measures; the coordinate density estimates serve only to bound them.

## 5. Comparison ball

The box is contained in B_{R_max}(o) with R_max=atanh(√n L), by a≥2/L. Thus the centered equal-weighted-volume ball radius exists uniquely and R_a≤R_max. For any fixed R_0 strictly between zero and atanh(√n L/2), all points of J_*^n have hyperbolic radius at least R_0 for sufficiently large a. Since J(x)≥1,

vol_{φ_a}(Ω_a)≥a^(−n) exp(aR_0²).

On the other hand, if R_a≤R_0/2, the ball weighted volume is at most vol_g(B_{R_0/2})exp(aR_0²/4), eventually smaller. Therefore R_a>R_0/2 for all sufficiently large a.

On a geodesic ball of radius R=R_a use the polar trial function

u(r,θ)=min(2r/R,1)·θ_1.

Here θ∈S^{n−1} is the initial unit tangent direction at o. It extends continuously as zero at the center, and is Lipschitz (near the center it is a linear coordinate in exponential coordinates). For r<R/2 its radial derivative is (2/R) θ_1 and angular term squared is (2r/(R sinh r))²(1−θ_1²), so the gradient norm is at most 2/R since sinh r≥r. For r>R/2 it has radial derivative zero and angular gradient norm at most 1/sinh r≤2/R. Boundary mean zero follows from rotational symmetry, and the boundary squared norm equals 1/n of weighted boundary area. Therefore

σ_1(B_R;φ_a)≤(4n/R²) vol_{φ_a}(B_R)/area_{φ_a}(∂B_R).

In hyperbolic polar coordinates the volume-to-area ratio is

[∫_0^R sinh(r)^(n−1) exp(ar²)dr]/
[sinh(R)^(n−1) exp(aR²)]
≤∫_0^R exp[−aR(R−r)]dr≤1/(aR).

This proves the second assertion in (1), using R_a>R_0/2. Ordering of positive eigenvalues gives the claimed uniform reciprocal-sum ratio for every k. In particular this is a counterexample to the hyperbolic Theorem 1.3, Corollary 1.4 and Question A with the fixed smooth radial weight of Property I.

## References

1. J. Mao, S. Zhang, arXiv:2404.07412v1, April 11, 2024, equation (1.1), Property I, Theorem 1.3, Corollary 1.4 and Question A. https://arxiv.org/abs/2404.07412.
2. Z. He, *A shifted disk reverses the weighted Brock comparison*, WRS-P002204, December 3, 2026. https://worldresearchstate.com/research/papers/WRS-P002204/v/1/paper.pdf. Euclidean plane antecedent.
