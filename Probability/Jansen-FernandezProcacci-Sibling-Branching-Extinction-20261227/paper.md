# Fernández–Procacci sibling-interacting branching: extinction, expected progeny, and exact weighted generating function

Internally audited theorem (27 December 2026); two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No external acceptance asserted.

## Primary problem and scope

Sabine Jansen, *Cluster expansions for Gibbs point processes*, Adv. Appl. Probab. 51 (2019), 1129–1178, DOI 10.1017/apr.2019.46, arXiv:1807.10725v2, https://arxiv.org/pdf/1807.10725. Printed p.14, §2.5.2, immediately after Proposition 2.12, explicitly asks for its analogue for the Fernández–Procacci (FP) trees of Proposition 2.11. It specifies the sibling-interacting offspring law using B_n and G_q and asks how to infer extinction. Prop. 2.11 (printed p.11) equates convergence of the FP tree generating function for all q with condition (FP_t) at t=0 for a finite nonnegative measurable a. The recursion is Eq. (2.30). Prop. 2.12 itself concerns the distinct Poisson (ordinary tree) branching law. We answer the specified sibling-interacting process, with stronger finite mean and exact weighted total-tree identity.

Let X be the source type space, a standard Borel space equipped with σ-finite activity measure μ(dx)=z(x)λ(dx). Let v be its measurable symmetric nonnegative pair potential, permitting +∞; set f=e^(−v)−1 and φ=|f|=1−e^(−v). Define B_0=1,
B_n(q;x_1,...,x_n)=∏_i φ(q,x_i) ∏_{i<j}(1−φ(x_i,x_j)).
For any nonnegative measurable w, define
G_q(w)=1+∑_{n≥1}(1/n!)∫_{X^n} B_n(q;x)∏_i w(x_i) μ^n(dx).
This is the source G_q(zw) expressed relative to the activity μ, rather than the bare λ. (The source p.14 displays Λ^n; our argument on X or any fixed measurable restriction Λ is identical when the types and activity are consistently restricted.)

Assume there is finite measurable h≥1 with G_q(e^t h)≤h(q), for fixed t≥0, for every q. This is (FP_t) with h=e^a. A version holding μ-a.e. also yields the conclusions for all initial types satisfying the inequality, since every child's marginal is absolutely continuous relative to μ, and the countable descendant tree never visits the exceptional set. All claims below in the pointwise formulation require no exceptional-set qualification.

At q, the offspring law on the disjoint union of symmetric finite tuples has mass density B_n/(n! G_q(1)) relative to μ^n, including empty tuple mass 1/G_q(1). The unordered version is its pushforward; using ordered tuples and uniformly symmetric exchangeable coordinates gives the same multiset. Since 1≤G_q(1)≤G_q(e^t h)≤h(q)<∞, this is a probability law. Independent offspring at each vertex, conditional on type, defines the source multitype branching process; standard Borel measurability follows from nonnegative kernel integration and countable recursive probability kernels. All individuals have finite offspring almost surely. Let Z_k be the number of vertices in generation k, Z_0=1, T the resulting rooted tree, N=∑_k Z_k.

## 1. Direct finite-mean theorem

The positive mean offspring kernel M is determined by Mg(q)=E_q[∑_{children u}g(type(u))] for measurable g≥0. Define the simple interaction operator Dg(q)=∫φ(q,x)g(x)μ(dx). Then M≤D in the ordering of positive kernels, without bounded mean or bounded h assumptions.

Indeed by symmetry and Tonelli,
Mg(q)=[1/G_q(1)]∫ φ(q,x)g(x) μ(dx) × [1+∑_{m≥1}(1/m!)∫ B_m(q;y)∏_{j=1}^m(1−φ(x,y_j)) μ^m(dy)],
where the square bracket is inside the x integration. Each factor in the bracket belongs to [0,1], so the bracket is at most G_q(1). Division proves Mg≤Dg. This is the elementary first moment/activity bound for a repulsive Gibbs offspring law; no novelty claimed for that classical mechanism.

The single-child term of FP gives directly 1+e^t Dh(q)≤G_q(e^t h)≤h(q). In particular e^t Mh≤h−1. Iterating the positive kernel inequality by applying e^t M repeatedly and adding the telescoping differences gives
∑_{k=0}^m (e^t M)^k 1 + (e^t M)^{m+1}h ≤ h.
By the branching property, E_q Z_k=M^k1(q), justified inductively by conditional expectation/Tonelli even before finiteness is established. Monotone convergence yields
E_q[∑_{k≥0}e^{tk}Z_k] ≤ h(q).
At t=0, E_q N≤h(q)<∞, hence total progeny finite almost surely, and extinction follows. At t>0, this gives P_q(Z_k>0)≤e^(−tk)h(q). The theorem applies to the exact FP process, without a finite type space, uniform intensity, strict global contraction, irreducibility, or offspring bounded by a deterministic integer. Combined with source Prop. 2.11, convergence of the FP tree generating function implies extinction, precisely answering the source question, stronger than its requested conclusion.

