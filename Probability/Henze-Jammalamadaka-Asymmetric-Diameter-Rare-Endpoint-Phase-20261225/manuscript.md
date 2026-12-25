# Rare-endpoint transitions for random sample diameter near a manifold of extremal pairs

Internally reviewed manuscript, 25 December 2026. Two independent internal mathematical reviews (Recovery4 and Taranenko2) passed the proof; the prior-only revision credits Lao–Mayer's earlier ball case. These are internal AI reviews, not external expert review or formal verification. Priority remains provisional. This is a follow-up beyond prior solutions, not a first answer to the original named questions.

## 1. Prior and contribution

Norbert Henze and Sreenivasa Rao Jammalamadaka, *The limit law of the largest interpoint distance in a d-dimensional ellipsoid*, arXiv:2606.29036v1 (27 June 2026), Theorem 1.1 covers uniform ellipsoid sampling when the maximal semi-axis has multiplicity at least two. Section 3, physical PDF p. 11, asks about nonuniform density, general smooth convex supports and the dependence on a positive-dimensional diameter manifold and its local transverse geometry. Their reference to Henze's preceding rotational ellipsoid 4/7-limit law (arXiv:2605.24627; J. Appl. Probab. DOI 10.1017/jpr.2026.10135) and Schrempp's isolated-diameter-axis results (Adv. Appl. Probab. DOI 10.1017/apr.2016.73; Extremes DOI 10.1007/s10687-018-0309-9, arXiv:1709.03706) is essential.

These questions have already received a substantial answer by Zixuan He, *Sample-diameter extremes near manifolds of extremal pairs*, WRS-P004965-v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P004965/v/1/. Theorem 1 gives the nonuniform ellipsoid result and marked form; Theorem 2 covers a general C³ convex body, compact embedded C² positive-dimensional extremal-pair manifold, positive-definite transverse Hessian and a continuous strictly positive density near its endpoints; the resulting determinant constant, partner-cap estimate and exponent are exactly prior for this case. Theorem 3 treats mixed even contact orders. Its Appendix B uses the unique diameter partner x−Dn(x) and Lipschitz normal. We explicitly credit these results and the local geometry/Poisson approximation mechanism. No first answer to the original three questions, no new general positive-density theorem, and no first treatment of mixed contact orders are claimed. An earlier exact ball subclass is also essential prior: Wei Lao and Michael Mayer, *U-max-Statistics*, arXiv:0704.1379v1 Theorem 3.1, treats independent radius and angular component on the unit ball, with P(1−radius≤t)∼a t^α and an angular density. Its exact Weibull exponent is (d−1)/2+2α and its coefficient contains ∫ f(u)f(−u)dvol(u). Mayer–Molchanov, *Limit theorems for the diameter of a random sample in the unit ball*, Extremes 10 (2007), 129–150, also proved the spherically symmetric special case, as credited in Lao–Mayer. Thus the common-power theorem below is not claimed new in those ball subclasses.

The distinct theorem here concerns unequal depth powers of the sampling density near two separated antipodal endpoint manifolds. There is an exact phase transition between a pair-driven Weibull limit, a one-point Weibull limit dominated by the rare endpoint, and a non-Weibull critical law in which every rare endpoint has a finite Poisson field of possible partners. This holds even though the geometric diameter-pair manifold is smooth of positive dimension and the distance deficit is quadratic in every geometric normal direction. Thus equal-order geometric contact alone does not force a pair-Weibull limit; the relative density exponents matter. We also give an explicit curvature-radius criterion for the required geometric nondegeneracy and allow a common arbitrary inward-depth power on general possibly connected diameter manifolds. For the latter, the positive continuous density β=0 special case is He's prior.

## 2. Geometry and sampling hypotheses

Let K⊂R^d, d≥2, be a convex body with C³ boundary S=∂K and Euclidean diameter D>0. Write n(x) for its outward unit normal. All diameter pairs have both endpoints on S. At a diameter pair (x,y), differentiation along the tangent spaces gives

    x−y=D n(x)=−D n(y).                                    (1)

Indeed the chord is perpendicular to each tangent space at a maximum, and its sign is determined by the supporting halfspaces of K. In particular a point x of S has at most one diameter partner, namely y=x−D n(x). Define the ordered extremal-pair set

    E={(x,y)∈S×S: |x−y|=D},

