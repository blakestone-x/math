# Tangent-cone limit laws for growing-ball cover times at isolated power-density zeros in arbitrary-dimensional convex bodies

Release note: this copy updates audit/provenance status of the exact original SHA-256 a2a2681570896da49d2a0e66166494c8283e1d91dc8ca3dd001af72f5565c1f7. The mathematical argument is unchanged. Independent review receipts accompany the manuscript.

**Reviewed mathematical manuscript, 25 December 2026; two independent internal mathematical audits passed.** This companion extends the vanishing-density phase of the one-dimensional ORdős95 study (exact 34,577-byte candidate SHA-256 62aab98f1d3d1e3de068dfc6dc1737f2fe08ac9cc6793fe984eda9fc74c4f54c, independently mathematically audited) to all Euclidean dimensions, arbitrary convex domains including corners, and every fixed multiplicity k of required coverage. It supplies an exact non-Gumbel limit law and logarithmic upper-tail constant depending only on the local density exponent, its coefficient, and tangent solid angle. It does not require a regular boundary or a classification of weighted Voronoi critical points. The source ORdős95 explicitly asks about deterministic integer births with general growth and irregular center measures; this establishes a broad specified family, not the unrestricted metric-space problem.

## 1. Model and theorem

Fix integers d,k>=1 and a compact full-dimensional convex body K in R^d. Euclidean closed balls with centers in K cover points of K; the metric is the Euclidean distance restricted to K. Let f be a continuous probability density on K, strictly positive except at finitely many distinct zeros x_1,...,x_J in K, where J>=1. Assume for each zero that as x->x_j through K\{x_j},

    f(x) ~ c_j |x-x_j|^(alpha_j),   c_j>0, alpha_j>0.

The asymptotic is radial in the stated sense without directional dependence. Let g:[0,infinity)->[0,infinity) be finite nondecreasing, g(0)=0, eventually positive, and regularly varying at infinity with index beta>=0. At birth time t_i a ball centered at an independent f-sampled point grows to radius epsilon g(t-t_i) at time t>=t_i. Birth times are either deterministic integers i>=1, or a homogeneous rate-one Poisson process independent of centers. Define T_epsilon,k as the infimum of t for which every point of K belongs to at least k of the balls present at t. For every epsilon>0 the cover time is finite almost surely under either schedule: finitely many centers in a sufficiently fine fixed net suffice if each net-neighborhood has k distinct samples of sufficiently old age. Each relative neighborhood has positive f-probability because K is full-dimensional convex and f strictly positive except finitely many points. Monotone growth ensures the coverage event is nondecreasing in time, without assuming right continuity of g.

Put alpha=max_j alpha_j. Choose t_epsilon->infinity satisfying

    a_epsilon=epsilon g(t_epsilon),   t_epsilon a_epsilon^(d+alpha)->1,   (1)

which exists by asymptotic inversion of the nondecreasing regularly varying t g(t)^(d+alpha) of strictly positive index. In particular a_epsilon->0. For zero x_j let C_j be the closed tangent cone, the closure of {r(x-x_j):r>=0,x in K}. It is full-dimensional and convex, contains the origin, and equals all R^d at interior zeros. At smooth boundary zeros it is a half-space; at arbitrary nonsmooth boundary zeros it may be another convex cone. Write

    v(C)= Leb_d(C intersect B(0,1)) > 0,
    kappa=1+beta(d+alpha).

For a full-dimensional closed convex cone C, define G_{C,alpha,beta,k}(lambda), lambda>0, as the fixed-time probability that all of C is at least k-fold covered by a Poisson process on C x [0,1] of intensity lambda |z|^alpha dz du, with center z at time mark u carrying ball of radius (1-u)^beta. For beta=0 take radius one for u<1 (endpoint u=1 has intensity zero). All radii are bounded and all compact regions are affected by finitely many balls almost surely. Thus all-cone coverage is measurable; equivalently check every closed truncated cone C intersect B(0,R), R a positive integer. For k-fold coverage, finite unions of k-wise intersections of closed balls are closed on each compact window.

**Theorem.** For every s>0, in both birth schedules,

    P(T_epsilon,k/t_epsilon <= s)
      -> product_{j:alpha_j=alpha} G_{C_j,alpha,beta,k}(c_j s^kappa).     (2)

