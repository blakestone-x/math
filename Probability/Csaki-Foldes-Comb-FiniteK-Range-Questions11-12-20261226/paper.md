# Sharp pathwise range of the two-dimensional comb and every finite-level comb

Mathematical manuscript; independently cold-audited twice internally on December 26, 2026. Primary source E. Csáki and A. Földes, *Some Open Questions About the Anisotropic Random Walks*, Entropy 26 (2024), 1082, DOI 10.3390/e26121082, §5 Questions 11 and 12, https://www.mdpi.com/1099-4300/26/12/1082 (range section, Eqs.26–28; Questions 11–12). Q11 asks exact comb range results; Q12 asks K-comb and half-plane half-comb. The theorem below covers Q11 and the finite K-comb part of Q12, not HPHC. J. Pach and G. Tardos, *The range of a random walk on a comb*, Electron. J. Combin. 20(3) (2013), P59, DOI 10.37236/3571, already proved the exact first moment for the ordinary comb. That expectation is credited as prior, not a new result. Pach–Tardos §§2–3 also use geometric horizontal runs, half-normal vertical local time and the intermediate excursion height cutoff n^(1/4) log² n to n^(1/2)/log n. The K-comb coordinate coupling of arXiv:2206.14880, Theorem 1.1, is prior. These clock/cutoff mechanisms are credited; the pathwise range squeeze and functional, LIL and all-moment laws are distinct. The source itself provides rough almost-sure bounds and the excursion height law. The distinct contribution is a pathwise local-time approximation, functional distributional limit, exact LIL and extension of the expectation and all moments to finite active levels with arbitrary fixed positive horizontal probabilities. Conventional source/author and exact range queries found no identical result; priority remains provisional.

## 1. The theorem

Let B be a fixed finite nonempty subset of the integers. On row y, the probabilities of each vertical and each horizontal direction are respectively p_y and (1−2p_y)/2, where 0<p_y<1/2 for y∈B and p_y=1/2 otherwise. Start at any fixed vertex. Write S for the embedded vertical simple symmetric walk, V_n for the number of vertical steps by physical time n, and R_n for the number of distinct visited vertices through time n. For the origin local time use L_0^S(v)=Σ_{j=0}^{v−1}1{S_j=0}. Then

    R_n = (1/4) L_0^S(V_n) log n + o(√n log n)     almost surely.       (1)

In particular, with standard Brownian local time normalized by Tanaka's formula,

    (R_{floor(nt)}/(√n log n))_{t≥0} ⇒ (L_t^B(0)/4)_{t≥0}             (2)

in the locally uniform path topology for the linearly interpolated paths, equivalently J1 for the step paths. Thus R_n/(√n log n) ⇒ |Z|/4 where Z is standard normal, and all positive real moments converge. In particular

    E R_n ~ √n log n/(2√(2π)).                                    (3)

The pathwise fluctuation statements are

    limsup R_n/[√(2n log log n) log n] = 1/4,
    liminf R_n/(√n log n) = 0,                                    (4)

almost surely. There is no ordinary deterministic almost-sure LLN at the mean scale. The coefficient is independent of the number, spacing, or fixed probabilities of the active rows. This does not extend to infinite active levels by the argument below.

## 2. Vertical clock, strip and excursion-index skeleton

We may start inside the strip [l,u]=[min B,max B]. From any fixed start outside it, the first entrance is a.s. finite, and all vertices visited before that time contribute a finite random number. The almost-sure and weak limits then follow by restarting. For moment bounds at a fixed outside start use the direct estimates below with an extra initial strip-entrance segment bounded by 2 max_{j≤n}|S_j−S_0|+O(1); it has uniformly bounded moments after division by √n. No expectation of its duration is needed.

Construct the walk using independent vertical and horizontal SSRW paths S,W and, before each successive vertical step from S_j=y, an independent geometric count of horizontal steps G_j (failures before a success of probability 2p_y). The G_j can be generated with independent uniforms conditional on S. At inactive rows G_j=0. The physical position is (W_{H_n}, S_{V_n}), up to the initial horizontal coordinate, with H_n+V_n=n. This is exactly the specified Markov chain.

An outer excursion is a vertical departure from l downward or u upward, followed by the first return to its departure row. If l=u both directions qualify. Denote the successive outer excursions, including their order after the first strip entrance, by i=1,2,...; let X_i be their horizontal coordinate and M_i≥1 their maximum depth outside the strip. Let K_n be the number completed by physical time n. At most one outer excursion is partially completed.

