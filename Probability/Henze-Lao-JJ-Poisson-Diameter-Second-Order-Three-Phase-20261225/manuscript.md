# Heavy-tailed Poisson diameters: exact three-phase right-tail correction and sharp angular extrema

Reviewed research manuscript, 25 December 2026. Two independent internal mathematical cold reviews passed frozen source SHA256 5ced1a5b32620212994209f874cbf3ec57392eb45494402abd9486eba2baaae0 (24,377 bytes): Director (director-review.md) and Taranenko2 (independent-review.md). No human-expert acceptance or Lean verification claimed. Mathematical statements and proofs are unchanged.

## 1. Source, prior, and statement

Henze and Lao, *The limit distribution of the largest interpoint distance for power-tailed spherically decomposable distributions and their affine images* (2010), Theorem 2.1 and Eq.(2.6), obtained the Poisson-cloud limit for independently decomposable radii and angles, including arbitrary angular laws. Their §3, Eqs.(3.1)–(3.3), gives elementary extremal bounds and an exact antipodal mixture, and asks about angular maximization. See https://stoch.math.kit.edu/downloads/Henze/henze_lao_2010_maxinterpoint.pdf. Jammalamadaka and Janson, Ann. Appl. Probab. 25 (2015), 3571–3591, DOI 10.1214/14-AAP1082, arXiv:1211.0822v2, Theorem 5.3 and the paragraph after its proof (PDF pp. 18–19), gave the same spherical heavy-tailed diameter limit and asked for a more explicit description of its distribution. Section 5.5 raises other norms. See https://arxiv.org/pdf/1211.0822v2.

**Exact prior, not claimed here:** Zixuan He, *Heavy-tailed Poisson diameters: explicit spherical laws and angular comparison*, WRS-P006459-v1 (December 10, 2026), https://worldresearchstate.com/research/papers/WRS-P006459/v/1/, independently screens as an exact earlier answer to the spherical explicit-law question, with a convergent annular Poisson series, controlled truncation error, the spherical small-threshold logarithmic law (and quantitative remainder), and a disproof of spherical stochastic maximality by an antipodal comparison for sufficiently small thresholds. Those results are expressly credited, not claimed as new. His statement reports the leading right tail of the Poisson diameter, but the exact checked summary and full-text search did not indicate the second-order three-regime expansion below; his angular comparison does not assert comparison at all thresholds. Our contribution is the precise positive right-tail excess over the largest radius, and its sharp Euclidean angular comparison for every tail index. A short elementary arbitrary-norm/angular extension of the small-threshold logarithmic rate is included, with explicit credit to the already established spherical result. No claim about a new closed-form spherical CDF is made.

Let E be a finite-dimensional real normed vector space of dimension d≥1, with norm ||·||, S its unit sphere, and σ a Borel probability measure on S. Unless stated otherwise, no density or nondegeneracy assumption on σ is made. It can be supported in a proper subspace. Fix α>0. Define the homogeneous measure

    ν(dr,du)=α r^(−α−1) dr σ(du),    y=ru, r>0, u∈S,

and let Π be a Poisson point process of intensity ν on E\{0}. Its points are almost surely bounded, finite away from 0, and accumulate at 0. Define

    R=sup_{y∈Π}||y||,
    D=sup_{y,z∈Π}||y−z||.

Including 0 in the support closure makes no difference to D. We have R≤D≤2R, and P(R≤x)=exp(−x^−α) for x>0. The right-tail excess is

    Δ(x)=P(D>x)−P(R>x)=P(D>x,R≤x).

Write the one-sided directional derivative of the norm at e∈S as

    h_e(v)=lim_{s↓0}(||e+sv||−1)/s,

which exists by convexity, satisfies |h_e(v)|≤||v||, and is positively homogeneous in v. It is also the support function of the subdifferential of the norm at e. Define

    C(e)=∫_S [(h_e(−u))_+]^α σ(du).

The function is Borel, because directional derivatives are limits of continuous difference quotients. In particular 0≤C(e)≤1. For 0<α<1 define

    I=∫∫ 1{||y||≤1, ||z||≤1, ||y−z||>1} ν(dy)ν(dz).

