# Volume maximizers fail to maximize surface area with only d+2 vertices in high dimensions: exact orthogonal-simplex Lp imbalance classification

Candidate mathematical manuscript, 26 December 2026. Donahue–Hoehner–Li, *The maximum surface area polyhedron with five vertices inscribed in the sphere*, arXiv:2005.13660v4, §6 explicitly identifies higher-dimensional maximum surface area for v≥d+2 as open and suggests comparing with volume maximizers. The nearby speculation about common volume and surface maximizers is in three-dimensional context. IMPORTANT PRIOR: Hoehner–Ledford, *Extremal arrangements of points in the sphere for weighted cone-volume functionals*, arXiv:2205.09096, Discrete Math. 346 (2023)113595, DOI10.1016/j.disc.2023.113595, §7.2–7.3 already disproves the shared-maximizer conjecture of Kazakov (2018 thesis Conj4.2) and Donahue et al. in dimension3 with eight vertices, by comparing a specific angle perturbation to the known volume maximizer. No new original conjecture disproof is asserted. We prove a distinct infinite family of higher-dimensional separations in the particularly restrictive regime v=d+2, with closed-form exact comparisons, and a complete phase classification of Lp surface area among the orthogonal regular simplex pairs, including a nontrivial sqrt(d) optimal dimensional imbalance. The higher-dimensional GLOBAL maximum surface area itself is not determined here. Horváth–Lángi arXiv1402.6496 Theorem2 explicitly proves global volume optimum balanced free sum for d+2, credited in full; classical free sum volume and facet geometry are prior. Focused direct searches for high-dimensional d+2 volume-vs-area distinctions and exact orthogonal-simplex phase returned original/related work no matching theorem. Live repo ID2205.09096 zero, ID2005.13660 hits older related asymptotic n=3 inscribed area and seven-vertex papers only; no exact family found. Provisional priority, no external acceptance.

## 1. Theorems
For positive integers a,b, a+b=d, let P_{a,b} be convex hull of two centered unit-circumradius regular simplices of respective dimensions a,b in orthogonal complementary linear subspaces of R^d. This is an inscribed d-polytope with exactly d+2 vertices.

(i) For every even d=2m≥4,
  S(P_{m−1,m+1})>S(P_{m,m}).
For every odd d=2m+1≥7,
  S(P_{m−1,m+2})>S(P_{m,m+1}).
Here S is ordinary (d−1)-surface area. Horváth–Lángi determines that the unique global volume maximizer up to congruence is the balanced shape on the right, so in dimension4 and every d≥6 no global volume maximizer is a global surface-area maximizer among inscribed d+2-vertex polytopes. The odd comparison in d5 actually goes the other way for that competitor; no conclusion for d5, no new d3 claim.

(ii) For p in [0,1], define S_p as Hoehner–Ledford §7: sum over facets F of dist(0,F)^(1−p) area(F). Let μ=d/2, z=(a−b)^2/4, so (a,b)=(μ−sqrt z,μ+sqrt z) up to ordering. Admissible z are squared integers if d even, squared half-integers if d odd, with 0≤sqrt z≤μ−1. Up to additive constants independent of z, the logarithm of S_p(P_{a,b})² is
  H_{μ,p}(z)=log[(μ+1)²−z]+p log[μ²+z]
             + f(μ−sqrt z)+f(μ+sqrt z), f(x)=x log(1+1/x).
This function strictly concave in z for 0≤z≤(μ−1)² (nontrivial interval when μ>1). Its unique continuous maximum is z=0 when p≤μ/(μ+1)=d/(d+2); otherwise maximum is unique root H'=0 if inside interval, or right endpoint if derivative remains nonnegative there. Exact discrete optimum is one or both of the two allowable z-values immediately bracketing continuous optimizer, using same formula for comparison. This is complete all-p,d orthogonal-free-sum classification, not unrestricted global maximum. At p=1 as d→∞ every integer optimizer satisfies
  |a−b|/sqrt d → 1,
  log(S_best_free_sum/S_balanced) ~ 1/(2d²).
Equivalently half-imbalance |a−b|/2 ~sqrt d/2; blocks are relatively balanced but absolute imbalance diverges. For fixed p<1 and large d, balanced optimal within this class by the exact threshold above. More generally if p_d=1−s/μ+o(1/μ) for s≥0 with p_d∈[0,1], then continuous optimal z/μ→max(1−s,0)/2 and same for discrete optimum, proving the near-surface interpolation crossover. For p regimes when actual global volume maximizer is beaten by a free-sum competitor, this is also a rigorous witness of global Lp nonoptimality, but no global characterization.