An alternative proof of extinction, not requiring the repulsive mean bound, uses the product PGF. Let A=h−1. Since ∏_i h(x_i)≥1+∑_i A(x_i), the FP condition yields 1+MA≤G_q(h)/G_q(1)≤h/G_q(1). Hence A−MA≥h(1−1/G_q(1))≥p_q, the probability of nonempty offspring. Telescoping gives expected total number of nonleaf vertices ≤h(q)−1. An infinite locally finite rooted tree necessarily contains infinitely many nonleaves. This proves extinction even for general nonnegative symmetric offspring partition weights when FP holds, regardless of the special repulsive factorization. The stronger expected total population bound above uses that factorization.

## 2. Exact weighted generating-function identity and exponential progeny bound

Define u_0(q)=1 and u_{m+1}(q)=G_q(e^t u_m). It is nondecreasing in m by monotonicity of the power series and u_1≥1, and u_m≤h by induction. Denote T_≤m its first m descendant generations, including root and with no restriction on number of children of vertices in this range. By the product PGF and conditional independence,
u_m(q)=E_q[exp(t∑_{k=1}^m Z_k) ∏_{v:depth(v)<m}G_{type(v)}(1)].
For m=0 both sides equal one. At the inductive step the root factor G_q(1), with its normalized offspring distribution, exactly cancels that normalization, each child contributes e^t and its independent subtree u_m. All products are finite before taking limits. Since t≥0 and G≥1, monotone convergence, together with already-proved extinction, yields
u(q)=lim_m u_m(q)=E_q[e^{t(N−1)} ∏_{v∈T}G_{type(v)}(1)]≤h(q).
In particular E_q e^{t(N−1)}≤h(q). For t=0 the weighted tree product moment is exact and finite.

By monotone convergence in the series/integral defining G, u is the minimal measurable fixed point ≥1 of u(q)=G_q(e^t u), since any supersolution ≥1 dominates the entire iteration. Conversely, if this infinite-depth weighted expression (defined by the above increasing truncations) is finite for every q, the same recursion and monotone convergence make it a finite fixed point ≥1 and hence an FP_t supersolution, proving equivalence. With t=0 this fixed point is exactly the FP tree generating function in source Eq. (2.30): decomposition by root's sibling family and independent subtrees is its stated recursion, and the finite height expansion enumerates every finite rooted tree once with its correct symmetric sibling factor. This also follows from Eq. (2.30) and monotone finite-tree enumeration. Thus the exact probabilistic representation analogous to the ordinary-tree identity following Prop. 2.12 extends to the sibling-interacting law.

## 3. RCM consequence, explicit prior distinction

The separate random connection model (RCM) question is not claimed new. Betsch–Last, *On the uniqueness of Gibbs distributions with a non-negative and subcritical pair potential*, arXiv:2108.06303, https://arxiv.org/pdf/2108.06303, Theorem A.1 explicitly shows nonpercolation and expected cluster size ≤1+g from D(1+g)≤g, under their RCM hypotheses. FP_0 implies exactly that condition with g=h−1. Their main theorem also answers Jansen's separate implication from RCM nonpercolation to Gibbs uniqueness. The following elementary observation is therefore a prior-derived corollary (with generation-weighted version for t>0), not a second solution claim.

For a diffuse Poisson process with activity μ and independent connection probabilities φ, insert a fixed root q. For each reachable vertex y choose no path measurably: simply bound e^{t d_G(q,y)} by the sum of e^{tk} over all simple paths length k linking q to y. Mecke and independent edge probabilities give the expected number of distinct-vertex simple paths of length k at most D^k1(q), via the unrestricted nonnegative iterated kernel. Summing and using 1+e^t Dh≤h proves
E[∑_{y∈C(q)}e^{t d_G(q,y)}]≤h(q).
At t=0, inserted root cluster expected size ≤h, prior A.1; at positive t, exponential graph-radius estimate. If every allowed edge has Euclidean length ≤R, then P(cluster spatial radius ≥r)≤h(q)e^{−t r/R}. By Mecke/exhaustion no infinite cluster among Poisson vertices a.s. under pointwise or μ-a.e. hypotheses. This is an RCM statement, not an assertion about all finite soft-interaction Boolean models.

## 4. Priority, source gates, limits

Primary Jansen PDF direct verified Prop. 2.11 p.11; Prop. 2.12 p.12; p.14 exact sibling B_n/G_q and explicit open question. Exact arXiv 1807.10725 repository search returned no result before investment. Conventional targeted searches for Fernández–Procacci branching process extinction Jansen and sibling branching returned the source and original FP expansion papers, not an exact later answer. Same-author Jansen–Kolesnikov arXiv:2112.13134 (2022), direct full-text searches branching process and percolation no hits; concerns convergence criteria. Betsch–Last theorem A.1 direct reviewed as above. Specialty archive complete coverage unavailable; priority remains provisional and this manuscript is not a certified first resolution.

The main proof is elementary, and depends critically for total mean on extracting a marked child from the repulsive sibling-law partition function. It should be credited as a repulsive-Gibbs first-moment argument rather than as a new general branching-process principle. The distinct mathematical deliverable is application to the exact process and open hypothesis of source p.14, plus finite-mean and minimal fixed point representation. No novelty for FP convergence itself (source Prop. 2.11), ordinary Poisson process extinction (Prop. 2.12), or RCM subcriticality/uniqueness (Betsch–Last).
