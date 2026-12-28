# Expected incompatibility density of random phylogenetic trees: sharp fair-trie law and entropy extension

Candidate December 28, 2026. Manuel Lafond, *Constructing Incompatibility Graphs of Pairs of Trees in Optimal Output-Sensitive Time*, WABI2026 DOI10.4230/LIPIcs.WABI.2026.25, final primary https://drops.dagstuhl.de/storage/00lipics/lipics-vol390-wabi2026/html/LIPIcs.WABI.2026.25/LIPIcs.WABI.2026.25.html §4.1–4.2 lines240–260 specifically identifies expected incompatibility density as interesting unresolved side question. Crucially actual author experiment source https://raw.githubusercontent.com/manuellafond/incompa-tree/main/treeutil.h lines166–202 confirms independent assignment by rand()%2, reject and redraw if either child empty, then recurse. We analyze the ideal independent fair random-bit version of precisely this split law, not uniform split-size Yule or uniform cladogram, nor actual finite-state PRNG. Our separate binary algorithm addresses source §3.5; this is source density question. Direct internal and external exact prior gates completed without matching work; priority provisional. Classical digital-trie representation and elementary occupancy concentration credited. 

## Theorems

Let T,T' be independent rooted binary trees on n fixed labels, generated recursively by drawing each label into left or right child independently with probability 1/2, redrawing an entire split if either side empty, then recursing independently until singletons. Let D_n be number of incompatibility edges between their internal cluster nodes (one occurrence per node), where clusters A,B incompatible iff A∩B,A\B,B\A all nonempty.

Then
E D_n = (n/2)(log_2 n)^2 + O(n log n),
E |D_n − (n/2)(log_2 n)^2| = O(n log n).
Hence normalized D_n/[n(log_2 n)^2] tends to 1/2 in L¹/probability, and expected density E D_n/(n−1)^2 ~ (log_2 n)^2/(2n). The source's auxiliary common leaf at roots for unrooted experiment does not change any edge: roots gain the common extra leaf and remain compatible with everything; all other original clusters unchanged.

More generally let the independent split probabilities of the two trees be p,q∈(0,1), fixed, with entropy H(p)=−p log p−(1−p)log(1−p) (natural logs). Reject empty sides independently as above. Then
D_n/[n(log n)^2] → 1/[2H(p)H(q)] in L¹ (and probability).
Therefore the expected density has corresponding coefficient 1/[2H(p)H(q)]. No rate claimed for biased version; no uniformity p→0 or1.

## 1. Exact representation by compressed digital tries

Assign each label i an independent infinite Bernoulli bit string in each of the two independent trees; bit probability p or q respectively. At any prefix of length h, its bucket is the set of labels sharing that prefix. A prefix is branching if both extensions by one bit have nonempty buckets. Suppress all unary paths and omit empty vertices; each internal node corresponds uniquely to a branching prefix, with exactly its bucket as cluster. Almost surely strings of distinct labels eventually differ, since pair match probability after h bits is (p²+(1−p)²)^h→0. Thus finite compressed tree is fully binary with n−1 internal nodes. Within any bucket, successive fresh bits are independent; the first nontrivial split has the iid Bernoulli assignment law conditioned on both sides nonempty, and independent suffixes for disjoint children after their split. Recursion matches the source ideal random model for p=q=1/2. Branching prefix may occur after arbitrarily long unary run; its original prefix length h, not compressed depth, is used below.

Define D_{h,k} as number of incompatible pairs between branching prefix buckets at length h in first tree and length k in second. Distinct internal nodes correspond to unique branching prefixes, so D_n=Σ_{h,k≥0}D_{h,k}. At fixed levels both sets of buckets are partitions (empty buckets ignored). Every incompatible pair has nonempty intersection, and all nonempty intersections of bucket pairs are pairwise disjoint. Hence 0≤D_{h,k}≤n always; also D_{h,k}≤2^{h+k}. For h=0 or k=0, the only possible cluster in that tree is full set, and D_{h,k}=0.

## 2. Fair upper bound and deep tails

