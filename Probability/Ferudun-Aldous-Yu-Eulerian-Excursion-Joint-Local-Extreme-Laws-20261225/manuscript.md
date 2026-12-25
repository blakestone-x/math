# Joint local laws and Gumbel extremes for root excursions of a uniform Eulerian circuit on the complete bidirected graph

Research manuscript, December 25, 2026. Two independent internal mathematical audits passed; no external peer review or formal verification is claimed. This addresses the explicit remaining Problem 8.2 in Alper Ferudun, *Excursion Lengths in a Uniform Eulerian Circuit of the Complete Graph: Aldous's Conjecture Holds if and only if i=o(n^{3/2})*, EulerSolve AMR-096-0015, version1.1 (September 30, 2026), DOI10.5281/zenodo.23051216. Ferudun's earlier theorem already resolves the original Aldous–Yu example(a) first-moment conjecture with a substantially larger sharp relative-asymptotic range, so no first claim of that conjecture is made. This note proves asymptotic independence at fixed numbers of excursions, including the small-count/large-tail regimes needed for fluctuation and extreme laws. It does not solve every growing-dimensional joint statistic or the torus case.

## 1. Statement

Take the loopless complete bidirected graph on n≥3 vertices, with each directed arc appearing once. Choose a uniform Eulerian circuit (cyclic ordering of the arcs) and fix root v. Cut at all departures from v into n−1 root excursions. To order them, independently choose a uniform root departure as the beginning of the tour and read cyclically. Let L_1,...,L_(n−1) be their arc lengths. The n−1 lengths sum to n(n−1), so mean n, and each length≥2. These are the correct counts for the bidirected complete graph; Aldous–Yu's 2014 example(a) interchanged n and n−1 in that sentence, already corrected by Ferudun.

**Theorem.** For every fixed integer q≥1 and fixed B>0, uniformly over all integers 2≤i_j≤B n log n,

    P(L_1=i_1,...,L_q=i_q)
     = n^(-q) exp(−Σ_j i_j/n)(1+o(1)).                      (1)

In particular for every fixed q,

    (L_1/n,...,L_q/n) ⇒ independent Exp(1) variables.        (2)

The empirical probability distribution (n−1)^(-1) Σ_j δ_(L_j/n) converges weakly in probability to Exp(1). For any fixed number of pairwise distinct integer sequences i_1(n),...,i_s(n)≥2 such that i_a(n)/n→x_a∈[0,∞), their excursion counts

    N_i=Σ_j 1{L_j=i}

converge jointly to independent Poisson variables with means e^(-x_a). Distinct sequences may have identical limits x_a. In particular (N_2,...,N_k) converge to independent Poisson(1) for each fixed k≥2, giving

    P(min_j L_j > k) → e^(-(k−1)), k=2,3,... .               (3)

For the maximum,

    P(max_j L_j/n−log n <= b) → exp(−e^(-b))                 (4)

for all real b. More generally the counts of centered lengths L_j/n−log n in any fixed finite disjoint intervals (a,b] with real a<b≤∞ converge jointly to independent Poisson variables of means e^(-a)−e^(-b), with e^(-∞)=0. This finite-dimensional extreme-count limit holds jointly and independently in the limit of any finite collection of the above distinct local counts N_(i_a(n)) with i_a(n)/n bounded. This answers the longest-excursion question and the indicated local-count fluctuations in Ferudun Problem8.2, not a full joint finite-n formula or a CLT for arbitrary macroscopic empirical statistics.

The one-dimensional marginal case of (1) alone is a weaker rederivation of Ferudun's first-moment result: for every fixed B it gives E N_i∼e^(-i/n) uniformly 2≤i≤B n log n. We include it as a necessary building block for the joint theorem, not a novelty claim.

## 2. Rooted circuit law and exact exchangeability

The last-exit description of Eulerian circuits, the usual directed BEST correspondence specialized to a complete balanced graph, can be proved directly. In a tour read starting at root v, order the outgoing arcs at each vertex in their usage order. The last outgoing arcs at the nonroot vertices form an arborescence directed to v. Indeed if a nonroot x has last departure to y≠v, the walk must depart y later (there is no terminal vertex other than v), so the last-departure indices increase along last-exit arcs until reaching v; this excludes cycles and guarantees rootward reachability.

