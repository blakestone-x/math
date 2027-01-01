# Balanceability of bounded-degree graphs: eventual parity classification and fixed-parameter recognition

January 1, 2027.

## Abstract

The red-blue balanceability of a graph is characterized classically by the existence of both a vertex-induced edge set and a cut having essentially half of all its edges. Ahanjideh, Milanič and Servatius (2024/2025) asked for the complexity of recognizing balanceable k-regular graphs for every fixed k≥4. We give a common structural and algorithmic answer for all graphs of bounded maximum degree, not just regular graphs. Above an explicit ninth-power size threshold depending only on maximum degree, the only obstruction is the classical even-degree parity obstruction: all degrees even and the edge count congruent to two modulo four. The proof uses disjoint local reserves with unit or two-unit correction capacity after a random vertex selection; an outside-first polynomial-bit conditional-expectation argument and three-edge unit corrections supply both exact balanced witnesses deterministically in uniform polynomial time in this size regime. The bounded-degree recognition and witness problems are fixed-parameter tractable by maximum degree. The unrestricted-degree question and simple balanceability are not claimed solved.

## 1. Source and statements

Let G=(V,E) be a finite simple undirected graph, m=|E|, and Δ its maximum degree. For W⊆V define e(W) as the number of edges with both endpoints in W and c(W) the number crossing from W to V\W. An integer is essentially half of m if it belongs to B_m={floor(m/2),ceil(m/2)}.

Caro, Hansberg and Montejano [CHM] characterized red-blue balanceable graphs exactly as those having both an internally balanced set W with e(W)∈B_m and an externally balanced set X with c(X)∈B_m. These may be different sets. This is [AMS, Theorem 1.1 and reformulation Theorem 2.1], actual primary text arXiv:2403.05418. The criterion includes odd m, for which either floor or ceiling is permitted. The classical necessary condition from Dailly, Hansberg and Ventura [DHV], reproduced as [AMS, Proposition 2.6], says an even graph (all vertex degrees even) cannot be balanceable when m≡2 (mod 4): every cut has even cardinality, while B_m={m/2} is then odd.

[AMS, Sec. 7 and Table 1] explicitly leaves open recognizing balanceable k-regular graphs for each k≥4, after settling k≤3 and proving every 4-regular graph of order divisible by four is balanceable. The question about recognizing *simply* balanceable regular graphs is separate, and is not the subject of the present theorem.

For Δ≥1 put

  M_*(Δ)=2^22 (Δ+1)^9.                                      (1)

**Theorem 1 (eventual parity classification).** Every graph of maximum degree at most Δ with m≥M_*(Δ) has a vertex set inducing exactly floor(m/2) edges. It has a cut of size in B_m if and only if it is not an all-even graph with m≡2 (mod 4). These vertex-set and cut witnesses, when they exist in this size regime, can be computed deterministically in polynomial bit time uniformly in Δ. Consequently the same exact parity characterization holds for balanceability at these sizes.

**Theorem 2 (parameterized recognition).** Recognizing red-blue balanceable graphs, together with producing both witnesses of the classical characterization when the answer is yes, is fixed-parameter tractable parameterized by maximum degree. In particular for every fixed degree k, recognizing balanceable k-regular graphs is in P, answering the explicit [AMS, Sec. 7] complexity question for all k≥4 (and agreeing with their earlier k≤3 results).

Corollary: for fixed positive odd k, all sufficiently large k-regular graphs are balanceable. For fixed positive even k, all sufficiently large k-regular graphs are balanceable exactly when kn/2 is not congruent to 2 modulo four, with n the order. For example every sufficiently large even-order 4-regular graph is balanceable, including n≡2 modulo four (small exceptions are not ruled out and the earlier examples are credited). Isolates never affect either witness condition. The explicit threshold also covers polynomially growing maximum degree: Δ+1≤(m/2^22)^{1/9} suffices.

## 2. Conditional second-moment control

Let X initially be independent vertex bits with common rational probability p and U an edge count defined by a rule on the two endpoint bits. We have Var(U)≤2Δm: indicators for disjoint edges are independent, each edge overlaps at most 2(Δ−1) others, each variance/covariance has magnitude ≤1. For cut edges under unbiased p=1/2 the improved Var(U)=m/4 holds exactly, as two distinct edge-crossing indicators are independent even when they share an endpoint (condition on the common fair bit; the other two bits are independent fair bits and each crossing probability is 1/2).