and the boundary distance deficit F(x,y)=D−|x−y| near E. Assume E is a compact embedded C² manifold without boundary, all components of the same dimension s with 1≤s≤d−1, and F has positive-definite Hessian on the metric normal complement of TE in T(S×S) along E. The latter is precisely the quadratic Morse–Bott minimum condition (nondegenerate transverse Hessian). Denote that quadratic Hessian operator by H^⊥_{(x,y)}. The boundary inherits the Euclidean metric, the pair surface its product metric. Hessians refer to the scalar deficit F, not squared distance, so the Taylor coefficient is one half.

Because E lies in the graph of the smooth map x↦x−D n(x), the first projection restricted to E is injective and immersive: for any tangent pair (v,w), w is the derivative of that map on v, hence v=0 implies w=0. It is a compact embedding. Its image A is the s-dimensional compact C² endpoint manifold; graph swapping shows that the partner map f:A→A is a C² involutive diffeomorphism, with no fixed points. The same conclusions hold componentwise if E disconnected.

Interior points sufficiently near S have unique signed normal coordinates x−t n(x), x∈S, t≥0, by the tubular neighborhood theorem; the volume Jacobian is 1+O(t) uniformly on compact S. This follows also from the product of 1−t times the principal curvatures. Let ν be an absolutely continuous sampling probability on K with density p relative to Lebesgue measure.

For the main asymmetric theorem assume A decomposes as two disjoint nonempty compact embedded s-manifolds A_1,A_2 (each may be disconnected) exchanged by f. There are no other diameter endpoints. Each sheet has a continuous positive function h_i(z) on A_i and exponent β_i>−1. Use boundary tubular coordinates x=X_i(z,v), z∈A_i, v∈N_z^S A_i (metric normal subspace within T_z S), |v| small, with X_i(z,0)=z and derivative in v identity. For example choose the boundary normal exponential tube, which is C¹ with the required first derivative and smooth enough for the ensuing second-order Taylor expansion at v=0; alternatively use the ambient smooth nearest-point projection to S of z+v, which has the same first derivative, local diffeomorphism at the zero section, and a uniform tube on compact A_i. The volume Jacobian relative to dvol_A_i(z) dv is 1+o(1) as v→0.

Assume the inward density condition, uniformly as 0<t↓0 and |v|↓0 with z∈A_i,

    p(X_i(z,v)−t n(X_i(z,v)))/t^{β_i} → h_i(z).               (2)

Measurable representatives can be chosen and the assertion can equivalently be imposed almost everywhere with uniform essential error. It permits divergence at the boundary for negative β_i and vanishing for positive β_i. In particular the common-power case β_i=0 permits any continuous density positive near endpoints and with boundary limits h_i. There is no requirement on p away from a fixed tube of these endpoints except integrability.

Write l=d−1−s, k=d−1. Define local coordinates for an ordered pair from sheet 1 to sheet 2: x on S has base z∈A_1 and transverse v∈N_z^S A_1; y on S is in a full boundary chart around f(z), with coordinate w∈T_{f(z)}S, derivative identity (e.g. projection of f(z)+w to S). The smooth boundary normal charts have unit metric Jacobians at w=0. For pairwise first-order displacements in these coordinates the Hessian restriction on

    L_z=N_z^S A_1 ⊕ T_{f(z)}S                              (3)

is a positive-definite quadratic form, since this subspace intersects TE only at zero and is a complement of TE (graph characterization above). Let H_z denote its symmetric matrix in any orthonormal bases of these fibers. Let

    Q_z(v,w)=(1/2)(v,w)^T H_z (v,w),
    Q_z^eff(v)=min_w Q_z(v,w)=(1/2)v^T G_z v,

where G_z is the positive-definite Schur complement of the w block of H_z. Denote that w block by B_z. This also applies to l=0 using the zero-dimensional convention determinant=1, quadratic form=0, measure of the unique point=1. All these objects vary continuously in orthonormal local frames on compact A_1 and eigenvalues are uniformly bounded away from zero and infinity. The corresponding definitions obtained exchanging sheets are available whenever sheet 2 is the rare one.

