# Rigorous two-Gumbel fixation time for beneficial mutants on quasi-regular dense graphs

David Hathcock and Steven H. Strogatz, *Fitness dependence of the fixation-time distribution for evolutionary dynamics on graphs*, Phys. Rev. E 100 (2019), 012408, DOI 10.1103/PhysRevE.100.012408, arXiv:1812.05652v3, §VI.B.1, printed p12 and Fig. 7, give numerical and mean-field evidence that the actual Moran birth–death process on Erdős–Rényi random graphs has the complete-graph weighted two-Gumbel fixation law, and leave its rigorous range of fitness and edge probabilities open. Their supplement S4.A, printed pS5 onward, proves the complete-graph asymptotic skew, conjectures the analogous all-order calculation, and gives a coupon-collector motivation. We credit their exact law prediction and complete-graph results; we prove the full centered law and moments on the complete graph and transfer it to actual, configuration-dependent beneficial-mutant dynamics on graphs satisfying a uniform cut/degree condition. In particular all fixed p>0 and all fixed beneficial fitness r>1 are covered. We do not claim the deleterious conditional rare-event or neutral regime here, nor arbitrary bounded-degree graphs.

Priority provisional. Conventional direct searches for exact title, Moran random graph Gumbel fixation law, and author follow-ups found the source, Hathcock's Cornell thesis again presenting random graph simulations/prediction, later *Asymptotic absorption-time distributions in extinction-prone Markov processes* arXiv:2103.08522 (adjacent one-dimensional extinction theory), and *The Moran Process on a Random Graph*, Random Structures & Algorithms DOI 10.1002/rsa.70003 (fixation probabilities rather than the time law). No matching actual dense graph conditional law found. Repo live exact source and title query no match and main dc4c74f347015d41b5eef692750f254cfbd6ed71 unrelated. Not human-reviewed or priority-settled; mathematical candidate for independent audit.

## 1. The law and the deterministic graph condition

Let G_n be a finite connected simple undirected graph on n vertices. A Moran birth–death update selects a reproducing vertex with weight r if mutant, 1 if wild; then its uniformly random neighbor adopts its type. Start with one mutant at an arbitrary vertex. Stop on all mutant or all wild. Let T_n be the number of updates, including unchanged updates, until absorption. Study its conditional law on fixation (all mutant). Equivalently run a continuous-time clock of rate one for attempted updates. In the proof we use accelerated rate n, for which absorption time is denoted τ_n.

Suppose numbers d_n>0 and ε_n→0 exist such that every vertex degree lies in [(1−ε_n)d_n,(1+ε_n)d_n], and every nontrivial S⊂V, |S|=k, satisfies

(1−ε_n)d_n k(n−k)/(n−1) ≤ e(S,S^c) ≤ (1+ε_n)d_n k(n−k)/(n−1).     (1)

Fix r>1. Write γ=r−1 and c=γ/r. If ε_n log n→0, then uniformly in the initial vertex, the probability of fixation tends to c, and conditionally on fixation,

T_n/n − [(1+r)/(r−1)] log n
⇒ (G_1+r G_2)/(r−1)+[(1+r)/(r−1)] log c,                   (2)

where G_1,G_2 are independent standard Gumbels, P(G≤x)=exp(−e^{-x}). The same holds for τ_n. If moreover ε_n=O(n^{-δ}) for some δ>0, every fixed positive integer moment of the centered conditional law converges. In particular, with γ_E Euler's constant,

E[T_n | fix]/n = [(1+r)/(r−1)](log n+log c+γ_E)+o(1),
Var(T_n | fix)/n² → [(1+r²)/(r−1)²] π²/6.

The analogous moments for τ_n are divided by one rather than n. Hence centering and scaling by the actual conditional mean and standard deviation gives precisely the source's weighted standardized Gumbel convolution, and all standardized cumulants converge to its moments. The same results hold for r_n→r>1 if (r_n−r)log n→0, by the uniform estimates below.

