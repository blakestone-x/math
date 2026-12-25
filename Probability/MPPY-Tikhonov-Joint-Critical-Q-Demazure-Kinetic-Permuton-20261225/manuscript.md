# Joint rare-elbow and rare-reduction crossover for q-Demazure pipe dreams: exact kinetic permuton and linear integral solution

Internally reviewed mathematical research manuscript, 25 December 2026. Morales–Panova–Petrov–Yeliussizov's fixed-q Conjecture 1.13 was resolved by Tikhonov [2] with effective probability p(1−q)/(1−qp) for fixed p,q. Their separate near-p=1 nonreduced (q=1) question is treated in the companion [3] by explicit Bessel kernel limits. Here we prove a distinct simultaneous moving-parameter regime: n(1−p_n) and n(1−q_n) have finite limits. An exact linear integral series determines the entire limiting permuton, including the q=1, p=1 boundaries. No claim of a new fixed-parameter resolution or of the regimes with unbounded rescaled reduction rate. The proof uses the exact colored triangle representation from [2], elementary sparse backward dependence, and a deterministic kinetic limit. The stochastic six-vertex telegraph framework itself is prior: Borodin–Gorin [4] proved the exact microscopic four-point q-height relation and the linear telegraph limit for quadrant boundary data. Our theorem treats a different reflecting triangle with its threshold-color boundary, and supplies its explicit antisymmetric solution; it is not a first telegraph equation for six-vertex models. The original frozen mathematical text (27,806 UTF-8 bytes, SHA-256 638daf30dfb5602b0c34291a1d0624abacec7d80b3e29569a76c4127b68facc7) passed two independent internal cold mathematical audits. See the accompanying `MPPY-Tikhonov-Joint-Critical-Q-Demazure-Permuton-Director-Independent-Cold-Audit-20261225.md` and `Morales-Panova-Petrov-Yeliussizov-Tikhonov-Joint-Near-One-Q-Demazure-Independent-Taranenko2-Cold-Audit-20261225.md`. The second review independently compared exact finite colored and left-product probabilities through n=6, and checked the numerical limit. Mathematical theorem and proof are unchanged in this status update. Prior screening is provisional.

## 1. Statement

The q-Demazure product of a simple transposition and a permutation always performs an inversion-increasing transposition, and performs an inversion-decreasing transposition with probability q, independently at its use. Independently keep each letter in the staircase reduced word

    s_(n−1) (s_(n−2)s_(n−1)) ... (s_1 ... s_(n−1))

with probability p. Evaluate the q-Demazure product. We use the permutation σ_n in the colored triangle convention of Tikhonov [2, §2], whose explicit construction below also defines the model. Consider the empirical permuton

    μ_n = (1/n) Σ_(j=1)^n δ_(j/n,σ_n(j)/n).

Its usual version with uniform mass on the corresponding n small squares is at bounded-Lipschitz distance at most √2/n, giving the same limit.

Let a_n=1−p_n, b_n=1−p_n q_n. Assume

    n a_n → a∈[0,∞),    n(b_n−a_n) → η∈[0,∞),    b=a+η.                  (1)

Equivalently n(1−p_n)→a and n(1−q_n)→η; p_n→1 in this regime. The integral operator below acts on continuous functions on the unit square:

    (I f)(s,y) = ∫_0^s ∫_0^y f(u,v) dv du.

For 0≤x≤1, η>0, define

    g_x(s) = e^(a s)[e^(η min(s,x))−1],
    W_x(s,y) = Σ_(k≥0) (ab)^k I^k [g_x(s)−g_x(y)].                        (2)

Here I^0 is the identity; ∥I^k f∥∞ ≤ ∥f∥∞/(k!)², so the series converges uniformly and absolutely. Define

    U_x(s,y) = η^−1 log[1+ e^(−a s−b y) W_x(s,y)],  0≤y≤s≤1.             (3)

For η=0 instead put

    g_x^0(s) = e^(a s) min(s,x),
    U_x(s,y) = e^(−a(s+y)) Σ_(k≥0) a^(2k) I^k[g_x^0(s)−g_x^0(y)].         (4)

