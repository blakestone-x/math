# Maximum Euclidean ordinal multipacking is NP-complete when ambient dimension is part of input (frozen candidate 2026-12-29)

## Source, definitions and exact scope

Arun Kumar Das, Sandip Das, Sk Samim Islam, Ritam Manna Mitra and Bodhayan Roy, *Multipacking in Euclidean Metric Space*, arXiv2411.12351v2 (July15 2025), CALDAM2025 pp109–120 DOI10.1007/978-3-031-83438-7_10. Source §1 lines44–46 defines N_r[v] as center v plus its r nearest other points, assumes all pair distances distinct, and r-multipacking M has |M∩N_s[v]|≤(s+1)/2 for every center and 1≤s≤r. Full multipacking is r=n−1. Source §5 proves planar 2-MP NP-hardness. §6 line312 explicitly leaves full multipacking complexity open and line315 asks higher-dimensional extensions. §1 line66 expressly refers to PLANAR full multipacking open. Thesis Sk Samim Islam arXiv2602.07927v1 §1.3 lines369–374 defines the geometric problem in R^d and says complexity unknown, §6.7/§8.5 reiterates full MP. We settle only the unrestricted-ambient-dimension-as-input version, NOT the fixed planar problem or any other fixed dimension. All graphs below use ORDINAL neighborhoods of fixed count, NOT graph-metric balls with integer radius; despite related name, graph MP NP-hardness from Das–Islam–Lokshtanov ESA2026.152/arXiv2602.07982 does not transfer directly. Our proof does not depend on the planar 2-MP reduction (though a padding lemma transfers any ordinal 2-MP instance), and no first general 2-MP hardness claim.

The decision problem with rational coordinates and all pairwise distances distinct is NP-complete in variable dimension, even for point sets arbitrarily close to regular simplices in the sense of all pair distances in [1,1+δ] after rescaling for any positive inverse-polynomial δ (can choose stronger fixed range; only polynomial-size rational coordinates claimed). Main theorem proved via explicit Independent Set reduction to symmetric ordinal 2-MP, exact padding to full MP, and elementary rational Euclidean realization of symmetric distance orders. All constructions polynomial, no real-number oracle needed.

Own GitHub direct searches before derivation: 2602.07927 source hits only existing graph treewidth/nowhere dense scope; 2411.12351 zero; "Multipacking in Euclidean Plane"/"Multipacking Euclidean" only prior graph research indexes. Historical/current indexed exact queries ordinal Euclidean full MP hardness yielded original geometric source (planar 2-MP), thesis and graph-radius hardness only. Final direct WRS/linked sources pending prior reviewer. Standard NP-hard Independent Set credited (Karp 1972), as are source's ordinal definition and 2-MP equivalence to independent set. No publication before independent dual hard audit and final gate.

## 1. Symmetric distance orders

For a finite labeled set V of size N, give every unordered pair of distinct points a distinct rational weight w_{ij}=w_{ji}; no metric restriction initially. For each center i, order other points by increasing w_{ij}. Let P_k(i) consist of i together with its k−1 nearest other points, for 1≤k≤N; only k≥2 constraints are imposed. A full ordinal multipacking S satisfies
2|S∩P_k(i)|≤k    for every i and 2≤k≤N.
An ordinal 2-MP means k=2,3 only. Equivalently for N≥3 it imposes at most one selected point in every triple P_3(i), since P_2(i)⊂P_3(i). Every symmetric ordinal order constructed below can be realized by pairwise distinct rational Euclidean distances, without changing any condition (section4).

We show first direct NP-hardness of ordinal 2-MP independent of earlier planar geometric reductions, then a general exact padding reduction from any symmetric ordinal 2-MP to full ordinal MP.

## 2. Direct ordinal 2-MP reduction from Independent Set

Let G=(V,E) be a finite simple graph, n=|V|≥1. Candidate points are u_v for each v∈V. Auxiliary points A consist of three hubs H1,H2,H3 and one witness w_e for every edge e=uv∈E. For EACH a∈A create two disjoint private pairs (p_{a,1},q_{a,1}), (p_{a,2},q_{a,2}). No more points. Total original order-instance size L=n+5|A| (L≥16). All points distinct.

Assign symmetric pair weights by the following distinct BANDS, perturbing within each band by a distinct positive rational <1/10 globally for every pair (e.g. rank among all pairs/(10 multiplied by number of pairs plus 1)):
- hub-hub pairs: base 1;
- each private pair's mate-mate: base 2;
- candidate–H1 and candidate–H2 pairs: base 3;
- witness w_e–its two candidate endpoints: base 4;
- every auxiliary a–each of its own four private points: base 5;
- all other pairs: base 10.
All categories disjoint; every weight globally distinct.

