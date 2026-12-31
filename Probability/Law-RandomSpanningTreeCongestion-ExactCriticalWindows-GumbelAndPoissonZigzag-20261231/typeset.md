# Critical windows of the spanning-tree congestion zigzag in dense random graphs

## Abstract

Law's 2011 thesis established the well-known zigzag asymptotic for the spanning-tree congestion of ordinary and balanced bipartite random graphs at fixed edge density. We identify the exact random transition between the plateaus when density varies with graph size. Uniformly over all densities bounded away from zero, the leading congestion is determined by the integer ceiling of the number of other vertices divided by the actual maximum degree. We prove this by capacitated matchings in exposed vertex neighborhoods; the bipartite model needs a second, conditionally independent matching that gives spanning trees of depth at most three. As a result, at every interior reciprocal-density jump the congestion has an explicit two-point limit with Gumbel mixture weights, and the extreme near-complete jumps have the analogous two-point limits governed by Poisson isolated vertices of the complementary graphs. The critical-window locations and widths are specified explicitly. Both ordinary and balanced bipartite random graphs are treated. The fixed-density zigzag and classical maximum-degree/isolated-vertex limits are antecedents, not new conclusions here.

## 1. Source and main theorems

For a connected graph G, let stc(G) be the minimum, over all spanning trees T, of the maximum size of a fundamental edge cut (the number of G-edges across the components of T−e for e∈T). Write Δ(G) for maximum degree. We use the usual independent-edge models G(n,p) on n vertices and G(n,n;p) on two parts each of n vertices, with only between-part edges independently present with probability p.

The exact prior is Hiu-Fai Law, *Trees and graphs: congestion, polynomials and reconstruction*, Oxford DPhil thesis (2011), https://doi.org/10.5287/ora-xq7ybbmz9, [actual full text](https://ora.ox.ac.uk/objects/uuid%3A54190b51-cd9d-489e-a79e-82ecdf15b4c5/files/m6d55eeb5c15f488bbcc1f7fff3d56411), §1.6, printed pp.28–35: Theorem 1.36 gives, for every fixed 0<p<1,

$$\operatorname{stc}(G(n,p))=pn\lceil1/p\rceil+O(\sqrt{n\log n})$$

with probability tending to one. Theorem 1.38 similarly gives

$$\operatorname{stc}(G(n,n;p))=pn\lceil2/p\rceil+O(\sqrt{n\log n/p}).$$

The actual Figure 1.7 plots the ceiling zigzag and text after Theorem 1.36 discusses its jumps. Lemmas 1.34–1.35 use matchings for the bounded-branch spanning trees, and Lemmas 1.32,1.37 control random cuts; these are explicit structural antecedents. Theorem 1.36 does not cover the shrinking density windows studied here. Davis Issac, L. Sunil Chandran and Yuen Kueng Cheung, *Spanning Tree Congestion and Computation of Generalized Győri–Lovász Partition*, ICALP 2018, DOI 10.4230/LIPIcs.ICALP.2018.32 (arXiv:1802.07632), gives Θ(n) congestion at broader densities p≥C log n/n and credits Ostrovskii's earlier random-graph question. We do not claim to be the first to determine this order or the fixed-p constants.

Let a model index h equal 1 in the ordinary case and 2 in the balanced bipartite case; the total number of vertices is hn. For a deterministic density sequence p_n∈[p_*,1] with fixed p_*>0, define

$$
K_n=\left\lceil{hn-1\over\Delta(G)}\right\rceil .
$$

On the exponentially unlikely disconnected/zero-degree event one may set stc and K_n arbitrarily, for example set stc=0 and K_n=1 if Δ=0; all limits below concern connected graphs, and the exceptional-event convention has no effect on them.

**Theorem 1 (uniform random ceiling).** For both models, there are constants c,C>0 depending only on p_*, such that, with probability at least 1−O(n^{-2}) (uniform in p_n), G is connected, K_n is bounded by a constant depending on p_*, and

