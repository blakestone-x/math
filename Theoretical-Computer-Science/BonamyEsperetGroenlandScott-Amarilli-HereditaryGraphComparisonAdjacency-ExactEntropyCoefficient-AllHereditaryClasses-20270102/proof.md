# Optimal universal comparison-only adjacency labels for every hereditary graph class

2 January 2027. Consequence of the dual-channel prefix-XOR theorem. **Priority correction:** the January 1 amplitude-marker manuscript [AM] already proved the exact leading coefficient for undirected hereditary classes with r≥2 (including all graphs). This is an alternative proof of that result, plus the zero-entropy case and the all-digraph adjacency coefficient. No first-priority claim for the previously proved hereditary coefficient.

## Abstract

For an infinite hereditary class of finite simple graphs of colouring number (r), we prove that the shortest universal comparison-only adjacency labels have length
\[
\left(\frac{1-1/r}{4}+o(1)\right)\frac{n}{\log_2n}.
\]
Here the decoder is fixed for the class and order (n), receives only the matrix of strict cross-coordinate comparisons of two integer tuples, and all coordinate values can be distinct. This includes the all-graphs coefficient (1/4), bipartite, perfect and comparability class coefficient (1/8), and zero leading coefficient in all subquadratic-speed hereditary classes. Akin to the Bonamy–Esperet–Groenland–Scott theorem on ordinary bit labels, the result is governed exactly by the hereditary entropy. The prior [AM] attained this coefficient with receiver-specific amplitude-marker arrays. The present proof instead combines two distinct comparison channels of local permutation symbols and global prefix-XOR orders. We also prove the all-digraph adjacency coefficient (1/2), distinct from the reachability coefficient (1/8). The theorem concerns existence and no efficient decoding is asserted.

## 1. Model and exact statement

Given an (n)-vertex graph with vertex set ([n]), assign a length-(d) integer tuple (λ(v)) to every vertex. For a pair of distinct vertices (u,v), define its comparison matrix
\[
M(u,v)_{ij}=\mathbf1_{\{\lambda_i(u)<\lambda_j(v)\}}.
\]
A universal decoder \(D_{n,\mathcal G}:\{0,1\}^{d\times d}\to\{0,1\}\) must determine whether (uv) is an edge, from this matrix alone, for every graph of order (n) in the class (𝒢). The decoder may depend on (n,𝒢), not on the specific graph or its labels. For distinct vertices, coordinate values must not tie; our construction gives (nd) pairwise distinct integers. Define (A_{𝒢}(n)) as the least possible length (d≥1). Similarly let \(A_{\rm dir}(n)\) be the universal adjacency length of all simple digraphs on (n) vertices, allowing both arcs on each pair but no loops. Reachability is not the query here.

A hereditary graph class is isomorphism-closed and closed under induced subgraphs. Assume it contains graphs of arbitrarily large order, so it contains some graph of every order. Write (ℋ(a,b)) for graphs whose vertex set partitions into (a) cliques and (b) independent sets, with empty parts allowed. Its colouring number is
\[
r=\sup\{a+b:\mathcal H(a,b)\subseteq\mathcal G\}.
\]
By Ramsey's theorem and heredity, (r≥1): if neither arbitrarily large cliques nor arbitrarily large independent sets occur, the order is bounded. If (r=∞), then (𝒢) is all graphs, since for every order (m) one can partition any (m)-vertex graph into the singleton parts of a suitable (ℋ(a,b)) with (a+b≥m). We set (1/∞=0).

**Theorem.** For any such hereditary class,
\[
\boxed{A_{\mathcal G}(n)=\left(\frac{1-1/r}{4}+o(1)\right)\frac{n}{\log_2n}.}\tag{1}
\]
For (r=1) this means (A_{𝒢}(n)=o(n/log₂ n)), not a sharper equivalence at its natural smaller scale. For all simple digraphs,
\[
\boxed{A_{\rm dir}(n)=(1/2+o(1))\frac{n}{\log_2n}.}\tag{2}
\]
The decoder for the undirected case can be symmetric on all valid comparison matrices. Nothing here concerns the equality-allowed historical local-presentation model, graph-specific decoders, or efficiency.

