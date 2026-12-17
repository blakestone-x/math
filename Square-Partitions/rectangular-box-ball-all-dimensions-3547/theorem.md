# The ball beats every rectangular box in every dimension

**Theorem.** Let P be a full-dimensional parallelotope in Euclidean d-space, B an equal-volume ball, and I_K(c) the least relative perimeter of a subset occupying share c of K. For d≥10, suppose the product of the generating edge lengths of P is at most 3/2 times its volume. Then
\[
I_P(c)< I_B(c)\qquad (0<c<1).
\]
Together with the [strict planar quadrilateral comparison](https://github.com/blakestone-x/math/tree/d62adc873ded44fafedba7fab419504c0b715572/Square-Partitions/quadrilateral-all-share-fence-3537), the [arbitrary-shear theorem in dimensions 3–7](https://github.com/blakestone-x/math/tree/3c340dfbf1847a1e42e6e12e1a62c923f8f7acb4/Square-Partitions/parallelotope-ball-all-share-3-to-7-3541), and its [dimension-eight](https://github.com/blakestone-x/math/tree/f35cccb2777f6ea40fc721f19367c0633d421042/Square-Partitions/parallelotope-ball-all-share-dim8-3544) and [dimension-nine](https://github.com/blakestone-x/math/tree/70f255b03405933251045e6d8820dcf1d9fb97ad/Square-Partitions/parallelotope-ball-all-share-dim9-3546) extensions, this proves the strict every-share comparison for every rectangular box of any aspect ratio in every dimension d≥2. It does not settle dimension one, unrestricted shear in d≥10, arbitrary convex hosts, or the shape of individual minimizing cuts.

## 1. Box upper bounds

Normalize volume to one and use complements to reduce to c≤1/2. Write A=3/2, ω_k for the unit k-ball volume, and C_k=k^kω_k/2^k. The projection and corner bounds of the dimension-nine theorem give
\[
I_P(c)\le 1,\qquad I_P(c)^k\le A C_k c^{k-1}\ (2\le k\le d),\qquad
I_P(c)^d\le C_d c^{d-1}.
\]
Indeed the longest edge is at least one, and a section orthogonal to it has area at most its reciprocal. Deleting the d−k shortest edges yields a projection with fiber volume D bounded by their length product, hence by A^((d−k)/d)≤A using the sorted logarithms of all edge lengths. The projected cones at signed vertices partition directions up to null boundaries, so one has solid angle fraction at most 2^(−k). For small volumes its radial sector fits; the upper bound from that sector extends by concavity of the k-dimensional profile power k/(k−1) from zero. Lifting gives I_P(c)^k≤D C_k c^(k−1), as in the pinned dimension-nine proof, with D=1 when k=d. The profile-power concavity used here and below is in [Ritoré–Vernadakis, Corollary 4.2](https://arxiv.org/abs/1302.4588).

## 2. A Gaussian lower bound in the ball

Let φ(z)=exp(−z²/2)/√(2π) and Q(z)=∫_z^∞φ(t)dt. For the volume-one ball,
\[
I_B(c)\ge g_d\phi(Q^{-1}(c)),\quad g_d=\sqrt d\,\omega_d^{1/d}.
\]
In fact the orthogonal coordinate projection from the unit S^(d+1) to its first d coordinates contracts tangent lengths and pushes normalized sphere measure to normalized uniform measure on the unit d-ball. In coordinates (x,√(1−|x|²)cosθ,√(1−|x|²)sinθ), the determinant of the x metric block I+xx^T/(1−|x|²) is (1−|x|²)^−1, and the θ block is 1−|x|² with zero mixed entries, giving volume element dx dθ. The omitted set |x|=1 is null. The sphere has Ricci curvature d. Pull back smooth [0,1]-valued functions defined on a neighborhood of the closed ball and use [Bakry–Ledoux, Corollary 2.2, (2.10)](https://www.math.univ-toulouse.fr/~ledoux/LevyGromov.pdf). With U(c)=φ(Q^−1(c)), this gives
\[
\sqrt d\left[U\!\left(\int f\,d\mu\right)-\int U(f)\,d\mu\right]\le\int|\nabla f|\,d\mu,
\qquad d\mu=dx/\omega_d .
\]
For a finite-perimeter E in the open unit ball use f(x)=(1_E*η_ε)(r x), with r↑1, ε↓0, ε<1−r, and zero extension for the convolution. Since all convolution balls stay inside the domain, ∫_{B_1}|∇f|≤r^(1−d)Per(E;B_1) from convolution of the interior variation measure. Approximation and L1 continuity under dilation give f→1_E in L1, and U is bounded continuous with U(0)=U(1)=0. Thus the inequality is for relative perimeter, not perimeter including the spherical wall. Rescaling the ball to volume one gives the displayed factor g_d.

## 3. The analytic middle range

Write T=−log c. For 13≤T≤d/2 put k=ceil(2T), so 26≤k≤d and k/(2T)≤27/26. Integration by parts gives Q(z)≤φ(z)/z and Q(z)≥φ(z)z/(1+z²) for z>0. At w=√(8T/5) the latter gives Q(w)>exp(−T), because
\[
\frac{e^{T/5}\sqrt{8T/5}}{\sqrt{2\pi}(1+8T/5)}>1.
\]
At 13 this follows from e^(13/5)>13 and the rational bound for π checked below. Its log derivative is ≥1/5−1/(2T)>0 there and afterward. Hence z=Q^−1(c)>w and φ(z)≥cz.

The two-sided [Stirling bounds for Γ](https://dlmf.nist.gov/5.6) give
\[
C_k^{1/k}\le \frac{\sqrt{2\pi e k}}{2(\pi k)^{1/(2k)}},\qquad
g_d^2\ge 2\pi e(\pi d)^{-1/d}e^{-1/(3d^2)}.
\]
The latter lower bound increases for d≥26: the derivative of −log(π d)/d−1/(3d²) is positive on that range. It is greater than (3.79)^2 for d≥26 and (3.95)^2 for d≥60, certified using e^(−u)≥1−u at the two anchor dimensions. Using e^(T/k)≤√e, the box upper bound in §1, divided by φ(z), is strictly less than
\[
A^{1/26}\sqrt{\frac{5\cdot27\,\pi e^2}{8\cdot26}}\;(\pi k)^{-1/(2k)}
<3.943\,(\pi k)^{-1/(2k)}.
\]
For d≤59 the last power is less than 0.957, because it increases with k≥26 and the bound is certified at k=59. The product 3.943·0.957<3.79. For d≥60 simply use 3.943<3.95. This proves the comparison on this entire range, including c_0=e^(−d/2) for d≥26. At c_0 the chosen k is d, so in particular the native upper envelope C_d c_0^(d−1) itself is strictly below I_B(c_0)^d (the analytic estimate already works with the larger coefficient A).

## 4. Exact central range and splice to zero

The BigInt program [verify-boxes.js](verify-boxes.js) uses the grid z=i/100. For each n=10,…,26 it constructs an endpoint z_max with a strict certified upper bound Q(z_max)<exp(−n/2). On each cell, U is a rational upper bound for Q at its left endpoint, F is a positive rational lower bound for φ at the right endpoint, and G is a rational lower bound for g_n. Thus the ball bound anywhere in the cell is at least GF. Verify either 1<GF or A C_j U^(j−1)<(GF)^j for one 2≤j≤n, taking a rational upper bound for C_j. These cell checks cover c≥e^(−d/2) when d=10,…,25. For all d≥26, reuse n=26, with G=3.79 and only projections of dimension≤26, covering c≥e^(−13) regardless of d. The left-endpoint upper Q and right-endpoint lower φ use alternating finite Taylor sums with signed remainder, through odd exponent 71 in exp(−z²/2) and its integrated polynomial. All divisions in the density lower bound round down; truncating the subtracted nonnegative integral down preserves the upper bound on Q. The e, π and √(2π) brackets are verified by factorial, Machin and squaring guards. Step 3's constant and dimension estimates are rational guards in the same program.

The program separately certifies for d=10,…,25 that the native envelope at c_0=e^(−d/2) is strictly below I_B(c_0)^d. Specifically \(C_d^2 < (GF)^{2d}e^{d(d-1)}\), with F at z_max, is sufficient because φ(Q^−1(c_0))≥F. The checker uses the upper bound on C_d and the lower bound on e. For d≥26 this native comparison at c_0 was established in §3. For every smaller positive c, the upper bound for I_P^(d/(d−1)) is linear from zero, whereas I_B^(d/(d−1)) is above its chord from zero to c_0 by the same profile concavity. A strict inequality at c_0 therefore gives a strict one at every 0<c<c_0. Complements conclude.

**Prior context and scope.** [Bogoşel–Oudet](https://ems.press/content/serial-article-files/36673) study the larger convex-body comparison. [Milman, §4](https://doi.org/10.1002/cpa.70020) concerns the different problem of identifying cube minimizing shapes, with counterexamples to a proposed classification in high dimensions; no such shape claim is made here. We do not claim historical priority.
