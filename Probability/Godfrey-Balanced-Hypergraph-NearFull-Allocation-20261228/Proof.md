# Sharp near-full collision-free allocation for balanced random choice sets

Candidate theorem, independent mathematical and priority review required. Resolves the literal near-full load-one conjecture of Godfrey (SODA 2008) in his original independent-arrival model, with stronger sharp one-sided imbalance threshold and vanishing slack estimate. No claim for adaptive choice distributions or the separate maximum-load logarithmic-gap question.

## 1. Exact source and prior

P. Brighten Godfrey, *Balls and Bins with Structure: Balanced Allocations on Hypergraphs*, Proceedings of SODA 2008, pp.511–517, direct author PDF https://pbg.cs.illinois.edu/papers/ballsnbins.pdf#page=7 (alternate https://pbg.web.engr.illinois.edu/papers/ballsnbins.pdf). §5 explicitly conjectures that for every epsilon>0 it is possible to allocate (1−epsilon)n balls with maximum load one with high probability when d=Theta(log n) is sufficiently large and probed sets are sufficiently close to 1-balanced. The model allows a different arbitrary distribution of the nonempty random set B_i for each ball, independent between balls, arbitrary correlations within a set, and uniform tie-breaking among least-loaded bins. Definition of beta-balanced is the two-sided inequality
1/(beta n) ≤ E[1{j in B_i}/|B_i|] ≤ beta/n
for each bin j and ball i. His Lemmas2.5–2.6 already use concentration of uniform/independent occupancy and Markov over the next ball's distribution to control one-step probabilities. Those are explicit prior ingredients here; his comparison process batches k balls per allocation and yields only a sufficiently small constant load fraction. The conjecture concerns near saturation. The new mechanism is an independent, time-varying monotone *deletion envelope* with carefully chosen intensity, which dispenses with grouped batches and the small-fraction loss.

Mandatory later prior Petra Berenbrink, André Brinkmann, Tom Friedetzky, Lars Nagel, *Balls into bins with related random choices*, JPDC 72 (2012)246–253, DOI10.1016/j.jpdc.2011.10.006, https://www.sciencedirect.com/science/article/pii/S074373151100195X. Direct indexed publisher text says Theorem2 improves n/Theta(beta log beta) to n/Theta(beta) with relaxed one-sided and averaged balance, and even models runs with cluster reuse (Theorem3, explicitly m≤(1−p)n/(72 beta)). Their Definition1 uses one-sided per-step bound for equal-size candidate sets, Definition2 averaged bound; our one-sided assumption is expressly prior, not a new relaxation. Their published abstract/conclusions claim constant-factor order n/Theta(beta) and state constants were not optimized, not the exact near-1/beta threshold. Full exact Theorem2 numeric constant not recovered from the indexed publisher text, so we do not quote it. Their more general averaged-balance and dependent-run theorems are not replaced by this result. Greenhill–Mans–Pourmiri, *Balanced allocation on hypergraphs*, JCSS138 (2023)103459, DOI10.1016/j.jcss.2023.05.004, arXiv2006.07588, already gives log_d log n+O(1) for a different small-d algorithm sampling d choices within large hyperedges under pair visibility. Distinct problem; no new maximum-load power-of-choices claim.

Direct current conventional exact source/title/conjecture searches found the above and no exact solution of the (1−epsilon)n conjecture/general sharp threshold; direct live GitHub math title and Godfrey queries yielded zero matching files. Indexed specialist registries (exact title queries) should be checked independently before publication; priority provisional. All proofs below concern the actual uniform-empty-bin selection algorithm, not the existence of an offline matching.

## 2. Main theorem and sharp minimax phase

For each n, let B_i, 1≤i≤m≤n, be independent random nonempty subsets of [n] with deterministic (possibly n- and i-dependent) laws μ_i. Assume |B_i|≥d almost surely and the **one-sided** per-step balance
E_{μ_i}[1{j in B_i}/|B_i|] ≤ β/n                       (2.1)
for all i,j, where β≥1 is fixed. Allocate ball i uniformly among empty bins in B_i if any exist, choosing a least-loaded bin otherwise. The event that the maximum load exceeds one is precisely failure to find an empty bin at some step. No assumption of uniform set sizes, pair visibility, symmetry, or bounded number of possible sets.