**Theorem.** Under (1), μ_n converges weakly almost surely, under any coupling of the random arrays across different n, to a deterministic permuton μ_(a,η). Its rectangle function is

    μ_(a,η)([0,y] × [1−x,1]) = x−U_x(1,y),   (x,y)∈[0,1]².                (5)

The logarithm argument in (3) is positive; in fact it is at least one on the triangle. The family (5) is continuous in the weak topology for all finite a,η≥0. If a=0 it is the reversal permuton supported on the anti-diagonal for all finite η. If η=0 it coincides with the one-parameter near-one permuton of [3]. In particular this gives a complete finite two-scale critical regime, not just fixed-parameter substitution. Every fixed permutation pattern density and normalized inversion count converge almost surely and in all finite L^r along (1).

More generally if (na_n,n(b_n−a_n)) is bounded but oscillatory, then d_BL(μ_n,μ_(na_n,n(b_n−a_n)))→0 almost surely. All subsequential limits are the image under (5) of the cluster set of the parameter pair. We do not assert injectivity of this map (the entire a=0 axis has the same reversal permuton).

## 2. Exact wire representation and binary update

We use [2, §2.1 and §2.2, equations (2.1), colored triangle and reflecting boundary]. Coordinates are (s,y)∈integers with 1≤y<s≤n, processed row by row and left to right (equivalently by increasing s+y, since inputs depend only on lower layers). A deterministic straight wire with index r starts from left row r, runs horizontally through (r,1),…,(r,r−1), reflects upward at the diagonal (r,r), and runs vertically through (r+1,r),…,(n,r). Its initial color is n+1−r. Every unordered pair of wire indices s>y meets at exactly one stochastic vertex (s,y). At the end, the colors on the vertical wires j=1,…,n give σ_n(j). The colors are carried along these deterministic wire indices; a turned vertex exchanges the two wire colors, while a straight cross leaves both wire colors unchanged.

Tikhonov's weights prescribe a turn with probability a_n=1−p_n when the larger incoming color is vertical, and a turn with probability b_n=1−p_n q_n when it is horizontal. The orientation follows directly from the diagrams in (2.1): the red (larger) horizontal straight color has probability qp, the red vertical straight color probability p. This convention also makes the all-straight rainbow configuration the reversal permutation, with no inversion-decreasing letter when p=1.

For any threshold x, replace each color by a high-color indicator, equal to one when its initial wire index is at most floor(nx), or equivalently color ≥n+1−floor(nx). The initial bit of wire r is b_x(r/n)=1{r/n≤x}. This projection is closed under the local colored dynamics. At a vertex let h and v be respectively the incoming horizontal and vertical bits. If both equal, the outgoing bits are the same independently of their underlying colors. If h=1,v=0 the larger color is horizontal, and if h=0,v=1 the larger color is vertical. Thus an independent uniform seed u at each vertex gives the binary update

    u≤a_n:           (h',v')=(v,h);
    a_n<u≤b_n:       (h',v')=(min(h,v),max(h,v));
    u>b_n:           (h',v')=(h,v).                                       (6)

Every map is order-preserving in both coordinates, sum-preserving, and nonexpansive on {0,1}² for Hamming distance. The latter follows directly, or from monotonicity and preservation of the weight of comparable vectors. These maps may be used for all thresholds simultaneously from the one colored seed; when both bits equal their output is seed-independent. We call u≤b_n a candidate event, since no bit changes or depends on another wire when u>b_n. The candidate events over different vertices are independent Bernoulli(b_n).

Write layers indexed by k=s+y. Each wire participates in at most one vertex in a given layer, and the layer sequence has at most 2n layers. Hence the entire triangle is equivalently a schedule of disjoint pair updates (6) in increasing layer order. No independence between actual wire colors is assumed in this representation.

## 3. Sparse backward dependence and concentration

Fix an arbitrary intermediate layer and a wire bit just before or after that layer. To determine it, work backwards: at each earlier vertex queried along a wire already needed, if there is no candidate event, only that same wire's earlier bit is needed. If there is a candidate event, include the other wire as well (an overestimate of backwards dependencies). Keep both wires in the ancestor set for all earlier layers. Each layer's queries are determined by currently included wires and distinct independent seed variables not yet examined. If A is its cardinality, the number of newly included wires is stochastically bounded conditionally by Bin(A,b_n): at most A distinct disjoint-pair queries occur per layer. Thus

    E[A_next | A] ≤ (1+b_n)A,
    E[A_next² | A] ≤ (1+4b_n)A²,