We use two elementary facts about conditional expectation.
- For a nonnegative rational random score B with E B<1, greedily fix each bit to the value with smaller conditional expectation. That preserves E(B|fixed bits)<1 and gives a final assignment with B<1.
- If U is an edge-indicator sum and μ its unconditional expectation, E[(U−μ)^2 | fixed bits] can always be computed in polynomial bit time, by expanding U² into at most m² pair products, each involving at most four independent bits or fixed values. Thus one can first fix any specified subset of bits while ensuring the expectation of this squared deviation never exceeds its original variance, and subsequently perform a new conditional-expectation argument on the remaining bits.

All the conditional scores below combine such an edge-count square with squares of counts of independent reserve-event indicators. Their first and second moments follow from computing individual event probabilities and pair products. All probabilities and denominators are rational, and all sums have polynomially many terms. We give explicit uniform polynomial evaluations for the nontrivial binomial probabilities. These are standard conditional expectation operations, not a new derandomization theorem.

## 3. Induced-edge count: unit triple exchanges

Choose an induced matching of L edges greedily: upon choosing uv, erase all remaining edges incident to any vertex of N[u]∪N[v]. At most 2Δ(Δ+1) edges are erased per choice. Endpoints of distinct reserve edges are nonadjacent and distinct, so the induced subgraph on their endpoints is exactly this matching. We have

  L≥m/[2Δ(Δ+1)].

The closed endpoint neighborhoods of the chosen edges need not be disjoint; this permits overlapping outside neighborhoods without interference. Let H be the set of all endpoints of reserve edges.

Initially use independent Bernoulli p bits, with a dyadic p approximating 1/sqrt(2) from below within 1/(100m), obtained by exact integer square comparisons Then 1/2<p<3/4 and for the induced edge count U, μ=E U=mp², |μ−m/2|<1. Fix all bits on V\H first, choosing them by conditional expectation of (U−μ)^2 alone. The remaining bits on H are still independent Bernoulli p conditional on these fixed choices, and

  E[(U−μ)^2 | outside fixed]≤2Δm.                     (2*)

For each reserved edge uv (ordered arbitrarily once), let a_{uv},b_{uv} be the respective numbers of selected neighbors of u,v outside H. These are now fixed integers in [0,Δ−1], even if the outside neighborhoods of distinct reserve edges overlap. There are at most (Δ+1)² ordered count types. Choose one most frequent type (a,b) and let Q be the number of reserve edges of this type. Set R_i=2(Δ+1)^4. We have

  Q≥L/(Δ+1)²≥ m/[2Δ(Δ+1)^3] ≥ m/R_i.                 (3*)

For this group of Q edges, its endpoint status (00,10,01,11) contributes, respectively,

  0, a, b, a+b+1                                    (4*)

to the induced edge count insofar as edges incident to either of those two endpoints are concerned. Here the edge uv itself contributes only in the last status, and all other endpoint incident edges lead to the fixed outside bits. No edge is incident to endpoints of two distinct reserved edges. This is the crucial arithmetic identity.

The four status events across different reserve edges are independent because the unfixed endpoint bits are independent and disjoint. Each status has probability at least c=1/16, since p>1/2 and 1−p>1/4. Let N_s be its count, s∈{00,10,01,11}, and μ_s=E N_s≥cQ, Var(N_s)≤μ_s in the conditional distribution after fixing outside bits. Put t=cQ/8=Q/128 and use the rational score

  B=(U−μ)^2/t² + Σ_s (N_s−μ_s)^2/(μ_s−cQ/2)^2.

Here the sum is over four statuses. By (2*) and independence of same-status indicators,

  E B ≤ 32768 Δm/Q² + 256/Q
      ≤ 32768 Δ R_i²/m + 256 R_i/m <1                (5*)

for m≥2^20(Δ+1)R_i²=M_*(Δ). The first summand is at most Δ/[32(Δ+1)] and the second strictly less than 1/128. We can compute all moments conditional on a partial assignment of H exactly, using the edge-indicator expansion of §2 and direct probabilities for two independent or partly fixed endpoint bits per status. Greedily fix H by conditional expectation. In the resulting assignment we have

  |U−μ|<cQ/8,    all four N_s>cQ/2.                   (6*)