Define exponents

    a_i=β_i+1+l/2,        b_i=β_i+1+k/2=a_i+s/2,
    γ=a_1+a_2+s/2=β_1+β_2+2+(l+k)/2.                       (4)

The a_i are positive. Write D_n=max_{i<j}|X_i−X_j| for IID ν sampling, n≥2.

**Theorem 1 (asymmetric phase diagram).** Under the hypotheses above:

(A) If |a_1−a_2|<s/2, then for all u≥0

    P(n^{2/γ}(D−D_n)>u) → exp(−C_pair u^γ),

where

    C_pair=(2π)^((l+k)/2) Γ(β_1+1)Γ(β_2+1)/Γ(γ+1)
             × ∫_{A_1} h_1(z)h_2(f(z))/sqrt(det H_z) dvol(z).
                                                                (5)

(B) If a_1>a_2+s/2=b_2, then for all u≥0

    P(n^{1/a_1}(D−D_n)>u) → exp(−C_rare u^{a_1}),

where

    C_rare=(2π)^(l/2) Γ(β_1+1)/Γ(a_1+1)
                   × ∫_{A_1} h_1(z)/sqrt(det G_z) dvol(z).       (6)

If a_2>a_1+s/2, exchange labels and use the analogous formula.

(C) If a_1=a_2+s/2=b_2, then for all u≥0

    P(n^{1/a_1}(D−D_n)>u) → exp(−Λ(u)),

where

    c_2(z)= h_2(f(z))(2π)^(k/2) Γ(β_2+1)/
                         [Γ(b_2+1) sqrt(det B_z)],

    Λ(u)=∫_{A_1} ∫_{N_z^S A_1} ∫_0^∞
        h_1(z) t^{β_1}
        {1−exp[−c_2(z)(u−t−Q_z^eff(v))_+^{b_2}]} dt dv dvol(z).
                                                                (7)

If a_2=a_1+s/2, exchange labels. These two equality regimes cannot both occur because s>0. The critical law is genuinely not Weibull. Its cumulative hazard has small-u asymptotic C_pair u^γ, here γ=2a_1, and large-u asymptotic C_rare u^{a_1}. In particular it is a continuous nondegenerate distribution (with positive finite hazard at every u>0). Formula (7) includes the entire critical family, not merely the scaling exponent.

This theorem is a transition at the difference between the two density powers, since a_1−a_2=β_1−β_2. The dimension s of the diameter manifold determines where independent-pair approximation ceases to be valid.

## 3. Uniform localization and local integrals

At an interior near-diameter pair, both endpoints must approach the boundary-pair set E as the deficit tends to zero, by compactness of K×K and continuity. In particular they have boundary projections x,y close to E and inward normal depths t_1,t_2 tending to zero. At E, (1) shows that the inward derivative of the deficit in each point is +1. By continuity of the derivatives away from zero chord length, for sufficiently close projected pairs and sufficiently small depths these derivatives are between 1/2 and 3/2. Thus the deficit of the interior pair is bounded below by

    F(x,y) + (t_1+t_2)/2.                                  (8)

The Morse–Bott hypothesis in a compact tube of E yields F(x,y)≥c dist((x,y),E)² there, by the ordinary second-order Taylor expansion with uniformly positive normal Hessian and zero first derivative. More explicitly, in the coordinates (3) and a local base chart for z, Taylor in (v,w) at zero gives

    F(X_1(z,v), Y_{f(z)}(w)) = Q_z(v,w)+o(|v|²+|w|²)

uniformly for z in a finite atlas on A_1. The coordinate map covers all sufficiently near pairs whose first endpoint is near A_1, since the base coordinate of the first projection is unique and the second point near f(z) by graph embedding. Uniform positive definiteness then ensures F≥c'(|v|²+|w|²) on this chart. The same for the swapped orientation. Combining with (8) gives the crucial localization: for any fixed u>0 and small e>0, a pair with deficit ≤eu must have endpoints on opposite sheets, and, in the coordinates from A_1 to A_2,

    t_1,t_2≤C_u e,       |v|,|w|≤C_u sqrt(e).               (9)