## 2. Exact volume and surface of the shape
Within each simplex block the inner products between distinct vertices are −1/a or −1/b. Their convex hulls meet at the shared center0, with interior relative to each subspace. Facets of combined orthogonal free sum omit one vertex from each block: choose omitted unit vertices u,v, the supporting equation for selected facet is
    (−a u−b v)·x=1.
Indeed at any selected vertex in first block inner product −a*(−1/a)=1 and cross contribution zero; omitted u gives−a<1. Similarly other block. Conversely a supporting facet cannot contain an entire centered block (origin interior), hence at most a and b vertices from the respective blocks and must have d affinely independent vertices; thus exactly one omitted in each block. Each facet has distance h=1/sqrt(a²+b²) from origin. Origin cones partition hull and have volumes h area(F)/d, so S=dV/h and S_p=dV h^(-p).

The volume of regular a-simplex of circumradius1 is sqrt(a+1)((a+1)/a)^(a/2)/a!, by Gram determinant of centered edge coordinates or elementary regular simplex formula. The volume of this orthogonal free sum is a!b!/d! times product of simplex volumes: e.g. sum origin cones of facets, each determinant block-diagonal into a chosen vertex subdeterminant and b chosen vertex subdeterminant; summing products gives the two individual simplex cone sums times a!b!/d!. Hence
  d! V = sqrt[(a+1)(b+1)] ((a+1)/a)^(a/2) ((b+1)/b)^(b/2),
  ((d−1)! S_p)^2 = (a+1)(b+1) (a²+b²)^p exp[f(a)+f(b)].      (1)
In particular p=0 is dV, p=1 ordinary area under this normalization. Every shape has positive incenter0 and full dimension. These evaluations alone do not assert maximality except credited volume theorem; they enable exact competitor comparisons.

## 3. Strict area inequalities in all stated dimensions

Even d=2m≥4: ratio of S² competitor to balanced from (1) is
 R_m = (1+2 h(m)) exp[f(m−1)+f(m+1)−2f(m)],
 h(x)=1/[x(x+1)^2]=−f''(x).
Indeed the product factor before exp is [m(m+2)/(m+1)^2]*(1+1/m²)=1+2/[m(m+1)^2].
For m≥3, h is positive convex (log h convex by elementary differentiation, hence h convex). Central second difference equals negative triangular-kernel average of h on [m−1,m+1], kernel mass1 mean m, so magnitude≤(h(m−1)+h(m+1))/2 using secant majorant of convex h. Now
 h(m−1)/h(m)=(m+1)^2/[m(m−1)]≤8/3 for m≥3 (equivalent 3(m+1)^2≤8m(m−1), true at3 and thereafter);
 h(m+1)/h(m)=m(m+1)/(m+2)^2<1.
Thus negative exponent magnitude≤(11/6)h(m). On other hand log(1+2h(m))≥2h(m)/(1+2h(m))≥(48/25)h(m) since h(m)≤1/48. Strict 48/25>11/6 proves log R_m>0. At m=2 the exact ratio is 20480/19683>1 by (1), no bound needed. Thus all even d≥4.

Odd d=2m+1≥7: competitor versus balanced ratio
 R'_m=(1+x_m) exp[f(m−1)+f(m+2)−f(m)−f(m+1)],
 x_m=(4m−1)/[(m+1)(m+2)(m²+m+1/2)].
This follows via z0=1/4,z1=9/4, μ=m+1/2: product P(z)=[(μ+1)^2−z](μ²+z), difference P(z1)−P(z0)=4m−1. Exponent magnitude equals ∫_0^1∫_{m−1+t}^{m+1+t} h(u)du dt, kernel mass2 barycenter m+1/2 with support [m−1,m+2]. By convex secant majorant ≤h(m−1)+h(m+2).
For m≥5, log(1+x_m)≥x_m/(1+x_m)>h(m−1)+h(m+2). To verify the latter exact rational inequality, set A=(m−1)m², B=(m+2)(m+3)^2, D=(m+1)(m+2)(2m²+2m+1)+2(4m−1). Crossmultiply positive denominators:
 2(4m−1)AB−D(A+B)>0.
