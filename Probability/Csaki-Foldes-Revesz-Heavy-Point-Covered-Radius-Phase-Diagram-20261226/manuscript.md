# Covered balls around heavy points of transient random walks: the sharp threshold-dependent power law

Research manuscript, 26 December 2026. The proof passed independent internal cold mathematical audits, including director review. No external peer-review or Lean-verification claim is made; priority remains provisional.

## Abstract

Csáki, Földes and Révész (2007) conjectured that the radius of a fully visited ball around every heavy point of a transient symmetric lattice walk is at most a logarithmic power with exponent 1/(2d−4). Their heavy-point set permits a vanishing relative deficit δ_n in the maximal local-time scale. We show that the answer depends essentially on this deficit. Under their exact moment and irreducibility assumptions, an all-point bound relates the covered radius to the local-time deficit. For δ_n=(log n)^−a, 0<a<1, we prove almost surely that the maximal covered radius around these heavy points has exact logarithmic exponent max{1/2,1−a}/(d−2). Thus the conjectured upper exponent is true for a≥1/2 and false for a<1/2, in every dimension d≥3. For genuinely near-maximal thresholds it is true more generally. The key estimate is an exponential shell-occupation bound for returning excursions, applied independently to the forward and reversed past of a candidate center. Sharp lower bounds use truncated returning excursions and repeated diffusive segments conditioned to end in an inner ball.

## 1. Exact source, model, scope and priority

Endre Csáki, Antónia Földes and Pál Révész, On the behavior of random walk around heavy points, arXiv:math/0605221v2, March 13 2007, https://arxiv.org/pdf/math/0605221, p5 immediately after Corollary 1.2. The source conjectures that for j∈B_n, the fully covered radius R(n,j) is at most (log n)^((1+ε)/(2d−4)); a natural rigorous reading is eventually almost surely, uniformly in j, for every ε>0. Their Theorem 1.2 sets k_n=(1−δ_n)λ log n, B_n={j≤n: ξ(S_j,∞)≥k_n}, with δ_n>0 nonincreasing and an auxiliary nondecreasing r_n satisfying bounded r_[cn]/r_n and
    r_n^(2d−4) log log n/log n→0, δ_n r_n^(2d−4)→0.       (source 1.22–1.23)
Their lower bound Corollary 1.2 is based on uniform local-time profiles below the critical radius. These hypotheses permit δ_n=(log n)^−a for every a>0, by choosing for instance r_n=(log n)^b with 0<b<min{1,a}/(2d−4). However, selecting r_n close to the critical scale for every ε requires a more restrictive δ_n. We explicitly distinguish the literal threshold hypotheses from the intended near-maximum regime; we do not dispute Theorem 1.2 under its stated hypotheses. The source Theorem 1.3 gives infinitely many heavy points with an unvisited site at critical radius, not the all-points upper bound addressed here.

Model: S_n is the walk with S_0=0 and iid symmetric increments on Z^d, d≥3. The support generates Z^d (called aperiodicity in the source, distinct from strong aperiodicity). Use their moment assumptions (1.5–1.7): finite second moment if d=3, finite second log moment if d=4, finite (d−2)th absolute moment if d≥5. In particular covariance is positive definite. Let ||x|| be the fixed covariance ellipsoid norm of source (1.2), and B(r)={x∈Z^d:||x||≤r}. The source's comment about simple walk norm is immaterial to constant factors. Let
    ξ(x,∞)=Σ_{i≥1} 1{S_i=x}, q=P_0(T_0^+<∞)=1−γ∈(0,1),
    λ=−1/log q.
Here T_0^+ is first strictly positive return time. Source (1.9), under precisely these moments, gives
    G(x)=Σ_{t≥0}P_0(S_t=x) ≍ (1+||x||)^(2−d).            (1)
Positive constants depending on the increment law can change throughout. The identity h(x)=P_x(T_0<∞)=G(x)/G(0) for x≠0 is by the strong Markov property, and G(0)=1/γ. Symmetry and irreducibility ensure q>0.

Earlier work on unrestricted ball covering includes P. Erdős and P. Révész, *Three problems on the random walk in Z^d* (1991), and P. Révész, *Covering problems*, Theory of Probability and Its Applications 38 (1993), 367–379, DOI 10.1137/1138034, https://doi.org/10.1137/1138034. These consider balls without the additional near-maximal local-time constraint. The conventional literature search on 26 December 2026 for the exact paper, conjecture, heavy-point covered-ball radius upper bound and author names did not find an exact solution of this threshold-dependent problem. Broader specialist archives were not exhaustively checked. Primary-source priority and related work are credited; no first-priority claim.