The strong Markov property and independent run variables allow us to construct the embedded path by alternating strip paths up to an outward departure and independent reflected vertical outer-excursion paths. Each latter path is 0,1,... until its first return to 0, with the steps after the first step unbiased, independent of all strip paths and run variables. Its reflected law is the same on either side. In particular M_i are iid and are jointly independent of the entire excursion-index strip skeleton (departure sides, strip lengths, horizontal run counts and horizontal step signs). The calendar durations are not independent of M_i, so K_n must never be used as an independent stopping index for marks. Gambler's ruin yields exactly

    P(M_i≥h)=1/h, h=1,2,...

The horizontal coordinate remains constant during an outer excursion. In each excursion-index interval following the return of i and preceding departure of i+1, the first run at the return row is a geometric count at an active row. These first runs are on distinct vertical epochs, and their probability of at least one horizontal step is bounded below by q0=min_{y∈B}(1−2p_y)>0. Conditional on the strip path they are independent; by using independent uniforms they dominate iid Bernoulli(q0). Thus for i<j the number of horizontal steps between X_i and X_j stochastically dominates Bin(j−i,q0). Conditional on the strip paths/run counts, the horizontal increments are independent symmetric signs. The SSRW return bound and a binomial lower-tail bound give

    P(X_i=X_j) ≤ C (j−i)^(-1/2).                                 (5)

In particular summing over i<j≤m gives O(m^(3/2)). The bound remains independent of all M_i by the construction just described.

The duration in vertical steps of each internal strip path before its next outward step has a geometric tail, uniformly over its starting row: in at most u−l+2 steps there is a positive probability to leave, since the strip is fixed finite. It follows from bounded mean geometric run counts that the expected number of horizontal steps through the first m outer departures is O(m+1), uniformly for the strip starting point. Conditional on that number, Doob's L² inequality for W yields

    E max_{i≤m}|X_i−X_start|² ≤ C(m+1).                          (6)

These two bounds are properties of the excursion-index skeleton, not calendar-time independence claims.

## 3. Elementary vertical local-time controls

For SSRW, for every fixed y and positive integer p,

    E L_y^S(v)^p ≤ C_p (v+1)^(p/2).                              (7)

Expand its p-th power, order the time indices (multiplicity at most p!), and bound the joint probability by the Markov product of return or transition probabilities ≤C(s+1)^(-1/2). The sum over ordered gaps is at most the product of p sums up to v, proving (7), uniformly over starting positions.

For completeness, the local-time invariance and LIL used here follow from discrete Tanaka's formula. With sgn(0)=0,

    |S_v−y| = |S_0−y| + A_v + L_y^S(v),
    A_v = Σ_{j<v} sgn(S_j−y)(S_{j+1}−S_j).

The nonzero increments of A, in their own clock v−L_y(v), form a SSRW, since their conditional signs are fair at successive predictable nonzero-step times. Local time tends to infinity but L_y(v)/v→0 a.s. by (7) with sufficiently high p and Borel–Cantelli on dyadic v, using monotonicity. The nonzero clock is unbounded and takes every integer value. The compensator L_y grows by one only when |S_j−y|=0 and A does not change then. The difference of L_y from max(0,−|S_0−y|−min_{j≤v}A_j) is between 0 and 1: the lower bound follows from nonnegativity of every earlier |S_j−y|, and for the upper bound use the last increment of L_y, when the previous compensated sum was zero. Consequently the standard SSRW LIL and Donsker theorem for its running minimum, with the asymptotically identity time-change clock, imply

    limsup L_y(v)/√(2v log log v)=1 a.s.,
    (L_y(floor(vt))/√v) ⇒ (L_t^B(0))                              (8)

locally uniformly after interpolation. For Brownian motion the running negative minimum process has the same law as its local-time process by the reflection construction/Tanaka and Lévy's identity. In particular L_1^B(0) has law |Z|. The upper LIL for the running minimum follows from the upper LIL at all times and the lower from the subsequence attaining the lower LIL.

The difference of L_y(v) and L_z(v) is O(1) plus the difference of the Tanaka martingales. That difference has bounded increments and quadratic variation bounded by a constant times the sum of visits to the finite levels between y,z. By (8) this bracket is O(√(v log log v)) a.s. On dyadic v, stop at bracket v^(3/4); that stopping is eventually unnecessary on the a.s. set. The martingale maximal second moment bound alone at threshold v^(7/16) yields O(v^(-1/8)) summable over dyadic v. Hence L_y(v)−L_z(v)=o(√v) a.s. uniformly along all integer v. Exactly the same martingale argument for the signed count of outward versus inward departures from a boundary row shows each specified outward departure count differs from half its row's local time by o(√v). When l=u both directions qualify and no half factor is needed. Omitting at most one unfinished outer excursion,

    K_n = L_0^S(V_n) + o(√n) a.s.                                (9)

A fixed origin not in the strip does not affect this formula, by the local-time difference just proved.