Both the colouring-number definition and the matching ordinary-bit theorem are explicitly prior work: [BEGS], arXiv:2012.01764v4, §2.1 Theorem 2.1 (Alekseev–Bollobás–Thomason) and Theorem 1.2. We will directly import its regularity consequence, Claim 3.1, which uses its Lemma 2.3 (Alon–Balogh–Bollobás–Morris). The alternative ingredient is conversion of their structural block organization into two independent channels via [P], not a claim to the ordinary bit-label, induced-universal graph, or [AM]'s exact earlier comparison coefficient.

All logarithms denoted (log₂) below are binary.

## 2. Counting lower bound

When a length (d) decoder is fixed, at most ((nd)!) different labeled adjacency tables can be represented: arrange the (nd) scalar positions in total order, which determines all cross comparisons. If same-vertex coordinates tie, refine those ties arbitrarily, preserving all comparisons between distinct vertices. Thus even the weaker requirement of no intervertex ties has this counting bound.

For (r≥2), the Alekseev–Bollobás–Thomason entropy theorem [BEGS, Theorem 2.1] gives
\[
\log_2|\mathcal G_n|=(1-1/r+o(1))n^2/2,
\]
for unlabelled graphs, and the corresponding labeled number differs by at most a factor (n!). In particular the same exponent applies to labeled graphs on ([n]). The elementary lower bound also follows directly by taking balanced (r) prescribed clique/independent-set blocks in an included (ℋ(a,b)) and independently choosing all between-block edges; for (r=∞) use all graphs. In the directed case there are exactly (2^{n(n-1)}) labeled digraphs. In both cases it is enough to consider (d≤n), because a greater value already exceeds the asserted lower bounds. The inequality
\[
\log_2((nd)!)\le nd\log_2(nd)\le2nd\log_2n,
\]
therefore proves the lower coefficient in (1) and (2); the (r=1) lower bound is simply nonnegativity. The following construction matches these coefficients.

## 3. Reusable comparison-packing theorem for block-owned relation bits

We recall two precisely stated results of [P], the separate universal reachability theorem. First, for every (d) there is a fixed code (𝒫_d) of at least (d!/2^d) distinct permutations of ([d]), such that assigning any codeword (c_v) to each vertex and any (d) global vertex orderings (π_ℓ) independently, the labels
\[
\lambda_i(v)=(n+1)c_v(i)+\pi_{c_v(i)}(v),
\]
allow the decoder to recover (c_u,c_v) and all the (d) bits \( \mathbf1_{\{\pi_\ell(u)<\pi_\ell(v)\}}\) from the comparison matrix. The rank permutations use values in ([n]). This is [P, Lemma 2], including its unique row/column tie recovery via avoidance of disjoint adjacent swaps. In particular the codeword channel stores
\[
\lfloor\log_2|\mathcal P_d|\rfloor\ge d\log_2d-O(d),\tag{3}
\]
arbitrary bits per vertex, independently of the global order channel, even if codewords are repeated. Second, there are (s(g)=(1+o(1))g/log₂g) permutations of a (g)-element set such that every subset is the symmetric difference of one prefix from each permutation ([P, sharp prefix-XOR lemma]). These two complete statements, with their proofs in [P], are imported here.

We prove the general block-packing consequence, including a schedule with arbitrary constant capacity. Let (0<c≤1/2), and let (η>0) be small and fixed. Suppose a family of binary pair relations on (n) vertices can be described as follows. There are an exceptional set (V_0) and (m) nonexceptional equal-size groups (V_i) of size (g); (m_min≤m≤M) for constants (m_min,M) independent of (n). Certain intergroup relation tables, each a single bit for every ordered pair consisting of one owner and one target vertex, are designated principal. Every principal table is owned by exactly one of its two groups, and the descriptor identifies the table for each query. Opposite directions may be separate principal tables, as for digraph adjacency, but there is at most one owned table from a particular owner group to a particular other group. The principal ownership directed graph has outdegree at most (2c m+1). All remaining relation bits can be decoded from a common vertex payload of length at most (α n+O(log n)), where (α) can be arbitrarily small by choice of fixed parameters. This payload also includes a unique vertex index, group index, within-group position, and the constant-size descriptor. The decoder is given no external graph-dependent data.