For every such cone and k, G is continuous on (0,infinity), strictly between zero and one there, and tends to zero or one as lambda tends to zero or infinity respectively. Its exact logarithmic upper-tail exponent is

   lim_{lambda->infinity} lambda^(-1) log(1-G_{C,alpha,beta,k}(lambda))
     = - d v(C)/[(d+alpha)(1+beta(d+alpha))].                        (3)

Thus for the limiting random variable T_* in (2),

   lim_{s->infinity} s^(-kappa) log P(T_*>s)
     = - min_{j:alpha_j=alpha}
       c_j d v(C_j)/[(d+alpha) kappa].                              (4)

In particular any fixed multiplicity k gives the same polynomial scale and right-tail logarithmic constant (though the limiting CDF itself depends on k). For d=1, k=1, cone R or half-line, this reduces to the previous result. The theorem does not treat density positive everywhere (a different Gumbel-type scale), infinitely many zeros, directional density asymptotics, nonconvex domain cusps, growing k, or general compact metric spaces.

## 2. Elementary uniform geometry and mesh localization

There is c_K>0 such that for every x in K and all r in (0,r_0],

    |K intersect B(x,r)| >= c_K r^d.                               (5)

Indeed choose a ball B(y,r_*) inside K. Let D=max_{x in K}|x-y|+r_* finite positive. For 0<r<=D, convexity gives (1-r/D)x+(r/D) B(y,r_*) subset K intersect B(x,r), a ball of radius rr_*/D. Its volume proves (5). A similar estimate for any full-dimensional convex cone C holds at every x in C and r>0 with constant v(C), since x+(C intersect B(0,r)) subset C intersect B(x,r), by cone closure under addition.

For a set with the lower volume bound (5), a maximal delta-separated net (finite for compact K, countable locally finite for closed cone C) covers the set by balls of radius delta. Such a net can be constructed by successively adding points from a countable dense sequence when their distance from previously added points exceeds delta; local finiteness follows by packing disjoint ambient balls of radius delta/2. If distances approach exactly delta, closed net balls still suffice by continuity and local finiteness. The number of net points whose distance from a specified point lies in [l delta,(l+1)delta] is at most A_d(1+l)^d, by packing all their disjoint balls in B(point,(l+2)delta). The loose power d suffices and requires no regular boundary.

When a density satisfies f(y)>=c|y-x_j|^(alpha_j) near zero j, (5) yields, for x in that neighborhood but possibly on its boundary and small r such that B(x,r) remains in a slightly larger density neighborhood,

    integral_{K intersect B(x,r)} f(y)dy
      >= C r^(d+alpha_j) (1+|x-x_j|/r)^(alpha_j).                 (6)

To prove this, if |x-x_j|>=2r then all y in the ball have |y-x_j|>=|x-x_j|/2; multiply the power lower bound by (5). If |x-x_j|<2r, choose gamma in (0,1) with ambient volume |B(x_j,gamma r)|<=c_K r^d/2. At least c_K r^d/2 measure in K intersect B(x,r) lies outside that small zero-centered ball, where |y-x_j|>=gamma r. This gives the desired estimate by absorbing the bounded near-zero factor into C. The same proof on a cone with radial power intensity uses v(C) in place of c_K and is valid globally, with no compactness requirement.

At fixed rescaled time s>0 take Poisson births up to s t_epsilon. Using only the early births before s t_epsilon/2, eventual regular variation and monotonicity imply that all these balls have radius at least c_s a_epsilon for small epsilon, where c_s>0 is fixed. Choose a maximal delta a_epsilon-separated net in K with delta small enough that 2delta<c_s. If every net point in a region has at least k early centers within its ball of radius delta a_epsilon, then all K-points within distance delta a_epsilon of those net points are k-fold covered. The counts in each net ball are Poisson with mean (s t_epsilon/2) times its f-mass. Independence between different net balls is not needed for a union bound. For any fixed k and M>=0,

    P(Poisson(M)<k)=e^(-M) sum_{i=0}^{k-1} M^i/i! <= B_k e^(-M/2).  (7)

Here B_k is a fixed finite constant because the polynomial times e^(-M/2) is bounded on [0,infinity).

