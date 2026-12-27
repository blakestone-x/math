# Sharp worst-case graph encoding: contiguity, linearity, and their maximum separation
Candidate 27 December 2026. Independent mathematical and prior audits required before release; not a Lean proof.

## 1. Source and prior scope

Christophe Crespelle, Tien-Nam Le, Kévin Perrot, Thi Ha Duong Phan, *Linearity is strictly more powerful than contiguity for encoding graphs*, Discrete Mathematics 339(8) (2016), 2168–2177, DOI https://doi.org/10.1016/j.disc.2016.03.006; WADS 2015 precursor; direct arXiv:1803.05414v1 https://arxiv.org/pdf/1803.05414, Definition 2, Lemma 1, §5 “Perspectives”, Open Questions 1 and 2 (PDF p17). The first explicitly asks the worst-case contiguity and linearity over arbitrary graphs, after noting the n/log n information-theoretic lower bound for both, and an n/4 asymptotic contiguity upper bound by Gavoille–Peleg (1999). The second asks the maximal growth rate of cont(G_n)/lin(G_n), beyond their Θ(log log n) cograph separation.

Important later author prior: Crespelle, *Structures of Complex Networks and of their Dynamics*, HDR thesis defended 26 September 2017, direct https://webusers.i3s.unice.fr/~ccrespelle/publications/T03_HDR.pdf, §4 Conclusion, printed pp106–107 (PDF pp118–119), already states that the authors proved worst-case contiguity can be Ω(n). It explicitly repeats the unresolved worst-case linearity whether always O(n/log n), explaining why this would give information-theoretically optimal worst-case encoding, and asks whether the ratio can grow faster than log n, and its maximum asymptotic growth. We therefore **credit the linear contiguity order to the 2017 author thesis**, not claim first linear lower bound. The exact leading contiguity constant below is an elementary independent sharpening/reconstruction, not main novelty claim. Main proposed contributions are the matching general linearity upper bound and the order-sharp global ratio with codeword construction.

Author publication list directly checked https://webusers.i3s.unice.fr/~ccrespelle/publications.html (entries through 2024, original journal J10 and conference C14; no later listed paper on the subject). Direct current author record https://dblp.org/pid/50/4945.html also checked. Searches for exact Crespelle–Le–Perrot–Phan question, title, later graph encoding, n/log n bound, and maximum contiguity/linearity gap returned primarily original papers; no later matching theorem located. Searches constrained to aiXiv, WRS, Hexagon, AI Proof Watch, Left to Solve returned no on-topic result, but coverage not exhaustive. Live repo code queries Crespelle+linearity, 1803.05414 returned no matches, generic contiguity graph encoding unrelated matches at main indexed commit df806dae190bb00ca360fad5482f6a5881f2855d. No first-priority claim.

## 2. Definitions and main answers

All graphs simple, finite, undirected. A closed p-line model comprises p orders σ_1,...,σ_p of the SAME n-vertex set V such that for every vertex v there is at most one interval I_i(v) in order σ_i with union equal to N[v]. Orders shared across all vertices; intervals vary with v. Repeated orders valid, empty intervals allowed (or unused orders padded by duplicating a singleton from the nonempty closed neighborhood). Closed linearity lin(G) is least p. Closed contiguity cont(G) is least k such that one common order expresses every closed neighborhood as union of at most k intervals. A subset requires precisely its number of runs of ones in that common order. Source also defines open versions lin_o, cont_o using N(v). We treat closed main version as source.

For a positive integer n define C_n=max_{|V|=n} cont(G), L_n=max lin(G), R_n=max cont(G)/lin(G). Natural logarithm unless base indicated.

**Theorem.** As n→∞,

 C_n = n/4 + O(sqrt(n log n)),
 L_n = Θ(n/log n),
 R_n = Θ(n log log n/log n).

