# Exact integral biclique entropy for hereditary graph properties

## 1. Statements and antecedents

Bicliques are arbitrary complete bipartite subgraphs, not necessarily induced. The total weight of a cover or edge partition is the sum of the vertex counts of its guests; its local load is the largest number of guests containing any vertex. Write BC and BP for the minimum total weights of a cover and partition, LMC and LMP for the respective minimum maximum local loads.

Let a hereditary graph property P be closed under isomorphism and induced subgraphs and have arbitrarily large members. Its classical coloring number r is the largest number of parts in a clique/independent-set template such that P contains every graph partitionable according to that template, with arbitrary cross-part edges; allow r=infinity for the property of all graphs.

**Theorem 1.** For every such P, with all logarithms base 2 and c=(1−1/r)/2, the maxima of LMC and LMP over n-vertex members of P are both (c+o(1))n/log n, and the maxima of BC and BP are both (c+o(1))n²/log n. A uniformly random labeled member of P has all four normalized quantities converging to c simultaneously in probability and expectation. Both upper estimates can be met by a single partition. The case r=1 is a uniform little-oh bound, and r=infinity is the unrestricted prior result.

We prove a more intrinsic deterministic theorem. A graphon W is a symmetric measurable [0,1]-valued kernel on the unit square. Put H(p)=−p log p−(1−p)log(1−p), extended continuously at 0 and 1, and define for a nonnegative kernel K≤1
\[
 T(K)=\tfrac12\int K,\qquad D(K)=\sup_{\mu(A)>0}\frac{\int_{A^2}K}{2\mu(A)}. \tag{1}
\]
A graph's graphon is its adjacency step function on n equal-measure vertex cells, with zero diagonal blocks. The cut norm is \(\|U\|_\square=\sup_{S,T}|\int_{S\times T}U|\); cut convergence is convergence modulo measure-preserving relabelings in this norm.

**Theorem 2 (deterministic cut-limit upper envelope).** Whenever a deterministic graph sequence G_n of orders n tending to infinity has cut limit W, there are edge partitions with
\[
 \limsup (\log n)n^{-2} w\le T(H\circ W),\qquad
 \limsup (\log n)n^{-1} \ell\le D(H\circ W), \tag{2}
\]
where w is total weight and ℓ is maximum local load. Both bounds hold simultaneously and also bound cover minima. They are sharp upper envelopes at W, because some converging sequences attain both limits by the previous Bernoulli graphon theorem [G]. This does not assert a lower bound on every sequence sharing a cut limit.

The coloring number and its entropy law are classical Alekseev–Bollobás–Thomason, and Hatami–Janson–Szegedy [H, actual Theorem 1.9] use graph limits to characterize the same number and maximum entropy. Krapivin–Przybocki–Sanhueza-Matamala–Subercaseaux [K] prove the unrestricted biclique leading constants, graph density-aware refinements, and adaptive row slicing. The earlier hypergraph density paper [D] and vertex-kernel graphon paper [G] establish weighted positional entropy decompositions and the exact random-model law. What is new here is the deterministic cut-limit transfer, including fractional vertex alignment and pointwise load, and its hereditary extremal consequence. We give the deterministic accounting in full so that no independence assumption on input edges is imported.

## 2. Cut convergence gives finite types with small sum of degree discrepancies

Fix sufficiently small η>0. Choose a finite measurable partition C_1,...,C_t of the unit interval with positive masses α_i and symmetric step conditional expectation W0 taking values p_ij on C_i×C_j, with
\[
 \|W-W0\|_1\le\eta. \tag{3}
\]
This follows by approximation with rectangular simple functions, or dyadic conditional expectations. Fix t before increasing n.

Cut convergence allows measure-preserving relabelings such that the graphon U_n of G_n, after relabeling, obeys \(\epsilon_n=\|U_n-W\|_\square\to0\). In this representation the measurable vertex cells I_v still have measure 1/n, and U_n is constant on I_v×I_w with value a_vw, the adjacency bit. A cell I_v may meet several C_i, so do not assume the graphon partition is a vertex partition.

