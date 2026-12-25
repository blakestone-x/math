# Joint Gaussian height fluctuations of finite-critical q-Demazure staircase permutations

Release note: this copy changes only verification-status sentences of exact audited original SHA-256 d730cce5494026ee1067ae42cb93ffaf037302f525629e38e12f99aa64b138e6. The mathematical proof is unchanged. See attached independent audit receipts.

Reviewed mathematical manuscript, 25 December 2026. Two independent internal mathematical audits passed; the source and reflecting identity dependencies were also separately audited. This manuscript extends the internally reviewed deterministic finite-critical permuton limit [3] to a joint finite-dimensional central limit theorem for its rectangle count process. It uses the exact finite reflecting-triangle transform [4], and the general six-vertex stochastic telegraph framework of Borodin–Gorin [2], particularly their Theorem 3.1 four-point relation, Section 4 discrete Riemann solution, and Theorem 6.1 quadrant height CLT. These are established prior, not new claims. The distinct scope is Tikhonov's [1] reflecting staircase, simultaneous high-color thresholds from one permutation, the explicit reflected Green function and two-color-threshold covariance, and direct sparse dependency estimates for this geometry. We make no claim of a first stochastic telegraph theorem for six-vertex models, of Gaussian fluctuations in the fixed-p,q KPZ regime, or of functional tightness in a specified topology.

## 1. Setting and central limit theorem

Consider q-Demazure permutations of order n in the exact colored triangle representation [1, §2]: straight wire r runs horizontally along row r, reflects at (r,r), and runs vertically along column r, entering with color n+1−r. Each pair s>y meets exactly once at (s,y). Crosses preserve wire colors and turns exchange them. Independent uniform seed at each pair implements the local probability a_n=1−p_n of a swap for all color orders, and an additional d_n=p_n(1−q_n) of swapping only when the larger incoming color is horizontal. Thus setting b_n=a_n+d_n, each binary high-color threshold has swap for u≤a_n, comparator (min,max) for a_n<u≤b_n, identity otherwise. Every threshold projects simultaneously from the same seed array.

Assume

    n a_n→a≥0,      n d_n→η≥0,      b=a+η<∞.                            (1)

The limits are finite, including η=0 and a=0; p_n,q_n→1. For a threshold x∈[0,1], assign initial bit 1{i≤floor(nx)} to wire i by asking whether its color is at least n+1−floor(nx). Let V^x_{s,j} denote the vertical bit in column j after row s, including the reflected bit V^x_{s,s}. Define the normalized height and top-row high-color rectangle mass

    H_n^x(s,y) = [A^x_s−Σ_(j≤y)V^x_{s,j}]/n,   A^x_s=min(s,floor(nx)),
    G_n(x,z) = floor(nx)/n−H_n^x(n,floor(nz)).                            (2)

Here H_n is indexed by integer triangle coordinates 0≤y≤s≤n, and G_n differs from the actual atomic permuton rectangle [0,z]×[1−x,1] by at most 1/n at a coordinate boundary. The deterministic limit functions h_x(s,y), v_x(s,y), U_x(s,y) for real 0≤y≤s≤1 are those of [3]: with F(h,v)=a(1−h)v−b h(1−v),

    ∂_y h_x=F(h_x,v_x),   ∂_s v_x=−F(h_x,v_x),
    h_x(s,0)=1{s≤x},     v_x(y,y)=h_x(y,y),
    U_x(s,y)=min(s,x)−∫_0^y v_x(s,r)dr.                                  (3)

Their unique bounded solution in [0,1] for the wire bits, with piecewise Lipschitz label dependence and uniformly Lipschitz layer time, was constructed by the integral wire equation [3, §5]. U_x is explicitly given by the linear integral series there. The theorem below includes an arbitrary finite selection of thresholds and rectangle positions from the same permutation, not independent samples.

For u,v≥0 write

    B(u,v) = Σ_(k≥0) (ab u v)^k/(k!)².

Define B_*(u,v)=0 if either argument is negative and B_*(u,v)=B(u,v) otherwise. For real observation point (s,y) in the triangle and interior source point (r,w) with 0<w<r<1 define

    K_(s,y)(r,w)= e^(−a(s−r)−b(y−w))
                    [B_*(s−r,y−w)−B_*(s−w,y−r)].                        (4)

