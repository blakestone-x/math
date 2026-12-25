# Equal-order, equal-size, degree-sequence-preserving nonlocality of random-walk cover-time responses

**Candidate mathematical manuscript, December 25, 2026.** Independent cold audits and final priority review required before any public claim.

## Abstract

Ian Meng Si's nonlocality theorem establishes that even arbitrarily large ambient-degree-labelled neighborhoods of a start and the endpoints of a prospective edge cannot determine whether adding that edge increases or decreases expected simple random walk cover time. His construction uses graphs of unequal orders and his concluding open problem 2 asks for equal order. We answer that question affirmatively and strengthen it to graphs having identical order, edge count and complete degree multiset, in addition to all the original local marked data and scalar invariants. The construction uses a shared remote clique, with the same number of degree-two and leaf vertices distributed either among equally short pendant paths or among one long path and many pendant leaves. The proof uses Si's exact cut-vertex transfer identity, together with Poisson thinning, a coupon race and elementary hitting-time estimates.

## 1. Source and precise scope

Ian Meng Si, *Nonlocality of Cover-Time Changes Under Edge Addition*, arXiv:2608.27474v1, August 19, 2026, https://arxiv.org/html/2608.27474v1, Theorem 1.1 and §7 open problem 2. The paper's Theorem 1.1 constructs opposite-sign responses with indistinguishable marked ambient-degree-labelled radius-r neighborhoods but unequal graph orders. The explicit further question is whether equal order can also hold. We establish that and more. We do not claim to resolve the strict-nonequality Conjectures 6.2 or 6.3, the worst-start classification, or the polynomial sign-certificate question.

For a connected finite simple undirected graph G and start s, let C(G,s) be the expected number of steps until every vertex has been visited by simple random walk initially at s, including s among the visited vertices. For distinct nonadjacent vertices u,v, define δ_s(G;uv)=C(G+uv,s)−C(G,s). The radius-r marked datum is the induced graph on all vertices at graph distance at most r from {s,u,v}, with each of s,u,v individually marked and every visible vertex labelled by its degree in all of G. This is exactly Si's Definition 3.1.

**Theorem.** For every integer r≥1 there exist connected finite simple graphs G⁻,G⁺ with distinct marked vertices s,u,v and missing edge uv, such that:
1. The marked radius-r data of G⁻ and G⁺ are isomorphic, preserving each mark and all ambient degree labels.
2. Their orders, edge counts, and multisets of all ambient vertex degrees agree.
3. In both graphs, d_s=d_u=d_v=1, dist(s,{u,v})=2, and the effective resistance R_uv for unit edge resistors is 2.
4. δ_s(G⁻;uv)<0<δ_s(G⁺;uv).

In fact, the graphs described below work for every sufficiently large integer K for each fixed r. The negative sign tends to minus infinity at a quantitative polynomial rate, and the positive sign is at least a positive constant times K asymptotically.

## 2. Exact excursion transfer identity (credited to Si)

Let H be a remote connected graph attached at a distinguished vertex c, with at least one other vertex. Form G by adding precisely the three pendant leaves s,u,v adjacent to c. Let m=|E(G)|. In G+uv the degree at c stays unchanged, and m increases by one.

In the artificial-time construction, assign an independent rate-one Poisson clock to every possible departure edge from c. Each ring carries an independent random mark, a full simple-random-walk excursion from c beginning along that edge and ending on its first return to c. Sorting all rings chronologically gives successive actual walk excursions, since departure labels are independent uniform and the marks have the requisite conditional laws. Artificial time is only an ordering device, not the physical number of walk steps.

The remote completion time T is the first artificial ring time by which the union of remote excursion marks has visited every vertex of H. Let J be the conditional expected number of unused physical steps in that terminal remote excursion, measured from first visiting the last previously unseen remote vertex until returning to c. J is nonnegative and is the expected hitting time to c from that last vertex. Write a=E exp(−T) and b=E exp(−3T/2).

Si's Theorem 3.2, Eq. (3.15), supplies the following exact response identity:
 
δ_s(G;uv)/2 = E T − (2m−1)(a−2b/3) − E[J(exp(−T)−exp(−3T/2))].   (1)

