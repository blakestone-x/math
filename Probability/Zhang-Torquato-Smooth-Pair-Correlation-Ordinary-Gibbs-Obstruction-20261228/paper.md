# Zhang–Torquato pair-statistics universality: smooth isotropic finite-dependent counterexamples in every dimension to ordinary positive-temperature pair Gibbs realization

**Two independent internal mathematical/source audits passed. No external acceptance, submission, or formal verification claimed.**

## Source, prior and precise scope

G. Zhang and S. Torquato, *Realizable hyperuniform and nonhyperuniform particle configurations with targeted spectral functions via effective pair interactions*, Phys. Rev. E 101, 032124 (2020), https://arxiv.org/pdf/2004.02378. Section VII, preprint pp18–19 (PDF indices17–18), explicitly conjectures that any realizable statistically homogeneous pair correlation at a specified density arises from a Gibbs measure with only an effective pair potential. The surrounding text discusses positive temperatures and the thermodynamic limit; the numerical method in the paper is canonical, including possible long-range interactions. H. Wang and S. Torquato, *Precise determination of pair interactions from pair statistics of many-body systems in and out of equilibrium*, arXiv:2207.05229, https://arxiv.org/pdf/2207.05229, introduction and p18 discussion, likewise restates the conjecture for positive-temperature effective pair interactions; arXiv:2211.13781 also restates it in its abstract. Approximate numerical realizability is different from exact representation and is not disputed.

Important earlier work T. Kuna, J. L. Lebowitz, E. R. Speer, *Realizability of point processes*, J. Stat. Phys. 129 (2007), 417–439, https://arxiv.org/pdf/math-ph/0612075, §6 and §7 Q3–4. Section 6's positive pair-Gibbs existence theorem is finite lattice at densities strictly below a realizable upper density (with specified exceptions), not an unconditional continuum theorem; their p21 discussion explicitly notes missing control of summable pair potentials in the thermodynamic limit. Their realizability constructions do not imply general pair Gibbs representation. Our examples sit on an extremal short-neighbor constraint at their prescribed density; thus they do not contradict that subterminal finite-lattice result. Koralov arXiv:0903.0433 Theorem 2.2 near-ideal low-density Gibbs existence has a small-correlation hypothesis outside the hard core, not satisfied by the obligatory-cluster pair function. Standard Mecke formulas, Matérn-I process, hard-core and Palm facts are credited, as are usual DLR definitions. Direct exact-source live repository search 2004.02378 yielded no match; broader search found different Klatt–Torquato hard-sphere fluctuation work only. Conventional queries for Zhang–Torquato conjecture disproof and obligatory cluster Gibbs obstruction did not identify an equivalent result. This is provisional priority, not exhaustive.

**Claim boundary.** We disprove the unrestricted universality assertion within ordinary finite-activity grand-canonical DLR Gibbs specifications, even allowing hard pair exclusions, and within ordinary *number-conditioned canonical DLR* pair specifications for every measurable pair potential with integrable absolute tail (including finite range). The canonical result specifically addresses the source's numerical ensemble type when a standard summable-tail thermodynamic Gibbs description exists. We also give an abstract local support obstruction for any canonical specification with positive finite-energy local conditional weights on the exhibited open set. We **do not** claim impossibility for all exotic nonintegrable renormalized long-range interactions, infinite activity, or zero-temperature limits; source explicitly allows long-range interactions and does not define a universal Gibbs regularity class. Thus this is a strong counterexample to the standard versions, not a proof excluding all conceivable effective pair ensembles under the broadest possible reading. No claim of accepted erratum or experimental result.

## 1. Main theorem

For every d≥1 there is a stationary, isotropic, simple, hard-core, finite-dependent point process X on R^d of positive, arbitrarily small intensity ρ whose pair correlation g(z)=g(|z|) is smooth and equals 1 outside a bounded radius, with nonzero S(0). Its exact pair statistics cannot be those of:

1. any point process obeying an ordinary finite-activity grand-canonical Gibbs specification with strictly positive conditional probability of the empty configuration in every bounded region (this includes the usual positive-temperature pair Gibbs kernels with finite local normalizer and empty local energy zero); or
2. any ordinary positive-temperature number-conditioned canonical DLR Gibbs process for a measurable radial pair potential v:R^d→R∪{+∞} with ∫_{|z|>R}|v(z)|dz<∞ for some finite R, permitting arbitrary hard excluded separations and arbitrary finite local singularities, whenever the usual local conditional kernels are defined.