The open-neighborhood versions obey the same conclusions (ratio maximized over nonempty-edge graphs; alternatively define denominators at least one). Thus the linearity worst-case order is strictly lower than contiguity, and the source's maximum-ratio asymptotic growth question has matching upper and lower orders. The two Θ statements do not assert exact leading constants. The max ratio concerns one graph in numerator and denominator, not ratio of the two separate worst-case maxima. Proofs work for all sufficiently large integer n; constants absolute. The O(n/log n) line model works for *any prescribed family of at most n subsets* of a common n-element ground set, even a nonsymmetric Boolean matrix, and admits a randomized polynomial-time construction.

## 3. Exact leading worst-case contiguity

Let S⊆V, |S|=m, with m arbitrary. For a uniformly random order σ, write Rσ(S) for the ones-run count. Sum indicator that position i lies in S and either i=1 or prior position is outside S. Then

 E Rσ(S) = m/n + (n−1)m(n−m)/(n(n−1))
          = m(n−m+1)/n ≤ (n+1)^2/(4n) = n/4+O(1).

A transposition of two positions changes Rσ(S) by at most 4: the status of a possible run start can change only at either swapped position and its immediate successors. Reveal the uniformly random order consecutively and take the Doob martingale of Rσ(S). Conditional next-element branches couple via swapping that next element with the relevant remaining position, so conditional expectations differ by at most 4. Consequently each martingale difference is bounded by 4, including the final forced position, and Azuma gives

 P(Rσ(S)−E Rσ(S)≥t) ≤ exp(−t²/(32n)).

Choosing t=10 sqrt(n log n), union over the n subsets N[v] gives positive probability they all satisfy run count at most n/4+O(sqrt(n log n)); identical proof for N(v). This upper order/leading n/4 is classical Gavoille–Peleg, as credited by the source; elementary proof included for completeness.

For lower, choose G~G(n,1/2), and M its adjacency matrix with diagonal replaced by 1 for closed version. For distinct u,v, their column Hamming distance D(u,v) dominates a Bin(n−2,1/2): entries at i≠u,v compare two independent fair edge bits, independently across i. (The other two entries need not be independent and are discarded.) Hoeffding followed by the n choose 2 pair union gives, with probability tending to one,

 min_{u≠v} D(u,v) ≥ n/2−O(sqrt(n log n)).

Fix any ordering v_1,...,v_n of vertices. Sum over all rows the number T_w of binary transitions along this ordering. Exchanging sums gives exactly

 ∑_w T_w = ∑_{i=1}^{n−1} D(v_i,v_{i+1})
          ≥ (n−1)(n/2−O(sqrt(n log n))).

Every ones-run contributes at most two transitions, so ∑ rows R≥(1/2)∑ T. Thus some row has at least n/4−O(sqrt(n log n)) ones-runs for EVERY order, simultaneously because the pairwise distance assumption was independent of any chosen order. This proves the lower and the formula C_n for both versions. No union over n! orders is needed. This provides a short independent route to the later author's Ω(n) prior and an explicit leading constant.

## 4. Worst-case linearity: shared random permutations

### 4.1 A run exists in the current uncovered set

Let n be sufficiently large and let S⊆V have cardinality m≥m_0=ceil(n/log n). For one fresh uniformly random permutation of V set

 ℓ=ℓ_n(m)=floor(log n/(4 log(3n/m))).

Uniformly in this m range, ℓ>=1, ℓ<=log n, and
 ℓ >= log n/(8 log(3n/m))
for all sufficiently large n, since log n/(4 log(3 log n))→∞. Split the first qℓ positions into disjoint consecutive chunks of length ℓ, where q=floor(m/(4ℓ)). If no chunk lies wholly in S, we fail this stage. Expose chunks sequentially. At each full reveal before chunk q, regardless of prior reveals, at most qℓ<=m/4 elements of S have been used. During the current chunk at most an additional ℓ<=m/4 elements could be used, so at every conditional step with favorable prior chunk positions the remaining supply of S is at least m/2. Remaining total is at most n. Thus conditional probability that this whole next chunk belongs to S is at least

 (m/(2n))^ℓ ≥ (m/(3n))^ℓ ≥ n^{−1/4},

