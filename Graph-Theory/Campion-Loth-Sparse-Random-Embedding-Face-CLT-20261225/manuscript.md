# Gaussian face-count fluctuations throughout the sparse Erdős–Rényi transition

Internally reviewed manuscript, 2026-12-25. Recovery4 and director independently reviewed and passed the mathematical proof. These are internal AI audits, not external expert review or formal verification. Priority remains provisional. The theorem concerns annealed convergence in distribution, not moment convergence.

## 1. The result and precise scope

In J. Campion Loth, K. Halasz, T. Masařík, B. Mohar and R. Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, arXiv:2211.01032v3, Conjectures 1.13 and 9.2 concern the expected face count, and Section 9 explicitly asks about higher moments. We prove a new distributional transition statement for sparse Erdős–Rényi random graphs, complementary to the companion's exact leading logarithmic means. The paper and companion use adjusted disconnected face count F=1+Σ_i(f_i−1), a tree or isolated component contributing zero above the baseline. Rotations are independent uniform cyclic permutations at vertices. Only orientable embeddings are considered.

Let G be G(n,M) with c_n=2M/n, or G(n,p) with c_n=np. Define a_n by the following four asymptotic regimes:

* c_n→c>1 fixed: a_n=log n.
* c_n=1+ε_n, ε_n→0, nε_n³→∞: a_n=log(nε_n^(5/2)).
* c_n=1+O(n^(-1/3)): a_n=(log n)/6.
* c_n=1−ε_n, ε_n→0, nε_n³→∞: a_n=(log(1/ε_n))/2.

Then in all four regimes

(F−a_n)/√a_n ⇒ N(0,1).

For c_n→c<1 fixed, the preceding separate subcritical packet gives the discrete limit 1+Poisson((−log(1−c)−c−c²/2)/2), and this is not a Gaussian case. Thus this result supplies a Gaussian fluctuation law in every divergent sparse regime. No claim of second-moment convergence, actual-variance normalization, additive expectation constant, quenched CLT for graph-conditional rotations, dense graphs, or nonorientable surfaces.

We also establish a general conditional theorem for any random endpoint configuration multigraph after its leaf-deletion transcript. Let D be the number of remaining darts, K the sum of degrees≥3 in the surviving 2-core, and a(D,K)=(log(D+1)+log(K+1))/2. Whenever D→∞, the conditional law of (F−a(D,K))/√a(D,K) tends to N(0,1) uniformly over the possible transcript, in the precise sense that for every bounded continuous test φ the error tends to zero uniformly as D→∞ over all possible degree lists and K. This statement includes arbitrary fixed degree sequences and subsequent leaf deletion. It is not a conditional result after conditioning on a graph being simple.

## 2. Configuration face theorem

We use the exact reductions proved in the preceding companion (recalled here). Given degrees, pair 2M named darts uniformly and independently choose uniform local rotations. Repeatedly select a deterministic degree-one vertex, expose its dart's partner, remove the pair and ignore isolates. Conditional on the transcript, all remaining matchings uniform, since every exposed pair has exactly one completion by a given remaining matching. Rotations restrict uniformly and independently to surviving stubs. Leaf deletion preserves adjusted F, because a leaf inserts two darts in a single face, and the last edge of a tree leaves an isolated vertex with the same face contribution.

At each remaining degree-two vertex x,y: if paired together, remove and record J=1; otherwise let a,b be their distinct partners, replace (x,a),(y,b) by (a,b) and record J=0. This splices face walks and preserves component and face counts in the latter case, including a,b at the same vertex. For any matching on the d−2 remaining darts there is one J=1 predecessor and d−2 J=0 predecessors, by breaking a pair and choosing its orientation. Conditional on the leaf transcript, successive J are independent Bernoulli with parameters

1/(D−1), 1/(D−3), ..., 1/(K+1),

and their sum Q is independent of the final uniform kernel pairing. Pure degree-two cycle components disappear in the J=1 case, each contributing one to adjusted F. Hence