**Upper theorem.** For every fixed β≥1 and K>0 there is C=C(β,K) such that, if 0<δ≤1 and
m≤(1−δ)n/β,     d≥C δ^(−2) log n,                      (2.2)
then maximum load is one (or zero when m=0) except with probability ≤n^(−K), for all sufficiently large n. The parameters m,d,δ can vary with n and the bound is uniform over all deterministic law sequences satisfying (2.1). The assertion is vacuous when required d>n. This includes the original Godfrey conjecture: fix 0<epsilon<1, choose β sufficiently close to1 so β(1−epsilon)<1 and fixed positive δ≤1−β(1−epsilon). Take d=C' log n. This also proves the full universal strict load fraction <1/β.

**Lower theorem.** For every fixed β≥1, there are independent identically distributed exactly-d candidate sets satisfying even Godfrey's original two-sided balance, for which:
- at m=floor(n/β), with d=o(n), the load exceeds one with probability tending to one;
- more generally, for m=floor((1−δ)n/β), 0≤δ≤1/2, d=o(n) and δ² d=o(log(n/d)), the load exceeds one with probability tending to one.
For fixed load fraction ρ>1/β (when ρ≤1), failure has probability tending to one for such examples as well. These examples defeat even offline allocation because too many arrivals are restricted to one disjoint block. For β=1 and ρ>1 the capacity bound is trivial. Thus the threshold 1/β is sharp as a universal constant-load-fraction guarantee. For polynomially sublinear d≤n^(1−a) (a>0), upper and lower identify order δ^−2 log n, up to fixed constants, in the indicated near-critical scaling (lower statement is little-o, not a sharp numerical constant). The logarithm log(n/d) is retained in the general lower theorem. No claim about optimal universal constants or every individual law.

## 3. Independent deletion envelope

The upper proof embeds the sequential process in continuous time with intended arrival rate n. Its auxiliary coordinate processes are independent nonhomogeneous Poisson clocks. Fix parameters in (2.2), suppose m>0 and d≤n, let
T=(1−δ/2)/β,   γ=δ/16.
Define decreasing survival function f(t), 0≤t≤T, implicitly by
β t = 1−f(t)−4γ(1−sqrt(f(t))),              f(0)=1.       (3.1)
On [δ/4,1], the right side has derivative −1+2γ/sqrt(f)<0, bounded away from zero: 2γ/sqrt(f)≤sqrt(δ)/4≤1/4. At f=δ/4 its value is at least 1−δ/2=βT, so there is a unique solution on that interval. Consequently δ/4≤f≤1, and
r(t)=β/[f(t)−2γ sqrt(f(t))]>0,
−f'(t)=r(t) f(t),   |f'(t)|≤(4/3)β.                 (3.2)
Let each bin have its own inhomogeneous Poisson proposal clock of intensity r(t), independently of every other bin; define the proxy occupied set Z(t) to consist of bins whose clock has rung at least once by t. Then proxy-free indicators at each deterministic t are iid Bernoulli(f(t)), since exp(−∫_0^t r)=f(t). Z(t) is increasing. The clocks continue ringing after their first ring; their independence and law do not change under later thinning for actual allocations.

For any fixed set B of size s≥d, binomial Chernoff gives
P(|B\Z(t)| < [f(t)−(γ/2) sqrt(f(t))] s)
≤ exp(−γ² s/8).                                      (3.3)
Indeed the fractional deficit is γ/(2 sqrt f), which is <1, and its square times mean is γ²s/4. Hence for each i and deterministic t, the random variable
μ_i{B: |B\Z(t)|/[|B|] < f(t)−(γ/2) sqrt(f(t))}
has expectation at most exp(−γ²d/8), with expectation over the independent proxy law; this follows by Fubini summing over the fixed law μ_i, regardless of how many distinct sets are possible. We do not demand concentration for every possible set separately.

