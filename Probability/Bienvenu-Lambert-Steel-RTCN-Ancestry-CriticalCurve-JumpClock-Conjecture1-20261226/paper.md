# Ranked tree-child networks: exact random ancestry curve, full embedded jump law, and peak distribution

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. Source François Bienvenu, Amaury Lambert and Mike Steel, *Combinatorial and stochastic properties of ranked tree-child networks*, Random Structures & Algorithms 60 (2022),653–689, DOI10.1002/rsa.21048, arXiv:2007.09701v2 https://arxiv.org/pdf/2007.09701. Actual published author PDF https://www.math.canterbury.ac.nz/~m.steel/Non_UC/files/research/RSA.pdf, Conjecture1 (front statement and §6.3) and Proposition20 (conditional deterministic phase), final §6.4 embedded-process suggestion. Preprint numbering Conjecture6.6, Proposition6.7. Their exact transition probabilities are Proposition6.3 preprint; their moment bounds and conditional deterministic ODE are prior, not new results. The new candidate is the unconditional exact limit, exponential entrance parameter, entire curve and embedded jump process, and peak laws. Classical Yule branching law and elementary martingale fluid approximation are standard tools. Conventional exact author/source/conjecture and ancestry scaling queries found the original source, later network pattern theory (arXiv2204.07676), and MathDB problem entry with zero solutions, no matching theorem. Live repo commit searches exact 2007.09701, ranked tree child ancestral lineages and Bienvenu Lambert Steel 6.6 returned zero. No comprehensive specialist priority claim, no external edits/publication.

## 1. Main theorem

Let n be number of leaves, X_k^(n) the number of ancestral lineages of a uniformly chosen leaf of the uniform ranked tree-child network, as defined and characterized in source §6. Re-index by total remaining lineages m=n−k, 2≤m≤n, and write A_m=X_(n−m), so the process runs downward in m, A_n=1, 1≤A_m≤m. The exact source transition probabilities at m≥3 given A_m=x are

    p_+(m,x)=x(m−x)(m−x−1)/(m(m−1)^2),
    p_−(m,x)=x(x−1)^2/(m(m−1)^2),
    p_0=1−p_+−p_−.                                             (1)

Let E be one rate-one exponential random variable. Define for u≥0

    w_E(u)=u E/(u²+E),    w_E(0)=0.

Then the rescaled ancestry curve with m≈u√n satisfies

    (A_(ceil(u√n))/√n : u≥0) ⇒ (w_E(u):u≥0)                     (2)

in the supremum topology on continuous functions vanishing at infinity, with linear interpolation on the lattice m/√n and zero extension outside the domain (extend continuously over the missing [0,2/√n] and a terminal interval beyond √n; these endpoints have values ≤2/√n and 1/√n). The same convergence holds with floor convention on compact positive u, since jumps uniformly ≤1/√n.

In particular published Conjecture1/preprint Conj6.6 is true, with explicit law for every fixed M>0:

    W_M = M E/(M²+E),
    P(W_M≤w)=1−exp(−M² w/(M−w)),   0<w<M.                      (3)

All finite-dimensional moments converge. The source's conditional ODE curve becomes unconditional with random parameter C_M=M/W_M−1=M²/E.

Moreover let S_m be the number of genuine changes of A observed from n down to m (S_n=0). Define

    J_E(u)=∫_u^∞ q_E(v)dv,
    q_E(v)= [E/(E+v²)] [(v²/(E+v²))²+(E/(E+v²))²].

Jointly with (2), S_(ceil(u√n))/√n ⇒ J_E(u) uniformly on u≥0 (extend constantly on the root-side missing interval and by zero on leaf-side). J_E is continuous strictly decreasing on [0,∞), tends to zero at ∞, and

    J_E(0)= (3π/8)√E.                                         (4)

Let \widetilde X_i be the source's embedded chain at its i-th genuine jump, starting \widetilde X_0=1. When rescaled as i≈s√n, its whole interpolated curve, extended by zero after the terminal jump, converges uniformly in distribution to

    \widetilde w_E(s)=w_E(J_E^−1(s))  for 0<s<J_E(0),
                     0               otherwise.                (5)

This resolves the source's suggested deterministic embedded trajectory with random shape and exact clock. The convergence is joint with (2) and (4). In particular, with m_n^* any index attaining the maximum,

    max_m A_m/√n ⇒ √E/2,
    m_n^*/√n ⇒ √E,
    S_2/√n ⇒ 3π√E/8,                                          (6)

