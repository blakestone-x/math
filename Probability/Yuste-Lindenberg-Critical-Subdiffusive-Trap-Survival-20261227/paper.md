# Critical subdiffusive moving traps: exact one-dimensional survival rate, time-varying confinement, strict crossover

Status: two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); no priority or external acceptance claim. Pure stochastic continuum model.

## 1. Primary source, exact model and novelty scope
S.B. Yuste and K. Lindenberg, *Trapping reactions with subdiffusive traps and particles characterized by different anomalous diffusion exponents*, arXiv:cond-mat/0510561, https://arxiv.org/pdf/cond-mat/0510561 , Sec V item 3 Eq(48) and Sec VI leave the Brownian A / subdiffusive trap B marginal exponent γ=2/3 exponential coefficient unknown. Original PRE72, 061103 (2005) and follow-up J. Phys. Condens. Matter 19, 065120 (2007), author PDF https://hypatia.ucsd.edu/~kl/pubs/279.pdf p3 explicitly repeat the undetermined coefficient and possible stationary target coefficient.

Important later prior S.B. Yuste, G. Oshanin, K. Lindenberg, O. Bénichou, J. Klafter, *Survival probability of a particle in a sea of mobile traps: A tale of tails*, PRE78 021105 (2008), DOI10.1103/PhysRevE.78.021105, direct publisher-version author copy https://landau.unex.es/~sphinx/santos/PUBLICATIONS/a08YusOshLinBenKla.PRE.v78.p021105.pdf . Eq(10) is the conditional Poisson trajectory functional, and their fixed void/target confinement lower bound (15), (17) treats the two strict cases γ<2/(d+2) and γ>2/(d+2). The abstract and Table I (printed page 021105-6; screenshot checked) inaccurately include equality in the static trap regime and also the stationary target regime (for d=1), implying two generally unequal coefficients at γ=2/3. Eq(17) and the final discussion use strict inequalities or leave equality uncomputed. Credit the established strict slow and fast regimes throughout; the new result below is the critical coefficient in the continuous scaling model, not rediscovery of those regimes. It shows neither endpoint coefficient is correct at the critical point when both diffusion amplitudes are positive, and improves the classical fixed interval upper bound on the decay rate strictly.

Precisely: target X starts at zero, is Brownian with generator D_A Δ in R, D_A>0; initial traps form independent homogeneous Poisson points of intensity ρ>0, each follows an independent copy of Y_t=√(2D_B) W_{E_t}, D_B>0, standard Brownian W independent of E_t, the inverse to a standard β-stable subordinator with Laplace exponent q^β, β=2/3. Independent of X. Trap encounters mean exact intersection of continuous trajectories (or fixed finite trapping radius, which only adds a constant to the logarithm in one dimension). Survival probability is annealed. E is continuous nondecreasing with E_0=0 and E_1 finite a.s. This is the canonical inverse-stable Brownian continuum description of the source's subdiffusive CTRW, with E Y_t²=2D_B t^β/Γ(1+β). We do NOT assert a discrete CTRW limit, an arbitrary waiting-law tail universality theorem, higher dimension, soft partially absorbing collision rule, or finite-time experimental result.

Current live GitHub default branch search exact 0510561 returned only unrelated numerical substrings (no matching paper); phrases subdiffusive traps returned unrelated disorder work and 021105 Yuste Oshanin none. Current exact and broad conventional searches for critical subdiffusive trap coefficient / variational principle and indexed specialty certXiv/WRS/AIProofWatch/Hexagon/aiXiv/LeftToSolve found source and known adjacent prior, no matching exact critical variational theorem. Specialist full catalog traversal not certified. No priority assurance.

## 2. Main result
Let C=π²D_A/4 and let Y denote the above trap on [0,1]. Then
\[
 \lim_{t→∞}-t^{-1/3}\log P(t)=I_*,
 \qquad
 I_* = \inf_{l\in C([0,1]),\,l>0}
 \left\{ C\int_0^1 l(s)^{-2}ds
             +2ρ\,\mathbb E\,\sup_{0≤s≤1}(l(s)-Y_s)\right\}.
\]
This is an exact one-dimensional deterministic variational coefficient, not just two unspecified constants bounding the exponent. It admits certified approximations by finite convex optimization: for m uniform blocks, left endpoints s_i=(i−1)/m,
\[
 I_m = \inf_{l_i>0}\left\{\frac{C}{m}\sum_{i=1}^m l_i^{-2}
               +2ρ\,\mathbb E\max_i(l_i-Y_{s_i})\right\},\quad
 |I_m-I_*|≤2ρ\,\mathbb E\omega_Y(1/m)
\]
where ω is the path uniform modulus, with the right side→0. I_m objective strictly convex and coercive on the positive orthant, hence has a unique minimizer for every m. The expectation is over the specified trap law at finitely many times.

