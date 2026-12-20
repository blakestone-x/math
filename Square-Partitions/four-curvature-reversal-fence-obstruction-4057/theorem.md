# Four curvature reversals forbid a proper global fixed-length fence successor

**Theorem.** Let a strictly convex planar wall have a C³ arclength parametrization, with nonnegative curvature κ and exactly four maximal strictly monotone curvature arcs (the monotonicity alternates; curvature zeros and stationary inflections are allowed). Then no continuous proper degree-one fixed-length chord successor exists. In particular such a wall with quasianalytic unit-speed parametrization cannot be a Hausdorff-local maximizer of the normalized planar relative isoperimetric profile at any unequal share, provided its class contains the analytic functions and is stable under differentiation, local primitives, composition and finite-dimensional implicit/inverse solution, as in [the quasianalytic successor theorem](../quasianalytic-arclength-successor-zero-curvature-3702/README.md). No unconditional disk comparison is asserted.

## Smoothness and arclength equations

Let X(t) be arclength, θ(t) its outward normal angle lift, n(θ) the normal and T(θ)=dn/dθ the oriented unit tangent. The arclength period is P, and θ(t+P)=θ(t)+2π. Strict convexity gives a strictly increasing θ even where κ=θ′ vanishes, because constancy on an interval would give a boundary segment. A proper global successor means a continuous arclength lift s=f(t) with f(t+P)=f(t)+P, turn u(t)=θ(f(t))−θ(t) in (0,π), and a common L>0 satisfying
  X(s)−X(t)=A(u)[n(θ(s))−n(θ(t))],  A(u)=L cot(u/2)/(π−u).
Set D(u)=−tan(u/2)A_u>0 and C=A−D. (For A=L tan z/(2z), z=(π−u)/2, A_u<0 because z sec²z−tan z has strictly positive derivative on z>0 and tends to zero at zero.)

The chord residual partial in s is (1−Aκ(s))T(θ(s))−A_u κ(s)[n(θ(s))−n(θ(t))]. Its two directions are independent, since the second is parallel to midpoint tangent and u∈(0,π); its coefficients cannot vanish together (if κ(s)=0 the first is 1). The t partial is likewise nonzero. The C³ wall gives a C² residual, so some scalar residual component and the local implicit-function theorem give a C² graph agreeing with the continuous successor. Differentiating the full residual then gives f′ nowhere zero, hence positive by degree one. This repeats the elementary arclength regularity argument in the zero-curvature portion of [the circular-unimodality result](../fence-circular-unimodality-rigidity-3718/README.md).

For n_s−n_t=tan(u/2)(T_s+T_t), the differentiated identity is
  f′ T_s−T_t = A[κ(s)f′T_s−κ(t)T_t]−D[κ(s)f′−κ(t)](T_s+T_t).
The endpoint tangents are independent in the proper range. Comparing coefficients gives
  1=Cκ(t)+Dκ(s)f′=Aκ(t)+D u′(t),
  f′=Dκ(t)+Cκ(s)f′.
In target arclength write v(s)=θ(s)−θ(f⁻¹(s))=u(f⁻¹(s)); divide the second equation by f′ to get 1=A(v)κ(s)−D(v)v′(s).

## Locate every extremal turn

If u is constant, the first equation makes κ constant, contrary to the four reversals. At any local extremum t₀ of u (whether weak or strict), put u₀=u(t₀) and δ=u−u₀. The source equation gives κ(t₀)=1/A(u₀) and
  δ′=c(t)δ+[1−A(u₀)κ(t)]/D(u(t)),
where c(t)=κ(t)[A(u₀)−A(u(t))]/[D(u(t))(u(t)−u₀)] with its continuous extension at δ=0. The integrating-factor solution from δ(t₀)=0 transfers the strict sign of the forcing on the right of t₀ to δ, and reverses it on the left. At a curvature reversal the forcing has the same strict sign on both adjacent sides, so δ crosses zero and t₀ cannot be a turn extremum. On a strictly increasing curvature arc such an extremum is a strict local maximum, and on a decreasing arc it is a strict local minimum. The same argument in the target equation, which reverses the forcing sign, shows that f(t₀) likewise lies strictly inside a curvature-monotonic arc. Both endpoints have curvature 1/A(u₀)>0, without assuming it elsewhere.

