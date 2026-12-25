# Explicit order-optimal universal arrays in all dimensions by balanced coordinate ownership

Reviewed mathematical manuscript, December25 2026; two independent internal mathematical audits passed. This answers the “close to optimal” alternative in Pavez-Signé–Quiroz–Sanhueza-Matamala's Question10, for ordered binary matrices and all fixed dimensions and alphabet sizes. The information-allocation/Hall assignment and adjacency-labeling paradigm is classical, particularly Alon–Sherman's induced-universal hypergraphs; we explicitly credit it. The contribution is its ordered-coordinate array construction with a sharp balanced finite-size label bound and a rectangular quota theorem. It is not the first asymptotically tight existence/random threshold (those are already in the source), and does not attain asymptotic constant one.

## 1. Source definition and result

Matías Pavez-Signé, Daniel A. Quiroz and Nicolás Sanhueza-Matamala, *Universal arrays*, Discrete Mathematics 344(12) (2021),112626, DOI10.1016/j.disc.2021.112626, arXiv:2001.05767v2 https://arxiv.org/html/2001.05767 , §1 defines a d-array of order n over [q] as an element of [q]^{[n]^d}. Containment means deleting independently chosen coordinates (hyperplanes) along each axis, retaining the natural order of all surviving coordinates. Thus every target B of order k must be representable by d increasing injections φ_j:[k]→[n], such that A_(φ_1(i_1),...,φ_d(i_d))=B_(i_1,...,i_d). This is stronger than containment after arbitrary row/column permutations. Their §4.2 Question10 (physical PDF p11) explicitly asks for an explicit binary universal 2-array of optimal or close-to-optimal order. Theorems3/Corollary4 already give existence and random threshold f_d(q,k)∼(k/e)q^{k^{d−1}/d} for fixed d≥2,q≥2 as k→∞. We give one deterministic explicit constant-factor construction, all integer k,d,q.

**Theorem 1.** Put x=k^{d−1}/d, a=⌊x⌋, θ=x−a, r=⌈kθ⌉. For all integers d≥2,q≥2,k≥1, an explicit universal d-array exists of order at most

  N = (k−r)q^a+r q^{a+1} ≤ k q^{⌈x⌉}                 (1)

(with the first expression k q^a when θ=0). One may use the trivial optimal ⌈q^{1/d}⌉ when k=1. For fixed d,q, the construction achieves a uniform multiplicative factor

  N/f_d(q,k) ≤ e [(1−θ)+qθ]/q^θ + o(1)
             ≤ (q−1) q^{1/(q−1)}/log q + o(1).       (2)

Here log natural; for q=2 the latter constant is 2/log2≈2.88539. For d=2, even k gives N=k q^{k/2}; odd k gives N=((k−1)/2)q^{(k−1)/2}+((k+1)/2)q^{(k+1)/2}. Both are explicit with a direct modular ownership rule. These constants compare with the source's asymptotic optimum; no claim of minimality of N. Every array entry can be computed deterministically in time polynomial in d,k^d,log q using a polynomial-size fixed ownership template, so for fixed d this is polynomial in log N (and log q). Full array writing time is polynomial in output size; no exponential search over all target arrays, or nondeterministic selection of the host, is needed.

There is also a rectangular theorem. For shape (k_1,...,k_d) with all k_j≥1, choose arbitrary integer quotas L_j≥0 satisfying

  Σ_j k_j L_j ≥ ∏_j k_j.                              (3)

Then an ordered universal array for that shape (and all coordinatewise smaller shapes) exists of rectangular side lengths

  N_j=k_j q^{L_j}.                                    (4)

The construction and local computation bounds use template size O(d ∏k_j), with the obvious extra dΣk_j address terms. This gives an explicit family of asymmetric side tradeoffs matching the information budget (3), up to the counting bound's factorial losses discussed below. It does not claim these particular rectangular side lengths optimal.

## 2. Ownership of a template and ordered coordinate labels