## 2. Results

Define R(n,j) as the supremum of r≥0 such that S_j+B(r) is entirely contained in {x:ξ(x,∞)>0}; if no r is feasible put R=0. The dependence on n only indexes the eligible centers. Set M_n=max_{j∈B_n}R(n,j), with empty maximum zero.

**Theorem A (all-point upper bound).** Almost surely, for all sufficiently large n, simultaneously for all integers 0≤j≤n,

    R(n,j)^(d−2) ≤ C {√log n + [log n−ξ(S_j,∞)/λ]_+},     (2)

for a deterministic finite C depending only on the walk. In particular, for every choice δ_n≥0 (not necessarily monotone), simultaneously for every heavy center at large n,

    R(n,j) ≤ C' [√log n+δ_n log n]^(1/(d−2)).               (3)

If δ_n=O((log n)^−1/2), this is the sharp conjectured critical power without an ε loss. More generally if δ_n≤(log n)^(−1/2+o(1)), it proves the conjectured bound for every ε>0. This includes any threshold deficit permitting the source's near-critical lower profile hypotheses for all ε>0.

**Theorem B (sharp power diagram).** For δ_n=(log n)^−a, 0<a<1, almost surely B_n is nonempty for all sufficiently large n and

    lim_{n→∞} log M_n/log log n = max{1/2,1−a}/(d−2).      (4)

In particular, for each 0<a<1/2, there exists ε>0 such that, almost surely for every sufficiently large n, some j∈B_n has
    R(n,j) > (log n)^((1+ε)/(2d−4)).
These δ_n satisfy the literal source (1.23) with auxiliary r_n as above; hence they give actual counterexamples to the conjectured uniform upper bound under that unrestricted definition. When 1/2≤a<1, the conjectured exponent holds and is exact. The theorem does not assert nonemptiness at every n for a≥1.

## 3. Elementary potential bounds

We use the following consequences of (1) and the heat kernel upper bound
    sup_x P(S_t=x)≤C(1+t)^−d/2.                            (5)
For completeness (5) follows from Fourier inversion: the characteristic function φ on the torus is real by symmetry; |φ|=1 occurs only at finitely many points, in fact at most two, because the support generates Z^d and symmetry force φ=±1 and a character fixed on all generators is unique. Near each modulus-one point its absolute value equals |φ(θ)| near zero; finite positive definite covariance gives |φ(θ)|≤1−c|θ|² locally. Away from these points compactness gives strict contraction. Integration of |φ|^t proves (5), including possible period two. Thus
    P_0(T_0^+>L,T_0^+<∞) ≤ Σ_{t>L} P_0(S_t=0)
                         ≤ C L^(1−d/2).                 (6)

For r large define shell A_r=B(r)\B(r/2), with the inner boundary omitted; its cardinality is between c r^d and C r^d. This follows from standard lattice cube comparison and the ellipsoid's volume; constants fixed. For every y∈A_r,
    Σ_{x∈A_r} G(x−y) ≤ C r²,                             (7)
by (1) and counting lattice distances in dyadic shells, since all differences have norm≤2r. Also Σ_{x∈A_r}G(x)≤C r² and Σ_{x∈A_r}G(x)^2≤C r^(4−d). For x,y∈A_r, h(x)/h(y) bounded above and below by law-dependent constants. The escape probability g(y)=1−h(y)≥1/2 on A_r for all large r.

## 4. Exponential moment of a returning excursion and terminal escape

A walk from 0 decomposes into N finite returning excursions from 0, followed by one infinite terminal path conditioned not to return. N has law P(N=m)=γ q^m for m≥0. Conditional on N=m, the finite excursions are independent with law conditioned on T_0^+<∞, and the terminal path is independent with law conditioned on T_0^+=∞. This is the exact strong Markov decomposition, irrespective of self-loops.

Let L_A be the number of visits to A_r in a single finite returning excursion. Before the first strictly positive return, conditional expectation of visits at x weighted by the later event of returning is at most G(x)h(x). Indeed count each time t<T_0^+ at x and apply the Markov property with h(x); summing unrestricted visits gives G(x). Thus
    E[L_A | T_0^+<∞] ≤ q^−1 Σ_{x∈A_r}G(x)h(x)
                       ≤ C r^(4−d).                    (8)
Starting from y∈A_r under the conditioned path to 0, the expected number of future shell visits before hitting 0, including the start if desired, is at most
    h(y)^−1 Σ_{x∈A_r} G(x−y)h(x) ≤ C r².                 (9)