**Theorem 1 (right-tail phase diagram).** For every such norm and angular law,

    lim_{x→∞} x^(2α) Δ(x) = I/2,                       0<α<1,       (1)
    lim_{x→∞} x² Δ(x)/log x = ∫_S C(e)σ(de),          α=1,         (2)
    lim_{x→∞} x^(α+1) Δ(x)
        = α Γ(1−1/α) ∫_S C(e)^(1/α) σ(de),            α>1.         (3)

The integral I is finite in (1). These are limits, with potentially zero coefficients for arbitrary angular laws. If σ is centrally symmetric, every displayed coefficient is strictly positive, hence the limits yield exact asymptotic equivalents. For example in Euclidean dimension d with σ uniform on the sphere,

    C(e)=Γ(d/2) Γ((α+1)/2)/(2√π Γ((d+α)/2))

for all e. In the critical case α=1 the correction is genuinely logarithmic; the power of x also changes across α=1. In particular no single two-large-point correction describes all indices.

**Theorem 2 (sharp Euclidean angular coefficient).** In Euclidean space, among all centrally symmetric angular probability laws, the coefficient in Theorem 1 is maximized by a symmetric two-point law supported at opposite unit vectors. Equality holds only for such a law (allowing choice of axis). Thus, for each fixed α>0, in any d≥2, the antipodal law has a strictly larger right tail of D than the uniform spherical law for all sufficiently large x. More generally it is strictly larger eventually than that of every centrally symmetric non-antipodal law. Together with He’s earlier strict comparison in the same direction of CDFs at sufficiently small thresholds, this gives the strict endpoint comparison at both ends, not a full stochastic-order claim. The new angular result is only this sharp second-order right-tail coefficient.

For 0<α<1 the antipodal maximum coefficient in (1) is

    α/4 ∫_0^1 t^(−α−1)[(1+t)^(2α)−1]dt.

For α=1 the maximum coefficient in (2) is 1/2. For α>1 the maximum in (3) is α Γ(1−1/α) 2^(−1/α).

**Proposition 3 (small diameter in arbitrary norm).** For general σ, let

    c_* = inf{ν(E\K): K compact convex, 0∈K, diam(K)≤1}.

Then 1≤c_*≤2^α and

    lim_{x↓0} x^α log P(D≤x)=−c_*.

If σ is centrally symmetric, c_*=2^α. The sphere/uniform Euclidean case is exact prior; the point here is a short norm and angular measure extension, including arbitrary symmetric singular measures and a variational rate for nonsymmetric laws. We do not claim the quantitative spherical remainder or concentration result as new.

## 2. Elementary bounds and conventions

The measure of {||y||>r} is r^−α. Consequently almost surely R∈(0,∞), its maximizer is unique because the radial intensity has a density, and there are infinitely many points with radii approaching zero. The largest radius and its direction have joint density-measure

    α r^(−α−1)e^(−r^−α) dr σ(de).

Given the largest point r e, the remaining points form an independent Poisson process with intensity ν restricted to ||y||<r. This usual decomposition follows either from the PPP radial clock and independent marks or by the Mecke formula with the event no other point outside radius r. It is valid for atomic angular laws, since ties in radii have probability zero. All probability events below are measurable via finite truncations of the point configuration away from zero; D is the increasing limit of finite diameters if one includes 0.

The positive excess Δ(x) is zero unless the largest radius is between x/2 and x. A preliminary decomposition for α≥1 is

    Δ(x)=J(x)+O(x^−2α),                                  (4)
    J(x)=P(R≤x, some pair involving the largest point has distance>x).

Indeed if D>x but no pair with largest point has distance>x, there exist two non-largest points with distance>x. One of them must have radius>x/2, so the largest radius and another distinct radius are >x/2. Their count is Poisson with mean 2^α x^−α. The probability of two or more is O(x^−2α). The estimate is valid for all α, but we will not use it as negligible in α<1, where pairs of comparable radii are the leading correction. No independence assumption between pairs is made.

## 3. Proof of Theorem 1 when 0<α<1