As polynomial in t=m−5≥0, left side has coefficients in increasing order
 277600,561860,386103,132162,25389,2790,164,4.
Obtained by ordinary expansion of given factors, all exact integers positive. For m=3,4 formula (1) gives exact ratios 246588624/244140625 and 65883440/65367243, both >1. For m=2 ratio53125/53248<1, hence explicitly no d5 inference. This completes (i).

## 4. Strict concavity and optimal imbalance
Formula (1) gives H above, using a²+b²=2(μ²+z) and (a+1)(b+1)=(μ+1)^2−z. For x>0, f(x)=∫_0^1 x/(x+t)dt=1−∫_0^1 t/(x+t)dt. Thus
 f(μ−sqrt z)+f(μ+sqrt z)
 =2−∫_0^1 2t(μ+t)/[(μ+t)^2−z] dt.
On admissible interval z≤(μ−1)^2 all denominators strictly positive; derivatives smooth at0. Hence
 H'(z)=−1/[(μ+1)^2−z]+p/(μ²+z)
       −∫_0^1 2t(μ+t)/[(μ+t)^2−z]^2 dt,
 H''(z)=−1/[(μ+1)^2−z]^2−p/(μ²+z)^2
       −∫_0^1 4t(μ+t)/[(μ+t)^2−z]^3 dt <0.
At z=0, last first-derivative term equals f''(μ)=−1/[μ(μ+1)^2] (by symmetric Taylor, or integrate). Thus
 H'(0)=p/μ²−1/[μ(μ+1)].
This proves optimizer criterion and exact discrete bracketing by monotonicity on both sides of maximum; in d2 unique available z=0 trivial even if derivative condition irrelevant, d3 also one available z=1/4.

At p=1, uniformly c in compact nonnegative range with z=c μ, expansion μ→∞ gives
 H'(c μ)=[1−2c+O(μ^-1)]/μ³.                             (2)
Indeed difference first two fractions [(2μ+1−2cμ)/((μ+1)^2−cμ)(μ²+cμ)] contributes (2−2c+O(μ^-1))/μ³, integral prefactor μ^-3 times ∫0^1 2t dt=1 plus O(μ^-1). For large μ, (2) positive at c<1/2 and negative c>1/2 (say c=1). Strict concavity gives interior root z*/μ→1/2. A discrete maximizer is one of two bracketing lattice squares, whose spacing O(sqrt μ) near root, hence same scaled limit. Therefore |a−b|=2sqrt z ∼sqrt(2μ)=sqrt d. Integrating derivative over z∈[0,z_best] gives
 H(z_best)−H(z_balanced) ~ μ^-2 ∫_0^{1/2}(1−2c)dc =1/(4μ²).
The initial balanced z is 0 or1/4, negligible O(μ^-3), and z_best/μ→1/2. Since H is log of squared S, log(S ratio)~1/(8μ²)=1/(2d²). This is exact within-class asymptotic advantage, not an upper bound for arbitrary polytopes.

If p=p_d=1−s/μ+o(1/μ), extra derivative term (p−1)/(μ²+cμ) shifts (2) to [1−s−2c+o(1)]/μ³ uniformly compact c. For s<1 root z*/μ→(1−s)/2 by same sign squeeze. For s>1 derivative at0 eventually negative and continuous max0. For s=1, for every fixed c>0 derivative negative eventually, so z*/μ≤c and tends0. Lattice bracketing then also yields limiting z_best/μ=max(1−s,0)/2 (if z*=o(μ), nearest lattice squares o(μ)). For fixed p<1, threshold μ/(μ+1)→1 ensures balanced optimum eventually. This provides a nontrivial Lp phase structure within orthogonal simplex pairs; as actual global volume maximizer lies in this class, any strict improvement is a direct actual global nonoptimality witness.

## 5. Limitations and scope
Hoehner–Ledford already gives d3 volume/area mismatch, so we do not claim first mismatch or first Kazakov disproof. Our theorem is an exact broad high-dimensional separation in d+2-vertex regime, and an explicit phase law restricted to the orthogonal regular simplex pair family. The absolute area optimizer among ALL inscribed d+2-vertex polytopes remains open, and no assertion of global Lp optimizer outside p=0 known volume theorem is made. No d5 conclusion, no d3 conjecture disproof novelty, no physical quantum claim. The argument provides exact witnesses with all vertices unit norm, rather than numerical approximations. Specialist novelty and independent proof audit pending.
