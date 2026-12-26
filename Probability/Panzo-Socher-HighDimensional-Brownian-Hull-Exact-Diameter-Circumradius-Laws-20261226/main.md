# High-dimensional Brownian convex hull: sharp diameter/circumradius and inverse means, Gaussian endpoint fluctuation, and exact Gamma excess

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `d0ec0986f15b8fcea6cf325bf72a3b77f5c7768bf7123e873cf4ea7dce07ed5a`. Source strict-exceedance hitting definition; no joint law for all hitting times.


Candidate proof, 26 December 2026. Hugo Panzo and Evan Socher, *Bounds on some geometric functionals of high dimensional Brownian convex hulls and their inverse processes*, Canadian Mathematical Bulletin, DOI 10.4153/S0008439525101112, arXiv:2407.08712. Final journal Theorems 2.5, 2.6, 2.8, 2.9 give diameter, inverse diameter, circumradius and inverse circumradius upper/lower bounds of the same orders but differing constants, and final Remark 2.12 explicitly asks which, if any, are asymptotically sharp (no Monte Carlo data in high dimensions). We settle the four diameter/radius bounds' sharp first-order constants, plus exact second-order diameter and inverse diameter means and a distributional excess law. Volume and surface-area inverse bounds are not addressed. Direct conventional exact author/title/model/diameter endpoint/excess searches gave source and unrelated planar/fixed-dimensional results, with no matching high-dimensional laws located. Live user's repo exact source-ID gate zero before derivation. No exhaustive priority or external acceptance claimed.

## 1. Statements

Let B be standard d-dimensional Brownian motion, independent coordinates. H=conv{B_t:0≤t≤1}, D_d=diam H, R_d=min_{c∈R^d} max_{x∈H}|x−c|. Set Q_d=|B_1|², X_d=D_d²−Q_d≥0, and Z_d=(Q_d−d)/√d. Let Z be centered normal with variance 2, and let G have Gamma(shape 2, scale 2), independent of Z (equivalently a sum of two independent exponential variables of mean 2).

As d→∞,

 (Z_d, X_d, (R_d²−d/4)/√d) ⇒ (Z,G,Z/4),                       (1)

with convergence of every mixed nonnegative integer moment of these quantities (and absolute moments individually). In particular,

 D_d−√d ⇒ Z/2,       R_d−√d/2 ⇒ Z/4                            (2)

jointly, with moments, and

 E D_d² = d+4+o(1),
 E D_d = √d + 7/(4√d) + o(d^−1/2),
 E R_d = √d/2 + o(1).                                         (3)

For the inverse processes Θ^D_1 and Θ^R_1 defined as first times at which the growing Brownian convex hull diameter or circumradius reach 1, the source's scaling identities Θ^D_1 ≡_law D_d^−2, Θ^R_1 ≡_law R_d^−2 imply

 E Θ^D_1 = d^−1 − 2d^−2 + o(d^−2),       E Θ^R_1 = 4d^−1 + o(d^−3/2),
 √d(d Θ^D_1−1) ⇒ −Z,                    √d(d Θ^R_1−4) ⇒ −4Z.    (4)

The latter limits are marginal statements with moments; they do not identify the joint law of the two actual hitting times on one Brownian path. Scaling gives the corresponding formulas for nonunit thresholds. The four first-order constants respectively equal the lower, upper, lower, upper bounds in the final source. These results go beyond exact leading constants: X_d tracks the optimization gain beyond the terminal endpoint alone, whose limit is independent of the dominant Gaussian terminal norm fluctuation.

## 2. A uniform moment/chaining estimate

We give the estimates explicitly to avoid applying a fixed-time Gaussian approximation to a moving random maximizer. Fix a sufficiently large even p>4. For a continuous random function Y on [0,1]^2 with

 ||Y(0,0)||_p≤C,   ||Y(u)−Y(v)||_p≤C|u−v|_1^{1/2},             (5)

one has ||sup_u |Y(u)||_p≤C'_p C. Proof: take successively finer square dyadic grids, assign each point to a nearest parent at preceding scale. At level j there are O(2^{2j}) links of length O(2^-j). The L^p norm of the maximum absolute link increment is bounded by (sum of p-th moments)^1/p≤C_p C 2^{(2/p−1/2)j}. The series is summable since p>4. Every grid point is a telescoping chain from the level-zero finite grid (itself bounded by (5)); continuity extends the resulting sup estimate to the whole square. The same argument yields tightness in C([0,1]^2) for a family obeying (5) uniformly: the fine-link tail starting at level J has L^p norm O(2^{(2/p−1/2)J}), and any two points of distance≤2^-J have level-J representatives that differ by at most a fixed number of grid-neighbor links; their maximum increment obeys the same estimate. This controls the modulus of continuity.

