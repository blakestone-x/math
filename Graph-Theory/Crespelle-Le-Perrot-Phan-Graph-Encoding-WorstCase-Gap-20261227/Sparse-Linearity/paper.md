# Sharp worst-case sparse graph linearity via degree-sensitive universal partitions
Companion candidate 27 December 2026, independent cold audit required. Builds on exact parent Crespelle–Le–Perrot–Phan unrestricted proof 20055B SHA66bca785a8c26c66c278bd5d5d35ae5c658eb6b21723caf73dc33fb883435f88 and prior sparse/bipartite companion 17419B SHA2bf25e1a04d4cb0738ac4692464f85f150f510e7bb42d8a51a1a459af4322606. Direct source Crespelle HDR 2017, printed p107, https://webusers.i3s.unice.fr/~ccrespelle/publications/T03_HDR.pdf asks both vertex/edge-count dependence and sparse encoding guarantees. Original arXiv1803.05414 §5 unrestricted; source priority and later author list checked in parents. This proof sharpens the earlier universal bipartite side-size result to bounded patterns and proves the missing sharp order for at-most-edge worst-case linearity; no exact high-density complement upper claim. No external review, publication or first-priority assertion.

## 1. Theorems

Let G range over n-vertex simple graphs with at most m edges, 0≤m≤binom(n,2). Closed linearity lin is as source Definition2, one selected interval (possibly empty) in each common order per vertex, union its closed neighborhood. Let U=min(n,1+sqrt(m)). Then uniformly in n,m,

 max_{|V|=n,|E|≤m} lin(G) = Θ(1+U/log(U+2)).

In fact for exactly m edges with m≤binom(n,2)/2 the same sharp order holds. (At most m is the main budget answer.) Open version likewise away from zero-neighborhood endpoint, or use 1+lin_o; source inequalities lin−1≤lin_o≤2lin suffice together with direct hard examples. No claim of matching upper for exact dense m>binom(n,2)/2 in terms of missing-edge count. Combining this theorem with earlier sharp contiguity and ratio answers all three worst-case **at-most-edge-budget** questions, and contiguity/ratio for every exact density.

Main combinatorial lemma: for an r-element ground set, for every 1≤D≤r, there is a common collection of
 O(1 + D log(er/D)/log(r+2))
partitions such that every subset of cardinality at most D is union of at most one block per partition. Each subset chooses its own blocks, empty permissible. Absolute constant uniform in r,D. For D=r this recovers previous all-subsets result; the stronger degree dependence is essential. No symmetry or graph needed here.

## 2. Degree-sensitive partitions: rigorous simultaneous construction

Fix r sufficiently large and integer 1≤D≤r. Write L=log r, A=log(er/D)≥1. If D≤r^{7/8}, take D singleton partitions, which can express every such subset, because A≥L/8 and D A/log(r+2)≥cD. Small r also absorbed by constants. Thus consider D>r^{7/8}. Let
 b=ceil(D A/L),
and take thresholds m_j=ceil(D/2^j), j=0,...,J, where J is the smallest nonnegative integer with m_J≤b. Since b≥D/L and A≤1+L/8, for large r we have 1≤J≤C log L, m_J≥b/2 (by minimality), and m_J≤b. For phase j=0,...,J−1 set
 ℓ_j=floor(L/(4 log(3r/m_{j+1}))),
 T_j=2 ceil(m_j/ℓ_j)+2.

The denominator log(3r/m_{j+1})≤log(6rL/D)≤L/8+log(6L)≤L/6 for all large r. Hence ℓ_j≥1 and floor loses at most factor2:
 ℓ_j≥L/(8 log(3r/m_{j+1})), ℓ_j≤L.
Also log(3r/m_{j+1})≤log(3r/D)+(j+1) log2 ≤ C(A+j+1). For each phase choose T_j independent uniform permutations of the ground set, partition each into blocks of consecutive length ℓ_j and possible shorter last block. All partitions independent, lengths fixed deterministically by r,D and phase. They do not depend on the particular subset A' to be represented.

For one fixed A' with |A'|≤D, carry its remaining uncovered subset U. Assuming earlier phases succeeded, phase j starts |U|≤m_j. If already |U|≤m_{j+1}, assign empty choices for rest of phase; otherwise try each fresh partition and remove one full block contained in U, choosing first available in permutation order. If none, record a failure. During any active trial u=|U|>m_{j+1}≥D/(2L). Expose first q=floor(u/(4ℓ_j)) chunks of length ℓ_j. Before each chunk ≤u/4 selected vertices could have been exposed; throughout current successful-prefix positions another ≤ℓ_j≤u/4 could be used. Therefore conditional probability all ℓ_j positions lie in U is at least (u/(3r))^ℓ_j ≥ (m_{j+1}/(3r))^ℓ_j ≥ r^{−1/4}, by the length definition. This holds even after conditioning on all earlier exposed values, and also their failure events by averaging. As q≥u/(8ℓ_j)≥D/(16 L²)>r^{7/8}/(16 L²), the conditional whole-trial failure probability is at most

 η=exp(−r^{5/8}/(16 L²)).

