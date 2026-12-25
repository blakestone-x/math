# Marked Poisson extreme process and exact lattice-phase favorite-site law for outward-biased regular trees

Private candidate, December 25, 2026. Independent verification pending. Companion to the separate Zhou–Hu exact log-log favorite multiplicity manuscript, source ../Zhou-Hu-Outward-Biased-Regular-Tree-Exact-Loglog-Favorite-Multiplicity-20261225/manuscript.md (24202 UTF-8 bytes SHA256 2dd164dd45edfd32b24b43aed5e9e4605b7904077f7b71ece60407bae6289ba1), which supplies the independently audited regenerative block construction and the uniform rare two-site bound. This companion proves a different, distributional extreme-process result, not a repetition of that almost-sure limsup. Its new ingredients are an exact range-speed identity, spatially marked rare-block convergence, random-horizon transfer, and the ensuing joint lattice extreme/favorite law. It also establishes a sharp almost-sure normalized depth limsup/liminf (not a full integral test).

## 1. Model, phase, and theorem

Let b≥2 be an integer, 0<α<1/2, β=1−α, v=β−α>0. The rooted b-ary infinite tree walk starts at root and steps to the parent with probability α (except at root) or each child with probability β/b; at root it chooses each child uniformly. Local times ξ(x,n)=# visits through integer time n include time zero. Let L(n)=max ξ(x,n), and A(n) its set of favorite (maximizing) sites. Write τ(x)=first visit time and H(x)=tree depth. The theorem also holds for the homogeneous end-oriented infinite (b+1)-regular tree with these same nonroot transitions everywhere; then H(x) is height relative to the starting vertex, increasing toward child and decreasing toward parent (possibly negative). For that walk let p∈(0,1) be strict return probability and γ=1−p. With q=α/β and h the smaller root of α h²−[1−(b−1)α/b]h+β/b=0, p=α(1+h), as shown in the companion. Thus v and p,γ are explicit bulk constants, not the special reflecting-root return.

Fix any sequence of positive integer scales n→∞ and integers m=m(n) so that

    n p^(m−1) → λ ∈ (0,∞).                              (1)

We work along such a subsequence; m need not and generally cannot satisfy this convergence along every integer n because of the lattice phase. For example take m=floor(log_{1/p} n)+1 and extract a subsequence of the compact range [1,1/p] of phase parameters. Every λ in (0,∞) can be achieved by appropriate subsequence and integer shifts if desired.

For fixed T>0 and fixed integer J, define the random finite point measure of sites with at least level m+J visits by actual time floor(nT):

    Π_n(T,J)=Σ_{x: ξ(x,floor(nT))≥m+J}
       δ_(τ(x)/n, H(x)/(vn), ξ(x,floor(nT))−m).

The coordinate space is [0,T]×R×{J,J+1,...}, with the integer coordinate discrete. Claim weak convergence of finite point measures on this space (in particular convergence of total counts and all bounded continuous test functions), not solely a vague limit losing far-upper atoms.

**Theorem 1 (marked lattice extreme process).** Along (1), Π_n(T,J) converges in distribution to the finite marked Poisson point process obtained by placing, for each integer j≥J, an independent Poisson process on u∈[0,T] of intensity

    λ γ² p^j du,

with deterministic second coordinate u and third coordinate j. For any finite collection of positive times T_1,...,T_k and integer thresholds J_1,...,J_k, convergence holds jointly, with a common PPP on [0,∞)×Z having intensity λγ²p^j du on level j, restricted to u≤T_i,j≥J_i and with second mark u. The full PPP is locally finite across compact u and finitely many levels, and every such upper-tail restriction has finite total intensity λγ T_i p^{J_i}. We make no path-topology assertion at simultaneous within-block local-time increases.