The second term is the reflected image. Values on the characteristic boundaries do not affect any of the integrals below. For two thresholds x,x', write x_min=min(x,x'), x_max=max(x,x') and suppress the common (r,w) argument of h,v. Put

    C_(x,x')(r,w)=
       a [ h_(x_min)+v_(x_min)−h_x v_(x')−h_(x') v_x ]
       + η h_(x_min)(1−v_(x_max)).                                      (5)

**Theorem.** For every finite list (x_j,s_j,y_j), 0≤x_j≤1, 0≤y_j≤s_j≤1, let

    X_(n,j)=√n [H_n^(x_j)(floor(ns_j),floor(ny_j))
                   − E H_n^(x_j)(floor(ns_j),floor(ny_j))].

Then the vector X_n converges in distribution and in all mixed integer moments to a centered real Gaussian vector with covariance matrix

    Σ_(ij)=
       exp[−η U_(x_i)(s_i,y_i)−η U_(x_j)(s_j,y_j)]
       ∫_(0<w<r<1) K_(s_i,y_i)(r,w) K_(s_j,y_j)(r,w)
           exp[η U_(x_i)(r,w)+η U_(x_j)(r,w)] C_(x_i,x_j)(r,w) dr dw.       (6)

In particular the same formula at s_i=s_j=1 gives the joint limiting covariance of √n centered top rectangle masses G_n, since the deterministic high-color total in (2) cancels and the two negative signs cancel. One may center these top-row counts at the deterministic limiting rectangle function evaluated at the moving parameters (n a_n,n d_n), with error o(1) after scaling by √n, rather than at the exact finite expectation. For the general interior height claim the theorem as stated uses exact expectation centering.

When a=0 the field is degenerate zero on this √n scale. When a>0, each individual top rectangle with x,y∈(0,1) has strictly positive limiting variance. No assertion of path-level tightness, or a nondegenerate limit if a=0 on some other scale.

## 2. Exact martingale linearization on the triangle

We use the previously established exact finite height recurrence [4], derived locally from [2, Thm3.1, Eq31–33], and recall its stochastic version in the present orientation. Write τ_n=n log(1/q_n), with τ_n=0 if q_n=1, and

    Φ_n(u)=(e^(τ_n u)−1)/τ_n  if τ_n>0,   Φ_n(u)=u if τ_n=0.

Under (1), τ_n→η: q_n→1 and n(1−q_n)=n d_n/p_n→η. The functions Φ_n and their first two derivatives on [0,1] are bounded uniformly; Φ_n'≥1, and Φ_n'→e^(ηu) uniformly.

Let Z^x_{s,y}=Φ_n(H_n^x(s,y)). For p=p_n,q=q_n>0 (eventually always; q=1 allowed) and a stochastic vertex s>y, the exact recurrence is

    Z^x_{s,y} = p q Z^x_{s,y−1} + p Z^x_{s−1,y}
                +(1−p−pq) Z^x_{s−1,y−1}+ ξ^x_{s,y},                      (7)

where ξ^x_{s,y} is the innovation with conditional mean zero given all earlier seeds. This can be verified from the four possible incoming bit pairs as in [4, Eq5]. In particular the two unequal-bit cases give U_0+1 at probability pq or U_0 at probability 1−pq for (1,0), and U_0−1 at probability p or U_0 at probability 1−p for (0,1), where U_0=n H_n^x(s−1,y−1). Equal bits give U_0. Equation (7) for q=1 follows by ordinary expectation of these height increments. For exponentiated q<1 it is precisely the credited four-point relation; dividing by a constant and subtracting the constant solution does not affect the innovation relation.

For joint martingale arguments, reveal seeds in order of increasing layer s+y, with arbitrary order within a layer. Each wire meets at most one vertex per layer, so all incoming bits and all relevant preceding heights at each vertex are determined by previous layers (and thus by the current past sigma-field). Its seed is fresh and independent. In particular the vector ξ across any finite collection of thresholds is a martingale difference. Bounds below and concentration of heights may use the row-major ordering as well, since it is another valid topological ordering of the same finite independent-seed model.

Subtract the exact expectations from (7). Define the centered transformed field

    T^x(s,y)=p^−s(pq)^−y (Z^x_{s,y}−E Z^x_{s,y}),
    κ_n=(1−p)(1−pq)/(p²q),
    ζ^x(i,j)=p^−i(pq)^−j ξ^x_{i,j}  for i>j.

The difference equation is

    Δ_sΔ_y T(s,y) = κ_n T(s−1,y−1)+ζ^x(s,y).

Both lower boundary y=0 and reflecting diagonal s=y are deterministic height values, so T vanishes there. Extend T and ζ antisymmetrically to the full square, with zero on the diagonal. This equation then holds at every s,y≥1, including diagonal (both sides zero there) and reflected vertices by symmetry. Summing it over a full rectangle gives a discrete Volterra equation with source Σ_(i≤s,j≤y)ζ^x(i,j) because both coordinate axes of extended T vanish. Iterating the prefix-sum operator, as in [4], yields the exact centered solution

    Z^x_{s,y}−E Z^x_{s,y}
       = Σ_(1≤j<i≤n) K_n(s,y;i,j) ξ^x_{i,j},                              (8)
    R_n(s,y;i,j)=1{i≤s,j≤y} Σ_(k≥0) κ_n^k binom(s−i,k)binom(y−j,k),
    K_n(s,y;i,j)=p^(s−i)(pq)^(y−j)
                   [R_n(s,y;i,j)−R_n(s,y;j,i)].

All sums are finite, with R_n defined as zero outside its coordinate support (no negative binomial arguments needed). To verify the coefficient formula directly, the k-fold double prefix sum of 1{s≥i,y≥j} equals binom(s−i,k)binom(y−j,k) on its support for k≥0. The negative reflected source −ζ(i,j) at (j,i) accounts for the second term; the same original ζ rescaling p^−i(pq)^−j multiplies both. This argument is the finite reflected-boundary counterpart of [2, Thm4.7].

Under (1), n²κ_n→ab. For observation locations (floor(ns),floor(ny)) and scaled source (i/n,j/n), the K_n are uniformly bounded and converge to (4) uniformly away from the finite collection of characteristic lines of the observation point. Indeed fixed binomial terms converge uniformly on their nonnegative domain, the series is dominated by C^k/(k!)², and the only support discontinuities come from the indicators. The exponential prefactors converge uniformly on the bounded coordinate differences, also with negative differences. In particular these coefficients admit bounded Riemann limits in any products with the piecewise continuous coefficients of (3). No assertion of uniform convergence across a moving support discontinuity is needed.

## 3. Uniform height concentration and binary input approximation

We require two types of deterministic approximation, both available from [3] and [4]. First, for each fixed threshold x,

    max_(0≤y≤s≤n) |H_n^x(s,y)−U_x(s/n,y/n)| → 0 in probability,            (9)

indeed almost surely for any coupling. To recall why without relying on an unstated uniform interior law, the exact first moment formula [4] after normalization Φ_n represents E Z by a finite Volterra binomial sum. Uniform convergence of all its boundary data g_n(s)=p^−s Φ_n(A_s^x/n), uniform Riemann convergence of each repeated prefix sum and the summable C^k/(k!)² bound give uniform convergence over the triangle to Φ(U_x), Φ(u)=(e^(ηu)−1)/η or u at η=0. For a height at a given (s,y), observe the row-major process after that vertex; its normalized prefix count is a function of the independent past seeds. Changing one seed changes at most two bits, all further binary maps being Hamming nonexpansive. Conditional martingale variances sum to O(b_n)=O(1/n) since the seed acts as identity off a range of length b_n. The bounded jump Freedman bound, as in [3, (7)], is uniform over observation points. Hence H_n−E H_n concentrates exponentially in n for fixed positive error tolerance, even after a union over n² points. It also gives Var(H_n)≤C/n by martingale orthogonality (or Efron–Stein). Taylor with uniformly bounded Φ_n'' implies |E Z−Φ_n(E H_n)|≤C/n. Inverse of Φ_n is 1-Lipschitz on its range, proving uniform deterministic mean approximation and then (9). For the finitely many thresholds in the theorem use a finite union.

Second, let h_n^x(i,j),v_n^x(i,j) denote the random incoming bits at each vertex. We have

    n^−2 Σ_(j<i) [|E h_n^x(i,j)−h_x(i/n,j/n)|
                  +|E v_n^x(i,j)−v_x(i/n,j/n)|] →0.                      (10)

For clarity this is a local-input average, not asserted from weak permuton convergence alone. The proof in [3, §§3–5] constructs the deterministic local expectation scheme by applying (h,v) ↦ (h+a_n(1−h)v−b_n h(1−v), v−a_n(1−h)v+b_n h(1−v)) to every pair in layer order. Its local maps are ℓ¹-nonexpansive and the exact mean has two-coordinate local error O(n^−2) uniformly by sparse backward covariance from [3, §3]. Therefore the total ℓ¹ deviation on all n wire states after any layer is O(1). Comparing this deterministic scheme with the continuum wire evolution gives O(1)+o(n) total ℓ¹ discrepancy at every layer: regular grid vertices have O(n^−2)+o(1/n) errors, including convergence in (1); at most O(n) threshold/reflection exceptions overall have O(1/n) errors, as established in [3, §5]. This applies to every partial layer sum, not only terminal. At a layer each wire participates at most once; incoming continuum values at time one mesh step earlier differ from h_x,v_x at the vertex by O(1/n) by time-Lipschitz continuity. Summing the wire discrepancy over at most 2n layers and dividing by n² gives (10). The continuum functions have at most threshold-line and boundary-piece irregularities, hence are bounded Riemann integrable on the triangle.

## 4. Joint sparse dependency estimate for different vertices

We strengthen the directly proved backward lemma of [3, §3] slightly, to justify concentration of the conditional covariance sums. This requires no long-distance independence assumption on the colored process. An ancestor exploration starts from any fixed finite set of wire bits just before a specified layer and traces backward all possibly needed wires, keeping a queried wire and adding the other when the corresponding seed is in [0,b_n]. At most one vertex per wire per layer and independence of earlier seeds imply that the ancestor set sizes have uniformly bounded first and second moments when the starting set size is bounded. For example from size A one layer increases it by at most a variable stochastically bounded by Bin(A,b_n); then E(A_next²|A)≤(1+4b_n)A², and ≤2n layers give the bound. This single ancestor exploration suffices jointly for all threshold values on those wires, since the candidate event [0,b_n] is threshold-independent.

Two vectors of bits at a common observation layer on disjoint bounded starting-wire sets can be jointly coupled to independent copies with failure probability O(1/n) by the shared-query argument of [3]. Recall each pair of distinct deterministic wire labels meets only once. Explore both copies backwards; while ancestor sets disjoint, a vertex queried by one only supplies its fresh seed to the common environment. A jointly queried vertex joins one wire from each set, and failure is declared if either independent copy has a candidate seed. Conditional failure chance ≤2b_n per shared query; number of such queries at most product of final ancestor sizes since wire pairs unique. Expected number bounded by Cauchy–Schwarz. Otherwise both marks identity and sets remain disjoint, so outputs agree exactly with independent copies. Adapted seed assignment preserves iid law in the common environment, as at each layer the query sets and choice of supplying copy are fixed before inspecting seeds.

The same bound holds for two different observation layers when their original bounded starting sets are disjoint. To see this, explore the later-time copy alone down to just before the earlier-time observation layer. Its probability of having already acquired one of the earlier-time starting labels is O(1/n): for any fixed target label r not in its original starting set, every first acquisition of r requires a queried marked vertex joining r to its current ancestor set. Conditional on later layers that mark has probability b_n. The count of queries of such incident edges before acquisition is at most the final ancestor count, again since a fixed r meets each other wire only once. The predictable union bound thus gives P(acquisition)≤b_n E A_final=O(1/n). Take a union over the bounded earlier starting set. If no acquisition, start the other independent copy at its observation layer, with disjoint active sets, and continue the same simultaneous-query coupling. This completes the argument, including distinct positions with identical layer or layer separation one. We declare failure upon acquiring an earlier starting label so cannot accidentally reuse a revealed common seed in the new copy: all earlier-layer seeds are still fresh. Terminal bit values depend solely on the explored seeds and deterministic initial bits.

It follows that for any two vertices with disjoint wire-label pairs, bounded functions of their incoming threshold-bit vectors (any fixed finite number of thresholds) have covariance O(1/n), uniformly over the vertices. Indeed their joint law is coupled to independent copied values with failure probability O(1/n), giving the covariance bound after multiplying by a constant depending only on the functions' uniform bound. The analogous result for independent copies of just the two individual incoming wires holds at any vertex, also jointly across all thresholds. If vertex label pairs intersect we need only the trivial uniform covariance bound. There are O(n³) such ordered vertex pairs in the entire n-wire triangle, since a given vertex shares one of its two wire labels with at most 2n vertices.

Consequently, for any uniformly bounded deterministic array of weights and any uniformly bounded functions of the indicated local threshold bits (allowed to vary by vertex), the variance of the normalized sum n^−2 Σ_(j<i) of their weighted values is O(1/n). This follows by dividing the O(n³) overlapping-pair count and O(n^4/n) disjoint-pair covariance sum by n^4. All statements continue to hold when some initial thresholds are zero or one, as then the corresponding bits are deterministic.

## 5. Local predictable covariance and its average limit

Fix two thresholds x,x'. At vertex (i,j), let h_x^n,v_x^n be the incoming bits, and set U0_x=nH_n^x(i−1,j−1). The identity-seed outgoing height (as integer) is U0_x−v_x^n+h_x^n. A swap changes this by v_x^n−h_x^n; the additional comparator changes it by −h_x^n(1−v_x^n). Define the predictable quantities A_x^n and B_x^n as the difference in Z=Φ_n(height/n) if a swap or comparator is performed, respectively, relative to the identity case. The smoothness of Φ_n, the possible integer jumps 0,±1 and the bound 0≤height≤n show uniformly

    n A_x^n = Φ_n'(U0_x/n)(v_x^n−h_x^n)+O(1/n),
    n B_x^n = −Φ_n'(U0_x/n) h_x^n(1−v_x^n)+O(1/n).                       (11)

Writing S=1{seed≤a_n} and D=1{a_n<seed≤b_n}, the innovation is exactly

    ξ_x = A_x^n(S−a_n)+B_x^n(D−d_n).

The same pair S,D is used for all thresholds. These indicators are disjoint, so their variances are a_n(1−a_n), d_n(1−d_n), and covariance −a_n d_n. It follows from (1) and (11) that, with an error o(1) uniform over vertices and all possible pasts,

    n³ E[ξ_x ξ_(x') | past] =
       Φ_n'(U0_x/n) Φ_n'(U0_(x')/n)
       { a(v_x^n−h_x^n)(v_(x')^n−h_(x')^n)
             + η h_x^n h_(x')^n(1−v_x^n)(1−v_(x')^n) } +o(1).              (12)

The cross term from disjoint S,D is O(n a_n d_n)=O(1/n) after this normalization. By (9), uniform Lipschitz continuity of U and convergence of Φ_n', in a normalized sum with bounded weights the derivative factors in (12) may be replaced by deterministic exp[η U_x(i/n,j/n)+η U_(x')(i/n,j/n)], at a cost tending to zero in probability. All factors and errors are bounded. No independence between the height values and local bits is used for this replacement.

The remaining random products of local bits have the weighted-sum concentration of §4. Their deterministic expectations can be approximated using (10). On a single wire, thresholds are nested, so for example h_x^n h_(x')^n = h_(x_min)^n and (1−v_x^n)(1−v_(x')^n)=1−v_(x_max)^n exactly. Between incoming wires, the two vector dependency estimate in §4 gives product expectation differing from product of expectations by O(1/n), uniformly, even when the product uses several thresholds on each wire. Hence the expectation of the swap product in (12) is

    E[v_(x_min)^n]+E[h_(x_min)^n]
             −(E v_x^n)(E h_(x')^n)−(E h_x^n)(E v_(x')^n)+O(1/n),

and the comparator product expectation is

    (E h_(x_min)^n)(1−E v_(x_max)^n)+O(1/n).

All mean replacements in these expressions cost o(1) in normalized weighted sums by (10) and boundedness. Thus they give exactly (5) after the limit. We have proved that for any deterministic uniformly bounded weights w_n(i,j) with bounded piecewise continuous scaled Riemann limit w(r,w'), uniformly convergent away from finitely many line discontinuities as in §2, 

    n Σ_(j<i) w_n(i,j) E[ξ_x(i,j) ξ_(x')(i,j) | past]
      → ∫_(0<w'<r<1) w(r,w') exp[η U_x(r,w')+η U_(x')(r,w')]
                              C_(x,x')(r,w') dr dw'                       (13)

in probability. The normalization on the left is n times the variance sum because (12) is n³ times conditional covariance and there are O(n²) vertices. Riemann convergence follows by boundedness and neglecting arbitrarily thin neighborhoods of the finite lines; the continuum functions from (3) are piecewise Lipschitz. This completely justifies the predictable covariance limit across all chosen thresholds. The limit integrals are finite.

## 6. Martingale central limit and moment convergence

For any finite real linear combination of the centered transformed heights at the observation points, (8) expresses its √n normalization as the sum over ordered vertices of martingale differences

    √n Σ_m c_m K_n(floor(ns_m),floor(ny_m);i,j) ξ^(x_m)_(i,j).

Both ξ and the coefficients are uniformly bounded by C/n and C respectively, so every such difference is O(n^−1/2), proving conditional Lindeberg. Equation (13) with weights that are products of the two K_n proves convergence in probability of its predictable total variance to the quadratic form of the deterministic matrix given by the integral in (6), before the outside exponential factors. The martingale central limit theorem therefore gives a centered normal limit, including a degenerate zero when its deterministic variance is zero. Alternatively in the zero case bounded total variance and convergence in probability imply L² convergence to zero. The Cramér–Wold theorem proves joint convergence for the finite list. This is for the exact mean-centered Z transform.

To transfer to H, note uniformly `Var(H_n^x(s,y))≤C/n` as in §3, and both H and E H tend to the deterministic target U on the given grid points. The mean value theorem and uniform Φ_n' convergence imply

    √n (Z−Φ_n(E H)) = e^(ηU) √n(H−E H)+o_P(1).

Here √n(H−E H) is tight by the same variance estimate. Furthermore √n|E Z−Φ_n(E H)|≤C/√n →0 by second-order Taylor with bounded Φ_n''. Inverting the positive deterministic factor yields the exponential factors of (6). This proves the stated Gaussian law.

At a top-row output threshold (x,z), its exact deterministic expectation differs from G evaluated at the moving scaled parameters (n a_n,n d_n) by O(1/n): repeat [3, §§4–5] with each n's own coefficients a=n a_n, b=n b_n, which remain in a compact subset of finite parameters. The local meanfield error is still O(n^−2) by uniform sparse dependency bound. The comparison to its matching continuum wire equation now has no parameter-convergence o(1/n) error: regular vertices incur O(n^−2), threshold/reflection exceptions O(1/n), only O(n) exceptions. Constants for continuum Lipschitz estimates are uniform on the compact parameter set by their Gronwall construction. Therefore total ℓ¹ terminal discrepancy O(1), hence normalized top prefix O(1/n); the terminal Riemann integral error is also O(1/n) as piecewise Lipschitz in label and uniformly bounded. This proves the asserted moving-parameter centering. No rate of convergence of (n a_n,n d_n) itself to (a,η) is required.

For moment convergence, the rare-seed Freedman bound used in §3, at tolerance u/√n, yields for each normalized centered height a uniform upper tail of the form

    P(√n |H−E H|>u) ≤ 2 exp[−u²/(C+C u/√n)] ≤ 2 exp[−c min(u²,u)]

for all u>0, uniformly in n sufficiently large. This is an integrable bound for every fixed power. Thus every fixed joint monomial is uniformly integrable by Hölder and the higher absolute moment bounds, and convergence in distribution gives convergence of all mixed integer moments. It also gives the exact asymptotic n-scaled covariance for every pair of these heights.

When a=0, (3) has the deterministic all-straight threshold solution h_x=1{s≤x}, v_x=1{y≤x}, so h_x≤v_x. In (5) the first term vanishes and h_min(1−v_max)=0: the entire limiting covariance is zero. For a>0 and top observation with x,z strictly interior, take a positive-area interior rectangle of source points r>max(x,z), 0<w<min(x,z). Then the first term in the bracket of (4) at (s,y)=(1,z) is strictly positive, the second zero since r>z. The horizontal bit starts at zero (r>x) and cannot become certainly one in finite time: (10) of the parent companion gives 1−h_x(r,w)≥e^(−a w)>0 from h'≤a(1−h). Likewise the vertical at w<x starts as an initially one wire; its full horizontal/vertical characteristic evolution loses mass at rate at most b times its value in either orientation. Hence v_x(r,w)≥e^(−b(r+w−w))>0 (the time spent since left entry is r, so e^(−b r) suffices). These inequalities follow directly by integrating the inward scalar differential inequalities. Thus the single-threshold swap covariance term a[h_x+v_x−2h_xv_x]=a[(1−h_x)v_x+h_x(1−v_x)] is strictly positive there. All self-covariance factors in (6) are nonnegative, so integrating this region yields strictly positive variance. No positivity statement is needed for boundary or degenerate thresholds.

## 7. Sources and provisional priority

[1] M. Tikhonov, *Random permutations from q-Demazure products*, arXiv:2604.06532v1, 8 April 2026, https://arxiv.org/html/2604.06532v1 . Section 2 supplies exact triangular colored weights, the reflecting diagonal and rainbow input. Earlier fixed-p,q conjecture resolved there; not claimed again. The explicit source model is the same as in [3] and [4].

[2] A. Borodin and V. Gorin, *A stochastic telegraph equation from the six-vertex model*, Annals of Probability 47 (2019), 4137–4194, DOI 10.1214/19-AOP1356, arXiv:1803.09137v3, https://arxiv.org/pdf/1803.09137v3 . Direct Theorem 3.1 Eq.31–33 gives the local four-point martingale and conditional variance with arbitrary quadrant boundary data. Section 4, especially Thm4.7, provides linear discrete Riemann solutions. Theorem 6.1 gives centered Gaussian fluctuation limits for the q-height in their quadrant geometry with arbitrary deterministic boundary conditions. Their general method and prior telegraph CLT are fully credited. Here we must use the distinct reflecting triangle, antisymmetric response kernel, multiple high-color thresholds sharing the same seeds, and prove the needed multithreshold sparse-input covariance replacement; no general first telegraph CLT claim.

[3] *Joint rare-elbow and rare-reduction crossover for q-Demazure pipe dreams: exact kinetic permuton and linear integral solution*, exact prior-corrected reviewed v3, SHA-256 85ba51f589ea24ea21043bcaffb72a5bcc2dd4106e4a130f3f262141a3ab8c82. Provides unique deterministic kinetic solution, sparse backward dependency construction, deterministic polynomial scheme and full finite-critical permuton limit. Those results are dependencies, not repeated new claims.

[4] *Exact finite reflecting-triangle height transform for q-Demazure permutations*, candidate companion exact SHA-256 a643ed4358dc53cf19585252504cecd3a47c83fbbc95fb4ca74e6ac49fc5b5b0. Gives exact reflecting diagonal binomial transform for arbitrary deterministic binary input and its normalized uniform limit. The present proof uses that underlying identity and explicitly derives its centered random Green kernel. It records the correct Borodin–Gorin prior. This exact finite companion and the current fluctuation theorem each passed two independent internal mathematical audits.

Conventional searches of Tikhonov critical q-Demazure Gaussian fluctuations, reflecting/stochastic telegraph triangle, and exact staircase height q-moments found the cited quadrant theorem, fixed-weight Tikhonov and related half-space or KPZ regimes; no exact reflecting finite-critical multithreshold fluctuation theorem identified. Parent direct WRS exact Tikhonov source and title queries, and internal source-ID query, returned zero; supplemental exact fluctuation/reflecting transform gate requested. Priority remains provisional. No external expert acceptance, formal machine certification, or first general telegraph theorem claimed.
