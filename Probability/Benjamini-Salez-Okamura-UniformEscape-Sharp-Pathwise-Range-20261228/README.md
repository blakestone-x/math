# Uniform transience: sharp almost-sure range lower envelope, reciprocal exponential tails and a vertex-expanding counterexample to pathwise linearity

Internally audited theorem, not first resolution of the source expected-range conjecture. Natural sharp supplement to Benjamini–Salez and Okamura.

## Primary source and prior scope

Itai Benjamini and Justin Salez, *How fast does the range of simple random walk grow?*, arXiv:2602.11051. The original v1 Feb11 posed vertex-nonamenability implies linear EXPECTED range. Direct last accessible full v3 June1, https://arxiv.org/pdf/2602.11051v3, Theorem1.1, Lemmas2.1–2.2, pp2–3 already establish positive vertex expansion implies uniform escape, and then linear expected range by last-exit decomposition. Latest v4 June22 https://arxiv.org/abs/2602.11051 explicitly WITHDRAWN; comment states main result was already known. We credit the prior result (not a new solution), and reproduce its short proof for self-containment below. Do not cite v4 as a current complete paper; its abstract and withdrawal are direct, v3 full proof is accessible. Our theorem concerns pathwise *lower envelope* and finite-time reciprocal concentration, not expected-range novelty.

Kazuki Okamura, *Asymptotic estimates for multiple point ranges of transient random walks on graphs*, arXiv:2606.00648v1, https://arxiv.org/pdf/2606.00648, p3 conditions (U0),(U1) and Theorem1.2: linear almost-sure lower bound 1−Fsup for the ordinary range under the stronger assumption sup_x P_x(n<T_x<∞)=O((log n)^(-1−δ)). His earlier ALEA11 (2014), 341–357, arXiv:1308.1487, uses a uniform resistance convergence condition which implies uniform return-time tail (U0); this is not just positive escape. His 2026 Eq2.8 also explicitly records ordinary expected linear lower bound by last-exit, no U1 needed. Our example below violates even U0 while keeping positive escape.

Closely related prior graph design: Benjamini–Kozma's construction of nonamenable Liouville graphs using binary-tree levels with attached bounded-degree expanders (see Lyons–Peres Probability on Trees and Networks and associated lecture notes); no novelty is assigned to adding horizontal edges to binary-tree levels, or to elementary biased-walk/holding-time facts. Here use complete graphs at levels for unbounded degrees; the new claim is the range-envelope application. Targeted exact searches for uniformly transient range loglog lower, nonamenable graph pathwise range liminf, binary-tree complete levels range and site-restricted WRS/Diderot returned no matching theorem; current repo exact source ID 2602.11051 zero (indexed main 98670dbeea52c8c41d5afdb485f39ac1a57a4311). Priority remains provisional and direct-registry full coverage not guaranteed. No assertion that every technical ingredient is new.

## 1. Universal statement

Let (X_t) be any time-homogeneous Markov chain on a countable space E, and let R_t=|{X_0,...,X_t}| for integer t≥0. Suppose uniform escape

    ε:=inf_x P_x(T_x^+=∞)>0,   T_x^+=inf{t≥1:X_t=x}.

If ε<1 write λ=−log(1−ε)>0. Then for every 0<a<λ there is C_a<∞, uniformly in t and initial state, such that for x≥max(1,1/a),

    P_x0((t+1)/R_t≥x) ≤ C_a x e^(−a x).                    (1)

Here x0 is the initial state and x is a positive real threshold. In particular all fixed positive reciprocal moments are uniformly bounded; indeed E exp(b(t+1)/R_t) uniformly bounded for all b<λ. Furthermore, for every initial state,

    liminf_(t→∞) (loglog t) R_t/(t+1) ≥ λ    almost surely, (2)
    limsup_(t→∞) R_t/(t+1) ≥ ε              almost surely. (3)

If ε=1 then R_t=t+1 almost surely and the assertions extend with λ=∞. No reversibility or spatial symmetry assumed. Consequent sharp-order growth holds on all infinite connected locally finite vertex-nonamenable simple graphs as in the source. Constants in (2) are lower bounds only, not an asserted optimal λ-dependent numerical constant.

There is a single explicit such graph with outer vertex expansion exactly 1, starting from any vertex, for which

    0 < liminf_(t→∞) (loglog t) R_t/(t+1) ≤ 6
    and limsup_(t→∞) R_t/(t+1)>0            almost surely. (4)

Hence uniformly linear expected growth cannot be strengthened to a linear almost-sure lower bound under positive vertex expansion or uniform escape alone. The order t/loglog t is universally valid and sharp. No claim that the value 6 is the exact example lower envelope.

## 2. Discovery-stopping-time estimate