Scale all points by x^−1, which gives a Poisson process of intensity λν with λ=x^−α. In this scaled process Δ(x) is the event no radius exceeds one and some pair has distance greater than one. It is enough to prove as λ↓0 that this event has probability (I/2)λ²+o(λ²).

For fixed ε∈(0,1/2), keep only points with radii in (ε,1]. Their total intensity is λ(ε^−α−1), a finite O_ε(λ). The probability that exactly two such points occur and satisfy the pair constraint is

    e^(−λ(ε^−α−1)) (λ²/2) I_ε,

where I_ε is the double integral I restricted to both radii >ε. The probability of three or more of these points is O_ε(λ³). The restriction of no radius>1 contributes the independent factor e^−λ. Thus the probability of the event caused by two retained points is (λ²/2)I_ε+O_ε(λ³).

The difference from the full event requires a pair with one radius at most ε. Then the largest radius r belongs to (1−ε,1], and some other point has radius strictly greater than 1−r. The bound remains true even if the other point is not part of the witnessing pair: the smaller point in that pair has radius >1−radius(larger point)≥1−r. Condition on r and use the Poisson intensity λ(1−r)^−α as an upper bound for the expected number of other points with radius exceeding 1−r. The density of r is αλr^(−α−1)exp(−λr^−α), at most a constant times λ on [1−ε,1]. Hence the probability of this difference is at most

    C_α λ² ∫_0^ε v^−α dv
      = C_α λ² ε^(1−α)/(1−α).                            (5)

No count of infinitely many tiny points occurs without their required positive radius threshold. The single boundary r=1 has zero probability.

Finally I is finite: in its domain at least one radius exceeds 1/2. By symmetry it is enough to bound one radius r∈(1/2,1), while the other must exceed 1−r, by the triangle inequality. This gives an upper bound for I of 2α∫_{1/2}^1 r^(−α−1)(1−r)^−α dr, which is finite exactly for the range α<1 under consideration. Thus I_ε↑I as ε↓0. Divide the truncated approximation and (5) by λ², first send λ↓0 and then ε↓0. This proves (1).

If σ is centrally symmetric, there is positive probability that two independent directions are in small opposite neighborhoods of a support point e and −e. For suitably large radii both still less than one their difference has norm>1 by continuity. This product set has positive ν⊗ν measure, so I>0.

## 4. Proof of Theorem 1 when α≥1

Write u=x−r for the gap between x and the largest radius, using u for a scalar in this section and v for directions. For 0<u<x/2, define

    Λ(e,r,u) =
      ν{ y: ||y||<r, ||r e−y||>r+u }.

The set counted lies outside radius u by the triangle inequality, so

    0≤Λ(e,r,u)≤u^−α.

Using §2 and the Poisson probability of at least one point in this set gives the exact expression

    J(x)=∫_S ∫_0^{x/2}
       α(x−u)^(−α−1) exp(−(x−u)^−α)
       [1−exp(−Λ(e,x−u,u))] du σ(de).                    (6)

We first identify the fixed-gap limit as r→∞. For every fixed y, by the norm derivative at e,

    ||r e−y||−r = r(||e−y/r||−1) → h_e(−y).

For any u>0, the boundary {h_e(−y)=u} has ν-measure zero. To see this write y=s v, so h_e(−y)=s h_e(−v), and condition on v. If h_e(−v)≤0 the boundary is empty; otherwise it is a single radial value, of zero radial measure. Since ν{||y||>u}=u^−α<∞, dominated convergence on this fixed finite-measure domain gives

    Λ(e,r,u) → ν{h_e(−y)>u}=C(e) u^−α.                 (7)

This argument works at all norm-sphere points, even when the norm is nonsmooth. Conditional angular densities are not needed.

### 4.1. The case α>1

For each fixed e,u>0, multiply the integrand in (6) by x^(α+1). It tends to α[1−exp(−C(e)u^−α)] by (7). For u≤x/2 it is bounded by α 2^(α+1) min(1,u^−α); extend the integrand by zero beyond that interval. The bound is integrable over u>0 because α>1. Dominated convergence yields

    lim x^(α+1)J(x)
      = α∫_S∫_0^∞ [1−exp(−C(e)u^−α)]du σ(de)
      = α Γ(1−1/α)∫_S C(e)^(1/α)σ(de).

