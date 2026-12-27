# Linear-size vertex-expansion sparsifiers with linear rather than quadratic dependence

AI-assisted prior-derived manuscript dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional. No novelty claim for classical flow-cut or spectral sparsification theorems.

## Source and prior landscape

Sam Olesker-Taylor and Luca Zanetti, *Geometric Bounds on the Fastest Mixing Markov Chain*, arXiv:2111.05816, https://arxiv.org/pdf/2111.05816, §6 printed p29 / PDF page29, explicitly asks whether one can improve the linear-size vertex-conductance sparsifier guarantee of order Ψ*(G)^2/log n from their fastest-mixing spectral theorem and Batson–Spielman–Srivastava. Their Definition A.2 uses the external vertex boundary ∂S and minimizes |∂S|/|S| over 0<|S|≤n/2. We provide a simple prior-derived improved bound with linear dependence on expansion. This answers the request for a stronger approximation, not the question of optimal sparsifier quality or uniform cut-by-cut relative vertex expansion.

Important existing follow-up: Kwok–Lau–Tung, *Cheeger's Inequalities for Vertex Expansion and Reweighted Eigenvalues*, DOI10.1137/22M1534407, primary manuscript https://cs.uwaterloo.ca/~lapchi/papers/Cheeger-reweighted.pdf, proves the weighted vertex-expansion spectral inequality and improves the original log n in the spectral result to log maximum degree. This already answers the other §6 question on arbitrary invariant distribution and the spectral-gap improvement, and is credited. With spectral sparsification it supplies the competing guarantee ψ²/log(Δ+1) in the uniform case. Our bound is ψ/log n and can be larger when ψ is small; the maximum of the two guarantees is available by choosing the better construction.

The essential established ingredients of this proof are the Leighton–Rao multicommodity flow-cut gap (JACM46(6),787–832,1999), including node-capacitated product-demand versions, and the Bourgain finite-metric embedding (1985) with the standard distance-to-subsets realization (Linial–London–Rabinovich, Combinatorica15(2),215–245,1995). The 2005 Chekuri et al. node-capacitated routing paper https://chekuri.cs.illinois.edu/papers/well-linked.pdf, p6 explicitly credits Leighton–Rao for the O(log k) node flow-cut gap, and proves stronger planar special cases. Batson–Spielman–Srivastava spectral sparsification is likewise strictly prior and already cited by the source. We provide the short metric-duality proof to make the extension and all vertex weights precise; this is not a claim to discover flow-cut theory.

Related 2025 *Streaming and Communication Complexity of Load-Balancing via Matching Contractors*, primary https://cs.uwaterloo.ca/~lapchi/papers/vertex-expansion-sparsifier-conf.pdf, §3.2 Observation3.6 and Remark3.7, studies a stronger different problem: preservation of truncated one-sided expansion for every subset of one bipartite side. Its matching-contractor lower bounds do not directly address global minimum conductance preservation here. No claim of resolving its sparsification questions. Current exact arXiv ID repo search returned zero, targeted conventional queries located the above related papers and source, not a direct identical global linear-size improvement. Priority remains provisional; no first-priority claim.

## Theorem

Let G=(V,E) be a connected finite undirected graph on n≥2 vertices. Let π(v)>0 with Σπ(v)=1. Write

ψπ(G)=min_{0<π(S)≤1/2} π(∂_G S)/π(S),      h=min(ψπ(G),1).

There is an unweighted spanning subgraph H⊆G with O(n) edges satisfying

ψπ(H) ≥ c h/log(n+1),

for an absolute c>0. In the uniform case this is ψ(G)/log(n+1) up to an absolute constant since ψ(G)≤2. This improves the source ψ²/log n guarantee for small ψ and supplies the weighted analogue. A disconnected graph has ψ=0 and trivial conclusion. The support alone matters; intermediate weights need not be retained. We do not claim constant-factor or optimal approximation.

## 1. Separator cover bound

For any cut (S,V\S) orient the smaller π-mass side as S, so π(S)≤1/2. Any vertex cover C of its crossing edges has

π(C) ≥ (h/2)π(S).    (1)

Indeed if π(C)≥π(S)/2 immediate. Otherwise A=S\C has π(A)>π(S)/2 and ≤1/2. A vertex outside A neighboring A is either in C∩S or in C∩(V\S) since C covers every crossing edge; hence ∂_G A⊆C and π(C)≥ψπ(G)π(A)≥hπ(S)/2. This proof works for arbitrary vertex weights and avoids integral/fractional matching issues.

## 2. Metric inequality by coarea and Bourgain embedding

For z_v≥0 assign nonnegative edge length ℓ_z(uv)=z_u+z_v. Let d_z be its shortest-path pseudometric; quotient any zero-distance classes if needed. For any scalar 1-Lipschitz function f on d_z, define S_t={v:f(v)≤t}. Each crossing edge uv has t between f(u),f(v), with |f(u)−f(v)|≤z_u+z_v. Therefore it is covered by one of its endpoints in the set C_t={v:|f(v)−t|≤z_v}. By (1),

min(π(S_t),1−π(S_t)) ≤ 2π(C_t)/h.

