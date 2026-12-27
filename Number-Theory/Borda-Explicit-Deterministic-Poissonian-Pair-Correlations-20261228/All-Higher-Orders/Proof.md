# Borda constructive Poissonian correlations of every order, simultaneously all strictly subcritical Diophantine types

Candidate extension of the independently audited pair construction, with two independent mathematical/source audits, not a new named source problem count. Parent exact [parent explicit construction](../Proof.md), 17636 bytes, two independent audit receipts. Author confirms no overlap. Source Bence Borda, arXiv:2612.05438v1 (3 Dec 2026), https://arxiv.org/html/2612.05438v1; explicit pair construction question and random pair existence credited. New extension covers all fixed higher orders with same sequence and explicit uniform algorithm. Mandatory prior Manuel Hauke, The bad and rough rotation is Poissonian, arXiv:2506.01736 current, https://arxiv.org/abs/2506.01736, already proves all-order Poissonian correlations for explicit near-linear rough-number sequences simultaneously all badly approximable irrational parameters; Borda credits this. Definitions/consequences of higher correlations prior Hauke–Zafeiropoulos, Poissonian correlations of higher orders, J Number Theory 243 (2023), DOI10.1016/j.jnt.2022.08.007, arXiv:2107.06523. Our extension concerns arbitrary fixed rational polynomial growth d>1 and all irrationals of strict type gamma<d (including all algebraic irrationals, almost every irrational); not first explicit all-order sequence for badly approximable parameters. Exact conventional search no previous matching extension found; registry/priority check provisional. No external edits.

## 1. Statements and notation

Fix rationals c>0,d>1. There is a completely specified deterministic algorithm outputting an increasing integer sequence a_n=c n^d+O(n^(d−1)) such that, simultaneously for every irrational alpha of Diophantine type gamma<d, its scaled signed differences have Poissonian correlations of EVERY order k≥2. Explicitly for every k and bounded real intervals I_2,...,I_k,

(1/N) Σ_{distinct ordered i_1,...,i_k≤N} ∏_{j=2}^k 1{N ⟨(a_{i_j}−a_{i_1})alpha⟩ ∈ I_j}
→ ∏_{j=2}^k |I_j|,

where ⟨x⟩ is the unique representative modulo one in [−1/2,1/2). Rectangles give the standard higher correlation measure convergence against all compactly supported continuous tests by finite approximation, because masses of enclosing rectangles converge and Lebesgue boundaries are null. This includes the source pair property and the classical all-order gap-law consequence noted explicitly in Hauke v2 Theorem 1 (not a new gap proof here). No assertion at critical gamma=d or n²√2 for actual polynomial n².

For the single sequence satisfying all orders the first N terms are computable in deterministic quasipolynomial time in the numerical value N, e.g. exp(O_{c,d}((log(N+2))^5)). For any prescribed fixed finite maximum order k0, there is a (possibly different) deterministic sequence satisfying every order up to k0 and computable in time polynomial in numerical N. Neither statement is polynomial in log N or claimed practical.

Use the parent integer bins B_i defined by consecutive floors c(i+J)^d,c(i+J+1)^d with fixed J ensuring nonempty positive bins. Write K_N=max B_N=O_{c,d}(N^d), U_N=∪_{i≤N} B_i, and p(x)=1/|B_i| for x∈B_i. Initially W_i independent uniform draws from each bin. Every legal realization has the desired growth exactly as in parent.

## 2. Finite families of signed box tests and envelope graphs

Fix k,N. A test T consists of:
- k−1 directed difference relations R_2,...,R_k, each selecting a consecutive interval (possibly empty or closed endpoints with ties) of signed values ⟨h alpha⟩, h integer in [−K_N,K_N], all at the same alpha∈[0,1], including both signs and h=0;
- an undirected envelope graph G on U_N with edge criterion ||(x−y)alpha||≤r, some r∈[0,1/2], for distinct x,y, at that same alpha.