Here and below constants may depend on u and the fixed body and measure, not on the sample size. At fixed z and bounded scaled t_1,t_2,v,w, the expansion for the actual interior pair is therefore

    e^{-1}(D−|x_int−y_int|)
       → t_1+t_2+Q_z(v,w),                                 (10)

where unscaled coordinates are inward depths e t_i and transverse tangents sqrt(e) times v,w, respectively. The convergence is uniform on compact sets of these scaled variables, because the boundary Taylor error is uniform and both inward derivative factors converge uniformly to 1. The coordinates and density condition imply the sampling measure element for the first point

    e^{a_1} [h_1(z)+o(1)] t_1^{β_1} dt_1 dv dvol(z),        (11)

and for the second point in the partner chart

    e^{b_2} [h_2(f(z))+o(1)] t_2^{β_2} dt_2 dw.             (12)

The error is uniform on compact scaled windows with positive depths; singular t_i=0 causes no issue because β_i>−1 and all scaled integrations have bounded nonnegative t_i. For (12), the point y near f(z) has a base on A_2 converging uniformly to f(z), so continuity of h_2 and (2) give the limit even though the coordinate w includes tangential directions to A_2. Fiber coordinate choices via finitely many local orthonormal trivializations can be glued using a partition of unity in z, or equivalently integrated as canonical Lebesgue measures on each metric fiber. The base Jacobian for the first point and ordinary metric Jacobian for the second are both 1+o(1). In particular no graph surface-area Jacobian is to be inserted in (5), since that formula integrates over A_1 rather than E.

We will use two tail integrals. First restrict x near A_1 and y near A_2. By (9) all contributing scaled coordinates are bounded, and by (11)–(12) and dominated convergence (10) gives

    P(X near A_1, Y near A_2, D−|X−Y|≤eu)
                  ∼ C_pair e^γ u^γ,                       (13)

for independent X,Y with law ν. Equality in the limiting indicator has fiber Lebesgue measure zero: at fixed other variables the boundary is determined by a single value of t_2. The constant is obtained by integrating h_1(z)h_2(f(z)) times the fiber volume

    ∫ t_1^{β_1} t_2^{β_2} 1{t_1+t_2+Q_z(v,w)≤1}
                  dt_1 dt_2 dv dw.

Transforming (v,w) by H_z^{1/2} leaves the determinant factor and gives a ball of radius sqrt(2(1−t_1−t_2)). The integral over the simplex in t_1,t_2 is the elementary Dirichlet integral with parameters β_1+1, β_2+1 and (l+k)/2+1. The resulting factor is exactly (5); homogeneity gives u^γ. The probability (13) counts one specified orientation only. The two orientations have equal probability for IID samples.

Second, fix a scaled first point (z,v,t). Let R_e(z,v,t;u) be the ν-mass of points in the other sheet with deficit ≤eu from this point. By (9)–(12), dominated convergence in partner variables gives

    e^{-b_2} R_e(z,v,t;u) → R(z,v,t;u)
       = c_2(z)(u−t−Q_z^eff(v))_+^{b_2}.                   (14)

This again holds on bounded scaled coordinate domains and for all finite scaled t>0, and the mass is bounded by C_u e^{b_2} uniformly. To see the formula, complete the square in w in Q_z(v,w), integrate over the resulting ellipsoid and then over the nonnegative partner depth with power β_2. The ball factor in k dimensions and beta integral yield c_2(z) as in (7). For fixed t+Qeff(v)>u the exact mass is zero for all sufficiently small e, since (10) is uniform on the localized compact partner domain. For fixed t+Qeff(v)<u the limit R is strictly positive. All possible first points for a near-diameter pair are contained in a tube of base A_1, depth ≤C_u e and transverse radius ≤C_u sqrt(e), of ν-mass O(e^{a_1}); all possible partners of each such point have base in a ball of radius O(sqrt(e)) about f(z) and depths at most C_u e. These facts include the required uniform upper bounds without any asymptotic lower assumption outside the density tubes.

## 4. Balanced regime

For each unordered sample-index pair {i,j}, let I_ij indicate deficit ≤eu. By (13) its probability is

    p_e ∼ 2 C_pair e^γ u^γ.

