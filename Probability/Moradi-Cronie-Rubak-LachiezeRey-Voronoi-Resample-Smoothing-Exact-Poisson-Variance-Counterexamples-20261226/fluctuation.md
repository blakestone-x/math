# Poisson resample-smoothed Voronoi estimators: sharp two-scale Gaussian fluctuations

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `f65f34f21a9192e427702db669450dc0bf7e929fe2e94f093a98b5a65e6a4d57`. Whole-space homogeneous Poisson only, no finite window or arbitrary point process.


Internally audited mathematical companion. Predecessor exact12409B SHA dcc7b45bf67f4a94d05236ba3e08f277f11d35ff8fe22f9fe8cfca67b61c8c45 establishes the full variance formula and corrects Moradi et al. arXiv1807.02590, Statistics and Computing 29 (2019)995–1010, DOI10.1007/s11222-018-09850-0, §3.1.2 Theorem3 and Conjecture1, for homogeneous Poisson entire-space observation; finite-window counterexamples separate. The current companion sharpens that exact variance formula to asymptotic distribution in joint low-retention/many-resample regimes and proves the first chaos nondegenerate. Source §3 discusses low p, high m variance reduction; no CLT stated there. Direct current title/author and resample-smoothing low-thinning CLT searches found source, related intensity smoothing, no identical fluctuation theorem; no new historical first claim. Classical Poisson chaos, Mehler and compensated Poisson CLT explicitly credited. No finite-window or inhomogeneous universal claim.

## 1. Model and theorem

Let X be homogeneous Poisson process on R^d, intensity ρ>0. Retain each original point independently with probability p in each of m mutually conditionally-independent thinnings X_p^j. The source pointwise estimator is A_{p,m}(u)=(mp)^−1 Σ_j |C_u(X_p^j)|^−1, where C is Voronoi cell containing u. Infinite-window setup only, cells bounded positive a.s.; tie rule irrelevant for fixed deterministic u. Let B_p(u)=E[A_{p,1}(u)|X] denote ideal infinite-resample estimate. Set H_w(η)=|C_w(η)|^−1 for a PPP η intensity ρ, and g(z)=E[H_0(η+δ_z)−H_0(η)], a version of its first chaos kernel.

For every fixed d≥1,
 g∈L¹(dx)∩L²(ρ dx),  ∫ g(z)dz=1,
 a_1=ρ∫g²>0.
Let V=Var(H_0)∈(0,∞), as proved in predecessor. For p→0, with arbitrary integer m=m(p)→∞,
 ((B_p(0)−ρ)/√p, √m(A_{p,m}(0)−B_p(0))) ⇒ (Z_1,Z_2),
 where Z_1~N(0,a_1), Z_2~N(0,V) independent. Hence for every such sequence
 (A_{p,m}(0)−ρ)/sqrt(p a_1+V/m) ⇒ N(0,1),
 and Var(A_{p,m}(0))∼p a_1+V/m.
For fixed m instead, as p↓0, A_{p,m}(0)⇒average of m iid H_0(η) variables, generally not Gaussian and nondegenerate.

More generally, fix any finite w_1,…,w_l∈R^d and evaluate at physical locations u_i=p^(-1/d) w_i (relative to common origin). The joint vector of bagged and residual fluctuations converges to two independent centered Gaussian vectors with covariance matrices
 K_1(i,j)=ρ∫g(z−w_i)g(z−w_j)dz,
 K_2(i,j)=Cov(H_{w_i}(η),H_{w_j}(η)).
Degeneracies for repeated locations are allowed. This is a finite-dimensional limit for the rescaled spatial field; no tightness or functional sample-continuity assertion. For arbitrary fixed physical locations one obtains the same scalar limits jointly repeated at every location (by translation continuity in L², see final section).

## 2. The first-chaos mass and nondegeneracy

Predecessor proves H_w∈L² by Palm size bias and elementary half-ball lower bound involving second-nearest nucleus, and E H_w=ρ. Standard Poisson Fock/chaos representation (Last & Penrose, *Lectures on the Poisson Process*, Cambridge 2017, Theorem18.6 and following chaos expansion) identifies first kernel g as expected add-one cost and guarantees g∈L²(ρ dz). We now establish absolute integrability and exact mass using spatial conservation.

Insert the deterministic origin into intensity-ρ PPP η. Let R be circumradius of its new cell in η+δ_0. It has exponentially decaying dth-power tail: choose finitely many directions e_j such that their open spherical caps of radius π/6 cover the unit sphere. Each cone with these directions and angular radius π/6 has positive solid angle. If every cone contains a point x_j of η with |x_j|≤r, then for any unit direction u choose cap e_j within π/6 of u; angle between u and x_j≤π/3 and hence u·x_j≥|x_j|/2. Every y=tu of the new cell obeys t u·x_j≤|x_j|²/2, implying t≤|x_j|≤r. Thus R≤r on this event, and a finite union of Poisson void bounds yields P(R>r)≤C exp(−cρ r^d). The same argument verifies boundedness of all original cells a.s. by Palm transport, if needed.