since the binomial second moment is at most (A b_n)^2+A b_n and b_n≤1. Starting from one wire and at most 2n layers, and using sup_n n b_n<∞ (ignoring finitely many n), both moments are uniformly bounded, as are analogous fixed integer moments. The finite second moment bound suffices below.

We need the following uniform two-wire decorrelation fact.

**Lemma.** For any two distinct wire bits at a common intermediate layer, with deterministic initial bits, the absolute covariance is O(1/n), uniformly in the layer, wire pair and initial bits, provided n b_n is bounded.

**Proof.** First construct two independent backward explorations from the two distinct wires, each in its own independent copy of all candidate seeds. These two output bits are independent. Simultaneously couple them to explorations from the same two wire bits in a single common seed environment as follows. Process decreasing layers, starting with two disjoint ancestor sets. Until failure, whenever only one of the two explorations queries a vertex, use its seed also for the common environment. Whenever both query a vertex, use the first exploration's seed for the common environment, and declare failure if either copy has a candidate event there. In the absence of failure both seeds are identity updates at such jointly queried vertices, so no new common ancestors are created and both answers agree with the separate copied answers. This invariant proves the two ancestor sets are disjoint until failure: for the first time they share a wire, a queried vertex must connect the two previous disjoint sets, and must have a candidate event in one of the two copies. Such a vertex is queried by both. Once failure occurs the common environment may be filled in by fresh independent seeds for all not-yet-queried vertices. The law of the common environment is correct: fresh copied seeds at a decreasing layer are independent of all previously exposed layers, and the rule choosing which copy supplies a common seed is determined before those seeds are inspected. Distinct vertices in that layer remain independent. Equivalently generate all copy seeds in advance and defer exposing each until its layer.

Before failure, each shared queried vertex joins a wire in the first set and one in the second. There is at most one vertex for every unordered pair of wires in the entire diagram. Consequently the total number of joint queries up to failure is at most A_fin B_fin, the product of the independent copied explorations' final ancestor sizes. Conditional on the already exposed later layers, a shared-query seed triggers failure with probability at most 2b_n by a union bound for the two copies. Taking the expected count of such queries, with the indicator of survival up to that layer determined from later layers, bounds P(failure)≤2b_n E[A_fin B_fin]=O(1/n) by the moment bound and Cauchy–Schwarz. Multiple shared queries in one layer can be handled simultaneously by the union bound. Before failure all terminal dependencies and thus both output bits agree with their independent copied versions, because each query is precisely simulated and all initial bits are deterministic. The covariance difference is bounded by P(failure), since the product of the two bits belongs to [0,1] and marginals of the common answers are those of the copied answers. This proves the lemma. □

Concentration of any high-color output prefix is easier and does not rely on the lemma. Changing a single seed can change at most two bits on its outgoing wires. All subsequent maps are nonexpansive for total Hamming distance, so the final normalized count in any specified set of wires changes by at most 2/n. Reveal the independent uniform seeds one at a time and use the Doob martingale of this normalized count. Every increment is bounded by 2/n; its conditional variance is at most b_n(2/n)², since for all u>b_n the local map is the same and the conditional mean continuation differs from that baseline by at most 2/n. There are n(n−1)/2 vertices, and the sum of conditional variances is at most 2b_n. The bounded-increment martingale concentration inequality of Freedman gives for fixed t>0

    P(|count−E count|>t) ≤ 2 exp{−t²/[2(2b_n+2t/(3n))]}.                  (7)

In particular under (1) it is summable even after a union bound over the (n+1)² possible high-color thresholds and prefix lengths for fixed t. Countably many rational t↓0 and Borel–Cantelli therefore give almost-sure uniform tracking of all rectangle counts by their expectations. This needs no independence between arrays for different n.

## 4. Deterministic discrete expectation approximation

For a fixed threshold, at a vertex the conditional expectation of the horizontal output is

    h+a_n (1−h)v−b_n h(1−v).