$$
\left|\operatorname{stc}(G)-p_n n K_n\right|
\le C\sqrt{n\log n}.                                     \tag{1}
$$

Moreover on this event a maximum-degree vertex can be used as root of a spanning tree of depth at most 2 (ordinary) or 3 (bipartite), every branch below the root containing at most K_n vertices. Such a tree is constructible by polynomial-time bipartite matchings. In fact, there is a simultaneous statement at every root v of degree at least c n: for each bounded positive integer k, a spanning tree of the indicated depth rooted at v with branch sizes at most k exists if and only if k d_G(v)≥hn−1, with uniform failure probability exponentially small conditional on the exposed root neighborhood. For the bipartite case a feasible k automatically satisfies k≥2.

Define for real z≥3

$$b(z)=\sqrt{2\log z},\qquad
u(z)=b(z)-{\log\log z+\log(4\pi)\over2b(z)}.$$

**Theorem 2 (all interior jumps).** Fix an integer k>h, let p_0=h/k, and take a constant x∈R. Set

$$
p_n=p_0-\sqrt{\frac{p_0(1-p_0)}{n}}
       \left(u(hn)+\frac{x}{b(hn)}\right)
       +o\left((n\log n)^{-1/2}\right).                   \tag{2}
$$

In the corresponding model, stc(G)/n converges in distribution to the two-point law

$$
\begin{array}{c|c}
\text{value}&\text{probability}\\\hline
h&1-\exp(-e^{-x})\\
h+h/k&\exp(-e^{-x}).
\end{array}                                                 \tag{3}
$$

Equivalently the probability that the smaller branch ceiling k is achievable tends to 1−exp(−e^{-x}), while the larger ceiling k+1 has limiting probability exp(−e^{-x}). The density-centering shift from h/k is of order −sqrt(log n/n), and the random transition has width (n log n)^{-1/2}. With a fixed-density p_0 one lies above the actual transition, so the smaller plateau occurs with probability tending to one, recovering the prior fixed-density result at the reciprocal.

**Theorem 3 (near-complete jump).** Fix x∈R and set

$$1-p_n={\log(hn)+x+o(1)\over n}.                          \tag{4}$$

Then stc(G)/n converges in distribution to

$$
\begin{array}{c|c}
\text{value}&\text{probability}\\\hline
h&1-\exp(-e^{-x})\\
h+1&\exp(-e^{-x}).
\end{array}                                                 \tag{5}
$$

The smaller value corresponds to a vertex adjacent to every possible neighbor (a universal vertex in G(n,p), or a vertex complete to the opposite part in G(n,n;p)). The probability is the probability of at least one isolated vertex in the respective complement. The width here is 1/n, distinct from the interior jumps.

No result about the sparse p_n→0 regime is claimed. Theorems 2–3 address exactly the jump locations left unresolved by the fixed-p prior estimate. The extreme-degree and isolated-vertex Poisson inputs will be proved in the needed forms below, with the classical work of Bollobás and Erdős–Rényi explicitly credited.

## 2. A uniform capacitated Hall lemma

We first give a reusable random matching statement, including the case of unequal bounded capacities and a possibly very small set of left vertices.

Let L,R be two sets with |L|,|R|≤2n, and attach integer capacities c_r∈[1,C_0] to r∈R. Suppose |R|≥c_0 n and Σ_{r∈R}c_r≥|L|, where c_0>0 and C_0 are fixed constants. Add each possible L–R edge independently with probability p≥p_*>0. Then the probability that there is no assignment of every left vertex to an adjacent right vertex within its right-vertex capacity is at most exp(−c_1 n) for all sufficiently large n, with c_1>0 depending only on the constants.

The criterion is the ordinary Hall condition after replacing each right vertex by c_r slots with the same neighbors:

$$\sum_{r\in N(S)}c_r\ge |S|\quad\text{for every }S\subseteq L.$$

For a violating nonempty S of size s, let Q=N(S) and $T=R\setminus Q$ of size t. There are no edges between S,T, |Q|≤s−1 since capacities are positive, and