Let C=[k]^d be the set of template cells and let V be the disjoint union of d coordinate endpoint sets V_j={(j,i):i∈[k]}. A cell c=(i_1,...,i_d) is incident to exactly d endpoints (j,i_j), one per axis. Assign every cell to exactly one of its incident endpoints, its owner. Denote by S_(j,i) its owned cells, with size b_(j,i). Choose canonical lexicographic order within each S_(j,i). This assignment is a function of d,k only, independent of target contents.

For each axis j form k consecutive blocks, block i containing all q^{b_(j,i)} words over [q] of length b_(j,i), in lexicographic order (one empty label if b=0). A coordinate on axis j is therefore represented by a pair (i,w), where i is its block number and w its local label word. On the full rectangular product of these axes define host symbol as follows. Given coordinates ((i_1,w_1),...,(i_d,w_d)), let c=(i_1,...,i_d) and let (j,i_j) be its predetermined owner. Read the symbol of w_j at the position of c in S_(j,i_j), and use that symbol for the host cell. This is always well-defined: exactly one owner and that owned-cell list contains c. If axes have differing total lengths, pad at their ends with a fixed symbol to get a square-order d-array.

Given any target B over C, choose within each axis j and block i the unique label word listing the symbols B_c at the lexicographically ordered cells c∈S_(j,i). Choose one coordinate (i,w) per successive block. These are strictly increasing positions along each axis regardless of the labels. For every template cell c the host entry at the selected positions reads exactly the known target symbol from its owner word. Hence B appears by coordinate deletion in the precise ordered sense. Every smaller target shape can be extended arbitrarily to order k by filling additional positions with a fixed symbol, then deleted from that copy; thus universality for order k implies the full definition.

This elementary label-decoder paradigm is not new: adjacency labeling for universal graphs and hypergraphs assigns incidence information to endpoint labels. The explicit ordered blocks here retain the row/column/axis order, rather than arbitrary permutation of a target's vertices. It is why we multiply by roughly k even when q^{average load} labels suffice within each block.

## 3. Balanced ownership and the refined square bound

We give an integral flow construction with nearly equal loads per endpoint and axis. Let K=k^d; the fractional assignment that gives exactly 1/d of each cell to each of its d endpoints has load x=k^{d−1}/d at every endpoint and K/d on each axis. Round it exactly as follows.

Construct a directed graph with source s, one node per cell, one per endpoint, one per axis and sink t.
- Each s→cell edge has flow lower and upper bound both1.
- Each cell→its d incident endpoints has integer lower0 upper1.
- Each endpoint (j,i)→axis j has lower a=⌊x⌋ and upper ⌈x⌉.
- Each axis j→t has lower ⌊K/d⌋ and upper ⌈K/d⌉.
- Add edge t→s with lower=upper=K.

The described fractional assignment is a feasible circulation respecting all bounds. By standard integral-flow theorem for a directed network with integer lower and upper capacities, a feasible integral circulation exists, and it can be found in deterministic polynomial time (subtract lower bounds, add super source/sink to correct integer imbalances, compute maxflow with fixed vertex order). In any such circulation every cell sends exactly one unit through exactly one incident endpoint, defining its unique owner. This rounds both individual loads and aggregate axis loads with no accumulation error.

If θ=0 every endpoint has load a, so every axis length k q^a. If θ>0 every endpoint has load either a or a+1. Let r_j be number of load a+1 endpoints on axis j. Axis total is k a+r_j, either ⌊K/d⌋ or ⌈K/d⌉. Hence r_j equals ⌊kθ⌋ or ⌈kθ⌉ and at most r. Axis length Σ_i q^{b_(j,i)} is k q^a+r_j(q^{a+1}−q^a), at most (1). Padding shorter axes yields exactly N if desired.