Conversely choose any spanning tree T directed to v, any permutation of the n−1 arcs out of v, and independent permutations of the n−2 non-tree outgoing arcs at each x≠v placed before its reserved last tree arc. Following the resulting outgoing lists consumes arcs without replacement starting at v. It cannot get stuck first at a nonroot vertex, since equality of in/out degrees means a trail ending away from its start has consumed one more inbound than outbound there, so an unused outgoing arc remains. If stuck at root, the consumed arcs constitute a closed trail and unused arcs are balanced at every vertex. Suppose an unused arc remains, departing some x≠v. Then its reserved last-exit tree arc is unused too (lists are consumed in order); its head has an unused incoming arc and therefore an unused outgoing arc. Following the tree arc repeatedly reaches v with an unused outgoing arc, contradiction. Thus every arc is used. Tracking outgoing lists gives a bijection between rooted tours and choices of this tree and these permutations. Each spanning tree contributes exactly (n−1)![(n−2)!]^(n−1) choices, so a uniform rooted tour is obtained by drawing T uniform among labeled spanning trees and taking all these permutations independently uniform.

A cyclic tour with distinct directed arcs has exactly n−1 distinct linear representatives starting from v, one for each root outgoing arc. Thus choosing the cyclic tour uniformly and then uniform start yields the uniform rooted law above. If a conventional sampling fixes a particular starting arc, the unordered lengths and all symmetric statistics remain the same; we use the random root start for ordered marginals.

Furthermore the ordered excursion vector is exactly exchangeable under every permutation. Indeed each excursion is a directed closed trail from v to v with no intermediate v, and all excursions use disjoint arcs whose union is the complete arc set. Concatenating them in any order produces another valid rooted Eulerian tour. This is a bijection of the finite uniform sample space, with inverse the inverse permutation. It preserves the unordered length data and proves exchangeability. Tree T may change under this rearrangement; independence results below are not deduced by claiming that it remains fixed.

## 3. Small-use regime and one-excursion conditional estimates

We give explicit uniform estimates for the first fixed q excursions given the uniform last-exit tree and any already exposed history meeting a simple usage bound. Write n for a large integer, h=ceil((log n)^2). Fix q and B>0, choose a constant C>B+q+3, and let J=ceil(C n log n). Constants may depend on these fixed parameters. For a spanning tree of K_n, the Prüfer code says the root degree is 1+Bin(n−2,1/n), the number of children when directed toward root. Hence

    P(T has more than h root children)=o(n^(-A))              (5)

for each fixed A>0, by a binomial tail bound (e.g. P(Bin(N,p)≥s)≤(eNp/s)^s for s≥Np). All bounds below hold uniformly conditional on a fixed tree with ≤h root children.

We reveal the independently random outgoing lists only as entries are used. Given T and any initial revealed history, every unused nonreserved portion of a list remains uniform over its remaining entries, independently across vertices. This follows inductively from the uniform-permutation conditional law; the adaptive choice of which vertex list to expose next is measurable in previous reveals. Thus at current vertex x≠v with u_x<n−2 outgoing arcs used so far, the next arc is uniform among its n−2−u_x unused nonreserved arcs; at root it is uniform among n−1−u_v remaining arcs. We never reach the reserved final nonroot arc on the bounded-use events below. The deterministic last-exit tree can be conditioned on throughout.

Consider the j-th excursion, 1≤j≤q, conditional on its starting history and the tree, assuming each vertex has used at most (j−1)h outgoing arcs so far. This holds initially. During this excursion stop counting the process if an increment of more than h departures at any vertex occurs. For convenience let σ be first time (number of arcs in the current excursion) at which such an excess has occurred; if return happens earlier, set σ=∞. We analyze at most J steps. Before this stopping time, all usage counts ≤ jh, so the conditional probability of each particular destination at the next step is at most 2/n for large n, since denominators n−2−jh or n−1−jh are ≥n/2. This includes transition from root at first step, and whether a particular arc is even allowed is irrelevant for the upper bound.

There is a superpolynomial bound uniform in all these histories,

    P(σ≤J) ≤ ε_n,    ε_n=o(n^(-A)) for every fixed A.        (6)

Here and below conditional probabilities in this section use the fixed history and tree. To see (6), count visits/arrivals to a fixed vertex up to min(return,σ,J). Its departure count in this excursion is at most one plus the arrival count, including root at start. While process has not stopped, conditional probability of a given destination ≤2/n; extend indicators by zero once stopped. At the actual first excess transition, the bound still holds since pre-transition counts allowed. A Chernoff bound for these adapted Bernoulli indicators follows by iterating E exp(η I)≤1+(2/n)(e^η−1); equivalently their exponential moments dominated by Bin(J,2/n). Excess >h departures implies ≥h arrivals (using the bound of one initial departure). Their mean bound is 2J/n=O(log n) and h≈log² n. Union over n vertices gives at most n(e(2J/n)/h)^h=o(n^-A) all A. Boundary stop now ensures completed non-killed excursion adds at most h departures at every vertex, so it preserves the required usage cap for next excursion. This bound is uniform over j≤q and the permitted histories.

