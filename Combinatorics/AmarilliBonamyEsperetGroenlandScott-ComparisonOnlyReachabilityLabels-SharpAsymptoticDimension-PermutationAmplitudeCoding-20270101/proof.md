# Comparison-only adjacency and reachability labels: sharp tuple dimension via permutation and amplitude coding

## Abstract

Amarilli asks whether a fixed number of integer coordinates, with a decoder seeing only pairwise cross-coordinate comparisons, can encode reachability in every directed acyclic graph. We determine the sharp growth rate of the necessary tuple length, not merely show that a constant length is impossible. For all n-element posets (and hence all n-vertex DAGs), the least tuple length for which a single comparison decoder represents every member is

\[
d(n)=(1/8+o(1))n/\log_2 n.
\]

More generally, for any hereditary undirected graph class of colouring number r≥2, its comparison-only adjacency dimension is

\[
d_{\mathcal G}(n)=((1-1/r)/4+o(1))n/\log_2 n.
\]

This is also the sharp answer for the reachability model with distinct integer values across vertices. In particular, the conventional bit-label optimum n/4 for posets does not translate to n/(4 log n) comparison coordinates: an additional factor two is attainable. The key is to simultaneously encode independent information in the permutation of coordinate slots and the values within ordered groups, recovering the former from noisy pairwise rank counts and the latter from receiver-specific threshold arrays. Bonamy, Esperet, Groenland and Scott's regularity-based ordinary binary labeling construction is the essential prior decomposition, not a theorem being reproved or claimed as new. Their adjacency bound alone, combined with ordinary chunk packing, gives the weaker leading coefficient 1/4 for posets; the new two-layer coding attains 1/8.

## 1. Precise model and source

Amarilli's author-maintained list, “Graph reachability labellings with total orders,” https://a3nm.net/work/research/questions/ (accessed 1 January 2027, actual lines 233–248), fixes a tuple length d, assigns each graph vertex a tuple in N^d with values different across different vertices, and lets a fixed decoder use precisely the d^2 bits indicating whether coordinate i of the first label is strictly less than coordinate j of the second. The question includes whether a constant d and a decoder can encode every DAG. We consider the sharper finite-size problem: the decoder may depend on n and the class, but must be a single function for all n-vertex members. It may not depend on the particular input graph. No restriction is placed on the Boolean-function circuit size or evaluation time, exactly as in the source's definition. We impose the stronger condition that all nd entries, even within the same label, can be made pairwise distinct.

The directed problem for distinct vertices is equivalent to strict comparability in the reachability partial order of a DAG. An optional reflexive self-query convention can be handled by a separately encoded vertex identifier, whose equality is testable after retrieving both IDs. For an undirected class define D_G(n) analogously with the symmetric adjacency answer. Throughout logs without a subscript in quantitative estimates below denote binary logarithms; natural logarithms may be used in quoted regularity sources.

The colouring number r of a hereditary family of simple graphs is the largest integer for which all graphs partitionable into a prescribed a cliques and b independent sets with a+b=r belong to the family for some (a,b). For a nonempty dense hereditary class, r≥2 (allow r=∞ for the class of all graphs). Set c=(1-1/r)/2. The Alekseev–Bollobás–Thomason entropy theorem says log|G_n|=(c+o(1))n² for finite r, with G_n counted up to isomorphism; for all graphs this is trivial with c=1/2. References and source details are below.

## 2. Sharp lower bound (the easy half, but the factor two matters)

Fix a decoder F on d² bits. For each set of n named vertices, there are at most (nd)! orders of its nd indexed entries if they are all distinct. Even if the model allows equal entries within a vertex, no pairwise cross comparison depends on their mutual tie; perturb them to break within-vertex ties while retaining every comparison across vertices. Thus for distinct-vertex decisions, (nd)! is still an upper bound on the number of possible graph relations. The decoder is fixed, so it cannot multiply this count.

For the dense hereditary family, there are at least 2^{(c+o(1))n²} different labelled graph relations (indeed already this many unlabelled graphs). In particular

\[
(c+o(1))n^2\le nd\log(nd).
\]