even conditional on any earlier history. In particular the same lower bound holds conditional on earlier chunk failures, by averaging over their histories. Multiplying conditional failure bounds,

 P(no favorable chunk) ≤ (1−n^{−1/4})^q ≤ exp(−q n^{−1/4}).

Since q>=m/(8ℓ)≥n/(8(log n)^2), for large n the last probability is at most
 η_n=exp(−n^{3/4}/(8(log n)^2)).
This uniform estimate needs neither independence of chunks nor a union over exponentially many possible S. It holds for a deterministic subset or for a random one independent of the fresh permutation conditional on all past.

### 4.2 Use the same sequence for every row and count stages

Let a prescribed set family S_1,...,S_r, r<=n, be fixed. Sample T independent uniform orders on V. For each row j maintain its remaining uncovered set U_j, initially S_j. At each shared order, independently of other rows' choices but not using new independent order per row, do the following:
- if |U_j|>=m_0, use the first successful all-U_j chunk at length ℓ(|U_j|), when it exists, then remove that chunk;
- if 0<|U_j|<m_0, choose any one element of U_j, which is a singleton interval of every order, and remove it;
- if already covered, assign an empty interval (or for nonempty closed S_j, repeat any covered singleton).

Every selected interval is entirely inside the row's original set. Crucially U_j is determined by past shared orders and row choices; it is independent of the current fresh permutation conditional on the past. Thus the conditional failure probability for any row still in the large regime is <=η_n, even though rows' outcomes within a stage are correlated. Union bound over stage and row (conditional estimate followed by expectation) gives probability of any such failure at most n T η_n, tending to zero for T=O(n/log n).

On the event of no failures, count the number of steps for ONE row with uncovered size m>=m_0. Its removal length ℓ(m) satisfies

 ∫_{m−ℓ(m)}^m log(3n/x) dx
 ≥ ℓ(m) log(3n/m) ≥ (log n)/8.

The integral regions are disjoint over successive removals. Total initial budget at most

 ∫_0^n log(3n/x) dx = n(log 3+1).

Hence the row can require at most 8n(log 3+1)/log n large steps; after that at most m_0 singleton steps suffice. Fix e.g.

 T=ceil(8 n(log 3+1)/log n)+ceil(n/log n)+2.

Then every row is exactly covered by one interval per order (unused intervals empty), with probability 1−o(1). This is a simultaneous construction, not n row-specific collections. In particular lin(G)<=T=O(n/log n), and even for arbitrary set systems with r<=n. Sampling permutations, scanning chunks and membership arrays, and verifying the resulting model costs polynomial time in n. A deterministic existence proof also follows. Independent restarts after failure give expected polynomial time because success tends to 1; small n handled trivially by repeating one order n times.

### 4.3 Matching counting lower

Fix labelled vertex set [n]. For a p-line model choose p orders (≤(n!)^p possibilities), and one interval per row and order (≤(n²+1)^{np} choices including empty). A complete model determines each closed adjacency row exactly, hence at most one labelled graph. A graph with lin(G)<=p has such a model by padding orders/intervals. Thus

 # {G: lin(G)<=p}
 <= (n!)^p (n²+1)^{np} <= exp(O(p n log n)).

But there are exactly 2^{n(n−1)/2} simple labelled graphs, so some graph needs p>=c n/log n, an absolute positive c. This is the source counting lower, included explicitly. Same count for open version. In fact a uniform random graph has linearity >=c n/log n with exponentially high probability for sufficiently small c. This completes the sharp worst-case order and the 2017 source's proposed O(n/log n) bound.

