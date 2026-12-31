# An ancient-solution rigidity proof of the Allez–Dumaz convergence conjecture

## Source and precise scope
Romain Allez and Laure Dumaz, *Random matrices in non-confining potentials*, arXiv:1404.5265v1 (2014), J. Stat. Phys. 160 (2015), DOI 10.1007/s10955-015-1258-1. The actual preprint §4.1 Theorem 4.1 establishes the Stieltjes-transform evolution (4.3) for the large-dimension limit of the cubic-potential Dyson matrix process with reinsertion at explosions. §4.2 p.8 Conjecture 4.2 asks pointwise convergence of this evolution as time tends to infinity. Theorem 5.1 proves uniqueness and identifies the stationary probability Stieltjes transform, explicitly distinguishing a compactly supported phase and a full-support nonzero-current phase; in the latter its existence is obtained conditionally on convergence. The argument below proves convergence, thereby supplying that existence as well. We do not prove the separate quartic §7 problem, the killed-particle §6.2 conjecture, finite-dimensional mixing rates, or microscopic edge statistics. The source's construction, finite-time limit, and stationary identification/phase transition are credited, not claimed as new.

## Theorem (all-time attractor and ancient rigidity)
Fix a∈R, β>0, and the upper half-plane H={z:Im z>0}. Let G(t,z) be, for each t≥0, the Stieltjes transform ∫(x−z)^{-1} μ_t(dx) of a nonnegative Borel measure of mass at most 1 on R. Suppose G is continuous in time locally uniformly in z, and satisfies the integral equation corresponding to

    ∂_t G(t,z)=∂_z [ β G(t,z)^2/4+(z²−a)G(t,z)+z ].               (1)

Then G(t,·) converges locally uniformly on H as t→∞ to the unique stationary probability Stieltjes transform G_a of Allez–Dumaz Theorem 5.1. If μ_t are probabilities (as in source Theorem 4.1), they converge weakly to μ_a, the law identified there. More strongly, any solution of (1) in the same class defined for all t∈R is stationary and equals G_a. No additional support, moment, tail, or uniform tightness assumption is required. The mass-at-most-one class is used specifically because time translates may leak mass in local Stieltjes topology.

The proof consists of a conserved quadratic along backward characteristics, compactness of a characteristic with a nonreal invariant, and strict hyperbolic contraction on that characteristic. It avoids trying to prove uniform tightness of the whole evolving law in advance.

## 1. Basic compactness and the backward flow
Put b=β/2>0 and

    F(t,z)=b G(t,z)^2/2+(z²−a)G(t,z)+z.

For z=x+iy∈H, y>0, write u(t,z)=Im G(t,z)≥0 and note, by Cauchy–Schwarz and mass≤1,

    |G(t,z)|≤1/y,
    |G(t,z)|²≤∫|r−z|^{-2} μ_t(dr)=u(t,z)/y.                    (2)

All z-derivatives of G are bounded uniformly in t on each compact subset of H by the analogous integral bound (or Cauchy estimates). Equation (1) gives a uniform bound on ∂_t G on every compact subset, and its integral formulation makes G continuously differentiable in time since the integrand is continuous locally uniformly. By Arzelà–Ascoli and a diagonal argument, for any t_j→∞ a subsequence of the translates G(t_j+t,z) converges locally uniformly on R×H to a function \bar G(t,z), holomorphic in z. The same holds for z-derivatives on compacts by Cauchy estimates. Passing to the integral equation on each bounded t interval gives (1) for the limit. For each fixed t the vague sequential compactness of the positive unit ball of finite measures on R gives a further subsequence with some limit measure of mass≤1. The resolvent kernel (r−z)^{-1} is continuous and vanishes at infinity in r, so the limit function at that t is exactly its Stieltjes transform. (Uniqueness of the measure is classical, and does not require using the same subsequence for all t.) Hence the limit is an ancient solution in the theorem's class. No continuity in total mass was used.

