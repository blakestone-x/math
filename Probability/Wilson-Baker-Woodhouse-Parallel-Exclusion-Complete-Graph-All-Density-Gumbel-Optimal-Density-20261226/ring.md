# Ring exclusion parallel cover: all diverging particle regimes and universal Brownian-range law

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `997038729c6ca37cbf9369d5fe97141038673ff0d1aa81c662a4a750cd40db86`. No external peer review or settled priority.

Independently internally audited theorem, 26 Dec 2026. Companion to complete-graph source Eq(1) correction SHAae493882c124b4f8db16ce12b5fde5ad88f1b27bd89af3b894a76435d5c79131. Same Wilson–Baker–Woodhouse PRE97 062301 (2018) arXiv1709.08706 printed pp4–6 Eq(2), high-density vacancy approximation and numerical optimal density of ring. Source https://arxiv.org/pdf/1709.08706 defines all labelled searchers each individually cover entire graph, initial placement uniformly random, total attempt rate per particle1. Eq(2) for M=N−k, small vacancy count k relative to N, predicted S~(N−1)[(N−1)(N−k)+1]/(2k), exact k=1 as source states. We rigorously derive full many-particle scaling and law uniformly along arbitrary M→∞, not merely k small. Qualifies source leading asymptotic only, no accepted correction or full finite-density ring optimization claim. Related literature on single-file diffusion/ordinary covers in source credited; Lacoin circle SSEP cutoff arXiv1401.7296 (rate1 on each neighboring direction), Aldous spectral gap theorem Caputo–Liggett–Richthammer arXiv0906.1238 and standard reversible martingale decomposition/functional CLT credited. Conventional exact-source queries ring exclusion APCT Brownian range and author exact title found source/known SSEP tools, no exact all-many-particle law, priority provisional. No separate named solve count.

## 1. Theorem

On cycle C_N, N≥3, M=M_N∈[1,N−1] particles, k=N−M vacancies, each particle attempts at rate1, chooses ±1 neighbor equally, and moves iff vacant. Start from uniform M-site occupancy (stationary unlabelled SSEP), labels assigned arbitrarily; ordering fixed cyclically thereafter by no passage. C=C_{N,M} is first time every particle has individually visited every vertex, including its initial one. Let S=E C/M. If N→∞ and M_N→∞ at any rate (possibly arbitrarily slowly, and allowing k=1 or other bounded), set
    T_N = N² M (N−1)/k.
Then
    C/T_N => τ = inf{t: max_{s≤t} B_s−min_{s≤t} B_s≥1},
where B standard variance-one Brownian. Convergence holds also in every positive real moment, and
    E exp(−u τ)= sech²(sqrt(u/2)), u≥0;
    E τ=1/2, Var τ=1/12.
In particular,
    S ∼ N²(N−1)/(2k),
uniformly in the sense of every diverging M_N sequence. If ρ=M/N→ρ₀∈[0,1), M→∞, then S/N²→1/[2(1−ρ₀)]. If k=o(N), then S∼N³/(2k), recovering the source approximation (leading order only). For stationary source initial law required for the exact limit, label assignment immaterial. Uniform tail bound for all starts below is used for moment convergence, not claiming same distribution from arbitrary packed deterministic starts. No claim about optimal M if bounded, or full optimal density asymptotics. The M→∞ regime includes M=o(log N); a union bound over microscopic jump count would not prove that regime.

## 2. Exact collective martingale, bracket concentration

Write η_t(x)∈{0,1} occupancy on cycle. Under stationary uniform M-subset distribution, each undirected edge transposes occupation at rate1/2 (when different), and label motion is passage-forbidden. Define total signed displacement J_t by increment +1 for each successful clockwise jump, −1 for each anticlockwise jump. At any occupancy, number of clockwise particle-to-hole oriented pairs equals number anticlockwise, both equal
    R(η)=sum_x η(x)(1−η(x+1))
(the number of runs of particles). So rate of both signs =R/2, total success rate R. Thus J_t square-integrable martingale with jumps ±1 and predictable bracket ∫₀^t R(η_s) ds. Stationary mean
    r̄=E R=M k/(N−1)
by hypergeometric two-site probability, and R≤min(M,k)≤2 r̄ (as max(M,k)≥N/2). Variance ≤4r̄².

Caputo–Liggett–Richthammer's Aldous spectral gap theorem identifies exclusion gap with corresponding one-particle gap (their exclusion corollary, rates adjusted); one-particle on cycle rate1/2 per directional edge has gap g_N=1−cos(2π/N)≥c N^-2. The stationary reversible semigroup L² contraction therefore gives
    |Cov(R(η_t),R(η_0))|≤4 r̄² e^(−g_N t).