In part 2 no boundedness, continuity, differentiability, sign or monotonicity of the finite portion of v is needed. The finite local Gibbs normalizer is part of the meaning of a Gibbs kernel. The obstruction is not a failure of numerical approximation: it is the exact specification of an obligatory non-hereditary cluster rule by two-point statistics, without invoking triple-density input.

## 2. A geometric short-cluster criterion

Fix d and let ε=1/[12(d+1)], a small positive number. No d+2 points in R^d can have all mutual distances in [1,1+ε]. To prove it, translate one point to the origin and form the (d+1)-square Gram matrix of the other vectors. If all pair distances were 1, it would be G₀=(I+J)/2, least eigenvalue 1/2. Given distances in our interval, each squared distance differs from 1 by at most Δ=(1+ε)^2−1. Each diagonal error in the Gram matrix is ≤Δ; each off-diagonal error is ≤3Δ/2 by polarization. Its operator norm is bounded by maximum absolute row sum ≤3(d+1)Δ/2<1/2. Therefore G is positive definite, impossible for d+1 vectors in R^d. This gives explicit margin, not an unproved spherical packing assertion.

Choose a number b>2(1+ε). Suppose a locally finite simple configuration has all its positive pair distances in

   I=(1,1+ε) or J=(b,∞),                                               (1)

with no boundary exceptions. Connect two points if their separation lies in I. If two distinct points share a short neighbor, their mutual distance is at most 2(1+ε)<b, and hence must also lie in I. Thus the short-neighbor relation augmented by identity is transitive; each connected component is a clique, and the Gram argument bounds its cardinality by d+1. Every point has at most d short neighbors.

If a stationary point process satisfying (1) has intensity ρ>0 and average short degree exactly d, then every point has degree exactly d almost surely. In fact the nonnegative missing-degree count Σ_{x∈X∩Q}(d−deg_I(x)) for any bounded cube Q has expectation zero by the Campbell formula for first and second factorial moment measures. A countable cover by cubes proves this simultaneously for all points. Consequently the process consists of disjoint full cliques of size d+1 separated by distances >b. An isolated point is forbidden, as is any incomplete cluster.

## 3. Construction and smooth exact pair correlation

Take a homogeneous Poisson process of intensity t>0 on R^d. Independently attach to each point a Haar O(d) rotation and positive scale α with smooth density strictly positive on (1,1+ε) and zero outside its closure (a standard C∞ bump, normalized to integrate 1). Retain a parent point iff there is no other parent within closed distance D, where D=10(1+ε). This is the standard Matérn type-I hard-core process Y. The retained center intensity is

   λ=t exp(−t |B_D|).

The second factorial moment density, by the two-point Poisson Mecke formula, is

   p_Y(z)=t² 1_{|z|>D} exp(−t |B_D ∪ (z+B_D)|).                       (2)

Indeed two inserted parents at distance ≤D prohibit each other's retention; otherwise their retention requires absence of all other parents in the union of their D-neighborhoods. In particular p_Y is bounded, positive at every |z|>D, zero at smaller distances, and equals λ² for |z|>2D. Marks remain independent with their original laws after thinning (retention depends only on positions).

Let w₀,...,w_d be the vertices of a centered regular simplex of unit side length in R^d. Each has norm R₀=√(d/[2(d+1)]). For each retained center y with independent marks (Q,α), replace it by the d+1 points y+αQw_i. Let X be the union. Set R_max=(1+ε)R₀ and b=D−2R_max; b>2(1+ε). Within a cluster all pair distances lie in I, and across clusters all lie in J, strictly almost surely. X is simple, stationary, isotropic, and hard-core separated by at least 1. Its intensity is

   ρ=(d+1)λ.

By taking t→0 we can make ρ arbitrarily small; fix t so ρ |B_{b+1}|<1/4. Observations in two bounded sets at distance >2(D+R_max) depend on disjoint marked Poisson neighborhoods and are independent. Thus X is finitely dependent.