### Frozen bad set

Let A be the root's children in T. A nonroot vertex in A has its root arc reserved for last, hence it cannot return to root in the small-use regime. Let U be the vertices whose arcs into root were already used in earlier excursions. Exactly j−1 inbound arcs to root used (one per earlier excursion), distinct, so |U|=j−1. Define bad set B0=A∪U, |B0|≤h+q, frozen at this excursion's start. At any nonroot current vertex during a surviving excursion, the root arc has not been used within that excursion, because any arrival at root ends it. Thus while safe, from x∉B0 the root-return hazard is exactly 1/(n−2−u_x), and from x∈B0 it is zero. The possible overlap of A and U causes no complication. No probablistic independence of the current position and A or U is assumed; we bound their occupancy conditional on step-by-step survival.

### Conditional survival and local hazards

Let L denote current excursion length, S_t=P(L>t,σ>t), t=0,...,J. We have S_0=S_1=1 (loopless, h≥1). Let R_t=P(L=t,σ>t−1) for 2≤t≤J; define K_t=P(σ=t,L>t). The two causes of leaving the event of safe survival give

    S_t=S_(t−1)−R_t−K_t,                                    (7)

and sum K_t≤ε_n. Return and kill possibly coincide at a step; those returns are included in R_t because safe before the step, while K_t explicitly excludes them. This convention ensures disjointness in (7) and does not change actual-length estimates by more than ε_n. On safe history denominator ≤n−2 and ≥n−2−qh. Thus R_t≤a_+ S_(t−1), where a_+=1/(n−2−qh)≤2/n. Iterating (7) gives

    S_t ≥ (1−a_+)^t−ε_n ≥ n^(-2C−2)                       (8)

for sufficiently large n and all t≤J (the last inequality follows from a_+=(1+o(1))/n or the weaker bound with a small margin). This lower bound is why a superpolynomial kill probability is useful, not merely a generic high-probability statement.

For t≥2, the event that current vertex at t−1 lies in B0 and the excursion has survived safely to t−1 can arise only from a safe surviving history through t−2 and next destination in the fixed set B0. The first step from root also satisfies the per-destination bound. Hence

    P(L>t−1,σ>t−1, X_(t−1)∈B0)
       ≤ (2|B0|/n) S_(t−2).

From (7), S_(t−1)≥(1−a_+)S_(t−2)−ε_n (including t−1=1), and (8) therefore gives S_(t−2)/S_(t−1)≤1+O(1/n) uniformly. Dividing the last occupancy estimate by S_(t−1) proves that conditional bad-vertex probability is O((h+q)/n). Now, using the exact good-vertex hazard,

    R_t/S_(t−1) = n^(-1)(1+O_q(h/n)),  2≤t≤J,              (9)

because (n−2−u_x)^(-1) differs from n^(-1) by relative O(qh/n), and the bad fraction is O((h+q)/n). Also K_t/S_(t−1)≤ε_n n^(2C+2), superpolynomially small. The errors are uniform for every permitted tree, starting history, t, and j≤q. This derivation is conditional on survival, not an assertion that the vertex seen at that time is uniform without conditioning.

Using (7) again, for 2≤t≤J,

    S_t/S_(t−1) = 1−1/n+O_q(h/n²)+o(n^-A)                 (10)

for any fixed A. Starting S_1=1 and multiplying, the ratio of S_t to (1−1/n)^(t−1) is 1+O_(q,C)(h J/n²)=1+O_(q,C)((log n)^3/n), uniformly. Also the ordinary survival probability P(L>t) differs from S_t by at most ε_n, because σ finite before t entails (6), likewise P(L=t) differs from R_t by at most ε_n. From (8) this error is negligible relatively for all t≤J, even at tail probabilities n^-C. Consequently

    P(L>t | start history,T)
       = e^(-t/n)(1+o(1)),                0≤t≤J,
    P(L=i | start history,T)
       = n^(-1) e^(-i/n)(1+o(1)),         2≤i≤J.              (11)

