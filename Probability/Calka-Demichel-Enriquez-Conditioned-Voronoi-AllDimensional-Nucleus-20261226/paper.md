# All-dimensional Poisson–Voronoi nucleus conditioned on covering a convex body: nonlinear flower center, exact prefactor and Gaussian correction

Mathematical companion to the Yankelevsky–Bruckstein diameter-ball center theorem, independently derived, December 26, 2026. Two independent internal cold mathematical and source audits passed. No first priority or external acceptance claim.

## 1. Primary problem and prior

P. Calka, Y. Demichel, N. Enriquez, *The Poisson-Voronoi cell around an isolated nucleus*, arXiv:1612.03029v1 (2016), https://arxiv.org/pdf/1612.03029#page=43, §7 p43 specifically expects their Proposition5.1 (planar conditional nucleus Gaussian) to have a higher-dimensional analogue, suggesting a Steiner replacement vector (discussed below). The final published version *Large planar Poisson–Voronoi cells containing a given convex body*, Annales Henri Lebesgue 4 (2021)711–757, DOI10.5802/ahl.86, https://www.numdam.org/item/10.5802/ahl.86.pdf#page=34, Prop5.1–5.2 p744–746 gives global planar flower minimizer, exact conditional environment, and rescaled conditional nucleus N(0,(4π)^−1 I). The explicit higher-dimensional nucleus question is in the earlier preprint §7, not asserted as a retained numbered conjecture in the final paper; other shape asymptotics and defect quantities in their higher-dimensional discussion are not addressed here. Their Mecke–Slivnyak argument and planar Gaussian law are prior. Their published Prop5.1 also independently gives the planar minimum flower area characterization. Yankelevsky–Bruckstein arXiv1312.0233v2, DOI10.1016/j.comgeo.2015.10.006, gives equivalent planar diameter-ball volume optimum and conjectures Steiner remains optimal in all d. Earlier Elekes (1986) convex coverage, Milman–Milman–Rotem arXiv1812.08709 Def3/Thm4 radial support and flower union are explicitly credited. The companion all-dimensional flower center theorem gives correct unique nonlinear minimizer and counterexamples to YB in every d≥3; below we recall/prove what this stochastic extension needs without assuming smoothness of K.

Targeted current exact-ID, title, equivalent nucleus/flower minimum Gaussian and high-dimensional conditional Voronoi cells searches, same authors' current institution publication lists (Calka https://lmrs.univ-rouen.fr/en/persopage/publications-de-pierre-calka, Enriquez https://www.imo.universite-paris-saclay.fr/~nathanael.enriquez/, Demichel https://sites.google.com/view/yanndemichel/recherche/publications), indexed aiXiv/Hexagon/mathdiscoveries queries found the original 2016 and final 2021 planar source and adjacent other types of Voronoi conditioning (typical cell, empty half-plane, extremal radii), no exact higher-dimensional conditional nucleus result. Live repo exact original ID 1612.03029, final DOI10.5802/ahl.86, and Calka Demichel Enriquez flower queries returned zero hits. Generic Voronoi nucleus/body query returns distinct previous typical-cell small-volume and maximal-characteristic-radii work, not this prescribed full dimensional K conditioning. Direct specialized coverage incomplete. Priority provisional; classical Laplace method not claimed new. The proposed contribution is the correct exact all-dimensional conditional-nucleus law and rate/prefactor for the specific source question, with first correction and full conditional environment, not a new general asymptotic integration method.

## 2. Statement

Let K⊂R^d be compact convex with nonempty interior, d≥2. Poisson point process Π_λ has intensity λ Lebesgue on whole R^d, and C_x is the closed Voronoi cell of each atom x. Define S_λ={some cell contains K}, and let Z_λ be its nucleus on S_λ. At most one cell contains K since distinct cell intersections lie in a hyperplane, so S_λ specifies Z_λ uniquely.

Write σ uniform probability on unit sphere and κ_d unit ball volume. Let the flower at x be

    F_K(x) = union_{p∈K} B((p+x)/2, |p−x|/2),