Put L=floor(log_2 n) (n≥2). For h,k≤L,
Σ min(n,2^{h+k}) ≤ (n/2)L² + O(nL).
Indeed #pairs h+k≥L in square {0,...,L}² is (L+1)(L+2)/2; lower diagonals sum Σ_{s=0}^{L−1}(s+1)2^s=O(L 2^L)=O(nL). Thus the actual shallow count is deterministically at most (n/2)L²+O(nL), while all terms nonnegative.

For a fixed label, let b_h=probability it belongs to branching bucket at h. To branch it needs another label with same h-bit prefix and opposite next bit, hence b_h≤min(1,(n−1)2^{−h}) by union bound (we even ignore the required opposite bit). Each incompatible pair has an intersecting label in both branching buckets. Therefore D_{h,k}≤Σ_{i=1}^n 1{label i in branch h first and branch k second}, giving E D_{h,k}≤n b_h b_k by independence. Since Σ_{h>L}b_h≤(n−1)2^{−L}=O(1), Σ_{h≥0}b_h≤L+O(1), all terms with max(h,k)>L have total expectation O(nL). Thus E D_n≤(n/2)L²+O(nL), and deterministic shallow cap plus deep expectation gives E(D_n−(n/2)L²)_+ = O(nL). Integer floor changes target by O(n log n).

## 3. Fair lower bound, summed errors and L¹

For h,k≥1 with h,k≤L and h+k≥L, count a label i if its two prefix buckets A,B satisfy: both branch; A\B and B\A nonempty; no other label lies in A∩B. Then each such qualifying label gives an incompatible pair with unique intersection label; two qualifying labels cannot be assigned the same pair. Thus D_{h,k}≥number of qualifying labels.

Condition on label i's two prefix strings and next bits. Other labels independent. Fair case:
- First bucket fails to branch with probability (1−2^{−h−1})^{n−1} ≤ exp(−(n−1)2^{−h−1}); analogous second.
- A\B empty with probability (1−2^{−h}(1−2^{−k}))^{n−1} ≤ exp(−(n−1)2^{−h−1}) since k≥1; analogous B\A.
- Another label in A∩B has probability ≤(n−1)2^{−(h+k)}.
Union bound hence E D_{h,k} ≥ n[1−2e^{−(n−1)2^{−h−1}}−2e^{−(n−1)2^{−k−1}}−(n−1)2^{−(h+k)}]. This can be negative for boundary levels, still valid. Summing over h,k≥1≤L and h+k≥L: number pairs = L²/2+O(L). Single-depth exponent sums Σ_{h=1}^L exp(−(n−1)2^{−h−1})=O(1) uniformly, by n−1≥2^{L−1}, compare exp(−2^{L−h−2}). Repeated use per h at most L gives total error O(nL). Collision term sum ≤ n(n−1)(L+1) Σ_{s=L}^{2L}2^{−s}=O(nL). Consequently E D_n≥(n/2)L²−O(nL). Together with upper establishes expectation. Finally for real random D and target a, E|D−a|=2E(D−a)_+−(ED−a). Shallow cap/deep expectation and matching expectation imply L¹ error O(nL), exact claimed rate. All expectation interchanges justified by nonnegative sums; tree finite a.s.

## 4. Biased entropy generalization

Let p_1=p,p_2=q, H_i=H(p_i)>0, L_i=(log n)/H_i. Given one fixed label's first h bits in tree i, its random prefix probability q_{i,h} is the product of masses of its bits. Thus −log q_{i,h}=Σ_{l=1}^h X_{i,l}, with iid bounded positive variables taking values −log p_i and −log(1−p_i) and mean H_i. Degenerate p=.5 is deterministic. Put ε∈(0,1/10) fixed. For all h≤C log n, Hoeffding (or elementary exponential moments) uniformly gives
P(|−log q_{i,h}−hH_i|>δ log n)≤2 n^{−c(δ,C,p_i)},
for every fixed δ>0 (h=0 trivial). All h,k considered in bounded multiples of log n use this with δ=ε/10. Constants can depend on p_i,ε.