Take pairwise disjoint small fixed neighborhoods of all zeros, with the density power lower bounds valid on slightly larger neighborhoods. At a net point at distance order l a_epsilon from x_j, the early mean is bounded below by

    C_s t_epsilon a_epsilon^(d+alpha_j) (1+l)^(alpha_j).           (8)

The number of such net points in each distance band is <=C(1+l)^d. By (1), for critical alpha_j=alpha a tail union bound outside scaled radius R is bounded uniformly, for small epsilon, by a constant times

    sum_{l>=cR-O(1)} (1+l)^d exp[-C_s'(1+l)^alpha],                (9)

which tends to zero as R->infinity. At any lower-exponent zero the prefactor t_epsilon a_epsilon^(d+alpha_j) tends to infinity. Then summing all bands l>=0 gives a bound tending to zero by dominated convergence of the analogous exponential series with alpha_j>0. Away from all zero neighborhoods, there is a positive f lower bound even on the small balls; there are O(a_epsilon^-d) net points, and the mean at each is at least C t_epsilon a_epsilon^d, asymptotic to C a_epsilon^-alpha, so all uncovered probabilities there vanish in the union bound. Neighborhood-boundary net balls either lie in the slightly larger density neighborhood or are a fixed positive distance from every zero, covered by these same estimates. For any target point outside the critical zero windows B(x_j,R a_epsilon), nearest net points lie outside B(x_j,(R-delta)a_epsilon), so the cutoff adjustment in (9) applies. Thus

    lim_{R->infinity} limsup_{epsilon->0}
      P(some point outside all critical windows is not k-covered at st_epsilon)
      =0.                                                         (10)

Exactly the same net proof on C with intensity c|z|^alpha dz du and early ages at fixed positive time s yields arbitrarily small failure probability outside B(0,R) as R grows. The proof is uniform when the intensity constant c lies in any compact subset of (0,infinity), and the radius scale is multiplied by a factor in [1/2,2]. This local tail robustness will be used below.

## 3. Tangent-cone convergence and local point process coupling

For a critical zero x_j and a=a_epsilon put D_a=(K-x_j)/a. These compact convex sets lie in C_j, contain 0, and increase as a decreases (since K contains x_j and is convex). Their union over all small a is convex and dense in C_j. Every interior point of C_j lies in the union: choose a small full-dimensional simplex around that point with vertices in int C_j, approximate its vertices by points of the dense convex union sufficiently closely to retain the point in its interior, and use convexity. Hence for almost every z (outside the null convex-cone boundary), 1_{D_a}(z)->1_{C_j}(z). For any fixed R>0 the compact truncations D_a intersect B(0,R) converge in Hausdorff distance to C_j intersect B(0,R). Indeed approximate each point of the latter by points of the increasing dense union, using radial contraction toward 0 if needed to fit in the ball; finite nets of the compact target give uniform convergence. More explicitly points on the sphere can first be contracted by a factor <1, then approximated inside B_R, and letting the contraction tend to one proves density within the truncation. Nestedness gives uniformity over all sufficiently small a.

Under rescaling z=(x-x_j)/a and u=t/t_epsilon, the local Poisson intensity on each fixed bounded center-time window is

    t_epsilon a^d f(x_j+a z) 1_{D_a}(z) dz du.

By the critical radial power asymptotic, (1) and indicator convergence, this converges in L1 on bounded windows to c_j |z|^alpha 1_{C_j}(z) dz du. Indeed off z=0 the asymptotic holds uniformly for 0<|az| sufficiently small with x_j+az in K; compact bounds by a constant times |z|^alpha give domination. The boundary and origin are null. A Poisson common-part coupling on each such window realizes the local processes with identical centers and birth marks as the limiting process with probability tending to one, because the total mass of symmetric intensity differences tends to zero. For finitely many distinct critical zeros choose disjoint center windows in original coordinates for small a, yielding independent limiting processes under the coupling.

At fixed s>0 the prelimit rescaled radius with mark u<s is

    g(t_epsilon(s-u))/g(t_epsilon) -> (s-u)^beta = R_s(u)>0.        (11)

The maximal radii are uniformly bounded at fixed s by the case u=0 and monotonicity. On any fixed finite center-time window containing all relevant marks, the coupling and (11) imply that with probability tending to one all coupled radii lie between (1-delta') R_s(u) and (1+delta')R_s(u), for arbitrary fixed delta'>0. To justify this in probability with varying finite marks, realize one limiting process with law fixed; conditional on its finite configuration all marks u<s almost surely and the asserted convergence follows for each; bounded convergence then yields the probability claim. For beta=0 the limiting radius is one for all such marks, so no problem at u=s, which almost surely is not a mark.

## 4. Avoiding tangency assumptions: radius sandwich with tangent cones

A possible subtlety in dimension d>=2 is that a compact coverage event can change at a degenerate tangency of several spheres; we do not assume a geometric general-position statement ruling all such events out. Instead we use a deterministic radius perturbation valid for any finite configuration, and continuity of a full-cone probability with respect to the intensity.

Fix R>0 and eta in (0,1/2) and consider one critical zero. Work with a bounded center window B(0,R+L_s) where L_s is larger than the maximal radii for all sufficiently small epsilon and also larger than twice the limiting maximal radius. It contains every center relevant for covering either target compact with any of the radii considered below. Under the common-part coupling, radii are within relative error eta/2 from R_s(u) above with probability tending to one. The finite set of limiting coupled marks in this window has strictly positive minimum radius, unless it is empty. On that event of successful coupling:

* If the limiting process with every radius multiplied by (1-eta) k-covers C_j intersect B_R, then the prelimit process k-covers D_a intersect B_R, because D_a subset C_j and actual radii dominate these reduced radii.
* If the prelimit process k-covers D_a intersect B_R, choose for any z in C_j intersect B_R a point w in D_a intersect B_R with distance at most h_a, the Hausdorff error tending to zero. At least k distinct coupled marks cover w; hence for each such mark its distance to z is <=(1+eta/2)R_s(u)+h_a. On the high-probability event h_a <= eta/2 times the smallest radius of these finitely many limiting marks (which tends to probability one, because the limiting minimum is positive whenever there is a mark), these same k marks cover z when all limiting radii are multiplied by (1+eta). Thus enlarged limiting coverage of C_j intersect B_R follows. If the finite window is empty, prelimit compact coverage cannot occur since 0 belongs to D_a.

This proves compact probability sandwich in the limit, with decreased/increased limiting radius factors. It uses no limiting compact coverage-margin continuity assertion. Apply simultaneously to the finitely many critical zeros with their independent processes; the coupling failure probability still tends to zero.

By (10), full prelimit coverage differs from the product-window coverage by vanishing error when first epsilon tends to zero and then R tends to infinity (full prelimit coverage implies all windows covered; converse fails only via outside-window failure). The same exponential mesh localization on the cone from §2 gives convergence of compact coverage events to full-cone events, and arbitrarily small remote failure error. Consequently

    product_j G_{C_j,alpha,beta,k}( c_j s^kappa (1-eta)^(d+alpha))
    <= liminf P(K is k-covered at s t_epsilon)
    <= limsup P(K is k-covered at s t_epsilon)
    <= product_j G_{C_j,alpha,beta,k}( c_j s^kappa (1+eta)^(d+alpha)),   (12)

where products are over critical zeros. Here we used exact spatial/time scaling: u=sv and z=s^beta (1±eta) w transforms original limiting intensity c_j|z|^alpha dzdu to c_j s^(1+beta(d+alpha))(1±eta)^(d+alpha)|w|^alpha dwdv, and the ball radii after scaling are (1-v)^beta. Cones are invariant under positive dilation. This is also the reason no regularity of the cone boundary beyond convexity is needed.

## 5. Continuity, positivity, and deterministic time transfer

For any fixed full-dimensional closed convex cone, G(lambda) is continuous for lambda>0. On a compact target B_R, centers relevant lie in B_{R+1}, and Poisson processes with parameter lambda,lambda' on this bounded window can be coupled to coincide except with probability <= |lambda-lambda'| integral_{B_{R+1} intersect C}|z|^alpha dz. With identical center-time marks the coverage event is identical, requiring no tangency argument. Thus compact coverage probability is continuous in lambda. The tail localization on C established in §2 gives uniform remote failure bound over any compact positive range of lambda, so full-cone coverage probability is a uniform limit on compact positive lambda intervals of continuous functions. It is continuous. Letting eta->0 in (12) now gives exact Poisson fixed-time probability limit (2).

For properness and nondegeneracy, the number of balls covering origin is a Poisson variable with finite positive mean proportional to lambda. Origin undercoverage probability is positive at every finite lambda and tends to one as lambda->0; thus G<1 and G->0 at the lower endpoint. Conversely choose a maximal delta-separated net on C with delta so small that delta+delta/4 <2^(-beta). Use only centers with u<=1/2 in the **disjoint** net balls B(y,delta/4) intersect C. Requiring at least k such centers at every net point suffices for full k-fold coverage. The count events are independent (ball interiors disjoint, boundaries have zero intensity) and each has positive probability. By (6) on a cone and (7), their failure probabilities have a finite sum over the countable net, using the polynomial shell count. Therefore the infinite product of success probabilities is strictly positive (finite initial factors positive; logarithms summable in the tail), giving G(lambda)>0. As lambda->infinity the union bound over this same net tends to zero by dominated convergence of the exponentially summable series for lambda>=1; this proves G->1. Thus product in (2) is a continuous proper CDF in s>0 with correct limits at 0 and infinity.

For the deterministic schedule use the same iid sequence of centers in both processes, and let Poisson birth times P_i=E_1+...+E_i for independent rate-one exponential waiting times. For deterministic h->infinity, Kolmogorov maximal inequality gives

    P(max_{i<=ceil(2h)} |P_i-i| > sqrt(h)log h) ->0.               (13)

Set h=(s+2)t_epsilon, d_h=sqrt(h)log h=o(t_epsilon). At times t=s t_epsilon and t±d_h<h, every relevant index in either schedule is <=ceil(2h) on that event (in particular P_ceil(2h)>=2h-d_h>h). For each matched ball index its age in the Poisson process at t-d_h is <= its age in the deterministic process at t, which is <= its age in the Poisson process at t+d_h; absence of an unborn ball is included. Monotone growth gives pointwise inclusion in the corresponding increasing-age ball sets, preserving all k multiplicities because distinct indices remain distinct. Thus deterministic fixed-time coverage lies between the two Poisson coverage events. Use fixed times s±delta in rescaled units and continuity of the limiting CDF to transfer (2). The original cover time is an infimum that need not be attained when g is discontinuous. For any monotone fixed-time coverage event, coverage at time t implies infimum <=t, and infimum <=t implies coverage at every time >t (finite eventual coverage ensured). The same neighboring-time sandwich proves the claimed limit for the actual infimum in both schedules.

## 6. Exact right-tail coefficient for arbitrary convex cones and fixed k

In the fixed-age cone process, the number of balls containing x is Poisson with mean lambda K_C(x), where

    K_C(x)=integral_0^1 integral_{C intersect B(x,(1-u)^beta)} |z|^alpha dzdu.

We prove K_C(x)>=K_C(0) for all x in C, without assuming the cone acute. For any r>0, x+(C intersect B(0,r)) subset C intersect B(x,r), since x+C subset C. Hence |C intersect B(x,r)| >= |C intersect B(0,r)|. Among measurable subsets E of C with volume at least |C intersect B(0,r)|, the radial increasing weighted mass integral_E |z|^alpha dz is minimized by C intersect B(0,r). To verify this directly, write S=C intersect B_r; when |E|>=|S|, |E\S|>=|S\E| and the weight is >=r^alpha on E\S, <=r^alpha on S\E. Subtracting the corresponding integrals gives the desired inequality, with all regions here bounded. Consequently origin minimizes weighted intensity at each radius and hence when integrating ages. Cone radial scaling gives

    integral_{C intersect B(0,r)} |z|^alpha dz
      = d v(C) r^(d+alpha)/(d+alpha),

by integrating the volume derivative d v(C) l^(d-1) against l^alpha. Therefore

    K_C(0)=d v(C)/[(d+alpha)(1+beta(d+alpha))] =: K_* >0.          (14)

Origin zero-count probability exp(-lambda K_*) is a lower bound on failure, for every k>=1. For the matching upper exponential bound, fix eta>0 small (eta<2^(-beta)/2 suffices) and take a maximal eta-separated cone net. Use reduced radii r_eta(u)=max((1-u)^beta-eta,0), excluding zero-radius marks which can cover a specified net point only with probability zero. Requiring every net point at least k-fold covered by reduced radii suffices for complete k-fold coverage with original radii, because each target lies within eta of a net point and the k centers covering it after shrink all also cover that target. Define K_{C,eta}(x) as the same intensity coefficient with reduced radii. The minimum is still attained at origin by the preceding radial argument. Its value K_{*,eta} rises to K_* as eta decreases to zero by monotone convergence. At large |x| the early u<=1/2 reduced radii are bounded below by a fixed positive radius and cone geometry (5) ensures volume uniformly positive; the weighted intensity there is at least A_eta |x|^alpha. Thus K_{C,eta}(x) tends to infinity at a power along all cone directions.

For Poisson mean M, undercoverage probability e^-M sum_{i=0}^{k-1} M^i/i!. At any fixed xi in (0,1), the polynomial is <=B_{k,xi}e^(xi M), so the failure probability is bounded by

    B_{k,xi} sum_{net x} exp[-(1-xi)lambda K_{C,eta}(x)].

Take fixed large cutoff R such that A_eta |x|^alpha >= K_{*,eta}+1+(A_eta/2)|x|^alpha for all |x|>=R. For lambda>=1 the far sum is bounded by a finite constant (polynomial net shell count versus exponential power) times exp[-(1-xi)lambda(K_{*,eta}+1)], while finitely many near points contribute at most a constant times exp[-(1-xi)lambda K_{*,eta}]. Therefore limsup lambda^-1 log failure <= -(1-xi)K_{*,eta}. Let xi->0 and eta->0; combine with origin lower bound to prove (3). For finite product CDF, union failure bounded below by the largest failure and above by their sum, giving (4) exactly. Tail exponent is independent of k, though prefactors may depend on it; no exact multiplicative tail asymptotic is claimed.

## 7. Prior and comparison

* [ORdős95](https://ordos-problems.github.io/problems/random-growing-balls-cover-time.html) directly asks for specified asymptotic laws for deterministic integer births, with geometric families including manifolds, intervals, irregular densities and general monotone growth. The present scope is the Euclidean convex-body class with finite isolated radial power zeros, not a complete general problem resolution.
* David J. Aldous, Covering a compact space by fixed-radius or growing random balls, ALEA 19 (2022), 755–767, [arXiv:2101.12671](https://arxiv.org/abs/2101.12671), gives weak concentration for Poisson linear growth, not the present polynomial-scale law. Chiu–Yin (2000), DOI 10.1239/aap/1013540234, studies homogeneous-in-space time-inhomogeneous linear Poisson completion laws; its actual dx lambda(t)dt model and result are prior.
* Mathew D. Penrose, Random Euclidean coverage from within, [arXiv:2101.06306](https://arxiv.org/abs/2101.06306), and Penrose–Higgs, Random coverage from within with variable radii, and Johnson–Mehl cover times, [arXiv:2405.17687v3](https://arxiv.org/abs/2405.17687v3), are prior for homogeneous sharp coverage and Poisson linear growth including boundary effects and general coverage machinery. The nonuniform positive-density first-order bounds and standard mesh arguments must not be claimed as new. The explicitly isolated zero regime means the scaling is different and rare bottleneck cones replace boundary-dominant logarithmic extreme values. The manifold-with-boundary coverage paper [arXiv:2509.19278](https://arxiv.org/abs/2509.19278) likewise gives homogeneous sharp laws and nonuniform strong laws. The current work's cone proof includes corners and all fixed k, but does not supplant their positive-density theorems.
* Classical one-dimensional fixed-arc nonuniform minima and zero-density laws of Hall (1984), Hüsler (1988), and variable-size uniform arc work Siegel–Holst (1982) are credited in the previous study, as are Janson/Hall general random covering methods.
* The present extension uses the previous one's localization and Poisson-time transfer, but in arbitrary convex domains and dimensions the tangent-cone local intensity limit, compact radius perturbation avoiding nongeneric tangencies, and exact cone radial-minimization argument give the complete result. No first maximal-spacing or general mesh theorem is claimed.
* Initial conventional primary-source searches for isolated power-zero multidimensional random-ball coverage/bottleneck/tangent-cone laws and indexed WRS search phrases found no exact match. Direct WRS catalog screening remains requested, and full old static-coverage sources may be unavailable. Two independent internal mathematical audits passed; supplemental source-URL screening identified four adjacent He WRS papers on optimized mean coverage and net tests, credited in the separate prior delta. Definitive priority remains pending. No external peer review, Lean proof, or human acceptance asserted.