For G(n,p_n), assume n p_n /log³ n→∞. With probability tending to one, the graph satisfies (1) with d_n=(n−1)p_n and ε_n=O(sqrt(log n/(n p_n))). Thus the conditional fixation-time law (2) holds in probability over the graph, uniformly in starting vertex. If n p_n≥n^δ for some fixed δ>0, the conditional centered moments and standardized law also converge in probability. This includes all fixed p∈(0,1], in particular the source's p=1/4. This is a quenched-in-probability statement, not an assertion about averaging moments over rare exceptional disconnected graphs.

## 2. Uniform complete-graph analysis: rates and absorption tail

Write b_r(k),d_r(k) for the complete-graph birth and death rates with attempted clock rate n:

b_r(k)= r k(n−k)/[(n−1)(1+γ k/n)],
d_r(k)= k(n−k)/[(n−1)(1+γ k/n)].

Their ratio is r. Hence the embedded jump chain is the usual biased simple walk on {0,...,n}, and the fixation probability from k equals (1−r^{-k})/(1−r^{-n}). Rates of actual mutant-number changes on any graph satisfying (1) will be bounded between fixed multiples of these rates; we first record a general bound used repeatedly.

For any finite Markov configuration process whose number k of mutants has jumps only ±1, with conditional upward probability at each actual change at least p_0>1/2, and total change rate at least c_0 min(k,n−k), there is a constant C such that the expected time to absorption from every configuration is at most C log(n+1). Indeed, write q_0=1−p_0 and ρ=q_0/p_0<1. For any current level k, after leaving it there is conditional probability at least p_0(1−ρ)>0 of never returning before absorption: after an upward jump, the probability to hit k from k+1 before n is at most ρ by the stopped supermartingale ρ^{K_j−k} for the embedded count (conditioning on full history is valid since upward probability≥p_0). For k=n−1 the upward jump already absorbs. Thus the number of visits to each k has a geometric upper tail uniformly in initial state, and its expected sum of holding times is at most C/min(k,n−k) by the exponential holding mean conditional on the configuration. Summing gives the assertion. The same argument for discrete attempted updates, with total change probability at least c_0 min(k,n−k)/n, bounds expected total attempted updates by Cn log(n+1), since unchanged attempts preserve configuration and the holding count is geometric.

By Markov inequality and the strong Markov property at deterministic multiples of 2C log(n+1) (or appropriate integer multiples of 2Cn log(n+1) in discrete time), the absorption-time tail at those multiples is bounded by 2^{-j}. All fixed positive moments are therefore O(log^m n) (or O((n log n)^m) in discrete time), uniformly in initial state. This applies to the complete chain and to all the positive-bias envelopes and actual graph dynamics below, with constants uniform when r ranges in a compact subinterval of (1,∞).

## 3. Early supercritical branching

Take a=floor(n^{1/4}), using n large enough that a≥2. For the complete chain started at one, stop at a or 0. On levels 1≤k<a, the rates have the form r k h(k), k h(k) with h(k)=(n−k)/[(n−1)(1+γ k/n)]=1+O(a/n), uniformly for r in a fixed compact subset of (1,∞). Couple the embedded chain and unit exponentials with the continuous-time linear birth–death branching process Z with per-particle birth r and death 1, from one. Its stopped holding times are those of the complete chain multiplied by h(k), so their total differs from its time by at most C(a/n) times the branching time; this is pathwise up to the stopping level. Both hit a with probability (1−1/r)/(1−r^{-a}).

The standard branching martingale e^{-γt} Z_t has an L² limit W with mean one. For completeness its generating function solves ∂_t F=rF²−(r+1)F+1, F(0,z)=z; solving yields the distribution of W as an atom 1/r at zero and, conditional on W>0, an exponential of rate c=γ/r. For example substitute z=e^{-s e^{-γt}} in this solution and pass to the limit, obtaining E e^{-s W}=1/r+c²/(c+s). Its second moment is bounded uniformly for r in the compact interval. Survival probability is c, and W>0 agrees with survival a.s. (extinction forces W=0 and the masses coincide).

