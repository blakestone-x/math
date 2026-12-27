# Exact logarithmic diameter and mean distance of the two-sided sequential nearest-neighbor graph

**Candidate proof; independent audits and comprehensive priority verification pending.** December 27, 2026.

## Source and scope

A. Ponomarenko, arXiv:2604.19733v1, https://arxiv.org/pdf/2604.19733, Section 6, item 1, p.12 asks for properties including diameter of the two-sided sequential graph. The model is the fixed linearly ordered vertex set [n], arriving in a uniform random permutation, with each arriving vertex joined to its nearest earlier vertex on either side when present; original edges retained. This is not the distinct directionless fixed-K circle model of Conjecture 6.1.

For priorities T_i (arrival times), the criterion for {i,j}, i<j, is exactly T_k>max(T_i,T_j) for every i<k<j. Negate priorities to obtain an iid continuous horizontal visibility graph (HVG). Thus its degree distribution is not an independently new question: see B. Luque, L. Lacasa, F. Ballesteros and J. Luque, Horizontal visibility graphs: exact results for random time series, Phys. Rev. E 80 (2009), 046103, https://doi.org/10.1103/PhysRevE.80.046103, arXiv:1002.4526. Their Section IV.C, Eq. (26), approximates mean distance by 2 log n, while Fig. 8 reports a fitted coefficient near 1.3. We establish the exact coefficient 4/3. The Cartesian/BST representation itself is prior, e.g. Fano Yela, Thalmann, Nicosia, Stowell and Sandler, Online visibility graphs: Encoding visibility in a binary search tree, Phys. Rev. Research 2, 023069 (2020), https://doi.org/10.1103/PhysRevResearch.2.023069. Related maximum-distance branching machinery for random Apollonian networks concerns different face dimensions/offspring rules, e.g. Komjáthy–Vadon arXiv:1310.3864 and arXiv:1303.5213, not this graph. Huang arXiv:2611.29929 treats degree statistics, including exact maximum degree, not the two-sided diameter here.

Direct conventional searches for this source, iid HVG diameter and exact mean coefficients returned the above related sources, not an exact settlement. Live blakestone-x/math searches for 2604.19733 and Ponomarenko diameter were empty before investment and again just before this note (indexed unrelated search results at df806dae190bb00ca360fad5482f6a5881f2855d). Comprehensive registry/author priority is not established.

## Theorem

Let G_n be the graph above, R its first vertex, and U,V independent uniform vertices sampled with replacement conditional on G_n. All logarithms are natural.

Define a=max_{λ>1} λ^{-1} log(λ(λ+1)/2). The maximizer λ_* is unique and satisfies

log(λ_*(λ_*+1)/2)=1+λ_*/(λ_*+1).

Then v=1/a=λ_*(λ_*+1)/(2λ_*+1), and

diam(G_n)/log n → 2v in probability.

Numerically λ_*≈2.92069 and 2v≈3.34761. Under the canonical uniform-gap growing coupling below, convergence is almost sure. Moreover

E d(U,V)=(4/3)log n+O(1).

The theorem concerns graph shortest paths, not a prescribed greedy routing path. It does not rely on source Corollary 4.5 or another interval-greedy assertion.

## 1. Exact embedding and distance stability

Use iid continuous spatial points inserted in order, retaining only their relative order. Their relative ranks after n arrivals have the source permutation law. At each arrival the new rank is uniform on the n+1 gaps of the current ordered list and independent of past relative ranks: this follows by counting uniform permutations via successive insertion ranks. Consequently assign each active gap an independent exponential clock of rate 1, split that gap into two at its clock event, and retain the edge from the new point to each existing endpoint. Two exterior gaps have just one endpoint. The first vertex is inserted at time zero.

The next gap is uniform and the time to reach n vertices is the sum of independent exponentials of rates 2,3,...,n. These holding times have summable variances and divergent harmonic means, whence T_n/log n→1 a.s.; in particular the population process is nonexplosive. All statements about real-time graph growth below use this coupling.

Two endpoints of an interior active gap are adjacent: they were consecutive at the later endpoint's arrival. Adding a new vertex joined to these two endpoints (or just one at an exterior gap) cannot decrease the distance between old vertices, since any segment through the new vertex can be replaced by the preexisting edge between distinct endpoints, or erased if it returns to the same endpoint. Thus every vertex's distance to R is fixed upon birth, namely one plus the minimum height of its existing gap endpoints.

Heights of adjacent endpoints differ by at most one. Interior gap types are A_h (endpoint heights h,h) and B_h (h,h+1); exterior type C_h has single endpoint height h. The split rules are exact:

A_h → B_h+B_h;
B_h → B_h+A_{h+1};
C_h → C_{h+1}+B_h.

The root separates the left and right sides: no edge joins a point to its opposite side across an earlier root, by the visibility criterion. The two exterior gaps after root insertion therefore seed independent left/right growth processes.

## 2. Exact ballistic interior height

Consider an interior process seeded at A_0 at time zero. The A-to-A genealogy skips B generations. An A gap first waits Exp(1), then creates two B spines of the same height. Each spine splits along its single B continuation at independent rate 1; every split produces an A child of height one greater. The A offspring point process is therefore two independent rate-one Poisson streams shifted by a common independent Exp(1). Different A particles have independent copies. There are infinitely many direct A offspring over infinite time, all born at finite times, and only finitely many births in any bounded time interval, by nonexplosion of the gap process.

Its mean reproduction measure μ has Laplace transform

m(λ)=∫e^{-λs}μ(ds)=2/[λ(λ+1)], λ>0.

Write τ_h for earliest A birth at generation h. By independence, the expected exponential-weighted sum over generation h is m(λ)^h (Tonelli handles infinite offspring). For any c<a, choose λ>1 with λc+log m(λ)<0. Markov then gives P(τ_h≤ch)≤[e^{λc}m(λ)]^h, a summable bound. Hence liminf τ_h/h≥a a.s.

For the matching upper bound, the tilted measure ν_λ(ds)=e^{-λs}μ(ds)/m(λ) is the law of a sum of independent Exp(λ) and Exp(λ+1), as seen by its Laplace transform. Its mean b(λ)=1/λ+1/(λ+1). The function g(λ)=λb(λ)+log m(λ) is strictly decreasing since g'=λb'<0; g(1)>0 and g(∞)=-∞. Differentiation shows that g=0 exactly at the unique maximizer λ_* and b(λ_*)=a. For every c>a choose λ<λ_* sufficiently close that a<b(λ)<c and g(λ)>0. Choose δ>0 such that b+δ<c and g−λδ>0.

The expected number of A generation L descendants born within cL of an A ancestor is at least

m(λ)^L exp[λL(b−δ)] P_{ν_λ}(S_L/L∈[b−δ,b+δ]),

where S_L is a sum of L independent tilted reproduction times. This follows by convolving the mean measures and changing measure. The last probability tends to 1 by LLN, so this expectation exceeds 1 for some finite L. The number counted is finite a.s. and integrable, bounded by the ordinary finite-time gap population. Retain, every L generations, offspring born within cL of the retained ancestor. This is a supercritical Galton–Watson process with independent reproduction, because selected descendants' future offspring processes have not been used to select their birth times. Survival has positive probability. The A root has infinitely many direct A offspring; conditional on their birth times (determined entirely by its own reproduction clocks) their subtrees are independent. Almost surely at least one survives this selection. On its surviving line, at coarse levels the birth times are bounded by a finite random offset plus c h. Between coarse levels they are no larger than at the next selected level, by nonnegative lifetimes. Thus limsup τ_h/h≤c a.s. Taking countably many c↓a proves τ_h/h→a.

It follows by inversion that the maximum A generation born by time t is asymptotic to vt a.s. Every A birth supplies endpoints of its height. Heights of newly produced vertices from a B or A gap of index h are h+1; every B index is inherited from an ancestor A of that index. Thus the maximum vertex height differs from the maximum A generation by at most one. This proves the claimed interior height speed. A process seeded at B_h obtains its first A_{h+1} in finite time and hence has at least this speed.

## 3. Exterior immigration does not alter height speed

For θ>0, use the positive vector w_A,w_B satisfying

Λ w_A=2w_B−w_A, Λ w_B=e^θ w_A,

where Λ=Λ(θ)=(-1+sqrt(1+8e^θ))/2. The active-gap weight is the sum e^{θh}w_type over interior gaps. Its expected value at time t from an interior seed of index 0 is the initial weight times exp(Λt), by the generator identities. For full integrability, truncate at a fixed number of splits and use the nonnegative weight's bounded per-split multiplicative increase and total rate bounded by the Yule gap count, or directly solve the expected branching renewal equations: on bounded times each generation's expected weight is bounded by (constant)^j t^j/j!, so the series is absolutely convergent. In particular this yields an expectation bound C exp(Λt) for either seed. Every vertex of an interior subtree that has been born is still an endpoint of some active gap in that subtree (subdivision preserves the outer anchors), so height at least x implies a current gap index at least x−1. Markov gives an upper probability bound C exp(Λt−θ(x−1)) on its maximum height.