Split the owned outgoing principal tables at each group, as equally as possible, into first and second channels. Each group owns at most (c m+1) tables in either channel (the original outdegree is integer; its half rounded up is at most half its value plus 1/2). The first channel stores all outgoing first-channel rows directly in the local codeword, at cost ((cm+1)g≤cn+n/m_min) bits per vertex. Its descriptor tells where each row starts and which endpoint owns it.

We next schedule the second channel. Fix (ζ=η/8>0) (decrease (η) to be below (1/10) if needed). There is, for all sufficiently large (m), a partition of the second-channel arcs into
\[
R=\lceil(c+\zeta)m\rceil,\tag{4}
\]
rounds, each a disjoint collection of stars directed from distinct leaf groups toward their common center groups, where a leaf is the owner and the center is the target. Each owner is a leaf at most once per round, and no group is both leaf and center in the same round. A center may receive arbitrarily many leaf groups.

Here is an exact existence proof. Mark every group independently in each round with fixed probability (p=ζ/16); only marked groups can be centers, only unmarked groups can be leaves. With probability (1-exp(-Ω(m))) for each group the number of its marked rounds is at most (2pR), by the elementary Chernoff estimate. For large (m), (R≤m) (since (c≤1/2)), so the number of free rounds for any such proposed owner is at least
\[
R-2pR\ge cm+\tfrac78\zeta m.
\]
Conditional only on this owner's marks, every distinct target group independently has Bernoulli-(p) marks in the free rounds. Let (D≤cm+1) be the number of its second-channel targets. Assign every target to a distinct free round in which that target is marked. Hall failure implies there is a subset of (j) targets all of whose marked free rounds lie in a specified subset of at most (j-1) rounds; enlarge this subset to size (j-1). The conditional failure probability is at most
\[
\sum_{j=1}^D {D\choose j}{R'\choose j-1}(1-p)^{j(R'-j+1)}
 \le\sum_{j=1}^D m^{2j}\exp(-p\zeta mj/2)=\exp(-\Omega(m)),\tag{5}
\]
since (R'≤m) and (R'−D+1≥ζ m/2) for large (m). If (D=0) it is automatically successful. This conditional estimate is uniform in the owner marks satisfying the bound. A union bound over the (m) owners makes the probability of any failure less than one. No independence between owners' matching events is assumed. The selected marks and separate matchings give (4); reciprocal arcs cause no issue, because belonging to opposite roles in a given round is forbidden. The schedule and first/second-channel designation need only (O(M^3)) bits to record throughout the vertex payloads. This argument generalizes [P]'s schedule with fixed capacity (c=1/8).

For each round, reserve a block of (s(g)) global vertex permutations from the order channel. In a star, order its (g) target vertices in each such global permutation according to the chosen prefix-shattering permutation of ([g]). Every owner vertex has an arbitrary (g)-bit target row. Choose for that vertex one prefix in each of these (s(g)) permutations whose symmetric difference is exactly the desired 1-set. Insert the owner vertex just after its chosen prefix and before the rest of the target permutation. All owner vertices, including those from other leaf groups in this star, can be inserted independently. Equal gaps may take an arbitrary total ordering; no constraint among such owner vertices is imposed. Then the XOR of the (s(g)) order bits with the target as first argument exactly returns the desired adjacency bit, as target precedes owner if and only if its element belongs to the chosen prefix. If the query arguments occur in reversed roles, complement the comparison bit, since all queried vertices are distinct. Distinct stars of the round use disjoint groups; concatenate their orderings in any fixed order, with all unassigned vertices arbitrarily inserted outside the star blocks. This produces a genuine permutation of all (n) vertices for each slot. Each scheduled principal query is answered from its round's XOR; all other order bits are immaterial.