Let A=K+4 and use a deterministic grid on [0,T] of mesh at most n^−2 (including T) with O(n²) points. Markov's inequality and a union over the at most n indices i and this grid show that except with probability at most
C_β n^(3+A) exp(−γ²d/8),                             (3.4)
the μ_i mass of these slightly bad sets is at most n^−A for every i and grid point. Taking C in (2.2) large enough depending on β,K makes (3.4) ≤ n^(−K−2), since γ²=δ²/256.

For every t between grid points, let t' be its right grid endpoint. Monotonicity of Z gives |B\Z(t')|≤|B\Z(t)|, and
f(t')−(γ/2) sqrt(f(t')) ≥ f(t)−γ sqrt(f(t)).
In fact their difference is at least −(4/3)β n^−2 + (γ/2) sqrt(δ/4) = −(4/3)β n^−2 + δ^(3/2)/64, which is nonnegative for large n, uniformly under d≤n and (2.2) (these imply δ² n≥C log n). Hence any B bad at t with the full γ margin is slightly bad at t'. Thus with exception (3.4), the following event E holds simultaneously for every continuous t∈[0,T] and every i:
μ_i{B: |B\Z(t)| < [f(t)−γ sqrt(f(t))]|B|} ≤ n^−A.   (3.5)
The same bound holds for Z(t−), since it is a subset of Z(t). Only the **proof** of uniformity uses right grid values; the allocation rules below depend solely on current predictable state and do not condition on E.

## 4. Exact continuous-time embedding and domination

Let U(t) be the actual occupied bin set before the first collision. If next index is i, for an empty j define p_{ij}(U) as its one-step allocation probability under the true algorithm restricted to successful steps:
p_{ij}(U) = E_{μ_i}[1{j∈B\U}/|B\U| ; B\U ≠ ∅].
It equals zero for occupied j. Define p_{i,fail}(U)=μ_i{B: B⊂U}. Their sum (over j plus fail) is exactly 1. An event of type fail terminates the pre-collision experiment; we need only the probability of any such event before m balls.

Suppose U⊂Z(t−) and the proxy satisfies the pointwise event (3.5). Denote f=f(t). On all good B, actual number of empties is ≥ proxy's ≥(f−γ sqrt f)|B|, a strictly positive number. On the bad sets bound allocation probability by1. From (2.1),
n p_{ij}(U) ≤ β/(f−γ sqrt f) + n^(1−A)                    (4.1)
for each empty j, and
n p_{i,fail}(U) ≤ n^(1−A).                               (4.2)
Strictly, (4.1) uses the global small μ_i bad mass; no conditioning on bin j or set size is needed. The all-full event lies among bad sets, giving (4.2).

Compare r(t)=β/(f−2γ sqrt f). Its excess over β/(f−γ sqrt f) is
β γ sqrt f / [(f−2γ sqrt f)(f−γ sqrt f)] ≥ β γ
because both denominator factors ≤f and f≤1. Since δ≥sqrt(C log n/n) by feasibility, n^(1−A)<βγ for large n. Therefore all actual successful-bin intensities n p_{ij} are strictly below r(t) on the stated state.

For completeness construct the embedding on *all* histories, without conditioning on E or stopping at an anticipative event. At each independent bin j clock proposal ring, examine current history (including next index i and occupied U). If not yet failed or completed, accept as an actual arrival of ball i to j with probability min{n p_{ij}(U), r(t)}/r(t), using fresh independent uniform mark. If j occupied, that probability is zero. Independently supply residual actual events of type j at predictable intensity (n p_{ij}(U)−r(t))_+, by a separate rate-n Poisson proposal stream per bin and thinning (bounded by n). Also supply an independent rate-n failure proposal stream thinned to intensity n p_{i,fail}(U). All proposal processes and marks independent initially. At first actual failure, record it, and after either failure or completion generate dummy count-only arrivals by an independent rate-n clock; actual occupied set need no longer be updated. Dummy clock disabled before failure/completion. Since total desired actual rate at every pre-completion, pre-failure state is
Σ_j n p_{ij}(U)+ n p_{i,fail}(U)=n,
the actual count N(t), including dummy arrivals after failure/completion, has deterministic intensity n in the enlarged filtration and is a rate-n Poisson process in law. This follows from the standard conditional-intensity characterization (or solve the pure-birth forward equations for the count; rates bounded for fixed n). In particular N(T) is Poisson(nT). At each actual pre-terminal count jump, its type conditional on state i,U has probabilities p_{ij} or p_{i,fail}; this follows because total intensity and type probabilities are constant until the next actual state change, regardless of proxy changes, as the split into proposal/residual intensities changes but their sum does not. Thus the sequence of successful/failed assignments up to first failure or m steps has exactly the law of the original sequential algorithm. No independence between actual count and proxy is required. It is unnecessary to reconstruct the selected B_i itself, since conditional transition probabilities of occupied set and failure are sufficient.