Write static-trap coefficient C_stat=3(π²D_Aρ²/4)^{1/3} (classical Donsker–Varadhan/Balagurov–Vaks) and stationary-target coefficient C_tar=2ρ√D_B/Γ(4/3) (source). With both D_A,D_B>0,
\[
 \max(C_{stat},C_{tar})< I_* < C_{stat}+C_{tar}.
\]
The strict upper bound says the classical method using a fixed void around a diffusing target is not sharp at the critical point even in its leading exponential coefficient. Variable halfwidths improve it. Neither of the individual constants can be assigned at equality in the 2008 table for this continuum law.

## 3. Poisson reduction and scaling
Condition on the target path x. Mark each Poisson point b by an independent trap path y. For a fixed continuous pair, the set of initial b for which paths meet by t is precisely the range of x−y, a compact interval since both paths are continuous. The Lebesgue measure is R(x−y)=sup(x−y)−inf(x−y). The Poisson void formula for the marked process thus gives conditional survival exp(−ρ E_Y R(x−Y)), then integrate over x. This is rigorously the perfect contact version of the path functional in source Eq(10). With fixed trapping radius a≥0 add 2a to the interval's length; survival differs by exp(−2ρa), with unchanged rate.

Set T=t^{1/3}. Brownian self-similarity gives X_{ts}/T law Z_T(s)=√(2D_AT)W'_s independent of Y, and stable inverse self-similarity gives Y_{ts}/T law Y_s (the equality β/2=1/3 is exactly the critical scale). Thus
\[
 P(t)=\mathbb E_{Z_T}\exp[-ρT F(Z_T)],
 \qquad F(z)=\mathbb E_Y R(z-Y).
\]
This reduces the problem to a high-speed Brownian subject to a functional depending on the full path. Y has integrable sup norm: Brownian reflection gives conditional E sup_{u≤E1}|W_u|≤c√E1; inverse stable moments E E_t^q=Γ(1+q)t^{βq}/Γ(1+βq), q>0, follow directly by integrating P(E_t>u)=P(S_u≤t), taking the Laplace transform in t, and inverting. In particular E sup finite. Continuity a.s. and domination ω_Y(h)≤2||Y||∞ yield Eω_Y(h)→0.

## 4. Fixed temporal partition: exact upper exponent from block extrema
Use closed blocks J_i=[(i−1)/m,i/m] with overlapping endpoints, and let a_i=inf_{J_i}z, b_i=sup_{J_i}z. For any deterministic continuous z,y, replacing y on each block by its left endpoint changes the global supremum and infimum by at most ω_y(1/m). Therefore
\[
 |F(z)-G_m(a,b)|≤2\mathbb E\omega_Y(1/m)=:e_m,
 \quad G_m(a,b)=\mathbb E[\max_i(b_i-Y_{s_i})-\min_i(a_i-Y_{s_i})].
\]
For any arrays a_i≤b_i, G_m is convex as a sum of maxima of affine functions and invariant under simultaneous reflection (a,b)↦(−b,−a) because Y has symmetric process law. If l_i=(b_i−a_i)/2, averaging the array with its reflection gives G_m(a,b)≥G_m(−l,l)=2E max_i(l_i−Y_{s_i}). This symmetry is the key: even though the trap time law is not stationary, shifting confinement centers cannot improve the deterministic objective compared with centering all blocks at 0. This does not assert conditional path symmetry of surviving trajectories.

We show
\[
 \liminf_{T→∞}-T^{-1}\log P(T^3) ≥ I_m−ρ e_m.
\]
The functional obeys F(z)≥R(z)−E R(Y) by the pathwise triangle inequality for oscillation, and z(0)=0 implies R(z)≥||z||∞. Thus the contribution from ||Z_T||∞>R is bounded by exp[−ρT(R−E R(Y))]. On ||Z_T||∞≤R round every block minimum downward and maximum upward to mesh η>0. If rounded endpoints coincide, expand by η each side (to keep all widths positive); endpoints then lie in a finite grid and differ from true extrema by at most 2η. G_m changes by at most 4η. For a given rounded array, the probability the target remains in the prescribed intervals on all blocks is bounded by the product of single-block sup-start survival probabilities, by the Markov property at block endpoints, with any incompatible interval transition giving zero.