F=1+Q+F_K−C_K,

where F_K is the total face count of the kernel and C_K its component count; both zero if K=0. All kernel rotations remain independent uniform conditional on transcript and pairing; record only J, not the suppressed pair labels.

By Chmutov and Pittel, *On a surface formed by randomly gluing together polygonal discs*, arXiv:1503.01816 Theorem2.2, the kernel face-count distribution differs in TV by O(1/K) from the cycle count U_K of a uniform permutation conditioned on the appropriate parity, uniformly in every kernel degree sequence with minimum3. Conjugation by a uniform permutation transfers their uniform conjugacy-class statement to a fixed rotation permutation without changing face counts or connectivity. Their Theorem4.1 gives P(C_K≠1)=O(1/K) uniformly. This uses the face permutation product of rotation and matching; connectivity equals common orbits. Therefore if K→∞ the law of F differs by o(1) in TV from Q+U_K conditioned on the indicated parity, since Q is independent of final matching and rotations. No independence of F_K and C_K claimed or needed.

Unconditioned U_K has distribution Σ_{j=1}^K B_j with independent Bernoulli(1/j), by the permutation insertion construction. Let m=a(D,K)→∞. The combined unconditioned independent Bernoulli sum Q+U_K has mean m+O(1), variance m+O(1), by odd harmonic sum and usual harmonic sum, with sum of squared probabilities O(1) (both series bounded). The Lindeberg CLT follows since each summand bounded, or by the logarithmic characteristic-function expansion with third absolute centered moment sum O(m). Both parity events have probability1/2 for K≥2. At a fixed Fourier argument t/√m, replacing the unconditioned U_K characteristic function by its parity-conditional one changes it by at most |E[(−1)^{U_K}exp(it U_K/√m)]|. The product formula includes its j=2 factor (1−exp(it/√m))/2 and others have modulus≤1. Thus parity correction O(|t|/√m) tends to zero, even after multiplying by independent Q and deterministic centered phase. This proves the conditional CLT if K→∞. If K bounded, kernel count and component count bounded and their contribution divided by √m vanishes; Q alone has mean and variance m+O(1), hence Gaussian limit. These two cases cover every sequence by subsequences; a contradiction sequence establishes uniformity for any fixed bounded continuous test. K=0 is covered by bounded case. This proves the general theorem.

## 3. Simple-model coupling by boundedly many edge edits

For M≤Cn, construct a multigraph from first M iid ordered uniform endpoint pairs on [n], allowing loops and repeated unordered pairs. Construct uniform G(n,M) by instead scanning the same iid sequence until M distinct nonloop unordered pairs have been accepted. The first accepted unordered edge among the remaining distinct pairs is uniform, so these accepted edges form the uniform random edge-order process. Among first M draws, the number R of rejects has expectation at most M/n+binom(M,2)/binom(n,2)=O_C(1), by union bound for repetition conditional on nonloops. Thus R=O_P(1). The two graphs differ by deleting the R rejected edges from initial multigraph and inserting R newly accepted edges.

Assign independent continuous random priorities to all endpoint occurrences; their increasing order at each vertex defines a uniform cyclic rotation. Both graphs inherit rotations with correct marginals, and edits keep the priority order of all surviving stubs. Adding or deleting any single edge changes adjusted F by at most one. Indeed, joining distinct components reduces both the total raw number of faces and component count by one, so adjusted F unchanged. In one component, attaching an untwisted ribbon in prescribed boundary slots splits or merges one boundary cycle, changing raw face count by +1 or −1, with component count unchanged. This also includes a loop at an isolated vertex (creates two faces where formerly one). Thus |F_simple−F_multi|≤2R=O_P(1). This is stronger for distributional transfer than conditioning on simplicity alone, which could change a limit law. No simplicity independence is assumed.