Set θ=log(λ_*(λ_*+1)/2), so Λ=λ_* and Λ/θ=v. Also v>1: λ(λ+1)/2<exp(λ) for λ>1 (e^λ≥1+λ+λ²/2). Thus a<1 since its maximum is attained at finite λ_*.

Each exterior C spine advances one height at its rate-one clock events. Its j-th event occurs at time s_j and seeds a new independent B subtree of index j−1. By the Poisson SLLN, for 0<ε<v−1 one has j−1≤(1+ε)s_j+K a.s., for a finite random K, and the sum of exp(−[Λ−θ(1+ε)]s_j) is finite a.s. Condition on both exterior spine histories: all interior seed descendants are independent of these histories. For integer t and threshold x=(v+δ)t, δ>0, the union over all seeds born by time t of the preceding Markov bound, shifted in height and time, is at most

C exp(θ(K+1)) exp(−θδ t) ∑_j exp(−[Λ−θ(1+ε)]s_j),

with a separate such term for each exterior spine. The bound is summable conditional on almost every spine realization. Exterior spine heights themselves grow at speed 1. Conditional Borel–Cantelli and monotonicity of the graph maximum height extend the upper bound to all real t. Every side has a first B seed and then an A seed at finite time, giving the matching lower bound via Section 2. Thus both left and right maximum heights are each asymptotic to vt a.s.

Every distance is at most the sum of two root distances; between opposite sides it equals that sum, since the root is a separator. Taking the two maximal-height vertices on opposite sides proves diam(G(t))/t→2v a.s. Passing to T_n yields the theorem, including source-law convergence in probability for any coupling of finite graphs.

## 4. Exact leading mean distances

At n vertices let A_n count type A active gaps, B_n=n−1−A_n type B gaps and two type C gaps. Let S_n sum min endpoint height over all active gaps. Start n=1 with two C_0 gaps and A_1=S_1=0. Conditional on the graph, A increases by 1 at B split, decreases by 1 at A split, and does not change at C split. Thus

E A_{n+1}=(1−2/(n+1)) E A_n+(n−1)/(n+1).

Since A_2=0, induction gives E A_n=(n−2)/3 for n≥2. A split at index h increases S by h, while B or C splits increase S by h+1. Hence

E S_{n+1}=(1+1/(n+1)) E S_n + 1− E A_n/(n+1).

Divide by n+2 and substitute the exact A mean. The increments of E S_n/(n+1) are (2n+5)/(3(n+1)(n+2)) for n≥2, giving E S_n/(n+1)=(2/3)log n+O(1). The next vertex's distance to R is one plus the uniformly chosen gap index. Existing vertex distances never change. Therefore, averaging over all insertion indices up to n, and using n^{-1}∑_{j=1}^n log j=log n+O(1),

E d(R,U)=(2/3)log n+O(1).

For comparison to shortest path between U,V, use the Cartesian-tree decomposition: the first arrival in a gap is its pivot, subdividing it into two children. The interior of a gap can only attach to the outside through its one or two boundary endpoints; indeed every edge crossing a boundary vertex is blocked by its earlier priority. The children of a pivot similarly have boundary sets contained in the union of the pivot and the parent gap endpoints. The parent endpoints and pivot form a clique (or an edge or singleton at the exterior/root). All of these separator vertices have root heights at most k+1 if the parent Cartesian-tree gap lies at depth k, because one gap split increases the maximum endpoint height by at most one along an ancestral chain.

Descend into a common strict child as long as both U,V belong to it. Let K be the number of such descents. If the two are in different strict children at stopping, every route between them must hit the separator just described. If one is the pivot (including U=V), it lies in that separator. Consequently

0≤d(R,U)+d(R,V)−d(U,V)≤2(K+1).

Conditional on a gap of size m containing both uniformly independently sampled positions and on its prior history, its pivot is uniform, and the chance both positions belong to the same strict child is

(1/m)∑_{j=1}^m ((j−1)^2+(m−j)^2)/m²
=(m−1)(2m−1)/(3m²)<2/3.

After conditioning on a common child, positions remain uniform independently therein and its internal priority order remains uniform independently. Thus P(K≥k)≤(2/3)^k and E K≤2. The root-distance comparison proves E d(U,V)=(4/3) log n+O(1). For sampling distinct pairs, condition on U≠V; since P(U=V)=1/n, and d(U,V)=0 there, the change is O(log n/n).

## Scope boundary

The result solves the exact leading diameter question in the two-sided ordered model and rigorously calibrates mean path length. It is not an answer to the directionless K-nearest model, a second-order extremal law, or a statement about arbitrary dependent height series. The degree law and BST representation are credited prior. Almost sure convergence is explicitly tied to the natural sequential rank coupling. No external priority or acceptance asserted.