Set L_t(v)=Σ_{s=0}^t 1_{X_s=v}, so Σ_v L_t(v)=t+1. Let σ_i=inf{t≥0:R_t=i}, with σ_1=0 and σ_i=∞ if never reached. By the strong Markov property and iteration at return times, conditional on the entire history up to σ_i on {σ_i<∞}, the total number of visits to the newly discovered state X_{σ_i} from σ_i onward (including that visit) has a geometric law on {1,2,...} with success probability P_{X_{σ_i}}(T^+=∞)≥ε. This geometric description does not assume independent local times at different vertices; it follows from repeatedly restarting the same chain upon return.

For each 0<a<λ the conditional exponential moment is bounded by M_a=ε e^a/[1−(1−ε)e^a] (the geometric law with smallest success probability stochastically dominates), uniformly. In particular for deterministic t, the event σ_i≤t is measurable at σ_i and

    E[1_{σ_i≤t} exp(a L_t(X_{σ_i}))] ≤ M_a P(σ_i≤t).

Use L_t≤future total local time, since before discovery no visits occurred. Conditional expectation for σ_i=∞ is avoided by restriction to σ_i≤t; at t=0 this includes σ_1 only. Sum i=1,...,t+1 (the maximum possible discoveries), yielding the slightly stronger estimate

    E Σ_{v:L_t(v)>0} exp(a L_t(v)) ≤ M_a E R_t ≤ M_a(t+1). (5)

Jensen applied pathwise to the R_t occupied sites gives

    Σ_{v:L_t(v)>0} exp(a L_t(v)) ≥ R_t exp(a(t+1)/R_t).

Writing y=(t+1)/R_t≥1, divide by t+1 in (5):

    E[e^(a y)/y]≤M_a.

The function e^(a y)/y is increasing for y≥1/a (its derivative is e^(a y)(a y−1)/y²). Markov's inequality gives (1) with C_a=M_a. For any 0<b<λ choose b<a<λ; integrating the tail shows sup E e^(b y) finite. More directly e^(b y)≤sup_{y≥1} y e^(-(a−b)y) times e^(a y)/y. All reciprocal moments then follow. This is an exponential upper bound on inverse range ratio, not a one-point return-time tail condition.

## 3. Almost-sure lower envelope and limsup

Fix a<λ, b>1 and δ>0. Apply (1) at t_j=floor(b^j) and threshold x_j=((1+δ)/a)loglog(t_j+e^e), for sufficiently large j. The probabilities are at most C(log j) j^(-1−δ), since log(t_j+e^e)~j log b. Their sum is finite. Borel–Cantelli gives eventual R_{t_j}≥[a/(1+δ)](t_j+1)/loglog(t_j+e^e). For t_j≤t<t_(j+1), monotonicity gives R_t≥R_{t_j}, t_j/t≥1/b+o(1), and loglog t/loglog(t_j+e^e)→1. Thus the liminf is at least a/[b(1+δ)]. Taking countably many a↑λ, b↓1, δ↓0 gives (2) on one probability-one event for each starting state. If ε=1 immediate no-return at every deterministic time by conditional Markov and countable union, hence no repeats ever.

For (3), the prior elementary last-exit formula

    R_t=Σ_{s=0}^t 1_{X_s absent from X_{s+1},...,X_t}

implies E_x R_t≥ε(t+1), conditioning at each deterministic s. More strongly, fix a deterministic s and let F_s be history through s. The full future range at horizon s+t is at least the number of distinct states within segment X_s,...,X_{s+t}. By Markov,

    E[R_(s+t)/(s+t+1) | F_s] ≥ ε(t+1)/(s+t+1).

Let V=limsup_t R_t/(t+1), a bounded F_∞-measurable variable. Conditional reverse Fatou for variables between 0 and1 gives E[V|F_s]≥ε for every s. Conditional-expectation martingale convergence as s→∞ gives V≥ε almost surely. This proves (3) in full generality without stationarity, or any need for within-clique occupancy concentration. It also proves positive limsup in the sharp example once uniform escape established.

## 4. Prior vertex expansion to uniform escape, self-contained

The following is exactly the prior Benjamini–Salez v3 Lemmas2.1–2.2 mechanism. Let G be infinite connected locally finite simple, vertex expansion ι>0. For f≥0 finitely supported, Dirichlet energy E(f)=Σ_{unordered edges}(f(u)−f(v))², ||f||²=Σ_v f(v)². With M f(y)=max_{z∼y}f(z), d_y=(M f(y)−f(y))_+, layer cake on level sets of f² gives

    ι||f||²≤Σ_y [(M f(y))²−f(y)²]_+ 
            =Σ_y(2 f(y)d_y+d_y²)
            ≤2||f|| sqrt(2E(f))+2E(f).