Each open curvature arc contains at most one turn extremum: two of the same strict type force an opposite local extremum between them by taking the opposite extreme on the compact interval between their locations. The zero-curvature C³ form of the circular-unimodality [rigidity theorem](../fence-circular-unimodality-rigidity-3718/README.md) gives at least four distinct turn extrema. Indeed if there were fewer, all would still be strict and the nonconstant periodic turn would have only one minimum and one maximum (strict extrema alternate cyclically); it would be monotone on the two complementary intervals (otherwise it has another local extremum there). It would be circularly unimodal in angle as well as arclength because θ is an increasing homeomorphism, contrary to circular-unimodality rigidity. Thus precisely one extremum lies in each open curvature arc.

## Each extremal chord spans three reversals

At an extremal pair (t,s), abbreviate A=A(u₀). Since dn(θ(τ))/dτ=κ(τ)T(θ(τ)), subtract the chord integrals to obtain ∫_t^s g(τ)T(θ(τ))dτ=0, where g=1−Aκ. The two coordinates relative to midpoint normal angle m=(θ(t)+θ(s))/2 give
  ∫ g(τ)cos(θ(τ)−m)dτ=0,
  ∫ g(τ)cos(θ(τ)−m)tan(θ(τ)−m)dτ=0.
Cosine is positive and tangent strictly increasing throughout [t,s] since the turn is <π. The continuous g has g(t)=g(s)=0 and is not identically zero, because κ is never constant on a nontrivial interval. It must take both signs and have two strict sign switches: otherwise the two strict-sign sets are separated in arclength by a threshold τ_* (in either order). Subtracting tan(θ(τ_*)−m) times the first moment from the second gives an integrand of fixed sign, strict on a nonempty interval, contradiction. Take three ordered points with alternating strict signs and two separating zeros between them. Together with endpoint zeros, there are three disjoint successive subintervals containing an interior positive maximum or negative minimum of g, respectively. Since κ strictly alternates its monotonicity between reversals, these give at least three distinct strict curvature reversals inside (t,s).

Let α_i be the successive curvature-reversal arclengths and x_i the extremal source in (α_i,α_{i+1}), with α_{i+4}=α_i+P and x_{i+4}=x_i+P. The three strict interior reversals along the oriented chord force f(x_i)>α_{i+3}>x_{i+2}. Therefore the four turns sum to
  Σ_{i=0}^3 [θ(f(x_i))−θ(x_i)] > Σ_{i=0}^3 [θ(x_{i+2})−θ(x_i)] = 4π.
But each turn is <π. This contradiction completes the proof.

## Application and prior scope

The exact local-maximizer implication is [the quasianalytic arclength theorem, Theorem 1](../quasianalytic-arclength-successor-zero-curvature-3702/README.md), in the quasianalytic arclength class stated above (it allows curvature zeros). It uses compact proper minimizing caps and full exposed-endpoint coverage, uniqueness of each oriented partner, a scalar fixed-area stationarity implicit graph with negative mixed derivative and positive terminal diagonal, and quasianalyticity to extend any accumulating germ. The set of full source germs is nonempty, open and closed, yielding the global proper successor to which this theorem applies. We do not infer a global successor for merely smooth extremizers.

Primary context: [Wang and Wang](https://arxiv.org/abs/2104.04954) prove global disk comparison for four-vertex walls symmetric about both axes, not all four-reversal walls. That comparison is stronger in their class than our absence of local maximizers. The [earlier radius-reversal bound](../fence-successor-curvature-reversal-bound-3993/theorem.md) gives at most one proper successor for positive-radius four-reversal walls and none under central symmetry; here no symmetry is assumed and curvature zeros are allowed. The [fixed-length chord identities](../finitely-many-global-fence-successors-3986/theorem.md) are part of the earlier framework; no historical priority claim. No geometry of walls with six or more reversals, all merely smooth exceptional walls, or unrestricted disk optimality is claimed.

**Independent audit.** A cold reconstruction checked the nonzero scalar residual differential even at curvature zero, the ODE signs at both chord endpoints, alternating extremum types and the weighted sign changes, the strict winding contradiction, and the exact applicability of the quasianalytic theorem. Internal audit is not external peer review.