We also use the elementary iid centered-sum bound for even p=2k:

 ||Σ_{i=1}^d V_i||_p ≤ C_p √d max_i ||V_i||_p                 (6)

for independent centered variables. For a self-contained justification, expand the even power, terms with a singleton observation index vanish, so at most k distinct indices can occur; by Hölder each nonzero term is at most the maximum p-th moment in absolute value, with at most C_p d^k terms. Take the p-th root. This avoids any extra moment inequality assumption.

Let ξ be a standard scalar Brownian bridge on [0,1]. Its increment variance ≤|s−t|. For H∈(0,1] put

 Y_H(u,v) = ξ(Hu)−ξ(1−Hv),  (u,v)∈[0,1]^2.

Each of ξ(Hu), ξ(1−Hv) has variance≤H; their difference's variance≤4H. Its increment variance between (u,v),(u',v') is at most 2H (|u−u'|+|v−v'|). Thus centered Gaussian moments imply for all fixed p the L^p bounds of (5) for H^-1/2 Y_H with uniform constants. For its square, the identity A²−B²=(A−B)(A+B) and Hölder with 2p give the same increment form for H^-1 Y_H², and subtracting its expectation changes bounds by at most factor two. With independent copies Y_H^{(i)}, use (6) for each centered square and each increment, followed by dyadic chaining. We obtain

 || sup_{0≤s,b≤H} |ξ_s−ξ_{1−b}| ||_p ≤ C_p √H,
 || sup_{0≤s,b≤H} |Σ_i [(ξ_s^i−ξ_{1−b}^i)²−E(ξ_s^i−ξ_{1−b}^i)²]| ||_p
       ≤ C_p √d H.                                             (7)

These hold on the whole square, including pairs s+b>1, although actual ordered time pairs below always have s+b≤1. All constants independent of d,H.

The same proof on absolute increments B_t^i−B_s^i with H=1 applies to the field

 K_d(s,t)=d^-1/2 (|B_t−B_s|²−d|t−s|).

It is tight in C([0,1]^2) and its sup has bounded p moments for each fixed even p>4. Finite-dimensional classical iid CLT gives K_d⇒K, a continuous centered Gaussian field with covariance twice the square of the covariance of the corresponding scalar Brownian increments. Indeed all finite-dimensional centered squares have moments of every order; for jointly Gaussian X,Y, Cov(X²,Y²)=2 Cov(X,Y)². Tightness just proved ensures a continuous limit. We only need this tightness and the convergence K_d(0,1)⇒Z, which is the standard χ² CLT. Every polynomial moment of these scaled endpoint variables is uniformly bounded by (6).

## 3. Diameter localization at endpoint scale d^-1

A compact set and its convex hull have the same diameter: the norm of a difference of convex combinations is bounded by the corresponding convex average of original pair distances, and original points belong to their hull. Hence D_d²=max_{s≤t}|B_t−B_s|².

Let V=B_1. The vector bridge ξ_t=B_t−tV is independent of V, with independent standard scalar bridge coordinates. Write b=1−t, h=s+b∈[0,1], Y=ξ_s−ξ_{1−b}, so

 B_t−B_s=(1−h)V−Y.

For s,b≥0 with h≤1, E (Y^i)²=h(1−h). Indeed a bridge increment of length 1−h has variance (1−h)−(1−h)². Thus exact squared distance excess over Q_d=|V|² is

 E_d(s,b) = −(2h−h²)Q_d + d h(1−h)
             −2(1−h)V·Y + (|Y|²−d h(1−h)).                    (8)

Take the event A_d={3d/4≤Q_d≤2d}. The χ² Chernoff bound gives P(A_d^c)≤2 exp(−c d) (use mgf (1−2t)^−d/2 with fixed small positive or negative t). On A_d the deterministic conditional mean term M_d(h) in (8) satisfies

 M_d(h)≤−(d h)/2                                               (9)