Crucially U is determined by earlier partitions and deterministic choices, and fresh permutation independent of that history. There is no false independence assumption among different A' or within one trial’s chunks.

On an unsuccessful phase, it cannot have had ceil(m_j/ℓ_j)+1 successful trials, because removals are disjoint and initial size≤m_j. Thus at least T_j/2 failures occurred. Define failure false after phase target reached, apply successive conditioning to any fixed collection of failures, and union over collections to obtain phase bound ≤2^{T_j} η^{T_j/2}. This conditional bound holds uniformly for all past histories satisfying initial phase size. Also T_j≥D/(C L²)>r^{7/8}/(C L²), hence for large r
 2^{T_j} η^{T_j/2} ≤ exp(−c r^{3/2}/L^4).
First failed phase union for one given A', then union over all at most 2^r such subsets, gives total failure probability at most
 2^r J exp(−c r^{3/2}/L^4) = o(1).
So a fixed partition family exists that works for every A' simultaneously. Finally add m_J singleton partitions to cover all leftovers, at most b. Choices always subsets of A' and union exactly A'.

Count partition number:
 Σ_{j<J} T_j + m_J
 ≤ C Σ_{j<J} ((D 2^{−j}+1)(A+j+1)/L +1) + b
 ≤ C' D A/L + O((J A+J²)/L +J)+b
 = O(1+D A/log(r+2)).
Here geometric weighted series bounded because A≥1; J=O(log L) overhead negligible in D>r^{7/8}. This proves the lemma uniformly. For D>r simply replace D by r because cardinality cannot exceed r; for r=0 no partitions needed. The lemma is constructive randomized and verifiable in polynomial time on any specified finite family of actual patterns, regardless of all-pattern guarantee.

## 3. Convert the lemma into actual line models

Two operations are needed; we spell out both to preserve shared orders.

(A) Given arbitrary graph on r vertices with maximum degree≤D, regard its open neighborhoods as subsets of this r-set. For each common partition order all r vertices block by block. For a row choose its assigned block as one interval of this order. All graph rows use the same partition-based order; union equals exact open neighborhood. This gives open lin≤bound. No need to model transpose separately: each actual row already covered by the same family. Empty choices allowed.

(B) Given bipartite graph X,Y with |X|=r and every vertex y∈Y has degree≤D, represent its pattern N(y)⊆X by blocks of the common partitions of X. For i-th shared order put all X first grouped by i-th partition, then all Y grouped by their *chosen* block (or empty choice group). Row y chooses its corresponding single block in X. Row x chooses the group in Y assigned to the unique i-th block containing x (or empty). Membership equivalence holds because selected blocks union N(y). Hence every edge on BOTH sides covered exactly, with one shared interval per order per row. The number of Y vertices irrelevant. If such graph is on only part of larger vertex set, append outside vertices arbitrarily after these two groups in each order and use empty intervals for outside rows, preserving every interval. Similarly extend (A). This is the precise mechanism; merely encoding the low-side rows with distinct orders would not suffice.

For more compact notation define f(r,D)=0 if r=0 or D=0, otherwise with d'=min(r,D),
 f(r,D)=1+d' log(er/d')/log(r+2).
There is a universal constant K so both models require at most K f(r,D) orders, from §2. Trivial alternatives use D singleton partitions (where D integer), or O(r/log(r+2)) from all-pattern case; we may choose whichever sharper. Empty graph needs no open intervals, and one global order with singleton per vertex converts any open representation to closed.

## 4. Degree buckets and uniform edge-budget sum

Consider a simple graph with at most m edges, with m large (bounded m trivial). Group nonisolated vertices into disjoint degree classes V_j, j≥0, consisting of original graph degrees 2^j ≤ deg(v)<2^{j+1}; write D_j=2^{j+1}. All such degrees≤m, so finite range j≤⌊log_2 m⌋. Isolates handled by final singleton order. Let H_j be union of classes with index>j. Then every vertex in V_j∪H_j has degree≥D_j/2. Since total degree≤2m,
 |V_j|, |H_j| ≤ |V_j∪H_j| ≤ 4m/D_j = R_j.

Every edge has both ends in a single bucket or joins two distinct buckets. Assign it to its lower-index bucket; thus layer j consists of internal graph on V_j and bipartite cross graph V_j,H_j. Internal max degree≤D_j and each vertex of V_j has at most D_j neighbors in H_j (actual internal and cross degrees bounded by original degree). The two operations in §3 encode these two edge subsets separately in at most
 K [ f(|V_j|,D_j)+f(|H_j|,D_j) ]