For e=n^{-2/γ}, the expectation of the number of such pairs tends to C_pair u^γ. The dependency graph on unordered index pairs joins pairs sharing an index, with each degree O(n); disjoint pair events are independent. Thus the b_1 term of the Arratia–Goldstein–Gordon Chen–Stein bound is O(n³ p_e²)=O(n^{-1}). Its b_2 term is controlled by the overlapping pair probabilities. If the common endpoint is on A_i, both other endpoints must be on the opposite sheet j. The first endpoint's localization has mass O(e^{a_i}), and each partner has conditional mass O(e^{b_j}) uniformly, by (14) or its swapped version. Conditional independence of the two sampled partners gives a bound O(e^{a_i+2b_j}). Thus b_2 is at most a constant times

    n³(e^{a_1+2b_2}+e^{a_2+2b_1}).

At e=n^{-2/γ}, the exponents of n in these two terms are respectively

    (a_1−a_2−s/2)/γ,       (a_2−a_1−s/2)/γ.

They are both strictly negative in regime (A). Therefore total variation Poisson approximation holds with mean tending to C_pair u^γ (for fixed u>0). The event of zero such pairs is exactly n^{2/γ}(D−D_n)>u. This proves (A), and gives a Poisson limit for the near-diametral pair count as well. At u=0 the deficit is almost surely positive for finite ac sampling, and the limit is 1.

## 5. Rare-side and critical regimes

Assume a_1≥b_2=a_2+s/2, label 1 as rare, and put e=n^{-1/a_1}. We first use a Poisson process with intensity measure nν on K. The restrictions to two disjoint sufficiently small fixed sheet tubes are independent Poisson processes. By (9), for threshold eu, all potential first endpoints are in the smaller rare tube U_e defined by t_actual≤C_u e, |v_actual|≤C_u sqrt(e), over A_1; potential second endpoints belong to the other sheet tube. The nν-mass of U_e is O(1) because n e^{a_1}=1. (Take C_u large enough so that all potential pairs indeed lie in these windows; it may be enlarged freely.) The number of rare points in U_e is therefore tight.

### 5.1. Disjoint partner windows

Any candidate partner of a rare point with base z lies in a boundary ball of radius C sqrt(e) about f(z), by (9). The partner windows belonging to two rare bases are disjoint whenever the images of those bases under f are separated by more than 2C sqrt(e). Since f is a C² diffeomorphism between compact manifolds, its inverse is locally Lipschitz uniformly in the ambient metric (use finite embedded coordinate charts; compactness excludes different distant intrinsic positions with arbitrarily close images). Thus for a fixed rare base z, the preimage set of all possible other bases z' with |f(z')−f(z)|≤2C sqrt(e) has s-dimensional volume O(e^{s/2}) uniformly. The marginal intensity measure of rare base positions on A_1 has a uniformly bounded density relative to dvol, by integrating (11) over bounded scaled depths and transverse coordinates and using n e^{a_1}=1. Campbell's formula for the expected number of distinct nearby rare pairs therefore bounds the probability of any overlap in their partner windows by O(e^{s/2})→0.

Given the realized finite rare process, on the event of disjoint partner windows, the chance of no near-diameter pair is exactly

    prod_{x∈U_e∩Π_1} exp[−n R_e(x;u)],

by independent Poisson counts in the disjoint windows. Conditional on the rare process the partner process is independent. On the exceptional overlap event we may still compare both probabilities, since they lie between zero and one. Hence the unconditional survival probability differs by at most O(e^{s/2}) from

    exp(−∫_{U_e} [1−exp(−n R_e(x;u))] nν(dx)),            (15)

the Poisson product functional. This argument uses no false independence of all pair indicators in the rare regime; it explicitly controls disjointness of the localized partner windows.

### 5.2. Limit of (15)

By (11) the scaled rare intensity on U_e converges in its coordinates to

    h_1(z) t^{β_1} dt dv dvol(z)

on bounded windows. This quantity is integrable on the fixed localization window; for any choice of C_u large enough, all nonzero limiting contributions below are inside it. If a_1=b_2, then n e^{b_2}=1, and (14) implies the integrand factor in (15) tends to 1−exp(−R(z,v,t;u)). It is bounded by one, so dominated convergence proves the integral tends to Λ(u) of (7). This provides the full crossover limit for the Poissonized sample.