because [−(2−h)(3/4)+(1−h)]≤−1/2. Also conditional on any V, the law of the bridge after an orthogonal rotation sending V to |V|e_1 is still the standard independent-coordinate bridge law. This follows from Gaussian rotational invariance and independence from V; a measurable choice of rotation may be made by a Householder reflection away from its trivial exceptions, or use only the conditional law. Consequently on A_d, the L^p norm of the supremum of the absolute cross term in (8) on 0≤s,b≤H, h≤1 is at most C_p√(dH) by (7), uniformly in such V. The centered norm term has conditional L^p bound C_p√d H, no dependence on V. Since H≤1, the combined noise N in (8) obeys

 || sup_{s,b≤H,h≤1}|N_d(s,b)| ||_{p|V}≤ C_p √(dH) on A_d.      (10)

For any shell H≤h≤min(2H,1), apply (10) with min(2H,1), and (9), to deduce for u≥0

 P( sup_shell E_d(s,b)>u | V) ≤ C_p (dH)^{p/2}/(u+dH/2)^p     (11)

on A_d. Compactness ensures maxima exist; for h=0 excess exactly zero. Summing (11) over dyadic shells H=M/d, 2M/d, ... up to 1 gives

 P( sup_{h≥M/d} E_d(s,b)>0, A_d) ≤ C_p M^−p/2, M≥1.           (12)

The same bound holds with ≥0 if desired, using Markov on |N|≥dH/2, so with probability tending to one as M→∞, the global maximizer is contained in h<M/d. This proves actual scale localization, not just convergence of maximizing times to endpoints.

For h≤1/d, use (10), (9) and Markov for u≥1 to bound positive excess tail by C_p u^−p. For larger h sum (11) over H=2^j/d: writing a=2^j, split a≤u and a>u, obtaining

 Σ_{j≥0} a^{p/2}/(u+a/2)^p ≤ C_p u^−p/2.

We conclude P(X_d>u,A_d)≤C_p u^−p/2 for u≥1. Since p can be arbitrarily large even, every moment of X_d restricted to A_d is uniformly bounded, with higher moments giving uniform integrability. On A_d^c, X_d≤D_d²≤4 Σ_i sup_{t≤1}|B_t^i|². Scalar Brownian sup has all moments by reflection/Doob bound, so Minkowski gives ||D_d²||_q≤C_q d. Cauchy–Schwarz and the exponential bad-event probability show E[X_d^q 1_{A_d^c}]≤C_q d^q e^−c'd, for every fixed q>0. Thus

 sup_d E[X_d^q]<∞ for every q>0,                               (13)

and the bad event disappears in all polynomial moments. This justifies moment convergence later.

## 4. Endpoint local field and Gamma law

For fixed M and d>2M, set s=a/d,b=c/d with a,c≥0,a+c≤M. (Here c is a time coordinate, not covariance.) After rotation as above, the norm Q_d is independent of the rotated bridge. More formally, conditional on V, the distribution of the rotated bridge is constant, so it is independent of V, in particular of its radius and Z_d. The scalar bridge at the two ends obeys

 (√d ξ_{a/d}^{1}, √d ξ_{1−c/d}^{1}) ⇒ (W_a, W'_c)               (14)

jointly as paths on [0,M], with independent standard one-dimensional Brownian motions W,W'. From the bridge covariance min(s,t)−st, same-end rescaled covariance tends to min(a,a'), and opposite-end rescaled covariance is ac/d→0. This proves Gaussian finite-dimensional convergence; tightness follows by one-dimensional dyadic chaining or Kolmogorov with increment variance≤|a−a'| and arbitrarily high Gaussian moments. Thus the cross term in (8) converges to −2W_a+2W'_c uniformly in distribution on the fixed triangle, since Q_d/d→1.