This is the usual killed-chain h-transform, or directly the Markov property with subsequent hit probability. Similarly, for the initial terminal path from 0 conditioned on no positive return, the expected shell count is ≤γ^−1 ΣG(x)≤Cr²; after a shell visit at y, future expected shell count is at most g(y)^−1 Σ_{x∈A_r}G(x−y)g(x)≤Cr². These bounds are uniform across the visited shell points.

Here is the discrete exponential-moment argument, so no external Khasminskii theorem is needed. In a Markov path stopped at an absorbing time (including its conditional h-transform), let L count visits to a set, with initial mean at most b and expected number of strictly future visits from a visited state at most B. For integer k≥1, expand binom(L,k) as the sum over strictly increasing visit times. Applying the Markov property at each chosen visit yields E binom(L,k)≤b B^(k−1), inductively (nonnegative sums justify all interchanges). Therefore for t≥0 with tB<1,
    E(1+t)^L = Σ_{k≥0}t^k E binom(L,k)
              ≤ 1+bt/(1−Bt).                            (10)
Use t=exp(θ)−1 with θ=c_0/r², c_0>0 chosen deterministic sufficiently small that Bt≤1/2 in both types of excursion. Equations (8)–(10) yield
    E exp(θ L_A) ≤ exp(C_1 r^(2−d))  (one return),
    E exp(θ L_A) ≤ C_2              (terminal escape),   (11)
with constants uniform for all large r. All shell local times exclude origin so endpoints at zero play no role. Local time is almost surely finite by transience.

## 5. Double-sided heavy-point joint estimate

Fix integer j≥0. The walk relative to S_j for times j,j+1,... has the law of a full walk from 0. The reversed relative past for times j,j−1,...,0 has iid increments with the same law by symmetry, independent of the future increments. Extend the reversed past with fresh independent increments after its j-step end, on an enlarged probability space for this one fixed j. We obtain two independent full walks starting at 0 whose union contains the original complete path translated by −S_j. Every visit of the original to the center except possibly the time j itself maps to a positive time of one of these two walks. The actual local time ξ(S_j,∞) (which excludes time0) is therefore ≤1+N_1+N_2, where N_i count strictly positive returns in the respective full paths. This is an upper coupling only, not an assertion of equality or independence across choices of j.

Let m=N_1+N_2. Its probability is γ²(m+1)q^m by independent geometric tails. Conditional on m and any split, there are m independent finite returning excursions and two independent terminal paths. Write L for total shell occupation across the two paths. If R(n,j)>r then all sites of B(r), hence A_r, are covered in the union, so L≥|A_r|≥c r^d. Conditional Chernoff with (11) gives
    P(L≥|A_r| | m) ≤ C_2² exp[−c_2 r^(d−2)+C_1 m r^(2−d)].
For any integer K≥1, the event ξ(S_j,∞)≥K implies m≥K−1. Sum the resulting geometric series with ratio q exp(C_1 r^(2−d))<1, uniformly bounded away from one for large r. This yields
    P(ξ(S_j,∞)≥K, R(n,j)>r)
      ≤ C_3 (K+1) q^K exp[−c_2 r^(d−2)+C_4 K/r^(d−2)].   (12)
For K=0 the same bound with K+1=1 and q^0=1 follows from summing from m=0. All constants independent of j and n. The auxiliary extension can be constructed separately for each j because only its marginal upper probability is used.

## 6. Uniform upper bound by dyadic epochs and all thresholds

Put N=2^l, L=log(2N). For every integer K in 0≤K≤floor(λ L), set
    b=L−K/λ≥0, r(K)^(d−2)=A(√L+b),                       (13)
with a large deterministic A. Sum (12) over j≤2N; there are at most 2N+1. Since q^K=exp(−K/λ), the linear prefactor is at most C(L+1) exp(b). The positive correction C_4K/r^(d−2)≤C_4λ√L/A, while the negative term equals −c_2 A(√L+b). Choose A so that c_2 A≥2 and c_2 A−C_4λ/A≥1. Thus for any K the total probability is ≤C(L+1)e^−√L. Sum over O(L+1) choices of K to get C'(L+1)^2e^−√L, summable in l. Borel–Cantelli gives simultaneously for all such K and j≤2N at every sufficiently large dyadic epoch,
    ξ(S_j,∞)≥K ⇒ R(n,j)≤r(K). 
