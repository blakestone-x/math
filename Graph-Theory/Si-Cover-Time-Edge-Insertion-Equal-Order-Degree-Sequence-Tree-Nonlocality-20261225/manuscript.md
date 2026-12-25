# Degree-sequence-preserving nonlocality of random-walk cover-time responses, already on trees

**Candidate mathematical manuscript v2, December 25, 2026.** Independent cold audits and final priority review required before any public claim. This strengthens the frozen v1 clique-assisted construction by eliminating the clique entirely. The tree simplification was suggested by an independent research worker.

## Abstract

Ian Meng Si's nonlocality theorem establishes that even arbitrarily large ambient-degree-labelled neighborhoods of a start and the endpoints of a prospective edge cannot determine whether adding that edge increases or decreases expected simple random walk cover time. His construction uses graphs of unequal orders, and his concluding open problem 2 asks for equal order. We answer that question affirmatively and strengthen it to **trees** having identical order, edge count and complete degree multiset, in addition to all the original local marked data and scalar invariants. Two trees share a stem; beyond its invisible gate, the same number of degree-two and leaf vertices are distributed either among equally short pendant paths or among one long path and many pendant leaves. The proof uses Si's exact cut-vertex transfer identity, Poisson thinning, a coupon race and elementary path hitting times.

## 1. Source and precise scope

Ian Meng Si, *Nonlocality of Cover-Time Changes Under Edge Addition*, arXiv:2608.27474v1, August 19, 2026, https://arxiv.org/html/2608.27474v1, Theorem 1.1 and §7 open problem 2. The paper's Theorem 1.1 constructs opposite-sign responses with indistinguishable marked ambient-degree-labelled radius-r neighborhoods but unequal graph orders. The explicit further question is whether equal order can also hold. We establish that and more. We do not claim to resolve the strict-nonequality Conjectures 6.2 or 6.3, the worst-start classification, or the polynomial sign-certificate question.

For a connected finite simple undirected graph G and start s, let C(G,s) be the expected number of steps until every vertex has been visited by simple random walk initially at s, including s among the visited vertices. For distinct nonadjacent vertices u,v, define δ_s(G;uv)=C(G+uv,s)−C(G,s). The radius-r marked datum is the induced graph on all vertices at graph distance at most r from {s,u,v}, with each of s,u,v individually marked and every visible vertex labelled by its degree in all of G. This is exactly Si's Definition 3.1.

**Theorem.** For every integer r≥1 there exist finite trees G⁻,G⁺ with distinct marked vertices s,u,v and missing edge uv, such that:

1. The marked radius-r data of G⁻ and G⁺ are isomorphic, preserving each mark and all ambient degree labels.
2. Their orders, edge counts, and multisets of all ambient vertex degrees agree.
3. In both graphs, d_s=d_u=d_v=1, dist(s,{u,v})=2, and the effective resistance R_uv for unit edge resistors is 2.
4. δ_s(G⁻;uv)<0<δ_s(G⁺;uv).

In fact, the graphs described below work for every sufficiently large integer K for each fixed r. Both post-insertion graphs are unicyclic, with unique cycle a triangle, and share order, size and degree multiset as well. The negative sign tends to minus infinity at a polynomial rate and the positive sign is bounded below asymptotically by a positive constant times K.

## 2. Exact excursion transfer identity (credited to Si)

Let H be a remote connected graph attached at a distinguished vertex c, with at least one other vertex. Form G by adding precisely the three pendant leaves s,u,v adjacent to c. Let m=|E(G)|. In G+uv the degree at c stays unchanged, and m increases by one.

In the artificial-time construction, assign an independent rate-one Poisson clock to every possible departure edge from c. Each ring carries an independent random mark, a full simple-random-walk excursion from c beginning along that edge and ending on its first return to c. Sorting all rings chronologically gives successive actual walk excursions, since departure labels are independent uniform and the marks have the requisite conditional laws. Artificial time is only an ordering device, not the physical number of walk steps.