$$|L|-s+1\le\sum_{r\in T}c_r\le C_0 t.                     \tag{6}$$

In particular T is nonempty. Write a=|R| and b=|L|. If s≤a/2, then t≥a−s+1≥a/2. For fixed S and Q, absence of all S–T edges has probability ≤e^{−p_* s a/2}. There are at most (2n)^s subsets S of size s and at most s(2n)^{s−1} subsets Q of size ≤s−1. Thus summing over these s yields an upper bound

$$\sum_{s\ge1}s(2n)^{2s}e^{-p_*c_0ns/2}=e^{-\Omega(n)}.$$

If s>a/2, then s≥c_0n/2. Fix t≥1; by (6), S is specified by a complement L\S of size at most C_0t−1. The number of choices of T and of this complement is at most (2n)^t(C_0t+1)(2n)^{C_0t}. For each such pair the probability that S,T have no edges is ≤e^{−p_*c_0nt/2}. Summing over t yields another e^{−Ω(n)} error. Both estimates hold uniformly over the sizes, capacities and p. The exponential statements follow because fixed multiples of log(2n) are eventually smaller than any positive constant times n. If L is empty, existence is automatic. Right vertices of zero capacity can simply be omitted before applying the lemma.

Assignments supplied by Hall's theorem are constructible by an ordinary bipartite matching on the cloned slots; since C_0 is bounded, that is polynomial time and has O(n) slots. Notice that no independence of slot-neighborhoods is required: the random-edge estimate used only original right vertices.

## 3. Exact shallow branch feasibility

For a spanning tree rooted at v, a branch means the vertex set of a component after deleting v. Distinct branches have distinct immediate children. If every branch has size at most k, then the total number of vertices other than v is at most k times the number of these children, which itself is at most d_G(v). This proves the necessity of

$$k d_G(v)\ge hn-1.                                       \tag{7}$$

We show sufficiency on dense random graphs, simultaneously at all sufficiently high-degree roots and every k in a fixed bounded range. Fix a root v and expose its neighborhood R, of size a≥c_0 n; all other allowable edges are still independent Bernoulli(p).

### 3.1. Ordinary graph

If k=1, (7) means a=n−1, so a spanning star is immediate. Otherwise assign every undirected nonneighbor of v to one adjacent r∈R with capacity k−1 each. The total capacity (k−1)a is at least n−1−a by (7). Conditional on the exposed neighborhood, the edges between nonneighbors and R are independent Bernoulli(p), so §2 applies. Include the root edges vr for every r∈R and attach each nonneighbor as a leaf to its assigned r. This is a spanning tree of depth at most two and branches of size ≤k.

The conditional failure probability is exponentially small uniformly in the neighborhood and k in the bounded range.

### 3.2. Balanced bipartite graph

Suppose v is in the part A, with B the opposite part; the proof is symmetric for roots in B. Let R=N(v)⊆B, a=|R|≥c_0 n. If a=n, there are no leftover vertices of B. Formula (7) forces k≥2. Assign the n−1 other vertices of A to distinct R vertices by §2 with capacity one; attach them as leaves below R and include all root edges vr. This gives branch size at most two, hence suffices for every feasible k. No other step is needed.

Assume now a≤n−1. Feasibility (7) says ak≥2n−1; in particular k≥3. Choose, deterministically from a,n,k and the ordered list R, integers q_r with

$$1\le q_r\le k-1,\qquad\sum_{r\in R}q_r=n-1.                \tag{8}$$

Such integers exist: a≤n−1 and (k−1)a≥2n−1−a≥n−1 by a≤n. One may start each q_r at one and increment arbitrary entries until their sum is n−1.

Use the matching lemma to assign every vertex of $A\setminus\{v\}$ to an adjacent r∈R under capacity q_r. Conditional on the exposed neighborhood of v, these A–R edges are independent Bernoulli(p). The capacities sum exactly to the size of the left set, so any assignment uses each q_r fully. Thus every r has at least one assigned A vertex. Choose a distinguished connector u_r among them by a fixed deterministic rule. They are distinct vertices of $A\setminus\{v\}$.

