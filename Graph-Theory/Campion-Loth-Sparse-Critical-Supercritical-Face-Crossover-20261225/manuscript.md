# Random embedding faces at and above the sparse phase transition: exact logarithmic constants via deletion of low-degree stubs

Mathematical research note, 2026-12-25. Two independent internal mathematical audits passed the exact source SHA-256 0f72c17e92e87fa65c8cddbcb7b0a2b1e2d5f941ae5f85a89b97fc6ff49dc19f. The mathematical text is unchanged; no external peer review, formal verification or settled priority claim. Companion to the exact subcritical face law, not a second claim of first disproof.

## Source and scope

J. Campion Loth, K. Halasz, T. Masařík, B. Mohar and R. Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, arXiv:2211.01032v3 (published SODA 2024; expanded preprint 2025), Conjecture 1.13, p. 6, and Conjecture 9.2, p. 50, predict respectively an asymptotic expectation (1+o(1)) log(p n²) for random G(n,p) and (1+o(1)) log M for random G(n,M). The disconnected convention in §7, p. 34, is F(G)=1+sum over connected components (F_i−1). Here a random embedding means independent uniformly random cyclic rotations. All logarithms natural.

For fixed c<1, the general conjectures were already counterexampled by Shivam Patel (MathDB submission Aug. 22, 2026, https://mathdb.com/p/p460f4e382c8/logarithmic-face-conjecture-for-erdos-renyi-random-graphs), using Euler's formula and expected simple-cycle counts; that argument is correct even though the registry describes it as unverified. Our separate subcritical packet gives sharper exact means and the Poisson limit; its fixed-c disproof is NOT new. The current theorem establishes the distinct critical and supercritical coefficient correction. It does not prove all supercritical densities, nor an exact additive constant, CLT, or the full stronger logarithmic upper conjecture in arbitrary regimes.

## Main theorem

Let G be G(n,p) with c_n=np, or G(n,M) with c_n=2M/n. Independently choose uniform rotations, and let F be the adjusted number of faces as above. Suppose one of the following:

1. c_n tends to a fixed c>1. Then F/log n tends to 1 in L1.
2. c_n=1+epsilon_n, epsilon_n decreases to 0 (monotonicity unnecessary) and n epsilon_n³ tends to infinity. Then E|F−log(n epsilon_n^(5/2))|=o(log n). In particular F/log(n epsilon_n^(5/2)) tends to 1 in L1.
3. c_n=1+O(n^(-1/3)) (either side of 1). Then F/log n tends to 1/6 in L1.

All assertions hold for the graph-conditional expected face count too, by Jensen. Thus the original proposed logarithm is correct at fixed sparse supercritical density, but has the wrong leading coefficient in the critical window and, e.g., when epsilon_n=n^(-a) with fixed 0<a<1/3, when the coefficient is 1−5a/2. No critical-window convergence-rate claim.

More generally, let D be the total degree of the 2-core and K the sum of the 2-core degrees of vertices with degree at least three in the 2-core (after suppressing its degree-two vertices, K is the number of kernel darts). For every fixed C, all n and M≤Cn, under random G(n,M) and independent uniform rotations,

E|F−[log(D+1)+log(K+1)]/2| ≤ C' sqrt(log(n+2)),

where C' depends only on C (not n,M). This universal bound is the mechanism. For G(n,p) with np bounded, the same conclusion holds, with C' depending on the bound.

## 1. Pairings and leaf pruning

Work first with a random multigraph: M independent ordered pairs of iid uniform vertices in [n], allowing loops and multiple edges. Conditional on the degree sequence, temporarily assign the 2M endpoint occurrences uniformly to named stubs at their own vertices. The induced pairing of all stubs is uniform: conditional on the degrees, the sequence of vertex labels in the 2M positions is uniform over arrangements with those counts; after the within-vertex bijections every arrangement of all distinct stubs into positions is uniform. Pairing consecutive positions therefore gives the uniform perfect matching. Independent rotations on the named stubs give the required embedding model and are independent of the pairing.

Delete isolates whenever desired; when a leaf exists, choose a degree-one vertex by a fixed deterministic rule and expose its only stub's partner. Remove the pair. Conditional on all information exposed so far, the matching on the remaining named stubs is uniform, by the elementary count of completions of disjoint specified pairs. The updated degrees are determined by the transcript. Repeat until no leaf remains (isolates ignored). This is the usual 2-core deletion, also for multigraphs with loop degree two. Its order-independence follows because any min-degree-two subgraph survives every deletion, so the surviving graph is the maximal one. The final transcript T determines D,K, and the list of degree-two vertices. Conditional on T, the remaining matching is uniform, and the cyclic rotations restricted to undeleted stubs remain independent uniform cyclic permutations: deletion depended on the graph, not rotations, and a uniform cyclic permutation restricted to any fixed nonempty subset is uniform by symmetry. A leaf's edge is a bridge and its two darts sit in the same face; deleting it from a nontrivial component preserves the face count (splice the boundary walk). Removing the last edge of a tree creates an isolate with the same count one. Deleting tree components or isolates preserves the adjusted count F. Thus core deletion preserves F.

## 2. Exact degree-two suppression

Fix the transcript T. Sequentially process the list of remaining degree-two vertices in label order. At a selected vertex let x,y be its two stubs. There are two cases. If paired to each other, remove x,y and record an indicator J=1 (that vertex is a loop component). Otherwise let a,b be their respective distinct partners, remove x,y and replace these two pairs by a single pair a,b; record J=0. This operation reduces the number of stubs by two while preserving the degrees of every other vertex. It is a deterministic contraction of a degree-two path with the unique cyclic rotation at that vertex, retaining each endpoint's old stub position. In particular it preserves both the component's number of faces and its connectivity: face cycles are obtained by splicing out the two darts of the removed vertex in the permutation representation of the ribbon graph. This is still valid when a,b belong to the same vertex, and creates a loop in that case. A component containing higher-degree vertices persists; a pure cycle of degree-two vertices becomes one loop at its last vertex and is then removed. Such a cycle (including loop or doubled-edge cycle) has two faces and contributes one to the adjusted count. Hence the sum Q of the recorded indicators is precisely the number of pure degree-two core components.

The important distribution claim does not reveal the partners a,b into the retained transcript. With d even stubs currently present, for each fixed matching of the d−2 remaining stubs there is exactly one old matching yielding it with J=1, obtained by appending x-y, and exactly d−2 old matchings yielding it with J=0: choose one of the (d−2)/2 pairs a-b and choose which endpoint pairs to x. All old matchings have equal probability. Consequently the new matching is uniform and independent of J, and P(J=1)=1/(d−1) (including d=2 where it is certain). Repeating proves, conditional on T, that Q is a sum of independent Bernoulli variables with parameters

1/(D−1), 1/(D−3), ..., 1/(K+1),

and is independent of the final uniform pairing on the K kernel stubs. The list is empty if D=K. This claim is about the reduced transcript, not the full list of exposed partners: recording those would generally spoil the uniformity. Original rotations independent of the pairing ensure the final kernel rotations, restricted to the core stubs at higher-degree vertices, are uniform and independent of that pairing. No need to randomize the unique degree-two rotations.

## 3. Uniform logarithmic estimate for the kernel

Write F_K for total face count of the kernel on its nonisolated vertices and c_K for its number of components; both zero when K=0. By the preceding deterministic reductions,

F=1+Q+F_K−c_K.

For K>0, all kernel degrees are at least three. With orientation convention immaterial to cycle count, F_K is the number of cycles of the product of the rotation permutation and the pairing involution. Use two established theorems of S. Chmutov and B. Pittel, *On a surface formed by randomly gluing together polygonal discs*, arXiv:1503.01816 (Theorems 2.2 and 4.1):
- Uniformly over conjugacy classes of rotations with cycle lengths all at least 3, the law of the product of a uniform element of that class and a uniform matching involution on K darts has total variation distance O(1/K) from the uniform permutation of the correct parity.
- The resulting surface is connected with probability 1−O(1/K), uniformly over those degree lists.

For any fixed rotation permutation of these cycle lengths, conjugating by a uniform permutation randomizes its conjugacy class; the matching law is unchanged and independent conditional on the conjugator, so the distribution of cycle count and connectivity is unchanged. The actual kernel rotations may therefore be held fixed. The connectivity event for the corresponding glued polygon surface is exactly connectivity of the graph formed from the rotation blocks and pairing edges: both are orbits of the subgroup generated by the two permutations.

The number C_K of cycles of a uniform permutation on K labels has distribution sum of independent Bernoulli(1/j), j=1,...,K, by the insertion construction. Thus E|C_K−log K|≤sqrt(H_K)+O(1), where H_K is the harmonic sum. Either parity has probability 1/2 for K≥2, so the same upper bound multiplied by two holds conditional on that parity. The total variation error O(1/K) against a test function bounded by O(K) contributes only O(1). Therefore uniformly over the transcript and for K>0,

E(|F_K−log(K+1)| | T) = O(sqrt(log(K+2))).

Also |c_K−1|≤K and is zero on connectivity, so its conditional mean is O(1). For K=0, the first deviation is zero and the second equals one. Small possible K can be included by adjusting constants.

If q is the conditional mean of Q, then Var(Q|T)≤q and

q = sum from j=0 to (D−K)/2−1 of 1/(D−2j−1)
  = (1/2) log((D+1)/(K+1))+O(1).

For the last equality compare the odd harmonic partial sums with the integral of 1/x; subtracting estimates with uniform bounded error proves it, even K=0. By Cauchy–Schwarz, E(|Q−q||T)≤sqrt(q). Combining with the exact identity for F and the kernel bounds, conditional on T,

E(|F−(log(D+1)+log(K+1))/2| | T) ≤ C_0 sqrt(log(D+2))

with absolute C_0. No independence between Q and F_K is needed here, though we proved it. This is a joint L1 estimate with a random center, not an inference of uniform integrability from total variation alone.

## 4. Conditioning on simplicity

In the iid endpoint multigraph construction, the event S of no loops or repeated unordered edges has probability

P(S)= (1−1/n)^M (N)_M/N^M,   N=binom(n,2),

and is bounded below by a positive constant depending only on C for M≤Cn and sufficiently large n. Indeed, conditional on no loops the M unordered edges are iid uniform on N pairs, so the formula holds; using log(1−u)≥−2u for u≤1/2 bounds both factors below for all sufficiently large n. Conditional on S the graph is exactly G(n,M). Rotations stay independent uniform (stub names can be translated to incident edges equivariantly). Integrate the conditional L1 estimate from §3 before conditioning. Since D≤2M, and the integrand is nonnegative, dividing the unconditional bound by P(S) gives the claimed C' sqrt(log(n+2)) bound for the simple model. This proof does not require the multigraph core statistics to be typical and does not assert that the reduced kernel is uniform after conditioning on simplicity.

For G(n,p), condition on M=|E|. If np≤C, choose a fixed large constant C_1>C. The probability that M>C_1 n is exp(−Omega(n)) by the binomial Chernoff bound. The adjusted F is at most 1+M (Euler, or the face count increases by at most one per added edge), while D,K≤2M≤n(n−1). Thus the exceptional contribution to the L1 estimate tends to zero, and conditioning on M≤C_1 n gives the same bound.

## 5. Core sizes just above and well above criticality

The functions D,K are monotone under addition of edges: the existing 2-core survives, degrees within the new core cannot decrease, and the sum over vertices with degree at least three is therefore nondecreasing. This monotonicity is for D,K only; no monotonicity of random embedded face count is asserted.

For G(n,p), p=(1+epsilon)/n, epsilon→0, n epsilon³→∞, use the primary established results of Ding–Kim–Lubetzky–Peres, *Anatomy of a young giant component in the random graph*, arXiv:0906.1839v2, Theorems 2.1, 3.2 and Proposition 3.4. The Poisson-configuration approximation to the whole 2-core (including disjoint cycle components) has N_2=(2+o(1))epsilon²n degree-two vertices, and kernel edge count (2+o(1))epsilon³n with probability tending to one. Their Theorem 3.2 transfers vanishing-probability bad events to the Poisson-cloning core, and Theorem 2.1 transfers to the simple binomial graph. The random parameter Λ=(2+o(1))epsilon holds with high probability in their approximation. This gives

D=2N_2+K=(4+o_P(1))epsilon² n,
K=(4+o_P(1))epsilon³ n.

For G(n,M), 2M/n=1+epsilon with the same conditions, place it in the uniform random edge-order process and sandwich by G(n,p_−), G(n,p_+) with p_−=(1+epsilon/2)/n and p_+=(1+2epsilon)/n. Their binomial edge counts fall below and above M, respectively, with probability tending to one: the difference is order epsilon n ≫ sqrt(n). Hence D=Theta_P(epsilon²n), K=Theta_P(epsilon³n), in the explicit sense of fixed positive lower and upper constant multiples with probability tending to one. This is sufficient for logarithms.

Consequently the random center [log(D+1)+log(K+1)]/2 equals log(n epsilon^(5/2))+O_P(1), with fixed additive error bound with high probability, in either model. Dividing by log n turns this into L1 convergence to zero: center divided by log n is deterministically bounded in G(n,M), and the exponential edge-count tail as in §4 supplies the same bound apart from negligible expectation in G(n,p). The deterministic comparison log(n epsilon^(5/2)) lies between (1/6)log n and log n for sufficiently large n, because n epsilon³→∞ and epsilon→0. Combining with the universal L1 estimate proves part 2.

For fixed limiting c>1, the same monotonicity compares the graph from below with a barely supercritical graph p=(1+1/log n)/n, or equivalently the fixed-edge count at that scale. The preceding result gives D,K≥a n/(log n)^3 with high probability. Since both are O(n) with high probability by the edge-count bound, their logarithms divided by log n both tend to 1, with the same L1 argument. This proves part 1 without needing the more detailed fixed-supercritical giant model. Alternatively Ding–Lubetzky–Peres arXiv:1202.6112, Theorem 1, directly gives a linear-size kernel in the giant at fixed c>1, via its mixed Poisson degree sequence.

## 6. Critical core exponent: elementary lower bound and monotone upper bound

Suppose c_n=1+O(n^(-1/3)). We prove

log(D+1)/log n → 1/3,  log(K+1)/log n → 0

in probability. The same boundedness/tail truncation as above gives these in L1.

Fix 0<delta<1/6. Compare from above with p_+=(1+n^(-1/3+delta/2))/n. For G(n,p) this is monotone; for G(n,M) use the random edge-order process and Chernoff, because the binomial mean gap is asymptotic to a constant times n^(2/3+delta/2)≫sqrt(n). The barely supercritical core scales imply with high probability D≤C n^(1/3+delta), K≤C n^(3delta/2). Thus the upper exponents are at most 1/3 and 0 in the limit delta→0. For K the lower exponent bound 0 is automatic.

For the lower bound for D, compare from below with p_−=(1−n^(-1/3+delta/2))/n; the same monotone coupling holds. Set L=floor(n^(1/3−delta)), L_0=ceil(n^(1/3−2delta)). Count all simple cycles of lengths L_0 to L in G(n,p_−), via indicator sum Z. For any such length i,

E Z_i=(n)_i p_−^i/(2i)=(1+o(1))/(2i)

uniformly, since i²/n=o(1) and i n^(-1/3+delta/2)=o(1). Consequently E Z~(delta/2)log n→∞.

Here is a direct overlap variance argument, avoiding any appeal to a limit theorem for critical cores. Fix a simple cycle C of length i≤L, and condition on its edges being present. A second distinct simple cycle C' of length ≤L sharing edges with C has common-edge subgraph consisting of r≥1 disjoint nonempty runs along C (and along C'); it cannot contain the entire cycle C since C' is simple and distinct. Runs are separated in C' by connector paths having positive lengths and using only edges outside C. Choose the ordered starts and directions of the runs along C in at most (2i)^r ways. The choices of positive run lengths with total≤L and positive connector lengths with total≤L are each at most binom(L,r). If total connector length t, the r connectors have at most t−r free internal vertices; endpoints were fixed by the run choices. There are at most n^(t−r) choices. For a valid simple C' the t nonshared edges are distinct, so the conditional probability of their presence is p_−^t≤n^(−t). Counting only valid representations (and bounding their count by all such choices), and allowing multiple representations of a cycle, yields the upper bound on conditional expected number of distinct second cycles sharing edges:

sum_{r≥1} (2 i)^r binom(L,r)^2 n^(−r)
≤ sum_{r≥1} (2i L²/n)^r/(r!)²
= O(i L²/n),

uniformly, since L³/n→0. Cycles sharing vertices but no edges have independent indicators. Summing joint probabilities for distinct edge-overlapping cycles using the last bound gives at most

O(L²/n) sum_{i≤L} i E Z_i ≤ O(L³/n)=o(1),

using the elementary upper E Z_i≤1/(2i). Thus Var Z≤E Z+o(1), and P(Z=0)≤Var Z/(E Z)^2→0. A present cycle lies entirely in the 2-core, so D≥L_0 (indeed D≥2L_0) with probability tending to one. Monotone comparison transfers this to the central critical model. We obtain lower exponent ≥1/3−2delta, completing the proof as delta decreases to zero.

The universal L1 estimate now gives E|F/log n−1/6|→0, proving part 3 and the critical-window contradiction of the proposed coefficient.

## 7. Significance and prior limits

This closes the leading logarithmic behavior in the sparse transition at and above criticality through fixed supercritical mean degree. Together with the separate subcritical packet, one obtains the exact first-order behavior throughout the classical sparse phases, not merely an example refuting the universal formula. It is the *adjusted* disconnected face count of the source, not the raw sum of component face counts (which is often linear). No claim of asymptotic independence of fluctuations after conditioning on simplicity, and no new proof of the credited CP or DKLP deep results.

Primary sources read directly: source arXiv:2211.01032v3, Chmutov–Pittel arXiv:1503.01816 Theorems 2.2 and 4.1 (uniform in degree class), Ding–Kim–Lubetzky–Peres arXiv:0906.1839v2 Theorem 2.1, Theorem 3.2, Proposition 3.4, and Ding–Lubetzky–Peres arXiv:1202.6112 Theorem 1. Source credits CP's minimum-degree-three configuration theorem; it does not establish low-degree deletion/suppression correction for unrestricted sparse G(n,p). Patel's earlier fixed-subcritical disproof explicitly credited. Direct WRS title/abstract registry scan (12,635 papers, source author/title and topic terms), Hexagon, EvidencePress (454 records), internal GitHub exact problem-ID search were negative for this source's explicit problem other than Patel. Targeted fresh web searches on Dec. 25 for random embedding Erdős–Rényi critical-window face count, barely supercritical kernel, and degree-two reduction returned the primary source, classical random-graph structure papers, arbitrary graph upper bounds, and Patel's subcritical submission; no exact critical coefficient or crossover found. This is a provisional prior check, not established priority. Both independent mathematical audits checked the CP uniformity, conditional pairing reductions, critical overlap count, and source adjusted-face convention.