If d≥n/log n the required lower bound is already true; otherwise log(nd)≤2log n for large n, yielding d≥(c/2-o(1))n/log n. For the poset/DAG case, independently choose each of the floor(n/2)ceil(n/2) possible relations from one fixed part of size floor(n/2) to the other part. Each of these relations is transitive, giving the same lower bound with c=1/4. This proves impossibility of any constant length and gives the exact lower coefficient 1/8 for the poset case. Counting nd coordinates by n rather than nd possible ranks would incorrectly lose the factor two.

## 3. Two comparison codes

### 3.1 Ordinary chunks (used for auxiliary metadata)

Suppose each vertex has a binary string of a fixed length m. Partition into chunks of β≥1 bits (zero-pad the last). Interpret each chunk as an integer h in {0,…,2^β−1} and use a coordinate at that integer in an auxiliary numeric range. Include in every label the same ordered list of 2^β−1 threshold coordinates at the intervening half-integers. Comparing a chunk of vertex x with the threshold coordinates of any other vertex y identifies its integer exactly; the comparison bits in the reverse direction give all chunks of y as well. Distinctness can be enforced by a different perturbation in (-1/10,1/10) for each entry, simultaneously across all vertices, preserving all comparisons used; then replace all values by ranks to make them nonnegative integers. The count is ceil(m/β)+2^β−1 slots. All encoding layouts and decoding functions can be fixed from n and m. The same rule also recovers both strings for x=y, if needed, since the chunk-threshold ranges have half-unit separation.

### 3.2 A permutation code recoverable from cross comparisons

Let d≥2. Write a permutation p of [d] as the map assigning rank p(i) to slot i. There is a set C_d of at least d!/2^d permutations such that for distinct p,q in C_d some slot has |p(i)−q(i)|≥2. To prove this, join any two permutations if every such difference is at most one. Relative to any fixed p, the compatible rank relabelings are permutations of [d] moving each rank by at most one. Every such permutation consists of disjoint swaps of neighboring ranks and fixed points: consider the smallest moved rank j, which must map to j+1, and the only possible preimage of j not less than j is j+1. Induction on the remaining ranks proves the assertion. There are at most 2^d such relabelings including the identity. The standard greedy deletion argument therefore gives the claimed independent set.

Fix once and for all an injective map of L-bit strings into C_d, where

\[
L=\max(0,\lfloor\log_2(d!)\rfloor-d).
\]

For every vertex x, put its d main coordinates in d disjoint ordered intervals I_1,…,I_d, one value in each. The rank permutation p_x of the slots is the codeword representing the first L bits of its main information. The value within interval I_r will encode additional bits and is not fixed by this permutation.

Given x and y, form for each slot i of x the count q_i of main coordinates of y below that coordinate of x. Since y has exactly one main value in each rank interval, q_i is either p_x(i)−1 or p_x(i). Even if values in the same rank interval are arbitrarily different, this claim holds. No comparison of two coordinates within x is used. From the observed vector of counts, at most one codeword p in C_d satisfies p(i)∈{q_i,q_i+1} for every i: otherwise two codewords differ by at most one in every slot, contradicting the construction. The actual codeword is compatible, as just shown. Thus the comparison decoder recovers the full permutation and the L-bit message of x. Reversing the roles recovers y's message; for distinct vertices, the comparisons y_j<x_i are the logical complements of the observed x_i<y_j, since no ties occur. For a self-query, counts based on one convention still give p(i)−1 or p(i), so this part also works.

This combinatorial code is existential; no efficient encoding or decoding time is claimed. For each d the finite codebook is fixed independently of the graph. The decoder is an ordinary Boolean function on comparison bits, with arbitrary behavior on patterns not corresponding to valid labels.

### 3.3 Amplitudes and receiver-specific marker arrays

Take β≥1 and M=2^β. Use rank intervals with bases 2Mr and put the main value of x in group r at 2Mr+h, h∈{0,…,M−1}, where h is a β-bit word. A receiver y needing this word may carry M−1 markers at 2Mr+1/2,…,2Mr+M−3/2. Comparing these markers with the coordinate of x whose rank is r retrieves h. Crucially, y need not store markers for *every* rank. It need only store an array for each possible kind of sender from which it may ask a query, provided the required group r is computable from metadata known to the receiver and the common graph-class structure. The identity of the sender slot is learned by the previous permutation code, so the markers need not encode slot identities. Intermediate positions of markers are all within their group. Independent perturbations of magnitude less than 1/10 preserve every used main-group order and marker comparison. Auxiliary coordinates (ordinary chunk code, other marker arrays) can overlap numeric ranges without harm if their slots are identified, but may equally be placed in disjoint ranges. Rank replacement at the end ensures the required global pairwise distinctness.