For precision about pair density, write l=d+1. For two specified distinct simplex labels i,j in the same cluster the vector αQ(w_j−w_i) is isotropic of length α, hence has smooth radial density f_I(z), strictly positive exactly on I in radial distance. For d=1 the Haar O(1) sign and smooth positive length give the same assertion on two intervals. The internal ordered-pair contribution to the second factorial moment density of X is λ l(l−1) f_I(z). This follows by Campbell and integrating the translated center location; dependence between the two offsets does not affect the first-coordinate integral.

For any one label, αQw_i has smooth radial density f_0 on the annulus (R₀,R_max), positive there. For offsets at two distinct centers the marks are independent, so write f_diff=f_0 * f_0^{ref} for their difference density. This is smooth compactly supported in the ball of radius 2R_max, and positive in a neighborhood of any vector of the form ±2r u with R₀<r<R_max and |u|=1. To see positivity near 2ru, use two offset vectors close to +ru and −ru respectively, with neighborhoods inside the annulus. This also works in d=1; no claim that the entire difference ball has positive density is needed.

Using (2), the cross-cluster ordered-pair contribution is l²(p_Y * f_diff)(z). Consequently

   ρ² g(z) = λ l(l−1) f_I(z) + l² (p_Y*f_diff)(z).                    (3)

The cross term is zero for |z|≤D−2R_max=b, and positive for every |z|>b: choose a difference vector nearly opposite z of length arbitrarily close to 2R_max, so |z−q|>D on an open set where f_diff(q)>0. Thus g is strictly positive on I and J, zero outside these open radial intervals (values at endpoints immaterial, here zero), and smooth globally: f_I smooth compactly supported away from origin, p_Y bounded, and convolution of bounded p_Y with smooth compactly supported f_diff has derivatives obtained by differentiating the latter. Moreover for |z|>2D+2R_max the center argument is outside 2D throughout the convolution, whence g(z)=l²λ²/ρ²=1. Therefore g−1 is smooth compactly supported.

This target is nonhyperuniform. For any stationary process with integrable g−1, the structure factor at zero is S(0)=1+ρ ∫(g−1). From (2), g_Y=p_Y/λ² vanishes inside D and is at least 1 outside D (overlap of the two balls gives the ratio ≥1), so

   S_Y(0) ≥1−λ |B_D| ≥1−1/e>0.

Integrating (3) after subtracting constant ρ² and using both densities integrate to 1 gives S_X(0)=l S_Y(0)>0. The second correlation is thus a genuine smooth, bounded, short-ranged-correlation target, not a distributional lattice spike or a hyperuniform singularity.

## 4. Consequences for every realization of the target statistic

Let Z be any stationary point process of the same intensity ρ and second factorial moment density ρ² g(z), with g above. No assumption Z shares the actual Matérn cluster construction or any higher correlation.

For every bounded pair of spatial boxes, the expected count of ordered pairs at distances outside I∪J or at any of their endpoints is zero (use the factorial moment density, and the null set of distance-boundary spheres). Therefore with probability one all pairs throughout Z satisfy (1), by a countable cover. In particular Z is 1-separated. The construction of X has exactly d short neighbors per point, so the expected short-degree count anchored in any bounded cube Q is d ρ |Q|. This same quantity depends only on the specified second factorial moment density, hence agrees for Z. Section 2 implies every point of Z has exactly d short neighbors, in full cliques of size d+1. This is the crucial identification of an obligatory cluster structure by two-point data alone.

We additionally need a fixed bounded box that with positive probability contains some particle and a sizable void, without assuming ergodicity of Z. Let Λ_L be increasing centered boxes. For X, hard-core separation bounds count in each unit cube by a finite deterministic d-dependent constant (disjoint half-radius balls fit in the enlarged cube). Finite dependence bounds the variance of N_X(Λ_L) by O(|Λ_L|), using a unit-cube decomposition and only a bounded number of dependent neighbor cubes for each; boundary pieces equally bounded. Thus N_X(Λ_L)/|Λ_L|→ρ in L². Count mean and variance depend only on the first two factorial moment measures, by N²=N+N(N−1), so the same conclusion holds for Z. In particular P(N_Z(Λ_L)>0)→1. Markov's inequality gives

   P(N_Z(B_{b+1}(0))=0) ≥1−ρ |B_{b+1}|>3/4.