Check all nearest triples exactly:
* Each candidate u_v has H1,H2 as its first two neighbors (band3, witness endpoints band4 and all others band10; no candidate–candidate designated smaller pair).
* Each hub has the other two hubs as its first neighbors (band1); any candidate hub or private point farther.
* Each witness w_e has its two endpoint candidates as first two neighbors (band4), its private points band5, all others10.
* Each private point has its mate first (band2) and its owning auxiliary second (band5), all other distances10. Thus its own P_3 is precisely {mate, self, auxiliary}. In particular no private point occurs in any triple EXCEPT the triple of its own private pair; all other centers have just classified their first two neighbors.

Consequently in each auxiliary gadget, any feasible ordinal 2-MP with auxiliary a selected contains none of its private points. Remove a, and select exactly one point from each of its two private pairs. This preserves every triple constraint: removal cannot hurt, and new private points occur only in their own triples, each now with exactly one selected. It increases size by one. Therefore every maximum 2-MP avoids ALL auxiliaries. Once auxiliaries absent, at most one selected per pair, and selecting one per pair is always valid. The candidate set must be an independent set of G because witness w_uv's triple {w_uv,u_v,u_u} forbids selecting both endpoints. Conversely any independent set of candidates plus one per private pair, no auxiliary, meets every triple: candidate triples {u_v,H1,H2} have ≤1, hub triples none, witness triples ≤1, private pair triples exactly1.