For n∈[N,2N], put k=ξ(S_j,∞) (integer), K=min(k,floor λL). Then b=L−K/λ≤[log n−k/λ]_+ + log 2 +1/λ. Also √L≤C√log n. Substitution proves (2). For heavy j, [log n−k/λ]_+≤δ_n log n provided δ_n≥0, proving (3). The implication applies simultaneously to all numerical thresholds, without requiring δ_n deterministic or regular. If B_n excludes j=0, this only strengthens the bound.

## 7. A low-cost mechanism for covering an entire ball

A ball of radius r can be covered by a walk segment starting at its center at probability at least
    exp[−C r^(d−2) log(2r)]                               (14)
in a deterministic number O(r^d log(2r)) of steps, under our full model. We prove this using endpoint-conditioned diffusive segments rather than confinement or cover-time theorems.

Choose T=ceil(A_0 r²) with large fixed A_0. Uniformly for x,y∈B(r), expected visits to y by a walk starting at x up to time T are at least c r^(2−d): indeed G(y−x)≥c' r^(2−d) by (1), and (5) bounds the tail after T by C T^(1−d/2). Take A_0 so large that tail≤(c'/2)r^(2−d). Conditional on first hit by time T, expected number of visits thereafter including hit is at most G(0); thus the probability of hitting y at some time ≤T is at least c'' r^(2−d), including start when x=y.

For any integer t∈[T,2T], any start y∈B(r), the probability of ending in B(r) after t steps is ≥c_3>0 uniformly for large r. This follows from the multivariate CLT with nondegenerate covariance and compactness: if no such c_3 existed, choose a subsequence t/r²→τ∈[A_0,2A_0] and y/r→z∈the compact real unit ellipsoid. Then (y+S_t)/r converges in distribution to a nondegenerate normal translated by z, giving a strictly positive limiting probability of B(1) by zero boundary mass. Lattice periodicity poses no issue for the CLT. The same holds from x∈B(r) at time 2T.

Now for a 2T-step segment from x∈B(r), the event of hitting any prescribed y∈B(r) by T and ending in B(r) at 2T has probability ≥c_4 r^(2−d), by the strong Markov property at first hit, as the remaining time is in [T,2T]. Let Q_x denote the full segment path law conditioned on its endpoint lying in B(r); this event itself has probability at least c_3. Under Q_x the hit probability is still at least c_4 r^(2−d), since dividing by a probability≤1 only increases it.

Concatenate J=ceil(A_1 r^(d−2) log(2r)) such conditioned segments, each from the previous endpoint. This defines a Markov path law Q supported on all endpoints lying in B(r). For each target y, conditional probability given earlier segments of missing it in the next is at most 1−c_4 r^(2−d), so union bound over |B(r)|≤Cr^d gives
    Q(all targets hit) ≥ 1−Cr^d exp(−c_4 J r^(2−d)) ≥ 1/2
for large r and sufficiently large A_1. For every concatenated path with all prescribed endpoints in B(r), the original unconditioned path law P equals its Q-law times the product of the J original endpoint probabilities from the respective starts, at least c_3^J. This Radon–Nikodym identity is simply the chain rule for each conditioned segment. Thus original probability of coverage by 2TJ steps is at least (1/2)c_3^J, proving (14). No requirement of ending at the center is imposed.

## 8. Independent blocks: large covered radii at heavy points

Fix 0<a<1 and δ_n=(log n)^−a. At a dyadic N=2^l choose the integer heavy threshold
    k=ceil(λ (1−δ_(2N)) log(2N)).
For sufficiently large N, k≍log N. Let U=ceil((log(2N))^D) with fixed D sufficiently large depending on d and radii used below. Define q_U=P(T_0^+≤U). By (6), 0≤q−q_U≤C U^(1−d/2), so choose D to ensure k U^(1−d/2)→0. Then q_U^k≥(1/2)q^k for large N, and
    q^k ≥ q (2N)^−1 exp[(log(2N))^(1−a)].                (15)
Demanding k successive return excursions, each of length≤U, has precisely probability q_U^k and fits within kU steps. The strong Markov property ensures the subsequent walk from the last return is fresh, and the conditional first k paths are independent truncated returning excursions.

Case I, radius below 1/(2d−4) logarithmic exponent. We show the k truncated returning excursions themselves cover the ball. For x≠0 put T_x first hit of x from 0. The expected visits to x before first positive return to 0 equal γ G(x), by the renewal identity
    G(x)=E_0[Σ_{t<T_0^+}1{S_t=x}]+qG(x).
At the first hit of x before returning, the expected subsequent number of visits there before return, counting hit, is at most G(0). Hence
    P_0(T_x<T_0^+)≥γ G(x)/G(0)=h(x)/G(0).