Remaining B vertices are $B\setminus R$; the remaining capacity under each branch r is

$$t_r=k-1-q_r\ge0,$$

and the total is

$$\sum t_r=(k-1)a-(n-1)\ge n-a=|B\setminus R|.              \tag{9}$$

Assign every leftover B vertex to an adjacent u_r with capacity t_r. The selection of the u_r depends only on root-incident edges and A–R edges; the edges from these connectors to $B\setminus R$ are still independent Bernoulli(p), even conditional on the earlier matching and its entire used subgraph. To apply §2 after omitting zero capacities, note that if a≤n/2 then the leftover B set has size at least n/2, hence the sum (9) is at least n/2. If a>n/2, the number of positive-capacity connectors need not be large from (9) alone; instead observe that (k−1)a−(n−1)≥2a−(n−1) since k≥3. Combining the two lower bounds gives a uniform linear positive total:
$$\sum t_r\ge\max(n-a,2a-n+1)\ge n/3.$$
Indeed the two linear functions intersect near a=2n/3, and one is at least n/3 everywhere. Since t_r≤k−2, the number of positive-capacity connectors is Ω(n) for bounded k. Thus the lemma applies uniformly, even if $B\setminus R$ is very small. If it is empty the matching is automatic.

Include root edges vr, each assigned edge from r to its A children, and edges from u_r to the leftover B vertices assigned to that connector. Each vertex other than v has precisely one parent in a previous layer (root, R, other A, leftover B). This proves that the constructed graph is a spanning tree of depth at most three. Its branch below r has size ≤1+q_r+t_r=k. The two conditional failure probabilities are exponentially small, uniformly in the initial neighborhood and k. Averaging over the first exposure, and taking a union bound over all roots and the fixed bounded k range, proves the simultaneous sufficiency assertion of Theorem 1.

## 4. Congestion versus the actual integer ceiling

First, with failure probability O(n^{-3}), the degree of every vertex differs from its mean by at most C√(n log n) for a suitably large absolute constant C, by the binomial Chernoff or Hoeffding bound and a union bound over at most 2n vertices. The mean is p(n−1) in the ordinary case and pn in the bipartite case. In particular Δ≥p_* n/2 for all sufficiently large n, and an absolute-in-n bound on K_n follows. Also Δ≤pn+O(√(n log n)).

Next, for every vertex set S of size s≤hn/2, the cut size is binomial with the following number M of potential edges crossing:
* ordinary: M=s(n−s);
* bipartite: M=s n−2s_A s_B≥s n−s²/2, where s_A,s_B are the counts in the two parts.

In both cases M≥sn/2 and M≤sn. For a constant D depending only on p_*, the lower-tail bound

$$\Pr\{|\partial S|<(1-\epsilon_n)pM\}
\le e^{-pM\epsilon_n^2/2},\qquad
\epsilon_n=D\sqrt{\log n/n},$$

together with the at most (2n)^s possible sets, yields probability at least 1−O(n^{-3}) that

$$|\partial S|\ge (1-\epsilon_n)pM
\quad\text{for all }1\le s\le hn/2.                        \tag{10}$$

For example choose D so p_*D²/4≥8, making the summation at most Σ_s(2n)^s n^{-8s}=O(n^{-7}). This also implies connectivity on the event: a nontrivial disconnected graph has a component side of size ≤hn/2 with zero cut. No concentration beyond these elementary uniform estimates is needed.

We recall the tree-centroid fact with a proof. Every finite tree T has a vertex r whose deletion leaves components of size at most N/2, where N is its number of vertices. Start at any vertex, and if some component after deletion is larger than N/2, move along the edge into that component. After the move, the component back toward the previous vertex contains fewer than N/2 vertices. There is at most one oversized component at any vertex, and a walk of such moves cannot immediately reverse; in a tree it visits distinct vertices. It terminates at the desired vertex.