For the last equality, if C=0 the integral vanishes; otherwise substitute u=C^(1/α)t and integrate by parts in the remaining integral, or use the expectation of a unit Fréchet variable with index α. The boundary terms vanish at both zero and infinity because α>1. The error in (4) is o(x^−α−1). This proves (3). In words, this regime is dominated by one radius within a bounded gap below x and a second point in an unfavorable projection direction. Its mean projection maximum is finite.

### 4.2. The critical case α=1

Use homogeneity of ν with the substitution y=u z:

    Λ(e,r,u)=u^−1 L(e,r/u),
    L(e,a)=ν{ z: ||z||<a, ||a e−z||>a+1 },

where now ν has index one. Always 0≤L(e,a)≤1. The proof of (7) at u=1 gives L(e,a)→C(e) as a→∞.

We need only convergence of the angular averages, not uniform continuity of the norm derivative in e. Fix ε∈(0,1/4) and M>1. In the range M≤u≤ε x the ratio a=(x−u)/u is at least (1−ε)/ε. Define

    b(A)=∫_S sup_{a≥A}|L(e,a)−C(e)| σ(de).

One may use upper measurable envelopes, or prove ordinary measurability as follows. For fixed e, the set of z with ||z||<a, ||a e−z||>a+1 is increasing in a in its first condition and decreasing in a in its second condition: the function a↦||a e−z||−a is nonincreasing by the triangle inequality. The second condition therefore admits one-sided limits; the first radii boundary has ν-measure zero. Hence L(e,a) has one-sided limits and can fail continuity only through the second strict threshold, whose boundary mass can persist at certain a for nonsmooth norms. More directly, L(e,a) is right-continuous: as a'↓a, the strict condition may become false at equality but cannot become true, since the difference is nonincreasing; at any z with strict inequality at a continuity ensures eventual strictness. The radial cutoff converges except on the ν-null norm-sphere at a. Dominated convergence on ||z||>1 gives right-continuity. Hence the supremum can be taken over rational a>A and the endpoint, and is measurable. Since L(e,a)→C(e) for each e and both lie in [0,1], b(A)→0 by dominated convergence.

For u≥M, Taylor's inequality for 1−exp(−z) at z≥0 gives

    |[1−exp(−Λ)]−Λ|≤ Λ²/2 ≤1/(2u²).

Thus after angular integration, uniformly for M≤u≤ε x,

    ∫_S [1−exp(−Λ(e,x−u,u))]σ(de)
       = u^−1(C̄+O(b((1−ε)/ε)))+O(u^−2),

where C̄=∫ C(e)σ(de). The radial prefactor in (6), multiplied by x² at α=1, is between e^{−1/((1−ε)x)} and (1−ε)^−2 on this interval. Integrating yields, up to these multiplicative bounds, (C̄+O(b)) log(ε x/M)+O(1/M). To express the lower bound when the coefficient is zero one can instead use the absolute error estimate and integral equality; no sign assumption is required.

The contribution u<M to x²J(x) is bounded by 4M, and that of ε x≤u≤x/2 by 4∫_{ε x}^{x/2}u^−1 du = O(log(1/ε)), using the exact bounds on the integrand. Divide by log x and first let x→∞ with M,ε fixed; then ε↓0, so b((1−ε)/ε)→0 and the radial multiplicative error tends to zero. It follows that x²J(x)/log x→C̄. The O(x^−2) error of (4) disappears under this scaling. This proves (2). The coefficient is logarithmic because the gap distribution samples the full range 1≪u≪x and the unfavorable projection maximum has tail proportional to u^−1.

### 4.3. Positivity and spherical specialization

For centrally symmetric σ and σ-almost every e (all e in its topological support suffice), the measure of any sufficiently small neighborhood of −e is positive. Since h_e(e)=1 and h_e as a function of its argument is 1-Lipschitz (difference quotients inherit the norm Lipschitz constant), h_e(−v)>1/2 for v sufficiently close to −e. Thus C(e)>0, proving strict positivity of the coefficients in (2),(3).