Thus E(f)≥A(ι)||f||² with A=(sqrt(1+ι)−1)²/2. The inequality for general f follows by absolute value. For f(x)=1 truncate f to [0,1]. If at least deg(x)/2 neighbors have f≤1/2, E≥deg(x)/8 by incident edges. Otherwise ||f||²≥deg(x)/8 and E≥A deg(x)/8. Taking inf over finitely supported f(x)=1 and recalling standard effective-capacity identity Cap(x)=deg(x)P_x(T_x^+=∞) gives uniform escape ε≥min(1,A)/8. Simplicity matters because neighbor count matches degree. This argument is credited prior, consistent with withdrawn abstract's main result already known; it is not the new theorem.

## 5. Explicit sharp graph

Let G have all vertices of the infinite rooted binary tree, and all parent-child edges, plus every edge between two distinct vertices at the same depth. This is connected, locally finite, simple. For any finite nonempty S, there are 2|S| distinct tree children of its vertices (unique parent). At most |S| lie in S, so outer vertex boundary ≥|S|. For S=all levels 0,...,k, boundary exactly level k+1, ratio 2^(k+1)/(2^(k+1)−1)→1. Hence ι_V(G)=1 and by §4 uniform escape, so (2),(3) give the lower and limsup halves of (4).

Let L_t be depth. For level k≥1 each vertex degree 2^k+2: 2^k−1 clique neighbors, one parent, two children. At each step the depth chain remains k with probability (2^k−1)/(2^k+2)=1−3/(2^k+2), moves to k−1 with probability 1/(2^k+2), and to k+1 with probability 2/(2^k+2). At root k=0 it moves to1 certainly. Each level-sojourn finite a.s. (positive geometric exit rate). The embedded depth chain at genuine depth changes is nearest-neighbor with +1 probability2/3, except forced +1 at0. Couple to sum of iid ±1 with + probability2/3 by shared uniforms, replacing any proposed negative increment at0 by +1. The reflected depth dominates initial level plus that sum at all move indices, which tends to +∞ by strong law. It hits every level above its start almost surely; physical time for each finite number of moves is finite. Denote τ_k first reach level k, a finite stopping time for k above start. Because depth changes only by ±1, before τ_k all earlier visited levels ≤k−1.

Fix 0<c<1/3. At τ_k ask whether the depth stays k for the next h_k=ceil(c 2^k log k) steps, event A_k. Conditional on F_{τ_k}, its exact probability is

    p_k=(1−3/(2^k+2))^(h_k) = k^(-3c+o(1)).

Indeed log p_k=−3c log k+O(2^-k log k). Thus Σ_k p_k diverges. Event A_k is measurable by F_{τ_(k+1)}: if τ_(k+1) occurs before the proposed holding period ends, a depth change already occurred and the event is false; otherwise the status is known by that stopping time. Consequently for k from any starting K, iterated conditioning on F_{τ_k} gives probability of no A_k for K≤k≤M equal to ∏_(k=K)^M(1−p_k)→0. Countable K implies infinitely many A_k a.s. (This is an explicit conditional Borel–Cantelli argument, not an independence assumption between arbitrary visits).

On A_k at t_k=τ_k+h_k the walk has visited no level above k, so R_{t_k}≤2^(k+1)−1 and t_k≥h_k. The function loglog t/(t+1) decreases for all sufficiently large t (differentiate; 1/[t log t] times t+1 is eventually less than loglog t). Consequently

    (loglog t_k) R_{t_k}/(t_k+1)
       ≤ 2^(k+1) loglog(h_k)/(h_k+1) →2/c,

since loglog h_k/log k→1. Along infinitely many k this bounds the liminf above by2/c. Take countably many c↑1/3 to get ≤6. This argument requires no bound on time to reach level k, nor on the amount of prior backtracking. Universal (2) gives a deterministic positive lower bound and (3) a positive limsup. Thus the exact order of the lower envelope and failure of linear pathwise lower growth are rigorous.

## 6. Separation from Okamura's stronger uniform tail assumptions

For v a vertex of a large clique level k, the probability of returning to v before leaving that level is at least (2^k−1)/(2^k+2)×1/4: condition first move internal; at each subsequent step from a different same-level vertex, probability to hit v is 1/(2^k+2) and probability to leave level is 3/(2^k+2), so race chance exactly1/4. For any fixed n, probability of returning within n steps without leaving level ≤n/(2^k+2) by union bound; probability of any depth change within n starting at v is ≤3n/(2^k+2), also by first-exit union bound. Thus P_v(n<T_v^+<∞)≥(2^k−1)/(4(2^k+2))−4n/(2^k+2)→1/4 as k→∞. Uniform in all v this rules out even (U0) of Okamura. There is no conflict with his stronger linear a.s. laws under (U1). In contrast our example satisfies prior positive expansion and linear expected range.

This proves a sharp universal pathwise lower-envelope order under uniform escape alone, including countable Markov chains, and gives explicit vertex-expanding simple-graph sharpness. No original expected-range conjecture claim, no first numerical coefficient or exact distribution claim. Two independent cold mathematical and source audits passed. Priority beyond cited prior work and external review remain provisional.