Choose a fixed large bounded open cube Λ containing this ball with P(N_Z(Λ)>0)>3/4. Boundaries carry zero expected count. Then with probability >1/2 the cube contains a particle, but the ball is empty. This event uses only density and second moments, not extra assumptions on hidden mixing. It provides the void for the canonical contradiction.

## 5. Grand-canonical local deletion contradiction

Suppose Z also has a specification with strictly positive conditional probability of emptying every bounded region, given its exterior configuration almost surely. This is true of the ordinary grand-canonical positive-temperature Gibbs kernel of finite positive activity z and finite normalizing partition function: the empty local configuration has unnormalized weight 1, or positive weight for an equivalent finite common energy normalization. Hard pair exclusions do not eliminate it, because the empty local configuration has neither internal nor cross pair terms. Ordinary infinite-range specifications of this type are included even without the integrability assumption of §6. We do not assume this property for nonstandard number-rigid or renormalized infinite-volume specifications.

Pick an open cube U of diameter <1 and positive volume. Since Z is 1-separated, N_Z(U)∈{0,1} and P(N_Z(U)=1)=ρ|U|>0. On this event the point in U has d≥1 short neighbors, all outside U. In its absence, these neighbors would have only d−1 short neighbors among the exterior points, hence at least one incomplete cluster is identifiable from the exterior alone. Let E be the exterior event that some exterior point has fewer than d short neighbors in the exterior. It is measurable by countability/local finiteness and has positive probability, as just shown. Conditional empty probability is positive on E almost surely. Integrating it over E gives positive probability of E and N_Z(U)=0, implying an incomplete cluster in Z. This contradicts §4. The argument does not require conditional absolute continuity for inserting points; the empty weight suffices.

## 6. Canonical count-preserving local contradiction

We specify the ordinary number-conditioned canonical DLR hypothesis used here. For each bounded open box Λ, given the exterior configuration ξ and the local count N=k, the unordered k inside positions have conditional density proportional to

   exp(−β H_Λ(x₁,...,x_k | ξ)),  H_Λ = Σ_{i<j} v(x_i−x_j)
                                         + Σ_i Σ_{y∈ξ} v(x_i−y),       (4)

with respect to symmetrized Lebesgue measure on Λ^k, β∈(0,∞), where the local normalizer is finite positive. A finite common energy normalization independent of the local positions is immaterial. The potential v is measurable radial, valued in R∪{+∞}; assume ∫_{|z|>R}|v(z)| dz<∞ for some R<∞. Stronger stability and usual regularity conditions used to produce such a kernel are allowed but need not be assumed for this impossibility argument. This is the usual local canonical specification with (possibly infinite) hard pair exclusions and ordinary summable-tail pair energy. The proof will actually rule out any specification assigning positive probability to the open legal-position set we construct.

Two preliminary facts ensure no hidden infinite-energy loophole in this class.

(a) The potential must be finite for Lebesgue-almost every displacement vector in the allowed open annuli I and J if (4) realizes the target. Otherwise a measurable set of displacements of positive Lebesgue measure there has v=+∞. Universal positivity of g there and the ordered-pair Campbell formula imply positive expected count of such pairs with both endpoints in a sufficiently large bounded box Λ. But a pair with v=+∞ inside Λ receives conditional weight zero in (4), a contradiction. There is no cancellation by −∞: the values are in R∪{+∞}, there are finitely many inside pairs and bounded-range cross terms, and the tail cross sum is absolutely finite at Lebesgue-almost every local placement by fact (b) below. The same reasoning holds for every local count k; disintegrate over k. Therefore all allowed annuli have finite v almost everywhere. This conclusion does not require positivity on forbidden annuli.

(b) For every 1-separated locally finite exterior configuration ξ and bounded Λ, the tail interaction is absolutely summable at Lebesgue-almost every x∈Λ. Indeed, Tonelli and the change of variable z=x−y give

   ∫_Λ Σ_{y∈ξ} |v(x−y)|1_{|x−y|>R} dx
     = ∫_{|z|>R}|v(z)| # {y∈ξ : y+z∈Λ} dz
     ≤ C_Λ ∫_{|z|>R}|v(z)| dz < ∞,

