# Exact critical extinction-time crossover for interacting reversible immigration diffusions

Primary source: Ju Kang and Chengjin Chu, *Rare-species loss as a boundary-class transition in noisy Lotka–Volterra communities*, arXiv:2612.47701v1 (30 December 2026), Eq. (1) full dynamics, Eq. (5) effective stationary density, Eq. (8) below-threshold occupation, SM Eq. (S20)–(S21) numerical absorbing cutoff and Eq. (S22) linear demographic boundary-layer diffusion. Their local Feller criterion is classical and retained here. Stationary below-threshold occupancy and a first-passage extinction event are different quantities. We derive an exact lifetime law including its constant for an interacting, finite-dimensional reversible demographic-noise model, and its uniform crossover across the critical Feller ratio. This is not a theorem for arbitrary nonreciprocal interactions or for the source's saturated-noise simulation above abundance 1.

## 1. Theorem

Fix n≥1 and c_i>0. The parameters a_i=a_i(k)>0 have finite positive limits a_i* as k→∞. Fix a nonempty set J of target coordinates, with a_i*≥1 for i∈J, and thresholds ε_i=ε_i(k)→0 for i∈J. Consider the reversible diffusion on either the box [0,1]^n with reflection at the upper faces, or the orthant [0,∞)^n. Its probability density and generator in the interior are

  π_a(x)=Z_a^(-1) exp(−V(x)) ∏_{i=1}^n x_i^(a_i−1),
  L_a f=π_a^(-1) Σ_i ∂_i(c_i x_i π_a ∂_i f).

For the box V is any fixed C² real potential on the closed box. For the unbounded orthant assume V(x)=½ x^T Qx−h·x, with Q symmetric positive semidefinite and every entry strictly positive, h arbitrary, and all a_i*>1/2. These hypotheses imply a finite Z_a and a conservative reversible realization with the natural no-killing, instantaneously reflecting condition at accessible zero faces. We also give a more general sufficient condition for the orthant below. Write

  κ_i(a)= Z_a^(-1) ∫ exp(−V(0,x_{−i})) ∏_{j≠i} x_j^(a_j−1) dx_{−i},
  I_i=∫_{ε_i}^1 x^(−a_i) dx,
  r_k=Σ_{i∈J} c_i κ_i(a)/I_i.

The integral for κ_i is over the other coordinates of the underlying box or orthant, with the evident convention when n=1. Define τ_k=inf{t≥0: X_i(t)≤ε_i for some i∈J}, with τ_k=0 if already below threshold at time zero. Under the stationary initial law π_a,

  r_k τ_k ⇒ Exp(1),       E[(r_k τ_k)^m]→m! for every integer m≥1.

Equivalently the principal rate of the process killed at these thresholds satisfies λ_k/r_k→1, and the survival curve at time t/r_k tends to exp(−t) for all t≥0. The same result holds for stationary law conditioned to start above every target threshold. The asymptotic remains valid when different ε_i tend to zero at completely unrelated rates.

For a_i≠1, I_i=(ε_i^(1−a_i)−1)/(a_i−1); for a_i=1, I_i=log(1/ε_i). In particular if a_i→1 and w_i=(a_i−1)log(1/ε_i)→w∈R,

  I_i=log(1/ε_i) F(w_i),       F(w)=(e^w−1)/w, F(0)=1.

This displays the exact two-sided critical crossover, including approaches from a_i<1. If a_i* >1 then I_i∼ε_i^(1−a_i)/(a_i−1). In all cases in the theorem I_i→∞. The single-coordinate stationary occupation is instead P(X_i≤ε_i)∼κ_i(a) ε_i^a_i/a_i; its leading power and time-to-first-hit power differ. The prefactor κ_i depends on the interaction potential and cannot be inferred from a_i alone.

## 2. Generator and physical interpretation

In the interior the equation is

  dX_i=c_i[a_i−X_i ∂_iV(X)]dt+√(2c_i X_i)dW_i.

For the orthant quadratic V this is a stochastic generalized Lotka–Volterra system with immigration D_i=c_i a_i, noise variance σ_i²=2c_i, growth rate c_i h_i, and competitive couplings c_i Q_ij. Thus a_i=2D_i/σ_i² in exactly the source's low-population convention. The symmetry is imposed after dividing the coupling by c_i. The box can instead be regarded as a reflected model truncated at abundance 1, so square-root noise is used throughout its accessible range. There is no claim that the source's above-1 saturated noise model has this invariant density.