In Euclidean norm h_e(−v)=−e·v. For uniform spherical law the coordinate absolute-value moment is

    E|e·V|^α = Γ(d/2)Γ((α+1)/2)/(√π Γ((d+α)/2)),

by the beta integral for the first spherical coordinate (and directly for d=1, where the unit sphere consists of two points). Reflection gives C(e) as half this moment. This proves the formula in §1.

As a side observation under symmetric σ, Δ(x)>0 for every x>0 by requiring two almost opposite points with radii in a small interval inside (x/2,x) and no point of radius>x, events of positive probability. The first-order tail follows from (1)–(3) as P(D>x)∼x^−α. These facts rule out a Fréchet law with the same radial scaling, but the underlying nonclassical law and spherical statement were already studied in the credited prior. We do not claim this basic observation as new.

## 5. Proof of sharp Euclidean angular coefficient (Theorem 2)

Assume Euclidean norm and centrally symmetric angular law σ.

For α≥1,

    C(e)= (1/2)∫_S |e·v|^α σ(dv) ≤ 1/2.

Equality at e holds exactly when σ is supported on {e,−e}. Hence for a law not supported on a single antipodal line, C(e)<1/2 for all e. Integrating C(e) for α=1 or C(e)^(1/α) for α>1 shows that the corresponding coefficient is strictly below the antipodal maximum. If σ is supported on an antipodal line, symmetry forces equal probabilities and C(e)=1/2 for its almost every e, giving equality.

For 0<α<1, write r,s for point radii and U,V for independent angular marks. Split the double integral I into r≥s and s≥r (the diagonal in radii is null), substitute s=rt on the first part, with 0<t≤1, and integrate r up to one. This gives exactly

    I = α ∫_0^1 t^(−α−1)
           E[(((1+t²−2t W)^α−1)_+)] dt,               (8)
    W=U·V.

Indeed the condition is r √(1+t²−2tW)>1, and if its square-root factor g>1 the radial integral of r^(−2α−1) from 1/g to 1 contributes (g^(2α)−1)/(2α), while the pair of symmetric radius orderings contributes the remaining factor. Finiteness is already known from §3.

The variable W has symmetric distribution by symmetry of either mark. Set c=|W|∈[0,1], A=1+t². Its symmetrized angular integrand is

    Q_t(c) = ([(A−2tc)^α−1]_+ + [(A+2tc)^α−1]_+)/2.

For 0<t<1 and 0≤c≤t/2, both quantities A±2tc are at least one, so concavity of x↦x^α gives

    Q_t(c) ≤ A^α−1.

For c≥t/2, the first positive part vanishes and the other is monotonically strictly increasing in c. Its maximum on this region is

    Q_t(1)=((1+t)^(2α)−1)/2.

This maximum is strictly greater than A^α−1 for all 0<t<1: since t>t², (1+t)^(2α)> (1+t²)^(2α), and for q=A^α, q²−1≥2(q−1). Hence Q_t(c)<Q_t(1) for every c<1. Since |W|≤1, (8) is maximized by an antipodal law, with strict inequality whenever P(|W|<1)>0. If P(|W|=1)=1, then by Fubini one can fix a direction e for which σ({e,−e})=1; symmetry forces the equal two-point law. Conversely that law obviously attains Q_t(1) for each t. The exact maximum for I/2 now follows from (8). This establishes sharpness and uniqueness for all α<1.

Both laws in the angular comparison have the same radial tail 1−e^−x^−α and same positive correction scale for that α; the strictly larger coefficient therefore implies strictly larger diameter tail for all sufficiently large x, with threshold depending on the competing law. No intermediate-x comparison follows.

## 6. Small diameter (Proposition 3)

Let λ=x^−α. After scaling, Π/x has intensity λν and P(D≤x) is the event its diameter is at most one. In every such configuration its closure contains zero, lies in the closed unit ball, and has diameter at most one. The compact convex hull has the same diameter because a difference of convex combinations is a convex combination of pairwise differences and the norm is convex. The constants c_* are between 1 and 2^α: any admissible K is contained in the unit ball, while the centered half-ball is admissible.