jointly. The limiting peak height has CDF 1−exp(−4x²), x≥0. Every finite positive moment of normalized maximum and total jumps converges; we do not assert moment convergence of peak location.

## 2. Valid Yule domination with quantitative error

The source compares to a pure-birth chain with birth probability z/(m−1). Taken without truncation this nominal expression can exceed one when z becomes large relative to remaining m; to avoid needing any state restriction or exceptional-event shortcut we use an actual continuous-time Yule process instead.

Let Y(t) be standard rate-one-per-particle Yule process, started from one. Define Y_m=Y(log(n/m)), m=n,...,2. Then E Y_m=n/m, E Y_m²≤2(n/m)² and its law is geometric on {1,2,...} with success probability m/n. Its transition over the interval log(m/(m−1)) from y particles has probability 1−((m−1)/m)^y of at least one birth, and conditional mean m y/(m−1). These are the classical Yule law (each particle independently initiates a geometric-size family over a fixed interval); also follows from elementary generating-function birth equations.

For every valid x at m≥3,

    p_+(m,x) ≤ (x/m)[1−(x−1)/(m−1)]
              ≤ x/m−x(x−1)/(2m²)
              ≤ 1−(1−1/m)^x.

The first inequality uses (m−x−1)/(m−1)≤1 when x≤m−1 and p_+=0 at x=m; second elementary; third Bonferroni for union of x independent Bernoulli probability1/m. Consequently at Y_m≥A_m=x the Yule chance of increasing is at least p_+. Couple stepwise: generate Yule jump increment first; on its positive event make A increase with conditional probability p_+/P(Yule increase|Y_m), otherwise never increase. Conditional on no A increase, choose A decrease with probability p_−/(1−p_+) and else stay. This is valid because p_++p_−≤1, and Yule marginal unchanged by these choices. Then A_m≤Y_m for every m by induction, each genuine A increase forces at least one Yule birth. No need Yule chain to have at most one birth per step. Both conditional marginals remain exact given common filtration.

Compute exact drift of A from (1),

    d_m(x)=p_+−p_−
           = x[m(m−1)−1−(2m−3)x]/[m(m−1)^2].

Thus loss from ideal linear multiplicative drift is

    x/(m−1)−d_m(x)
         = x[1+(2m−3)x]/[m(m−1)^2] ≥0,
         ≤ C x²/m²  (1≤x≤m,m≥3).                             (7)

At each transition, E(Y_(m−1)−A_(m−1)|common past) equals m/(m−1)(Y_m−A_m)+loss. Multiply by (m−1)/n, take expectation and use A_m≤Y_m, E Y_m²≤2(n/m)². With D_m=(m/n)E(Y_m−A_m),

    D_(m−1) ≤ D_m+C n/m³,   D_n=0.
    Hence D_m≤C n/m².                                         (8)

In particular at m=ceil(M√n) for any fixed M>0 and n sufficiently large, the normalized initial variables satisfy

    E[ (m/n)(Y_m−A_m)]≤C/M².

By Yule's geometric law, (m/n)Y_m⇒E as n→∞ for every fixed M (success m/n→0). Therefore in the iterated limit M→∞ after n→∞ the normalized entrance variable (m/n)A_m has law approaching rate-one exponential, with coupling-L¹ error ≤C/M² against the dominating geometric. This alone does NOT prove fixed M convergence; the crucial next step propagates from arbitrarily large M into a fixed M using nonlinear deterministic dynamics, which is why the source's difficulty with its early coupling in the critical window is avoided.

## 3. Fixed-window fluid approximation and passing the entrance down

Fix 0<a<M<∞. Let m0=ceil(M√n), and for u=m/√n in [a,M] consider process A_m/√n in the direction decreasing u. At each step elapsed scaled time 1/√n, the conditional mean increment divided by elapsed time equals d_m(x). Uniformly over 0≤x≤m and m≥a√n, formula (7) or direct division yields

    d_m(x) = f(u,w)+O_a(n^(-1/2)),
    f(u,w)=w/u−2w²/u², w=x/√n.                               (9)