### Deep tails
The probability b_{i,h} a fixed label's bucket branches is ≤E[min(1,(n−1)q_{i,h})]. For (1+ε)L_i<h≤C log n, a typical prefix has q_{i,h}≤n^{-1-0.9ε} on the Hoeffding event, giving b_{i,h}=o(1) uniformly; summing O(log n) such depths gives o(log n). For h>C log n use b≤(n−1)E q_{i,h}=(n−1)(p_i²+(1−p_i)²)^h. Pick C sufficiently large (also > (1+ε)/H_i both) so sum over h>C log n is o(1). Thus Σ_{h>(1+ε)L_i}b_{i,h}=o(log n), and all depths sum O(log n). Independent branch-label bound from §2 implies expected contribution with h>(1+ε)L1 or k>(1+ε)L2 is o(n(log n)^2).

### Low-information depth pairs
For all h,k, the number of occupied intersection buckets equals Σ labels 1/M_i, where M_i is size of that label's intersection bucket. Conditional on its two prefixes of probabilities q_{1,h},q_{2,k}, M_i=1+Bin(n−1,q_{1,h}q_{2,k}). Exact identity E[1/(1+Bin(n−1,z))]=(1−(1−z)^n)/(nz)≤min(1,1/(nz)). Therefore E D_{h,k}≤n E min(1,1/[n q_{1,h}q_{2,k}]). For shallow h,k≤(1+ε)L_i and weighted sum hH1+kH2≤(1−ε)log n, typical prefixes satisfy q_{1,h}q_{2,k}≥n^{-1+0.8ε}. The expectation is o(1) uniformly, hence summed low-region contribution o(n(log n)^2). In remaining shallow pairs use deterministic D_{h,k}≤n. Their count, by rectangular rescaling h/L1,k/L2 and lattice Riemann sums, is L1L2 times area of [0,1+ε]^2∩{x+y>1−ε} plus O(log n). This area tends to 1/2 as ε↓0. Consequently limsup ED_n/[n(log n)^2]≤1/(2H1H2). This also controls positive-part deviation: shallow high-region contribution deterministically bounded by n count, and all outside has expectation negligible. Let n→∞ then ε↓0 to conclude E[(D_n−n(log n)^2/(2H1H2))_+]/[n(log n)^2]→0.

### High-information interior lower bound
Consider h,k with εL1≤h≤(1−ε)L1, εL2≤k≤(1−ε)L2, and hH1+kH2≥(1+ε)log n. On typical prefix events (both Hoeffding), q_{i,h_i} lies between n^{-1+0.9ε} and n^{-0.9ε} and product q_{1,h}q_{2,k}≤n^{-1-0.8ε}. Conditional also on the fixed label's next bits, branching probability fails ≤(1−c_i q_{i,h_i})^{n−1}≤exp(−c_i(n−1)q_{i,h_i}), c_i=min(p_i,1−p_i)>0. A\B or B\A empty likewise bounded by exp(−(n−1)q_{i,h_i}(1−q_{other})), tiny on this event. Another label in intersection probability≤(n−1)product=o(1). Atypical prefixes probability o(1) uniformly. Thus the unique qualifying-label construction from §3 gives E D_{h,k}≥n(1−o(1)) uniform over this region. Its rescaled count /L1L2 tends to area of [ε,1−ε]^2∩{x+y≥1+ε}, tending to 1/2 as ε↓0. Hence liminf ED_n/[n(log n)^2] ≥1/(2H1H2). Combining expectation convergence and positive-part control yields the asserted L¹ convergence.

## Scope and significance
Source empirical observation now gets exact leading density and concentration for its actual fair recursive law, with explicit entropy mechanism for biased splits. The logarithmic square reflects two prefix depths whose combined information exceeds log n while both individual buckets are still large enough to cross; geometric area of this triangle gives 1/2 constant. No claim for SimPhy biological coalescent, Yule/uniform shape distributions, finite-state PRNG or rate for biased arbitrary p,q. No proof of general incompatibility algorithm here (separate paper). Classical prefix tries and Hoeffding credited, novelty provisional and independent cold audits passed.