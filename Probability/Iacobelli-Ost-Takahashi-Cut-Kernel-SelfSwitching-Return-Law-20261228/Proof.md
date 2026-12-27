# All cut-convergent inhomogeneous sparse random graphs: exact mean-return and self-switching occupation laws

Candidate, independent mathematical and prior review needed. No public edits. This both corrects a literal coefficient in the latest author preprint (journal theorem formula not independently accessible) and generalizes the model discussed in an exploratory remark. No accepted erratum claimed; same research program, not multiple named solves.

## Source, prior, and scope

Giulio Iacobelli, Guilherme Ost, Daniel Y. Takahashi, *Self-switching random walks on Erdős–Rényi random graphs feel the phase transition*, Stochastic Processes and their Applications 183 (2025) 104589, DOI10.1016/j.spa.2025.104589, arXiv:2310.12355, direct https://arxiv.org/pdf/2310.12355 . The latest author preprint v2 (Feb 5, 2025) Theorem2 gives the limiting occupation measure for a fixed prior on the parameter λ in G(n,λ/n), re-sampling at each return to vertex 1. Remark2 physical p7 explicitly notes reliance on homogeneous expected degrees and difficulty extending to heterogeneous models (Chung–Lu example). Source Eq8 (p7) is Kac's conditional mean first-return identity, including return time1 at isolated root.

Our result extends the normalized mean return law, and thereby occupation, to arbitrary deterministic cut-convergent nonnegative matrices with irreducible integrable kernel limit. Random matrices under explicit UI and probabilistic cut convergence follow. This includes bounded or unbounded integrable iid kernel random graphs, rank-one Chung–Lu-type graphs, and cut-convergent sparse percolations of noncomplete base graphs. The root must be uniform independent of the graph, equivalently use fixed root label after independent uniform relabeling each refresh, or a fixed label in exchangeable random graphs. No assertion for fixed prescribed exceptional vertex in nonexchangeable graph. The published journal's accessible text confirms its definitions, Kac formula and phase-transition description; its full theorem formula was not accessible via the indexed tool, so all literal formula corrections below are explicitly for arXiv v2.

Direct structural prior is substantial: Bollobás–Janson–Riordan, *The phase transition in inhomogeneous random graphs*, RSA31 (2007), arXiv:math/0504589, Thm3.5 giant edge count and Thm9.10 type measures; their *The cut metric, random graphs, and branching processes*, Ann Probab 38 (2010), arXiv:0901.2091, Thm1.1 giant uniqueness, Lemma2.1 large entry removal; and *Duality in inhomogeneous random graphs, and the cut metric*, Random Structures Algorithms 38 (2011), arXiv:0905.0434, Thms1.1–1.2 and Cor1.3 giant-deleted graph and edge count. We use these exact results, not claim novelty for structural graph limits, degree Poisson approximation, Kac, or renewal reward. Distinct synthesis: normalized quenched mean return distribution including degree-dependent atoms, annealed coefficient and self-switching law at full cut-kernel generality. Exact-source live repository search 2310.12355 returned zero. Indexed source and descriptive self-switching/inhomogeneous/Chung–Lu searches located original and earlier self-switching general process, no matching kernel extension. Priority remains provisional.

## 1. The theorem

For each n let A_n=(a_ij) be a symmetric deterministic nonnegative n×n matrix, zero diagonal. On [n] include edges independently with probabilities min(a_ij/n,1), calling the simple graph G_n. Identify A_n with its usual equal-cell step kernel on [0,1]². Assume δ_cut(A_n,κ)→0 for a symmetric nonnegative integrable kernel κ with irreducible limit (the zero kernel is allowed separately). Put μ=Lebesgue on [0,1], λ(x)=∫κ(x,y)dμ(y). Let q(x) be extinction probability of the multi-type Poisson branching process with intensity κ(x,y)μ(dy), and let s(x)=1−q(x), S=∫s. Set λ_0(x)=∫κ(x,y)q(y)dμ(y); then q(x)=exp(−[λ(x)−λ_0(x)]) a.e.