If a_1>b_2, then n e^{b_2}→∞. At any point with t+Qeff(v)<u, (14) gives positive R and hence the integrand factor tends to one. At t+Qeff(v)>u, the actual R_e vanishes for all small e, hence the factor is zero. The equality boundary has fiber measure zero (fixing v,z determines t), so dominated convergence proves the limit cumulative hazard is

    ∫ h_1(z) t^{β_1} 1{t+Qeff(v)≤u} dt dv dvol(z)
      = C_rare u^{a_1}.

The last identity follows by completing the ellipsoid volume integral with G_z exactly as in Section 3, now involving one depth variable and an l-dimensional ball. This proves regime (B) for the Poissonized sample.

### 5.3. Critical law is non-Weibull

At equality b_2=a_1, make the change (t,v)=(u t',sqrt(u)v') in (7). The measure contributes u^{a_1}. The nonzero integrand factor is then 1−exp[−u^{a_1} c_2(z)(1−t'−Qeff(v'))_+^{a_1}]. The domain where this can be nonzero is compact in t',v', uniformly over z, and c_2 is continuous strictly positive and bounded. As u↓0, divide the factor by u^{a_1} and use dominated convergence to replace it by c_2(z)(1−t'−Qeff(v'))_+^{a_1}, yielding Λ(u)∼C_pair u^{2a_1}. This constant is precisely (5) by integrating partner mass first in the same Dirichlet integral. As u→∞, the factor converges to one on the strict sublevel set t'+Qeff(v')<1 and is bounded by one. Dominated convergence gives Λ(u)∼C_rare u^{a_1}. The two exponents differ because a_1>0. Since a Weibull distribution has a pure power cumulative hazard, the critical law is not Weibull. Positivity, finiteness and continuity of Λ(u) for u≥0 follow from its explicit bounded-region integral and dominated convergence on compact u-ranges; the tail divergence follows from its large-u asymptotic, so this is a proper nondegenerate distribution. All constants positive by continuous positive densities and nonempty compact s-manifold.

### 5.4. De-Poissonization

Let the Poisson sample size have mean n_- = n−n^{3/4} or n_+ = n+n^{3/4}. Couple an IID list with these Poisson sample sizes independently, truncating at the respective counts. Chebyshev's inequality gives P(Poi(n_-)≤n≤Poi(n_+))→1 (a joint coupling is unnecessary; a union bound suffices). Diameter is nondecreasing in the sample size, so the survival probabilities of the fixed-size sample at threshold u n^{-1/a_1} lie between those of the two Poisson counts up to o(1). The Poisson limits just proved apply with n_± replacing n. Their actual threshold differs from the natural u n_±^{-1/a_1} by a factor (n_±/n)^{1/a_1}→1; monotone sandwich at u±η and continuity of the limiting survival handle this difference. This proves (B),(C) for IID sample sizes, with u=0 immediate as before.

## 6. Equal-power extension on arbitrary diameter manifolds

The two-sheet decomposition is useful for assigning different exponents; it is not necessary for the balanced common-power result. Return to the entire endpoint manifold A and assume the single uniform inward density condition (2) with power β>−1 and continuous positive h on A, using a tube over A. When β_1=β_2=β the balanced condition always holds for s>0. The arguments of Sections 3–4 work directly even if A connected: integrate over the first-point base z∈A and its unique partner f(z). A pair of endpoints close to E may be anywhere on A, but the single base chosen from the first boundary projection is unique. The ordered pair probability has no separate orientation factor; integrating the measure over all ordered base positions counts each oriented pair exactly once. Therefore the Poisson mean is one half the ordered-pair constant times u^γ. Equivalently use invariant integration over ordered E with its product-metric induced volume:

    γ = d+1+2β−s/2,      r=2d−2−s,

    C_ord = (2π)^(r/2) Γ(β+1)^2/Γ(γ+1)
          × ∫_E h(x)h(y)/sqrt(det H^⊥_(x,y)) dvol_E(x,y).

Then n^{2/γ}(D−D_n) has limiting survival exp(−C_ord u^γ/2).