For Brownian generator D_AT on interval length 2l, over duration 1/m, the first Dirichlet eigenvalue is TC/l². For fixed positive l and m the sup-start survival probability is at most K_l,m exp(−TC/(ml²)) for all sufficiently large T, from the interval sine-series for the killed heat semigroup (absolute sum bounded by constant when T/(ml²)≥1), even if an endpoint is included: hitting an endpoint before the end and remaining in the closed interval has probability zero. Since the mesh has finitely many widths at fixed R,η,m, constants can be chosen uniformly over the finite grid. Thus each array's contribution is bounded by a fixed factor times
exp[−T(C/m ∑l_i^{-2}+ρ G_m(a,b)−ρ e_m−4ρη)].
Symmetrization bounds the parenthesized first two terms below by I_m. Sum finitely, include the large range tail, take T→∞, then η↓0 and R→∞. This proves the displayed bound. No approximation or tightness of individual extrema beyond their bounded finite grid is required.

## 5. Matching lower exponent: common centered overlap
For any fixed positive l_i, force Z_T to stay in (−l_i,l_i) on block J_i and at internal block endpoints lie in H=[−h,h], with 0<h<min_i l_i/2. Start is already 0 in H. The killed heat kernel on each block is bounded below uniformly for start,end in H by c_i exp(−TC/(ml_i²)) as T→∞. Indeed the first sine eigenfunction is strictly bounded below on H, normalized first term positive; the absolute sum of remaining terms decays relative to it exponentially because the next eigenvalue is four times as large and all sine functions uniformly bounded. Integrate over H at all block endpoints, including final if desired, by Markov composition. The event thus has logarithmic probability at least −TC/m∑l_i^{-2}+O(1) for fixed array. On this event, every z−Y remains between −l_i−Y and l_i−Y on block i, so F(z)≤G_m(−l,l)+e_m. Plug into exact Poisson reduction, giving
\[
 \limsup_{T→∞}-T^{-1}\log P(T^3)≤I_m+ρe_m
\]
after taking infimum over fixed positive widths. In contrast to variable disjoint intervals, adjacent centered intervals always share H and the construction has no hidden transition cost.

Combine both bounds for every m; e_m→0, so the limsup and liminf agree. Their common value differs from I_m by at most ρe_m. Positivity and finiteness also follow immediately from constant l trial and elementary bounds below. Strict convexity of I_m is from ∑l_i^-2 and convexity of expected max; each coordinate tending to zero forces infinite first term, and largest tending to infinity forces second term to infinity since E Y_{s_i}=0. Thus unique interior minimizer. Finite-dimensional estimates depend only on the law and modulus of Y, not on unknown survival probabilities.

One can even make the modulus quantitative if desired, but not needed for theorem: conditional Brownian modulus given E and known inverse moments provide a computable integral error. The statement claims the explicit mathematical bound by Eω, not a certified numerical value without evaluating it.

## 6. Continuous optimal-width functional
For l positive continuous, approximate by left step values at s_i. The confinement Riemann sum converges; |sup(l−Y)−max(l(s_i)−Y_{s_i})|≤ω_l(1/m)+ω_Y(1/m), giving I_l≥lim I_m. Thus the infimum over continuous l is ≥ the limit. Conversely a fixed positive step array can be approximated by continuous l which equals the array away from tiny junction neighborhoods, and interpolates linearly across them. Its positive min is at least min l_i and max no larger than max l_i. The integral term tends to the step sum by dominated convergence. At a junction its interpolated value is bounded by the larger adjacent l_i; therefore its sup(l−Y) is bounded by the discrete max plus ω_Y(1/m+η) where η is the interpolation halfwidth. One can sharpen by associating each interpolation point to whichever larger block's left endpoint; distance ≤1/m+η. Path continuity and dominated convergence as η↓0 yield bound G_m+2Eω_Y(1/m) (using continuity of modulus as a function of h for continuous paths). Consequently inf over continuous l ≤I_m+ρe_m for every m; let m→∞. This proves the main exact formula with the stated approximation error. No claim of existence of a continuum minimizer is needed.