The test value on an ordered tuple of distinct points is g_T(x_1,...,x_k)=1 iff every anchored difference (x_1,x_j) obeys R_j and every unordered pair of tuple members is an edge of G. This last clause is deliberate: arbitrary enumerated tests automatically lie in the envelope, while any intended bounded scaled rectangle test for N large is exactly obtained by choosing r=min(1/2,2s/N) with all I_j⊂[−s,s]. The latter envelope requirement is then redundant by circle triangle inequality.

Enumeration generalizes parent §3. Each signed h-distance has affine pieces with endpoints where 2h alpha integer; changes of order between two signed values or absolute distances occur only when (h±h')alpha integer. Thus every relevant breakpoint is rational with denominator ≤2K_N. Enumerate endpoints and rational midpoints of adjacent intervals, O(K_N²) representatives. For each, enumerate all consecutive signed-value groups for each directed relation (at most O(K_N²) choices, retaining ties consistently), and all undirected distance threshold groups (O(K_N) choices). This gives at most C^k K_N^(2k+1) tests (a slightly larger bound C^k K_N^(2k+3) will be used). Any actual test at any real alpha and signed interval bounds is included exactly. Empty relations may be included as harmless extra tests; h=0 does not occur for distinct integer points. At discontinuous signed-distance endpoints we explicitly evaluate the chosen half-open representative by rational arithmetic.

Let envelope weighted maximum degree D_T=max(1,max_x Σ_y p(y)1_{xy∈G}). Retain only tests D_T≤floor(N^(1/[16(k−1)])). Set

Z_T = Σ_{ordered distinct bin labels i_1,...,i_k≤N} g_T(W_{i_1},...,W_{i_k}),
M_T= E Z_T, X_T=Z_T−M_T, L_N=ceil(N^(3/4)).

We seek |X_T|≤L_N eventually for every order and retained test.

## 3. Uniform high moments for hyperedge slots

For integer m≥1,

E |X_T|^(2m) ≤ C_{m,k} N^m D_T^(2m(k−1)).                  (1)

Expand the even power into ordered lists of 2m centered k-tuple slots, allowing repeated slots. Their hypergraph has one vertex for each distinct bin label occurring, a hyperedge with k distinct vertices per slot (ordered positions retained). If one connected component contains a single slot, its centered factor is independent of all other slots and mean zero. Thus only patterns with at most m components survive. There are at most (2mk)^(2mk) identification patterns on labeled endpoint positions; ignore distinctness/order restrictions when upper bounding label embeddings.

Expand each centered factor as actual indicator or constant mean, giving at most 2^(2m) terms in absolute value. To justify the treatment of mean hyperedges rigorously, realize each selected mean factor as expectation of an independent virtual draw for each bin in that slot, fresh for that slot; actual factors use one common actual variable per distinct bin label. Thus each absolute term is a nonnegative expectation of a product of indicators (on actual and virtual variables) conditioned on the assigned bin labels. Since g_T includes every pairwise envelope edge, a connected hyperedge component has connected ordinary union graph of available envelope edges. Choose one spanning tree in this union and for each of its edges choose one hyperedge slot containing that edge. Drop all indicator requirements other than these selected envelope-edge indicators; this upper bounds the term. The retained edge factor uses the actual or virtual coordinate copies of its chosen slot. A bin vertex may now have several virtual copies, and different incident retained edges can use different copies. This causes no problem: extend injective bin-label assignment sum to all label assignments using independent coordinate copies at distinct abstract vertices (irrelevant additional assignments nonnegative), and strip leaves in the abstract spanning tree. For a leaf's sole retained edge, summing over its possible bin label and integrating its relevant uniform coordinate gives ≤D_T uniformly for EVERY value of the parent coordinate, whether actual or virtual. All other coordinate copies of the leaf are unused; independence across abstract vertices suffices. After replacing this factor by D_T, iterate. Thus tree contribution on v abstract vertices is ≤N D_T^(v−1), irrespective of actual/virtual choices at internal vertices. This addresses centered higher-arity means without asserting factorization into pair means.

Across c components the contribution is ≤N^c D_T^(Σ v−c). A connected union of e k-slots has at most 1+e(k−1) vertices (order connected hyperedges starting from any, each later meets an earlier union); hence Σv−c≤2m(k−1). Since c≤m,D_T≥1, (1). Explicit constants no larger than 2^(2m)(2mk)^(2mk) up to a harmless fixed ordering factor, or take 2^(4mk)(2mk)^(4mk). Log C_{m,k}=O(mk log(mk+2)). With the D filter,

E[(X_T/L_N)^(2m)] ≤ C_{m,k} N^(−3m/8).                  (2)

All slot orientations and counts are included in identification patterns; no exchangeability across distinct bins beyond genuine independence.

## 4. Arbitrary-prefix conditional tail

Condition on any legal prefix W_1,...,W_n. For N≥(n+1)^(8k), the estimate (2) holds conditionally with enlarged C'_{m,k} whose logarithm remains O(mk log(mk+2)).

Split X_T into centered sums for slots with no fixed bins and slots containing at least one fixed bin. Free-only centered moment is controlled by (1), restricted bin set. For fixed i≤n with chosen location w_i, let Y_i count free-bin locations adjacent to w_i in the envelope. This is a sum of independent Bernoulli variables with mean≤D_T. Every contributing slot containing i has all other members in that envelope, so the count of crossing-or-fully-fixed slots is at most

k Σ_{i≤n} (n+Y_i)^(k−1)

(the factor k chooses the position of i, overcounting fine). Factorial moments E(Y_i)_j≤D_T^j imply ||Y_i||_r≤B_r^(1/r)D_T for integer r≥1, where B_r is Bell number and B_r≤r^r. By Minkowski for L^(2m), the conditional norm of the displayed bound is ≤k n (n+C_{m,k}D_T)^(k−1), with log constants O(k log(mk+2)). The original unconditional expected number of slots meeting the fixed index set is ≤k n D_T^(k−1): condition on that bin's location and sum unrestricted independent labels at the k−1 other slots, using the envelope. Therefore centering adds at most this same smaller bound.

For n≤N^(1/(8k)), n^k≤N^1/8. Also n D_T^(k−1)≤N^(1/(8k)+1/16)≤N^1/8 for k≥2 (even looser N^1/4 suffices). Thus conditional L^(2m) norm of all slots meeting prefix ≤C' N^1/4. Free-only norm ≤C'' N^1/2 D_T^(k−1) from (1). Combining and dividing by L_N≥N^3/4 gives (2), constants with logarithm O(mk log(mk+2)). This uses full-envelope clause to bound a slot anchored at ANY fixed vertex, not just its center.

Choose fixed m_k=ceil((8/3)(d(2k+3)+10))+1, O_d(k). Since K_N≤C_{c,d}N^d, the number of tests ≤C_{c,d}^(O(k)) N^(d(2k+3)). Let Q_{N,T,k}=(X_T/L_N)^(2m_k)≥0. Sum conditional expectations over retained tests at each N, for any prefix n provided N≥(n+1)^(8k), or unconditionally. We obtain

Σ_T E[Q_{N,T,k}|prefix] ≤ A_k N^−10,

where A_k≥1 is explicitly computable and log A_k≤C_{c,d} k² log(k+2). For example use these generous pattern constants, Bell bound r^r, factor from Minkowski (2k)^(2m_k k), and rational upper bound on K_N/N^d. Enlarging A_k absorbs tail integral constant. Thus for U≥(n+1)^(8k), tail over N>U ≤A_k U^-9.

## 5. One computable quasipolynomial sequence for all orders

Define integer N0(k)=max(2^(8k²), ceil(2^(k+10)(A_k+1))). This has log N0(k)=O_{c,d}(k² log(k+2)). Consider global nonnegative potential

Q = Σ_{k≥2} Σ_{N≥N0(k)} Σ_{T retained at k,N} Q_{N,T,k}.

Unconditional E Q<1/4 because A_k Σ_{N≥N0(k)}N^-10≤2^(-9k−80), for example. For any fixed prefix n, conditional Q is finite. Indeed for k≥ceil(log2(n+1))+1, N0(k)≥2^(8k²)≥(n+1)^(8k), and their entire k contributions are bounded by the same summable 2^(-9k−80); finitely many lower k have a finite initial segment before their uniform tail applies. All these properties hold uniformly over arbitrary legal prefixes.

At step n choose δ_n=1/[100(n+1)^2]. Use order cutoff b_n=ceil(4 log2(n+2))+10 (ceil log can be obtained from integer bit length, or choose the next integer by comparing powers of two). For k>b_n, the entire conditional contribution to Q after any prefix of length n is ≤Σ_{k>b_n}2^(-9k−80)<δ_n/2. For each 2≤k≤b_n choose integer lookahead U_{n,k}≥max(N0(k),(n+1)^(8k)) satisfying A_k U_{n,k}^-9≤δ_n/(2 b_n), by elementary integer comparisons. Use least integer satisfying the displayed bounds, or any explicit larger polynomial function of them. Thus log U_{n,k}=O(log N0(k)+k log(n+2)+log A_k)=O_{c,d}((log(n+2))² log log(n+3)), uniformly k≤b_n.

Compute, for every w∈B_n, exact conditional expectation of the finite truncation containing k≤b_n and N0(k)≤N≤U_{n,k}, given prior prefix and W_n=w. Choose the smallest minimizing w. By averaging over w, chosen truncated expectation≤previous prefix truncated expectation≤previous full conditional expectation (nonnegativity). By the uniform conditional tails, the newly chosen full conditional expectation is at most previous full plus δ_n. Inductively always <1/2, since E Q<1/4 and sum δ_n<1/4. For each test at k,N with N≥N0(k), its Q_{N,T,k} is fully determined by prefix N, hence ≤the full conditional expectation at that prefix <1/2. Thus |Z_T−M_T|<L_N, simultaneously across every order and retained test. No dovetailing on unknown Diophantine constants, α never enters the algorithm.

### Complexity

For a fixed prefix step n, b_n=O(log n) and max log U=O((log n)^2 log log n). Each test graph enumeration and weighted degree filter is bounded by a polynomial in K_N with exponent O(k), explicitly above. Conditional moments can be evaluated by listing at most N^(2m_k k) edge-slot lists, expanding 2^(2m_k) terms, enumerating at most 2m_k k actual/virtual location draws of bin cardinalities O(K_N) each (one may independently calculate the μ factors by their own finite sums). Thus operation count per N,test is exp(O_{c,d}(k² log(N+2))). Across all N≤U, k≤b_n, and w∈B_n, this is bounded by exp(O_{c,d}((log(n+2))^4 log log(n+3))) and hence the stated exp(O((log(n+2))^5)). Exact bit sizes do not invalidate this: for fixed k,N, denominators divide ∏_{j≤N}|B_j|^(2m_k k) times L_N^(2m_k); a product of these across all included k,N has log bounded polynomial in U and b_n, hence exp(O((log n)² log log n)) bits. Numerators have similar bound by finite term count and polynomial magnitude in N to powers O(m_k k). Standard exact rational arithmetic polynomial in bit size suffices. All roots/floors in bins, D threshold, L_N, and U bounds use fixed or explicitly given integer power comparisons; no hidden oracle. Looping n≤N preserves quasipolynomial bound in output index. For fixed finite k0 take only orders≤k0 in Q and throughout truncation; N0(k),m_k fixed, U polynomial in n, all loops polynomial in n, yielding the fixed-maximum-order statement. The all-order sequence need not coincide with the separate pair-only parent sequence.

## 6. Expected higher correlation limits

Fix arbitrary irrational alpha of type gamma<d, fixed order k, bounded intervals I_j⊂[−s,s]. For N large, choose the test family member matching each signed difference interval I_j/N and envelope radius 2s/N. All star members are within 2s/N of each other, so the envelope clause changes nothing. Parent quantitative discrepancy and Abel argument applies: set beta=1/d, q(x)=beta c^(−beta)x^(beta−1), pick 0<xi=1−1/gamma+eta<1−beta. For every shifted circular interval J, counting discrepancy O(L^xi), uniform shift/interval. For any fixed large L and tail x∈[L,K_N], weighted Abel summation uniformly over center z and interval I_j/N gives

Σ_{L≤x≤K_N} q(x) 1{N⟨(x−z)alpha⟩∈I_j}
=(|I_j|/N) Σ_{L≤x≤K_N}q(x)+O(L^(xi+beta−1)).              (3)

To see tail error, partial sums over interval [L,M] have error O((M−L+1)^xi) by shifted discrepancy; Abel boundary and series as in parent Eq4 bounded by C L^(xi+beta−1), splitting at M−L≈L. At a signed interval crossing circle seam split into two ordinary intervals; for bounded I_j and N sufficiently large no endpoint ambiguity beyond a wrap in translation. Endpoints inclusive discrepancy bound remains valid (at most finitely many endpoint counts, any irrational orbit no repetitions), and degenerate I_j length zero fine.

Parent p/q→1 uniformly along x→∞, q total~N, bounded weighted close-degree for any fixed envelope width O(1/N) using all x≥1. Therefore on tails x≥L replacing q by p in (3) adds error O(ε_L) uniformly with ε_L→0. For fixed L and large N the p-weighted anchored one-coordinate tail sums thus approximate |I_j| with error O(L^(xi+beta−1)+ε_L)+o_N(1), uniform center z. Their product approximates ∏|I_j| with the same vanishing-in-L error up to constants depending on k,s,alpha.

First compute the expected star count using unrestricted independent draws of every coordinate label (all weighted point tuples, including repeated bins and even repeated points), with no envelope constraint needed beyond automatic pair closeness. Contributions involving any early point x<L are O_L(1): anchor at that point, all other tuple points lie in its envelope (including point equality), and total weighted envelope count including self is O(1); sum p(x) over finite initial set and over at most k index positions. On all-tail tuples, for each center x_1 sum other coordinates independently; weighted product in (3), and Σ_{x_1≥L}p(x_1)=N−O_L(1), yield

full weighted count = N∏ |I_j| + O_k(N ε(L)) + o_{N,L}(N) + O_L(1),

where ε(L)→0. Divide by N, first send N→∞ with fixed L, then L→∞. Full weighted count/N→∏ |I_j|.

Now exclude repeated bin labels, precisely what stratified independent sampling requires. For each of at most k(k−1)/2 pairs of coordinate indices, the weighted same-bin pair count within envelope (including identical point equality) is bounded by

Σ_{i≤N} [4s/N + C |B_i|^(xi−1)] = O(1)+o(N),

by uniform shifted discrepancy in each consecutive bin and |B_i|→∞. Every other tuple member lies within the envelope of the first of these two points, with uniform total p-weight O(1); multiplying by at most its (k−2)-th power and summing index-pair choices bounds exclusion cost o(N). This argument includes the self-equality case which would not be an edge of the distinct-point envelope graph, but the inclusive close count is still bounded. Thus actual independent-bin expected ordered tuple count M_T=N∏|I_j|+o(N).

The same Abel weighted close-degree estimate makes D_T=O_{alpha,s,c,d}(1), so the actual test is retained eventually for fixed k; floor N^(1/[16(k−1)])→∞. Deterministic bound |Z_T−M_T|≤ceil(N^(3/4)) yields desired rectangle limit. Every real alpha in the entire strict type class, each integer k, and each bounded rectangle was arbitrary AFTER selecting the single sequence. The finite test family covers every possible threshold including all signed endpoint choices; no measure-one countability shortcut.

## 7. Scope

This gives higher-order Poissonian correlations and therefore the standard gap-law consequence for arbitrary prescribed rational growth exponent and scale, simultaneously all strict subcritical Diophantine types; the all-order universal sequence remains effectively constructible with quasipolynomial numerical-index time, while fixed finite order gets polynomial numerical time. It is distinct from the parent's pair-only polynomial algorithm and from Hauke's prior explicit rough-number sequences for badly approximable alpha. No first named additional source resolution, no critical threshold, no integer polynomial exact-form or bit-index polynomial complexity assertion. Two independent mathematical/source audits, priority provisional.