On hitting a at τ_a before extinction, the future branching property gives W=e^{-γ τ_a} sum_{i=1}^a W_i, with W_i independent of the pre-hitting history and iid as W. Their average tends to one in L² uniformly for such r. Conditional on hitting a, future extinction probability is r^{-a}; the conditional law of W on eventual survival is precisely the above exponential, since survival implies hitting a (indeed W>0 guarantees exponential growth). Consequently, conditionally on hitting a,

γ τ_a−log a ⇒ −log W* = G_1+log c,

with W* exponential of rate c. The error from replacing log of the future average by zero tends to zero in probability. These assertions remain valid for r_n→r, since L² bounds are uniform and the explicit limit law depends continuously on r.

All centered moments converge as well. Lower tail: Doob's bound for the nonnegative martingale gives P(τ_a≤t, hit a)≤e^{γt}/a, since hitting a by time t forces max_{s≤t} e^{-γs}Z_s≥a e^{-γt}. Upper tail: on {t<τ_a<∞}, 1≤Z_t<a. The explicit linear birth–death generating function above gives the distribution of Z_t conditional on Z_t>0 as geometric on the positive integers with success parameter γ/(r e^{γt}−1) (equivalently (r−1)e^{-γt}/(r−e^{-γt})); its probability of values below a is at most C a e^{-γt} uniformly. Thus both tails of γ τ_a−log a conditional on hitting a are exponentially bounded uniformly in a,r. This gives convergence of every centered moment and O(log^m a) moments of τ_a on hit. The O(a/n) time distortion therefore tends to zero in every fixed L^m on the same event. The first stage of the complete chain has the stated Gumbel asymptotics.

## 4. Deterministic middle with vanishing fluctuations

Start the complete chain at a, and stop at n−a or floor(a/2). The probability of exiting at the lower endpoint is at most r^{−(a−floor(a/2))} by the same gambler's-ruin supermartingale. Define the smooth potential on 0<x<1

g_r(x) = [log x−r log(1−x)]/γ.

Its derivative times the macroscopic drift b_r(k)/n−d_r(k)/n equals n/(n−1): direct algebra gives g'_r(x)= (1+γx)/(γ x(1−x)), and (b−d)/n=γ n x(1−x)/[(n−1)(1+γx)]. For k between the endpoints, Taylor expansion of g_r((k±1)/n) around x=k/n yields

|L_n g_r(k/n)−1|≤C/a,
Γ_n(g_r)(k/n) := b_r(k)[g_r((k+1)/n)−g_r(k/n)]²
 + d_r(k)[g_r((k−1)/n)−g_r(k/n)]² ≤ C/a.                 (3)

Indeed, uniformly for those k and their adjacent points, |g'_r(x)|≤C/min(x,1−x), |g''_r(x)|≤C/min(x,1−x)². The rate sum is ≤C min(k,n−k). The Taylor remainders and the squared increments are at most C/min(k,n−k) after multiplying by the rates; this is O(1/a). Constants uniform for compact r. Here L_n is the generator of the accelerated chain and Γ its jump-martingale bracket rate.

Call the stopping time σ. It is bounded by full absorption time and so Eσ^m≤C_m log^m n from §2. The martingale M_t for g_r stopped at σ has E M_σ²≤(C/a) Eσ=O(log n/a) by (3). Dynkin's identity gives

g_r(K_σ/n)−g_r(a/n)=σ+M_σ+O(σ/a).

On upper exit, the left side equals
g_r(1−a/n)−g_r(a/n)=[(1+r)/γ]log((n−a)/a).
The error tends to zero in L² on upper exit. The lower-exit event has exponentially small probability and all uncentered moments of the absorption time are O(log^m n). Thus the actual time from a to n−a on eventual fixation differs from [(1+r)/γ] log(n/a) by o_P(1). It differs by o(1) in every fixed centered L^m as well: on upper exit apply interpolation between the polynomially vanishing second-moment error and its O(log^{2m+2} n) higher moment bound (from σ and deterministic g difference). On lower exit apply Cauchy–Schwarz to the full absorption-time moment bound and exponentially small probability. Conditioning on eventual fixation from a changes none of these estimates, since that probability tends uniformly to one. This yields the stated deterministic middle contribution.