## 7. Strict lower bound above both classical coefficients
Let l positive continuous, M=max l. Because E Y_s=0, E sup(l−Y)≥M. Also l>0 pointwise and E sup(l−Y)≥E sup(−Y). Therefore the objective is ≥C/M²+2ρM, whose unique minimizer M_0=(C/ρ)^{1/3} gives C_stat=3ρ M_0. It is also ≥C/M²+C_tar with C_tar=2ρ E sup(−Y). The latter equals 2ρ√D_B/Γ(4/3) by conditioning on E_1 (reflection formula E sup_{u≤v} W_u=√(2v/π) and inverse moment above). Since any minimizing sequence has M uniformly bounded by its objective divided by 2ρ, C/M² bounded below by a strictly positive constant, proving I_*>C_tar.

To obtain strictness relative to C_stat suppose a sequence of widths has objective→C_stat. Its M→M_0 by unique scalar minimizer and coercivity. Also ∫ l^-2−M^-2→0, because all three differences (scalar deficit, integral deficit, expected max−M) are nonnegative. Hence for every δ>0 the Lebesgue measure of {l≤M−δ} tends to zero, by bounding the positive integrand there below at uniform bounded M. Choose s∈[0,1/4], t∈[3/4,1] where l(s),l(t)≥M−δ. Then
E sup(l−Y)≥M−δ+E max(−Y_s,−Y_t)=M−δ+(1/2)E|Y_t−Y_s|.
Conditional on E the difference is centered Gaussian with variance 2D_B(E_t−E_s). Its absolute mean is bounded below uniformly over those s,t by (2√D_B/√π) E√(E_{3/4}−E_{1/4})>0. Positivity follows for example from E(E_{3/4}−E_{1/4})>0 via inverse first moments, and monotonicity. Taking δ fixed below a quarter of this positive lower bound contradicts E sup(l−Y)−M→0. Thus I_*>C_stat as well. This argument uses neither a Pascal principle nor an assumed anti-Pascal principle.

## 8. Strict improvement over fixed void coefficient
For the constant function l=M_0, the objective equals C_stat+C_tar. Show a nonconstant positive continuous perturbation reduces it.

The process −Y achieves its global maximum at a unique calendar time τ a.s. Conditional on the whole inverse clock E, Brownian maximum operational time on [0,E1] is a.s. unique with continuous arcsine distribution. Flat pieces of the clock have at most countably many operational levels; their conditional probability of containing this maximum time is zero. The clock is continuous onto the entire operational interval, so uniqueness in calendar time follows. There is no endpoint problem because arcsine has no endpoint atoms.

For δ∈(0,1), conditional on E the probability τ≤δ equals (2/π) arcsin √(E_δ/E_1). By self-similarity E_δ law δ^β E_1. Choose c>0 small and M>0 large so P(E_1≥c)>3/4, P(E_1≤M)>3/4. Union bound gives P(E_δ≥cδ^β and E_1≤M)>1/2. On this event arcsine is at least √(c/M)δ^{β/2}. Thus P(τ≤δ)≥c'δ^{1/3}, showing the law of τ is not uniform on [0,1]. Consequently by separation of finite Borel measures by continuous functions there exists continuous g with ∫g=0 and E g(τ)<0 (choose sign and subtract Lebesgue mean). For each realization with unique max, the derivative at ε=0 of sup_s(M_0+εg(s)−Y_s) is g(τ): compactness forces any maximizing points as ε→0 to converge to τ, and the two-sided difference quotient is trapped by values of g there and at τ. Quotient bounded by ||g||∞, so expectation derivative follows by dominated convergence. For small |ε| width remains positive. The confinement derivative at zero is −2 C M_0^-3 ∫g=0, while the other derivative is 2ρ E g(τ)<0. Therefore any sufficiently small positive ε gives a strictly lower objective than the constant width. This proves I_*<C_stat+C_tar.

## 9. Prior-aware meaning of result
The exact critical variational constant uses a new high-speed Brownian confinement mechanism rather than replacing the traps by immobile ones or replacing the target by immobile. It is strictly intermediate relative to both classical mechanisms, and even the sum upper rate is not attained because a nonuniform calendar maximum law favors time-varying confinement. The strict slow regimes and stationary target formula were established earlier and are credited. The specific inverse-stable continuum law is essential for exact scaling and strict-upper argument; the general partition argument applies to any symmetric continuous trap Y with integrable uniform norm after an exact critical scaling, but no arbitrary discrete domain-of-attraction extension is claimed here. All expressions are logarithmic survival asymptotics, not multiplicative relative-error asymptotics.