The remote completion time T is the first artificial ring time by which the union of remote excursion marks has visited every vertex of H. Let J be the conditional expected number of unused physical steps in that terminal remote excursion, measured from first visiting the last previously unseen remote vertex until returning to c. J is nonnegative and is the expected hitting time to c from that last vertex. Write a=E exp(−T) and b=E exp(−3T/2).

Si's Theorem 3.2, Eq. (3.15), supplies the following exact response identity:

δ_s(G;uv)/2 = E T − (2m−1)(a−2b/3) − E[J(exp(−T)−exp(−3T/2))].   (1)

For completeness, the derivation is short. The old and new local pair completion times A and B, independent of T and its remote marks, have tails P(A>t)=2 exp(−t)−exp(−2t) and P(B>t)=2 exp(−3t/2)−exp(−2t). The first formula is the maximum of independent rate-one arrival clocks. The second follows from the new triangle's two transient phases: neither endpoint visited leaves at rate 2, entering the one-visited phase at rate 1 and completion at rate 1; from one endpoint visited the rate to completion is 3/2. Solving these equations gives the stated tail. Old terminal local completion has one unused physical return step, new terminal local completion has expected two unused physical steps. The expected total length of all complete excursions through completion is 2m E max(T,A) or 2(m+1) E max(T,B), by Wald's identity and Kac's mean return length 2m/d_c (the artificial rate of all departures is d_c). The index of the terminal excursion is a stopping time of the chronological marked sequence; its event of not stopping before index i depends only on the first i−1 marks, so Wald does not require independence of the terminal mark's length from its coverage outcome. Exponential interarrival spacings are independent of those chronological marks. Subtract the expected unused suffix for whichever of remote and local completes last; local and remote ring times have no ties. The initial forced step s→c is common. Thus the cover expectations are

C(G,s)=1+2m E max(T,A)−P(A>T)−E[J 1_{T>A}],

C(G+uv,s)=1+2(m+1) E max(T,B)−2P(B>T)−E[J 1_{T>B}].

With c₂=E exp(−2T), E max(T,A)=E T+2a−c₂/2, E max(T,B)=E T+4b/3−c₂/2, P(A>T)=2a−c₂, P(B>T)=2b−c₂. The difference E[J 1_{T>B}]−E[J 1_{T>A}] equals 2 E[J(exp(−T)−exp(−3T/2))] by independence. This yields (1). All stopped expectations are integrable because the finite connected graph admits a specified finite sequence of excursion marks covering it with positive probability, and mean full return lengths are finite. The tower property and strong Markov property give the remote suffix expectation J even though which vertex completes the coverage is random.

We use (1), not a new attribution claim about it.

## 3. The two remote trees

Fix r and put R=max(r,4). Let K grow through positive integers; assume K≥2.

The common portion of H consists of the stem c=w₀,w₁,...,w_R=g, a path of R edges.

* In H⁻ attach K disjoint pendant paths of length two to g. Each arm contains one new degree-two vertex and one new leaf.
* In H⁺ attach K−1 pendant leaves directly to g and one pendant path of length K+1 to g. This also creates K degree-two vertices and K leaves.

Nothing else is attached. Let G⁻,G⁺ result by adjoining s,u,v as in §2. Both are trees on N=4+R+2K vertices and m=3+R+2K edges. In the remote arms, both graphs have the same K degree-two vertices and K leaves, and the degree of g is 1+K in both. The stem internal vertices have degree two, the marks all have degree one, and c has degree four. Hence their complete ambient degree multisets coincide, even when these degree values overlap. Adding the edge uv in either tree creates a unique triangle and changes exactly the same two degrees from 1 to 2.

Every route from the marked vertices to the distinguishing remote arms passes through c and the stem. The gate g is at distance R+1≥r+1 from the marked set. Both radius-r data therefore consist of the common marked star and the same visible initial stem segment (when r=1 the stem starts outside the visible ball). All ambient degree labels in that segment agree. The three marks have degree one and mutual distances two; the unit-current problem between u and v uses exactly uc and cv, since every other branch attaches at the sole common vertex c. Thus R_uv=2 by series resistance.