The exact increments are in {−1,0,1}, so cumulative centered martingale after division by √n on this fixed window of O(√n) steps has maximum tending to zero in L² by Doob (variance O(1/√n)). The paths are deterministically bounded by M+o(1) and jumps ≤1/√n. Euler summation of (9) then gives uniform-in-window convergence in probability of the actual path difference from the ODE solution initialized with its own random initial value A_m0/√n. Here explicit proof: represent the interpolation as its initial value plus integral of f at lattice left state and elapsed time, error bounded by drift remainder, martingale maximum and one-step interpolation error; f is uniformly Lipschitz on u∈[a,M+1], bounded states, so time/state discretization error O_a,M(n^-1/2); Gronwall controls the difference from the exact ODE. Initial u0=m0/√n→M can be used exactly then replace by M through uniform continuity. There is no need to assume initial law convergence for this conditional approximation. This is the source's fixed-window deterministic mechanism (prior Proposition20), rederived in elementary form.

With u decreasing, ODE is dw/du=−w/u+2w²/u². For solution started at u=M with w(M)=v∈[0,M], put r(u)=w(u)/u. The logistic equation r'=(2/u)r(r−1) has explicit solution

    w(u)= u/[1+C u²],  C=(M/v−1)/M²                          (10)

when v>0, zero for v=0. The endpoint v=M gives C=0 and w=u. This solves and remains within [0,u] throughout. Crucially, in elapsed forward time (decreasing u), f(u,w) has one-sided slope at most 1/u on nonnegative w. If two ODE solutions at M differ by Δ, their signed difference in absolute value differentiates with logarithmic derivative ≤1/u (where nonzero); thus at u≤M their absolute difference is at most (M/u)|Δ|. This exact growth factor, rather than a bound exponential in M/a², permits sending the entrance point to infinity.

Compare the ODE initialized at actual A_m0/√n to that initialized at min(Y_m0/√n,m0/√n). Because A_m0≤m0 and ≤Y_m0, the difference is at most (Y_m0−A_m0)/√n. Multiplying by initial u0/a, expected supremum over u≥a of the propagated difference is bounded by

    (m0/(a n)) E(Y_m0−A_m0) = D_m0/a ≤ C/(a M²).              (11)

The truncated Yule initial law at u0→M converges to min(E/M,M) by its exact geometric distribution and continuous mapping. The corresponding ODE path on [a,b] for any fixed b<M has, by (10), value

    w_(E,M)(u)=u E/[E+(1−E/M²)u²]   when E<M²,
               u                    otherwise.

For each fixed E>0, as M→∞ this converges uniformly on compact u∈[a,b] to w_E(u)=uE/(E+u²). Equation (11), the fixed-window fluid approximation (where n first tends to infinity with M fixed), and a bounded Lipschitz triangle inequality now yield convergence of the actual path law on every compact positive-u interval. Explicitly for any distance-one Lipschitz bounded functional on [a,b], limsup error versus law w_(E,M) ≤C/(aM²); let M→∞. This resolves the missing entrance identification at each fixed M, including those lying deep in nonlinear window. It proves (3) with W_M>0 a.s. since E>0, and unconditional source Proposition20 curve.

## 4. Global uniform curve and peak

For u≤a, A_m≤m yields A_m/√n≤a+O(n^-1/2), and w_E(u)≤u≤a. For u≥M, the domination and monotonicity of the Yule process imply sup_{m≥ceil(M√n)} A_m/√n≤Y_(ceil(M√n))/√n, whose expectation ≤1/M. The limiting w_E(u)≤E/u has identical tail control. Thus for every η>0, the probability of an early tail larger than η tends to zero as M→∞ uniformly in n large. Compact convergence plus small endpoint tails imply full supremum topology convergence (2), by restricting to compact intervals then extending with continuous taper, using those bounds. The interpolations differ from actual step values by at most O(n^-1/2), including root and leaf extensions.

For every E>0, w_E continuous vanishing at both endpoints, unique positive maximum at u=√E (differentiate or AM–GM), height √E/2. Uniform convergence in law in the separable C_0 space implies convergence of maxima and any maximizing location: under a Skorokhod representation of uniform convergence, maximize outside a small neighborhood of the unique finite argmax yields a strict gap by compactness and vanishing tails. For original lattice versus interpolation a maximizing lattice location exists and any such location obeys the same argument. At a fixed positive u, A_m/√n≤u+o(1) is bounded. For overall max normalized, split at m=ceil√n: below, A_m/√n≤1+o(1); above, ≤Y_(ceil√n)/√n, which has all positive moments bounded uniformly by geometric tail. Hence all fixed moments of peak height and finite-dimensional values converge via uniform integrability (choose an integer higher moment). We do not need a moment bound for maximizing location.

## 5. The full jump clock and embedded process