Let
\[
d=\lceil(c+\eta)n/\log_2n\rceil.
\]
As (c>0) is fixed, (3) is ((c+η+o(1))n), uniformly for (m) in the fixed finite range. The internal channel uses at most ((c+1/m_min+α+o(1))n) bits; choose (m_min) large and (α) small so (1/m_min+α<η/2). The order channel uses
\[
R s(g)\le(c+\zeta+1/m_{\min}+o(1))\frac{n}{\log_2n}<d,\tag{6}
\]
after increasing (m_min) as needed. Here (mg≤n), (m≤M) fixed, (g→∞), and (log₂g/log₂n→1) uniformly in this finite range. Pad unused order slots by arbitrary permutations and unused internal bits by zeros. Encode each fixed-length padded payload injectively by (c_v∈𝒫_d). The comparison decoder first recovers both payloads and all the global order bits using [P]. Their metadata gives the exact case for each query, the owner and the row index or round if principal. Every selector and encoding rule can be fixed for the class, parameters and (n). For invalid payloads/matrices, define the decoder arbitrarily; no promise is needed there. This proves the block-packing consequence with coefficient (c), for each fixed (η>0) and sufficiently fine block parameters.

## 4. Hereditary graph classes with positive entropy

Suppose first (2≤r<∞) and write
\[
c=(1-1/r)/4.
\]
Fix small parameters (β>0) and (ε≤β) as follows. For every (a+b=r+1) choose a fixed graph (H_{a,b}∈ℋ(a,b)∖𝒢), possible by definition. Let (h) bound their orders. Apply [BEGS, Lemma 2.3] with density threshold (β), clique count (r+1) and pattern order (h). It supplies an (ε_0>0) and a minimum group size (g_0) for its induced embedding conclusion. Choose (ε≤ε_0). Use the equitable regularity lemma with (ε) and arbitrary large (m_min) to partition (V_0,V_1,…,V_m), (m_min≤m≤M), (|V_0|≤ε n), (|V_i|=g), and at most (ε times the binomial coefficient C(m,2)) irregular pairs. For sufficiently large (n), (g≥g_0). Classify distinct nonexceptional group pairs as irregular (red), regular density below (β) (white), regular density above (1-β) (black), or the remaining regular pairs (grey).

The grey graph on ([m]) has no (K_{r+1}): its existence would give (r+1) groups satisfying the imported induced embedding lemma, hence containing every graph from one of the classes (ℋ(a,b)) of order at most (h), with (a+b=r+1). In particular (H_{a,b}) would occur as an induced subgraph of the original graph, a contradiction. This is exactly [BEGS, Claim 3.1], not an independent claim of the grey-pair lemma.

By Turán's theorem every induced subgroup of (j) grey vertices has at most ((1-1/r)j^2/2) edges. Every grey edge can be assigned one of its endpoints as owner so each group owns at most (⌈(1-1/r)m/2⌉) edges. To see this directly, make every edge a left item in a bipartite matching problem, with (⌈(1-1/r)m/2⌉) right copies of every endpoint. Any edge subset has (j) endpoints and its cardinality at most ((1-1/r)j^2/2≤j⌈(1-1/r)m/2⌉). Hall's theorem matches all edges to an endpoint copy. Orient toward the nonowner. All grey tables are principal and their owner outdegree is therefore (≤2cm+1).