For the horizontal clock, the number of active-row visits in the first n vertical steps is O(√(n log log n)) a.s. by (8), and has every p-th moment O(n^(p/2)) by (7) and the bounded number of active levels. At each such visit the horizontal geometric count can be dominated, using independent uniforms in active-visit order, by iid geometric variables with the fixed smallest success parameter 2 min_B p_y. A partial final run is bounded by the full final run. The ordinary SLLN and the moment bounds for sums of iid geometric counts imply

    H_n=O(√(n log log n)) a.s.,  E H_n^p ≤ C_p(n+1)^(p/2).          (10)

For the expectation bound one can condition on the entire relevant vertical path and the set of active epochs, independent of the uniforms, and use the active count through vertical epoch n inclusive. In particular V_n/n→1 a.s.

## 4. A uniform dyadic sandwich

Set N=2^k and define, for large N,

    m_N=ceil(√N (log N)^(1/4)),
    b_N=ceil(√N (log N)^(1/4)),
    a_N^−=floor(N^(1/4)/(log N)^2),
    a_N^+=ceil(N^(1/4)(log N)^3).

By (8)–(10), almost surely eventually for all n∈[N,2N], K_n≤m_N. The ordinary vertical SSRW LIL also ensures every actually visited excursion depth through time 2N is ≤b_N, including the incomplete depth (outside-start segment treated separately as above). The factor log^(1/4) eventually dominates every constant times sqrt(log log N).

For signs ± define the auxiliary independent marks

    Y_{i,N}^±=(min(M_i,b_N)−a_N^±)_+.

For each fixed N they are iid with

    E Y_{i,N}^± = Σ_{h=a_N^±+1}^{b_N}1/h
                = (1/4)log N + O(log log N),
    E (Y_{i,N}^±)^2 ≤ C b_N.

By Doob's maximal inequality for the centered iid prefix sums, for each η>0,

    P(max_{m≤m_N}|Σ_{i≤m}(Y_{i,N}^±−E Y_{i,N}^±)|>η√N log N)
       ≤ C m_N b_N/(η² N log² N)
       = O_η((log N)^(-3/2)).

This is summable over dyadic N. Borel–Cantelli and a countable sequence η↓0 prove, simultaneously for both cutoffs,

    sup_{m≤m_N}|Σ_{i≤m}Y_{i,N}^±−(m/4)log N|
       = o(√N log N) a.s.,                                      (11)

since the deterministic total bias is O(m_N log log N). The truncation is crucial: no independent random-time stopping of heights has been assumed.

For m completed excursions, the exact outside-strip range is the sum over pairs (horizontal coordinate, departure side) of the largest depth among excursions in that bucket. The two sides are disjoint and each excursion visits every integer depth up to its maximum. On the actual n∈[N,2N], all completed depths are ≤b_N.

Upper bound: each bucket maximum is at most a_N^− plus the sum of Y^- in its bucket. By (6),

    P(max_{i≤m_N}|X_i−X_start|>N^(1/4)log N)
       ≤ C(m_N+1)/(√N log² N)
       = O((log N)^(-7/4)).

Borel–Cantelli thus bounds the total number of buckets eventually by O(N^(1/4)log N), since positions are integers and there are only two sides. Its product by a_N^− is O(√N/log N). Therefore the completed outside range is at most Σ_{i≤K_n}Y^-_{i,N}+o(√N log N).

Lower bound: for any finite list of nonnegative numbers, its sum minus maximum is at most the sum over pairs of their minima, by retaining all pairs involving a largest item. Let

    D_N=Σ_{1≤i<j≤m_N}1{X_i=X_j} min(Y^+_{i,N},Y^+_{j,N}).

Dropping the side equality only increases the error upper bound. The collision event is independent of both marks by Section 2, and

    E min(Y^+_{i,N},Y^+_{j,N})
       ≤ Σ_{h≥1}(a_N^++h)^(-2) ≤ C/a_N^+ .

By (5), E D_N≤ C m_N^(3/2)/a_N^+
= O(√N (log N)^(3/8−3)). Markov's inequality at η√N log N is summable over dyadic N. Thus D_N=o(√N log N) a.s. An actual bucket maximum of depths dominates the maximum of the corresponding Y^+, and the sum of all bucket maxima is at least Σ_{i≤K_n}Y^+_{i,N}−D_N.

Combining the two inequalities and (11), uniformly in n∈[N,2N], the completed outside-strip range is

    (K_n/4)log N+o(√N log N).

A partial outer excursion adds at most the largest actual vertical displacement plus a fixed strip constant, O(√(N log log N)) a.s. The inner-strip range has at most (u−l+1)(H_n+1) sites, also O(√(N log log N)) a.s. Replacing log N by log n costs at most O(m_N). Thus

    R_n=(K_n/4)log n+o(√n log n) a.s.                             (12)