For completeness in dimension2 one may avoid flow computation entirely. Use i,j∈{0,...,k−1}; assign cell (i,j) to its row if (j−i mod k)<⌈k/2⌉ and otherwise its column. Each row owns ⌈k/2⌉, each column ⌊k/2⌋. If k even this is balanced. If k odd, flip the ownership of diagonal cells (i,i) for i=0,...,⌊k/2⌋−1 from rows to columns. Each chosen row now has smaller load, each chosen column larger load. Thus each individual load and both total axis loads round the respective fractional targets, with maximal high-load count ⌈k/2⌉. This yields the stated even/odd formulas with constant-time owner rule in modular arithmetic (position of c in its owner's sorted list can be found by scanning at most k cells or direct counting).

The use of integral circulation here is a standard theorem, not claimed novel; it gives a particularly short proof of simultaneous load balancing at both levels, beyond independent rounding that might lose one alphabet factor.

## 4. Counting comparison and efficiency

For universality one needs at least q^{k^d} different ordered target arrays. Independent increasing k-subsets of each of d axes yield at most binom(n,k)^d different arrays, so q^{k^d}≤binom(n,k)^d≤(e n/k)^{kd}. Hence n≥(k/e)q^x. This is the source's counting lower bound, not new. Their Theorem3 random upper gives asymptotic equality for fixed d,q. Our explicit N divided by (k/e)q^x is at most

  e[(1−θ)+qθ+O(q/k)]/q^θ.

This proves first part (2) uniformly in θ as k→∞, fixed q. The real function g(θ)=(1+(q−1)θ)q^−θ on [0,1] has derivative zero at θ*=1/log q−1/(q−1)∈(0,1) for q>1, positive then negative. At θ*, e g(θ*)=(q−1)q^{1/(q−1)}/log q, yielding the uniform constant. In particular q2 gives 2/log2. When d divides k^{d−1}, θ=0 and ratio e exactly against counting bound. The ratio is bounded for every fixed alphabet, but not uniformly bounded in growing q; we do not claim an asymptotic constant-one construction. k=1 trivial optimal square side ⌈q^{1/d}⌉ by listing all symbols at least once in host cells, since one-cell patterns must use all q symbols.

Complexity: network O(K+dk+d) nodes O(dK+dk+d) arcs, all capacities at most K, their binary lengths O(log K). Standard deterministic maxflow or even unit augmenting path method runs polynomial in d,k^d; compute once and store owner and ordered-list indices in poly template space. A query coordinate along axis j is an integer i' in [N]. Compute block boundaries by prefix sums of q^{b}, with b≤⌈x⌉. These integers have O(x log q+log k) bits. Scan k blocks to identify block i and lex word index w, no materialization of all words. Get owner of template cell and lex offset, and its symbol by extracting one base-q digit via integer arithmetic on numbers of this bit size. Deterministic local query poly(d,k^d,log q), or after template preprocessing polynomial in d,k,x log q; full N^d list output O(N^d · poly(d,k^d,log q)), polynomial in output size (N≥k, q≥2; d fixed suffices). For fixed d and k≥2, k^d is polynomial in log N since (1) N≥q^{floor x} and x=k^{d−1}/d; k=1 separate trivial case or lookup. Thus genuine explicit coordinate formula/algorithm, not the exponentially expensive brute enumeration of candidate universal arrays. Encoding a supplied target into its coordinate subsets needs O(k^d·poly(d,k^d,log q)) bits/time arithmetic. No randomness, collective search over q^{k^d} target words, or external oracle.

## 5. Rectangular quotas

For shape (k_1,...,k_d), define K=∏ k_j and same incidence graph, but finite capacity L_j for every endpoint on axis j. For every nonempty subset U of cells let a_j be the number of distinct coordinate values along axis j appearing in U. Then 1≤a_j≤k_j, |U|≤∏ a_j. Put t_j=a_j/k_j≤1, so ∏ t_i≤t_j for each j. By (3),

  Σ_j a_j L_j=Σ_j t_j k_j L_j
      ≥ (∏ t_i)Σ_j k_j L_j
      ≥ (∏ t_i)K
      =∏ a_j≥|U|.

This is exactly the capacitated Hall condition for unit assignment of all cells to endpoints; empty U trivial. Replace each endpoint by L_j slots (or use a capacitated flow with no expansion) to get integral deterministic matching in polynomial template and bit complexity. In fact unnecessary quotas can be truncated to K without harm; local address computation depends on given quota bit-size and actual label length. Thus each block on axis j has size at most q^{L_j}. Pad each block to exactly q^{L_j} positions (or pad whole axis to N_j) with dummy words whose host symbols can be set arbitrarily where used. All genuine coordinate words retained in order; §2 proves universality. This includes quota0 axes: each endpoint then owns no cell and has exactly one (empty) label, and every cell assigned to some nonzero quota axis.

The corresponding necessary counting inequality for any rectangular universal array is ∏_j binom(N_j,k_j)≥q^K, or

  Σ_j k_j log_q(N_j/k_j) ≥ K − (log_q e) Σ_j k_j.

Our sufficient quotas require Σ k_j L_j≥K, giving a natural explicit information allocation within the factorial-loss scale of the lower bound. This is not a full exact optimal rectangular tradeoff; no factor-one claim in regimes varying shape/quotas.

## 6. Regression and prior

The companion exact checker uses integer lower-bound circulation via deterministic augmenting paths, constructs labels and reads host entries from base-q integers. Ran d=2,3,4 and k=1..6, q=2,3, exhaustively for small targets where ≤20,000 arrays, and 25 fixed-seed random targets otherwise. All 27,724 target arrays and 375,844 exact cell checks PASS; every ownership and axis load rounding also checked, coordinate injections strictly increasing, and side bound (1) verified. Finite sanity not theorem basis.

Prior: source arXiv2001.05767v2 §1 exact ordered containment, Theorem3/Corollary4 random/asymptotic existence and counting bound, §4.2 Question10 (physical PDF p11) direct. The adjacency-labeling paradigm and explicit induced-universal graph results of Alstrup–Kaplan–Thorup–Zwick, SIAM J Discrete Math2019 DOI10.1137/16M1105967, are prior. Alon–Sherman *Induced universal hypergraphs*, SIAM J Discrete Math33(2) (2019), DOI10.1137/18M1163750, primary author PDF https://web.math.princeton.edu/~nalon/PDFS/unihyper5.pdf §2 especially physical pp6–8, explicitly uses capacitated Hall assignment of hyperedge information to incident vertices and nearly equal label lengths; source Question10 itself cites this work. We claim no novelty for Hall-based endpoint ownership or labeling as a general method. Our explicit ordered multipartite block construction applies it to the different ordered-axis deletion problem, with simultaneous axis balance (1), local decoder and rectangular quotas. Existing unordered induced graph/hypergraph universality does not alone imply ordered coordinate retention, and we do not assume that it does.

Conventional exact Universal arrays authors/Q10, ordered universal submatrices and explicit adjacency labeling found original source and cited unordered prior, no matching ordered-array construction. Internal GitHub exact 2001.05767 returned no result before work. Direct LeftToSolve search exact source reports arXiv2001.05767 not in catalogue; phrase “universal arrays” returned fourteen unrelated records; full public Diderot homepage (301 papers) search exact title/ID/author and universal submatrix returned no matching work. Indexed Hexagon, Diderot and EvidencePress targeted searches likewise no directly matching result; this is a provisional prior gate. Independent direct WRS catalogue (12,447 works) returned zero for exact2001.05767 and universal submatrix adjacency labeling; explicit universal arrays produced seven off-target works (multidimensional permutation/word universality, not ordered-array construction). Thus provisional gate clear, not proof absence. ## 7. Verification provenance

Exact candidate 15,837 UTF-8 bytes SHA-256 5b0d408e40eb8c196273e9fb54f595261e4bd86a8688d590cd88a74b2aacf853 independently passed director audit (1,678 bytes; audit-director.md) and Taranenko3 audit (6,817 bytes, SHA-256 0f6f16d99f75987a8261f232667d748f56d3f79f0e145ad5e33d3aec2de6bad6; audit-taranenko3.md). Companion executable checker (checker.py) 4,255 bytes, SHA-256 d0bbd44bff4f58de77cefd3a80b7c0ff6190ff1ab9369a218b88c37f6eacbbd6; exact finite checks reported above. This v2 changes verification status only and adds provenance; all mathematical text remains unchanged. Prior screening provisional. No formal verification or human expert review.

**End research note.**