At this centroid r there are at most Δ(G) branches, containing altogether N−1 vertices. Hence some branch has size s≥ceil((N−1)/Δ)=K_n, and s≤N/2. The tree edge into this branch induces the cut of that branch in G. Apply (10). In the ordinary case s(n−s) is increasing for s≤n/2 and in the bipartite case s n−s²/2 is increasing for s≤n. Thus the cut has size at least

$$
(1-\epsilon_n)p(K_n n-K_n^2)
$$

in the ordinary case, and at least this same safe bound in the bipartite case (whose actual quadratic term is only K_n²/2). Bounded K_n gives

$$\operatorname{stc}(G)\ge p n K_n-O(\sqrt{n\log n}).       \tag{11}$$

Conversely use §3 at a maximum-degree vertex v with k=K_n. Formula (7) is met by definition and the root degree is ≥p_* n/2. Every tree edge, orienting away from v, has a subtree on its far side with at most K_n vertices, because it is contained in a branch. Its cut size is at most K_n Δ. The constructed tree therefore satisfies

$$\operatorname{stc}(G)\le K_n\Delta
\le p n K_n+O(\sqrt{n\log n}).                              \tag{12}$$

Intersect the high-probability events of the matching, degree and cut bounds. All constants depend only on p_* and on the consequent bounded k range; the errors are O(n^{-2}) uniformly in p∈[p_*,1]. Equations (11)–(12) prove (1). The shallow-tree witness algorithm uses only the graph and its maximum-degree vertex and at most two ordinary bipartite matching computations (on a bounded number of clones per vertex).

The deterministic role of the actual integer ceiling is the critical difference from substituting the continuous density before taking a ceiling. For all varying dense sequences (1) gives an error tending to zero after division by n, even on either side of a jump. The integer ceiling becomes random at exactly the appropriate density window.

## 5. Extreme degrees in the shrinking interior windows

We give a short factorial-moment proof tailored to both models and varying p. The fixed-p classical limit for maximum degree in the ordinary model is due to B. Bollobás, *The distribution of the maximum degree of a random graph*, Discrete Mathematics 32(2), 201–203 (1980), DOI 10.1016/0012-365X(80)90054-0. We use its elementary underlying mechanism, not a new claim about the extreme-degree law in itself.

Let N=hn be the total number of vertices and m=n−1 (ordinary) or n (bipartite) the number of possible neighbors of each vertex. Suppose p_n stays in a compact subinterval of (0,1). Let d_n be any integer threshold satisfying

$$
\frac{d_n-mp_n}{\sqrt{mp_n(1-p_n)}}
=u(N)+\frac{x+o(1)}{b(N)}                                \tag{13}
$$

for fixed real x. We prove

$$
\Pr(\Delta<d_n)\to\exp(-e^{-x}).                           \tag{14}
$$

### 5.1. Binomial tail estimate

If X~Bin(M,p_n) with M=n+O(1), let σ²=Mp_n(1-p_n) and suppose the integer d has standardized value t=(d-Mp_n)/σ satisfying (13). Then

$$\Pr(X\ge d)\sim 1-\Phi(t)\sim e^{-x}/N.                  \tag{15}$$

Here is a direct verification of the required uniform moderate-deviation estimate. Stirling's factorial bounds and Taylor expansion of the Bernoulli relative entropy about p_n give, for integers j with |y|=|j-Mp_n|/σ≤4√(log n),

$$
\Pr(X=j)=(1+o(1))\frac{e^{-y^2/2}}{\sqrt{2\pi}\,\sigma}
$$