The t=0,1 survival endpoints follow directly; i=2 formula follows from the first two steps of (9). There is no i=1 atom. The approximations are uniformly relative. In the first display (1−1/n)^(t−1) versus e^(-t/n) differ by relative O((1+t/n)/n); in second use R_i from (9) and S_(i−1), which also incorporates harmless first-step offset. Conditioning additionally on σ>J or σ>L when L≤J changes corresponding event probabilities by at most ε_n, so relative formula holds for such restricted completions as well. For a tail event that requires completion L≤J, subtract P(L>J) which is (1+o(1)) n^-C; for thresholds t=n log n+O(n) this is negligible compared to n^-1.

## 4. Uniform fixed-q products

For point events L_j=i_j with 2≤i_j≤B n log n, expose excursions in order. Work on good tree (5) and require each successive excursion to complete within its own cap σ>L_j; then the starting-history usage bound for (11) holds inductively. Given any such previous history, the restricted point event probability is the right side in (11) uniformly, by (6). Multiply these uniform factors through q conditional expectations. The resulting restricted joint probability, also averaged over good tree, is n^-q exp(−Σi_j/n)(1+o(1)). The complement of the good-tree event and any cap failure before J in one of q excursions with prescribed lengths≤J has total probability at most o(n^-A)+q ε_n by sequential conditioning. Since the product scale is bounded below by n^(-q(B+1)), choose A larger than this fixed exponent. Thus omission is negligible relatively and (1) is proved. Neither step requires independent excursions in the finite graph.

The same conditional-product argument applies to {L_j>floor(n t_j)} for fixed t_j≥0, or to {L_j>floor(n(log n+b_j))} for fixed b_j real, and mixed point/tail events. For these tails first require L_j≤J and σ>L_j for all considered excursions. Given any good history, omitted tail beyond J is O(n^-C), negligible in each conditional factor. The probability that some excursion exceeds J before any earlier failure is ≤q O(n^-C), and cap/degree failures superpolynomial. To justify relative error even in a mixed product, choose C at outset greater than q(B+1)+q+3 if point lengths up to B n log n are included, rather than just C>B+q+3; our estimates hold for every fixed C, so this entails no change. For fixed-scale tails the product is order1, for extreme tails ∼n^-r, and for mixed point events each has lower scale n^(-1−B). With this C total omitted probability is negligible compared with any of these products. In particular for extreme t_j=log n+b_j,

    P(L_1> floor(n(log n+b_1)),...,L_q> floor(n(log n+b_q)))
      = n^-q exp(−Σ b_j)(1+o(1)).                           (12)

For mixtures of length points i_j(n)/n bounded and extreme tails, each point contributes n^-1 exp(−i_j/n), each tail n^-1 exp(−b_j), uniformly through the fixed number of exposures. For intervals of centered extreme lengths (a,b], finite differencing threshold events yields corresponding factors n^-1(e^-a−e^-b), because distinct fixed endpoints give positive constant differences (b=∞ just one tail). Relative error remains o(1) in finite combinations with positive result. Similarly scaled finite-length survival gives independent exponentials (2). The finite-horizon truncation prevents any reliance on small-use estimates after macroscopic fraction of the entire Eulerian tour has been consumed.

## 5. Empirical, local-count and extreme laws

Exchangeability from §2 and fixed q=1,2 weak limits imply for bounded continuous φ on [0,∞),

    (n−1)^(-1) Σ_j φ(L_j/n) → ∫_0^∞ φ(x)e^-x dx

in probability. Indeed expectation converges by marginal law, variance equals diagonal contribution O(1/n) plus pair covariance tending zero by (2). A countable convergence-determining bounded continuous family, or bounded-Lipschitz approximation on compact intervals with tails controlled by first-moment laws, yields weak-in-probability empirical convergence. No centered empirical-process CLT is inferred.

For a fixed list of pairwise distinct i_a(n) with i_a(n)/n→x_a finite, and nonnegative integers r_a of sum q, the mixed falling-factorial moments are

    E ∏_a (N_(i_a))_(r_a)
      = (n−1)_q P(L_1=i_1,... prescribed labels with repetitions ...).

Disjoint labels are essential here, but values may repeat in the assigned vector when r_a>1, exactly covered by (1). Since (n−1)_q∼ n^q, limit is ∏_a e^(-r_a x_a). These are the mixed factorial moments of independent Poisson(e^-x_a). Moment method applies: ordinary mixed moments are finite linear combinations of falling factorial moments; all orders bounded and convergent, yielding tightness and moment convergence in subsequential limits (higher even moments give UI); product Poisson moment-determinate by finite mgf near zero. Thus the local-count limit. Applying to fixed i=2,...,k, no such lengths iff min>k, yields (3); since the limiting survival tails e^(-(k−1))→0, this specifies the full limiting integer-valued shortest length (shifted geometric; P(min=j)→e^(-(j−2))(1−e^-1), j≥2).

