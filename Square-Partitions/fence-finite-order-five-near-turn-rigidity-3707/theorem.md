# Finite-order five fence successors: near-turn rigidity in both windings

**Theorem.** Let a strictly convex C¹,¹ plane wall admit an increasing bi-Lipschitz arclength circle map f with the fixed-length chord relation of 3686, forward normal turns strictly between 0 and π, and some fixed length L>0. Assume its arclength lift satisfies f⁵(s)=s+pP identically, where P is wall perimeter and p=1 or 2. There is an absolute ε_p>0 such that if one orbit's five normal half-turns all lie within ε_p of pπ/5, the wall is a circle. The result does not assert f⁵ is a translation for every map of rotation number p/5, or any disk statement for arbitrary five-cycles far from equal turns. A global family of proper curved equal-area minimizing caps has the requisite arclength monotonicity and local bi-Lipschitz property by the fixed-area Hessian of 3694, but global existence is an assumption here.

## Two identities valid even at curvature zeros

Use the notation of the arclength successor proof: t_i is half the normal turn from s_i=f^i(s) to s_(i+1), X_i the wall point, n_i the outward normal, and
  X_(i+1)−X_i=A(t_i)(n_(i+1)−n_i),
  A(t)=L/[(π−2t)tan t], D(t)=−tan(t) A′(t)/2, C(t)=A(t)−D(t).
The functions C,D are positive and strictly decreasing by the cotangent/cosecant expansions from 3686. At differentiability points of the finitely many iterates and corresponding normal lifts, put b_i=derivative of the normal angle at s_i with respect to s. Differentiating the chord relation and using n_(i+1)−n_i=tan t_i (T_(i+1)+T_i) gives the two component identities
  s_i′=C_i b_i+D_i b_(i+1),   s_(i+1)′=D_i b_i+C_i b_(i+1).
This does not divide by a curvature or a normal-coordinate derivative. By bi-Lipschitzness, s_i′ positive a.e.; b_i cannot all be zero. Since f⁵(s)=s+pP exactly, b_(i+5)=b_i. In particular the real matrix M(t) whose entries are
  M_(i,i+1)=D_i,  M_(i,i−1)=−D_(i−1),  M_(i,i)=C_i−C_(i−1)
(indices modulo 5; other entries zero) has nonzero null vector b for a.e. s. The determinant condition then holds for every orbit by continuity.

Subtracting the two component identities for one edge yields
  (s_(i+1)−s_i)′=2(C(t_i)−D(t_i))t_i′.
All functions of s are Lipschitz, and t ranges in a compact subinterval of (0,π/2). Thus s_(i+1)−s_i=G(t_i)+c for one common constant c (first integrate for i=0, then evaluate at f^i(s)), where G′=2(C−D). Put z₀=π/2−t. The identity cot(2z₀)+csc(2z₀)=cot z₀, together with the formulas in 3686, gives
  G′(t)=L(1−z₀ cot z₀)/z₀².
Its Taylor series as a function of z₀ has positive constant and positive higher even coefficients (Euler sine product), so G as a function of t is strictly concave on (0,π/2), extending continuously and strictly concavely to the closed interval. By telescoping around the finite-order orbit,
  Σ_i t_i=pπ,   Σ_i G(t_i)=pP−5c
on every orbit. Consequently if one orbit is sufficiently near the equal vector (t*,…,t*), t*=pπ/5, all orbits are in any prescribed neighborhood of that vector: the nonnegative and fixed Jensen deficit 5G(t*)−ΣG vanishes only at equality, so outside any neighborhood it has a positive minimum on the compact sum simplex. The factors L in G do not affect this dimensionless argument.

## Closed chord orbit manifold and its symmetry

We may set L=1, since all entries of M scale by L and the closed chord equation scales uniformly. Write t_i=t*+x_i, Σ x_i=0, ω=e^(2πi/5), and choose ℓ=2 if p=1 and ℓ=1 if p=2. The complex expression for chord closure and its conjugate are
  Φ_σ(x)=Σ_(j=0)^4 A(t*+x_j) exp(2σ i [j t*+Σ_(k<j)x_k]) [exp(2σ i (t*+x_j))−1]=0, σ=±1.
Here i in the exponential is the imaginary unit; the starting normal is rotated to one. These equations hold by summing the five wall chord increments. Their derivative at zero on vector x_i=ω^(mi), m∈{1,2,3,4}, vanishes unless m=−σ p mod 5, in which case the derivative is
  5A′(t*)(ω^(σp)−1)≠0.
Indeed differentiate the summand; for m≠−σp both the exponential-weighted geometric sum and the constant-frequency part vanish. In the exceptional mode use Σ_(j<i)ω^(mj)=(1−ω^(mi))/(1−ω^m); the derivative terms from the prefix exponent and the last exponent cancel because ω^m=ω^(−σp), leaving the A′ term.