where C_Λ uniformly bounds the number of 1-separated points in any translate of Λ, by elementary disjoint-ball packing. For the remaining bounded-range interactions there are finitely many exterior points near Λ. If all their separations from inside positions lie in the allowed open intervals, fact (a) and Fubini imply their potentials are finite for almost every such inside placement: preimages of displacement Lebesgue-null sets under x→x−y are null. Similarly internal pair differences avoid all such null sets for Lebesgue-almost every tuple. Thus every open positive-measure set of placements with all internal and cross distances in (1) has finite energy at almost every placement and strictly positive conditional probability in (4). The assertion includes arbitrarily rough finite potentials near allowed distances, and excludes only nonintegrable-tail renormalized situations where this conclusion may not follow.

Now choose Λ from §4, having positive probability of the event A={N_Z(Λ)≥1, B_{b+1}(0) empty}. For a positive-measure collection of conditions (ξ,k) with k≥1 the conditional probability of A is positive. Choose one interior placement realizing A, with all pair distances strictly in I or J and with points in the open Λ; this can be done for almost every such condition since Z globally satisfies this property. Select any one of its k inside points and move it to the origin. All other positions (including exterior) are unchanged. Because the original ball of radius b+1 is empty, the moved point now has distance at least b+1 from every other point, hence no short neighbors. Its move preserves the local count k; the new positions all lie in Λ. Other distances stay in their original allowed intervals. The configuration thus still obeys every pair distance exclusion from g, but violates the obligatory degree requirement.

There is an open product neighborhood of these new inside positions in Λ^k of positive Lebesgue measure, on which all pair distances remain in I or J, and the moved point remains isolated in the short-neighbor graph. To prove openness despite the infinite exterior, retain only the finitely many exterior points within distance b+2 of the bounded Λ. For these finitely many relevant internal/exterior pairs, distances are strictly within open allowed intervals, and a sufficiently small perturbation preserves this. All farther exterior positions have distance >b+2 from every point of Λ and remain allowed. Perturbations can also be small enough to remain inside Λ and keep the moved point at distance >b from all other points. If k=1 no internal pair constraints are needed. Symmetrizing the product neighborhood preserves positive unordered volume.

Facts (a),(b) then imply this open set receives strictly positive probability under the assumed canonical kernel (4), for almost every condition in the positive-measure collection above. Integrating gives positive probability of a point of short degree zero. This contradicts §4, where d≥1 and every point has exactly d short neighbors. Thus no such canonical pair potential realizes the target. Notice that this is a number-preserving *open* local modification, not deletion in a canonical ensemble or a zero-Lebesgue-measure deterministic move used as if it had positive probability.

## 7. Interpretation and limitations

The constructed pair function has an exact local constraint: total expected short neighbors saturates a geometric upper bound, hence every realizing ensemble must contain complete clusters. Pair hard exclusions only prohibit certain separations, and do not prohibit deleting a cluster member or moving a particle to a sufficiently large void while retaining pairwise allowed distances. Ordinary positive-temperature pair Gibbs specifications must assign positive probability to such allowed finite-energy configurations, producing the contradiction. Approximate pair matching, potentials whose parameters diverge with desired accuracy or system size, and zero-temperature ground states are not ruled out. A stable classical integrable-tail pair potential at ordinary positive temperature is ruled out even for canonical local counting, all d, isotropic smooth g, arbitrarily low positive density and short-ranged correlations. The grand-canonical argument has broader tail scope whenever the finite empty weight condition applies.

The original Zhang–Torquato statement does not explicitly restrict the effective potential to integrable tails and its hyperuniform examples motivate long-range interactions. A nonstandard renormalized infinite-volume specification might impose additional global constraints forbidding the open move, or have no empty conditional weight. Such classes require separately specified hypotheses and are not excluded by this theorem. In particular no claim is made that every canonical thermodynamic limit for an arbitrary non-summable interaction obeys (4), or that every Gibbs measure can be treated grand-canonically. The result identifies an exact obstruction in ordinary Gibbs classes and a necessary breakdown of local positivity for any broader pair realization. The source's fully unqualified general conjecture under arbitrary undefined renormalizations is not asserted settled. This is a theoretical mathematical counterexample, not a materials experiment.