For completeness the small payload for other bits can be arranged as follows, using elementary variants of [BEGS, Claims 3.2–3.3].
* Record all group sizes, order identifiers, color/ownership/schedule table and local index. Common constant metadata and a unique vertex index cost (O(log n)), with constants depending only on the fixed parameters and (𝒢).
* For a vertex outside (V_0), record its full adjacency row against (V_0); for each vertex of (V_0), record its internal row against (V_0). A query meeting (V_0) uses the appropriate row. Cost (≤ε n) per vertex.
* Record each nonexceptional vertex's row inside its own group, cost (g≤n/m_min).
* The irregular group graph has at most (ε m^2/2) edges, so degeneracy at most (⌈√ε m⌉): a subgraph of minimum degree larger would have more edges than this. Orient it toward earlier vertices in a degeneracy order (so the owner has outdegree bounded by degeneracy), and record the owner group's outgoing full rows for each irregular table, cost (≤(√ε+1/m_min)n).
* On each white table retain just edges, and on each black table retain just nonedges, as discrepancies from the default bit. These bipartite discrepancy graphs have degeneracy at most (⌈2β g⌉). Indeed a subgraph of minimum degree (>2β g) has both sides of size (>2β g) and density (>2β) (minimum degree divided by the opposite side, which has size (≤g)); this contradicts regularity, since (ε≤β). Complement preserves regularity. Orient each discrepancy graph with outdegree at most this integer. Combining over the at most (m-1) opposite groups gives at most (2β n+M) outgoing discrepancies per vertex. Store this subset of ([n]) by its enumerative code among all subsets of size at most (2β n+M). For fixed (0<β<1/4), this costs (H_2(2β)n+o(n)), where (H_2) is binary entropy. Test membership in either endpoint's subset and use that to flip the pair's default bit if present.

Those payloads together are bounded by
\[
(\varepsilon+2/m_{\min}+\sqrt\varepsilon+H_2(2\beta)+o(1))n+O(\log n).
\]
Choose (β,ε) small and (m_min) large depending on the desired (η) to make the coefficient below (η/4). All regularity thresholds and (M) are then fixed independently of (n), so the requirements of §3 are met. Its upper bound is (A_{𝒢}(n)≤(c+η+o(1))n/log₂n). As (η) was arbitrary and the fixed decoder may depend on order, this gives (1) together with §2. We do not require one finite map across dimensions: at each (n) the decoder selected for the class is the same for every graph of that order.

For (r=∞), all graphs can be handled more directly. Partition into any fixed sufficiently large number (m) of groups of equal size (g=⌊ n/m⌋), plus (V_0) of size (<m). Designate all intergroup tables principal, assigning owners by the same Hall argument with bound (⌈ m/2⌉). The only remaining bits are internal group and exceptional adjacency rows and the descriptor, with cost at most (n/m+O(log n)). Apply §3 with (c=1/4). This yields the exact coefficient (1/4).

## 5. Zero entropy and the directed extension

If (r=1), the same induced embedding lemma as §4, now for two grey groups and fixed absent (H_{a,b}) for (a+b=2), implies no grey pair at all when the regularity groups are sufficiently large. Thus every adjacency is recovered from the small payload alone, of length (α n+o(n)) for arbitrarily small fixed (α>0). For (d=⌈η n/log₂n⌉) and any fixed (η>0), (3) supplies ((η+o(1))n) bits; choose (α<η/2). The global order channel can be unused. This proves the exact zero leading coefficient without requiring a positive-capacity schedule or making claims at the smaller natural scale for each such class.

For all loopless simple digraphs (opposite arcs permitted), use the same arbitrary balanced partition into a fixed large (m) and exceptional remainder (<m). For each ordered pair of different nonexceptional groups, designate its directed adjacency table principal, owned by its tail group. The ownership digraph has exactly (m-1) outgoing tables per group, and no duplicate table from a given owner to a given target. There may be arcs in both directions, already allowed by §3's schedule. Here (c=1/2), so this outdegree is within the required bound (2cm+1). For same group store both incoming and outgoing rows if needed (outgoing alone suffices for ordered queries). For exceptional pairs, every nonexceptional endpoint stores both the incoming and outgoing bits to every exceptional vertex; each exceptional vertex stores its internal outgoing row. The cost is (≤2n/m+O(log n)), and descriptors fit the same budget. Ordered queries identify the tail's owned table and recover the requested bit, not a symmetrized relation. Apply §3 with (c=1/2), proving the upper bound in (2), and recall the independent (n(n-1))-bit counting lower bound. Optional loops are one extra bit per vertex. For a self-query the comparison matrix has row sum d−r at a coordinate with level r, and column sum r−1, because the within-level comparison is zero and all distinct levels are strictly ordered. Thus the symbol (and unique vertex ID) is recovered directly; a common ID means a self-query and the loop bit supplies its answer. This does not change the asymptotic coefficient.

## 6. Scope and source references