Thus the initial U differs from floor(m/2) by at most cQ/8+2. Above the threshold (1), cQ is larger than 16 (in fact vastly larger), and consequently this difference is <cQ/4.

We now correct by precisely one induced edge at a time without a rare all-outside-unselected pattern. For a +1 correction take three untouched distinct reserve edges of the same count type, initially of statuses 00,10,01 respectively. Change them to 11,00,00. By (4*) their combined change is (a+b+1)−a−b=1. For a −1 correction take three untouched edges of this type, initially of statuses 11,00,00, and change them to 00,10,01. Their combined change is exactly −1. The word untouched means unused in all previous corrections: the statuses from (6*) suffice without recycling any transformed edge. If corrections are needed in one direction, at most two reserves of any initial status are consumed per unit; fewer than cQ/4 units are needed, and every status has more than cQ/2 available edges. Thus the required disjoint triples exist. Different reserved edges have no cross endpoint adjacency and outside bits are fixed, so their changes add exactly, irrespective of shared outside neighbors. This realizes precisely floor(m/2). The algorithm used only polynomially many exact rational operations uniformly in Δ; finding a largest count type is a finite histogram over fixed neighbor counts, not a probabilistic search over rare events.

## 4. Cut count: parity class and abundant one/two-unit centers

Assume the graph is not all-even with m≡2 modulo four. At least 2m/Δ vertices are nonisolated. Choose the larger of the sets of positive odd-degree and positive even-degree vertices, so its size is at least m/Δ. Put h=1 for odd parity and h=2 for even parity. We do not require all chosen degrees equal: only parity is important.

If h=2 and the graph has an odd-degree vertex w, remove N[w] from this class, so no selected center is w or adjacent to it. Since m≥2Δ(Δ+1) the class still has at least m/(2Δ) candidates. In all other cases no exclusion is needed. Greedily choose centers and discard candidates at distance at most two, obtaining L≥m/[2Δ(1+Δ²)]≥m/R_c with R_c=2(Δ+1)^3. Their closed neighborhoods are disjoint and no center is adjacent to another.

Use independent unbiased bits on all vertices; U is the cut count, μ=m/2, Var(U)=m/4 by §2. For a center v of degree d≥1, d of the chosen parity, its up event has the center bit zero and exactly (d−h)/2 selected neighbors; its down event has center bit one and the same neighbor count. These are disjoint, their changes in cut count from flipping v are +h and −h, and their individual probabilities are

  (1/2) 2^{-d} binom(d,(d−h)/2) ≥ c_c=1/[4(Δ+1)].    (7*)

To verify the bound, the largest binomial coefficient is a central one and is at least 2^d/(d+1) by averaging all d+1 coefficients. If d is odd, (d−1)/2 is a central index. If d is even, (d−2)/2 is the adjacent index below center d/2, and the coefficient ratio to the central one is d/(d+2)≥1/2 since d≥2. Multiplying by 1/2 for the center bit and using d≤Δ gives (7*).

Let N_+,N_- count up/down centers and μ_±=E N_±≥c_c L, with Var(N_±)≤μ_± by disjoint closed neighborhoods. Put t=c_c L/4 and use the same score as in §3 but for these two events. Its expectation is

  E B ≤ 64(Δ+1)^2 m/L² + 32(Δ+1)/L
      ≤ 64(Δ+1)^2 R_c²/m + 32(Δ+1)R_c/m <1          (8*)

by m≥M_*(Δ). In fact M_*(Δ)=2^22(Δ+1)^9 and the first upper term is ≤256/[2^22(Δ+1)], the second smaller still. Conditional probabilities of each center event remain computable in polynomial time uniformly in Δ: check the center's assigned bit (or probability one half if unassigned), subtract already-fixed selected neighbors from its required count, and use the appropriate binomial coefficient divided by 2^(number of remaining neighbors), or probability zero outside range. Under any partial assignment the different reserve-event indicators of a given sign remain independent, so its conditional first and second moments are obtained from these probabilities. Together with §2 edge-count moments this gives the exact rational conditional expectation algorithm for B. The final assignment satisfies

  |U−m/2|<c_c L/4,      N_+,N_->c_c L/2.