It remains to prove a(D,K)=a_n+o_P(√a_n) for the initial endpoint multigraph in the first three regimes. Conditional on its degrees the pairing is uniform, since assigning named stubs randomly to occurrences makes their placement in 2M positions uniform. Section2 then transfers its conditional CLT with random center to the deterministic one by Slutsky. Section3 transfers to uniform simple G(n,M).

## 4. Core logs for endpoint multigraphs

Let H_m be the initial m-edge iid-endpoint multigraph process. D,K are monotone under edge additions including loops: old min-degree-two core survives and old core degrees cannot decrease; summing degrees over vertices of degree≥3 likewise nondecreasing.

Use Ding–Kim–Lubetzky–Peres, *Anatomy of a young giant component in the random graph*, arXiv:0906.1839v2, Theorem3.2 and Proposition3.4. Their Poisson-cloning G_pc(n,p) has iid Poisson((n−1)p) numbers of clones at vertices and uniform pairing, with special extra convention only for odd total. Theorem3.2 transfers the whole-core Poisson-configuration typical events to G_pc, and Prop3.4 explicitly includes N2 in the entire core (including disjoint cycles). With p=(1+ε)/n, ε→0 and nε³→∞, these give

D=(4+o_P(1))nε², K=(4+o_P(1))nε³.

Indeed N2=(2+o_P(1))nε² and kernel edge count=(2+o_P(1))nε³. We need these for the multigraph, not just the simple binomial model. Condition the total number of clones to be even; that event has probability tending to 1/2, so typical events still hold. Given the even total 2J, the vertex labels of clones are distributed as 2J iid uniform labels, because the independent Poisson counts conditional on total are multinomial. Pairing is uniform; equivalently, pair consecutive iid labels. Consequently this conditioned cloning model is exactly H_J in the endpoint process with independent J distributed as one half a Poisson(n(n−1)p) variable conditioned even. For each p, J=n(1+ε)/2+O_P(√n+1); conditioning even preserves the bound. This gives monotone bracketing in H_m without any absolute continuity argument for simple graphs.

For fixed m=M with 2M/n=1+ε in the barely supercritical regime, compare independent cloning counts at p−=(1+ε/2)/n and p+=(1+2ε)/n, using the same iid endpoint process. With probability tending to one J−≤M≤J+, since nε≫√n. Core scales then give D=Θ_P(nε²), K=Θ_P(nε³), in the stronger sense of fixed positive upper and lower multiples w.h.p. Hence a(D,K)=log(nε^(5/2))+O_P(1). The center diverges at least (log n)/6, so its error is o_P(√a_n).

For fixed c_n→c>1, set b_n=(log n)^(1/4). Lower bracket by cloning with ε=exp(−b_n). This tends to zero and nε³→∞; clone count lower than M w.h.p. D,K respectively bounded below by constant times n exp(−2b_n), n exp(−3b_n). Upper bound D,K≤2M=O(n). Thus both logs equal log n+O_P(b_n), whence a(D,K)=log n+o_P(√log n).

For c_n=1+O(n^(-1/3)), let b_n=(log n)^(1/4) again. Upper bracket by cloning ε=n^(-1/3)exp(b_n). Its count exceeds M w.h.p. and nε³=exp(3b_n)→∞. It follows that w.h.p.

log(D+1)≤(log n)/3+2b_n+O(1),
log(K+1)≤3b_n+O(1).

The lower bound log(K+1)≥0 is automatic. For D we use explicit simple cycles in a subgraph of H_M. By Section3, first M draws contain the first M−R distinct accepted simple edges, with R=O_P(1). Let m0=M−⌈√n⌉, positive eventually. Then w.h.p. H_M contains the first m0 accepted edges. This uniform edge-order process contains an independent-binomial-count prefix forming G(n,p−), with p−=(1−n^(-1/3)exp(b_n))/n, w.h.p. because its count falls below m0: mean gap of order n^(2/3) exp(b_n) dominates the critical window and √n fluctuations. The binomial count can be independently sampled and coupled with the uniform edge order; it need not be independent of H_M.