At time0 U=Z=∅. On E, and as long as no actual failure/completion has occurred, U⊂Z persists: for any pre-jump subset state (4.1) gives no residual actual-bin intensity, so each successful actual assignment comes from j's own proxy clock; at that same instant proxy j becomes or already is occupied. Proxy jumps alone only enlarge Z. Formal pathwise induction over finitely many proposal events on [0,T] (rates bounded for each n) yields domination. This uses only the pointwise bound (3.5) for pre-states; zero intensities are realized by no accepted marks, not heuristic conditional comparisons. The proxy itself remains independent across bins unconditionally throughout, since it is determined solely by the original independent clocks, regardless of actual thinning.

Failure probability on E before T and before completion is bounded without conditioning on future E. Count failure events at times when pre-state is dominated and (3.5) holds for next i; this is a predictable condition (Z(t−), deterministic time, and past state). By (4.2) the expected count is ≤T n^(1−A). On E every first failure at or before T is counted, by preceding induction. Consequently
P(fail among first m steps) ≤ P(E^c) + T n^(1−A) + P(N(T)<m).       (4.3)
This follows since if N(T)≥m and no first failure by T, all m actual balls have succeeded.

Now nT=(1−δ/2)n/β whereas m≤(1−δ)n/β, giving by lower-tail Poisson Chernoff
P(N(T)<m) ≤ exp(−δ² n/(16β)).
Indeed fractional deficit at least δ/(2−δ)≥δ/2 and mean≥n/(2β). Under feasible (2.2), δ² n≥C log n, so the last probability is ≤n^(−K−2) taking C larger depending β,K. With (3.4) and A=K+4, (4.3) is ≤n^(−K) for large n. This completes the upper theorem.

The choice of f is essential for the quantitative vanishing-slack d: the local Chernoff deficit scales as sqrt(f), not f, so the exponent in (3.3) is γ²d independent of f. Equation (3.1) pays only O(γ) total load fraction (integrate 1/sqrt f), allowing γ proportional to δ, not δ^(3/2). This improves the naive fixed-relative-slack envelope requirement d of order δ^−3 log n.

## 5. Matching lower bounds on universal threshold

Fix β≥1, integer d=o(n), and a constant a in (0,1/(β+1)), for example a=1/[2(β+1)]. Choose H=floor(an/d) pairwise disjoint blocks S_1,...,S_H each of size exactly d, with union U_0 of size N_0=Hd. Let R=[n]\U_0, size≥d for large n. At every arrival independently, choose each block S_h as the entire candidate set with probability βd/n, and with remaining probability 1−βN_0/n choose a uniformly random d-element subset of R. These probabilities are nonnegative, since βa<1, and every choice set has size d. The weighted marginal for a block bin is β/n. For a residual bin it is
(1−βN_0/n)/|R| = (1−βa_n)/((1−a_n)n),   a_n=N_0/n≤a.
This lies between 1/(β n) and β/n: the lower bound algebra reduces for β>1 to a_n≤1/(β+1), and upper uses β≥1. For β=1 both marginals equal1/n. Thus this is an example in the original two-sided source class, not only one-sided. A block is available only to its designated block arrivals, so if it receives >d arrivals, collision is forced regardless of tie-breaking and even offline rearrangements. For fixed m/n→ρ>1/β and d→∞, a fixed block count Bin(m,βd/n) exceeds d with probability tending to one by Chernoff. For arbitrary bounded d, or more uniformly for d=o(n), use the Poisson argument below with an upward mean instead (one may also note such d produce many blocks and positive individual overflow probability).

