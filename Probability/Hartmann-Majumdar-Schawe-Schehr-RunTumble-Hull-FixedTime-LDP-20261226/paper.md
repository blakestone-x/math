# Planar run-and-tumble convex hull: exact ballistic-scale fixed-time large deviations and conditioned optimal trajectories

Mathematical manuscript, December 26, 2026. Two independent internal cold mathematical and source audits passed. Priority remains provisional. 

## 1. Source question and prior boundary

A. K. Hartmann, S. N. Majumdar, H. Schawe and G. Schehr, *The convex hull of a run-and-tumble particle in a plane*, J. Stat. Mech. (2020), DOI10.1088/1742-5468/ab7c5f, https://arxiv.org/pdf/1912.08778. §3.1 defines fixed-n as exactly n independent completed runs with lengths v times independent Exp(γ) holding times and independent uniform angles; §3.2 fixes calendar duration T, including the final partial run. §4 (arXiv physical p17) numerically examines both right tails on scales n and T, reporting empirical exponent 2 over the sampled right-tail range and suggesting a quadratic limiting rate. §5 identifies analytic higher moments and full perimeter law as open. We give the exact fixed-time ballistic large-deviation rates, not the full distribution at finite T; the rate is quadratic only to leading order at small scaled perimeter. This is a clarification of a numerical extrapolation, not an accepted erratum or a claim the simulations are incorrect.

Important prior:
- A. Akopyan and V. Vysotsky, *Large deviations of convex hulls of planar random walks and Brownian motions*, Annales Henri Lebesgue 4 (2021), 1163–1201, DOI10.5802/ahl.100, https://arxiv.org/pdf/1606.07141. Their §2.5 and §4.4 treat increments with a local Laplace domain, not just globally finite mgf; for zero-mean rotationally invariant iid increments the perimeter and area rate functions are the radial Cramér transform at p/2 and √(2πa) respectively. Fixed-number RTP is exactly that prior iid walk; all fixed-n statements below are explicitly prior-derived evaluation. Their geometric arguments rely on sharp open-curve hull inequalities, in particular Moran's semicircle maximum-area theorem (not merely classical Dido). No new geometric isoperimetric theorem is claimed here.
- I. Santra, U. Basu, S. Sabhapandit, *Run-and-tumble particles in two dimensions: Marginal position distributions*, Phys. Rev. E 101, 062120 (2020), https://arxiv.org/pdf/2004.07562 §V continuous uniform-reorientation model, Eq.(82), Appendix F. The same endpoint rate function γ(1−√(1−z²)) was already derived. We independently recover its positive eigenfunction for uniform start-state control; endpoint formula alone is not new.
- *Phase transitions in persistent and run-and-tumble walks*, Physica A 552 (2020), 121934, DOI10.1016/j.physa.2019.121934 gives prior end-to-end rate results in all dimensions, including high-dimensional transitions. We do not claim first RTP endpoint LDP or address those dimensions here.
- *Mean area of the convex hull of a run and tumble particle in two dimensions*, arXiv2112.08752, computes exact mean area for both ensembles, not the present area LDP.

Current repo exact 1912.08778 search returned no match before research and before freezing. Conventional title/RTP hull rate/semicircle path search and specialist aiXiv/Luminary/Hexagon domain searches located original numerical paper and adjacent endpoint/hull prior but no exact fixed-time hull/path theorem. This is provisional priority screening, not a certification.

## 2. Theorems

Let v>0 be speed, γ>0 tumble rate. Direction U_t∈S¹ starts uniformly and refreshes to an independent uniform direction at Poisson rate γ. Position X_t=v∫_0^t U_s ds. Let H_T=conv{X_t:0≤t≤T}, with perimeter P_T (twice segment length if degenerate) and area A_T. Put f_T(s)=X_(Ts)/T, 0≤s≤1, starting at 0.