In G(n,p−), count simple cycles of lengths L0..L, where L0=⌈n^(1/3)exp(−3b_n)⌉, L=⌊n^(1/3)exp(−2b_n)⌋. Each length i has mean (n)_i p−^i/(2i)=(1+o(1))/(2i) uniformly, because i²/n=o(1) and i n^(-1/3)exp(b_n)≤exp(−b_n). Their sum mean is (1+o(1))b_n/2→∞. For its variance, the overlap estimate in Section5 below shows total distinct edge-overlap joint probabilities O(L³/n)=o(1). Edge-disjoint cycle indicators independent. Thus variance≤mean+o(1) and some cycle occurs w.h.p. Its entire extent lies in the core. Therefore D≥2L0 w.h.p., and

log(D+1)=(log n)/3+O_P(b_n), log(K+1)=O_P(b_n).

Consequently a(D,K)=(log n)/6+o_P(√log n). D→∞ in probability in each of the first three regimes. Combining Sections2–4 proves the first three CLTs for G(n,M).

## 5. Barely subcritical cycle Gaussian law

Now in simple G(n,p) with p=(1−ε)/n, ε→0, nε³→∞, write Z for the total simple cycle count. The previous subcritical companion establishes E(number of bicyclic witnesses)≤C/[nε³], by enumerating theta, figure-eight and two-cycle barbell paths. Any complex component (cycle rank≥2) contains such a witness; thus with probability tending to one every component is a tree or unicyclic, so F=1+Z independently of rotations. This claim concerns only the subcritical regime, not the critical window.

Let a=(log(1/ε))/2 and b=(log(1/ε))^(1/4), and let Z_L count cycles of length at most L=⌊ε^-1 exp(−b)⌋. Then L→∞, L³/n→0, εL≤exp(−b) and L²/n→0. Its mean λ_L=Σ_{i=3}^L (n)_i p^i/(2i) satisfies

λ_L=(log L)/2+O(1)=a−b/2+O(1).

For the first equality, 0≤1−(n)_i/n^i≤i²/(2n), 0≤1−(1−ε)^i≤iε, so summed errors ≤C(L²/n+εL)=o(1). Rounding L changes log by o(1).

For clarity, here is the overlap bound used also in critical lower comparison. Given a fixed cycle C of length i≤L in G(n,p) with p≤1/n and conditional on all its edges, a distinct simple cycle C' of length≤L sharing edges has a set of r≥1 maximal shared runs (disjoint nonempty paths along C). It cannot include all C because it is simple and distinct. List their starts and directions following C', with at most (2i)^r choices. Their positive lengths, and the positive lengths of the r connecting paths, each sum≤L and each admit at most binom(L,r) choices. If total connecting path length is t, at most n^(t−r) choices of their internal vertices, endpoints already fixed. For valid simple C' its t outside edges are distinct, so conditional probability≤n^-t. Thus conditional expected number of such C'≤Σ_{r≥1}(2iL²/n)^r/(r!)²=O(iL²/n) uniformly when L³/n→0. Summing over possible first cycle with its unconditional probability yields O(L²/n) Σ_{i≤L} i E Z_i = O(L³/n), since E Z_i≤1/(2i). We may restrict to any length subset. This overcounts representations, so is a valid upper bound.

Use the standard dependency-graph Poisson approximation (Arratia–Goldstein–Gordon, 1989), with indicators indexed by all simple cycles ≤L and two indicators neighbors when sharing any edge, including self. Here distinct edge-overlap joint sum b2=O(L³/n)=o(1). The product-probability sum b1 is no larger than b2 plus Σ_C P(I_C=1)^2 by independence of underlying edges and positive correlation. The latter is at most n^-3 λ_L=o(1). Nonneighbor independence is exact, so TV between Z_L and Poisson(λ_L) tends to zero by the dependency-graph theorem. Since λ_L→∞, Poisson CLT and λ_L=a+o(√a) give (Z_L−a)/√a⇒N(0,1).