and put W(x)=|F_K(x)|, Ψ(x)=2^d W(x). Then

    W(x)=κ_d ∫ (h_K(u)−x·u)_+^d dσ(u).

Its unique minimizer x_* lies in int K and is the unique interior solution of

    ∫ u (h_K(u)−x_*·u)^{d−1} dσ(u)=0.

Denote Ψ_*=Ψ(x_*), A=∇²Ψ(x_*), Σ=A^−1, and T=∇³Ψ(x_*) (T=0 if d=2). Then A is positive definite, explicitly

    A=2^d κ_d d(d−1)∫ uu^T (h_K(u)−x_*·u)^{d−2} dσ(u).       (1)

For every λ>0 the exact law of Z_λ given S_λ has density proportional to exp(−λΨ(x)); conditional on this x the remaining point process is an independent PPP with intensity λ on the complement of x+2(F_K(x)−x). As λ→∞,

    P(S_λ) = (2π)^{d/2} λ^{1−d/2} (det A)^−1/2 exp(−λΨ_*) [1+O_K(λ^−1)],

    sqrt(λ)(Z_λ−x_*) | S_λ ⇒ N(0,Σ)

with every positive absolute and mixed polynomial moment converging, and total variation error O_K(λ^-1/2). More precisely, writing f_λ for the density of sqrtλ(Z_λ−x_*) conditional on S_λ and φ_A for the Gaussian N(0,A^−1) density, for every fixed m≥0,

    ∫ (1+|y|^m)|f_λ(y)−φ_A(y)[1−λ^−1/2 T[y,y,y]/6]|dy
                  = O_{K,m}(λ^−1).                             (2)

Here T is symmetric trilinear with

    T[v,w,z]=−2^d κ_d d(d−1)(d−2)
          ∫(v·u)(w·u)(z·u)(h_K(u)−x_*·u)^{d−3}dσ(u)           (3)

for d≥3. In particular define b_j=Σ_{k,l} T_{jkl}Σ_{kl}; then

    E[Z_λ|S_λ]=x_*−(1/(2λ))Σ b + O_K(λ^-3/2),
    Cov(Z_λ|S_λ)=Σ/λ+O_K(λ^-2).

For d=2 we recover prior x_*=Steiner and A=4πI, and for d≥3 generally x_* is not Steiner. Formula holds all full-dimensional convex K including nonsmooth and polytopal bodies, no surface curvature implicit.

## 3. Exact conditional law

For each x∈R^d place an additional nucleus at x independently of Π_λ. Its closed Voronoi cell contains K iff no point y∈Π_λ is strictly closer to some p∈K than x is, equivalently no y lies in the union of open balls B°(p,|p−x|). This union equals the open radial part 0<r<2(h_K(u)−x·u)_+ as seen by writing y=x+ru; squared-distance comparison gives r<2(p−x)·u, and maximum attained by compact K. Thus its closure up to null points is x+2(F_K(x)−x), since each expanded diameter ball center becomes p, radius |p−x|. Its excluded boundary is null in Lebesgue by radial integration (one outer radius per ray plus x), including anchors outside K and directions of zero radial length. Consequently void probability is exp(−λΨ(x)), and remaining process conditional on the void is PPP of intensity λ restricted to its complement. All sets are Borel by radial formula and continuous support; parameters can be used in Mecke integrals.

For any nonnegative measurable test g(x,ω), Mecke–Slivnyak and uniqueness of covering cell yield

    E[1_{S_λ} g(Z_λ,Π_λ\{Z_λ})]
      = λ ∫ E[1_{Π_λ∩(x+2(F_K(x)−x))=∅} g(x,Π_λ)] dx
      = λ ∫ exp(−λΨ(x)) E[g(x,Π_{λ,x})] dx,

where Π_{λ,x} is PPP on the complement. The change from strict open forbidden region to closed union is immaterial for each deterministic x and hence for Mecke. In particular

    P(S_λ)=λ∫ exp(−λΨ(x))dx.