For the invariant formula, use directly a normal tubular chart about the compact submanifold E in the boundary product manifold. Its volume Jacobian at zero is one in the induced metric and the normal Hessian is H^⊥. A C² embedded E and C³ boundary are sufficient for this local volume chart; one may instead use finite coordinate graph charts with an orthonormal frame of the normal bundle and retain the same induced metric Jacobian, then apply ordinary Taylor and the finite partition of unity. Inward depths contribute separate factors t_i^β, and the same local integration in the r metric normal dimensions gives the displayed constant. This automatically agrees with the asymmetric-section constant when applicable: using base A_1 and full companion chart rather than E's normal tube merely changes variables in the same ordered-pair integral. The uniform overlap estimate in common-power coordinates is O(e^{a+2b}) with a=β+1+(d−1−s)/2, b=a+s/2. Relative to γ=2a+s/2 this exponent exceeds 3γ/2 by s/4>0, so Poisson approximation follows exactly as above. The β=0 special case and its invariant determinant expression are He's Theorem 2, not a new theorem here. The independent radius-direction ball case with an equivalent radial depth density aα t^{α−1}, β=α−1 and s=d−1, recovers exactly Lao–Mayer's Theorem 3.1: the normal Hessian eigenvalues are 1 for the unit ball and dvol_E=2^{(d−1)/2}dvol_A, so C_ord has their (4π)^((d−1)/2)a²Γ(α+1)^2 factor. That subclass is prior even without assuming a continuous positive boundary density.

## 7. A geometric criterion in terms of the support width

Here is a useful explicit way to verify the geometric hypotheses without separately computing the Hessian on S×S. Suppose in addition K has C³ (or smoother) strictly convex boundary with everywhere strictly positive principal curvatures, so its support-point map is regular. Let h_K(u) be its support function on the unit sphere S^{d−1}, and w(u)=h_K(u)+h_K(−u) its width. Assume its global maximizer set M={u:w(u)=D} is a compact embedded C² s-manifold without boundary and the Hessian of w is negative definite on its metric normal complement at every maximizer (Morse–Bott maximum). For constant width, M is the entire sphere and the transverse condition is vacuous. Then the ordered pair manifold E is exactly the smooth graph

    u ↦ (x(u), x(−u)),    u∈M,

where x(u)=h_K(u)u+∇_S h_K(u) is the support point. Indeed the width is always at most the diameter and its maximum equals the diameter (take the direction of a diametral segment). At a maximizing direction the projections of support points differ by D, forcing the chord length to be at least D, therefore exactly D with zero tangential difference. Conversely (1) gives the maximizing direction for any diameter pair. Positive curvature makes the normal map a diffeomorphism, giving the desired embedded manifold.

Fix u∈M. Identify both tangent hyperplanes with u^⊥ in Euclidean coordinates. Let R_+=∇_S² h_K(u)+h_K(u)I and R_-=∇_S² h_K(−u)+h_K(−u)I be the symmetric positive-definite curvature-radius matrices (same tangent hyperplane, different normal directions; derivative of x with respect to its own normal direction is R_±). Under the antipodal identification,

    R_+ + R_- = D I + Hess_S w(u).                         (16)

It is therefore ≤D I, with kernel of D I−R_+−R_- exactly T_u M. The Hessian of the pair distance deficit, on the full pair of tangent vectors ξ,η in u^⊥, is the quadratic form

    ξ^T R_+^{-1} ξ + η^T R_-^{-1} η − |ξ−η|²/D.            (17)

For justification, a curve on S at x(u) with tangent velocity ξ has normal acceleration −ξ^T R_+^{-1}ξ in direction u; at x(−u) a curve with velocity η has acceleration component −η^T R_-^{-1}η in direction −u. Differentiate chord length twice at the diameter chord D u. Both velocities tangential, so its second derivative is the sum of the chord's normal acceleration component and |ξ−η|²/D. Negating this yields (17).

To characterize the kernel of (17), fix ζ=ξ−η. The minimum of the sum of first two quadratic terms under that constraint is ζ^T(R_++R_-)^{-1}ζ, attained uniquely at ξ=R_+(R_++R_-)^{-1}ζ and η=−R_-(R_++R_-)^{-1}ζ. This follows directly by substituting or minimizing the strictly convex quadratic under the linear constraint, with no commutativity requirement. By (16) the minimum is at least |ζ|²/D, and equality requires ζ∈ker(D I−R_+−R_-)=T_u M. In this case the unique minimizing tangent pair is (R_+ ζ/D,−R_- ζ/D), exactly the tangent to E from varying u in M (up to the irrelevant scalar 1/D). Thus the Hessian is positive semidefinite with kernel TE, so is positive definite on its metric normal complement. This proves the required Morse–Bott condition.