Consequently for fixed t≥0,
    Var(∫₀^{tT_N} R ds) ≤8r̄² tT_N/g_N.
By T_N=(NM)²/r̄=N² M (N−1)/k and k≤N−1, T_N/N²≥M→∞. Divide variance by (NM)^4=r̄² T_N² to get O(t N²/T_N)=o(1). Mean normalized bracket t, so monotonicity and finite time-grid convergence give bracket→t uniformly in probability on compact t-intervals. Rescaled jump size 1/(NM)→0, hence standard martingale FCLT (e.g. Whitt exposition arXiv0712.1929 Thm2.1 predictable bracket case) yields
    J_{tT_N}/(NM) => B_t
in Skorokhod J1 with continuous limit (equivalently compact-uniform after standard interpolation). No requirement k→∞.

## 3. Uniform occupancy homogeneity through macroscopic time, including M very slowly diverging

Let normalized prefix discrepancy
    D_N(t)=max_{0≤j≤N} |sum_{x=0}^{j−1} η_t(x)−M j/N|/M.
We show for each fixed H>0,
    sup_{0≤t≤H T_N} D_N(t) ->0 in probability.          (3)

If M/N→1 then deterministic bound by k/M→0, since occupational prefix deviation is minus corresponding vacancy deviation and count between0,k. For any sequence where M/N is bounded above by1−c, fixed c>0, T_N/N²≤M/c. We prove using stationary reversible concentration in blocks of length N², only O_H,c(M) blocks, not microscopic jump count. Together these two cases cover every sequence by subsequence argument.

Fix a real periodic Lipschitz f:R/Z→[0,1] (Lipschitz constant L_f w.r.t circular distance) and test F(η)=sum_x f(x/N)η(x). At stationarity uniform M-subset, F is sample-sum of M bounded deterministic values without replacement, so
    P(|F−E F|>ε M)≤2 exp(−c ε² M)
by Hoeffding for sampling without replacement (or reveal sample sequentially: Doob martingale for expected total has differences bounded by1, since conditional remaining-sum mean changes by coefficient at most1 per newly revealed value). E F=(M/N)sum_x f(x/N).

On a stationary interval [0,N²], define forward Dynkin martingale
    U_t=F(η_t)−F(η_0)−∫₀^t L F(η_s)ds.
Each jump ≤L_f/N, and success rate ≤M, hence predictable quadratic variation over whole block ≤L_f² M. The pure-jump exponential martingale gives maximal Bernstein/Freedman bound
    P(sup_{t≤N²}|U_t|>ε M)≤2 exp(−c_{f,ε} M).
For completeness, for martingale with jumps ≤b and bracket bound v, compensator of exp exponential yields supermartingale exp(θ U_t−[exp(θ b)−1−θb]⟨U⟩_t/b²) for θ>0, using e^{θ z}−1−θ z ≤ [(e^{θb}−1−θb)/b²]z² for |z|≤b. Stop at first threshold, optimize or choose fixed θ small depending f,ε (here b=L_f/N, v=L_f²M), gives exp(−c M); negative same. Constant f=0 Lipschitz trivial.

Stationarity and reversibility (uniform occupancy, symmetric edge swaps) imply reversed path on this block has same CTMC law, with backward analogous martingale Ŷ_u and same bound. At deterministic times t (a.s. no jumps), exact forward/backward cancellation
    2(F(η_t)−F(η_0))=U_t−(Ŷ_{N²}−Ŷ_{N²−t}).
This follows by subtracting reverse martingale increment, whose drift integral is the same ∫₀^t LF. Reversed version chosen càdlàg using left limits; identity on rational deterministic times suffices for maxima by right-continuity. Thus for fixed ε probability of sup excursion >ε M on block bounded C exp(−c_{f,ε} M). Combine with initial stationary concentration. For O(M) consecutive N² blocks (last block can extend past horizon) stationarity gives same bound on each, no independence needed. Union is O(M e^(-cM))→0 for any M→∞.

Choose finite spatial grid on [0,1] with mesh≤ε. For each grid prefix [0,x), approximate indicator on circle from below and above by periodic Lipschitz f^-,f^+∈[0,1] (at endpoints use continuous minorant of open interval and majorant of its closure), differ only on ε-neighborhoods of the two endpoints, integral error O(ε), f identically0/1 for trivial prefixes. Their Riemann sums differ from integrals O_f(1/N). Apply above uniform concentration to these finitely many tests. Gives normalized prefix count close to x within O(ε)+o(1) at all times on chosen horizon; by monotonicity of true cumulative counts, same for intermediate j/N (sandwich between grid prefixes, possible lattice rounding O(1/N) controlled by choosing neighboring grid cuts; indicator convention consistent). Send ε↓0. This establishes (3) in density-away-from-one regime, and in combination deterministic near-full case for all M→∞. In particular does not need M≫lnN. No assumption about independent tag trajectories.