The new cell contains origin-centered ball of radius r_0/2 where r_0 is nearest original-nucleus distance to0, so r_0≤2R. Any original cell changed by insertion has a point y in its old cell intersecting the new cell (otherwise adding bisector creates no change in cell up to boundaries). Then |y|≤R and its original nucleus x satisfies |x−y|≤|x_0−y| where x_0 a nearest original nucleus to0. Hence |x|≤|x−y|+|y|≤r_0+2R≤4R. The number of changed old cells N_aff is therefore bounded by η(B(0,4R)), finite a.s. with finite mean. To see the latter without independence, on R≤1 bound by η(B(0,4)); on 2^k<R≤2^{k+1}, bound by η(B(0,2^{k+3})) times 1_{R>2^k}. Cauchy–Schwarz, Poisson second moments O(1+2^{2kd}) and exponential tail give summable expectations.

The intensity estimator field H_u(η) equals sum over nuclei of normalized cell indicators {1_{u∈C_x}/|C_x|}. Each integrates to1. After inserting origin, all unchanged cells cancel pointwise a.e.; changed old cells shrink but remain positive volume (each nucleus retains a small open neighborhood). Each changed old cell contributes a difference between normalized indicators with integral0 and L¹ norm≤2. New cell contributes integral1 and L¹ norm1. Therefore pathwise
 ∫ [H_u(η+δ_0)−H_u(η)]du=1,
 ∫ |H_u(η+δ_0)−H_u(η)|du ≤1+2N_aff.
Taking expectations, stationarity and translation covariance give E[H_u(η+δ_0)−H_u(η)]=g(−u) for a.e. u. Fubini is justified by the integrable L¹ bound; hence g∈L¹ and integral1. In particular nonzero a.e. and a_1=ρ∫g² strictly positive, finite by first chaos representation. This avoids assuming the pointwise estimator monotone under insertion (it need not be).

Translation invariance gives first kernel at site w equal to g(z−w). No claim that g has one sign or explicit magnitude.

## 3. Bagged expansion on high-intensity parent and Gaussian limit

Apply simultaneous dilation p^{1/d} to the parent PPP and all thinned processes. Denote parent η_p=p^{1/d} X, intensity measure μ/p where μ=ρ dz. The rescaled thinned processes have intensity μ. For physical location u=p^(-1/d)w, each normalized source replicate is H_w of a p-thinning of η_p, exactly by volume dilation. Its conditional mean given X or equivalent η_p is denoted b_{p,w}.

Write H_w−ρ=Σ_{k≥1} I_k^μ(f_{w,k}) centered compensated Poisson multiple integrals, orthogonal norms a_{w,k}=k!||f_{w,k}||²_{L²(μ^k)}, summing V. Conditional thinning yields 
 b_{p,w}−ρ=Σ_{k≥1} p^k I_k^{μ/p}(f_{w,k}). 
Indeed for a tensor product of indicators of k disjoint finite-measure sets, compensated integral is product of centered point counts; conditional on parent, disjoint-set thinnings independent, expected centered count p times parent compensated count. Hence expected product is p^k parent multiple integral. Symmetric finite linear combinations of such off-diagonal simple tensors are dense in L²(μ^k) since μ diffuse Lebesgue; one may refine finite partitions to make diagonal boxes negligible, or use standard multiple-integral construction. Conditional expectation contracts L² and norm of right term is p^{k/2} times original norm, so equality extends to general kernels and to the converging full expansion. Thus
 Var(p^k I_k^{μ/p}(f_{w,k}))=p^k a_{w,k}.
In particular variance of k≥2 remainder divided by p ≤p V→0, and first term divided by √p is √p ∫ g(z−w)[η_p(dz)−μ(dz)/p].

For every real L²(μ) kernel h, its normalized compensated integral has characteristic exponent
 p^-1 ∫ (exp(i t√p h)−1−i t√p h) dμ.
This formula holds by simple finite-measure approximation in L² (compensated Poisson characteristic formula); integrand after division by p bounded by t² h²/2 by |e^{ix}−1−ix|≤x²/2. Dominated convergence yields −t²∫h²dμ/2, hence Gaussian limit. Apply to arbitrary finite linear combination h(z)=Σ_i t_i g(z−w_i); remainders vanish coordinatewise in L². By Cramér–Wold, first bagged vector divided by √p converges to centered Gaussian covariance K_1 above. In particular scalar variance asymptotic p a_1.

## 4. Conditional resample variance and triangular CLT

Let Y_{p,j}=(H_{w_i}(η_p^{(j)}))_{i≤l}, conditionally iid given η_p, each with the same unconditional vector distribution Y=(H_{w_i}(η)) independent of p. Write b_p=E[Y_{p,1}|η_p]. For any bounded measurable G on R^l, predecessor proof applied to Poisson functional G(Y) with its own chaos gives
 Var(E[G(Y_{p,1})|η_p])=Σ_{k≥1} p^k a_k(G) ≤p Var(G(Y)).