Let `hbar,vbar` denote deterministic means of the incoming bits. The exact outgoing mean equals

    T_n^H(hbar,vbar)+(b_n−a_n) Cov(h,v),
    T_n^H(u,v)=u+a_n(1−u)v−b_n u(1−v),                                 (8)

and the vertical mean is the sum hbar+vbar less this horizontal mean. The lemma bounds the two-coordinate error in (8) by O(1/n²), uniformly over vertices, since b_n−a_n≤b_n=O(1/n).

Define a deterministic numerical scheme on the same wires and layers, with same initial bits, by replacing every local update with the polynomial map

    T_n(u,v) = (u+a_n(1−u)v−b_n u(1−v),
                v−a_n(1−u)v+b_n u(1−v)),  (u,v)∈[0,1]².                 (9)

It preserves the sum, maps the unit square into itself, and is coordinatewise monotone. Indeed the two horizontal partial derivatives are 1−b_n+(b_n−a_n)v and a_n+(b_n−a_n)u in [0,1]; vertical derivatives are one minus these respective derivatives. For any two inputs, their common coordinate maximum dominates both outputs and their common coordinate minimum is dominated by both outputs. Summing the output differences between these comparables, and using preserved total, proves (9) is ℓ¹-nonexpansive. This holds for disjoint simultaneous updates of the full wire vector as well.

Initialize deterministic means and scheme identically. Use (8) and this contraction at each vertex to bound the sum of absolute differences across the n current wire values by the accumulated two-coordinate errors, O(n²/n²)=O(1). In particular the difference of any normalized output prefix between exact expectations and deterministic scheme is O(1/n).

## 5. Kinetic equation and rigorous convergence of the scheme

Fix a, b=a+η finite and a threshold x. For real wire label r∈[0,1], in scaled layer time t∈[0,2], put f(r,t)=b_x(r)=1{r≤x} before t=r, and keep its value fixed after t=1+r. On the active interval r≤t≤1+r its partner is label t−r, in [0,1]. Before reflection t=2r the wire is horizontal, and after reflection it is vertical. Define the Lipschitz polynomial

    F(h,v)=a(1−h)v−b h(1−v).

The kinetic evolution is the integral form of

    ∂_t f(r,t)= F(f(r,t), f(t−r,t)),          r<t<2r;
                −F(f(t−r,t), f(r,t)),         2r<t<1+r;                  (10)

with zero derivative outside the active interval. Endpoint conventions for time derivatives are immaterial. The equation includes the deterministic reflection because the wire value is continuous at t=2r.

For completeness, there is a unique bounded solution f with values in [0,1], measurable in r,t and uniformly Lipschitz in t. To see this, clip both arguments of F to [0,1] when first solving the integral equation on bounded measurable functions of (r,t); outside the active interval its integrand is zero. Picard iteration starting from b_x(r) converges uniformly: if the integrand has Lipschitz constant C in the pair, the successive differences are bounded by (2Ct)^k/k! times an initial constant on 0≤t≤2, because each integral up to t only uses function values at earlier common times. The same bound proves uniqueness. Each r-section is absolutely continuous and the derivative is uniformly bounded. Inward signs at f=0 and f=1 in both orientations of (10) show that the solution never leaves [0,1]: integrate the derivative of its negative part or its excess over one, using the clipped coefficients. Thus clipping is unnecessary in the resulting equation.