Set f_vi=n μ(I_v∩C_i), a probability vector for each v, so Σ_v f_vi=nα_i. Set d*_{vj}=Σ_w a_vw f_wj. For a.e. x in I_v∩C_i the integral of U_n−W0 over y∈C_j is d*_{vj}/n−p_ij α_j. Integrating its absolute value over x and summing over j yields
\[
 \sum_{v,i} f_{vi}\sum_j |d^*_{vj}-p_{ij} n\alpha_j|
 \le n^2(2t\epsilon_n+\eta). \tag{4}
\]
Indeed for U_n−W each fixed C_j contributes at most 2ε_n to the absolute-value integral: split x by the sign of the integral over C_j, and use the two cut rectangles. For W−W0 the sum of all these contributions is bounded by its L1 norm (3), by disjointness of the C_j. In particular the step approximation error is not multiplied by t.

Independently assign each vertex a type i with probabilities f_vi, resulting in types X_i. The expectation of Σ_v Σ_j |d*_{vj}−p_{ij} nα_j|, using i=type(v), is the left side of (4). Markov gives probability at least 3/4 that it is at most four times (4). At the same time, with probability tending to one, every |X_j| differs from nα_j by o(n) and every deg(v,X_j) differs from d*_{vj} by o(n), uniformly. Each sum is of independent bounded indicators with deterministic adjacency coefficients; Hoeffding at n^{3/4} and a union bound over t(n+1) sums suffice. Hence fix an actual type assignment meeting both properties. Summing the latter o(n) errors over the fixed number t of target types gives
\[
 b_v=\sum_j|\deg(v,X_j)-p_{ij}\cdot|X_j||,\qquad
 \sum_v b_v\le (4\eta+o(1))n^2. \tag{5}
\]
Here the outer bars denote absolute difference, and i=type(v).

Let Z consist of vertices with b_v>√η n; then |Z|≤(4√η+o(1))n. Split each original type into its ordinary and exceptional parts outside and inside Z, deleting empty parts. There are at most 2t new types. Give each distinct unordered vertex pair a weight c_ij=H(p_ij) if its endpoints are ordinary in the corresponding original types, and weight 1 if either endpoint is exceptional. Weights apply to positions, not just edges. For each ordinary vertex the sum of discrepancies toward ordinary target types, with their original p_ij, is at most (5√η+o(1))n: removing vertices from an original target changes the discrepancy by at most the number removed, and these counts sum to at most |Z|. This estimate will not be required for exceptional groups.

## 3. Positional weights and their induced density

Let w(S) be the total weight of distinct unordered positions in S, T_n=w(V), D_n=max_{S≠∅}w(S)/|S|. With original types and unmodified weights H(p_ij), T_n/n² converges to T(H∘W0): cross-type positions count |X_i||X_j|, same-type positions count binom(|X_i|,2), and the diagonal correction is O(n).

The induced maximum divided by n is at most D(H∘W0)+o(1). Indeed for a subset take s_i=|S∩X_i|/n. Its corresponding quotient is bounded above by
\[
 \frac{\frac12\sum_{i,j}H(p_{ij})s_is_j}{\sum_i s_i}.
\]
This function extends continuously at zero by value zero, since bounded by Σ_i s_i/2. The box 0≤s_i≤|X_i|/n converges to 0≤s_i≤α_i. Clipping each s_i to α_i changes the quotient by o(1) uniformly, by continuity on a fixed compact box. Every point of the limiting box is realized by a measurable subset of individual cell masses s_i, by nonatomicity. This is exactly the supremum in (1) for the step kernel. Exceptional modifications increase w(S) by at most |Z||S| and increase T_n by at most |Z|n. Thus
\[
 D_n/n\le D(H\circ W0)+4\sqrt\eta+o(1),\quad
 T_n/n^2\le T(H\circ W0)+4\sqrt\eta+o(1). \tag{6}
\]
The inequality |H(p)−H(q)|≤H(|p−q|) follows by coupling two Bernoulli variables with a common uniform variable and encoding their mismatch. Concavity and (3) yield ξ=||H∘W−H∘W0||_1≤H(η) for η<1/2. Therefore the T-functional changes by at most ξ/2; a set of mass a>0 changes its quotient in (1) by at most min(a²,ξ)/(2a)≤√ξ/2, so D changes by at most √ξ/2.