Thus the real analytic closed chord manifold near zero is a graph over the free Fourier coordinate z of mode ℓ, with the conjugate free coordinate at mode −ℓ and the two dependent coefficients in the modes p and −p. The real analytic IFT can equivalently be applied in the complexification, treating z and its conjugate as two independent complex coordinates. Cyclic shift x_i↦x_(i+1) acts by z↦ω^ℓ z, and reversing edge indices x_i↦x_(−i) by z↦bar z; both preserve closure. Cyclic shift conjugates M by a permutation. Edge reversal conjugates M to its negative, using the vertex indexing j=1−i (the prior and next edge are interchanged), so changes the sign of its determinant since 5 is odd.

It follows that the real analytic function det M on this manifold has no Taylor monomial z^a bar z^b unless a−b=0 mod 5, and its coefficients for swapped a,b have opposite signs. In particular all degrees below five vanish; degree five is a scalar times Im(z⁵). To prove it is nonzero, it suffices to compute the coefficient of pure z⁵ in the complexification with conjugate coordinate set to zero.

## Certified fifth coefficient

The following exact finite computation defines the needed coefficient, reproduced by the attached check.js (Node, no dependencies) and replayed in V8. For `bar z=0`, by cyclic equivariance
  x_i=z ω^(ℓi) + a₂ z² ω^(2ℓi) + a₃ z³ ω^(3ℓi) + O(z⁶).
The degree-four frequency is the other free mode and its coefficient is zero by the chosen coordinate; degree five is the fixed zero mean; the two dependent modes occur just at degrees two and three below degree six. For k=2,3 choose σ=±1 with kℓ+σp=0 mod 5, compute the coefficient of z^k in Φ_σ when a_k is set to 0 and to 1, and set a_k to minus the former value divided by their difference. The difference is the nonzero linear coefficient just derived. Then substitute these x_i in the five matrix entries and expand its 5×5 determinant through degree five by the ordinary cofactor sum. A(t*+x) is expanded as cos(t*+x)/[(π−2t*−2x)sin(t*+x)], and D uses its ordinary power-series derivative up to degree five (keep A through degree six first). C=A−D. The complex roots and series terms are enclosed with fixed-point rational intervals.

For clarity about certification: each interval endpoint is an integer with denominator 10^65 and exact floor/ceiling enclosures implement addition, multiplication and division; complex reciprocals divide by the interval enclosure of squared modulus. π is enclosed using Machin's formula 16 arctan(1/5)−4 arctan(1/239) with 75 alternating terms (the first omitted term is less than 10^−65 in both). The sine and cosine computations use 110 Taylor terms with enclosure by the first omitted term; all input angles lie in [0,7], and 7^220/220!<10^−65 is checked with integers. The Taylor series in the formal variable z use exact truncation rules, so their coefficient extraction does not require estimates on a nonzero numerical radius. All divides reject intervals containing zero. The imaginary-part brackets for the pure z⁵ coefficient are:
  p=1: (−161/100000, −160/100000);
  p=2: (−57/1000000, −56/1000000).
In particular both are separated from zero. The real part is zero by symmetry as above, independently of interval width. The interval data certify nonvanishing only; they do not assign a numerical value to ε_p.

## Sector contradiction and roundness

By the nonzero degree-five term, near zero the zero set of det M outside the origin is contained in ten disjoint narrow angular sectors around the rays arg z=kπ/5 (the analytic remainder has order at least six; divide the determinant by |z|⁵). Choose these sectors with width less than half the ray spacing; multiplying by ω^ℓ permutes them and fixes no sector. Use the conserved Jensen deficit to ensure that every orbit lies in this neighborhood if one orbit starts sufficiently close to equality. If the deficit is positive, no orbit touches the origin, and z as a continuous function of s must lie in one of the disjoint sectors on the connected arclength circle. Yet the passage s↦f(s) cyclically shifts the orbit and multiplies z by ω^ℓ, placing it in a different sector. This is impossible. Hence the deficit is zero, every t_i is t*, and the normal turn is globally constant. For an edge with constant t, b_i=b_(i+1), so the first arclength derivative identity with respect to its own source arclength gives 1=A(t*)κ a.e. The tangent angle is absolutely continuous and integrates this constant curvature; the wall is a circle.

## Scope and source

This proves a new conditional rigidity regime for finite-order five, including the two possible winding numbers and C¹,¹ arclength walls with possible initial curvature zeros. It does not show global successor existence on a smooth wall, arbitrary rotations of denominator five, large-amplitude finite-order orbits, or the all-share fence conjecture. Prior angular chord identities and lower-period classification: [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md). Local minimizing arclength graphs: [3694](https://github.com/blakestone-x/math/blob/1a4da515e5547dc3f986d6093dc8bbcfb4c8015d/Square-Partitions/fence-endpoint-hessian-rolling-radius-3694/theorem.md). The arclength displacement derivative is also consistent with [3608](https://github.com/blakestone-x/math/blob/98e49b7c736ac422f9ef76d384dc35f623c617cf/Square-Partitions/positive-curved-fence-contact-transport-3608/theorem.md). Primary conjecture [Wang–Wang](https://arxiv.org/abs/2104.04954). No outside review or historical priority claim.