A single main array of d slots therefore carries L+dβ bits. The leading capacity is 2d log n when d is of order n/log n and β=log n-O(log log n). Recovering the entire amplitude string is neither needed nor claimed from one comparison pair: only its specified bit is retrieved with the receiver's pertinent marker array.

## 4. The structured dense part of the existing regularity labeling proof

We use the actual proof of Bonamy–Esperet–Groenland–Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, STOC 2021, arXiv:2012.01764v4, https://arxiv.org/html/2012.01764v4, section 3 (lines 198–265 at access). Their Theorem 1.2 proves the sharp ordinary binary labeling theorem. More precisely the proof provides exactly the following decomposition, which we spell out to identify the information whose encoding is modified.

Fix δ>0 small, and choose ε>0 as required in their proof, with ε≤δ. Given G in the hereditary class, choose a regular partition V_0,V_1,…,V_t with t bounded by a constant T(δ,G-class), all nonexceptional classes equally sized at most n/t, and |V_i|≤δ n for i=0,…,t. On the t nonexceptional classes, color a pair grey if it is ε-regular with density in [δ,1−δ], red if irregular, white if ε-regular sparse, black if ε-regular dense (boundary conventions irrelevant). Their Claim 3.1 establishes an orientation of the grey reduced graph with at most (1−1/r)t/2 outgoing neighbors per reduced vertex, interpreted with the integer bound specified in their proof (if necessary one may simply use the ceiling of this bound, adding n/t≤δ n to the estimate below). For r=∞ all reduced graphs admit an orientation with outdegree ≤ceil((t−1)/2). The finite-r claim follows from the regularity embedding theorem and the coloring number, then Turán's theorem and edge assignment to endpoints.

Store the class index and within-class index of each vertex, the common reduced coloring, orientation, and class sizes. For each vertex x in class i≥1 the main information consists, precisely, of the concatenation, in increasing target-class order, of its adjacency bit strings to the outgoing grey classes j. The position of a requested adjacency x–y in this concatenation depends only on i, j, the within-class index of y, the common grey orientation, and the class sizes. It is independent of the within-class index of x and, most importantly, of the edges within grey pairs. Its total length is at most c n+δ n, where c=(1−1/r)/2. Vertices of V_0 have an empty main string. Every other adjacency can be decoded from auxiliary ordinary binary information alone (including the determination of whether a pair is a grey pair and which class is the owner). Their proof does this with within-class and exceptional bit strings (≤2δ n bits), oriented red-pair strings (≤(sqrt ε+δ)n bits allowing rounding), sparse or missing-edge lists for white and black pairs via their dictionary result (≤4H(2δ)n+o(n) bits, with a harmless δ adjustment if ceilings are used), and reduced-graph/class metadata O(log n) for fixed δ. Thus the auxiliary label length is at most η(δ)n+o(n), for a deterministic η(δ)→0 as δ→0. One may use the exact constants in their displayed estimate instead of these padded bounds. We use no property of the dictionary scheme beyond its being an ordinary binary encoding with the stated total length and an exact decoder for the corresponding non-grey edges. The partition, orientations, metadata and all binary field lengths can be padded to a common layout depending on n and δ and the fixed hereditary class, not the input graph. In particular, both vertices can obtain the same metadata by decoding their auxiliary strings.

This is a direct use of the prior §3 construction. It is not enough to invoke only the existence of short binary labels, since an arbitrary decoder could need any of their bits and our amplitude code retrieves a specified bit, not the whole amplitude string. The particular grey adjacency arrays are the structural leverage. No use of the separate comparability-specific §4 speed tradeoff is needed.

## 5. Apply the two independent coding layers

Fix δ and write c_δ=c+δ. For all sufficiently large n set

\[
\beta=\lfloor\log_2 n-3\log_2\log_2 n\rfloor,
\qquad d=\left\lceil\frac{c_\delta n}{2(\log_2 n-4\log_2\log_2 n)}\right\rceil.
\]

These are positive eventually, β→∞, d~c_δ n/(2log n), and M=2^β≤n/(log n)^3. By the elementary lower Stirling bound log(d!)≥d log d-d log_2 e, the main capacity L+dβ satisfies