## 5. Final subcritical branching and independence

At n−a mutants, let J=n−K denote the wild population. For 1≤j≤2a, J has birth d_r(n−j)=(j/r) h_1(j), death b_r(n−j)=j h_1(j), with

h_1(j)= r(n−j)/[(n−1)(1+γ(1−j/n))]=1+O(a/n).

Couple the stopped process J from a to 0 or 2a with a linear subcritical birth–death branching process of per-particle birth 1/r and death 1, from a individuals, by sharing jump chain and exponential holding variables. The probability of reaching 2a before 0 is at most r^{-a} for either process. Up to this event the times differ by O(a/n) times the branching extinction time. Branching extinction is the maximum of a independent lineage lifetimes with survival probability from one at time t

p(t)= c e^{-c t}/[1−r^{-1}e^{-c t}],     c=1−1/r.

This follows from the same generating-function equation for birth 1/r and death 1. Hence at t=(log a+x)/c, a p(t)→c e^{-x}, and the probability of extinction by t tends to exp(−c e^{-x}). It follows that c τ_ext−log a⇒G_2+log c. The explicit survival formula bounds the upper centered tail by C e^{-x} for x≥0 and the lower centered tail by exp(−c_* e^x) whenever the time argument is nonnegative, with constants uniform for compact r. All centered moments therefore converge, and uncentered moments are O(log^m a). The graph chain's possible visit to 2a contributes a negligible error in every centered moment on eventual fixation, by the exponential hitting bound and §2. The same is true of the branching process; its full extinction moments satisfy the preceding bound. Thus the complete-chain final stage contributes (G_2+log c)/c after centering by (log a)/c.

Under conditioning on eventual fixation, the successive hitting times of a and n−a are independent stage cuts in the following sense. The complete count is Markov, and the states at the two stopping times are deterministic. Its conditional-on-fixation law is the Doob transform by h(k)=(1−r^{-k})/(1−r^{-n}); this transform has the strong Markov property, and at each stopping time the remaining law depends only on the deterministic level. Therefore the early and final stage times are independent under this conditioning. The early stage law conditional on full fixation is exactly its law conditional on hitting a, by the unconditioned strong Markov property and the constant success probability from a. The middle and final analyses apply as written under full fixation. Adding the independent limits and the deterministic middle yields (2) on the complete graph, including every centered moment. The argument is uniform for parameter sequences r_n→r in compact subintervals of (1,∞), with deterministic centering evaluated at r_n. If also (r_n−r)log n→0, this centering is interchangeable with that at r.

## 6. Comparison with the actual graph process

Let S be the current mutant set of size k. The accelerated actual configuration transition rates for increasing and decreasing mutant number are

B(S)= nr/[n+γ k] sum_{u∈S} |N(u)∩S^c|/deg(u),
D(S)= n/[n+γ k] sum_{v∈S^c} |N(v)∩S|/deg(v).

By (1), both oriented weighted boundary sums are within relative O(ε_n) of k(n−k)/(n−1). Write e_n=C ε_n→0 with sufficiently large absolute C. Uniformly in S,

(1−e_n)b_r(k)≤B(S)≤(1+e_n)b_r(k),
(1−e_n)d_r(k)≤D(S)≤(1+e_n)d_r(k).

The actual count need not be Markov. Nevertheless there is a pathwise ordered coupling, starting all counts at one, with the two Markov envelopes L_n,U_n whose lower birth/death rates are ((1−e_n)b_r,(1+e_n)d_r) and upper rates are ((1+e_n)b_r,(1−e_n)d_r). Absorbing levels 0,n are included. One explicit construction is to couple actual configurations and envelopes as a finite-state continuous-time joint chain with the required marginals: whenever two adjacent ordered counts coincide, share all births of the lower count with births of the upper and all deaths of the upper with deaths of the lower, using the rate inequalities, and assign residual events to the allowed single count. If all three are equal, nested sharing for the three births (largest rate at upper count) and three deaths (largest rate at lower count); choose the actual target vertex by its correct normalized directional transition probabilities. When counts differ, individual jumps cannot violate order (unit jumps), and unrelated clocks may be separate. This construction is valid for actual configurations with possible unchanged attempted updates ignored, and preserves L_n≤K_n≤U_n at all times. The outer processes each have fixed birth/death ratio

