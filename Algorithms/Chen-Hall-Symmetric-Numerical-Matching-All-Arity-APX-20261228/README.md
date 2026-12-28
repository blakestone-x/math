# APX-completeness of symmetric numerical matching in every fixed arity by an exact affine optimum identity

Internally audited theorem, 28 December 2026. Three independent cold mathematical/source audits and director reconstruction passed. Companion [numerical compiler and positive approximation gap](Numerical-Compiler-and-Perfect-Gap.md). Chen–Hall arXiv:2612.24779v1 explicitly leaves Max-SNkDM approximation for k≥4 open. Prior Henry Chan Jung, Transoperability No1195 (23 Dec 2026), v1.0.1 DOI10.5281/zenodo.25617419, https://www.transoperability.com/research/1195/ already reports exact all-arity decision hardness and min–max no FPTAS. The public abstract and JSON were checked; full linked PDF was unavailable, so external priority remains provisional. Direct specialty search for maximum-cardinality approximation found no exact match. Source's k=3 APX-completeness and one-live-port compiler are prior. No novelty claim for weighted Hall or decision result.

## Theorem

For every fixed integer k≥3 Maximum Symmetric Numerical k-Dimensional Matching is APX-complete under PTAS reductions (via an explicit L-reduction from MAX-SNP-hard Max-3DM-3), even on unary data and with forced-average tuple target. More generally, for every consistent asymmetric Max-N3DM instance arranged in groups of three with at most one usable (occurring in any legal target triple) item per group, the parent prism compiler gives
 OPT(Max-SNkDM) = n F_k + OPT(Max-N3DM), F_k=4k²+3k−1,
where n is group count, and every destination packing of value v decodes in polynomial time to a source matching of value at least max(0,v−nF_k). Labels and repeated numerical values allowed. This is actual optimum error, stronger than perfect-bound gap.

With bounded 3DM source Max-3DM-3 using the same prior Chen–Hall exact pair compiler (Theorem6.4), separation (Lemma6.5), consistency padding (Lemma D.2), the reduction has explicit L constants α_k=7(87F_k+1)+1, β=1. No polynomial claim in variable k. The source k=3 already APX-complete with better constants; contribution all k≥4.

## 1. Two nonnegative private-capacity certificates

Use parent gadget notation, recalled precisely. Start with simple cubic prism P=C_{2k−1}□K2, subdivide three distinct vertical rungs by distinguished big vertices b1,b2,b3, producing J with |V(J)|=4k+1 and |E(J)|=6k. Marked bigs degree2, other bigs degree3. Subdivide every edge of J by a small vertex to obtain bipartite H; its bigs are vertices of J and smalls its edges. Each edge of H is a private item role. Six central private roles partition the 6k smalls into six groups of size k as in parent class-role construction (two groups per missing color). Each small filler uses its two incident edge roles and its central role, each unmarked big filler its three edge roles, each marked big filler its two edge roles and its one external port. A legal degree≤k triple packing gives local filler multiplicities x_v≥0, with each private incidence at most k. Write f=Σ_v x_v, and x_{b_j} for port-attaching filler count. Canonical degree lock is one copy per small, k−1 per big, giving F_k=6k+(4k+1)(k−1)=4k²+3k−1 local fillers and k−1 fills at each port.

We prove, for every feasible partial local filler collection, the sharp inequalities
 f≤F_k,      f−x_{b_j}≤F_k−(k−1)        (A)
for each j. The equalities hold for canonical counts. Therefore ((k−1)−x_{b_j})_+≤F_k−f, the one-port deficit price.

We need a simple cut property of J. For a subset U of big vertices, let p(U) count marked bigs in U and c(U) be its edge boundary. For every nonempty proper U, c(U)≥2 since J is connected bridgeless. Moreover if c(U)=2, either U or complement is one marked big. Indeed projecting the two cut edges to original prism paths cannot disconnect any original core vertex pair: every proper core cut has ≥3, proved in parent via horizontal cycle parity. Thus all core vertices lie on one side of U, and the other side consists solely of marked big vertices. These are independent and have degree2, so exactly one under cut2. It follows c(U)≥p(U) for every proper U: if p(U)≤2 then bridgeless, and if p(U)=3 then cut2 impossible. Empty subset c=p=0. For U all bigs c=0,p=3, handle separately below.
The neighborhood of U in H comprises J edges with at least one endpoint in U, so
 |N_H(U)|=(3|U|−p(U)+c(U))/2.                         (B)

Assign weights w_e≥0 to each edge role of H via a bipartite fractional transport (flows between big vertices and small vertices). In the first certificate let every big demand one unit and every small demand q=(4k+1)/(6k), totals equal. Transportation exists on H because for every big subset U, demands |U|≤q|N_H(U)|. For proper U, (B) and c≥p give |N_H(U)|≥3|U|/2 and q≥2/3. Full U is equality by choice of q. This is the usual capacitated Hall/max-flow condition (source→bigs capacities demand, big→small infinite, small→sink capacities q). Let each edge-role weight equal its flow. Each central role weight is 1−q≥0. Then every small filler sees total weight q+(1−q)=1, every big filler sees1 on its private edge roles. Multiplying each private degree≤k by its nonnegative weight and summing gives
 f ≤ k [Σ_e w_e + 6(1−q)]
   = k[(4k+1)+6−6q]
   =4k²+3k−1=F_k.
All weights exist rationally, no integrality requirement for a dual certificate.

For the second certificate fix marked big b_j. Give it demand0, every other big demand1, every small q=2/3. Totals 4k both sides. Hall condition is
 |U|−1_{b_j∈U} ≤ (2/3)|N_H(U)|,