For any compact convex K admissible in the infimum, the event all points of Π/x are in K has probability exp(−λν(E\K)), by the zero-count Poisson formula including the usual exp(−∞)=0 convention. It ensures scaled diameter≤1, so the lower logarithmic rate is at least −c_* (take a sequence approaching the finite infimum if necessary).

For the upper rate, fix δ>0 and a finite grid of closed cells of norm-diameter at most δ inside a sufficiently large compact box containing the unit ball. Select all grid cells intersecting the compact support closure of a configuration with diameter≤1, and take their union A. It contains zero and the configuration, and diam(A)≤1+2δ: choose a point of the support in each occupied cell and apply the triangle inequality. There are finitely many possible such unions, a number depending only on δ and the fixed space, not λ. We may restrict to unions containing zero with diam(A)≤1+2δ. Their compact convex hulls have the same diameter bound. By homogeneity,

    ν(E\A) ≥ ν(E\conv(A))
            = (1+2δ)^−α ν(E\[(1+2δ)^−1 conv(A)])
            ≥ (1+2δ)^−α c_*.

Union bound over the finite list gives P(D≤x)≤N(δ) exp(−λ(1+2δ)^−α c_*). Divide the log by λ and let λ→∞ and then δ↓0. This proves the variational rate for all angular measures; the argument uses only finite-dimensional compactness, not any Euclidean isodiametric inequality.

If σ is centrally symmetric, each admissible K has radial reach r(e)=max{t≥0:t e∈K}, with r(e)=0 if no positive point on the ray. It is a measurable upper semicontinuous function by compactness. Since 0∈K and K is convex, the intersection with each ray is its entire radial interval [0,r(e)], so ν(E\K)=∫_S r(e)^−α σ(de), using the value infinity at zero. Moreover r(e)+r(−e)≤1 by the diameter bound, since the norm distance between the opposite radial endpoints is this sum. By convexity and monotonic decrease of t^−α on positive t,

    (r(e)^−α+r(−e)^−α)/2 ≥
    ((r(e)+r(−e))/2)^−α ≥ 2^α.

The extended-real boundary cases satisfy the same inequality. Integrate using central symmetry to conclude ν(E\K)≥2^α. The centered half-ball attains equality. Thus c_*=2^α in this general symmetric setting.

## 7. Relation to original sample limits and novelty boundary

For iid vectors regularly varying in this norm with radial-tail quantile c_n→∞ and limiting angular probability measure σ, normalized empirical extreme points converge to Π with precisely the intensity above. This is the standard point-process formulation of regular variation already used by Henze–Lao and Jammalamadaka–Janson. Since inserting 0 and omitting points of radius≤ε changes the diameter by at most 2ε, finite truncation and then ε↓0 gives the corresponding diameter limit; the proof is identical in all finite-dimensional equivalent norms. We claim only refinements to the law of the limiting cloud, not an additional second-order sample-size asymptotic uniformly in finite n. A slowly varying radial tail affects the normalizing c_n, not the normalized limiting PPP. 

The exact He P006459 prior was found by a direct separate catalog pass, and its spherical explicit CDF, truncation, first-order tail, small-threshold exponent and angular counterexample are explicitly not claimed. Its angular comparison addresses sufficiently small thresholds and explicitly does not establish full stochastic order. Conventional targeted searches for Poisson diameter second-order right tails, the critical log term, and angular second-order coefficients, and indexed alternate-catalog queries did not reveal matching expansions; this is only provisional priority. The 2010 Henze–Lao source is credited for arbitrary directional laws, affine images, radial extremal bounds, and the antipodal law (their Eq.(3.3)); the antipodal maximum here is a theorem about the newly computed right-tail coefficients, not a claim that its elementary radial distribution was unknown. Recent smallest-enclosing-ball heavy-tail results (arXiv:2611.09726 and He WRS-P006460-v1) concern another geometric functional and no claim about it is made here. No global angular stochastic optimizer or general other-norm Gumbel/Weibull theorem is asserted.

**End reviewed manuscript.**