## 4. Weighted allocation including same-type positions

Here X_i and c_ij denote the refined types and weights, m_i=|X_i|. Give a demand c_ij m_i m_j for each unordered pair of distinct types, assignable to either one, and a demand c_ii binom(m_i,2) assignable only to type i. Each type has capacity D_n m_i. Weighted Hall/max-flow holds: any set of demand nodes has total weight at most the weight induced by the union of all neighboring types, at most the total capacity of that union by the definition of D_n. Thus assign all demands fractionally, even for real capacities (finite max-flow/min-cut). For distinct types let τ_ij be the fraction sent to i, with τ_ij+τ_ji=1; choose any complementary fractions if c_ij=0. The self-demand is assigned entirely to its type. Division of the capacity inequality by m_i gives
\[
 \sum_{j\ne i}\tau_{ij}c_{ij}m_j+c_{ii}(m_i-1)/2\le D_n. \tag{7}
\]

Split each type into macroblocks of size at most R=ceil((log n)^3), total q≤n/R+2t. Independently orient each unordered pair of different blocks: one becomes receiver (tail) and the other head. For distinct types assign receiver i with probability τ_ij, and for same type use a fair choice. Each interblock position is assigned to precisely one tail vertex. For vertex v in type i let P_vj and E_vj count its tail positions and actual edges towards type j. For j≠i, expectations are τ_ij m_j and τ_ij deg(v,X_j). For j=i use a half factor and omit the block Q_v of v from the target type; omitting at least v ensures by (7) that expected weighted tail charge is at most D_n. Every count concentrates to o(n) around its expectation simultaneously, by Hoeffding on at most q independent increments of range at most R, and a union bound over at most 4nt counts. Fix a successful orientation. Hence each v has total weighted tail charge ≤D_n+o(n). Summing weighted tail charge over all v counts the weighted interblock positions exactly once, at most T_n, for *every* orientation.

For every ordinary vertex, its sum of tail edge-minus-expected-density discrepancies towards ordinary target types is at most (5√η+o(1))n. This follows by replacing counts by their specified expectations, bounding the resulting fractions by one, using the ordinary degree estimate after (5), and paying at most R additional error for its own target type's omitted macroblock. The number of types is fixed, so all concentration errors sum to o(n). Exceptional vertices or targets have full positional weight one and need no discrepancy estimate.

## 5. Exact slicing, both local and total

For each head block use one binary link matrix with the head vertices as columns and all vertices from blocks assigned to it as receiver as rows. Every interblock edge appears in exactly one matrix. Take B=floor(n/R^8) and M=log B−log R=(1−o(1))log n. Slice every row consecutively into longest initial remaining segments satisfying binom(ℓ,a)≤B, with length ℓ and a ones. Every singleton qualifies for sufficiently large n. Each nonfinal slice has log binom(ℓ,a)>M because extension by the next bit multiplies the binomial coefficient by at most R. Group all identical interval and nonempty one-subset slices into one biclique, with the collected rows opposite that column subset. This partitions all one-entries exactly. There are at most R²(R+1)B=O(n/R^5) possible guests per head link, so the head load at every vertex is o(n/log n).

