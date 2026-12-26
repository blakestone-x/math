# Exact polynomial recovery from a noisy random intersection projection, including independently deleted genuine clique edges

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `603db8f7595d814fc977fcd5f1c1c0e811111d56cd75f32fab0b8a426d5d1188`. No external peer review or settled priority.

Independently internally audited companion to exact all-intensity sublinear-label theorem, frozen19511B SHAb5639689fb0b87de9f2c58545a715ec2870e985f76be7828fc30259fee225891, Dec26 2026. Same program, no separate solve count. Source Bresler–Guo–Polyanskiy–Yao arXiv2502.14988 §3 items2–3 asks feasibility of clique recovery in RIG and noisy hypergraph projections. This paper addresses the RIG model with independent edge observation errors, including true-edge deletions, only under the explicit sufficient conditions below. Prior Göbel–Ruff–Schiller arXiv2511.20376v6 Nov26 2026/COLT2026 (https://proceedings.mlr.press/v336/gobel26a.html) Definition1.1 observes all genuine edges and adds independent background noise on other pairs, and studies separate adversarial robustness; Theorems1.3,1.5,8.1 and PropositionC.4 credited. Their baseline noise model is not an independent deletion channel acting on all genuine clique edges. No claim outperforming their robust guarantees for adversarial deletion of all noise edges or all density regimes. Current conventional exact source/title/independent true-edge deletion and RIG recovery queries found this GRS prior, related hidden-subgraph/hypergraph inference papers, not the exact direct decoder below. Priority provisional.

## Model and theorem

Let R be n×m iid Bernoulli(p) incidence matrix, m≥log² n, m=o(n), mp² bounded. For distinct i,j write E_{ij}=1_{S_i∩S_j≠∅} true edge. Observe binary Y_{ij}=Y_{ji}, conditionally independent across unordered pairs given R, with known probabilities
\[
 \Pr(Y_{ij}=1|E_{ij}=0)=q_{ij},\quad
 \Pr(Y_{ij}=0|E_{ij}=1)=r_{ij}.
\]
All q_{ij},r_{ij} deterministic in [0,1], not necessarily equal across pairs. Assume fixed ε>0 with
\[
 |\Delta_{ij}|=|1-q_{ij}-r_{ij}|\ge\epsilon,\quad q=\max_{i<j}q_{ij}.
\]
In particular any fixed independent deletion rate r<1 in the pure deletion model q=0 is allowed, and symmetric bit-flip rate e<1/2 bounded away1/2 is allowed. If the channel flips edges more often than not, negative Δ also fine. Observe only graph and known probabilities/n,m,p. Suppose
\[
 \frac{n p²}{q+mp²+p\log n}\gg\log n. \tag{N}
\]
Then the entire column multiset of R is deterministically recoverable in polynomial time whp, even after arbitrary further edge edits, chosen with full knowledge of R and Y, provided the edit graph has max degree b=o(np). Probability of success over original random draw is uniform over all such secondary adversaries.

**Vanishing-retention extension.** If q_{ij}=0 for all pairs but retention τ_{ij}=1-r_{ij} may vanish with n, set τ=min τ_{ij}>0. It suffices instead that
\[
 \frac{n p²\tau^3}{mp²+p\log n}\gg\log n,\tag{D}
\]
and any additional local edits satisfy b=o(np τ³). Thus even a decreasing fraction of genuine clique edges may be retained and exact recovery still guaranteed in suitable sublinear regimes. These are sufficient, not claimed sharp noisy thresholds. The singleton obstruction from the noiseless parent remains universal for any independent channel depending only on E, but we make no noisy all-intensity matching optimality claim.

## Proof: exact deconvolution of small-set nonneighbor probabilities

For each pair let the affine score
\[
 h_{ij}(y)=\frac{1-r_{ij}-y}{\Delta_{ij}},\qquad y\in\{0,1\}.
\]
Conditionally on latent bit E, expectation of Y is q+Δ E, so
\[
 \mathbb E[h_{ij}(Y_{ij})|E_{ij}]=1-E_{ij}.
\]
This is ordinary inverse binary-channel weighting, not a novel general estimator. The key here is its exact variance control and simultaneous recovery of the RIG small-set union sizes.

For any subset A of 1,2 or3 different vertices and j∉A define
\[
 Z_{A,j}=\prod_{i\in A}h_{ij}(Y_{ij}),\quad
 \overline Z_A=(n-|A|)^{-1}\sum_{j\notin A} Z_{A,j}.
\]
Given only rows S_i for i∈A, remaining rows independent and the observed edge channels between each outside j and A independent across j; within one j, channels conditional on row data independent across i. Thus Z_{A,j} independent (not necessarily identically distributed because channel parameters vary) given the root rows, and
\[
 \mathbb E[Z_{A,j}|(S_i)_{i∈A}]
 =\Pr(S_j\cap\bigcup_{i∈A}S_i=\varnothing|S_A)
 =(1-p)^{u_A},\quad
 u_A=|\cup_{i∈A}S_i|.
\]
No assumption of independence among the latent adjacency bits E_{ij} within one j; the conditional channel product expectation handles exactly that dependence.

As parent, with probability1-o1 all root row sizes ≤C(mp+log n), hence every u_A≤3C(mp+log n), and p u_A=O(1). On such root tuple, grid (1−p)^u spacing immediately above and below u_A at least c_0 p>0, uniform. We use only conditional bounds for root sizes, not conditioning on the full good-size event (which would alter outside-row distribution), and then union bound.

Fixed-channel-gap variance: |h_{ij}|\le ε^-1, so |Z|≤ε^-3. Let B event all true E_{ij}=0 and all observed Y_{ij}=0 over roots i∈A. Its conditional complement probability ≤p u_A+3q: any true adjacency iff outside row intersects union, probability ≤p u_A; with no true adjacency, false positives each ≤q. On B all h(0)=1+q_{ij}/Δ_{ij}, so |Z−1|≤C_ε q by finite telescoping of ≤3 factors and |Δ|≥ε. On B^c bounded |Z−1|≤1+ε^-3. Therefore conditional variance
\[
 {\rm Var}(Z_{A,j}|S_A)\le \mathbb E[(Z_{A,j}-1)^2|S_A]
 \le C_\epsilon(q²+q+p u_A)
 \le C'_\epsilon(q+mp²+p\log n).
\]
This variance does NOT incur an additive constant merely because true edges are deleted at a constant rate: such deletion noise occurs only if there is a true edge in the first place. That distinction is what allows sparse graphs and small planted label sizes.

Apply Bernstein to independent bounded variables with this variance maximum and envelope ≤2ε^-3 after centering. For target accuracy c_0p/6 the error probability ≤
\[
 2\exp[-c_\epsilon n p²/(q+mp²+p\log n+p)].
\]
Condition (N) makes exponent ≫log n. Thus simultaneous nearest-grid recovery over <3n³ choices A, with margin at least c_0 p/3. Under further adversarial edge edits of degree b, at most 3b outside vertices' products change for each A, regardless of choices or correlations. Bounded product alteration ≤2ε^-3 yields average discrepancy O_ε(b/n)=o(p); all nearest-grid decodings still exact. No need the adversary to preserve existing clique edges (only its degree budget matters).

As parent, exact unions give pair and triple intersections, then independent F₂ column-rank argument since (N) implies np≫log² n and m=o(n). Exact rational matrices D_i=T_i[B,B] Q_B^-1=A diag(R_i) A^-1, all simultaneous binary eigenspaces split via linear algebra, reconstruct columns. Algorithm deterministic polynomial for rational known channel parameters of polynomial input bit lengths. Score products and averages may be computed with common denominator bit length bounded by sum of O(n²) input rational lengths (polynomial); computed estimated union sizes are integers, then previous exact rational complexity. If parameters supplied approximate, choose probability errors sufficiently small to preserve O(p) margin; fixed-gap inverse scores are uniformly Lipschitz in parameters. No need to reconstruct observed noisy edge graph exactly; we reconstruct latent incidence and can then compute its true projection. Output adjacency consistency check must compare with observation under stipulated channel, not require equality with Y (omit this noiseless diagnostic on noisy input).

## Vanishing retention proof

For pure deletion q=0 and τ_{ij}=1-r_{ij}>0, h_{ij}(Y)=1-Y/τ_{ij}. A true nonedge implies Y=0 and h=1 deterministically. A true edge implies E h=0 and E h²=(1−τ_{ij})/τ_{ij}≤τ^-1. Given outside and root row sets, if all true nonedges then Z=1; otherwise with k≥1 true edges (k≤3), E Z=0 and independently E Z²≤τ^-k≤τ^-3. Therefore conditional on root rows, with t=(1−p)^{u_A},
\[
 {\rm Var}(Z|S_A)=\mathbb E Z²-t²
 \le t+(1-t)\tau^{-3}-t²
 \le 2(1-t)\tau^{-3}\le 2p u_A \tau^{-3}.
\]
Envelope |Z|≤τ^-3. Bernstein at c_0p/6 gives exponent ≥c n p² τ³/(mp²+p log n+p), as claimed in (D), which also ensures np≫log²n. Additional adversary product change ≤2τ^-3 and number≤3b, giving average perturbation ≤6 b/(n−3)τ^-3=o(p) by stated budget. Thus union decoding and tensor reconstruction remain valid. The same polynomial bit bound holds for rational τ_{ij}>0 supplied exactly. Example m=n^α, 0<α<1, p=Θ(m^-1/2) (constant latent edge density), τ=n^-γ with γ<(1−α)/3 and suitable fixed exponents: n/m·τ³=n^{1−α−3γ}≫log n; np τ³/log n=n^{1−α/2−3γ}/log n≫log n. No observed false positives; true edge fraction vanishes polynomially, yet exact labels recover. Another example any fixed α, p=Ω((nm)^−1/2), τ constant>0, q=0: both n/m and np/log n polynomial, so covers full NRS main parameter range despite independent deletion of fixed fraction true edges. No claim for arbitrary q simultaneously too large, unknown channels, or sharp necessity of τ³.

## Priority and limitations

GRS stronger adversarial setting removes/spoofs different edge classes; its robust guarantees not subsumed by ours. Distinct point: explicit deterministic low-order graph statistic plus exact binary tensor algebra gives a direct sufficient guarantee for known independent false positive and false negative channels, heterogeneous across pairs, including vanishing true-edge retention with q=0. It also clarifies the variance scaling when only true edges can be deleted. No all-m larger model or exact noisy threshold claim, no hardware or data demonstration; external verification/priority provisional.