Let S_m count genuine changes from n down through m, S_n=0, and let U_m indicate A_(m−1)≠A_m. Its conditional mean p_+(m,x)+p_−(m,x) equals, uniformly in a√n≤m≤M√n and physical states, up to O_a(n^-1/2),

    λ_J(u,w)= (w/u)[(1−w/u)^2+(w/u)^2].

This follows by division of (1); denominator (m−1)^2 differs from m² by relative O(1/m). Centered indicators after division by √n give a martingale with vanishing maximal L² norm on this window (O(√n) terms, absolute bounded increments). The joint compact path convergence of A from Section4 and Riemann sums, using continuity of λ_J on u≥a and 0≤w≤u, therefore give joint convergence of the normalized count increments between any fixed M and each u∈[a,M] to ∫_u^M λ_J(v,w_E(v))dv, uniformly on the interval. More formally, the map from continuous ancestry path on the compact interval to this integral path is continuous in supremum norm; drift remainder and martingale uniform errors vanish.

Early jumps up to remaining m0=ceil(M√n) need control. Since A starts at1 and remains≥1, down jumps up to any time number at most up jumps. Under the Yule coupling every upward A jump forces at least one Yule birth. Hence S_m0≤2(Y_m0−1) and E S_m0/√n≤2/M. This bound is uniform and holds for the actual source chain even if Yule has many births in one interval. Similarly at remaining m≤a√n at most a√n+O(1) additional events occur. Thus early and late jump-clock contributions are negligible as M→∞ and a↓0 respectively. In the limit, substituting w_E(v)/v=E/(E+v²) gives q_E(v) stated; its tail integral above M≤E/M and below a≤a. The compact increments and small tails establish joint uniform convergence of (ancestry curve, cumulative clock) over u≥0, with the specified constant and zero extensions. The natural state space is the product of continuous functions vanishing at infinity (the clock has its finite total at u=0).

Compute total explicitly: substitute v=√E z, q_E(v)=(z⁴+1)/(1+z²)^3 = 1/(1+z²)−2z²/(1+z²)^3. The two integrals on [0,∞) are π/2 and π/16 (second by z=tanθ and integrating sin²θ cos²θ from 0 toπ/2), so J_E(0)=√E(π/2−π/8)=3π√E/8. For positive E the function q_E is strictly positive finite on every finite v, hence J_E is continuous strictly decreasing from positive finite total to zero at infinity.

For all moments of total S_2/√n, split at m=ceil√n: early ≤2Y_m as above, late ≤ceil√n events deterministically. Uniform bounded moments of geometric Y_m/√n give UI and all normalized total-jump moments converge jointly with peak height and any finite-dimensional ancestry values.

To pass to embedded chain, use the deterministic inverse-map fact: if continuous interpolated nonincreasing clock functions converge uniformly on u≥0 to a strictly decreasing J from finite positive J(0) to zero, their generalized inverse converges uniformly over s in every compact subinterval of (0,J(0)). This follows by separating J(u±η) from J(u) on a compact inverse image via strict monotonicity and continuity. At level i/√n the inverse clock chooses the source jump time of \widetilde X_i (at plateaus any endpoint gives same A value, since no jumps in plateau). Linear interpolation in i differs only by adjacent scaled A jumps ≤1/√n. Apply a Skorokhod representation of the above joint uniform convergence and the deterministic inverse fact to get composition convergence on interior s. Near s=0 or J(0), the inverse u lies respectively arbitrarily far out or arbitrarily near zero by strict monotonicity; uniform ancestry convergence and w_E endpoint decay make embedded values small there. Clock terminal values converge to J(0); extend the embedded path continuously to zero after terminal over an extra interval of length 1/√n (terminal A_2≤2), and source i=0 value1/√n also negligible. This proves (5) in supremum topology on s≥0. Joint peak and total laws (6) follow by continuous mapping and unique argmax argument already given.

## 6. Source scope

The exact uniform ranked tree-child network transition kernel (1) and deterministic ODE conditioned on an entrance law were derived in the source; this result completes that entrance law and all the indicated unconditional consequences. It does not address unranked tree-child networks, conditional reticulation counts, or nonuniform evolutionary sampling; those can differ. Classical Yule law and martingale fluid approximation are not claimed new. The actual new mathematical mechanism is valid dominating Yule law over the entire discrete chain, quantitative scaled difference O(M^-2) before the critical window, and a one-sided polynomial error propagation that permits taking the large entrance limit. The explicit Exponential random shape and closed jump count constant require no unproved heuristic stochastic-to-deterministic transition. No accepted expert review or settled priority claim.