We prove the advertised critical and vanishing-slack assertion. Suppose 0≤δ≤1/2, m=floor((1−δ)n/β) and δ²d=o(log(n/d)). Put
a'_n=(n/d)^(1/4), u_n=m−sqrt(n)a'_n.
For large n, u_n>0 and sqrt(n)a'_n=o(n) because d≥1. Draw N~Poisson(u_n) independent of the sequence of choices. The count of arrivals targeting each S_h among the first N choices is then independent Poisson with common mean u_n β d/n = (1−η_n)d. This is the elementary multinomial Poisson splitting identity. Here
η_n=δ+O_β(n^−1+a'_n/sqrt n) ∈ [0,3/4]
eventually, and
η_n² d ≤ 2δ²d + O_β(d/n² + (a'_n)²d/n)
         = 2δ²d+O_β(sqrt(d/n)+d/n²)
         = o(log(n/d)).                                (5.1)
Also P(N>m)=o(1) by Chebyshev, since m−u_n=sqrt(n)a'_n≫sqrt n. It remains to prove with high probability at least one selected block receives >d Poisson arrivals.

For 0≤η≤3/4 and integer d≥1, the elementary lower-tail (here an upward deviation) estimate
P(Poi((1−η)d)>d) ≥ c/(1+η sqrt d) exp(−Cη² d)           (5.2)
holds with absolute c,C. Here is a proof. Stirling's upper bound on (d+1)! gives the mass at d+1 at least c' d^−1/2 exp(−Cη²d): use log(1−η)+η≥−Cη² on [0,3/4], extra factors for d+1 bounded below uniformly in η and d. Sum additionally consecutive masses up to d+L with L=max{1,floor(sqrt d/(1+η sqrt d))}. For 1≤j≤L, mass at d+j is at least a fixed constant times mass at d+1, since ratios of consecutive masses are λ/(d+j), λ=(1−η)d, and
Σ_{j=2}^L log(λ/(d+j)) ≥ −C η L − L(L+1)/(2d) ≥ −C'
by ηL≤1+η and L²/d≤1. Thus tail ≥c''L d^−1/2 exp(−Cη²d), and L≥sqrt d/[2(1+η sqrt d)] proves (5.2).

Since H∼a n/d→∞, (5.1) and (5.2) imply individual overflow probability ≥H^−o(1): also log(1+η sqrt d)=O(1+log(1+η²d))=o(log H). Independent block count overflow thus occurs somewhere with probability at least 1−exp(−H^{1−o(1)})→1. On N≤m, overflow among first N entails overflow among first m actual choices, so deterministic-size failure also tends to1. At δ=0 this applies to all d=o(n), proving universal equality failure. When m/n→ρ>1/β, for large n m≥floor(n/β), so use the identical family and monotonicity; capacity at a block cannot recover when adding more balls. This proves all lower statements, including bounded d, even if exact tie choices are replaced by an offline allocation.

## 6. Interpretation and limitations

For fixed original near-balanced sets, choosing β close enough to1 proves Godfrey's literal source conjecture. More generally every fixed β admits maximal safely guaranteed fraction arbitrarily close to1/β from below with log-sized sets, and there are two-sided balanced examples failing at threshold (for d=o(n)). The upper slack scale d=O(δ^−2 log n) and lower obstruction δ²d=o(log(n/d)) are meaningful when d grows and δ may shrink. These are universal worst-case conditions, not necessary for all distributions (e.g. truly uniform full-set choices never fail for m≤n). The proof relies essentially on deterministic scheduled distributions independent of the current occupied state: arbitrary adaptive adversary can choose sets based on past or proxy and the Markov union no longer applies. No claim of averaged-only or repeated-run extension, which are distinct assumptions in Berenbrink prior. No formal Lean verification, external empirical or commercial claims. No public edits.