Moreover f is uniformly Lipschitz in r on either interval separated by x. Here is a direct estimate that accommodates the threshold discontinuity. Let D_δ(t) be the supremum of |f(r,z)−f(r',z)| over 0≤z≤t, r,r' both in the same initial-bit class, |r−r'|≤δ. Compare their integral equations. The domains where activity differs, or the horizontal/vertical orientation differs, have total length O(δ), since their three breakpoint times r,2r,1+r shift by at most 2δ. On common activity and orientation, counterpart labels z−r and z−r' differ by at most δ; their initial bits can differ only on a time interval of length at most δ where these labels straddle x. On these exceptional intervals the integrands are uniformly bounded. Everywhere else the polynomial Lipschitz bound bounds the difference by 2C D_δ(z). The initial values of r and r' are equal. Thus D_δ(t)≤C'δ+2C∫_0^t D_δ(z) dz. The nondecreasing bounded D_δ is measurable and Gronwall gives D_δ(2)≤C''δ. Constants may depend on a,b but not x. This proves the asserted piecewise Lipschitz regularity, including time intervals outside activity due to the zero integrand.

We now compare (9) to (10) explicitly. For r_i=i/n, t_k=k/n, represent the deterministic scheme by its n-vector after all vertices in layer k, leaving unchanged any wire not participating. Initialize before layer 1, when f(r_i,0)=b_x(r_i). For a pair (s,y) with s>y and k=s+y, during t∈(t_(k−1),t_k) the corresponding continuum wire s/n is horizontal and y/n is vertical. Both are active there: the difference s−y≥1 ensures the possible equality t_(k−1)=2y/n only at the integration endpoint. The counterpart labels t−s/n and t−y/n range over intervals ending at y/n and s/n, of length 1/n. If neither such interval meets the threshold x in a way that changes its initial bit, the piecewise label Lipschitz estimate and the time Lipschitz estimate replace the continuum integrands in that interval by F(f(s/n,t_(k−1)),f(y/n,t_(k−1))) and its negative with error O(1/n). Integrating for duration 1/n yields O(1/n²) in the two-coordinate local Euler update. Replacing a/n and b/n by a_n,b_n contributes at most O(|a_n−a/n|+|b_n−b/n|)=o(1/n), uniformly. These regular-vertex errors over O(n²) vertices sum to O(1)+o(n).

For exceptional vertices where one partner interval straddles x (or its upper endpoint belongs to the opposite class), the cruder bound O(1/n)+o(1/n) per update suffices. For each layer at most a constant number of pairs are exceptional: a partner interval ending at a grid label j/n can straddle a fixed x only for at most two neighboring labels, and each label belongs to at most one pair in a layer. Thus there are O(n) exceptions, contributing O(1)+o(1). Finally, for a wire with no associated stochastic vertex in layer k, it is inactive on (t_(k−1),t_k), except for its own diagonal reflection layer k=2i. The latter contributes O(1/n) with no discrete update; each wire has one such exceptional layer. Initial and final activity times r_i and 1+r_i are exact grid times, so no other uncaptured activity occurs. This accounts for every wire and every integration interval up to t=2.

Summing the local errors in ℓ¹ and using contraction of (9) at each layer gives total endpoint ℓ¹ discrepancy O(1)+o(n), even with discontinuous initial threshold. Dividing by n gives convergence of each deterministic prefix to the Riemann integral of f(r,2)=f(r,1+r) up to y. This integral is valid because f(r,2) is piecewise Lipschitz with at most one threshold jump. All error bounds can in fact be chosen uniformly in x and y, but pointwise at each fixed x,y suffices.

Hence (7)–(10) prove that a.s. the normalized output prefix of high colors tends to

    G(x,y)=∫_0^y f_x(r,1+r) dr.                                           (11)

The high-color convention differs from the exact rectangle [0,y]×[1−x,1] by at most one selected color at a grid endpoint; uniform marginals ensure this contributes at most 1/n. A countable dense set of x,y, plus the deterministic uniform limiting marginals and monotonicity of rectangle counts, identifies one unique weak limit. More explicitly any subsequential weak limit on the compact square has uniform marginals, hence its rectangles in (11) are continuity sets. All such limits have the same values on rational thresholds and lengths; those rectangles determine a unique probability measure. This yields a deterministic permuton, with weak convergence a.s. under any coupling across n.

## 6. Exact integral solution of the kinetic limit

Let (s,y) lie in the continuum triangle 0≤y≤s≤1 and set

    h(s,y)=f_x(s,s+y),     v(s,y)=f_x(y,s+y).

Equations (10) equivalently give ∂_y h=F(h,v), ∂_s v=−F(h,v), with h(s,0)=b_x(s) and v(y,y)=h(y,y) at reflection. These are absolutely continuous along the indicated characteristic variables; the equations hold almost everywhere. The boundedness and piecewise Lipschitz estimates above justify integration and Fubini. Introduce the cumulative unexited mass

    A(s)=min(s,x),    U(s,y)=A(s)−∫_0^y v(s,z) dz.                         (12)

Conservation gives ∫_0^s v(s,z)dz=A(s): differentiating along the diagonal a.e. yields v(s,s)+∫_0^s ∂_s v(s,z)dz=h(s,s)−h(s,s)+h(s,0)=b_x(s); both sides vanish at s=0. For rigor the moving-boundary differentiation follows from absolute continuity of v along s, the bounded derivative, and the piecewise continuous diagonal trace away from x. Thus U(s,s)=0 and U≥0 because v≥0. In the triangle U is Lipschitz, U_s=h and U_y=−v almost everywhere, by the same conservation equations. Consequently

    U_sy = F(U_s,−U_y) = −a U_y−b U_s−η U_s U_y.                         (13)

Mixed derivatives here can be taken in the weak sense on the open triangle; U_s is absolutely continuous along y and U_y along s with bounded derivatives. Formula (13) holds a.e. there.

For η>0 set Z=e^(ηU). The one-dimensional chain and product rules along characteristic coordinates give

    Z_sy+a Z_y+b Z_s=0,

because the quadratic term in (13) cancels the mixed exponential derivative. Boundary conditions are Z(s,0)=e^(η min(s,x)) and Z(s,s)=1. Now substitute

    W(s,y)=e^(a s+b y)(Z(s,y)−1).

A direct derivative computation gives W_sy=ab W, W(s,0)=g_x(s) from (2), W(s,s)=0. To solve without any unsupported extension across the reflecting diagonal, integrate W_sy=abW over the rectangle [y,s]×[0,y] contained inside the triangle. Lipschitz continuity of W and its mixed derivative identity, or first integration on rectangles strictly inside followed by continuity to their boundary, gives

    W(s,y)=g_x(s)−g_x(y)+ab∫_y^s ∫_0^y W(u,v)dvdu.                        (14)

Extend W to the square by antisymmetry W(s,y)=−W(y,s) for s<y. The double integral over [0,y]² cancels by antisymmetry. Thus (14) is precisely the full square equation W=g_x(s)−g_x(y)+ab I W, first for y≤s, then also for s<y by symmetry. The operator iterates satisfy ∥I^k∥∞≤1/(k!)²; solving by iteration gives (2) as the unique continuous solution. This avoids imposing any separate derivative condition on the reflecting boundary.

By construction 1+e^(−a s−b y)W=e^(ηU)≥1, giving (3). For η=0, (13) is linear; setting W_0=e^(a(s+y))U yields (14) with ab=a² and g_x^0(s)=e^(a s) min(s,x). The same argument yields (4). Alternatively (3) tends to (4) as η→0 by uniform series convergence, g_x/η→g_x^0, and expansion of log near one. At s=1, (12) and (11) give U(1,y)=x−G(x,y), proving (5).

When a=0, the constant-along-wire values f_x(r,t)=b_x(r) solve (10): in a vertex with s>y the horizontal bit is at most the vertical bit, so F=−b h(1−v)=0. Uniqueness gives G(x,y)=min(x,y), which is exactly the reversal law in the original color coordinate. For η=0, the discrete model and scaling (1) reduce to that in [3] when q_n=1 exactly; uniqueness of our limit also along those exact-q arrays identifies formula (4) with their explicit one-pipe Bessel permuton. For q_n→1 sufficiently fast that n(1−q_n)→0, our proof gives the same result without adding any assumption.

Uniform series estimates in (2) and (4) on compact parameter subsets, and the explicit logarithm limit at η=0, show continuity of rectangle functions in (a,η,x,y). Uniform marginals convert this to weak continuity of the permuton family. For a bounded but possibly oscillatory scaled pair, extract from any violating sequence a further subsequence with convergent parameters. The just-proved convergence applies, with the same concentration estimates uniform on the bounded family; alternatively use the deterministic subsequence argument on expectation measures and the uniform a.s. tracking (7). Continuity of the target then contradicts a positive bounded-Lipschitz discrepancy. This proves the oscillatory tracking assertion. The same compactness argument identifies all subsequential limits; no injection assumption is used.

Finally the empirical permutation patterns are determined by the order of the first and second coordinates in a fixed number of independent points. Their indicators are discontinuous only at coordinate equalities, which have zero mass under every product of the limiting permuton owing to its uniform marginals. Sampling with versus without replacement differs by O(1/n) at fixed pattern size. Weak convergence of product measures therefore proves convergence of all pattern densities and normalized inversions. Their boundedness gives every finite L^r convergence. No assertion of a fluctuation scale or of unbounded rescaled parameters.

## 7. Source and prior

[1] A. H. Morales, G. Panova, L. Petrov, D. Yeliussizov, *Grothendieck shenanigans: Permutons from pipe dreams via integrable probability*, Advances in Mathematics 480 (2025), Part C, 110510, arXiv:2407.21653v2, https://arxiv.org/html/2407.21653v2 . Section 1.6 raises the nonreduced near-p=1 question and the fixed-q Conjecture 1.13. Their published finite kernel is prior for q=1.

[2] M. Tikhonov, *Random permutations from q-Demazure products*, arXiv:2604.06532v1, 8 April 2026, https://arxiv.org/html/2604.06532v1 . The source directly establishes the fixed p,q conjecture and identifies the limit with the q=0 effective parameter. Section 2 supplies the exact colored triangle representation, including the weights (2.1), reflecting boundary, rainbow initial data and row processing. Its fixed-weight hydrodynamic theorem does not assert the simultaneous finite (a,η) scaling (1). We use its exact finite model, not claim its earlier conjecture again or merely substitute n-dependent parameters into its fixed-parameter limit.

[3] *The complete near-all-crossing permuton crossover for non-reduced pipe dreams*, companion dated 25 December 2026, exact internally reviewed manuscript `Morales-Panova-Petrov-Yeliussizov-All-Near-One-NonReduced-Pipe-Dreams-Exact-Bessel-Permuton-Critical-Crossover-Almost-Sure-Limit-Reviewed-v2-20261225.md`, SHA-256 71e122749ead02ce5a9ad3d98227884eb09e0c2d76bcd0dd9f71ec7c0a920230. Establishes the q=1 chain in every n(1−p_n) regime with explicit Bessel-density and anti-diagonal mass. Formula (4) is a separate kinetic derivation of the finite portion; the new contribution here is the finite two-parameter generalization with η>0 and its exact integral representation. No second count of the q=1 named answer.

Supplementary numerical checker `Morales-Panova-Petrov-Yeliussizov-Tikhonov-Joint-Critical-Q-Demazure-Kinetic-Integral-Numerical-Checker-20261225.js` (1,982 UTF-8 bytes, SHA-256 9e31d1b47da34051ae99fa7fb041e3a377643ad511416cf3b2420bd5c0008526) compares the local deterministic polynomial scheme with the explicit integral-series limit using nine parameter pairs, twelve rectangle positions and n=100,400,1600. All 324 comparisons passed the numerical convergence checks; largest absolute discrepancy decreased from 0.004523 to 0.001111 to 0.000277. The floating-point experiment is auxiliary sanity evidence, not exact arithmetic, a rounding certificate, or a substitute for the proof.

[4] A. Borodin and V. Gorin, *A stochastic telegraph equation from the six-vertex model*, Annals of Probability 47 (2019), arXiv:1803.09137 (https://arxiv.org/pdf/1803.09137). Their Theorem 3.1, eqs. (31)–(33), gives the exact stochastic four-point relation for exponentiated height under arbitrary quadrant boundary data; their Section 4 gives continuous and discrete Riemann solutions (Theorem 4.7), and the law of large numbers yields a homogeneous telegraph equation in that quadrant. The present parent proof independently obtains the deterministic kinetic equation via sparse ancestry then applies the standard exponential linearization and solves the particular reflecting triangular boundary. We credit the earlier general telegraph/linearization framework and make no first claim to it.

Conventional indexed searches for critical near-one q-Demazure permuton, Tikhonov moving parameters and rare elbows/reductions found [1],[2] but no matching finite joint-parameter theorem. A separate direct WRS prior lane checked 12,447 works for exact 2604.06532 and critical q-Demazure near-one pipe dreams, with zero results; exact internal repository search for 2604.06532 also returned zero. This is provisional priority screening, not a complete certification. No external expert acceptance or machine-formalized proof claimed.