equivalent by (B) to c(U)≥p(U)−3 1_{b_j∈U}. If b_j∈U RHS≤0 immediate, if b_j∉U and U nonempty proper then p(U)≤2 and bridgeless suffices, empty trivial. Full U equality. Thus transport exists. Assign edge-role weights flow and every central weight1/3. Every filler weighs one on its private roles except the fixed marked big weighs zero. Summing weighted private degree≤k yields
 f−x_{b_j} ≤ k[4k+6/3]=4k²+2k=F_k−(k−1).
This proves (A), without assumptions on port incidences or how equal-valued ports are assigned. In particular one-Port shortage is always paid by at least the same number of missing fillers. Note total group deficit not needed here; stronger exact local dual property holds.

## 2. Actual-optimum decoder under one-live-port separation

Input asymmetric original numerical instance with n groups (a_i,b_i,c_i), all entries positive, at most one usable source item per group. The parent role/number encoding gives legal catalogue triples partitioned into fillers localized at one private group and mains encoding legal asymmetric target triples. Port attachment uses the same source numerical value in that role as its group's port (may exchange equal-valued labeled occurrences). Each catalogue occurrence has capacity k. Parent padding maps destination k-tuples exactly to degree≤k original triple multiset preserving cardinality, and conversely via bipartite edge-coloring of tuple/occurrence incidence graph. We rely only on parent proof of numerical role/locality and exact padding; no gap bound needed here.

For arbitrary destination packing value v, write f=Σ_i f_i total fillers, h total mains, v=f+h. By (A), f_i≤F_k, so F_k n−f≥0. Fix usable value α of some role A, source occurrence multiplicity r_A(α), main incidences μ_A(α). Let I_A(α) be the local groups whose A port has this value. All such ports usable because equal-valued items in same role interchangeable. Port incidence balance and locality imply
 μ_A(α)+Σ_{i∈I_A(α)} x_{A,i}≤k r_A(α).
Consequently
 (μ_A(α)−r_A(α))_+≤Σ_{i∈I_A(α)} ((k−1)−x_{A,i})_+
 ≤ Σ_{i∈I_A(α)}(F_k−f_i)
by (A). Unusable values have no main incidence and no excess. Sum over all usable values and all three roles. Because each group has at most one usable coordinate, these group sets are pairwise disjoint across every value and role. Therefore all overuse excess sum ≤F_k n−f. Delete a main triple whenever it uses an overused value-role pair, until no overuse. Each deletion reduces at least one existing excess and cannot increase others; at most that many deletions. Assign surviving same-valued role incidences injectively to source occurrence labels. The resulting legal source matching has size at least h−(F_k n−f)=v−F_k n, or empty if negative. Polynomial procedure.

Conversely any source matching of size s extends by adding all canonical local fillers in every group, because each occurrence degree is then at most k (private exactly k, each external port k−1 from own filler and at most one source matching incidence; choose same-group port for canonical filler). This produces F_k n+s legal triples, and parent k-arity padding and relabeling preserve cardinality. Hence optimum identity and exact optimum-error transfer. Source consistent implies forced-average target in parent construction, independently of whether it is perfectly feasible.

## 3. APX-hardness and explicit L-reduction, source prior credit

Use Chen–Hall arXiv2612.24779v1 exact primary directly retrieved https://arxiv.org/pdf/2612.24779. §6 p24–27 Theorem6.4 gives an exact asymmetric pair compiler from nonempty Max-3DM-3 (bounded degree three, APX-hard) optimum K, p edges, producing numerical optimum r+K with r≤p and decoder from numerical matching value s to original value ≥max(0,s−r) (Lemma6.3). Lemma6.5 makes groups one-live with n≤9p, no optimum or decoder change (§6.3 lines1307–1316). Lemma D.2 p54 lines2934–2953 preserves one-live property, pads at most n′≤9n+6≤81p+6 groups to achieve forced-average consistency, and gives exact solution bijection, all numbers polynomial. The source itself applies this pipeline in proof Theorem4.10(c), Appendix D.4 lines2996–3060, to obtain forced-average k=3 APX-completeness. We use solely those already-published components, replacing its k=3 final gadget by our parent prism compiler and inequalities (A).

For p≥1, n′≤87p. Let destination optimum S. Exact identity above gives
 S=F_k n′+r+K=Γ+K,
 Γ=F_k n′+r.
By source Lemma6.1 p≤7K and r≤p, therefore S≤(87F_k+1)p+K≤[7(87F_k+1)+1]K. This is first L inequality with α_k. For any destination solution value v the parent decoder and source compiler decoder give original value ≥max(0,v−F_k n′−r)=max(0,v−Γ). If v≥Γ then K−decoded≤K−v+Γ=S−v. If v<Γ then K−decoded≤K<S−v. Thus second L inequality β=1. The hardness reduction restricts to nonempty instances as in the source. If a total reduction on empty source is desired, use a fixed nonempty class multiset of 2k entries, 2k−1 ones and one three. Its forced-average tuple target is k+1, unattainable by parity, so optimum is zero. All constructions polynomial for fixed k; unary data due source compiler and parent encodings. This proves MAX-SNP-hardness via the displayed L-reduction and hence APX-hardness under PTAS reductions, not just no PTAS, for every fixed k≥3. Membership APX source Proposition3.12 greedy factor k; hence APX-complete. Forced-average scope preserved.

This is distinct from prior Jung exact all-arity decision and no FPTAS for min–max, and from source k=3 approximation result (credited). Direct primary author source and external abstract checked; direct specialty registry screening and three independent cold mathematical audits passed. The complete Jung text remains inaccessible, so priority is provisional. No claims about variable arity, geometric assignment, or min–max PTAS impossibility.