Each receiving row gives at most one guest per slice and hence at most one plus its log-binomial coefficient divided by M. Indeed the product of slice binomial coefficients is at most the row coefficient by the injection taking unions of independently chosen subsets of disjoint slice positions. Likewise the product of the row coefficients within a group with the same head type is at most binom(P_vj,E_vj). Thus receiver load is at most
\[
 q+\frac1M\sum_{j:P_{vj}>0}P_{vj} H(E_{vj}/P_{vj}), \tag{8}
\]
using the standard binomial entropy estimate. For an exceptional group, its summand is at most its weighted positional charge because its weight is one. For an ordinary-ordinary group, entropy continuity bounds its summand above by weighted charge \(c_{ij}P_{vj}\) plus \(P_{vj}H(|E_{vj}-p_{ij}P_{vj}|/P_{vj})\). The latter sum over groups is at most n H(6√η) for large n and sufficiently small fixed η by the discrepancy bound in §4, concavity and padding unused positional weight to n by a zero argument. The monotonicity of H below 1/2 applies. For exceptional v there are no ordinary-ordinary error terms.

Finish the partition with individual edges within each macroblock, adding at most R−1 load per vertex. Head load, row overhead q and within-block load are all o(n/log n). Consequently a single partition satisfies
\[
 \ell\le \frac{D_n+nH(6\sqrt\eta)+o(n)}{M}+o(n/\log n),
 \qquad
 w\le \frac{T_n+n^2H(6\sqrt\eta)}{M}+o(n^2/\log n).
 \tag{9}
\]
The second inequality uses the exact sum of weighted tail charges at most T_n, not n times the first inequality.

Apply (6) and the continuity bounds just following it, take limsup in n for every fixed η and then η↓0. A diagonal choice of accuracy parameters tending to zero sufficiently slowly selects actual partitions satisfying both limiting estimates simultaneously. This proves the deterministic upper of Theorem 2. For its sharp envelope assertion, the standard graphon sampling theorem gives almost sure cut convergence of independent-vertex Bernoulli samples to W; our separately proved [G] gives almost sure equality in both limits for that model. Select any realization in the probability-one intersection; this is existence, not a deterministic lower bound on every sequence.

## 6. Hereditary property extremal and typical constants

The compactness theorem for graphons in cut distance yields a converging subsequence from any sequence of n-vertex members of P. Its limit W belongs to the graph-limit closure of P. Hatami–Janson–Szegedy [H, Thm 1.9] gives ∫ H(W)≤1−1/r. For every positive-measure set A its normalized restriction W on A² (with probability measure μ restricted to A and divided by μ(A)) also belongs to this closure: by [H, Lemma 3.2] every forbidden graph has induced density zero, an integral of a nonnegative product of W and 1−W. Restricting all integration variables to A preserves zero, and the converse in that lemma applies. The nonatomic restricted space can be identified with the unit probability interval modulo null sets. Applying the same entropy bound to this restriction proves
\[
 \int_{A^2}H(W)\le (1-1/r)\mu(A)^2,\quad
 T(H\circ W)\le c,\quad D(H\circ W)\le c. \tag{10}
\]
Hence Theorem 2 gives the uniform simultaneous upper bounds over members of P: an infinite violating sequence for any fixed positive error admits a convergent subsequence, contradicting (2) and (10). This holds for existence of a simultaneous good partition, because (2) constructs one.