Let V_n uniform in [n] independent of G_n. Simple random walk starts there and τ_n is first return (defined as1 if isolated). Define the conditional mean R_n=E[τ_n|G_n,V_n]. Let
\[
 e_\kappa=\frac12\iint\kappa(x,y)[1-q(x)q(y)]\,d\mu(x)d\mu(y),
 \qquad
 h_k=\int\big[\mathsf P_{\lambda(x)}(k)-q(x)\mathsf P_{\lambda_0(x)}(k)\big]d\mu(x),\quad k\ge1,
\]
where \(\mathsf P_z(k)=e^{-z}z^k/k!\). Then h_k≥0, \(\sum_{k\ge1}h_k=S\) (since the k=0 difference vanishes). If S>0,
\[
 R_n/n \ \Longrightarrow\ Z,\qquad
 \Pr[Z=0]=1-S,\quad \Pr[Z=2e_\kappa/k]=h_k\ (k\ge1).
\tag{1}
\]
Indeed the empirical conditional law over uniform root in each graph converges weakly in probability to this deterministic measure. For S=0 the limiting probability law is δ_0. Moreover
\[
 \lim n^{-1}E\tau_n=F(\kappa)
 =2e_\kappa\sum_{k\ge1}\frac{h_k}{k}.
\tag{2}
\]
This is positive exactly when \(\|T_\kappa\|>1\), including infinite norm, and zero otherwise. This is a theorem for the distribution of the **conditional mean** R_n, not the actual return time τ_n/n. The expectation identity is annealed. All statements are unchanged for random A_n convergent in cut metric in probability, provided \(\{\sum_{ij}a_{ij}/n^2\}_n\) is uniformly integrable for the expectation assertion; empirical law does not require UI.

## 2. A degree limit for arbitrary cut-convergent arrays

For completeness prove the only extra graph statistic needed rather than assuming a degree LLN not stated in the cut paper. Given deterministic arrays B_m→W in cut metric with W integrable, BJR 0901.2091 Lemma2.1 allows truncation at M(m)=o(m), removing entries of total o(m²); diagonal is set zero at o(m²) cost (truncated diagonal≤m M(m)). Couple edge indicators using common uniforms; expected number of changed edges≤m^{-1}∑|b_ij−b'_ij|=o(m). The empirical degree distribution and any bounded function of degree changes by at most 2 times number of changed edges divided by m, negligible in L¹. Hence may assume max b_ij=o(m), diagonal0.

The step function of row means Λ_m(x)=m^{-1}∑_j b_ij converges in L¹ to the row-mean function λ_W after suitable measure-preserving relabeling: if ||W_m−W||_cut→0, then
\[
 \int |\int (W_m-W)(x,y)dy|dx\le 2\|W_m-W\|_\mathrm{cut}
\]
by splitting positive and negative row difference and taking the second set all of [0,1]. Thus the empirical row mean law tends to λ_W(U). For each vertex degree D_i a sum of independent Bernoullis, the Poisson approximation in total variation is ≤∑_j(b_ij/m)^2. Its average is at most (max b_ij/m)(∑b_ij/m²)=o(1), since kernel integrals converge. Therefore for every bounded test H on nonnegative integers, expected empirical degree average converges to ∫E H(Poi(λ_W(x)))dx. The Poisson mixture is continuous as function of its mean; boundedness and L¹ convergence suffice.

Concentration follows by Efron–Stein: resampling one edge affects the empirical average by at most 4||H||∞/m, and only if the edge changes (probability≤2p_ij). Summed over pairs variance O(m^{-2}∑p_ij)=O(1/m). Thus convergence in probability holds. For random arrays with cut convergence in probability, use subsequence principle on the conditional deterministic input laws to obtain the same empirical result, since all deterministic sequences with the given convergence satisfy the bounds. No assumption on maximal untruncated entry.