r_- = r(1−e_n)/(1+e_n),    r_+ = r(1+e_n)/(1−e_n).

They are complete-graph count chains at fitness r_± with a state-dependent common speed θ_±(k)=1+O(e_n) uniformly: dividing their death rates by d_{r_±}(k) shows θ_-(k)=(1+e_n)(1+(r_-−1)k/n)/(1+γk/n), and likewise θ_+ with (1−e_n). This also matches the birth rates by their ratio. Coupling embedded jump chains and holding exponentials with the corresponding complete chains gives pathwise time multiplication bounds 1±O(e_n) up to absorption, with fixation event identical. By §2 and the complete law, this creates an o_P(1) centered time distortion on fixation, since e_n log n→0; it is o(1) in every fixed L^m as well by the unconditional log-moment bound and success probability bounded below. Finally r_±−r=O(e_n), so their centered successful times tend to the same law (2), with all centered moments converging. Both envelope fixation probabilities tend to c, and their difference is O(e_n)+O(ρ^n) for some fixed ρ<1 by the explicit finite gambler's ruin formula.

Under the ordered coupling, the fixation events satisfy E_L⊂E_actual⊂E_U. On E_L, the hitting times obey τ_U≤τ_actual≤τ_L, with all three successes. Since P(E_U\E_L)→0 and P(E_actual)→c>0, the conditional CDF for the actual process is squeezed between the envelope conditional CDFs up to a vanishing error. This proves the asserted convergence in law with deterministic centering. If e_n=O(n^{-δ}) for some δ>0, the exceptional mismatch event has polynomially small probability. By §2 all actual and envelope uncentered absorption-time moments are O(log^m n), so every fixed centered mth moment contribution of this event tends to zero by Cauchy–Schwarz. On the common fixation event the centered actual time is ordered between centered envelope times, giving uniform integrability of every absolute centered power using their moment convergence (e.g. use their higher moment bounds and probability denominators bounded below). Thus every conditional centered moment converges, yielding actual standardized limit and the mean/variance formulas.

## 7. Random graph condition, exact update count

For G(n,p_n) and nontrivial S of size k≤n/2, the cut size has binomial mean p_n k(n−k). Chernoff yields failure of a relative ε_n bound at most 2 exp(−ε_n² p_n k(n−k)/3) for ε_n≤1. Set ε_n=C sqrt(log n/(np_n)). Taking C sufficiently large, union over at most n^k sets of size k and all k≤n/2 gives probability o(1) of any failure. Complements cover all larger k; singleton cuts are the degree bounds. Thus (1) holds with the stated parameters and automatically implies connectedness. The hypothesis np_n/log³n→∞ ensures ε_n log n→0; np_n≥n^δ gives the polynomial smallness for moments with possibly smaller exponent. All preceding estimates are deterministic and uniform over good graphs, so hold in probability conditionally on graph and starting vertex.

Finally generate attempted updates by a Poisson clock of rate n independent of the discrete update choices. Conditional on T_n counting attempted updates to absorption, τ_n is sum_{i=1}^{T_n} E_i/n with iid mean-one exponentials independent of that chain and fixation. By the discrete analogue of §2, E T_n^m=O((n log n)^m) uniformly. Conditional variance gives E(τ_n−T_n/n)²=O(log n/n). More generally, the 2mth moment of the centered exponential sum conditional on T_n is at most C_m(T_n^m+T_n), by expansion and disappearance of single indices. Hence the difference converges to zero in every fixed L^m, also conditional on fixation since its probability is bounded below. This proves all claims for discrete time, and source continuous rate-one units agree after dividing time by n.

The original paper's two-Gumbel prediction is thus established for all fixed beneficial fitness and all dense fixed-p ER graphs, including a growing sparse degree regime, without replacing the actual mutant set by a Markov chain. Scope excludes near-critical r→1 and deleterious r<1 on irregular graphs, for which successful conditioning is a different problem.