It remains to prove strict opposite signs from (1).

## 4. Negative response (equally short arms)

All departures from c into H⁻ begin along cw₁ and occur at rate one in the artificial time.

### Individual hit bound

For each remote vertex z≠c, a complete excursion from c along cw₁ visits z with probability at least 1/(R+2).

Indeed, the probability to reach g before returning to c from w₁ is 1/R by gambler's ruin. Conditional on reaching g, examine successive g-departures until the first one which reaches c without returning to g. A departure toward w_{R−1} reaches c with probability 1/R and otherwise returns to g. A departure into a specified two-edge arm reaches its terminal leaf before returning to g with probability 1/2. Successes of those two types have respective per-attempt probabilities proportional to 1/R and 1/2; their two-type race hits the specified arm's tip first with probability (1/2)/(1/2+1/R)=R/(R+2). Thus the unconditional probability of visiting a terminal leaf is at least 1/(R+2), and its arm's middle vertex is then also reached. Stem vertices are all reached whenever g is reached, probability 1/R. No assumption about independent visits to different targets is made.

Thinning the external rate-one remote clock separately for each vertex gives

P(T>t)≤min(1,(R+2K) exp(−t/(R+2))).

Integrating this bound yields

E T≤(R+2)(1+log(R+2K))=O_R(log K).   (2)

### A lower bound on the Laplace transform

Consider one complete remote excursion from c, conditioned on reaching g. To bound the probability it covers all remote vertices before returning to c, construct an auxiliary artificial clock at g ordering the g-departures. Give each departure edge at g an independent rate-one Poisson process and independent excursion marks, terminating at the first departure into the stem which reaches c without returning to g. Successful visits to each of the K arm tips then have rate 1/2, and terminal stem exits have rate 1/R. The first success times of all these types are independent because their departure-edge processes and marks are independent. Earlier unsuccessful attempts do not terminate the excursion. This artificial clock at g represents the labels and trajectories of successive g-departures correctly and is unrelated to the outer clock at c except as part of the mark.

Let V be the maximum of K independent rate-1/2 first-success times. The chance of visiting every tip before an independent rate-1/R terminal stem exit is E exp(−V/R). We have E V=2H_K≤2(1+log K). By Jensen's inequality, conditional on reaching g, the chance is at least exp(−2/R) K^(−2/R).

All stem vertices have already been seen on reaching g. Multiplying by 1/R shows that a single complete remote excursion covers H⁻ with probability at least

p_K=R^(-1) exp(−2/R) K^(−2/R).  (3)

The first such successful mark in the external rate-one remote process occurs at rate at least p_K by independence of successive marks. The actual remote completion time T is no later than this mark time (coverage can accumulate across marks). Therefore

a=E exp(−T)≥p_K/(1+p_K)≥p_K/2.   (4)

This is a lower bound, not an exact law of T.

### Sign

We have b≤a and J≥0, so (1) implies

δ_s(G⁻;uv)/2≤E T−(2m−1)a/3.

Now m=2K+R+3. Equations (2)–(4) bound the response above by O_R(log K)−c_R K^(1−2/R) for a constant c_R>0. Since R≥4 the exponent is at least 1/2, the negative term dominates, and every sufficiently large K gives strictly negative response.

## 5. Positive response (one long arm)

Let l=K+1 be the long arm length and h=R+l be the distance from c to its terminal leaf. The unique path to that leaf passes through g. During an external excursion from c starting along cw₁, the probability to visit this leaf before returning to c is 1/h. This is gambler's ruin on a path of length h; all off-path short arms meet the path only at g and return there almost surely, so deleting their excursions preserves the embedded successive nearest-neighbor path moves with equal probabilities (equivalently, the harmonic hitting-probability function is constant on off-path arms).

Thus the first external excursion visiting the terminal long-arm leaf has artificial time Θ with exponential law of rate 1/h. Necessarily T≥Θ, giving

E T≥h,   a≤1/(h+1).   (5)

### Uniform terminal-return bound