The centered norm term tends to zero uniformly in L^p, by (7) with H=M/d, giving O_p(M/√d). The conditional mean in (8) tends uniformly in probability to −a−c because Q_d/d→1 and h=(a+c)/d. Combining these with (14), the local excess field converges in distribution on C of the triangle to

 (a,c)↦ (−2W_a−a)+(2W'_c−c).                                  (15)

Jointly, Z_d⇒Z independent of W,W', since rotated bridge independent of Q_d for every d and the residual norm term vanishes (it need not be independent). Maximization over the compact triangle is continuous in sup norm. Localization (12) allows M→∞ after d→∞ and yields

 (Z_d,X_d) ⇒ (Z, sup_{a≥0}(−2W_a−a)+sup_{c≥0}(2W'_c−c)).

For justification of the unbounded maximum passage: the compact triangular sup increases pointwise to the full-quadrant sup, which is finite almost surely because each Brownian motion divided by its time tends to zero. For bounded Lipschitz test functions, the difference between original max and truncated max vanishes outside the event (12) plus A_d^c. Hence the two-step limit gives the displayed convergence.

The maximum over t≥0 of 2W_t−t has exponential tail P(sup≥x)=e^−x/2, x≥0. This follows by optional stopping bounded martingale exp((2W_t−t)/2) at hitting x or −y; let y→∞ and use negative drift, deriving that hitting x probability e^−x/2. More explicitly exponent drift cancels because exp(W_t−t/2) is the exponential Brownian martingale; stopped values are bounded between e^−y/2 and e^x/2. For x>0 reaching the union of these levels is a.s. finite because drift negative; solve 1=e^x/2 p + e^−y/2(1−p). The other independent component has the same law by Brownian reflection. Their sum is G as claimed. All mixed integer moments of Z_d,X_d converge by (13), the endpoint centered χ² moment bounds from (6), and Hölder giving suitable higher moments for every monomial.

## 5. Circumradius as a variance maximization

For any continuous curve x_t in finite-dimensional Euclidean space, its circumball radius R satisfies

 R² = max_{μ∈P([0,1])} (∫|x_t|² dμ(t)−|∫ x_t dμ(t)|²)
    = max_μ 1/2 ∫∫|x_t−x_s|² dμ(t)dμ(s).                     (16)

Proof: for every center c, the variance on the right equals ∫|x_t−c|²dμ−|∫ x_t dμ−c|²≤max_t|x_t−c|². Conversely let c_* be a minimizing center (exists by compactness and coercivity). It lies in the convex hull of contact points x_t at distance R: otherwise strict separation gives a direction v with v·(x_t−c_*) uniformly positive on the compact contact set, and in a neighborhood of it. Move c_* by a small positive multiple of v, strictly decreasing squared distances there; outside that neighborhood the original distances have a uniform gap below R, so they remain smaller for sufficiently small move, contradiction. Carathéodory provides a convex combination of contact points with mean c_*; its discrete probability μ gives variance R². Convex hull has the same circumball as the curve, since a ball is convex.

For our B and field K_d of §2, define J(μ)=½∫∫|t−s|dμ(t)dμ(s), and T_d(μ)=½∫∫K_d(s,t)dμ(t)dμ(s). Then (16) is max[d J(μ)+√d T_d(μ)]. For two iid time variables with law μ, writing F_μ for the cdf,

 J(μ)=∫_0^1 F_μ(u)(1−F_μ(u))du
     =1/4−∫_0^1(F_μ(u)−1/2)²du.                              (17)

To prove the first equality integrate the indicator that the two times straddle u, for which probability is 2F(u)(1−F(u)); atoms at exact u affect a null set of u. Thus the unique maximizer of J is μ0=(δ0+δ1)/2. Equality requires F=1/2 almost everywhere, implying the same at every interior continuity point and hence μ0 by monotonicity/right-continuity. J is weakly continuous because |s−t| is continuous bounded on the square.

The probability measures on [0,1] form a compact metric space in the weak topology. The random maps T_d are uniformly bounded in probability and stochastically equicontinuous on this space: the operator sending continuous k(s,t) to μ↦½∫∫k dμdμ is bounded linear in sup norm into continuous functions of μ (weak continuity of product measures follows by uniform approximation by finite sums of separated continuous functions), and sends compact sets of fields to compact sets of continuous functions, hence equicontinuous by Arzelà–Ascoli. Tightness of K_d in §2 gives the assertion. For every neighborhood U of μ0 the supremum of J outside U is strictly smaller than 1/4. Therefore with probability tending to one all maximizers of d J+√d T_d belong to U, since sup|T_d|=O_P(1). No measurable optimizer needs to be selected: this comparison concerns all maximizers, and the maxima of continuous functions on compact spaces are measurable using a countable dense subset.

Comparing max with the value at μ0 and noting J≤1/4, on that event we get

 0≤R_d²−d/4−√d T_d(μ0) ≤ √d sup_{μ∈U}|T_d(μ)−T_d(μ0)|.

Stochastic equicontinuity and shrinking U imply the right side is o_P(√d). Since K_d(0,0)=K_d(1,1)=0 and K_d(0,1)=K_d(1,0)=Z_d, T_d(μ0)=Z_d/4. Hence

 (R_d²−d/4)/√d = Z_d/4+o_P(1).                                (18)

Moreover |(R_d²−d/4)/√d|≤sup|T_d|≤½sup|K_d|, from comparison with μ0 and the deterministic maximum. Uniform moments of all fixed orders established for K_d therefore give mixed moment convergence jointly with (Z_d,X_d), again by Hölder. This proves (1).

## 6. Means, Gaussian fluctuations, and inverse processes

Equations D_d²=Q_d+X_d and (1) imply (D_d²−d)/√d⇒Z. Together with (18), D_d/√d→1 and R_d/√d→1/2 in probability, rationalizing square roots gives (2) jointly. The denominators D_d/√d+1 and R_d/√d+1/2 are bounded below by 1,1/2; hence all moment convergence follows from (13), (18), and the endpoint bounds. In particular E R_d−√d/2→E Z/4=0. Also E D_d²=d+E X_d=d+4+o(1).

For finer diameter mean, write

 √d (D_d−√Q_d)= X_d / (D_d/√d+√(Q_d/d)).

Since D_d≥√Q_d, the denominator inverse is bounded by (1/2)√(d/Q_d). The negative moments E(d/Q_d)^p are uniformly bounded for all fixed p and sufficiently large d, by gamma integration:
 E Q_d^−p=2^−p Γ(d/2−p)/Γ(d/2), d>2p; Stirling gives the assertion. With (13) this implies uniform integrability of the quotient, whose law tends to G/2; expectation tends to 2. The mean χ radius is √2 Γ((d+1)/2)/Γ(d/2)=√d−1/(4√d)+O(d^−3/2) by the elementary gamma ratio expansion. Thus E D_d=√d+7/(4√d)+o(d^−1/2).

The first passage identities are the source's Proposition 3.1 (final journal) or Proposition 1 preprint; they follow from scaling and path continuity/monotonicity of growing diameter and radius. For inverse diameter,

 D_d^−2=Q_d^−1−X_d/(Q_d D_d²).

The mean first term equals 1/(d−2). Multiplying the second term by d² gives X_d/[(Q_d/d)(D_d²/d)], converging in distribution to G and uniformly integrable by (13), D_d²≥Q_d, and uniform negative χ² moments. Its expectation tends to 4. This establishes E Θ^D_1=1/d−2/d²+o(d^−2).

For the marginal central limits,
 √d(dD_d^−2−1)=−[(D_d²−d)/√d]/(D_d²/d) ⇒−Z,
 √d(dR_d^−2−4)=−4[(4R_d²−d)/√d]/(4R_d²/d) ⇒−4Z.
All polynomial moments converge, because both denominators dominate Q_d/d (D_d≥√Q_d, R_d≥D_d/2), whose inverse moments are uniformly bounded at large d, and the numerators have uniformly bounded moments of every fixed order. Thus E Θ^R_1=4/d+o(d^−3/2). These equalities in law for individual inverse processes do not assert a joint coupling of actual hitting times. For a fixed positive threshold r, multiply the hitting-time distributions by r² by scaling.

## 7. Scope and priority

The final source explicitly reports uncertainty about sharp constants (Remark 2.12). This proves sharpness of the lower bounds for mean diameter and mean circumradius and upper bounds for their inverse means. The second-order diameter gain is a nondegenerate law, not a bound on a fixed coordinate. Circumradius second-order beyond the Gaussian scale and the volume/surface-area bounds are not treated. No processes across times or actual joint inverse time fluctuation claimed.

Primary sources: Panzo–Socher arXiv:2407.08712, https://arxiv.org/abs/2407.08712; final Canadian Mathematical Bulletin article https://doi.org/10.4153/S0008439525101112, directly checked Theorems 2.5–2.9, Remark 2.12 and scaling Proposition 3.1. Standard iid CLT, Brownian bridge, exponential martingale, Carathéodory and chi distribution formulas are credited classical. The proposed new mechanisms are the d^-1 endpoint drifted Brownian excess field and localization with moments, and the variance-maximization envelope for circumradius using the deterministic time kernel. Focused conventional prior searches including author/source and high-dimensional diameter/circumradius/endpoint/Gamma terms gave the source and planar literature; no exact match found. Priority provisional and independent mathematical audit required.