Thus exact optimum
Opt_2(V')=α(G)+2|A|.
Equivalently MIS threshold k maps to threshold k+2|A|. NP-hardness via Karp standard, no appeal to correctness of planar 2-MP reductions. This gadget is an ordinal construction; high-dimensional Euclidean realization below and no planar embedding claim.

## 3. Exact reservoir padding from ordinal 2-MP to full MP

General construction for any symmetric globally distinct original weight assignment on a labeled set U of size L≥4. Let T=L. Add T reservoir triples W_b={w_{b,0},w_{b,1},w_{b,2}}, b=1,...,T; designated representative is w_{b,2}, which we will select in the constructive lower bound. Total 4L points. We construct symmetric pair orders meeting the following precise properties:
(A) for each original center i∈U, its first two nearest other points remain original and the same as before, then ALL 3T reservoir points, grouped contiguously by triple in order b=1,...,T with member w_{b,2} last in each triple, then the remaining original points in their former relative order.
(B) for a reservoir center w_{b,t}, its first two nearest are the other two members of its own triple; thereafter every other reservoir triple appears contiguously, designated member last in each such triple; only then do original points occur.
(C) all pair weights symmetric, globally distinct, rational with polynomial bit complexity and computable polynomially.

Here are explicit weights. Relabel original pair weights by their global ranks, adding a common large integer B=10(T+1)^2 to each; they remain distinct integers and preserve all original orders. For center i let r_i^{(2)},r_i^{(3)} denote its second and third nearest ORIGINAL pair weight (excluding center); they are distinct integers with difference≥1. For reservoir member w_{b,t}, assign original–reservoir weight
r_i^{(2)} + [3(b−1)+t+1]/(3T+1),  t∈{0,1,2}.
This is strictly between r_i^(2) and r_i^(3), increasing with b,t, so (A) holds. Symmetry is not problematic because each cross pair has exactly one original center i. Its effect on the reservoir center is reduced to the fact that all cross weights exceed B.

For pairs within a reservoir triple use base weight 1. For edges between distinct triples W_b,W_c use base
10+4R_{bc}+(t+t')/4
where R_{bc}=R_{cb} are distinct integers 1,...,T(T−1)/2, enumerating unordered pairs of triples. Fixing a center t in W_b, weights to W_c increase with t' and triple bands are disjoint since t+t'∈[0,4] and distinct bases gap4. Within-triple weights smaller than any inter-triple weight, and all reservoir–reservoir weights strictly below B. Thus property (B) holds. Some equal weights may occur across different pairs not relevant to local inequalities. Perturb EVERY pair by a distinct positive rational in (0,1/[100(3T+1)]) small enough to preserve all strict local comparisons and make all pair weights globally distinct. Specifically base rational values above have denominator dividing 4(3T+1), so any two unequal base values differ at least 1/[4(3T+1)], more than perturb bound. Choose distinct perturb fractions by global pair index. All O(log L)-bit numbers and polynomial arithmetic. This proves (C). Within-triple ordering unspecified, which does not matter.

### Upper bound

Any feasible full ordinal multipacking M restricts on U to an ordinal 2-MP by (A), because P_2(i),P_3(i) for original centers are unchanged. Also each reservoir triple contains at most one selected because by (B) it is P_3(w) for any of its members. Hence
|M|≤Opt_2(U)+T.

### Lower bound

Let S be any ordinal 2-MP of U. Select S together with designated member w_{b,2} of EVERY reservoir triple, yielding M. We verify all prefixes, not just small orders.

At original center i, prefixes k=2,3 satisfy inequality by feasibility of S. For prefix of size k=3+3v+r with 0≤v<T, 0≤r≤2 in reservoir block, selected count ≤1+v because each complete reservoir triple contributes one and none of a triple's first two members selected (A). Thus 2|M∩P_k(i)|≤2+2v≤3+3v+r. Once all 3T reservoir members consumed, an additional r original points (0≤r≤L−3) can contribute at most r selected, so total ≤1+T+r, while k=3+3T+r. Need 2+2T+2r≤3+3T+r, equivalent r≤T+1, true T=L. At reservoir center its own triple contains exactly one selected; k=2,3 valid, even if the center is designated or not. For every intervening complete external triple and partial triple, (B) yields same ≤1+v reasoning. After all reservoir triples, prefix size 3T+r with 0≤r≤L, selected ≤T+r. Inequality equivalent to r≤T, true T=L. All k≥2 checked. Hence M is full MP and |M|=|S|+T.

Therefore
Opt_full(U∪reservoir)=Opt_2(U)+T
exactly, with polynomial size and ordinal symmetric weights. Combining §2 gives full MP optimum α(G)+2|A|+L. Decision threshold shifted accordingly. This padding works for ANY given original ordinal 2-MP instance, including planar input ranks, although output ambient dimension is variable.

## 4. Exact rational Euclidean realization of arbitrary symmetric ranks

Let N be the final number of points and replace globally distinct rational pair weights by their global ranks w_ij∈{1,...,W}, W=binom(N,2), w_ii=0. This preserves all center orders and can be done by sorting. In R^N with standard basis e_i, put
p_i=e_i−ε sum_{j≠i} w_ij e_j,
ε=1/(10 N W²).
These are rational coordinates, each bit length polynomial in log N. Put row-vector r_i=(w_{ij})_j. Symmetry w_ij=w_ji gives
|p_i−p_j|²=|e_i−e_j|²−2ε<e_i−e_j,r_i−r_j>+ε²|r_i−r_j|²
=2+4ε w_ij+ε²|r_i−r_j|².
The last term is nonnegative and ≤ε² N W²=ε/10 (even the looser 4ε² N W²<ε suffices). For distinct pairs, ranks differ by integer ≥1 and the leading term difference in squared distances≥4ε, while errors differ by less than ε, so all pairwise squared distances DISTINCT and ordered exactly by w. Euclidean distances share this order by strict monotonicity of square root. All points distinct and rational, dimension N. In fact affine dimension at most N−1 because there are N points, but no need to provide a coordinate reduction. Coordinates nearly orthonormal and distances nearly √2; if one desires arbitrary positive inverse-polynomial relative spread, take ε smaller by suitable inverse-polynomial rational (or for any fixed spread similarly). The exact rank argument remains valid. In particular no metric distance ties, approximation, or graph shortest-path metric hidden in construction.

This is a polynomial-time transformation from symmetric ordinal weights to a rational Euclidean point set, and preserves every P_k(i), so full MP optimum is the integer computed in §3. Membership of decision problem in NP is immediate: from rational coordinates compute all squared pair distances exactly in polynomial bit complexity, verify distinctness (or promised), sort each row, and for guessed subset count selected members in prefixes for all N centers, sizes k=2,...,N. Thus NP-complete unrestricted-dimensional full Euclidean ordinal MP. This gives a rigorous higher-dimensional hardness result; fixed d=2 and fixed d≥3 remain unresolved here.

## 5. Novelty discipline

Graph-radius MP NP-hard, planar 2-MP NP-hard, and standard arbitrary symmetric ranks realizable near simplex are all related prior or elementary mechanisms, not claimed first. Exact additions here are the symmetric private-pair ordinal reduction, reservoir padding with all full prefix inequalities, and complete rational variable-dimensional Euclidean full MP hardness. Original paper explicitly asks full complexity in plane and higher-dimensional extensions; do not describe this as resolving the planar question. Prior direct WRS/linked gate and two independent hard review mandatory.