The omitted number has expectation bounded by Σ_{i>L} exp(−ε i)/(2i)=O(1+b). Indeed up to ceil(1/ε) use harmonic sum and beyond that compare to the convergent integral of e^-x/x on [1,∞), plus bounded endpoint term. As b=o(√a), the omitted count is o_P(√a) by Markov. Hence (Z−a)/√a⇒N(0,1), and same for F.

For fixed M with 2M/n=1−ε: in the uniform simple edge-order process compare from below and above with G(n,p_−), G(n,p_+) at p_−=(1−2ε)/n, p_+=(1−ε/2)/n. Their binomial counts bracket M w.h.p. because ε n≫√n. The full simple-cycle count is monotone. Both comparison CLTs center at a+O(1) with denominator √a(1+o(1)). A distribution-function sandwich at every normal continuity point transfers the Gaussian limit to Z for G(n,M). Absence of complex components follows from the upper comparator (its no-complex property is decreasing under edge deletion), so same for F.

## 6. Binomial number of edges in the first three regimes

The fourth binomial regime is directly covered above. For the first three, condition G(n,p) on M=|E|, a binomial variable; conditional graph is G(n,M) and rotations have the same law. With c_n=np bounded, 2M/n=c_n+O_P(n^-1/2+1/n). In fixed c>1 and critical-window regimes the deterministic fixed-M centers are unchanged and the regime preserved w.h.p. For barely supercritical ε≫n^-1/3, the realized ε'=2M/n−1 satisfies ε'/ε→1 in probability, so remains positive, n(ε')³→∞ in probability, and log(n(ε')^(5/2))−log(nε^(5/2))→0 in probability. To make the conditional argument rigorous, restrict to a deterministic typical error bound |2M/n−c_n|≤h_n/√n with h_n→∞ slowly enough that h_n/√n=o(n^-1/3) and, where needed, o(ε). The conditional fixed-M CLT estimates are uniform on these sets: if convergence failed, selecting a violating deterministic M_n along a subsequence would contradict the already proved CLT along every deterministic sequence in the chosen regime. All center and scale comparisons are uniform on these sets, and excluded probability tends to zero. Integrating the conditional bounded-test convergence proves binomial CLT.

## 7. Attribution and provisional priority

The earlier fixed-subcritical counterexample to the original mean conjecture is due to Shivam Patel, MathDB submission Aug22 2026; credited in both earlier packets. No first disproof claim here. CP's parity-conditioned uniform permutation cycle approximation, local Gaussian laws for polygons of length≥3, and connectivity theorem are established prior; our contribution is suppression and annealed simple-graph phase transition transfer, including the exact Gaussian centering scales through criticality, not those CP results. DKLP's young-giant whole-core theorem is used directly in its multigraph model; no new random graph structural theorem claimed. The standard Poisson approximation theorem is credited, and the previous companion's bicycle witness bound and overlap count are reused (overlap reconstructed here). Source authors' Section9 higher-moment discussion is motivation; distributional CLT does not establish moment convergence.

Primary exact references: arXiv:2211.01032v3, CP arXiv:1503.01816 Thms2.2,4.1, DKLP arXiv:0906.1839v2 Thm3.2 and Prop3.4, Arratia–Goldstein–Gordon, Two moments suffice for Poisson approximations: the Chen–Stein method, Ann Probab 17 (1989), 9–25. Direct WRS supplemental title/summary queries exact2211.01032, 'random graph embedding faces central limit', 'Campion Loth faces', and 'random embedding faces' returned zero on current ~12447-paper catalogue. Conventional fresh searches for critical and barely-supercritical random-embedding face CLT found primary source, CP polygon result, related complete-graph local face law papers and unrelated graph statistic CLTs, but no matching all-phase theorem. Indexed EvidencePress/Hexagon targeted searches no match (not claiming exhaustive direct catalog). Internal GitHub scoped Campion-Loth search no results, but both preceding companion manuscripts explicitly known and credited. Priority remains provisional; two independent internal mathematical audits passed.