The margin c_c L/4 exceeds Δ+3; indeed it is at least m/[32(Δ+1)^4] by L≥m/R_c, which at the stipulated threshold is 2^17(Δ+1)^5. If h=1 choose floor(m/2), correct by the required number of distinct up or down centers. If h=2 and the graph is all-even, choose the even member of {floor(m/2),ceil(m/2)}, which exists precisely under the assumed parity condition; all cuts are even, so h=2 suffices. If h=2 and there is an odd-degree vertex w, choose floor(m/2) and toggle w only if the current count parity disagrees with the target. Flipping w changes the count by an odd integer of magnitude at most Δ, and changes no reserve center event because no center equals or is adjacent to w. Then the required difference is a multiple of h=2. In every case the absolute count difference is smaller than c_c L/4+Δ+1<c_c L/2. There are enough untouched centers of the proper sign; flipping centers has exactly additive cut changes because they are pairwise nonadjacent. This constructs a cut of the desired size uniformly in polynomial time.

## 5. Complexity and conclusion

All arithmetic above is exact rational finite-bit. The original Bernoulli denominator is a dyadic with O(log m) bits, and products for U² involve at most four bits. The four edge-status bin indicators involve only two bits; cut-event binomial denominators have O(Δ) bits and numerators at most 2^Δ. Degrees are at most the vertex count, so these lengths, the original expectations and the rational score denominators are polynomial in the graph input length. Every operation of conditional expectation and every subsequent correction is polynomial uniformly in Δ. The threshold is explicitly polynomial as (1), and both graph witnesses exist exactly as claimed; the only failure for an all-even graph with m≡2 mod4 is the prior parity obstruction.

For m below the threshold, delete isolated vertices and enumerate at most 2^{2M_*(Δ)} subsets, since there are at most 2m remaining vertices. This is a parameter-only finite factor. The FPT result gives the complete algorithmic answer for every fixed regular degree; the large-input regime extends to Δ+1≤(m/2^22)^{1/9} and gives uniform deterministic polynomial-time witnesses there.

The essential step is (4*) and the three-reserve correction, which converts arbitrary fixed outside counts, however large and mismatched, into exact one-unit increments without requiring any outside neighborhood to be empty.


## 6. References
[CHM] Yair Caro, Adriana Hansberg, Amanda Montejano, *Unavoidable chromatic patterns in 2-colorings of the complete graph*, J. Graph Theory 97(1), 123–147 (2021), DOI 10.1002/jgt.22645, Theorem 2.6, exactly restated as [AMS, Theorems 1.1, 2.1]. The original red-blue finite graph problem and its structural characterization are prior, not claimed here.

[DHV] A. Dailly, A. Hansberg, A. Ventura, *On the balanceability of some graph classes*, Discrete Applied Mathematics 291 (2021), 51–63, DOI 10.1016/j.dam.2020.12.005, arXiv:2003.04804, https://arxiv.org/abs/2003.04804 . Earlier regular/circulant/grid results and general NP-completeness conjecture are credited. Their Proposition 7 gives the even-graph residue obstruction, restated as [AMS, Prop.2.6].

[AMS] Milad Ahanjideh, Martin Milanič, Mary Servatius, *On balanceable and simply balanceable regular graphs*, European Journal of Combinatorics 124 (2025) 104045, arXiv:2403.05418v1 (March 8 2024), actual full https://arxiv.org/html/2403.05418 . Theorems 1.1 and 2.1 give exact floor/ceil convention; Proposition 2.6 gives parity antecedent; Theorems 5.1 and 6.5 settle cubic and 4-regular n=0 mod4 special cases; Sec.7 and Table 1 explicitly leave recognizing balanceable k-regular graphs for each k≥4 open. The separate simply-balanceable recognition question is not claimed solved.

## Verification

Independent cold HARD both reviewers on the earlier 18,531-byte version. The mathematical polynomial-threshold replacement (13,116 bytes) is the definitive version, now integrated; independent delta cold HARD both prior and discovery reviewers. Live prior WRS 14,045 / AIRR 5,295 broad balanceability/Ahanjideh/omnitonal/Caro–Hansberg–Montejano zero; current original AMS and adjacent bichromatic patterns only. Root own fresh balanceability path gate zero. No exhaustive priority claim. Root independently cold-reconstructed the integrated 17,854-byte mathematical text, including the two reserve conditional estimators, exact unit corrections and parity correction, and all threshold constants; HARD, no gap.