**Fixed-time path LDP.** On C([0,1],R²) in uniform norm, f_T satisfies a good LDP at speed T with rate
    J(f)= ∫_0^1 I(|f'(s)|) ds
if f(0)=0 and f is v-Lipschitz, and +∞ otherwise, where
    I(r)=γ(1−√(1−(r/v)^2)),  0≤r≤v,
and +∞ outside this nonnegative interval.

**Fixed-time hull LDP.** P_T/T and A_T/T² individually satisfy good LDPs at speed T with respective rates
    J_P(p)=γ(1−√(1−p²/(4v²))), 0≤p≤2v,
    J_A(a)=γ(1−√(1−2πa/v²)), 0≤a≤v²/(2π),
and +∞ outside the respective intervals. In particular
    lim T^-1 log P(P_T≥pT)=−J_P(p),  0<p≤2v,
    lim T^-1 log P(A_T≥aT²)=−J_A(a),  0<a<v²/(2π).
There is an essential endpoint distinction: P(P_T=2vT)=e^{-γT} exactly, while P(A_T=v² T²/(2π))=0 exactly for T>0. The LDP rate at the latter endpoint is nevertheless γ, referring to arbitrarily small neighborhoods, not the impossible exact event.

**Conditioned shapes.** For fixed 0<p<2v, conditional on P_T≥pT, the scaled paths converge in probability in distance to the family of straight lines f(s)=(p/2)s u, |u|=1. For fixed 0<a<v²/(2π), conditional on A_T≥aT², they converge in probability in distance to the family of semicircles of radius R=√(2a/π), starting at 0 and traversed at constant speed πR=√(2πa), with arbitrary rotation and both orientations. Precisely, for every ε>0 the conditional probability that the uniform distance to the respective compact family is ≥ε decays exponentially in T. Conditional on p=2v event the trajectory is already a straight line of speed v almost surely. No conditional statement is made on the null area-maximizing event.

## 3. Uniform start-state tilted semigroup calculation

Let μ uniform probability on S¹ and L=γ(Π−Id), where Πh=∫h dμ. For any k∈R², the tilted generator on bounded continuous direction tests is
    L_k h(ω)=γ∫h dμ−γh(ω)+v k·ω h(ω).
For Λ_k=√(γ²+v²|k|²)−γ, define
    h_k(ω)=(γ+Λ_k−v k·ω)^{-1}.
This is continuous positive and bounded above and below, since γ+Λ_k>v|k|. By the elementary angular integral
    ∫ (b−c cos θ)^−1 dθ/(2π)=(b²−c²)^−1/2, b>|c|,
we have γ∫h_k dμ=1. Direct substitution gives L_k h_k=Λ_k h_k. The Feynman–Kac semigroup S^k_t h=E_ω exp(k·(X_t−X_0)) h(U_t) exists for bounded potential and bounded generator, is positive, and sends h_k to e^{Λ_k t}h_k by the generator eigenfunction equation (or the elementary backward equation). Comparing the constant function 1 to h_k between its minimum and maximum yields, for each fixed k, constants 0<c_k≤C_k<∞ independent of t and start direction ω,
    c_k e^{Λ_k t} ≤ E_ω e^{k·X_t} ≤ C_k e^{Λ_k t}.
No spectral completeness or uniformity in unbounded k is needed. This is stronger than just the marginal endpoint mgf asympt and applies under arbitrary past-conditioned start direction at a deterministic time.

For any finite partition 0=s_0<s_1<...<s_m=1, write d_i=s_i−s_(i−1). Iterated conditioning using the Markov direction process and these uniform positive bounds gives
    (1/T) log E exp(Σ_i k_i·[X_(Ts_i)−X_(Ts_(i−1))])
         → Σ_i d_i Λ_(k_i).
The finite block vector ((X_(Ts_i)−X_(Ts_(i−1)))/T)_i lives in the compact product of balls of radii v d_i. The limiting log mgf is finite and differentiable on the whole finite-dimensional dual space. The ordinary Gärtner–Ellis theorem (full-domain essential smoothness, exponential tightness automatic) therefore supplies its LDP at speed T with rate Σ_i d_i I(|z_i|/d_i), where I is the radial Legendre transform. At |z_i|=vd_i the rate is finite by lower semicontinuity/Legendre transform; neighborhood lower bounds follow from interior approximants, not an assertion about the exact endpoint vector. Optimizing k in the direction of z, derivative condition r=v²|k|/√(γ²+v²|k|²) gives the displayed I for r<v, extended by continuity at r=v and infinity beyond. At r=0 I=0.

## 4. Upgrade to uniform path LDP

All f_T belong exactly to the compact metric set K={f:f(0)=0, |f(s)−f(t)|≤v|s−t|}, by Arzelà–Ascoli. For a partition Π define J_Π(f)=Σ_i d_i I(|f(s_i)−f(s_(i−1))|/d_i), continuous on K because I continuous on [0,v]. Its supremum over dyadic partitions is the integral J: one direction is Jensen for the convex radial function w↦I(|w|); conversely dyadic average derivatives converge to f' almost everywhere by Lebesgue differentiation (or conditional expectation convergence), and I≤γ on the closed speed ball gives dominated convergence. The dyadic rates increase under refinement by Jensen. This identifies a lower semicontinuous good rate on K; extend by infinity outside. For completeness the path upper/lower bounds can be proved without invoking a projective-limit topology theorem.

For an open neighborhood O of f∈K in uniform norm, choose a dyadic mesh so small that matching its endpoint evaluations within δ implies the whole path in O, using the deterministic common Lipschitz bound. The finite-dimensional LDP lower bound gives liminf≥−J_Π(f)≥−J(f), and taking all f∈O proves the general lower bound. For a closed F⊂K, fix a real b<inf_F J. For each f∈F some dyadic Π has J_Π(f)>b. By continuity on K, choose a cylinder neighborhood (whose closure still has finite-partition rate >b on K), yielding log probability limsup≤−b by the finite-dimensional LDP upper bound. Compactness of F gives a finite subcover, hence the same bound for F. Let b→inf_F J (arbitrary if infinite). Since probabilities are supported on K, these are the full uniform topology LDP estimates. This argument also covers initial direction distributions other than uniform, but we use the source uniform one.

## 5. Geometric contraction

Convex hulls of two paths within uniform distance ε are within Hausdorff distance ε by convexification. Perimeter and area are continuous on compact convex sets in Hausdorff topology, including degeneracies (Cauchy support integral and Steiner volume formula or standard convex geometry). Thus continuous mapping contraction applies. If f∈K has length ℓ=∫|f'|, the sharp prior planar open-curve inequalities are
    Per(conv f)≤2ℓ,
    Area(conv f)≤ℓ²/(2π).
For perimeter, the first follows directly by projecting the curve on each direction; width ≤ scalar total variation, integrate, and ∫_0^π |cos θ|dθ=2. Equality for positive ℓ forces a straight segment traversed without reversal: for almost all directions the projected curve has width equal total variation, hence is monotone; if nonparallel or opposite derivative directions occur on positive-measure sets, some open set of projection directions sees both positive and negative derivative, a contradiction. More formally choose two distinct direction points in the essential support of the derivative-direction pushforward weighted by |f'|ds; if distinct, there is an open arc of projections with positive scalar product for one and negative for the other. Positive projected variation of both signs implies range strictly less than total variation, as a continuous scalar curve with both signs of variation cannot achieve equality unless all variation is monotone. This violates equality almost everywhere. Thus derivative direction almost everywhere fixed, yielding one segment monotone. (If ℓ=0 path constant.)

The second inequality and equality characterization are prior Moran's Ulam open-curve hull inequality (DOI 10.1112/jlms/s1-21.3.175) and Tilli's semicircle equality theorem (Trans. AMS 362 (2010), 4497–4509), as credited in Akopyan–Vysotsky's proof of Eq. 38. Their Corollary 4.1 also credits the straight-segment case. Equality for ℓ>0 requires a semicircular arc, traversed once without backtracking. We use this geometric theorem, not a weaker fixed-endpoint Dido assertion.

The function I is continuous strictly increasing on nonnegative speed and strictly convex on [0,v]. Jensen yields J(f)≥I(ℓ), with equality only if speed is constant a.e. Consequently perimeter p requires J≥I(p/2); attained by constant-speed line for every 0≤p≤2v. Area a requires J≥I(√(2πa)); attained by constant-speed semicircle radius √(2a/π) for every 0≤a≤v²/(2π). No feasible paths beyond the stated intervals. Both contraction rates follow. For positive interior thresholds, lower bounds using strictly larger but feasible values and continuity, upper bounds on closed upper tails, prove the stated exact limits. At the maximal perimeter 2vT, equality in the open-curve perimeter inequality requires no direction changes: almost surely distinct successive independent continuous directions, so this event is exactly zero Poisson refreshes, probability e^{-γ T}. At maximal area equality demands a true semicircle; almost surely finite Poisson runs produce a polygonal curve, so probability zero. The neighborhood rate at maximal area is still γ by contraction or approximation from below.

## 6. Conditional paths and exponential exclusion

For a positive interior threshold p (or a), let M be the corresponding compact family of constant-speed lines (or semicircles), starting at 0. Strict radial increase and equality conditions just proved imply M is precisely the minimizer set of J on the closed upper-tail event set F in K. For ε>0 let F_ε=F∩{dist_uniform(f,M)≥ε}. This is compact. By lower semicontinuity and compactness, inf_Fε J strictly exceeds inf_F J if nonempty (if empty probability zero). The path upper bound and exact denominator tail limit yield
    limsup (1/T) log P(dist(f_T,M)≥ε | upper-tail event) ≤ −(inf_Fε J−inf_F J)<0.
The claim is distance-to-family, not convergence to one deterministic orientation. By rotation invariance a direction-selection statement could be obtained but is unnecessary. No shape theorem asserted for area threshold at its maximum.

## 7. Fixed-number formulas, explicitly prior-derived

In source fixed-n, one vector increment is v τ U with τ Exp(γ), U uniform circle independent. Its moment generating function is
    E exp(k·vτU) = (1−v²|k|²/γ²)^−1/2, |k|<γ/v,
and infinite at or beyond that radius, by conditioning on direction and integrating exponential time, then the angular formula. This also follows from source Eq14 Fourier transform. Let x=γ r/v≥0, D_x=√(1+4x²). Its radial Cramér transform is
    C(r) = (D_x−1)/2 + (1/2)log(2/(1+D_x)).
Indeed for s=v|k|/γ∈[0,1), maximize x s+(1/2)log(1−s²), yielding s=2x/(1+D_x). Then xs=(D_x−1)/2 and 1−s²=2/(1+D_x). The law is rotationally invariant and zero mean with local open Laplace domain. Apply Akopyan–Vysotsky §4.4 local-domain extension directly: P_n/n and A_n/n² have speed n rate C(p/2), C(√(2πa)) on all nonnegative arguments. These are explicit evaluations of known general random-walk theorems, not new source resolutions. We intentionally do not claim a full uniform fixed-n trajectory LDP or conditioned uniform paths from globally finite-Laplace theorem: here the mgf domain is bounded, and unusually long individual runs must be accounted for in the local-domain BV path theorem.

As r↓0, C(r)~(γ r/v)²/2; as r→∞, C(r)=γ r/v−(1/2)log(γ r/v)−1/2+o(1), asymptotically linear rather than quadratic. The fixed-time J_P expansion at small p is γ p²/(8v²)+γ p⁴/(128v⁴)+O(p⁶) and J_A small a expansion is γπa/v²+O(a²). The true fixed-time rate has finite support and is strictly above its quadratic approximation for all positive interior perimeter. This confirms that source's observed finite-range fit is compatible with the near-zero expansion, but cannot be the exact full ballistic rate for either ensemble. It does not explain every simulated density or its prefactor. Source higher moments and full finite-time law remain outside this theorem.

No claim about thermal noise, non-Poisson waiting times, orientation dependence, general dimensions, joint perimeter-area rate, or left-tail sub-ballistic scales. 