For completeness, the derivation is short. The old and new local pair completion times A and B, independent of T and its remote marks, have tails P(A>t)=2 exp(−t)−exp(−2t) and P(B>t)=2 exp(−3t/2)−exp(−2t). The first formula is the maximum of independent rate-one arrival clocks. The second follows from the new triangle's two transient phases: neither endpoint visited leaves at rate 2, entering the one-visited phase at rate 1 and completion at rate 1; from one endpoint visited the rate to completion is 3/2. Solving these two first-order equations gives the stated tail. Old terminal local completion has one unused physical return step, new terminal local completion has expected two unused physical steps. The expected total length of all complete excursions through completion is 2m E max(T,A) or 2(m+1) E max(T,B), by Wald's identity and Kac's mean return length 2m/d_c (the artificial rate of all departures is d_c). The index of the terminal excursion is a stopping time of the chronological marked sequence; its event of not stopping before index i depends only on the first i−1 marks, so Wald does not require independence of the terminal mark's length from its coverage outcome. Exponential interarrival spacings are independent of those chronological marks. Subtract the expected unused suffix for whichever of remote and local completes last; local and remote ring times have no ties. The initial forced step s→c is common. Thus the cover expectations are
C(G,s)=1+2m E max(T,A)−P(A>T)−E[J 1_{T>A}],
C(G+uv,s)=1+2(m+1) E max(T,B)−2P(B>T)−E[J 1_{T>B}].
With c₂=E exp(−2T), E max(T,A)=E T+2a−c₂/2, E max(T,B)=E T+4b/3−c₂/2, P(A>T)=2a−c₂, P(B>T)=2b−c₂. The difference of remote suffix contributions is E[J(2a_t−2b_t)], where a_t=exp(−T), b_t=exp(−3T/2), by independence. This yields (1). All stopped expectations are integrable because the finite connected graph admits a specified finite sequence of excursion marks covering it with positive probability, and mean full return lengths are finite. The tower property and strong Markov property give the remote suffix expectation J even though which vertex completes the coverage is random.

We use (1), not a new attribution claim about it.

## 3. The two remote graphs

Fix r and put R=max(r,4). Let K grow through positive integers and put D=floor(K^(3/4)). All statements below concern large K, in particular D≥1 and K≥2.

The common portion of H consists of the stem c=w₀,w₁,...,w_R=g, a path of R edges, and a clique on g together with D new vertices. Denote its number of clique edges by M=D(D+1)/2.

* In H⁻ attach K disjoint pendant paths of length two to g. Thus each arm contains one new degree-two vertex and one new leaf.
* In H⁺ attach K−1 pendant leaves directly to g and one pendant path of length K+1 to g. This also creates K degree-two vertices and K leaves.

Nothing else is attached to these vertices. Let G⁻,G⁺ result by adjoining s,u,v as in §2. Both have N=4+R+D+2K vertices and m=3+R+M+2K edges. In the remote arms, both graphs have the same K degree-two vertices and K leaves, and the degree of g is 1+D+K in both. The clique-only vertices have degree D, the stem internal vertices degree two, and the marked and c degrees are the same. Hence their complete ambient degree multisets coincide, even if degree values happen to overlap between named classes.

Every route from the marked vertices to the distinguishing remote arms passes through c and the stem. The gate g is at distance R+1≥r+1 from the marked set. Both radius-r data therefore consist of the common marked star and the same visible initial stem segment (for r=1 the stem starts outside the visible ball). All ambient degree labels in that segment agree. In particular the boundary stem vertex is followed by another stem vertex in both graphs. The three marks have degree one and mutual distances two; the unit-current problem between u and v uses exactly uc and cv, since every other branch attaches at the sole common vertex c. Thus R_uv=2 by series resistance.

It remains to prove strict opposite signs from (1).

## 4. Negative graph

All departures from c into H⁻ begin along cw₁. They occur at rate one in the artificial time.

### Individual hit bound

For each remote vertex z≠c, a complete excursion from c along cw₁ visits z with probability at least 1/(R+2).

