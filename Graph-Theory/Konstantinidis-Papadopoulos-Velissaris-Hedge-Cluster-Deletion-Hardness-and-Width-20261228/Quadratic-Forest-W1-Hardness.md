# Strengthened structural W[1]-hardness: depth-two subdivided-star forests, matching hedges, quadratic parameter

Strengthens the [replicated-core parameterized reduction](Underlying-Triple-Packing-W1-Hardness.md) to a quadratic modulator and a forest with matching hedges. Two independent mathematical/source audits passed. Historical priority and external review remain provisional.

Instead of the earlier R=k+1 replicated core blocks, use exactly TWO singleton core vertices per color pair. An elementary color-coverage deficit inequality shows that all replication is unnecessary. This proves W[1]-hardness for the source's parameter δ_max (maximum number of vertex-disjoint connected triples) even when the underlying graph is a forest whose components are depth-two stars with each edge subdivided exactly once, and **every hedge is a matching**. The supplied deletion modulator to a matching has size exactly 2 binom(k,2)=k(k−1).

## Construction and decision equivalence

Use Multicolored Clique with k≥4 color classes V_i. Restricting to k≥4 preserves W[1]-hardness because smaller parameter cases polynomial. Reject any pair with no edge as immediate fixed no-instance (under these strengthened graph/hedge restrictions, use a single two-edge path with each edge its own hedge, deletion budget0; both hedges are singleton matchings). Let P=binom(k,2) and E* the set of cross-color edges in input.

For every pair i<j construct two fresh core vertices x_{ij}, y_{ij}, with no edges to each other or any other core. For every original edge e=uv between V_i,V_j, attach to x_{ij} a fresh two-edge path x_{ij}−l_e−l'_e, and to y_{ij} another fresh two-edge path y_{ij}−q_e−q'_e. All created path arms vertex-disjoint except sharing their specified core. Create one spoke hedge S_e consisting of x_{ij}l_e and y_{ij}q_e. For each input vertex u incident to any E*, form one endpoint hedge H_u containing all private matching edges l_e l'_e or q_e q'_e whose corresponding input endpoint is u. Use no empty hedges. The core-pair construction is a disjoint union of subdivided stars, and each hedge's individual edges are vertex-disjoint: every S_e spans two distinct components, while H_u consists of private disjoint outer edges even across multiple copies of u. Let M be number of endpoint hedge labels. Total hedges |E*|+M.

Set budget D=|E*|−P+k≥0 (we ensured every pair has edge), equivalently retain at least P+M−k hedges. Each component has radius at most2. Removing all 2P cores leaves a matching. Since any connected triple contains a core, δ_max≤2P; in fact it equals 2P whenever all pairs have edge, because choose one whole arm in each core component, but upper bound suffices.

If clique u_i exists, for each pair retain its corresponding unique spoke hedge, delete all other spokes, delete exactly the k endpoint hedges H_{u_i}, retain all other endpoint hedges. Every core retains exactly one incident edge to its selected leaf, whose outer edge deleted. Every other arm's spoke is removed, leaving at most an isolated outer edge. Thus result is a matching plus isolated vertices, in particular cluster graph. Exactly D hedges deleted.

Conversely consider any feasible solution within D. In each pair at most one spoke hedge can survive, since two distinct spokes retained incident to x_{ij} form induced P3 (their leaves have no edge between them). Let q be total retained spoke hedges, so q≤P. Any retained spoke hedge S_e for e=uv forces deletion of BOTH endpoint hedges H_u,H_v, because otherwise the corresponding two-edge arm survives in full and is an induced P3. Let A be union of input endpoints of all retained spokes; |A| endpoint hedges necessarily deleted. Therefore retained count ≤q+M−|A|, whence

(P−q)+|A|≤k.     (1)

Let c be number of input color classes represented in A. Since at most one spoke per distinct color pair and all its endpoint colors lie among those c classes, q≤binom(c,2). Also |A|≥c. If c<k then

(P−q)+|A|−k ≥ binom(k,2)−binom(c,2)+c−k
                     = (k−c)(k+c−3)/2 > 0

for k≥4, contradiction to (1). Hence c=k. Then |A|≥k and (1) forces |A|=k and q=P. So exactly one input endpoint u_i in each class is represented, and every pair has a retained spoke whose encoded edge joins those two exact endpoints. These form a k-clique.

Thus parameterized decision equivalence and δ≤k(k−1) are proved; same bound for supplied/minimum modulator to matching. Construction polynomial. No weight, no connected hedge assumption, no physical interpretation.

## Scope and relation to previous proof

The source preprint Theorem3.3 n^{O(δ_max)} and final ISAAC Theorem5 concern vertex-disjoint connected triples in underlying graph, exactly this parameter. The result rules out FPT in δ_max unless FPT=W[1], even on the stated forest class. All hedges matchings, but endpoint hedges may have arbitrarily large size. This strengthens earlier valid R=k+1 proof, which used cliques and cubic-size modulator; earlier proof not needed when this shorter one is adopted. No new claim about source deletion-budget FPT, W[1] membership, or intersection-cliquewidth. No claim of exact two-edge hedges in this reduction. Source and direct registry gate as predecessor, no first claim pending independent reviews.


[Formal lane audit](Audit-Formal.md) · [Energy audit](Audit-Energy.md).

[Actual finite decision-equivalence Lean proof](HedgeForest-Lean/README.md) accompanies the forest construction; complexity-class conclusions remain prose.