The leading coefficient is exactly half the leading coefficient of the optimal ordinary bit-label length divided by n, because the strict comparison labels can independently exploit internal coordinate orders and equal-level global orders. For example, bipartite graphs, perfect graphs and comparability graphs all contain every bipartite graph and exclude the induced five-cycle C5. By [BEGS, §2.1], this implies r=2, yielding coefficient 1/8. All graphs have (r=∞), coefficient (1/4); all directed adjacency tables have coefficient (1/2), not the reachability coefficient. Heredity and the fixed-class assumption are essential to the preceding use of regularity and ABT. No blanket assertion is made for nonhereditary classes of the same speed, or for natural sharp scales at (r=1).

[BEGS] M. Bonamy, L. Esperet, C. Groenland and A. Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, actual arXiv:2012.01764v4, https://arxiv.org/html/2012.01764v4, §§2.1–2.3 (Theorem 2.1, Lemma 2.3, Turán/orientation statements), §3 (Claim 3.1 plus Claims 3.2–3.3). Their Theorem 1.2 is the full prior entropy-optimal ordinary bit-label result. We invoke their structural approach, not a new resolution of that theorem. The grey-clique lemma is imported from their Lemma 2.3, attributed there to Alon–Balogh–Bollobás–Morris, and the entropy theorem to Alekseev and Bollobás–Thomason.

[AM] B. Stone, *Comparison-only adjacency and reachability labels: sharp tuple dimension via permutation and amplitude coding*, January 1, 2027, actual https://github.com/blakestone-x/math/blob/main/Combinatorics/AmarilliBonamyEsperetGroenlandScott-ComparisonOnlyReachabilityLabels-SharpAsymptoticDimension-PermutationAmplitudeCoding-20270101/proof.md (proof blob 0b2b041a52533c3bf69b4c977de8f41b5d939ceb), abstract and §§5–6 already prove the exact coefficient for every hereditary undirected class with r≥2 and all reachability relations. Their exact result and different amplitude-marker mechanism are credited; this note does not claim novelty for that coefficient. The directed adjacency question here asks for arc membership, not reachability.

[P] Our preceding manuscript *Sharp universal comparison-only reachability labels: a dual-channel encoding using prefix-XOR shattering*, January 2, 2027, immutable main https://github.com/blakestone-x/math/blob/0ec37aba90740dc4db5b54a00a25cbcb7e0ec1f8/Theoretical-Computer-Science/GambosiNesetrilTalamo-Amarilli-UniversalComparisonReachability-ExactLeadingOneEighth-DualChannelPrefixXORRegularity-20270102/proof.md (proof blob 01f0f141b096dded0baf0c71b2a21ad96c9262f2). Its pair-recoverable permutation code and sharp prefix-XOR lemma are imported in exact form. The present proof generalizes their use from ordered reachability to all hereditary undirected adjacency classes and all directed adjacency, using the previously known coefficient as an alternate coding application. It does not reprove or claim first novelty for those two parent lemmas.

[A] A. Amarilli, *List of open questions*, actual author source https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders . The strict cross-comparison model is motivated by this reachability question rather than by a claim that its source explicitly asks the present hereditary adjacency question. Its historical citation G. Gambosi, J. Nešetřil, M. Talamo, *On locally presented posets*, TCS 70 (1990), 251–260, DOI https://doi.org/10.1016/0304-3975(90)90125-2 is a different local-presentation convention with equality allowed. We make no claim for that convention.

Independent cold reconstructions by geometry and discovery have passed on the 22,849-byte proof; the subsequent change just gives the elementary optional loop self-recovery formula. Current-priority gate at 14:23 UTC checked independent native top-ten rankings from WRS (14,045 records) and AIRR (5,394 records), direct and Hexagon searches, and actual adjacent WRS P012005, P008565, P013252; no matching external strict comparison-only hereditary adjacency coefficient or prefix-XOR theorem identified; [AM] is exact own antecedent. BEGS ordinary-bit result fully credited. No external review or exhaustive priority claim is made. No polynomial-time encoding, succinct Boolean-map storage or constant-time query assertion is made.