## 3. Joint degree and giant membership via exact duality

For S>0 irreducible κ, BJR 0901.2091 Thm1.1: largest connected component C_1 satisfies |C_1|/n→S, second largest is o_P(n). BJR 0905.0434 Thm1.2: graph outside C_1 couples w.h.p. to graph generated by random matrices of size m= n−|C_1|, cut-converging to the dual kernel. Explicitly dual type measure is μ_q=q μ/Q, Q=1−S>0, kernel κ_dual=Qκ as a kernel on μ_q (paper's normalization). Thus its row mean is λ_0(x)=∫κ(x,y)q(y)dμ(y). We have Q>0 because λ<∞ a.e., so q≥exp(−λ)>0 a.e. Degrees of vertices outside C_1 are exactly their degrees in the induced remaining graph.

Apply §2 first to the full graph, then the coupled complement, where m/n→Q. For each k≥0 the fraction of vertices in C_1 with degree k tends in probability to
\[
 \int\mathsf P_{\lambda(x)}(k)d\mu -Q\int\mathsf P_{\lambda_0(x)}(k)d\mu_q=h_k.
\]
Algebra with q=exp(−(λ−λ_0)) gives \(h_k=\int e^{-\lambda}(\lambda^k-\lambda_0^k)/k!\ge0\), h_0=0. Sum over k gives S, by monotone convergence. The same argument applies directly to bounded test H without summing singletons. This proof works even if κ is merely integrable, no finite second-degree moment.

BJR 0905.0434 Cor1.3 gives e(C_1)/n→eκ in probability. To control smaller components' edge counts, we may use the BJR 0901.2091 Lemma2.18 small-set edge result; alternatively derive it as follows. For deterministic arrays, let D=D_{V_n}. By §2 its law converges to mixed Poisson λ. Direct expected mean converges to ∫κ because the truncation removes total o(n²), implies \(\lim E D=E[\mathrm{Poi}(\lambda(U))]\). Nonnegative first-moment convergence plus weak convergence yields UI of D. Then for any vertex subset of size≤εn, its total degree divided by n is ≤K ε + n^-1∑D_i1(D_i>K); the expectation of the latter tends uniformly to0 as K↑∞. Thus whp all o_P(n)-size components have o_P(n) edges, using the second-largest bound and letting first n→∞, then K→∞. For random matrices conditional subsequence principle proves the same convergence in probability without UI of matrix mass. For S=0 largest component itself is o_P(n) by BJR, so all edge counts/n vanish jointly.

## 4. Return law, mean, and self-switching occupation

Kac on connected finite component gives exactly R_n=2e(C(V_n))/D_{V_n} for D≥1 and R_n=1 if D=0. On C_1, R_n/n differs uniformly from 2eκ/D by ≤2|e(C_1)/n−eκ|. Outside C_1 its maximum over roots tends to zero in probability by preceding uniform small-component bound. Consequently for every bounded continuous test on R_n/n, the empirical average converges to the law of (1): degree fractions converge, total giant fraction→S, and high k remainder bounded by the tail mass (using convergence of degree law or simply points 2eκ/k→0). If S=0 same argument gives point mass at0. Since R_n/n≤1/n+2e(G_n)/n, UI follows for deterministic matrices from ∑p_ij=O(n) and Var(e(G_n))≤∑p_ij, and for random matrices under stated UI of normalized total weight (conditional variance≤conditional mean, and normalized noise tends to0 in L² whenever expected weight uniformly bounded). Thus expectation converges to (2). If S>0 giant edge mass eκ≥S>0 by connectedness or BJR, and h_k nonnegative sum S, so F>0. BJR survival criterion gives asserted threshold.

Now let θ vary in a measurable parameter space with prior probability ν. At each return independently draw θ, sample a graph from its corresponding n-vertex model, independently uniformly relabel if nonexchangeable, and start the next excursion from vertex1. As in source, for fixed n cycles are iid and lengths have finite first moments, bounded in conditional mean by 1+n(n−1). The renewal reward strong law gives limiting time occupation measure
\[
 \nu_{n,\infty}(d\theta)= E_\theta[\tau_n]\,\nu(d\theta)/\int E_\vartheta[\tau_n]\nu(d\vartheta).
\]
For general parameter sets assume measurability of conditional models and expectations, pointwise ν-a.e. cut convergence to irreducible integrable κθ (or zero) and any integrable dominating bound on Eθ[τ_n]/n. For example if sup_n Eθ ∑a_ij/n²≤H(θ) integrable, and normalized weight UI for each θ, the bound follows from the Kac inequality above. If ν{||Tκθ||>1}>0, dominated convergence gives total variation convergence to
\[
 \nu_{\infty,\infty}(d\theta)=F(\kappa_\theta)\nu(d\theta)/\int F(\kappa_\vartheta)\nu(d\vartheta).
\tag{3}
\]
Total variation is stronger than the source's setwise convergence for each Borel set; no result at all-subcritical prior where normalized denominator vanishes. Time limit first, then n. The measure is concentrated on supercritical kernel parameters (topological support may include their boundary; no stronger support equality stated).

For iid kernel types x_i with integrable symmetric κ, empirical step matrix cut-converges in probability to κ: approximate κ in L¹ by finite rectangular step functions on a finite measurable partition, whose sampled block proportions converge; sampled average of |κ−κ_step| over off-diagonal iid pairs has expectation ≤||κ−κ_step||_1, so Markov and approximation prove cut convergence. Also normalized total weight is average of integrable pair values, converges in L¹ to ∫κ by truncation and bounded U-statistic LLN, hence UI. This covers rank-one κ=θw(x)w(y) with Ew<∞, including unbounded weight, and exact threshold θ E w²>1 (allow infinity). If w vanishes on a positive-measure subset and is not identically zero, let b=P(w>0)∈(0,1). Every zero-weight vertex is isolated. The positive block has random size m with m/n→b; conditional on m its types are iid under μ_+=μ(·|w>0), and the effective matrix for probabilities divided by m is (m/n)θw_iw_j, cut-converging to the irreducible kernel bθww on μ_+. Its branching process row intensity is unchanged, since bμ_+ is the restriction of μ to positive weights. Thus q and λ below are the full-space expressions with q(0)=1, λ(0)=0. Giant edge mass/n is b times edge mass/m, and the unconditional root probability in the positive block is m/n→b; applying the block result gives exactly (1)–(2) with full-space integrals, since h_k(full)=b h_k(block) and eκ(full)=b eκ(block). For expectation, the original total-weight UI established above applies and obviates any division by small m; if w=0 a.e., every return has length1 and the normalized limit is zero. In that model q(w)=exp(−θw β) with β=E[w(1−q(w))], λ=θw Ew, λ0=θw E[wq(w)], and eκ=(θ/2)[(Ew)²−(Ewq)²]. No truncation assumption on w beyond finite mean. In ER homogeneous κ≡λ, q=ηλ constant; (2) gives
\[
 F(\lambda)=\lambda(1-q^2)e^{-\lambda}
 \sum_{k\ge1}\frac{\lambda^k-(\lambda q)^k}{k!k}.
\]
This differs from the literal source coefficient. Set Rλ=E[(1+Pois λ)^−2]; the identity λRλ=e^{-λ}∑_{k≥1}λ^k/(k!k), together with q=e^{-λ(1−q)}, gives
\[
 F(\lambda)=\lambda^2(1-q^2)(R_\lambda-q^2R_{\lambda q}).
\tag{4}
\]

## 5. Exact homogeneous source correction and location

For any fixed λ>1, giant size/n→ζ=1−q and giant edges/n→λ(1−q²)/2, and conditioned on the fixed root's degree m (whose limit is Poi λ), membership in the giant has asymptotic probability 1−q^m. These are classical ER/branching facts, with the latter also source Lemma4. Thus Kac Eq8 independently yields (4) on the source's very same fixed-label root (exchangeability), with total-edge/n UI as above. Our full cut theorem is not necessary for this direct homogeneous derivation.

Theorem2 of arXiv:2310.12355v2 physical p6 states the coefficient
\[
 f_{\rm print}(\lambda)=\lambda^2(1-q)[R_\lambda+q(1+q)(R_\lambda-q^2 R_{\lambda q})].
\]
Subtraction from (4) is exactly
\[
 f_{\rm print}-F=\lambda^2(1-q) q^2[R_\lambda+(1-q^2)R_{\lambda q}]>0
 \quad(\lambda>1).
\]
In particular, it is not a differing convention or merely a constant common to all λ. As λ↓1, ζ∼2(λ−1) by Taylor expansion of the branching fixed point. Since
\[
 E[(1-q^D)/D;D\ge1]/\zeta\to1-e^{-1}
\]
by dominated convergence (the quotient ≤1), (4) gives \(F(\lambda)\sim8(1-e^{-1})(\lambda-1)^2\). The printed f is instead asymptotic to \(2R_1(\lambda-1)\), \(R_1>0\). Their ratio diverges at threshold and is finite at any fixed λ>1, so a prior on two supercritical points, one sufficiently close to 1 and the other fixed, gives different normalized occupation probabilities. The qualitative concentration on supercritical values remains true.

Two exact errors in the author preprint derivation can be localized (not just inferred from a contradictory asymptote).

* On physical pp8–9, proof of Lemma1, term b in Eq9 is correctly derived as the UNCONDITIONAL expectation
\[
 B=p E\left[\frac{1_{D\ge1}}D\,\frac{(n-M)(n-1-M)}{n-1}\right],\quad M=|C(1)|.
\]
Indeed the complement event 2 not in C(1) is already included by the factor (n−M)/(n−1), using symmetry. But the lemma statement and later Eq17 label this as the conditional expectation given 2 notin C(1), and Eq15 consequently multiplies it again by P(2 notin C(1)). Correct Eq9/Eq15 is \(E\tau_n=1+(n-1)(A-B)\), where \(A=E[d(2)1_{D\ge1}/D]\), no additional factor on B.
* On physical p15, the source explicitly uses \(P(2\notin C(1))=1-(EM-1)/(n-1)\) but then gives its limit q. In fact EM/n→ζ² by exchangeability and giant size limit: M/n is asymptotically ζ on the event of root giant membership, which has probability ζ, and negligible otherwise. Thus the correct probability limit is 1−ζ², not q.

Keeping the source's otherwise correct Lemma5 (physical pp12–14), write Δ=Rλ−q²R_{λq}. Their weighted component moments give
\[
 E[1_{D\ge1}M^r/(D n^r)]\to \zeta^r \lambda \Delta,\quad r=1,2.
\]
Eq16 gives A→λ²Rλ. Expanding the correct B above at p=λ/n yields \(B\to\lambda^2 R_\lambda+\lambda^2\zeta^2\Delta-2\lambda^2\zeta\Delta\). Subtracting gives \(A-B\to\lambda^2\zeta(2-\zeta)\Delta=F\), exactly matching the independent giant-edge proof. Thus neither error is needed in the corrected calculation and no other source estimates are disputed.

Journal DOI10.1016/j.spa.2025.104589 accessible indexed text confirms same model and Kac identity and abstract's qualitative conclusion; full published Theorem2 equation could not be accessed. Accordingly the literal discrepancy is asserted only for latest author preprint arXiv:2310.12355v2; no accepted erratum, no claim that the uninspected final typeset equation is identical. The positive phase criterion and source's earlier renewal-reward mechanism are not new.

No general fixed-label law in nonexchangeable populations or first-order critical-window rate claimed.