Thus conditional expectations of bounded functions converge in L² to their unconditional constant means. For any integrable G the same convergence in L¹ follows by truncating G at large absolute level, applying bounded result and the marginal integrability to bound expected absolute conditional truncation error; this also handles products of two Y coordinates by their finite second moments.

Consequently b_p→E Y=ρ 1 and conditional covariance matrix V_p=E[(Y_{p,1}−b_p)(Y_{p,1}−b_p)^T|η_p]→K_2 in probability. For conditional Lindeberg, take any fixed linear combination L of Y and centered ξ_p=L(Y_{p,1})−L(b_p), write X_p=L(Y_{p,1}) and μ_p=E[X_p|η_p]. The marginal law X_p is fixed with finite second moment; μ_p→E X_p in L² and hence bounded in probability. For each ε>0 and m=m(p)→∞,
 E[ξ_p² 1_{|ξ_p|>ε√m}|η_p]→0 in probability.
Indeed on |μ_p|≤C, eventually ε√m≥2C, so |ξ_p|>ε√m implies |X_p|>ε√m/2, and ξ_p²≤2X_p²+2C². The unconditional expectation of the corresponding conditional tail bound tends to0 by fixed marginal L² integrability; complement |μ_p|>C has arbitrarily small probability by tightness. This proves conditional variance and Lindeberg convergence in probability, without extra moments.

Conditional iid triangular-array CLT now gives for each vector t the conditional characteristic function
 E[exp(i t·√m(m^-1 Σ_j Y_{p,j}−b_p)) |η_p]→exp(−t^T K_2 t/2)
in probability. To justify probabilistic conditioning rigorously, any sequence p_n→0 has a subsequence along which variance convergence and Lindeberg convergence at all positive rational ε hold almost surely (diagonal extraction). Along these conditional environments ordinary deterministic triangular iid CLT applies for fixed t; limiting variance may be zero and then Chebyshev suffices. Therefore the asserted convergence holds in probability on original sequence. Boundedness by1 upgrades it to convergence in L¹.

Multiply this conditional characteristic function by the characteristic factor of the η_p-measurable bagged fluctuation, whose modulus1. The error from replacing conditional function by deterministic limit is bounded by its L¹ error. The bagged Gaussian limit from §3 then shows joint convergence to independent Gaussian vectors with covariances K_1 and K_2. This independence of limits is a distributional statement for the two scaled contributions; no finite-p independence assumed. For scalar mixed-rate normalization, divide the sum of two components by sqrt(p a_1+V/m); normalized coefficients bounded, along any subsequence one can choose convergent coefficients, whose weighted limiting independent normals always have variance1. Hence exact scalar normalized CLT for every p↓0,m→∞, even oscillating mp. The exact variance identity of predecessor, or orthogonality of conditionally centered residual with bagged term, gives V/m+(m−1)/m (p a_1+O(p²))∼V/m+p a_1. 

For fixed finite m, conditional characteristic functions E[e^{it·Y_{p,1}}|η_p]→E e^{it·Y} in probability by bounded G; multiply m conditionally iid factors and average to obtain joint convergence to m iid Y vectors. Their average is nondegenerate at individual sites, matching predecessor variance. This gives all resample-count regimes including p→0 with bounded m along subsequences.

## 5. Spatial scale and scope

The FDD theorem uses fixed coordinates w in the rescaled configurations and physical locations p^-1/d w. For fixed physical locations u_i independent of p, in the rescaled model w_i(p)=p^{1/d}u_i→0. One can reduce moving w to0 without changing the joint limit. In detail, stationarity of translations on the Poisson configuration space is strongly continuous in L²: for bounded functions of point counts in finitely many bounded boxes, translated boxes have symmetric difference volume→0, so their count vectors agree with probability→1 and L² differences vanish. Such functions are dense in L², proving strong continuity for H∈L². Thus E|H_{w(p)}−H_0|²→0. The corresponding bagged conditional difference has mean0 and variance≤p E|H_{w(p)}−H_0|² via the exact covariance/chaos identity for centered difference; dividing by p gives o(1). Likewise conditional centered resample residual difference times √m has unconditional variance≤E|H_{w(p)}−H_0|²→0. This proves repeated identical Gaussian pair at fixed physical locations. No stochastic equicontinuity over compact spatial sets or claimed Gaussian process law in a function space.

Predecessor source-corrected variance and finite-window failure are separate. The new exact first chaos mass, positive leading variance and conditional residual limit give sharp distributional error across all many-thinning regimes on homogeneous whole-space Poisson. Does not assert any CLT for bounded windows (whose small p behavior may diverge), inhomogeneous, arbitrary stationary processes, data-driven p selection or estimation of unknown ρ beyond the stated unbiased model. No external priority or peer review.