In particular every sufficiently smooth everywhere positive-curvature constant-width body satisfies the geometric condition, and its common-power limit has exponent d+1+2β−(d−1)/2=(d+3)/2+2β. We claim this as a convenient verification criterion and consequence; not a first positive-density constant-width extreme law if deducible from prior manifold results.

There are also genuine asymmetric examples for every 1≤s≤d−2 (d≥3). On S^{d−1} choose coordinates u=(u_0,v,w), v∈R^{s+1}, w∈R^{d−s−2}, choose 0<c<1, and set

    h_K(u) = A − δ[(u_0²−c²)²+|w|²],

where A>0 and δ>0 sufficiently small. This even smooth function has h_K>0 and ∇_S² h_K+h_K I positive definite on the sphere by compactness and a small perturbation of the radius-A sphere. Hence it is the support function of an origin-centered smooth strictly convex body with positive curvature. For example extend homogeneously to R^d; its tangential Hessian is positive semidefinite and its radial null direction gives convexity off the origin, then continuity and line convexity through the origin give a finite convex homogeneous support function; positive tangential Hessian yields the regular support-point boundary. The width is 2h_K. Its maximizers are the two antipodally exchanged s-spheres u_0=±c, w=0, |v|=sqrt(1−c²). At these points the tangential differentials of u_0²−c² and of all w-coordinate functions are independent (since c≠0 and v≠0), so the negative Hessian of width is positive definite transverse to the maximizer manifolds. Thus Section 2 geometry holds with disjoint endpoint sheets. Choose any exponents β_i>−1, by assigning positive densities proportional to t^{β_i} in disjoint small tubes about the two sheets (and a bounded positive integrable density elsewhere), then normalize. The required uniform conditions hold. All three regimes can actually occur with this geometry, merely by varying β_1−β_2. This confirms that the critical non-Weibull law is not a vacuous geometric possibility.

## 8. Scope and priority limitations

The strongest claimed distinct result is the three-regime asymmetric depth-power phase transition (Theorem 1), particularly the exact critical non-Weibull law from one rare endpoint and its finite local partner count. The common-power nonzero β extension and the width-Hessian curvature criterion are complementary. We do not claim isolated diameter points s=0, shape-dependent higher-order contact degeneracies, changing dimensions, arbitrary density oscillations, or a model in which diameter endpoints have nonunique partners. The dimension-s manifold may have disconnected components but Theorem 1 assumes exactly the two disjoint antipodally exchanged sheet unions containing all endpoints, with uniform powers and positive continuous coefficients as specified. The general connected common-power statement has the same geometric hypotheses.

Primary source HJ Section 3 was checked directly. The initial exact internal GitHub arXiv-ID query 2606.29036 returned zero; conventional prior checks identified HJ, Henze rotational ellipsoid, Schrempp unique-axis and the cited higher-dimensional results. Direct WRS source gate found the important preceding He WRS-P004965-v1, whose full theorem/appendix scope was checked by the independent priority lane: Theorem 2 is β=0 continuous positive density, including the same normal determinant/partner-bound method, Theorem 3 covers mixed geometric even contact orders, but no unequal-power rare-endpoint transition or critical cluster law was located. That prior is explicitly credited throughout. Broad indexed searches for unequal boundary density exponents, sample diameter rare endpoint and width Hessian found no matching result; indexed Hexagon and EvidencePress search limitations apply. Supplemental direct WRS title/summary queries 'random diameter unequal density exponents rare endpoint', 'sample diameter asymmetric boundary density critical', and 'diameter manifold curvature width Hessian' returned zero across 12,447 works, as checked by the independent priority lane; indexed EvidencePress and Hexagon targeted queries gave no exact match but are not exhaustive direct catalog searches. Priority is provisional, not guaranteed. Two independent internal mathematical reviews passed the proof. No external peer review or formal verification.