For a bridge xy with target side containing y, the expected time of hitting y starting at x is 2|E(C_x)|+1, where C_x is the component containing x after deleting xy. One proof sums the first-step hitting-time equations over all vertices of C_x: internal edge terms cancel, leaving the initial value at x equal to the sum of original ambient degrees in C_x, which is 2|E(C_x)|+1. Each successive bridge toward the target must be crossed and the strong Markov property adds these crossing expectations.

In H⁺, exactly

E_g T_c=R²+4RK,  (6)

since each of the R stem bridges has all 2K arm edges on the gate side, plus respectively 0,...,R−1 residual stem edges. This formula also holds for the full old or unit-inserted graph until it hits c, since these differ only beyond c.

From distance j along the long arm, E T_g=j(2l−j)≤l² by path hitting time; every short leaf has hitting time one to g. From any stem vertex the hitting time to c is at most (6) by the same bridge sum. Thus J is bounded above by the deterministic number

J_max=l²+R²+4RK=K²(1+o(1)).  (7)

### Terminal exponential bound

Write f(t)=exp(−t)−exp(−3t/2), t≥0. It is nonnegative and never greater than 1/4: substituting y=exp(−t/2) gives y²(1−y)≤4/27. Also f(t)≤exp(−t). Although f is not monotone, the event Θ≤1 permits the first bound, and on Θ>1 we have f(T)≤exp(−T)≤exp(−Θ), because T≥Θ. Consequently,

E f(T)≤(1/4)P(Θ≤1)+E[exp(−Θ)1_{Θ>1}]
≤(1/4+exp(−1))/h.  (8)

Indeed P(Θ≤1)≤1/h and the last expectation is an integral against density h^(-1) exp(−t/h), bounded by exp(−1)/h. Put c₀=1/4+exp(−1)<1.

### Sign

Since a−2b/3≤a, Eq. (1) with (5), (7) and (8) implies

δ_s(G⁺;uv)/2≥h−(2m−1)/(h+1)−c₀ J_max/h.

As K→∞ with fixed R, h/K→1, (2m−1)/(h+1)=O(1), and J_max/(hK)→1. Dividing the lower bound by K gives limit inferior at least 1−c₀>0, proving strict positivity for large K. No false monotonicity assumption about f or independence of J and T is needed.

This completes the theorem.

## 6. Novelty and limitations

The explicit source question is item 2 of Si's §7. His original Theorem 1.1 has unequal order and includes a large clique; it does not match full degree sequences. Our construction consists solely of trees (or unicyclic graphs after insertion), has the same order, edge count, complete degree sequence, and all source marked invariants. It is an application of the source's exact transfer identity; the identity and Poisson ordered-excursion mechanism are credited. The coupon race at an invisible gate and long-arm versus short-arm rearrangement provide the additional steps. The original v1 clique-assisted proof is valid but unnecessary: removing the clique leaves negative insertion response growing polynomially rather than logarithmically and retains the positive response. This simplification was suggested independently in review.

Direct priority screening on December 25, 2026: WRS exact arXiv 2608.27474 returned zero works; title/summary query "equal order cover time nonlocality" returned zero; full-text "Ian Meng Si cover time nonlocality" returned zero (reported by independent prior-art worker). Indexed search for the exact source title and equal-order extension found the August 19 source, still listing the question as open. This is provisional, not proof of priority. Final direct priority review and independent mathematical audits are required before publication.

We do not claim matching other global invariants (e.g. spectrum or diameter), nor resolve strict equality exceptions or the worst-start sign. The construction is asymptotic in K for fixed r; no optimized size bound is asserted.

## Bibliography

Ian Meng Si. Nonlocality of Cover-Time Changes Under Edge Addition. arXiv:2608.27474v1, August 19, 2026. https://arxiv.org/abs/2608.27474v1. Theorem 1.1, Definition 3.1, Theorem 3.2 and §7 item 2.

P. G. Doyle and J. L. Snell. Random Walks and Electric Networks, 1984, as cited by Si. We use elementary one-dimensional ruin and hitting-time first-step equations.