For maximum, define A_n(b)=# {j:L_j>floor(n(log n+b))}. By (12), E(A_n(b))_q→e^-qb for every fixed q. Poisson moment method gives A_n(b)⇒Poisson(e^-b). No such excursion iff maximum/n−log n≤b, yielding (4). For interval counts of centered extremes, the mixed factorial moments follow from the mixed tail/interval product of §4, with means e^-a−e^-b. They are disjoint categories, so same moment argument proves joint independent Poisson limits. Any finite collection of local counts with bounded i_a/n is disjoint from fixed centered extreme intervals for all sufficiently large n because log n→∞. Mixed products involving both classes were established above, hence joint independent limits as claimed. This gives finite-dimensional extreme-point process law; we do not assert more than these interval-count conclusions and their longest-order consequence.

## 6. Prior and scope

David Aldous and Jiangzhen Yu, *Random Eulerian Circuits*, Open Problems in Mathematics Vol2 (2014), https://www.stat.berkeley.edu/~aldous/Papers/aldous_eulerian.pdf, original proposer 1996/2003, example(a) physical p4 gives the expected number of complete-graph root excursions. Their principal conjecture for fixed-dimensional discrete tori and Hamming cube example(b) differ from the present complete-graph setting. The classical BEST algorithm is explicitly described in their introduction and in Kandel–Matias–Unger–Winkler, Discrete Appl Math71 (1996),171–185; none new.

Alper Ferudun, *Excursion Lengths in a Uniform Eulerian Circuit of the Complete Graph: Aldous's Conjecture Holds if and only if i=o(n^{3/2})*, EulerSolve AMR-096-0015 v1.1, September30 2026, DOI10.5281/zenodo.23051216, https://eulersolve.org/papers/amr-096-0015/ and exact PDF https://eulersolve.org/papers/amr-096-0015/paper.pdf?v=3eeb5cae6b50. Theorem1.1 proves uniform marginal expected count exp(−i/n−i²/(2n³))(1+O_K(n^-1/2 log n)) for i≤K n^{3/2}; Theorem1.2 and Cor1.3 show relative conjecture exactly valid i=o(n^{3/2}) and not beyond. Corollary also gives representative scaled exponential law. Its §2 Lem2.2–2.4 derives exact first-excursion hazard representation from BEST, including root-child obstruction and auxiliary survival walk, and subsequent sections control visit counts and hazard. Both the original conjecture and the hazard idea are therefore explicitly prior. We do not reassert priority for any marginal result, or extend its larger marginal range. Its concluding §8 Problem8.2 (physical PDF p12, printed p11) explicitly asks for the joint excursion law, fluctuations of N_i, and longest excursion. Problem8.1 sharper first-moment term is unrelated and not solved here. The distinct result is the uniform conditional hazard under multiple exposed excursions, and strong relative joint probabilities needed for local counts and Gumbel extreme laws. The proof uses standard exchangeability/factorial moment arguments; no new general probability principle claimed.

Zixuan He WRS-P006539-v1 (Dec10 2026), https://worldresearchstate.com/research/papers/WRS-P006539/v/1/, treats Aldous–Yu example(b) Hamming-cube shortest excursion and general exact deletion/BEST relation for balanced digraphs, not the present complete-graph limit. It is credited for the independent cube/related exact-count work; the argument here does not use its deletion formula.

Direct conventional exact-title/author/Problem8.2 and complete-graph Eulerian excursion Poisson/Gumbel searches found Ferudun's first-moment paper and Aldous–Yu, not a corresponding joint theorem. Internal repository search Eulerian circuit Aldous zero. Direct WRS exact-source query found the separate He cube paper. Independent supplemental direct WRS screening of 12,447 works returned zero for 'Ferudun Eulerian excursions' and 'complete graph Eulerian excursions joint Poisson Gumbel'; broad 'Eulerian circuit' found the credited cube prior and an unrelated orientable-sequence record. Indexed Hexagon/EvidencePress and Zenodo precise joint/extreme searches yielded no matching proof; not exhaustive direct coverage of every archive. EulerSolve exact paper and full prior text were directly inspected, not inferred from an abstract: no Gumbel occurrence, and its explicit joint-law open problem as above. As always, provisional prior scope only; external acceptance and Lean verification not claimed. Two independent internal mathematical audits passed.