Integrability follows by the single-petal lower bound Ψ(x)≥κ_d |x−p|^d for any fixed p∈K. Positivity follows since Ψ finite everywhere. This establishes exact conditional environment and anchor distribution at every λ. It is the direct d-dimensional form of the source's planar Prop5.2; method prior. Distinct nuclei cannot both contain K because equality of distances across their intersection would put all K in a hyperplane.

## 4. Convexity, interior center, quantitative global curvature

The ray from x in direction u has diameter-ball length ((p−x)·u)_+ by expanding squared distance; thus h_K(u)−x·u positive-part gives W via polar integration. As scalar t_+^d convex and strictly Jensen for unequal inputs at least one positive, W strictly convex: distinct anchors give differing inputs except on a great subsphere, and each anchor has open positive support directions from any distinct p∈K. Continuity obvious by bounded supports/local domination; coercive by single petal. Existence and uniqueness. Differentiating t_+^d C¹,

    ∇W(x)=−κ_d d∫u(h_K(u)−x·u)_+^{d−1}dσ(u).

For any x outside or on boundary of K there is unit n such that (K−x)·n≤0. Reflect directions with u·n>0 into other hemisphere by R_nu=u−2(u·n)n. Then support h_{K−x}(R_nu)≥h_{K−x}(u) and strict positive-part inequality at u=n (h(n)≤0,h(−n)>0 full dimension). Pair the gradient dot n on hemispheres: integrand proportional to (u·n)(h(R_nu)_+^{d−1}−h(u)_+^{d−1}) positive on open subset, nonnegative everywhere. Thus ∇W(x)·n>0, not minimum. The interior minimizer has strictly positive support all u; gradient equation is exactly stated, with unique root via strict convexity. Translation and positive scaling of K translate and scale x_* (directly from gradient or geometric objective). If d=2, E[uu^T]=I/d gives x_*=2 E[u h_K(u)], the Steiner point. In d≥3 the earlier YB companion proves explicit counterexamples using smooth perturbations P2+P3 and transfers to finite polytopes. The stochastic proof does not need those examples.

Quantitative global strong convexity is particularly simple. If K contains some ball of radius r>0 (of any center), its width h(u)+h(−u)≥2r. Put a=h(u)−x·u,b=h(−u)+x·u. For d≥3, scalar power q=d−2≥1, so (a_+)^q+(b_+)^q≥2r^q by convexity and a+b≥2r. Globally W is C² for d≥3, differentiation dominated on compact anchor sets; antipodal pairing yields

    ∇²W(x)=κ_d d(d−1) ∫ uu^T (a_+)^{d−2}dσ(u)
            ⪰ κ_d (d−1) r^{d−2}I

uniform in x. For d=2, scalar t_+² has derivative Lipschitz and second derivative 2 1{t>0} almost everywhere; along any line, for each u with nonzero directional inner product, derivative formula holds outside at most one point, and Fubini yields second directional derivative a.e. Antipodal a+b>0 ensures at least one >0, giving second directional derivative at least 2κ_2 × (1/2)E[(u·v)^2]=κ_2 |v|²/2. Integrating along the line proves global strong convexity for d=2 also. Thus there exists c_K>0, depending only on d and an inradius, such that for every x,

    Ψ(x)−Ψ_* ≥ c_K |x−x_*|².                             (4)

Near x_* support uniformly positive (inscribed radius around x_*), W and Ψ are polynomials in x of degree ≤d; no differentiability of h_K in u is needed. Equations (1),(3) follow by ordinary derivatives, and A>0 by (4) or explicit integral. 

## 5. Gaussian and exact first correction