## 4. All tag displacements follow same Brownian range

Label in cyclic order and choose lifted integer positions X_1(t)<...<X_M(t)<X_1(t)+N, extending X_{i+M}(t)=X_i(t)+N for all integer label indices. Start with suitable ordered lifts; successful neighbor jumps update corresponding lift by ±1, preserving strict order of periodic extension (no overtaking). Opposite direction wrap handled by lift. Set Δ_i(t)=X_i(t)−X_i(0), exact J_t=sum_i Δ_i(t).

For any i<j≤i+M, clockwise arc (X_i(t),X_j(t)] length d=X_j−X_i∈[1,N] contains exactly j−i particles including j excluding i. Prefix discrepancy D_N(t) bounds every circular arc count minus M*d/N by ≤2 M D_N(t): if wrap, use complement; integer arc endpoints correspond shifted prefix indices, still exact. Thus
    |X_j(t)−X_i(t)−(j−i)N/M| ≤2 N D_N(t).
At both t and0 subtract this relation. For all i,j∈[1,M], |Δ_i(t)−Δ_j(t)| ≤2N (D_N(t)+D_N(0)). Averaging over j gives
    max_i |Δ_i(t)/N−J_t/(NM)| ≤2(D_N(t)+D_N(0)).
By (3) this tends to0 uniformly in probability over [0,H T_N], for *every tag simultaneously*. Also deterministic bound without (3):
    |Δ_i(t)−Δ_j(t)|≤N,
because each positive order gap stays between0 and N, and the difference of its values at two times is at most N. This deterministic bound later gives restart cover estimate.

A nearest-neighbor lifted path visits all cycle residues iff its unwrapped span max−min≥N−1; at finite t, the visited integer sites in lift form a contiguous integer interval. Define running spans R_i(t) of each Δ_i up to t. For all i simultaneously, R_i(tT_N)/N differs by at most twice previous uniform error from running span of J_{·T_N}/(NM). Combined with martingale FCLT, the minimum over particles of spans, as a process in scaled time, converges on compact intervals to B running range (continuous monotone). Cover time C/T_N is first crossing of threshold (N−1)/N for this minimum span. Brownian τ first reaching1 finite a.s. (≤first exit from [−1,1]); strictly below1 at all earlier times; at τ walk is at one range endpoint, and strong Markov and immediate changes of both signs of Brownian ensure it makes strictly larger range in every subsequent positive interval a.s. Thus inverse hitting-time functional is a.s. continuous at limit path for thresholds tending1. Standard continuous mapping on compacts then increasing horizons, using τ finite, yields C/T_N=>τ. We only assumed stationary initial occupancy, as source does.

## 5. Uniform restart tail and moment convergence

Convergence of hitting times in distribution alone would not give expectation. We show geometric tails on T_N scale even from arbitrary initial configuration, under M→∞.

First, occupancy mixes to stationary in o(T_N) uniformly worst initial. If min(M,k)→∞, Lacoin circle SSEP mixing cutoff theorem arXiv1401.7296 Thm1.1 (rates1 per neighbor, ours factor2 time) gives t_mix(1/4)=O(N² ln min(M,k)). Since ln min≤ln M, and T_N/N²≥M, this is o(T_N). If min(M,k) bounded along a subsequence with M→∞ then k bounded. Spectral gap above and uniform stationary state count binom N k≤N^k give worst start L² total variation bound ≤(1/2) sqrt(binom N k) exp(−g_N t), so t_mix(1/4)=O_k(N² ln N), also o(T_N) as T_N~N^4/k. For arbitrary sequence use any subsequence subsubsequence where min tends∞ or bounded; conclude t_mix(1/4)/T_N→0. If smaller fixed TV tolerance needed, repeat mixing bound constant number of times (standard submultiplicativity dbar). This bound concerns occupancy only, sufficient because J increments depend on occupancy/lifts not particle labels.