In what follows assume G is any ancient solution. Fix t_0∈R, z_0∈H. The backward characteristic is the ordinary differential equation for s≥0

    z_s' = v(s,z_s),    v(s,z)=z²−a+b G(t_0−s,z),    z_0 fixed.    (3)

The vector field is continuous in s and holomorphic in z with uniformly locally bounded derivatives; local solutions are unique and depend holomorphically on initial z. In fact all these characteristics exist in H for arbitrarily large finite s. Here is a self-contained completeness argument that also records the contraction needed later.

Use the length metric on H with density |dz|/Im z, so closed balls of finite hyperbolic radius are compact subsets of H. On any time interval where a local holomorphic flow exists, let J_s be its complex derivative with respect to initial z (nonzero since its variational equation is J_s'=v_z(s,z_s)J_s with J_0=1). With y_s=Im z_s and u_s=Im G(t_0−s,z_s),

    d/ds log(|J_s|/y_s)
       = Re v_z(s,z_s) − Im v(s,z_s)/y_s
       = b[Re G_z(t_0−s,z_s) − u_s/y_s]
       = −2b y_s² ∫ |r−z_s|^{-4} μ_{t_0−s}(dr)
       ≤ −2b u_s² ≤ 0.                                          (4)

The equality follows by differentiating the resolvent and observing Re(r−z)^−2−|r−z|^−2 =−2y²|r−z|^−4. The inequality follows by Cauchy–Schwarz and μ mass≤1. The real Möbius polynomial z²−a cancels from the first line's infinitesimal length change exactly. Thus any sufficiently short flow, on a compact hyperbolic geodesic joining two points, does not increase the geodesic's length. This gives nonincrease of the hyperbolic distance between their flow images whenever testing such sufficiently short times.

For completeness, at any finite time s where a trajectory exists, compare its infinitesimal motion and the local trajectory starting at i at time s. Flow the geodesic from z_s to i for a sufficiently short time h>0 (uniform local existence on its compact image). By (4), the distance between the two endpoints after that time is no greater than d_H(z_s,i). The triangle inequality with the fixed i then yields

    limsup_{h↓0} [d_H(z_{s+h},i)−d_H(z_s,i)]/h ≤ |v(s,i)| ≤ 1+|a|+b.

The last inequality uses (2) and the metric density 1 at i. On its interval of existence the distance is locally Lipschitz (distance to a fixed point is 1-Lipschitz for that metric, and the trajectory is C¹ locally), so integrating the almost-everywhere derivative bound gives d_H(z_s,i)≤d_H(z_0,i)+(1+|a|+b)s. A finite maximal time would keep the trajectory in a fixed compact subset of H, where local existence and uniqueness permit continuation: contradiction. This proves global backward existence for each finite s, as well as holomorphic dependence on z_0 throughout each finite flow (local dependence propagated through finitely many compact intervals). No boundary regularity of μ is necessary.

## 2. Autonomous conserved characteristic and avoidance of the boundary
Along the backward characteristic put g_s=G(t_0−s,z_s). By (1), the chain rule and (3),

    z_s'=z_s²−a+b g_s,
    g_s'=−2 z_s g_s−1.                                          (5)

Indeed G_t=(z²−a+bG)G_z+2zG+1. In particular

    h=b g_s²/2+(z_s²−a)g_s+z_s=F(t_0,z_0)                      (6)

is conserved, either by differentiating (5) or by F_t=(z²−a+bG)F_z. These identities make the coupled motion autonomous, notwithstanding the original time-dependent G.

**Claim.** If Im h≠0, then {z_s:s≥0} is contained in a compact subset of H.

First exclude a sequence s_j→∞ with z_{s_j}→x∈R finite. Equation (6), a quadratic of fixed nonzero leading coefficient b/2 in g_s, bounds g_{s_j} when z_{s_j} stays bounded: for instance the quadratic formula or a direct triangular estimate bounds the roots uniformly on any compact z set. Extract a subsequence g_{s_j}→g. Then Im g≥0, and taking imaginary parts of (6) in the limit gives

    Im h=Im g (b Re g+x²−a).

Since Im h≠0, we have Im g>0. The solutions of the autonomous polynomial ODE (5) translated by s_j therefore converge on a small common two-sided interval about 0 to the solution with z(0)=x and g(0)=g, by local existence and continuous dependence. Details: the initial data converge to a finite point of C², so on a compact neighborhood the vector field and its derivative are bounded and a common local time exists in both directions; the actual trajectory is defined for s≥0, and for large j the translated interval is in that domain. The limiting z has Im z(0)=0 and Im z'(0)=b Im g>0. For negative sufficiently small time its imaginary part is strictly negative, contradicting that every z_{s_j+s} belongs to H. Thus no finite real-boundary sequence at infinite times exists.

Next exclude |z_{s_j}|→∞ with s_j→∞. Use the holomorphic coordinate w_s=−1/z_s∈H. This chart is valid for all finite s, as z_s∈H never equals zero. Squaring the first equation of (5) and using (6),

    (z_s')²=(z_s²−a)²+2b(h−z_s).

Multiplying by w_s⁴ gives

    (w_s')²=(1−a w_s²)²+2b w_s³+2b h w_s⁴=:P_h(w_s).            (7)

The polynomial P_h has P_h(0)=1 and no zero in some fixed disk about zero. There it admits an analytic square root Q_h with Q_h(0)=1. Along a segment of the actual path lying in that disk, w_s'=σ Q_h(w_s) with sign σ∈{+1,−1} constant on the segment, since w_s' never vanishes there and the derivative is continuous. If w_{s_j}→0, choose one sign along a subsequence. On a smaller disk, |Q_h| is bounded, so the actual path about each s_j stays in the larger disk for a common small interval of positive and negative times (otherwise the bounded speed cannot traverse the gap between disks). Thus these translated segments solve the same analytic autonomous ODE w'=σ Q_h(w) on that two-sided interval, and converge by local continuous dependence to its solution with w(0)=0.

Taylor expand the square root at zero:

    Q_h(w)=1−a w²+b w³+b h w⁴+O(w⁵).                          (8)

The coefficients through cubic are real, and the imaginary part of the fourth coefficient is b Im h≠0. By the ordinary Taylor recursion for w'=σ Q_h(w), w(0)=0, its solution has w(s)=σ s+O(s³), real Taylor coefficients up through order four, and imaginary part

    Im w(s)= (σ b Im h/5) s⁵+O(s⁶)                            (9)

for real s near zero. To check this recursion explicitly, w'(0)=σ; there is no quadratic term since Q_h has no linear term; the coefficients of s² and s³ in w′ involve only real coefficients of Q_h and w through order three; the coefficient of s⁴ in w′ from b h w⁴ is σ b h (σ⁴)=σ b h, whereas contributions from −a w²+b w³ involve only the preceding real coefficients. Integrating yields (9). Its nonzero odd leading term forces opposite signs of Im w(s) on the two sides of 0. This contradicts that the translated segments all have Im w>0. Therefore no sequence to infinity at infinite times exists.

If the claimed compactness failed, some sequence in s would have |z_s| unbounded or y_s→0 with z_s bounded. Such a sequence must have s→∞ along a subsequence by finite-time continuity/completeness, and one of the two preceding exclusions applies. This proves the claim. Importantly it does not say that arbitrary real-h characteristics remain in a compact set, which need not be true.

## 3. Strict contraction along each nonreal-invariant characteristic
For the characteristic just considered, compactness bounds z_s and bounds y_s below by a positive number. By (2) g_s is bounded and |g_s|²≤u_s/y_s. Suppose ∫_0^∞ u_s² ds<∞. The second equation of (5) bounds g_s' uniformly, so u_s is uniformly Lipschitz. A nonnegative uniformly Lipschitz L² function on a half-line tends to zero: otherwise infinitely many fixed-height values admit disjoint intervals of uniformly positive length and squared integral. It follows that |g_s|²≤u_s/y_s→0. But (5) then gives g_s'→−1 (since z_s is bounded), so Re g_s'≤−1/2 for all sufficiently large s, contradicting bounded g_s. Thus

    ∫_0^∞ u_s² ds=∞.                                            (10)

Integrating (4) yields

    |J_s|/y_s ≤ (1/y_0) exp[−2b ∫_0^s u_r² dr] →0.

Since y_s is bounded above by compactness, J_s→0 as s→∞. This is the needed contraction at a *single* initial point. It avoids any simultaneous compactness assumption on trajectories started in a neighborhood and does not depend on global tightness of μ_t.

For each finite s, conservation (6) holds for all initial z in H and the characteristic is holomorphic in the initial point. Differentiating that identity with respect to initial z at z_0 gives

    F_z(t_0,z_0)=F_z(t_0−s,z_s) J_s.                             (11)

The first factor on the right is uniformly bounded for all s by (2), the resolvent derivative bounds and compactness of this one trajectory; the expression is a fixed polynomial in z,G,G_z. Letting s→∞ in (11) gives F_z(t_0,z_0)=0 whenever Im F(t_0,z_0)≠0.

Fix t_0. If the holomorphic function F(t_0,·) is nonconstant, its image is open, so the set where its imaginary part is nonzero is nonempty and open. On this set its derivative vanishes by the preceding argument, and the identity theorem forces that derivative to vanish everywhere, contradicting nonconstancy. If its image is real, it is constant already by the open mapping theorem. Hence F(t_0,·) is constant for every t_0. By (1), G_t=F_z=0, proving ancient stationarity.

## 4. Recovering full mass and convergence
A stationary solution in our mass-at-most-one class has transform G of some nonnegative finite μ, and satisfies

    b G(z)^2/2+(z²−a)G(z)+z=h

for a fixed complex constant. Let z=iy tend to i∞. By dominated convergence z G(z)→−μ(R), since |iy/(r−iy)|≤1. Dividing the stationary equation by z, using |G(z)|≤1/y, and letting y→∞ gives 0=1−μ(R). Thus the measure is a probability, and its transform agrees with the unique stationary probability transform from Allez–Dumaz Theorem 5.1. In particular our proof also supplies an actual stationary probability transform when the source's existence proof required Conjecture4.2.

Now for any forward solution, every time sequence tending to infinity has a subsequence whose time-translated limit is ancient as in §1. By §§2–4 that ancient solution is identically G_a. This implies locally uniform convergence of G(t,·) to G_a by subsequence contradiction on each compact subset. For probability μ_t, Stieltjes continuity (or vague subsequence compactness and uniqueness with limit mass1) yields weak convergence to the probability μ_a. In fact the weak conclusion also holds for the allowed finite subprobabilities, since all vague subsequential limits have total mass1 and mass≤1 forces asymptotic tightness. This completes the theorem and proves Conjecture 4.2 in the source's exact normalization.

## Prior and verification scope
Primary exact arXiv source read directly §§4–5, Theorem4.1/Eq4.3, Conjecture4.2 and Theorem5.1 (stationary uniqueness). Published DOI and original author pages checked. Own repo exact identifier 1404.5265 zero. Raw WRS 14,045 and AIRR 5,021 title+source-ID checks found no direct match (unrelated stationary quartic Langevin/run-and-tumble articles excluded). Targeted historical/current searches on Allez–Dumaz Conjecture4.2, cubic nonconfining Dyson large-time stationary convergence, recent cited Schrödinger/Riccati model and author pages, Hexagon and IsItSolved no exact later proof surfaced. Classical holomorphic vector-field contraction and method of characteristics are antecedents; source itself uses characteristics for finite-time uniqueness. The distinctive ingredient is compactness of each nonreal-invariant backward characteristic through the two boundary exclusions (including sign-changing fifth-order imaginary term in the inverse chart), then ancient rigidity. Independent cold review requested; no external validation claim.