uniformly. Indeed the entropy exponent is M D(j/M||p_n)=y²/2+O(|y|³/√M) because p_n stays away from endpoints, and the Stirling denominator is uniformly σ√(2π)(1+O(|y|/√M+1/M)); all errors vanish for this range. The upper tail beyond 4√(log n) is o(n^{-1}): the binomial Chernoff exponent there is 8 log n+o(1) by the same entropy expansion. Summing the local Gaussian estimate from d up to that cutoff is a Riemann sum with mesh 1/σ. Since the Gaussian density decreases on the positive half-line, its error relative to 1−Φ(t) is O((t+1)/σ)=o(1), using the elementary normal tail estimate Φ̄(t)∼e^{-t²/2}/(t√(2π)). The Gaussian integral beyond the cutoff is itself negligible. Finally substitution of u(N)+x/b(N)+o(1/b(N)) gives t²/2=log N−(log log N+log(4π))/2+x+o(1). Normal-tail asymptotics then yield the last equivalence in (15). This also shows that any fixed O(1) change to M or d preserves (15), since the standardized shift is O(1/√n)=o(1/b(N)).

### 5.2. Factorial moments with dependent degrees

Let Z be the number of vertices of degree at least d_n. Fix r≥1 distinct specified vertices. Condition on all allowable edges among these r vertices. Each of their remaining incident edge sets is disjoint from the others: even edges to a common outside vertex are different edges. Hence their external degrees are independent binomial random variables with M=m+O(r) possible neighbors. Their degrees within the conditioned set have fixed values in [0,r−1]. Uniformly in the conditioned edges, their parts in the tail event are thus independent and by (15) their individual probabilities are (1+o(1))e^{-x}/N. This remains valid for r vertices split arbitrarily between the two bipartite parts; the number of excluded neighbors is then simply the number of selected vertices of the other part. The o(1) is uniform for each fixed r because only finitely many integer shifts of bounded size occur.

Therefore every r-tuple has joint exceedance probability (1+o(1))(e^{-x}/N)^r. Summing over the (N)_r ordered distinct tuples gives

$$E[(Z)_r]\to e^{-rx}.$$

The method of factorial moments yields Z converging to Poisson(e^{-x}); one can also obtain the zero probability directly by the Bonferroni inequalities for the events that specified vertices exceed d_n, since their fixed-order inclusion-exclusion sums tend to e^{-rx}/r! and the limiting alternating exponential series converges. The latter avoids any separate moment-determinacy theorem. The event Δ<d_n is exactly Z=0, proving (14).

### 5.3. Transfer to congestion

Take k>h fixed, p_0=h/k, and d_n=ceil((hn−1)/k)=p_0 n+O(1). With p_n given by (2),

$$
mp_n=p_0n-\sqrt{np_0(1-p_0)}
       \left(u(hn)+x/b(hn)\right)
       +o(\sqrt{n/\log n})+O(1).
$$

Also sqrt(mp_n(1-p_n))=sqrt(np_0(1-p_0))(1+O(√(log n/n))+o(1/√(n log n))). Multiplying this relative error by the relevant standardized threshold O(√log n) changes the standardized threshold by O(log n/√n)=o(1/b(hn)). Thus (13) holds. We have proved that Pr(Δ≥d_n)→1−exp(−e^{-x}).

Furthermore Δ/n→p_0 in probability by degree concentration. Therefore the integer K_n lies in {k,k+1} with probability tending to one: the ratio (hn−1)/Δ tends to k and, being within (k−1,k+1) with high probability, has only these two possible positive integer ceilings. On that event K_n=k exactly if Δ≥d_n, otherwise K_n=k+1. By (1), stc(G)/n−p_nK_n→0 in probability, and p_n→p_0. The two possible limiting values are p_0k=h and p_0(k+1)=h+h/k, proving (3). This argument does not require stochastic monotonicity of congestion.

## 6. Endpoint near-complete windows

Here interior Gaussian-tail approximations are not applicable. Put q_n=1−p_n and consider the complementary model: for h=1 the ordinary complement on n vertices, for h=2 the bipartite complement on the original two parts. In either case a vertex of original degree m (m=n−1 or n respectively) is an isolated vertex of the complement. Under (4), q_n=O(log n/n). If r distinct specified vertices are all isolated in the complement, every allowable edge incident to at least one of them must be absent. Their total distinct incident edges equal rm−j, where j is the number of allowable edges within the chosen r vertices (each counted twice in rm); 0≤j≤r(r−1)/2 fixed. The probability is