The further event of eventual return has probability h(x) conditional on this hit, by strong Markov. Therefore
    P_0(T_x<T_0^+<∞) ≥ h(x)^2/G(0)
                       ≥ c(1+||x||)^−2(d−2).             (16)
For r=(log(2N))^b with 0<b<1/[2(d−2)], the truncated probability P(T_x<T_0^+≤U) differs from the left side by at most C U^(1−d/2). By taking D still larger, this tail is at most half the lower bound c(1+r)^−2(d−2), uniformly for x∈B(r). Conditioning on return≤U only increases the resulting bound. Consequently the probability that all sites of B(r) have been hit after k such excursions is at least
    1−C r^d exp[−c k(1+r)^−2(d−2)]→1.
The origin is visited by each return; the union bound concerns nonzero x only. Thus for large N a block of length kU beginning at any site has probability ≥(1/4)q^k of providing both a heavy center and a covered ball of radius r around it.

Case II, radius below (1−a)/(d−2) logarithmic exponent. Let instead r=(log(2N))^b with 0<b<(1−a)/(d−2). After k truncated returns as above, enforce the coverage event (14) from the same center during the next deterministic W=O(r^d log(2r)) steps. By strong Markov at the last return, the two probabilities multiply, giving probability at least
    (1/2) q^k exp[−C r^(d−2) log(2r)].
The total random completion time is ≤kU+W. If the last return occurs before kU, start the second stage immediately, not at kU; the whole event is measurable within the stated deterministic block. Padding the end of the block imposes no further condition. The exponent of the cover cost is o((log N)^(1−a)) by the strict choice of b.

In either case fix deterministic block length B_N=kU (+W in Case II). There are floor((N−1)/B_N) disjoint increment blocks inside times ≤N, starting at time j=1+t B_N for t≥0 (skip j=0 if desired). Both defining events depend only on relative increments within their block, and hence are mutually independent despite the random positions of the starting centers. In Case I the success probability is ≥(1/4)q^k; in Case II the stated lower bound. In both, B_N is at most a fixed polynomial in log N times log log N, and by (15) the expected success count is at least exp(c (log N)^(1−a)) for large N: the polylogarithmic denominator and the cover cost are negligible. Thus probability all fail is at most
    exp[−exp(c (log N)^(1−a))],
summable in l. Borel–Cantelli gives a successful block for every sufficiently large dyadic epoch, almost surely. Its starting center j≤N has actual ξ(S_j,∞)≥k, and its entire B(r) is covered by positive-time visits within the block. Hence it is eligible for B_n simultaneously for all n∈[N,2N]: the real threshold λ[(log n)−(log n)^(1−a)] is increasing for large n and at most k on that interval. Its covered radius is ≥r, and r is comparable to (log n)^b. This proves eventual nonemptiness and lower bound liminf log M_n/loglog n≥b for each b less than either of the two claimed exponents. Take a countable sequence of b approaching the larger exponent to obtain the exact lower bound in (4). The upper bound in (4) follows from (3) because √log n+δ_n log n has power max{1/2,1−a}. All probability-one events may be intersected for these countably many choices of b.

Finally, if a<1/2, choose ε>0 with (1+ε)/2<1−a and choose b strictly between (1+ε)/(2d−4) and (1−a)/(d−2). Case II gives a center with larger radius for every large n, disproving the source's uniform conjecture for this allowed threshold. For a≥1/2 the all-points upper conclusion is affirmative by (3), regardless of whether the heavy set is ever empty. This proves the claimed sharp power diagram and the precise conditional status of the original conjecture.

## 9. Scope and further verification

This manuscript proves exact almost-sure power exponents, not exact lower-order constants or the full distribution of the largest radius. Our lower threshold analysis is stated for fixed 0<a<1; the all-point upper bound is uniform even when δ is not regular. The source Corollary 1.2 concerns every heavy center below a critical radius under auxiliary assumptions, which remains credited; our lower bound concerns existence of a sufficiently large covered ball in the heavy set for every sufficiently large n. We do not infer that every heavy center has the larger radius when a<1/2. The 2007 authors' intended very near-maximum threshold is covered affirmatively, whereas their literal more permissive (1.22–1.23) cannot imply the proposed universal upper bound.

Independent internal mathematical audits passed: exact source threshold interpretation, Green and Fourier heat-kernel estimates, shell h-transform factorial moments, double-sided independent extension and geometric summation, dyadic threshold-uniform envelope, conditioned-segment likelihood, and both independent-block constructions. No numerical or heuristic premise is needed. Independent expert review, formal verification and a definitive priority determination remain outstanding.