For rigor, the diffusion can be defined through the closed weighted gradient Dirichlet form

  E_a(f,f)=∫Σ_i c_i x_i |∂_i f|² π_a dx,

the closure of smooth functions on the closed box, or smooth compactly supported functions restricted to the closed orthant. This is the conservative reflecting realization: coefficients are strictly positive in the interior, the weight and energy coefficients locally integrable up to faces for a_i>0, and the weighted gradient form is closable by the usual local integration by parts in the interior (boundaries have zero reference measure). It is regular and strongly local on the closed state space, with associated continuous reversible Hunt diffusion. On the box the constant 1 is in the core. On the orthant, smooth radial cutoffs converging to 1 have vanishing gradient energy by the Gaussian tail bound in x proved below; thus the constant is in the closed form with zero energy and the process is conservative. The standard part-form construction for killing on the complement of an open subset gives the zero-trace domain at target faces x_i=ε_i. These are uniformly nondegenerate in the normal direction on every compact patch away from other zero coordinates. Traces and extensions by zero there are justified by ordinary local Sobolev theory; sets where other coordinates are zero are null for reference and slice integrals. In particular the form estimates below apply to the part form, and the explicit cutoffs belong to it by approximation from functions vanishing on a neighborhood of each killed face. No process after the first extinction event is modeled.

## 3. A uniform spectral gap for the un-killed model

We require a constant G>0 independent of sufficiently large k such that

  E_a(f,f) ≥ G Var_{π_a}(f).