$$
(1-q_n)^{rm-j}
=\exp(-r\log(hn)-rx+o(1))
\sim(hn)^{-r}e^{-rx},
$$

uniformly. Thus the factorial moments of the number of isolated vertices tend to e^{-rx}; as above Bonferroni gives that the probability of no isolated vertices tends to exp(−e^{-x}). The ordinary-model isolated-vertex threshold is classical Erdős–Rényi; this elementary proof applies equally to the bipartite complement.

Since Δ/n→1, in the ordinary model K_n∈{1,2} with high probability, and K_n=1 exactly if Δ=n−1. In the bipartite model K_n∈{2,3} with high probability, and K_n=2 exactly if Δ≥ceil((2n−1)/2)=n. Consequently the smaller ceiling h occurs exactly when there exists an isolated complement vertex, with larger h+1 otherwise (on the event of these two possible ceilings). Formula (1) with p_n→1 proves (5). Note that a maximum-degree vertex complete to the opposite bipartite part need not be a universal vertex of the full graph; the depth-two branch construction of §3.2 specifically treats that case.

## 7. Moment convergence

Both two-point convergence laws (3) and (5) also hold with convergence of every fixed positive moment of the normalized congestion stc(G)/n. Indeed, for any prescribed A>0 the constants in the degree and cut concentration estimates of §4 can be increased to give failure probability O(n^{-A}); the matching estimates have exponentially small failure. On the resulting event K_n is uniformly bounded, so stc(G)/n is uniformly bounded there by (1), with the enlarged constant. On its complement we have the deterministic bound stc(G)/n≤2n for connected graphs, since a fundamental cut is never larger than the entire edge set, and we choose zero on disconnected graphs. For a fixed moment order r>0 choose A>r. The contribution of the exceptional event to this moment vanishes, and bounded continuous truncation combined with the weak convergence proved above gives convergence to the corresponding moment of the two-point law. In particular all the means and variances converge to those of the stated mixtures.

## 8. Scope and priority

This result combines Law's fixed-p cut/branch mechanism with a threshold-uniform comparison to the actual maximum degree, not its deterministic approximate mean. The exact cut-branch ceiling and the conditional bipartite construction retain the missing information at the jumps. That information yields the complete crossover laws at all fixed interior jumps of both dense models and their near-complete endpoints, including distinct location and width scales.

Own exact thesis DOI and title searches returned no relevant packet. Raw WRS (14,045 entries) and AIRR (5,021 entries) searches for spanning-tree-congestion variants and exact source identifiers had no matches. Recent and historical exact searches for random spanning-tree congestion critical windows, Gumbel/Poisson jump laws and the Law zigzag found Law's original fixed-density formula and later broad Θ(n) results, but no matching crossover theorem. The general worst-case approximation and hardness advances (including recent arXiv:2611.06209 and arXiv:2611.12827) concern other questions. The extreme-degree and isolate mechanisms are explicitly classical, and we do not claim their discovery. 

## References

1. H.-F. Law, *Trees and graphs: congestion, polynomials and reconstruction*, DPhil, Oxford (2011), DOI 10.5287/ora-xq7ybbmz9, §1.6, Theorems 1.36 and 1.38 and Figure 1.7.
2. B. Bollobás, *The distribution of the maximum degree of a random graph*, Discrete Math. 32(2), 201–203 (1980), DOI 10.1016/0012-365X(80)90054-0.
3. D. Issac, L. S. Chandran, Y. K. Cheung, *Spanning Tree Congestion and Computation of Generalized Győri–Lovász Partition*, ICALP 2018, DOI 10.4230/LIPIcs.ICALP.2018.32.
4. Y. Otachi, *A survey on spanning tree congestion*, in Treewidth, Kernels, and Algorithms, LNCS (2020). General literature context.