For the matching lower bounds use the classical representation count already used in [K, §8]. Encode a biclique cover of weight w by concatenating its guests' vertex lists, with each element label additionally recording its side and a guest-end bit. This is a word of length w over 4n symbols and determines the whole labeled graph as the union of the encoded guests; all nonempty bicliques have two nonempty sides, and lists can be placed in any fixed deterministic order. Therefore at most (4n)^{w+1} labeled graphs have a cover of weight at most the integer w, summing all shorter words. A cover of load k has total weight at most nk, giving at most (4n)^{nk+1} possible graphs of local cover load at most k. Partitions inherit both counting bounds. The established ABT count in [H, Thm 1.9] gives log |P_n^{lab}|=(c+o(1))n², since labeled and unlabeled counts differ by at most n!, negligible in this exponent. If c>0, the fraction of P_n admitting a cover of weight below (c−ζ)n²/log n or local load below (c−ζ)n/log n is at most 2^{−ζ n²+o(n²)} for every fixed 0<ζ<c, for each of these two events. Uniform upper bounds on partitions and the cover/partition inequalities give both maxima, and also convergence in probability and expectation of all four normalized quantities under the uniform labeled model. For c=0 these follow directly from the uniform little-oh upper bounds and nonnegativity. This establishes Theorem 1.

## References and exact scope

[H] Hamed Hatami, Svante Janson and Balázs Szegedy, *Graph properties, graph limits and entropy*, actual https://arxiv.org/html/1312.5626 and https://arxiv.org/pdf/1312.5626, Theorem 1.9 and Lemma 3.2. The former gives the exact maximum-entropy and coloring-number characterization and ABT counting result, the latter the forbidden induced-density characterization. Their graph-limit preliminaries summarize classical graphon compactness, cut-metric relabeling and sampling convergence. No novelty claim for ABT or graphon entropy.

[K] Andrew Krapivin, Benjamin Przybocki, Nicolás Sanhueza-Matamala and Bernardo Subercaseaux, *Optimal and Efficient Partite Decompositions of Hypergraphs*, arXiv:2511.11855v1, https://arxiv.org/html/2511.11855v1 . Their Theorems 3, 10, 6 and 23 establish unrestricted local/total constants and graph density refinements; the slicing and coding mechanisms are credited.

[D] Blake Stone, *Density-aware complete-partite decompositions of uniform hypergraphs: sharp entropy and pointwise local load*, immutable commit 748cdeae5082d10ded26aba19b5029b1b70f37b1, https://github.com/blakestone-x/math/blob/748cdeae5082d10ded26aba19b5029b1b70f37b1/Combinatorics/KrapivinPrzybockiSanhuezaSubercaseaux-ErdosPyber-HypergraphDensityEntropy-ExactTotalAndPointwiseLocal-20270102/proof.md .

[G] Blake Stone, *Graphon local partite entropy and exact densest-induced-kernel and host extremal laws*, January 2, 2027, immutable commit 73ae3e8dba11e262e0dfbf56b13406ede1506d3f, https://github.com/blakestone-x/math/blob/73ae3e8dba11e262e0dfbf56b13406ede1506d3f/Combinatorics/KrapivinPrzybockiSanhuezaSubercaseaux-ErdosPyber-GraphonLocalPartiteEntropy-ExactDensestInducedKernelAndHostExtremal-20270102/proof.md. Its independent-vertex Bernoulli theorem for graphs supplies sharpness of the deterministic upper envelope, not its upper bound. The new deterministic transfer is proved above.

This is an integral biclique partition/cover theorem for finite simple graphs and ordinary hereditary graph properties. It does not address generalized exchangeable hypergraphons, induced biclique guests or fractional local covers, or claim a quantitative rate uniform in the graph property or cut-limit approximation. Fresh 07:32 UTC WRS 14,045 and AIRR 5,360 complete records for hereditary graph property, biclique local load, coloring-number entropy and leading-constant aliases returned no exact matching result. Targeted current searches retrieved [K], [H], and the classical entropy/coding antecedents but no exact hereditary biclique phase theorem. This is scoped screening, not universal priority certification.

Independent prior, discovery and Director cold HARD for the 18,534-byte mathematical proof: fractional cell alignment and rounding, uniform discrepancy and exceptional-vertex treatment, induced weighted density, same-type Hall demand, head/tail slicing, exact simultaneous total and local bounds, HJS restricted graphon closure, and ABT lower count. Frozen after all three independent reviews and immutable graphon pin.