From stationary initial occupancy, J_{T_N}/(NM)=>N(0,1). Therefore there is absolute p>0 (say half of P(|Z_standard|>3)) such that probability |J_{T_N}|>3 NM at least p for all sufficiently large N along sequence. For any initial state, wait deterministic mixing time t_mix(p/2)=o(T_N) then consider collective increment over next duration T_N. Occupancy law at burn-in within TV p/2 of stationarity, and distribution of future signed total increments conditional on occupancy independent of label identities; hence probability absolute increment >3 NM at least p/2. On this event *every* particle covers during this second interval: apply deterministic relative displacement bound |Δ_i−J/M|≤N to increments since burn-in (choose lifting at that point), so each lift's absolute displacement exceeds2N, more than N−1. Even 2NM sufficient; choice3 margin.

Thus uniformly all starts, probability of cover in a fresh block length t_mix(p/2)+T_N≤2T_N is ≥p/2. Condition on full history at each deterministic time 2jT_N; the Markov chain of positions with labels (whether prior sites visited or not) obeys same restart bound to cover all residues within the fresh block, and earlier exploration can only help. By induction
    sup_initial P(C>2j T_N) ≤(1−p/2)^j
for all integers j≥0, N sufficiently large. This gives uniform integrability of all positive powers of C/T_N and convergence of corresponding moments from weak limit. It does not require exact cover count Markovianity or label mixing. This bound avoids using the stationary hypothesis after arbitrary stopping times; burn-in handles arbitrary configurations.

## 6. Brownian range first passage transform and constant

For integer r≥1, take a discrete simple symmetric nearest-neighbor random walk starting0 and H_r first time range reaches r. At first attaining span j, at one endpoint; to attain span j+1 the walk must exit current interval by one further step. Conditional on past, embedded duration distribution depends only on j and is same at either endpoint by reflection, hence independent successive increments by strong Markov. For z∈(0,1), let θ>0 solve cosh θ=1/z. Exit from integer interval with boundaries −1,j+1 starting0 or j has generating function cosh(θ j/2)/cosh(θ (j+2)/2), by solving u(x)=z[u(x−1)+u(x+1)]/2 with u(boundaries)=1. Product j=0,...,r−1 telescopes:
    E z^{H_r} = cosh(θ/2)/[cosh(θ r/2) cosh(θ(r+1)/2)].
Set z=exp(−u/r²), then θ r→sqrt(2u). Donsker and same Brownian inverse-span continuity yield H_r/r²=>τ, hence bounded transform convergence yields
    E e^(−u τ)=sech²(sqrt(u/2)), u≥0.
Expansion at u↓0 gives 1−u/2+u²/6+O(u³); Brownian τ dominated by exit from [−1,1] with exponential tail (from unit Gaussian increment magnitude>2 argument), so derivatives identify Eτ=1/2, Eτ²=1/3, Var=1/12. Alternatively expected discrete H_r=r(r+1)/2 by gambler's ruin sum, with uniform exit tails. Therefore E C/T_N→1/2 from §5, and S=E C/M∼T_N/(2M)=N²(N−1)/(2k).

## 7. Prior exact k=1 consistency and scope

Source states exact Eq(2) for single vacancy. Indeed on cycle with M=N−1, only hole moves in unbiased nearest-neighbor lift at total rate1. A path reversal undoes previous swap, so arrangement as a function of net integer vacancy displacement follows deterministic sequence of swaps indexed by integers; success direction along monotonically increasing vacancy position cycles through each M labels once per M successive shifts. Over any range of r consecutive vacancy displacement increments, each particle has swapped either floor(r/M) or ceil(r/M) times in monotone direction, and path backtracking adds no newly visited lift positions beyond extremes. Thus every particle has covered iff vacancy range≥M(N−1)=M². Gambler's ruin sum gives E C=M²(M²+1)/2 and S=M(M²+1)/2, agreeing exactly source N−1 formula for k=1. This is prior check not claimed new. For general k no exact vacancy-position reduction taken for granted; collective martingale, reversible path concentration and lift geometry replace it.

No ring optimum for fixed or bounded M, no deterministic-start Brownian cover law, no statement M bounded except source k=1 consistency is a large-M regime. Source's observation about small optimal ring density is compatible with theorem but not proved globally. All M→∞ expected APCT of order N²/(1−ρ) exact leading constant; no external experimental or historical first claim.


### Direct consequence for the optimal stationary ring density

For a single searcher the exact mean per-searcher cover time is N(N−1)/2. Any sequence of optimal particle counts with a subsequence having M/N bounded away from zero has M→∞ and, by the theorem, mean per-searcher cover asymptotic N²(N−1)/(2(N−M)), strictly larger than the single-searcher comparator by a factor bounded above one (and divergent if M/N→1). Therefore optimal density tends to zero. This corollary is for the stationary ring model and does not determine the optimal bounded or slowly growing particle count.