Indeed, the probability to reach g before returning to c from w₁ is 1/R by gambler's ruin, also valid when R=1. Conditional on reaching g, examine successive g-departures until the first one which reaches c without returning to g. Every g-departure edge is chosen uniformly and each attempt has an independent return trajectory. A departure toward w_{R−1} reaches c with probability 1/R and otherwise returns to g. A departure into a specified two-edge arm reaches its terminal leaf before returning to g with probability 1/2. The race between these two success types, which have per-attempt probabilities proportional to 1/R and 1/2, reaches the specified arm's tip first with probability (1/2)/(1/2+1/R)=R/(R+2). Thus the unconditional hit probability for a terminal leaf is at least 1/(R+2), and its arm's middle vertex is then also reached. A clique-only vertex is certainly visited if its direct g-departure occurs before a terminal stem exit, giving conditional race probability 1/(1+1/R) and unconditional probability at least 1/(R+1). A stem vertex is reached whenever g is reached, probability 1/R. No assumption about independent visits to different targets is made.

Thinning the external remote rate-one clock separately for each vertex gives
P(T>t)≤min(1,(N−4) exp(−t/(R+2))).
With n₀=N−4=R+D+2K, integrating this bound yields
E T≤(R+2)(1+log n₀)=O_R(log K).   (2)

### A lower bound on the Laplace transform

Consider just one complete remote excursion from c, conditioned on reaching g. To bound the probability it covers all remote vertices before returning to c, construct an auxiliary artificial clock at g for the ordered departures from g. Give each departure edge at g an independent rate-one Poisson process and independent excursion marks, stopping at the first departure into the stem which reaches c without returning to g. In these independent marked Poisson processes:
* successful visits to the tips of each of the K arms have rate 1/2;
* direct visits to each of the D clique-only vertices have rate 1;
* terminal stem exits have rate 1/R.

The first success times of all these types are independent, because the underlying departure edge processes and marks are independent. Earlier unsuccessful attempts do not terminate the excursion. A success in a clique excursion may visit several vertices; using only direct visits for the lower bound deliberately ignores this advantage. The artificial clock at g correctly represents the labels and trajectories of successive g-departures, and is unrelated to the outer clock at c except as part of the mark.

Let V be the maximum of the K rate-1/2 and D rate-one coupon first-success times. The chance of all successes before an independent rate-1/R terminal stem exit is E exp(−V/R). The expectation of V is at most 2H_{K+D}≤2(1+log(K+D)), since the rate-one clocks can be replaced by stochastically larger independent rate-1/2 clocks for this bound. By Jensen's inequality, conditional on reaching g, this chance is at least
exp(−2/R)(K+D)^(−2/R).

All stem vertices have already been seen on reaching g. Multiplying by 1/R shows that a single complete remote excursion covers H⁻ with probability at least
p_K=R^(-1) exp(−2/R)(K+D)^(−2/R).  (3)
The first such successful mark in the outer rate-one remote process occurs at a rate at least p_K, by independence of successive marks. The actual remote completion time T is no later than this mark time (coverage can accumulate across marks). Therefore
a=E exp(−T)≥p_K/(1+p_K)≥p_K/2.   (4)
This is a lower bound, not an exact law of T.

### Sign

We have b≤a and J≥0, so (1) implies
δ_s(G⁻;uv)/2≤E T−(2m−1)a/3.
Here m=M+O_R(K) with M asymptotic to K^(3/2)/2. Equations (2)–(4) consequently give a negative term of order at least K^(3/2−2/R), which diverges polynomially and dominates O_R(log K). Since R≥4, the exponent is at least 1. For every sufficiently large K the response is strictly negative.

## 5. Positive graph

Let l=K+1 be the long arm length and h=R+l be the distance from c to its terminal leaf. The unique path to that leaf passes through g. During an external excursion from c starting along cw₁, the probability to visit this leaf before returning to c is 1/h. This is the gambler's-ruin probability on a path of length h; all off-path subgraphs meet that path only at g and return there almost surely, so deleting their excursions preserves the embedded nearest-neighbor symmetric path walk (equivalently, the harmonic hitting-probability function is constant on those off-path subgraphs).

Thus the first outer excursion visiting the terminal long-arm leaf has artificial time Θ with exponential distribution of rate 1/h. Necessarily T≥Θ, giving
E T≥h,   a≤1/(h+1).   (5)

### Uniform terminal-return bound