**Corollary 2 (exact joint maximum and favorites).** For fixed T>0, integer j and positive integer k,

    lim P(L(floor(nT))−m=j, #A(floor(nT))=k)
      = exp(−T λ γ p^j) (T λ γ² p^j)^k/k! .
                                                               (2)

In particular the marginal CDF at integer levels is

    lim P(L(floor(nT))−m<j)=exp(−Tλγ p^j).                     (3)

The centered maxima and favorite multiplicities jointly converge along phase (1), and given limiting maximum offset j and favorite count k, the k normalized discovery-time marks are the unordered sample of k independent uniform points of [0,T]; their normalized heights equal those times. Conditional convergence for any fixed j,k follows from the positive limiting probability in (2). The conditional statement uses the unordered set or its increasingly ordered marks, not a rule which selects one favorite using its depth. This law exhibits unavoidable lattice oscillation rather than claiming a continuous centered Gumbel law.

**Corollary 3 (almost-sure favorite depth extremes).** For any choice F_n∈A(n), even a path-dependent choice,

    limsup H(F_n)/(vn)=1,       liminf H(F_n)/(vn)=0 a.s.        (4)

In fact the same lower/upper extremal statements hold uniformly over the entire favorite set in the following sense: there are arbitrarily large times when all its normalized depths are arbitrarily near 0, and arbitrarily large times when all are arbitrarily near 1; at all sufficiently large times every favorite depth lies in [−o(1),1+o(1)] in normalized units. The statement remains true for the homogeneous conditioned outward law P+ and rooted walk. No integral test for the lower envelope is claimed.

## 2. Exact regenerative inputs and a new range-speed identity

Use the homogeneous end-oriented walk. We recall precisely the results of the companion, so all dependencies are explicit. It constructs regeneration times R_1<R_2<... as first visits to strict fresh heights after failed candidate downcrosses. At each successful candidate its future is homogeneous relative to it and conditioned never to reach its parent (law P+). Its proof uses ordinary stopping times at candidate tests; the successful cuts themselves are not stopping times. Consecutive half-open blocks [R_i,R_{i+1}) have pairwise disjoint visited-site sets, also disjoint from the finite prefix [0,R_1). Their relative trajectories, and thus their duration D_i, number B_i of distinct visited sites, maximum M_i of within-block local times and counts Y_{i,k} of distinct sites with final within-block local time at least k, are iid after the first cut, including when the original homogeneous start is conditioned P+. We denote generic block quantities D,B,M,Y_k. The companion proves D has an exponential moment, μ=ED∈(0,∞), c=EB>0, and R_i/i→μ almost surely.

Its two-point Green matrix estimate and discovery-time union argument give, for some fixed 0<σ<p and C<∞ and every sufficiently large integer k,

    P(Y_k≥2)≤C σ^k,
    0≤E Y_k−P(M≥k)≤C σ^k.                                 (5)

It also proves the exact reward identity E Y_k=c p^(k−1) on the unconditional homogeneous walk, transferred to the generic iid block law by a renewal-reward SLLN. For clarity, this identity counts eventually-thick sites among all sites discovered by time n: the expectation is p^(k−1) times E range(n), by the exact geometric future return count at a deterministic discovery time. As site sets of blocks are disjoint, dividing by n and using the SLLN for block rewards gives EY_k/μ and EB/μ as respective limits; incomplete block error bounded by full D and finite prefix, and ratios bounded by 1+1/n allow dominated convergence. Thus from (5),

    P(M≥k)=c p^(k−1)+O(σ^k).                               (6)

Nothing here requires independent local times of different sites within a block.

We now identify c/μ exactly without using reversibility or spatial time reversal. Let range(n) be the number of distinct visited sites in the homogeneous walk through time n. For any fixed realized finite path, its range equals the count of last occurrences:
    
    range(n)=Σ_{t=0}^n 1{X_t is not visited again during t+1,...,n}.

In the homogeneous law the probability of no strict return for r steps from any vertex is a fixed number γ_r→γ. By the Markov property at each deterministic t, E range(n)=Σ_{t=0}^n γ_{n−t}. Hence E range(n)/n→γ by Cesàro convergence. But the block SLLN and bounded convergence give the same expected limit c/μ. Therefore

    c/μ=γ.                                                (7)

This exact identity is valid even though the walk on the oriented tree may be nonreversible with respect to counting measure. It applies to the same generic block law in the conditioned P+ construction because the regenerative relative blocks there have exactly the same law (not because a distributional limit automatically survives conditioning).

## 3. Independent marked rare blocks

Assume the homogeneous or P+ walk, after its initial finite prefix and first cut. For each n define deterministic block coordinates u_{n,i}=μ i/n, and use the block maximum M_i as a proxy for all thickness marks in block i. Let K_n(T)=floor(nT/μ). Consider the finite proxy point measure

    B_n(T,J)=Σ_{1≤i≤K_n(T)} 1{M_i≥m+J}
              δ_(u_{n,i},u_{n,i},M_i−m).

The block variables M_i are iid. From (6), for each fixed j≥J and large n,

    P(M_i=m+j)
      =c γ p^(m+j−1)+O(σ^(m+j)),

so by (1) and σ<p,

    (n/μ) P(M_i=m+j) → λ γ² p^j.                           (8)

Indeed m→∞, m/log n→1/|logp| and nσ^m=o(1). For a fixed finite horizon T, no deterministic block proxy with mark above a large integer K occurs with probability tending to more than a constant times p^K, by the union bound K_n(T) P(M_i≥m+K+1) and (6). Likewise total counts are tight since K_n(T) P(M_i≥m+J)=O(1). In particular we do not lose atoms to j→+∞.

For each finite set of levels, apply the usual elementary rare-event product computation. For a nonnegative continuous test f supported on [0,T]×R×{J,...,K}, the Laplace transform of ∫f dB_n is the product over i≤K_n(T) of

    1−Σ_{j=J}^K P(M_i=m+j) [1−exp(−f(u_{n,i},u_{n,i},j))].

Each subtracted term is O(1/n) uniformly in i, hence sum of squares is O(1/n) and log of product is negative sum plus o(1). Equation (8) and the Riemann sum of step μ/n give precisely

    exp(−Σ_{j=J}^K λγ²p^j ∫_0^T [1−exp(−f(u,u,j))] du).

This is the marked PPP Laplace functional. The same argument with any finite collection of tests (replace f by nonnegative linear combination) proves joint finite-dimensional random measure convergence. A finite set of levels and compact time diagonal is a compact mark space; the Laplace transform identifies its finite PPP law and tightness follows from bounded expected total counts. Passing to all levels j≥J is legitimate by the upper-level union bound above and its limiting counterpart. This yields convergence of finite point measures on [0,T]×R×{J,...}, including total counts. For several horizons and thresholds construct one proxy with maximal T and minimal J; restrictions converge jointly because the Poisson time intensity is diffuse, so there are almost surely no atoms on deterministic time boundaries. Integer-level restrictions have no boundary ambiguity on the discrete topology.

## 4. Transfer to actual sites, times and depths

The proxy must be checked against actual local times, not only final block maxima. We prove that for a fixed finite list T_1,...,T_k positive and thresholds J_1,...,J_k, with probability tending to one the high-site list agrees with the deterministic-block proxy up to displacements of o(1) in both continuous coordinates. One can then use the finite measure Laplace convergence just established; total counts and integer marks match on this event, and the displacements vanish.

Let J=min J_i and T=max T_i. From (5) and nσ^(m+J)→0,

    P(there is any block i≤C_0 n with two sites of final local time ≥m+J)
        ≤C_1 n σ^(m+J)→0

for any fixed C_0. Consequently, in every such block the above-threshold high-site list, if nonempty, is exactly one site and is marked by its block maximum. This statement uses final within-block local times; hence it also controls partial block counts whenever needed.

Write N(t)=number of completed blocks by time t (the block ending at time R_{i+1} is completed by time R_{i+1}−1). SLLN R_i/i→μ implies N(floor(nT_l))/n→T_l/μ a.s. for each l. Fix a small ε>0. With probability tending to one, all these completed-block indices and any ongoing-block index at these times lie within deterministic index bands

    [floor(nT_l/μ)−ceil(ε n), floor(nT_l/μ)+ceil(ε n)+2]

and all encountered blocks have indices≤C_0n for an appropriate constant. If there is no block with M_i≥m+J inside any of those bands, then replacing random completed block cutoffs by K_n(T_l) changes no high-site list. There is also no high site in the incomplete block at any of these times, regardless of how much of its eventual local time has already been accumulated. The union bound on the **deterministic** bands, requiring no independence of N(t) and block maxima, gives probability at most

    (2kε n+O(k)) P(M≥m+J)=O(ε)+o(1)

by (6). The finite initial prefix has finite max, and m+J→∞, so its high contribution vanishes almost surely. Letting ε↓0 proves that the lists of sites above respective thresholds at actual times have, with probability tending to one, exactly the same counts and integer marks as their proxy (as a bijection between the sites and rare blocks; no requirement of equality of realized continuous coordinates).

It remains to compare the actual first visitation time of each such high site. A site assigned to block i has never been seen before R_i, because of disjointness of site sets from earlier blocks. Its actual τ(x) lies in [R_i,R_{i+1}). Almost surely,

    sup_{i≤C_0 n}|R_i−μ i|/n→0,
    max_{i≤C_0 n} D_i/n→0.

The first follows from R_i/i→μ uniformly after discarding finite initial indices; the second follows directly from exponential tails and BC (D_i=O(log i) a.s.). Hence uniformly over all those sites, their time marks τ(x)/n differ from u_{n,i}=μ i/n by o(1) almost surely. Also for the homogeneous height walk (and conditioning P+ on its positive-probability event) H(X_t)/t→v almost surely, by iid height increments and SLLN. Therefore

    sup_{0≤t≤C_2 n} |H(X_t)−v t|/n→0 a.s.

for each fixed positive C_2. The height of a site equals that of its first visitation, so its depth/height normalized by vn differs from τ(x)/n by o(1), uniformly among the sites being compared. This proves that the joint actual point measures and proxies have the same distributional limit when the root law is homogeneous or P+.

For precise weak convergence use bounded continuous tests on compact day-time and height regions and finitely many integer levels first; on the event of matching rare-block lists, discrepancy bounded by tight total count times the modulus of continuity at a displacement tending to zero. The probability of failing the match tends zero by the deterministic band and duplicate bounds. Tail levels controlled by (6); site heights remain uniformly in a bounded interval with probability tending to one by height SLLN. This gives the claimed joint limits as finite measures including total masses, and not just convergence of each point's marginal depth.

### Rooted reflection and finite overlaps

For the reflecting-root law, departures from root each have fixed probability q<1 to return (started from a child and stopped upon hitting its parent); hence the number of failed excursions before final departure is a.s. finite. Its final departing excursion future, conditionally on the past preceding that successful departure and the test of never returning to root, is exactly P+ relative to the child, with a fixed law independent of the specified finite past. This is ordinary Markov factorization at the departure stopping time when previous failures are specified, followed by summing over the final successful departure index and time (not treating it as stopping). The finite rooted prefix may have previously visited sites that the final excursion revisits, but the union of those prior sites is finite a.s. and every such site is visited finitely many times by the transient P+ future. Their total local times are finite random integers, so with probability tending one (indeed eventually a.s.) none qualifies for any threshold m+J. Thus deleting these few sites does not change high-site lists.

For the final P+ excursion, use its own iid blocks and draw the same deterministic proxy. Finite random shifts of the calendar time and of the initial height have normalized error tending zero a.s.; the actual block horizons (now using total rooted time) still satisfy N(floor(nT_l))/n→T_l/μ a.s., so the same deterministic-band union bound handles this random calendar shift without conditioning on the final time or assuming it independent of the marks. For surviving high sites the actual first visit is within high block of the final excursion since all earlier-prefix sites were excluded; normalized absolute time and depth differ from the relative coordinates by a finite random shift divided by n. The P+ marked limit therefore transfers to the rooted walk. This establishes Theorem 1 in all stated laws.

## 5. Deducing exact lattice law

For a fixed integer j and k≥1, the event in (2) is that there are exactly k atoms of level j and no atoms at any higher integer level. Take J=j in Theorem 1. The limiting independent Poisson means at level j and in strict upper levels are, respectively,

    a_j=Tλγ²p^j,          b_j=Σ_{r>j}Tλγ²p^r=Tλγ p^(j+1).

Consequently the event probability tends e^(−a_j−b_j) a_j^k/k! = e^(−Tλγp^j)(Tλγ²p^j)^k/k!, yielding (2). The no-atom event at all levels ≥j gives (3). There is no loss from j→±∞: for large positive j, probability of any such atom tends at most Tλγ p^j; for large negative j, probability max falls below j tends exp(−Tλγ p^j)→0. These bounds establish tight centered maximum. Given maximum in a finite integer range, favorite count is bounded by a finite-upper-tail point count at its lowest level, which is tight by Theorem 1. Thus full joint integer-valued distribution convergence follows, not merely isolated point probabilities. Equivalently the PPP has a finite attained top integer level almost surely: its upper-tail total mean tends0 for level→+∞ and tends∞ for level→−∞, so at least one atom at some level and only bounded-above levels occupied.

Conditional on the limiting event j,k, Poisson atoms at level j form k iid Uniform[0,T] positions as unordered sample, independent of no-atom higher event. Their height marks equal the time marks. Finite measure convergence and strictly positive limiting event probability permit conditional convergence of these unordered locations (or increasing order statistics, since almost surely distinct). If one chooses a particular favorite according to a rule depending on its depth, its limit may instead be an order statistic or another selection; no uniformity for arbitrary selection is claimed.

## 6. Almost sure normalized favorite-depth extremes

We supply a short proof of (4), independent of any assertion of time-process convergence.

For homogeneous or P+ walks, height SLLN immediately gives an almost-sure bound H(x)/(vn)≤1+o(1) and ≥−o(1) uniformly for all sites visited up to n: write H(x)=H(X_{τ(x)}) and use the uniform-in-time version from §4. Thus it is enough to find times when all favorites lie near either extreme.

For the upper extreme, at each strict new block record M_i>max_{h<i}M_h, take actual completed-block time R_{i+1}−1. There are infinitely many strict records since iid M_i unbounded by (6). Their record heights tend to infinity, so the finite initial prefix is dominated eventually. At these times all favorites occur in block i (disjoint sets and strict new record). Every within-block discovery time relative to actual completed-block time tends 1 uniformly by R_i/i→μ and D_i/i→0. Height SLLN gives normalized heights tending to 1 uniformly for those favorites. This proves upper limsup regardless of any multiple high sites, without requiring uniqueness.

For the lower extreme, fix ε∈(0,1). Choose rapidly growing deterministic integers N_k, e.g. N_k=ceil(2^{2^k}), k≥1, and integers r_k=floor(log_{1/p} N_k)+1. Then N_k p^(r_k−1) lies in [1,1/p), r_k→∞, and Σ_k N_{k−1}/N_k<∞. From (6),

    P(there exists block i≤N_{k−1} with M_i≥r_k)
       ≤N_{k−1} P(M≥r_k) = O(N_{k−1}/N_k),

so by BC no such early-thick block for all large k a.s. The finite initial prefix eventually has max<r_k. Consider event E_k that among blocks N_{k−1}+1,...,N_k exactly one has M_i≥r_k, and that index lies within the first floor(ε N_k) indices of this full list (equivalently N_{k−1}<i≤floor(ε N_k), for large k). Writing t_k=P(M≥r_k), independent block law gives

    P(E_k)=(floor(ε N_k)−N_{k−1}) t_k
            (1−t_k)^{N_k−N_{k−1}−1}.

Here N_k t_k is bounded above and below by strictly positive constants for large k, by (6) and the chosen centering. Thus P(E_k) is bounded below by a positive constant depending on ε. The E_k are independent across k since they involve disjoint deterministic ranges of iid block variables. By independent BC infinitely many occur a.s. Combining with the early-thick exclusion, at completed-block time R_{N_k+1}−1 on such events the global favorite set lies inside the unique thick block i≤ε N_k. Its members' first visitation times are no later than R_{floor(ε N_k)+1}−1, whose ratio to R_{N_k+1}−1 tends to ε by the renewal SLLN. Height SLLN then bounds all their normalized heights above by ε+o(1). It is immaterial whether several favorite sites occur within that one block. Intersect over ε→0 along positive rational sequence and combine with global normalized bound to get lower liminf 0 for every favorite selection.

For the rooted walk apply the same arguments to the final transient P+ excursion. Its finite prefix and previously visited sites have finite total counts and so are eventually dominated at growing record and threshold times. Finite calendar and depth shifts vanish after scaling; the global normalized height bounds also follow since all such prior vertices have finite depths, while the future asymptotic height speed is v. This proves the entire almost-sure assertion.

## 7. Source, prior, and release boundaries

Primary Zhou–Hu arXiv:2612.17864v1 (11 Dec 2026) Eq.(1.1), (1.2), Theorem1.1 treats the rooted binary walk with exactly these visit and transition conventions, proves every fixed favorite multiplicity infinitely often and infinite limsup. The companion loglog theorem refines that result, and this separate sequel uses the companion's new regenerative local-time bounds. The exact last-visit range-speed simplification and marked process proof are a separate sequel to the earlier AI-assisted loglog result.

Hao–Li–Okada–Zheng arXiv:2409.00995v2 Theorem1.2 and Hu–Song–Zhou–Zhou arXiv:2610.02727v1 Theorem1.2 establish analogous sharp loglog favorite counts in higher-dimensional simple and one-dimensional transient finite-second-moment lattice walks. Hu–Song–Zhou–Zhou Theorems1.3/1.4 study favorite location limsup and full lower-envelope integral test there; our (4) is a distinct tree analog and only the weaker exact limsup/liminf, not their general integral test. Credit these as related prior. Biskup–Louidor arXiv:2111.09513 (Ann. Probab. 2024) and subsequent arXiv:2506.09592 give maximal local time and decorated PPP on leaves of *finite-depth* regular rooted trees for continuous-time walks stopped at root or prescribed root local time. That is a different log-correlated regime from the discrete-time, infinite, outward-transient tree here (our simple independent PPP and deterministic intensity, normalized discovery-time marks). We make no claim of the first tree local-time extremal process regardless of regime.

Direct supplementary WRS title/summary queries 'tree random walk local time extremal process' and 'favorite sites tree Poisson' each returned zero works; full-text 'Zhou Hu biased tree favorite Poisson' and 'biased tree thick sites extremal process' each returned zero pages. Earlier direct source ID 2612.17864 and favorite sites tree title/summary zero. Indexed broader exact outward-biased tree local-time maximum/PPP/favorite count searches returned finite-depth sources above and lattice analogs but no matching infinite outward-tree statement. Priority provisional, independent expert review still needed. No Lean formalization or external review claimed. This is a distributional and exact location refinement after the separate quantitative original result, and no claim resolving all favorite-site problems (notably recurrent regimes or full envelope integral tests).