and (9) proves (1).

## 5. Weak convergence and almost-sure fluctuations

The uniform clock convergence V_floor(nt)/n→t on compact time intervals follows from (10) and monotonicity. Apply (8) by continuous mapping to the random clock; no independence is needed because the rescaled clock tends to the identity. For (1)'s error, the maximum over k≤nT of its absolute value divided by √n log n tends to zero a.s.: beyond a fixed random threshold each is bounded by η√k log k, and the finitely many remaining errors vanish after normalization. For t bounded away from zero, log floor(nt)/log n→1 uniformly; near zero use monotonicity of R and L and continuity at zero of the limit. This proves (2).

The full vertical clock V_n attains every integer and V_n/n→1. Therefore (8) and (1) give the exact limsup in (4). For the liminf, the independent outer excursion durations τ_i (vertical-step length) have tail ≥c/√t for t large, the classical SSRW first-return tail from the reflection principle or Catalan count. For every integer A>0, infinitely many τ_i>A i² a.s. by Borel–Cantelli for independent durations. At the physical time n_i completing the i-th outer excursion, n_i≥τ_i and K_{n_i}=i. Equation (12) implies along that subsequence R_{n_i}/(√n_i log n_i)≤1/(4√A)+o(1). Nonnegativity and a countable intersection over A prove the liminf. This does not assert a sharper Chung-type lower-envelope law.

## 6. Uniform integrability and moments

We establish bounded L^p norms of R_n/(√n log n) for every fixed finite p≥1. This supplies UI for all powers and (3). K_n is bounded by the total departures from l and u through vertical epoch n, so E K_n^q≤C_q(n+1)^(q/2) for every integer q by (7). Put b=max(1,floor√n). Regardless of dependence between K_n and the heights, the completed outside range is bounded above by

    Σ_{i≤K_n}min(M_i,b) + J_n M_n^*,

where J_n=Σ_{i≤K_n}1{M_i>b} and M_n^*=2 max_{j≤n}|S_j−S_0|+C is an upper bound on actual completed and partial depths from the strip. The SSRW maximal moment inequality yields ∥M_n^*∥_q=O_q(√n) for every q≥1 (use the L^p martingale maximal bound for p>1 and SSRW moments). The initial outside-start segment and incomplete excursion add at most O(M_n^*), the inner strip at most C(H_n+1).

We give explicit random-prefix moment control. Let Z_i=min(M_i,b) and I_i=1{M_i>b}. Then E Z_i≤C log(n+2), E Z_i^a≤C_a b^(a−1) for integer a≥2, and E I_i≤1/b. By expanding integer q-th moments of independent sums and collecting the distinct indices (each group of multiplicities sums to q), for m≤ceil(2^j b),

    ∥Σ_{i≤m} Z_i∥_q ≤ C_q (1+2^j)b log(n+2),
    ∥Σ_{i≤m} I_i∥_q ≤ C_q(1+2^j).

Indeed a group with d distinct indices contributes at most C_q m^d b^(q−d) log^(d)(n+2) in the former and C_q(m/b)^d in the latter. Now partition according to K_n≤b or 2^(j−1)b<K_n≤2^j b (j≥1). On each event use the corresponding deterministic prefix sum. Hölder's inequality bounds the L^p norm of that sum restricted to the event by its L^(2p) norm times P(K_n>2^(j−1)b)^(1/(2p)) (use integer ceilings for these exponents if needed). By (7) this probability decays at every polynomial rate in 2^j. Choose q>4p+2 for its Markov bound and sum over j by Minkowski's inequality. We obtain ∥Σ_{i≤K_n}Z_i∥_p=O_p(√n log(n+2)) and ∥J_n∥_p=O_p(1). Another Hölder inequality bounds J_n M_n^* in L^p by O_p(√n), without any independence. By (10) the inner strip is harmless. Thus all normalized range moments are uniformly bounded. Combined with (2), all moments of the normalized range converge to those of |Z|/4. The first moment equals √(2/π)/4=1/(2√(2π)), precisely the known Pach–Tardos coefficient for ordinary comb.

## 7. Source scope and mechanism

The strong approximation (1) answers the ordinary comb range question and extends it to every fixed finite active-row system. The coefficient is generated by the iid excursion height tail 1/h integrated between horizontal collision scale n^(1/4) and vertical clock depth n^(1/2). The crucial squeeze is not a replacement of each tooth by one typical excursion count; it controls the aggregate loss when multiple deep excursions visit the same tooth. The finite internal strip only changes constants in collision and horizontal spread bounds, so the leading log coefficient is universal within the stated class.

We do not claim to settle the half-plane half-comb part of Q12, the general anisotropic range Q10, or a precise lower-envelope law. No claims of external mathematical acceptance or settled priority are made.