Encoding consequence: store p arrays of n vertex labels and two interval endpoints per vertex per order using O(log n) bits each. Worst-case model size O(n²) bits, matching the information-theoretic lower order, while smaller linearity classes keep their more compact encoding. This is the exact sense of optimal worst-case size mentioned by HDR; no claim every encoding or graph uses fewer bits than its adjacency matrix or about real-data runtime beyond the model construction.

## 5. Maximal separation, upper: simultaneous rank-bin compression

Let any graph (or set system) be given with p-line model on n vertices, p>=1. For each order σ_i split it consecutively into b blocks of sizes differing by at most 1, b=floor(n^{1/p})>=1, so each block has size <=ceil(n/b). Assign to each vertex its p-dimensional vector of block numbers. Form ONE global order τ by sorting these vectors lexicographically, breaking equal-vector ties arbitrarily.

Fix an interval I in σ_i. It consists of all vertices in some contiguous range of complete σ_i-blocks, together with possible partially included boundary blocks (at most two; if contained in one block, at most one). For the complete blocks, in τ each fixed prefix of i−1 block coordinates has at most ONE contiguous population of vertices with i-th block in that range. Empty block-vector groups cause no additional runs: lex order resets later coordinates but retains prefix groups. There are at most b^{i−1} prefixes. The remaining selected vertices in the at most two partial blocks can each be treated as singleton in τ, costing ≤2ceil(n/b). Union of intervals never increases the total run count beyond the sum. Therefore

 R_τ(I) ≤ b^{i−1}+2ceil(n/b) ≤ b^{p−1}+2ceil(n/b)
          ≤ 7 n^{1−1/p}.

Last inequality: b<=n^{1/p}, b>=n^{1/p}/2, n^{1−1/p}>=1, so first term≤n^{1−1/p} and second≤4n^{1−1/p}+2. Works also b=1 (no complete blocks unless interval is all) and p=1; if n=1 take direct convention. Since each row is union of p model intervals,

 cont(G) ≤ 7p n^{1−1/p},  hence cont(G)/p ≤ 7 n^{1−1/p}.

Also, trivially any binary vector of length n has at most ceil(n/2) ones-runs, regardless of order, so cont(G)/p≤ceil(n/2)/p. Apply with p=lin(G); for very small n ignore asymptotic constants. Write L=log n, L_2=log log n. If p>=L/(2L_2), trivial latter bound gives O(n L_2/L). If p<L/(2L_2), the first bound is <=7 n exp(−2 L_2)=7n/L², smaller. Therefore

 R_n=O(n log log n/log n).

This argument uses no graph-specific property and is uniform in p, including dimensions growing with n.

## 6. Maximal separation, lower: q-ary code/test bipartite graph

We construct a single graph achieving linear contiguity with drastically smaller linearity. Let n be any sufficiently large integer; choose N=floor(n/2) point vertices and M=ceil(C log n) test vertices, eventually N+M<=n. Let

 p=ceil(8 log n/log log n), q=p,

and give point vertices distinct codewords x∈[q]^p with pairwise Hamming distance ≥p/2. Existence: choose N independent uniform words. For any pair, distance<p/2 implies agreement in at least p/2 positions, of probability at most 2^p q^{−p/2}, by union over coordinate sets of size ceil(p/2). For large n, log q≥(3/4) log log n, so log of this bound ≤p log2−3 log n=−3 log n+o(log n). Union over N choose 2 gives o(1). In particular codewords distinct. Fix any such code.

Choose M independent uniform test words y∈[q]^p. Repeated test words allowed (vertices still distinct). Connect point x to test y iff at least one coordinate matches, i.e.
 x~y  ⇔ ∃i≤p: x_i=y_i.
No edges within either side. Add n−(N+M) isolated vertices for exact n.