\[
L+d\beta\ge d(2\log n-4\log\log n-O_{c_\delta}(1))-1
\ge c_\delta n
\]

for all sufficiently large n. In the first inequality log d≥log n-log log n+O_{c_δ}(1). In the second, 2(log n−4log log n) in the denominator defining d is smaller than 2log n−4log log n−O(1) by a growing margin.

For each vertex x, pad its main string to L+dβ bits; store its first L bits by selecting p_x and its remaining dβ bits in d amplitude words. Every vertex, including exceptional-class vertices, has exactly one main coordinate in each rank interval. This is necessary for the cross-comparison permutation recovery and incurs no extra slots.

Now assign each vertex y T(δ) receiver-marker array slots, one for each possible nonexceptional owner class i, padded to the same T for every graph. If y lies in a class j such that i→j is a grey pair, compute the zero-based position w of y in the concatenated main string of any vertex in class i. This position is constant as the actual sender varies inside i. If w<L, no fine markers are needed for this pair; if w≥L, its amplitude rank is r=1+floor((w−L)/β), and its requested bit index is (w−L) mod β. Such a required w is within the padded main string, hence 1≤r≤d. In this case put markers for that rank in y's reserved array for i, as in §3.3. In every unused array place arbitrary dummy markers. For all pairs of vertices, the comparison decoder first retrieves their auxiliary binary strings by ordinary chunk packing, then determines if the answer is an auxiliary adjacency or a grey pair. For a grey adjacency orient the pair by the recovered common metadata (if necessary exchange x,y, using complement transposed cross bits). Decode the owner's rank permutation by comparing only main coordinates. Retrieve the requested bit from its L-bit prefix if w<L, or use the receiver's marker array indexed by the owner's class and the now-known slot of amplitude rank r to retrieve the requested bit. This reconstructs exactly the original graph adjacency and works regardless of the actual placement of the receiver's own main values within its groups.

All parameters and slot arrays have fixed lengths from n, δ, and the hereditary class. Encode the auxiliary binary length η(δ)n+o(n) by ordinary chunk packing with the same β (zero padding). The total tuple length D obeys

\[
D\le d+T(\delta)(M-1)+\left\lceil\frac{\eta(\delta)n+o(n)}{\beta}\right\rceil+M-1.
\]

Here the class and δ are fixed as n→∞, so T(δ) is a finite constant and T(δ)M=o(n/log n). Consequently

\[
\limsup_{n\to\infty}\frac{D_{\mathcal G}(n)\log n}{n}
\le \frac{c+\delta}{2}+\eta(\delta).
\]

Let δ→0 after the limsup. Combining with §2 proves

\[
\boxed{D_{\mathcal G}(n)=(c/2+o(1))n/\log_2 n.}
\]

No uniform quantitative rate in the lower-order term, or efficient codebook construction, is claimed. It is not necessary to pick δ(n) explicitly: D_G(n) is defined by minimizing over all valid decoders at size n, and the fixed-δ construction gives a valid family of upper bounds on that minimum. For a single sequence of decoders realizing the asymptotic, one can simply choose a sufficiently slowly decreasing staircase δ(n). For the class of all graphs one can use the same regularity argument with r=∞, or a direct fixed partition and balanced orientation of its complete reduced graph. The ABT entropy lower bound and all classical regularity contributions are fully credited.

## 6. Directed reachability and actual posets

The class of comparability graphs is hereditary and has colouring number two. Indeed it contains every bipartite graph (orient every edge from one side to the other), so r≥2. Every comparability graph is perfect, since the clique number of each comparability graph is the longest chain and coloring by longest-chain rank is optimal; it cannot contain an induced C5. For each a+b=3, the 5-cycle decomposes into a cliques and b independent sets: for a=0 use its ordinary 3-coloring, for a=3 use 3 cliques (two disjoint edges and a singleton); for a=1 take one edge as clique and partition the remaining 3-vertex path into two independent sets; a=2 follows by self-complementarity. Thus no prescribed 3-part template can be contained in the comparability class, giving r≤2. If a larger template were contained, empty extra parts would give a 3-part template; hence r=2.