shared orders. Append outside vertices to each order. Concatenate all lists of orders over j and both subgraphs: every row now has one interval per order and its union is exactly the whole original graph's open neighborhood, because union of assigned edge subsets is all edges and none others. Add one global arbitrary order with a singleton per row for diagonal. This proves closed lin≤1+sum of bounds. Empty classes/layers skipped or count O(log m) constant terms, immaterial.

We show sum O(sqrt(m)/log m). Each addend has r≤R_j and can use minimum with trivial D_j and all-pattern bound O(1+r/log(r+2)). Below use absolute constants independent of j.

**Small D_j ≤ m^{1/4}:** trivial D_j bound. Sum over dyadic D_j≤m^{1/4} is O(m^{1/4}), negligible versus sqrt(m)/log m.

**Intermediate m^{1/4}<D_j≤sqrt(m):** R_j=4m/D_j≥4D_j. If r<D_j, using all-pattern bound O(1+r/log(r+2)) gives O(1+D_j/log(D_j+2)), because t/log(t+2) increasing for t≥0 (its derivative has numerator log(t+2)−t/(t+2)>0). If r≥D_j, use f(r,D_j) and log(r+2)≥log D_j>(log m)/4; numerator D_j log(er/D_j)≤D_j log(4e m/D_j²). Both cases give
 O(1 + D_j log(4e m/D_j²)/log m).
Dyadic values below sqrt(m) can be enumerated D_j=D_* 2^{−k}, where D_* is largest power of two ≤sqrt(m), D_*∈(sqrt(m)/2,sqrt(m)]. Then log(4e m/D_j²)≤C(k+1), so sum
 ≤ O(log m) + C sqrt(m)/log m Σ_{k≥0} 2^{−k}(k+1)
 = O(sqrt(m)/log m).

**Large D_j>sqrt(m):** all-pattern upper O(1+R_j/log(R_j+2)) by monotonicity. The R_j values are dyadic decreasing once D_j crosses sqrt(m), maximum O(sqrt(m)). For R_j≥m^{1/4} each contribution O(1+R_j/log m), geometric sum O(log m + sqrt(m)/log m). For R_j<m^{1/4}, trivial r≤R_j bound, sum O(m^{1/4}) because R_j geometric. R_j upper continues down to O(1), so endpoints cause no problem. Add all ranges and both subgraphs per layer; O(log m) constants negligible. Therefore
 lin(G) ≤ C (1+sqrt(m)/log(m+2)).
Separately original main theorem gives lin(G)≤C'(1+n/log(n+2)), hence desired upper O(1+U/log(U+2)) by taking minimum (log(m+2) asymptotically comparable to log(2+sqrt(m))). Exact sparse-edge regime upper follows as a subset of at-most m. No upper for exact dense complement in terms of missing edges is inferred.

## 5. Matching lower and exact sparse density

For at-most m, pick k=max(1,floor(c min(n,1+sqrt(m)))) for small absolute c (say 1/8), then k≤n, binom(k,2)≤m for m≥1, and k proportional to U if U large. Among k-vertex graphs one has lin≥c' k/log(k+2) by parent's counting lower; can choose a uniformly random graph with this property with probability 1−exp(−c''k²), by exactly the same model count. Use as induced component H and pad isolates up to n. It has ≤m edges and lin(G)≥lin(H) by restriction. Bounded U handled by lin≥1. This proves sharp lower.

For exactly m≤binom(n,2)/2 take the same H with k≤n/4 when n large (small c), its e≤m. Fill the remaining n−k≥3n/4 vertices disjointly with a graph of exactly m−e edges, which fits since binom(n−k,2)>binom(n,2)/2 for large n (and small endpoints absorbed by constants). Explicit threshold filler clique maximal with binomial size ≤m−e, one extra vertex of desired partial degree, remaining isolates, as previous companion. This preserves H induced and lower linearity. Upper already known for any at-most m. 

For large exact dense m one can analogously embed complement of a hard core with size based on missing-edge budget s, since uniform G(k,1/2) is distributionally complement invariant; lower transfers by induced restriction after complementing the sparse filler union. But arbitrary co-sparse graph can have different linearity than its sparse complement, and the sharp missing-edge upper is not proved here. Avoid describing exact high dense worst-case linearity as solved.

Source interpretation: with m edges and unrestricted n, worst-case line order is sqrt(m)/log m (unless n smaller), and explicit encoding size O(n sqrt(m) log n/log m) follows, but comparison to adjacency lists O((n+m)log n) depends on parameter regime and the maximum does not imply a lower bound for every graph. We do not assert uniform sub-adjacency-list worst-case bits for all sparse m. We establish sharp worst-case linearity of all at-most-edge graph families, completing the three sharp edge-budget orders with preceding companion. No exact constants, no optimum recognition algorithm. Independent review requested especially small D, growing r, phase all-pattern probability, dyadic bucket model and upper summation.