Let y=√λ(x−x_*). Set L_λ(y)=λ[Ψ(x_*+y/√λ)−Ψ_*], Q(y)=.5 y^T A y. By (4) both L_λ and Q bounded below by c_K|y|² (decrease c as needed) for every y. Choose fixed δ>0 so Ψ polynomial on |x−x_*|≤δ and its third/fourth derivatives bounded there (d≤3 fourth zero). For |y|≤δ√λ, Taylor gives

    L_λ(y)=Q(y)+λ^−1/2 T[y³]/6 + R_λ(y),
    |R_λ(y)|≤C_K λ^−1 |y|^4,
    |L_λ(y)−Q(y)|≤C'_K λ^−1/2 |y|³.

The last bound absorbs the quartic term by |y|≤δ√λ. For real a,b, expansion of e^-a around b with integral remainder yields

    |e^-a−e^-b+(a−b)e^-b|≤(a−b)²/2 exp(−min(a,b)).

So, on that ball,

    |e^-L_λ−e^-Q[1−λ^−1/2 T[y³]/6]|
         ≤C_K λ^−1(|y|^4+|y|^6) e^(-c_K |y|²).

Off the ball, each term in the absolute difference is bounded by [2+Cλ^−1/2 |y|³]exp(−c_K|y|²), by global (4); any weighted L¹ tail over |y|>δ√λ is exponentially small in λ. Integrate with any fixed (1+|y|^m) to get weighted L¹ error O(λ^−1). The odd cubic correction integrates to zero on whole space; thus

    ∫ e^-L_λ dy = ∫e^-Q dy+O_K(λ^-1)
                =(2π)^{d/2}(det A)^−1/2 [1+O_K(λ^-1)].

Change variables in exact event probability to obtain asserted prefactor λ^{1−d/2}, with no further combinatorial multiplier. Normalization of e^-L_λ by its integral, using uniform weighted integrability of e^-Q times cubic, gives (2). Hence convergence in TV, all polynomial/absolute moments, rate O(λ^-1/2). For the mean, centered Gaussian odd means zero and the correction contributes −λ^-1/2 E[Y T(Y³)]/6 to E y. Wick's fourth moment formula gives E[Y_i T(Y³)]=3 ∑_{j,k,l} Σ_{ij}T_{jkl}Σ_{kl}=3(Σ b)_i. Divide by √λ to obtain exact first mean correction plus O(λ^-3/2). Second moment correction odd hence O(λ^-1) in y-scale; after adjusting mean squared and scaling gives covariance Σ/λ+O(λ^-2). No smoothness of K boundary, because local dependence on anchor polynomial. 

For d=2, inside K W(x)=W(x_*)+κ_2|x−x_*|²/2, Ψ=4W, A=4πI; T=0. Recovers CDE exact planar conditional Gaussian limit. In d>2 A depends on K, generally anisotropic. For ball K=B_R+z, x_*=z and A=2^d κ_d(d−1)R^{d−2}I, as a direct check.

## 6. The preprint's suggested higher-dimensional point

CDE 2016 §7 p43 suggests vector std(K)=(dκ_d)^−1∫_{S^{d−1}} p_o(K,u)^{d−1}u dσ_d(u), where σ_d unnormalized surface area and p_o is support relative to o. Literally this is E[u h_{K-o}^{d−1}] using our probability measure. It has degree d−1 homogeneity in K−o (not one when d≠2), and not translation covariance if o fixed. Even within bodies containing the origin, for ball B_R translated by small z, first derivative of this expression in z at z=0 is (d−1)R^{d−2} I/d, whereas actual center is exactly z. Choose R>0 not satisfying this coefficient=1. For d≥3 discrepancy at every sufficiently small nonzero translation z, with |z|<R. This establishes the literal proposed formula cannot be correct as a center. It appears in preprint's discussion and is not claimed a published erratum. It is natural that the correct condition from the gradient uses support relative to the unknown center and sets the integral to zero, rather than giving the integral at an arbitrary origin as a vector. Our theorem supplies this rigorous corrected translation-equivariant higher-dimensional analogue of the nucleus limit, not a solution of all the authors' volume/perimeter/facet asymptotic questions. Explicit near-sphere finite-polytopal counterexamples to ordinary Steiner are in the companion. No physical or numerical evidence required.