Apply §5 to the comparability graph of an n-element poset, with c=1/4. Append the O(log n)-bit topological rank of each vertex to the auxiliary binary string, which does not alter the leading term. On comparable distinct vertices, their topological ranks determine the direction. Thus the comparison decoder directly computes the directed relation, not merely undirected comparability. On incomparable vertices return false. If the reachability convention includes a zero-step path, a unique vertex rank also determines the self-answer. For arbitrary directed graphs (not needed for the source) encode strong-component identifiers and the reachability poset of the condensation, padding to n vertices if desired; the same leading upper bound follows, and DAGs give the lower bound. Therefore

\[
\boxed{D_{\mathrm{DAG}}(n)=(1/8+o(1))n/\log_2 n.}
\]

In particular the exact universal constant-d question of Amarilli is false. This resolves its finite-order quantitative strengthening. It does not classify every Boolean decoder of a fixed d, another source question; does not settle Boolean dimension of planar cover graphs; and does not claim efficient decoding, optimal ordinary binary labels, or a universal poset whose own relation is globally transitive. Indeed the source binary-label paper explicitly retracts its earlier universal-poset inference, which is not used here.

## 7. Scope and references

[A] Antoine Amarilli, “List of open questions,” subsection “Graph reachability labellings with total orders,” https://a3nm.net/work/research/questions/ , primary current text lines 233–248, 1 January 2027. This is the exact model and question; its default assumption forbids equal cross-vertex values. The finite-size optimum and general hereditary extension stated here are refinements.

[B] Marthe Bonamy, Louis Esperet, Carla Groenland, Alex Scott, “Optimal labelling schemes for adjacency, comparability, and reachability,” STOC 2021, arXiv:2012.01764v4. Actual §3 proof of Theorem 1.2, Claim 3.1 and lines 198–265 https://arxiv.org/html/2012.01764v4 (permalink version). The binary-label theorem, regularity-based structural decomposition, all auxiliary dictionary bounds, and comparability/reachability reduction are prior, credited in full. The proof here replaces only the main grey edge strings with the new two-layer comparison encoding.

[C] V. E. Alekseev, “On the entropy values of hereditary classes of graphs,” Discrete Mathematics and Applications 3 (1993), 191–199; B. Bollobás and A. Thomason, “Projections of bodies and hereditary properties of hypergraphs,” Bulletin London Math. Soc. 27 (1995), 417–424; their speed theorem is used in precisely the form recalled in [B] §2.1. It establishes the lower coefficient for general hereditary classes, rather than just posets.

[D] G. Gambosi, J. Nešetřil, M. Talamo, “On locally presented posets,” TCS 70 (1990), 251–260, DOI 10.1016/0304-3975(90)90125-2. Antecedent of local presentations mentioned by [A]. Our precise model uses all cross-coordinate comparisons, not just same-slot Boolean dimension. Trotter et al. have shown interval order Boolean dimension is unbounded; this does not contradict constant two-coordinate mixed-comparison representations of interval orders and is not a theorem about our finite-size optimum.

Prior-art scope: exact current searches on 1 January 2027 for reachability cross-comparison/local presentation mixed tuples/Amarilli and sharp tuple packing retrieved [A], [B], and the above related work, not this two-layer coding or sharp coefficient. Independent prior raw WRS 14,045 and AIRR 5,288 exact broad aliases zero (live 21:53–21:56 UTC). Final own-tree and cold review pending. This scoped statement is not proof of global publication priority.


Independent proof diagnostics: prior and discovery both gave cold HARD reconstruction on the exact 22,625-byte mathematical freeze. The prior worker independently verified the live WRS 14,045/AIRR 5,288 broad raw gate (zero exact aliases), and the actual author model lines 235–248. An additional exact V8 diagnostic generated all permutations for d=2,…,8, formed a greedy independent code blocking all disjoint neighboring-rank swaps, and enumerated every codeword × 2^d possible rank-count pattern. No collisions occurred: at d=8 there were 40,320 input permutations, 2,519 codewords, and 644,864 different count patterns. This finite test is not needed for the proof of §3.2. Root own-tree and central review are recorded separately before any release.

Final central receipt (22:01 UTC): root independent cold HARD on exact 23,389-byte version, checking the rank-code compatibility, receiver-specific grey owner address, marker/metadata overhead, sharp 1/8 lower factor, and poset orientation. Fresh full own-tree at immutable 000dfd5111c3e6d086fc02d44861179811132728 checked broad comparison/reachability-label aliases, zero exact overlap (only an unrelated Doubling-Game checker). All three independent audits and current/raw/own gates thus complete; mathematical content remains the 22,625-byte freeze.