On the box compare π_a to the product of one-dimensional densities a_i x^(a_i−1), with density ratio bounded above and below uniformly because V is bounded. Tensorization and bounded change of density therefore reduce the claim to one coordinate. A direct uniform estimate follows by anchoring at 1: for smooth f,

  |f(x)−f(1)|² ≤ (∫_x^1 t^(−a)dt)(∫_x^1 t^a |f'(t)|²dt).

Since ∫_0^1 a x^(a−1) ∫_x^1 t^(−a)dt dx = 1 by Tonelli, one gets Var(f)≤∫_0^1 t^a |f'|²dt, which is at most (c a)^(-1) times its energy. All a_i have strictly positive limits; tensorization, then comparison using Var(f)=inf_b ∫|f−b|²dπ, proves the assertion. The argument extends by closure.

For the orthant put y_i=2√x_i. The transformed gradient energy has constant coefficients c_i, and the transformed density is proportional to exp(−H_a(y)) where, up to an additive constant,

  H_a(y)=V(y_1²/4,...,y_n²/4)−Σ_i(2a_i−1)log y_i.

For large k all a_i>1/2. Let q=min_{ij} Q_ij>0, and D=diag(y_i/2). The Hessian of the first term is D Q D + ½ diag(Qx−h). Since Q is positive semidefinite, the Hessian is bounded below by (q |y|²/8−max_i h_i/2) times identity. The log term is convex. Thus some R,K>0 independent of k give Hess H_a≥−K I everywhere, and ≥2I outside the ball of radius R. Add one smooth bounded radial function φ with Hess φ≥(K+1)I for |y|≤R, and Hess φ≥−I everywhere. Such a function is obtained by choosing its radial derivative equal to (K+1)r up to R, nonnegative thereafter, extending smoothly and lowering its derivative to zero with slope at least −1 over a sufficiently long finite interval. It is then constant outside that interval. (One can take the initial linear range slightly past R to smooth the junction.) Hess(H_a+φ)≥I in the orthant. The classical Brascamp–Lieb inequality for uniformly convex densities gives a unit Poincaré gap; apply it first on convex boxes [δ,B]^n with Neumann boundaries and then let δ↓0, B↑∞. Bounded change of density by exp(φ) and the factor min c_i give the claimed uniform G. The passage to the full gradient form follows by applying to core functions and closure. Brascamp–Lieb and bounded perturbation are classical ingredients, not new here.

The positivity of Q entries also gives V(x)≥(q/2)(Σ_i x_i)^2−|h|∞Σ_i x_i. This bounds exp(−V) times all weights uniformly by an integrable function for parameters in compact subsets of (0,∞)^n, both in the full orthant and on any coordinate face, using x_j^(a_j−1)≤x_j^(a_min−1)+x_j^(a_max−1). In particular Z_a, κ_i(a) converge to strictly positive finite limits. The same dominated convergence conclusion is immediate on the box.

## 4. Upper bound: product of one-dimensional boundary layers

Write U_k={x_i>ε_i for every i∈J}, relative to the state space (non-target faces remain reflecting). For fixed 0<δ<1/3 and sufficiently large k, define g_i=0 on x_i≤ε_i, g_i=1 on x_i≥δ, and

  g_i(x)= (∫_{ε_i}^x t^(−a_i)dt)/(∫_{ε_i}^δ t^(−a_i)dt)

on ε_i<x<δ. Put f=∏_{i∈J} g_i(x_i). Set I_i(δ)=∫_{ε_i}^δ t^(−a_i)dt. First I_i→∞: if a_i*≥1, for every fixed η>0 the integral over [η,1] tends to the corresponding limiting integral, whose value diverges as η↓0. Thus I_i(δ)/I_i→1, and g_i(x)→1 for every fixed x>0. Dominated convergence with the parameter-dependent densities gives ||f||²_{π_a}→1.

The i-th energy term is bounded by

  c_i I_i(δ)^(-2) ∫_{ε_i}^δ x_i^(−a_i) [∫ Z_a^(-1)e^(−V(x)) ∏_{j≠i}x_j^(a_j−1)dx_{−i}] dx_i.

The bracket is the marginal coefficient F_i(a,x_i), continuous at x_i=0 uniformly for a near its limit. Indeed on the box this is uniform continuity of V and dominated convergence; on the orthant the explicit tail bound in section 3 dominates uniformly for x_i∈[0,1] and the other coordinates. Its value at zero is κ_i(a). Consequently the i-energy is ≤ c_i(κ_i(a)+ω_i(δ))/I_i(δ), with ω_i(δ)→0, uniformly for large k. Summing and using positive limiting κ_i, the Rayleigh quotient yields limsup λ_k/r_k≤1 after δ↓0.

## 5. Lower bound: simultaneous slice estimates

Consider the nonnegative self-adjoint operator associated to the part form on U_k, viewing all functions as zero extensions to the whole state space. Write λ_k for its spectral bottom. The uniform Poincaré estimate implies its Rayleigh quotient is ≥G on the codimension-one subspace ∫f dπ_a=0. Hence its spectral projection on [0,G) has dimension at most one (any two-dimensional subspace there contains a zero-mean vector with Rayleigh quotient <G). The upper bound gives λ_k<G for large k, so this projection is nonzero and one-dimensional, with normalized eigenfunction u_k. By choosing its sign with positive mean and using the un-killed gap,

  Var_{π_a}(u_k)≤λ_k/G→0,    ∫u_k dπ_a→1,    ||u_k−1||_{π_a}→0.

Fix δ∈(0,1/3). In the box retain all other coordinates in [0,1]^{n−1}; in the orthant retain x_{−i}∈[0,R]^{n−1} with R fixed. Denote this range B_R, taking R=1 for the box. Define the face measure on this range by

  ν_{i,a}(dx_{−i})=Z_a^(-1)e^(−V(0,x_{−i}))∏_{j≠i}x_j^(a_j−1)dx_{−i}.

By continuity on the compact retained range, for x_i∈[0,2δ] the ratio of e^(−V(x)) to e^(−V(0,x_{−i})) lies between exp(−ω_R(δ)) and exp(ω_R(δ)), with ω_R(δ)→0. Therefore, for almost every x_{−i}∈B_R and t∈[δ,2δ], the zero trace at ε_i and Cauchy–Schwarz imply

  ∫_{ε_i}^{2δ} x_i^a_i |∂_i u_k|² dx_i
      ≥ |u_k(t,x_{−i})|² / I_i(2δ).

Here, when another targeted coordinate is below threshold, u_k and the relevant energy are zero, so the inequality still holds. The weighted inequality applies by local slicing and density to any function of the part form, since for each fixed k the interval stays away from zero in the i-coordinate. Multiplying by c_i exp(−ω_R(δ)) and integrating over B_R, then averaging t uniformly over [δ,2δ], gives a lower bound on the i-energy.

For fixed δ,R, the measure δ^(-1)dt ν_{i,a} on this slice has bounded density ratio with respect to π_a dx, uniformly for large k: the missing factor t^(a_i−1) and the ratio of exponentials are bounded above and below on the fixed slab. Thus the L² convergence of u_k to 1 implies that the integral of |u_k|² against this slice measure tends to its total mass ν_{i,a}(B_R), in the sense that their difference goes to zero. We conclude

  i-energy ≥ c_i exp(−ω_R(δ)) (ν_{i,a}(B_R)−o(1))/I_i(2δ).

Each coordinate estimate bounds its own summand, so they can all be added without double counting even where layers overlap. Since J is finite and κ_i(a) have positive limits, divide by r_k and use I_i(2δ)/I_i→1. First take k→∞, then δ↓0 at fixed R, then R→∞ for the orthant, using ν_{i,a*}(B_R)↑κ_i(a*). The result is liminf λ_k/r_k≥1. This proves the claimed exact rate, without assuming that the coordinate processes are independent.

## 6. Lifetime law and all moments

The killed process's survival probability from the full stationary law is

  P_{π_a}(τ_k>t)=〈1_{U_k}, exp(−t A_k)1_{U_k}〉_{π_a},   t>0,

where A_k is the nonnegative killed operator. This is the part-semigroup identity; for t=0 the initial survival probability is π_a(U_k). The eigenfunction u_k has squared overlap m_k=|〈1_{U_k},u_k〉|²→1. All remaining spectral support is contained in [G,∞). Thus the survival probability equals m_k exp(−λ_k t)+R_k(t), where 0≤R_k(t)≤(π_a(U_k)−m_k)exp(−Gt). This gives the exponential survival limit at t/r_k, and by r_k/λ_k→1 the uniform bound P(r_k τ_k>t)≤exp(−t/2) for large k. Integration of survival via m∫_0^∞ t^(m−1)P(r_kτ_k>t)dt and dominated convergence gives m!. Also π_a(U_k)→1, so conditioning initially above thresholds has no effect on the conclusions. In particular the first-passage time is finite almost surely for each sufficiently large k, even when every actual zero face is inaccessible.

Finally the occupation law follows directly from uniform marginal coefficient continuity: ∫_0^{ε_i} x_i^(a_i−1) F_i(a,x_i) dx_i∼κ_i(a) ε_i^a_i/a_i.

## 7. Consequences and limits

For a single coordinate in a reflected box with constant V, κ=a, giving λ∼c a / I. For the linear demographic diffusion dX=c(a−bX)dt+√(2cX)dW, b>0, the gamma stationary coefficient is κ=b^a/Γ(a). This one-dimensional orthant potential is not quadratic as assumed in the sufficiency theorem, but its spectral gap is c b by the classical Laguerre polynomial spectral decomposition (or gamma Poincaré inequality); its tails and face-continuity meet the same proof conditions. Therefore it obeys the same crossover λ∼c b^a/[Γ(a) I], including the exact boundary-layer model SM (S22) c=1/2, b=2, a→1 where λ∼1/I. At a=1 and small detection threshold, typical first-passage lifetime grows only logarithmically even though the stationary fraction is of order ε. At a>1 fixed it grows as ε^(1−a), not ε^(−a). Approaching a=1 with w fixed gives the interpolation factor F(w), whereas an expansion in a−1 at a fixed threshold does not supply a uniform critical law.

The box theorem applies to genuinely coupled V; for instance V=κ x_1 x_2 with κ>0 yields κ_1=∫_0^1 x_2^(a_2−1)dx_2/Z_a=1/(a_2 Z_a), rather than the independent value a_1. Strict competition reduces Z_a relative to the product normalization and increases the lifetime rate prefactor. This is an explicit illustration that the Feller ratio determines the local singularity but not the exact threshold lifetime. The unbounded theorem similarly covers all fixed symmetric rescaled positive competition matrices described above, not arbitrary interactions.

More generally the same proof applies on the orthant to any fixed smooth V for which the uniform un-killed gradient-form Poincaré inequality, dominated full and face normalizations, and uniform marginal coefficient continuity at each target face hold. These are sufficient assumptions, not claimed necessary.

No assertion is made for target coordinates whose limiting a_i*<1, nonsymmetric/nonreversible community dynamics, joint limits n→∞, dynamic changes after one species disappears, or an exact universal survival curve at a fixed positive threshold. The source's asymptotic boundary exponent and its numerical threshold collapse are antecedents; the contribution here is the explicit simultaneous two-sided critical first-passage scaling and additive interaction-dependent rates in the reversible finite-community setting. Classical scale/speed and capacity, Poincaré and rare-hitting spectral mechanisms are credited; no claim that these general methods are new.