For a bridge xy with target side containing y, the expected time of hitting y starting at x is 2|E(C_x)|+1, where C_x is the component containing x after deleting xy. One proof sums the first-step hitting-time equations over all vertices of C_x: the internal edge terms cancel, leaving h_x equal to the sum of original ambient degrees in C_x, which is 2|E(C_x)|+1. Each successive bridge toward the target must be crossed, and the strong Markov property adds these crossing expectations.

In our graph H⁺, this yields exact
E_g T_c=R²+2R(M+2K),  (6)
since each of the R stem bridges has the remote clique and all 2K arm edges on the gate side, plus respectively 0,...,R−1 residual stem edges. The same formula is valid for the full old or unit-inserted graph until it hits c, since these differ only beyond c.

From distance j along the long arm, E T_g=j(2l−j)≤l²; every short leaf has hitting time one to g. A clique-only vertex hits g in mean D steps, because at every step before reaching g the walker has exactly one neighbor g among D neighbors (no other branch at those clique-only vertices). From any stem vertex the hitting time to c is at most (6), by the same bridge sum. Thus, conditional on whichever remote vertex completes coverage, J is bounded above by the deterministic number
J_max=max(l²,D,1)+R²+2R(M+2K)=K²(1+o(1)).  (7)
The last equality uses fixed R and M=O(K^(3/2))=o(K²).

### A useful terminal exponential bound

Write f(t)=exp(−t)−exp(−3t/2), t≥0. It is nonnegative and never greater than 1/4: substituting y=exp(−t/2) gives y²(1−y)≤4/27 (differentiate on [0,1]). Also f(t)≤exp(−t). Although f is not monotone, the event Θ≤1 permits the first bound and the event Θ>1 permits f(T)≤exp(−T)≤exp(−Θ), because T≥Θ. Consequently its expectation is at most
E f(T)≤(1/4)P(Θ≤1)+E[exp(−Θ)1_{Θ>1}]
≤(1/4+exp(−1))/h.  (8)
Indeed P(Θ≤1)≤1/h and the final expectation is an integral against the density h^(-1)exp(−t/h), bounded by exp(−1)/h. Let c₀=1/4+exp(−1)<1.

### Sign

Since a−2b/3≤a, Eq. (1) with (5), (7) and (8) implies
δ_s(G⁺;uv)/2≥h−(2m−1)/(h+1)−c₀ J_max/h.
As K→∞ with r fixed, h/K→1, (2m−1)/(h+1)=O(K^(1/2))=o(K), and J_max/(hK)→1. Dividing the last lower bound by K yields limit inferior at least 1−c₀>0, proving strict positivity for every sufficiently large K. No false monotonicity assumption about f or independence of J and T is needed.

This completes the theorem.

## 6. Novelty and limitations

The explicit source question is item 2 of Si's §7, preceding the statements/declarations. The original Theorem 1.1 has unequal order and does not match the full degree sequence. Our construction has the same order, edge count, complete degree sequence, and all the source's marked invariants. It is a new application of the source's exact transfer identity, and the identity and Poisson ordered-excursion mechanism are credited to the source. The coupon race at an unseen gate and the long-arm versus short-arm rearrangement are the extra steps.

Direct priority screening on December 25, 2026: WRS exact arXiv 2608.27474 returned zero works; title/summary query "equal order cover time nonlocality" returned zero; full-text "Ian Meng Si cover time nonlocality" returned zero (reported by independent prior-art worker). Indexed search for the exact source title and equal-order extension found the August 19 source, still listing the question as open. This is provisional, not proof of priority. A final direct prior search and two independent mathematical audits are required before publication.

We do not claim that matching other global invariants, e.g., spectrum or stationary-distribution joint geometry, has been achieved. We do not resolve strict equality exceptions or the worst-start sign. The construction is asymptotic in K for each fixed r; no optimized size bound is asserted.

## Bibliography

Ian Meng Si. Nonlocality of Cover-Time Changes Under Edge Addition. arXiv:2608.27474v1, August 19, 2026. https://arxiv.org/abs/2608.27474v1. Theorem 1.1, Definition 3.1, Theorem 3.2 and §7 item 2.

J. L. Doob. Classical gambler's-ruin/harmonic hitting probabilities; see also P. G. Doyle and J. L. Snell, Random Walks and Electric Networks, 1984, as cited by Si. Only elementary one-dimensional ruin and hitting-time first-step equations are used here.