The weighted coarea identity for unordered vertex pairs now gives

Σ_{u<v} π(u)π(v)|f(u)−f(v)| = ∫π(S_t)(1−π(S_t))dt
≤ (2/h)∫π(C_t)dt = (4/h)Σ_v π(v)z_v.   (2)

Possible equality at thresholds corresponding to finitely many f(v) does not affect integrals.

Use the classical Bourgain embedding in its standard coordinate form: for any metric on at most n points one can choose a finite family of scalar 1-Lipschitz maps f_j and averaging weights a_j≥0, Σa_j=1, such that

Σ_j a_j |f_j(u)−f_j(v)| ≥ c d_z(u,v)/log(n+1)

for every pair. This is the usual distance-to-random-subset construction with O(log n) scales and repetitions, whose l1 upper bound after averaging follows coordinatewise and lower bound gives distortion O(log n); equivalently use its expected coordinate version. Pull back through the zero-distance quotient. Apply (2) coordinate by coordinate and sum. We obtain

Σ_{u<v} π(u)π(v)d_z(u,v) ≤ C log(n+1)/h Σ_v π(v)z_v.   (3)

No new metric embedding assertion is made.

## 3. Product multicommodity flows with bounded vertex degree loads

Consider an unordered demand π(u)π(v) for every distinct u,v. Seek nonnegative path-flow variables q_{uv,P} over simple u-v paths, satisfying Σ_P q_{uv,P}=π(u)π(v) and minimizing congestion M under

Σ_{u<v,P} q_{uv,P} deg_P(x) ≤ M π(x)  for every x,

where deg_P(x) is 1 at endpoints, 2 at interior vertices of P, zero if absent. This is a finite LP (possibly exponentially many path variables, but all path sets finite). Connectedness ensures feasibility. Its dual maximizes Σ π(u)π(v)D_uv subject to Σπ(x)z_x≤1, z_x≥0, and D_uv≤Σ_{x∈P} z_x deg_P(x) for every path. To verify, multiply the vertex inequalities by z_x, use the demand equalities with free potentials D_uv, and minimize over M and nonnegative path variables; feasibility and boundedness give LP strong duality. The inner path length equals Σ_{xy∈P}(z_x+z_y), so at optimum we can take D_uv=d_z(u,v). Thus (3) proves

M ≤ C log(n+1)/h.    (4)

This is a standard node-capacitated product flow-cut estimate with endpoint charging, here derived to avoid any convention ambiguity. If actual polynomial-time construction is desired, one can use the ordinary polynomial-size per-commodity oriented-edge flow LP (nonnegative flows in both orientations of each undirected edge; vertex load counts in+out, with divergence demands); remove cycles and decompose into simple paths. For rational π the LP admits polynomial-time optimization by standard linear programming; we do not assert exact bit complexity for arbitrary real input.

Let w_e be the total path flow traversing e divided by the upper bound M₀=C log(n+1)/h. Then weighted degree d_w(v)=Σ_{e∋v}w_e≤π(v). For every cut S with 0<π(S)≤1/2, every separated commodity path crosses an edge, so

w(δ(S)) ≥ π(S)(1−π(S))/M₀ ≥ π(S)/(2M₀).   (5)

In particular w has connected support. Notice that the simultaneous cut bound is linear in h, not quadratic as in the previous spectral-gap to conductance bound.

## 4. Spectral sparsification transfers the linear bound to an unweighted support

Apply the classical BSS theorem to this weighted graph to obtain weighted spanning support H⊆G with O(n) nonzero edges and Laplacian quadratic forms satisfying, for all vectors x,

(1/2) x^T L_w x ≤ x^T L_H x ≤ 2 x^T L_w x.

This standard constant-factor variant follows by fixing a sufficiently large constant sparsification parameter and rescaling. Test with indicator of S to preserve its weighted cut sum; test with indicator of {v} to preserve each weighted degree. Thus for π(S)≤1/2,

w_H(δ(S))≥π(S)/(4M₀),   d_H(v)≤2π(v).

Every crossing edge is incident to precisely one external boundary vertex in H; summing its weight and upper bounding by the latter degrees gives

w_H(δ(S))≤Σ_{v∈∂_H S}d_H(v)≤2π(∂_H S).

Therefore π(∂_H S)/π(S) ≥1/(8M₀)≥c h/log(n+1). Forget all weights of H, leaving precisely its support; the external boundary is unchanged. Taking the minimum over cuts proves the theorem.

## Scope and next steps

This is a clean consequence of established metric embeddings/flow-cut and BSS, applied to the explicit Olesker–Taylor–Zanetti sparsifier improvement question. It supplies a simultaneous lower bound on global minimum vertex conductance on O(n) edges, even with arbitrary positive probability vertex weights. It does not preserve the ratio of each individual cut's vertex expansion to its original value, does not imply an improved reweighted spectral theorem beyond the credited literature (the ordinary Cheeger implication from our cut bound would have squared logarithmic loss), and does not establish the optimal loss. For general graphs the related source question of best possible O(n)-edge sparsifier remains open. No public edits.