**Small linearity.** For each coordinate i, order all point vertices by i-th symbol, then all test vertices by i-th symbol, then isolates arbitrarily, contiguous groups within each block. In this global order, the neighbors of point x attributable to equality in coordinate i are exactly one symbol group among test vertices, an interval (possibly empty); analogously for any test y among points. Taking one interval per coordinate produces its full open neighborhood, with overlap allowed. Isolates have all intervals empty. Thus lin_o(G)<=p. Add one arbitrary order with singleton {v} for every row to get lin(G)<=p+1. If desired, fill empty intervals in closed model by a singleton already present in the row, in the corresponding order. Note that orders are the same for both sides and for all vertices.

**Large contiguity.** For any two distinct point words x,x' of distance h>=p/2, compute exactly the probability a uniform test word sees one point but not the other. Since each coordinate independent, probability y sees neither is

 A=(1−1/q)^{p−h}(1−2/q)^h,

whereas missing a particular one is B=(1−1/q)^p. The symmetric-difference probability is 2(B−A). With q=p>=3,

 B≥1/4, A/B=((p−2)/(p−1))^h≤exp(−h/(p−1))≤exp(−1/2).

Therefore 2(B−A)≥c_0=(1−e^{−1/2})/2>0 uniformly. (Only large n matters.) For a fixed point pair, its number of differing adjacency entries across M test vertices is a sum of independent Bernoulli variables with mean≥c_0 M. Multiplicative Chernoff gives
 P(D_tests(x,x')< c_0 M/2)≤exp(−c_0 M/8).
Choose C=64/c_0, for example. Union over N choose 2 gives probability o(1), so fix test words such that EVERY point pair differs on at least c_0 M/2 test neighborhoods. This random construction also has a polynomial-time verifiable certificate (coordinate words and pairwise distances); indeed samples efficiently succeed with probability tending to one.

Consider ANY common order τ on all n vertices. Restrict to its N point vertices in order x^(1),...,x^(N). For each test y, consider the sequence of its adjacency bits on this restricted order. Sum its binary transition count over tests y; exchanging sums yields exactly

 ∑_{y test} T_y = ∑_{j=1}^{N−1} D_tests(x^(j),x^(j+1))
                  ≥ (N−1)c_0 M/2.

Some test has T_y≥(N−1)c_0/2, and hence at least (N−1)c_0/4 runs of ones. Taking a subsequence of a binary sequence cannot increase its ones-run count (equivalently each surviving original ones-run remains contiguous within the subsequence, though it may vanish or merge); thus the number of ones-runs in its FULL open or closed neighborhood in τ is at least the restricted number. The closed diagonal at a test vertex and any isolated padding are irrelevant after restriction. Since τ arbitrary, cont(G), cont_o(G)>= (N−1)c_0/4 =Ω(n).

Together with small linearity p+1=O(log n/log log n), we get one n-vertex graph with

 cont(G)/lin(G) ≥ c n log log n/log n,

and likewise open. This is the matching lower order. It relies on large-alphabet codewords: binary codewords of length Θ(log n) would only prove Ω(n/log n). Equality-to-any-coordinate is essential to combine Θ(log n/log log n) coordinate orders with constant probability of distinguishing distant point pairs.

## 7. Consequences, scope, and audit requirements

The maximum contiguity leading constant uses previously credited n/4 upper and Ω(n) lower order, not first resolution of that subclaim. The new candidate sharp worst-case linearity bound is general enough for arbitrary families of at most n subsets, and sharp ratio bound shows the maximal asymptotic gain from shared multiple orders is nearly linear, far larger than the cograph-only Θ(log log n) example. In terms of original encoding sizes (up to constant factors), this corresponds to same scale of maximal compression gain.

No exact leading constants for L_n or R_n, no optimal-model algorithm (only a universal constructive upper bound), no claim about arbitrary prescribed structured graph class or sparse edge-count regime. The HDR later asks separate sparse questions; they remain outside this manuscript. Independent cold review should seek counterexamples to the shared adaptive permutation argument, integer run size and integral budget; check uniform growing dimension in rank bins, symbol-order construction both graph sides, pair disagreement lower and restriction, and compare current source/prior. No external review or public publication asserted.
