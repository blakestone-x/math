# Stable extreme-weight phases of Ganesan's Bernoulli random geometric maximum spanning forest, including the critical Pareto correction

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical and primary-source checks: [stable-geometry-audit.md](stable-geometry-audit.md), [stable-formal-audit.md](stable-formal-audit.md). Frozen pre-status SHA-256 fc86eaff6e8f9493342f973081127c03cd7e8b0935513577cf1f231589f98147. Historical candidate wording below describes pre-audit state; internal audit complete. Novelty and external review remain provisional. See [priority review](priority-screen.md).

Candidate December 26 2026. Companion to the independently audited Ganesan component-density/regular-tail α>1 and Weibull paper (source note frozen manuscript Primary G. Ganesan arXiv:2608.08529v1 §2 Eq2.1–2.3 and Thm2.1, https://arxiv.org/html/2608.08529. His upper order bound assumes a tail ratio with exponent s>2; here the previously untreated α≤1 regimes have stable, not LLN-type, fluctuations, with exact critical centering. Standard stable Poisson point process theory, Kruskal layer cake and Efron–Stein are prior, not claimed new. Same-author marked-graph arXiv:2609.26162v1 addresses cost depending on vertex marks and edge weights, with growth/variance phase results, exact stable laws here for independent edge weights and geometric eligibility distinct; primary abstract directly checked. Related classical graphon branching and MST prior as in parent. Conventional independent source/title, infinite-mean max spanning tree, Pareto stable fluctuation searches yielded no exact matching result; direct repo source-ID search still zero before freeze. Priority provisional. No new named count or general graph/hardware claim.

## 1. Exact statements

Use parent model: X_i iid bounded above/below density f on S=[0,1]^d, fixed norm ball K with volume v, geometric radius r_n→r∈[0,1], independent Bernoulli p_n retained eligible edges, independent iid positive W. d_n=n r_n^d p_n→∞. F_n maximum spanning forest weight, τ_n maximum tree weight of largest component. Let
  κ_n=(n−1)/(2n r_n^d) P(X_2−X_1∈r_n int K).
Then κ_n→κ_r>0: for r=0, κ_0=(v/2)∫f², by integrated L¹ translation continuity; for r>0, κ_r=P(X_2−X_1∈r int K)/(2r^d) by boundary-null and DCT. Expected eligible retained edge count equals n d_n κ_n exactly.

For regularly varying tail Q(w)=P(W>w)=w^{-α}ℓ(w), 0<α≤1, let A_n satisfy n d_n Q(A_n)→1. Such generalized quantile tends∞ and exists by regular variation. Let Ξ be PPP on (0,∞) with intensity κ_r α x^{-α−1}dx.

**Theorem A (0<α<1).** F_n/A_n⇒Z_α:=∫ x Ξ(dx), a.s. finite and strictly positive, with LT E exp(−s Z_α)=exp(−κ_r Γ(1−α)s^α), s≥0. The same for τ_n if d_n≥M log n with large enough constant M as in parent (connectivity w.h.p.). More strongly the ranked selected edge weights/A_n converge jointly in ℓ¹ to sorted Ξ atoms; tails invisible in total mass. No finite first moment is claimed.

**Theorem B (α=1, any slowly varying ℓ).** Let B_n satisfy d_n Q(B_n)→1 and choose fixed δ∈(0,1/4). Let T_n=B_n n^δ and F_n^cap denote maximum forest when all eligible weights are capped by T_n. Define the finite deterministic center
 M_n=E F_n^cap + n d_n κ_n E[(W−T_n) 1{T_n<W≤A_n}].
Then
 (F_n−M_n)/A_n⇒Z_1, where
 Z_1=∫_{x>1} x Ξ(dx)+lim_{ε↓0}[∫_{ε<x≤1}x Ξ(dx)−κ_r log(1/ε)].
The compensated small-jump limit exists in L² and a.s. along ε→0 by the square-integrable Poisson martingale. It is the completely right-skewed 1-stable law with characteristic exponent
 log E exp(iu Z_1)=κ_r∫_0∞[e^{iux}−1−iux 1_{x≤1}] x^-2 dx.
This center includes exact finite model geometry and capped forest expectation, not a claim of an elementary universal centering for arbitrary slowly varying tails. The theorem also covers index-one distributions with finite full mean. Same τ_n law under parent connectivity condition, using the same deterministic center.

**Theorem C (exact pure Pareto index1).** Suppose Q(w)=1/w for w≥1 and W≥1 a.s. Then B_n=d_n and A_n=n d_n can be chosen exactly. Define h_r(t)=lim component fraction under threshold nr_n^d q=t as in parent. Let
 D_r=∫_0^1[1−h_r(s^-1)]ds−κ_r
     −∫_1∞[κ_r/s−1+h_r(s^-1)]ds.
Both integrals finite. Then
 F_n/(n d_n)−κ_n log n⇒Z_1+D_r.
In particular F_n/(n d_n log n)→κ_r in probability. The centered κ_n, rather than merely its limit κ_r, is necessary to state the second-order limit without a radius/density convergence-rate assumption. Same τ_n on connectivity-scale condition. For r=0, write λ(x)=v f(x), h as homogeneous Poisson GW component function (parent Eq1). Then
 D_0=∫ f(x) λ(x)[K_1−1/2−(1/2)log λ(x)]dx,
 K_1=∫_0^1[1−h(s^-1)]ds.
This provides explicit geometric entropy correction at the stable fluctuation scale. There is no claim to center an α1 distribution by its infinite mean.

## 2. Extreme retained edges: joint PPP and matching structure

Call e eligible retained if geometry satisfied and Bernoulli(p_n)=1. For x>0 fixed, probability an individual edge is eligible retained and W>A_n x equals p_n P_geo Q(A_nx). Expected count over all unordered pairs→κ_r x^-α. In fact the point process Σ_eligible δ_{W/A_n}⇒Ξ vaguely away from 0, with upper-tail tightness. A direct factorial moment proof works uniformly in all radii: for any fixed finite disjoint bins bounded away from0 (including upper rays), the contributions to a mixed falling factorial moment indexed by k distinct pairwise vertex-disjoint edges factor (independent disjoint label sets and edge variables), and the number is asymptotic to (n²/2)^k. Each marked bin has regular-variation probability difference tending prescribed intensity after scaling, hence disjoint-edge contribution is the product of the limiting intensities. For overlap configurations, view the k edges as simple graph with v' used vertices and c components (all contain an edge). There are O_k(n^{v'}) label choices. Geometry spanning forest with v'−c edges bounds joint geometry probability by (C r_n^d)^{v'−c} via leaf integration, ignoring additional geometry constraints. Each edge retention plus weight in its indicated bin probability ≤C_k p_n Q(A_n)=O((n² r_n^d)^-1). Thus the total overlap contribution for this graph type is
 O_k(n^{v'−2k} (r_n^d)^{v'−c−k})
 =O_k(n^{c−k}(n r_n^d)^{v'−c−k}).
Since v'−c≤k and nr_n^d→∞, this is O(n^{c−k}); overlap means c≤k−1. Finite graph types, total o(1). This proves joint factorial moments, hence independent Poisson limit by moment determinacy and tightness (fixed all moments provide UI). Expected number above R tends κ_r R^-α as fixed R→∞, giving upper-tail tightness. Continuous limiting intensity ensures no atoms at test bin endpoints, so the usual finite-bin convergence yields PPP convergence on (0,∞).

In particular for fixed ε>0, probability of two retained edges with weight>ε A_n sharing an endpoint is O(n³ r_n^{2d} p_n² Q(ε A_n)^2)=O_ε(1/n). Thus high edges form a matching with probability tending1. Descending Kruskal selects every such edge, since no cycle among them even before connecting the lower-weight components. Hence selected versus all eligible edge PPP agree above every fixed ε in the limit. No iid assumption on positions conditional on overlapping labels was made; leaf geometry exact upper bound suffices.

## 3. α<1 proof (and ℓ¹ ranking)

For small eligible weights, expectation of total normalized mass below ε A_n is exactly
 n d_n κ_n E[W 1{W≤ε A_n}]/A_n.
By Karamata with index −α, truncated first moment ∼α/(1−α)·(ε A_n) Q(ε A_n) as n→∞ at fixed ε. Thus limsup equal constant κ_r α/(1−α) ε^{1−α}→0. Markov, also for selected subset, implies small jumps negligible in probability. For the PPP the expected total mass below ε is that same constant. Large jumps above R rare by expected count bounds. On [ε,R], convergence of point process and no atoms at deterministic boundaries yields joint finite counts, weights and sorted lists (continuous mapping away ties; limiting tiebreaking moot), plus total mass. Removing lower tail gives ranked sequence convergence in ℓ¹: for finite truncations the sorted sequences padded zeros converge in distribution in ℓ¹, and their distances from full sequences are exactly the omitted tail masses (on event no >R atom). Double truncation yields result. Summation is continuous on ℓ¹. Poisson Laplace functional and integration by parts:
 ∫_0∞(1−e^-s x) α x^{−α−1}dx=Γ(1−α)s^α.
This proves Theorem A. Connectivity transfers all distributional assertions since F_n=τ_n and selected extreme lists agree on connected event (chosen maximal Kruskal tree; any max tree edge-weight multiset has same threshold counts, thus tie invariant). Standard stable convergence for iid weights prior; new graph-specific proof preserves actual geometric dependence and forest selection.

## 4. α=1 general stable center

We use three elementary estimates. By regular variation between B_n and A_n, A_n/B_n=n^{1+o(1)}. For proof Potter gives for each η>0 large B and A≥B, ratios Q(A)/Q(B) bounded above/below by constant(A/B)^{-1±η}; ratio is (1+o(1))/n. Thus log(A/B)/log n→1. Since d_n≤n, also B_n≤n^{1+o(1)} and A_n≤n^{2+o(1)} by quantile inversion and ℓ slow. Hence ℓ(B_n),ℓ(A_n),ℓ(T_n)=n^{o(1)} (log growth ratio bounded), and d_n=B_n n^{o(1)}. In particular T_n/A_n=n^{-1+δ+o(1)}→0 and d_n Q(T_n)=n^{-δ+o(1)}. All n^{o(1)} statements apply along arbitrary d_n→∞, even much slower than power n.

First, for graph above weight w let E_n(w) count edges, J_n(w)=n−C_n(w) its rank (Kruskal count), D_n(w)=E_n(w)−J_n(w)≥0 its rank deficit. Every discarded edge shares a vertex with another edge; the number of edges with such neighbor is at most twice the number of adjacent edge pairs (wedges), hence E D_n(w)≤C n d_n² Q(w)^2 by uniform geometry mass upper and independence conditional on central vertex. Therefore
 E∫_{T_n}∞ D_n(w)dw / A_n
 ≤C n d_n² T_n Q(T_n)^2/A_n
 = n^{-δ+o(1)}→0,
using Karamata for Q² exponent−2; constants can absorb initial n. By Kruskal layer cake F_n^cap=∫_0^{T_n}J_n(w)dw exactly, so
 F_n=F_n^cap+Σ_eligible(W−T_n)_+ +o_P(A_n),
where error nonpositive (difference is −∫ deficit) and even absolute expectation o(A_n). Valid also for ties. Capped maximum forest value equals maximum tree value on the complete graph with absent edges assigned zero, so Lipschitz in absolute coordinate weight changes with constant1 in ℓ¹: compare maximizers in each direction. This observation supports the next variance bound without knowing actual selected degrees.

Second, show F_n^cap−E F_n^cap=o_P(A_n) using Efron–Stein over independent X_i and pair variables (Bernoulli, W). Put U=min(W,T_n). For pair variable resampling, value difference ≤geometry indicator·(Z U+Z' U'), expected squared ≤C r_n^d p_n E U²; sum over O(n²) gives C n d_n E U². For position X_i resampling, only incident eligibility changes, total difference ≤sum capped retained incident weights old+new. Conditional on X_i, the old incident weights are independent (other positions and edge variables independent), mean each≤C r_n^d p_n E U, second moment each≤C r_n^d p_n E U² uniformly X_i; same for new. Thus each position contribution E difference²≤C[d_n E U²+d_n²(E U)²], and overall
 Var F_n^cap≤C n[d_n E U²+d_n²(E U)²].
For index1, E U²=2∫_0^T w Q(w)dw=O(T ℓ(T))=T n^{o(1)}. E U≤n^{o(1)} because for any η>0 tail Q(w)≤Cη w^{-1+η} for w≥1, and T≤n^{1+δ+o(1)}, so limsup log(EU)/log n≤η(1+δ) for all η; finite positive mean truncated gives lower bound. Therefore variance≤n B_n² n^{δ+o(1)}, and divided A_n² equals n^{-1+δ+o(1)}→0. Likewise edge count N_T=E_n(T_n) has variance ≤C[n d_n Q(T_n)+n d_n² Q(T_n)²]: individual variances and covariance only for shared endpoint, each joint probability≤C r_n^{2d}p_n² Q². Multiplying T_n²/A_n² gives n^{-1+δ+o(1)}+n^{-1+o(1)}, hence T_n(N_T−E N_T)/A_n→0 in L². For the tiny correction to centering below, T_n E[E_n(A_n)]/A_n→0 since expected number above A_n bounded and T_n/A_n→0.

Third, let S_n=Σ_eligible W1{W>T_n}. Its deterministic truncated compensation is C_n^tr=n d_n κ_n E[W1{T_n<W≤A_n}]. For fixed ε∈(0,1) eventually T_n<ε A_n. Upper PPP convergence gives
 A_n^-1 Σ W1{W>ε A_n} − n d_n κ_n E[W1{ε A_n<W≤A_n}]/A_n
 ⇒ ∫_{x>ε} x Ξ(dx)−κ_r log(1/ε).
Here truncated expectation limit follows vague regular variation over [ε,1] (no boundary atom in limiting measure), equivalently partial integration; upper-unbounded sum convergence justified by rare count above R. Small intermediate centered sum V_n=Σ W1{T_n<W≤ε A_n}−E[...] has variance ≤C[n d_n E Y²+n d_n²(EY)²] for Y=W1{T_n<W≤ε A_n}, using independent disjoint edges and shared-location joint upper bound exactly as above. For fixed ε, E Y²≤2∫_0^{ε A_n}wQ(w)dw∼2 ε A_n ℓ(ε A_n); normalized first term limsup≤C ε (since n d_n Q(A_n)→1). Second term /A_n²→0 since EY≤E min(W,A_n)=n^{o(1)}, d_n=B_n n^o. Thus centered intermediate small sum negligible as ε↓0 after n→∞ in probability. Compensated PPP limit exists by Poisson independent increments and ∫_0^1 x² κ_r x^-2 dx<∞; confirms S_n/A_n−C_n^tr/A_n⇒Z_1. Since Σ(W−T)_+=S_n−T N_T, and difference between C_n^tr−T E N_T and n d_n κ_n E[(W−T)1{T<W≤A}] is −T E E_n(A)=o(A), combining all three estimates proves (F−M)/A⇒Z1. Characteristic exponent by standard compensated Poisson formula. This exact deterministic center uses only a finite capped expectation and truncated single-edge moment, valid whether full mean exists or not.

## 5. Pure Pareto explicit center and critical correction

For W≥1 exact Q(w)=1/w, B_n=d_n, A_n=n d_n. The previous PPP compensated-sum proof remains valid with cutoff B_n instead of T_n (B/A=1/n, variance small-jump estimate unchanged). Define S'_n=Σ eligible W1{W>B_n}. Its compensation below A is exactly n d_n κ_n ∫_{B}^A(w·w^-2)dw=A_n κ_n log n. Hence S'_n/A_n−κ_n log n⇒Z1. Now instead of neglecting the forest deficit above B (not negligible at critical scale), compute it via exact component-density law:
 (F_n−S'_n)/A_n
 =∫_0^1 (J_n(B_n s)/n) ds−E_n(B_n)/n
   −∫_1∞ D_n(B_n s)/n ds. 
Indeed F=∫J and S'=B E_n(B)+∫_B∞ E_n(w)dw; all finite random weights a.s. For every fixed s>0 eventually B_n s≥1, threshold nr^d q=d_n Q(B_n s)=1/s. Parent component law gives J_n/n→1−h_r(1/s) in L²; near s0 first integral bounded by1, DCT gives convergence in L¹. For s≥1, E_n(Bs)/n expectation exactly κ_n/s; variance O(n) for fixed s by shared-edge covariance bound (n d Q=O(n), n d²Q²=O(n)), so convergence L² to κ_r/s. Thus middle term→κ_r, deficit fraction pointwise L¹→κ_r/s−1+h_r(1/s). Nonnegativity by definition. Uniform domination E D_n(Bs)/n≤C/s² via wedges (no branching at diverging s needed), yielding L¹ integral convergence by Minkowski and DCT. It proves (F−S')/A→D_r in L¹ and Slutsky gives exact shift theorem. 
For shrinking radius h_r(1/s)=∫ f(x) h(λ(x)/s) dx, κ_r=1/2∫ f λ. Rewrite D_r=lim_R[∫_0^R(1−h_r(1/s))ds−κ_r log R]−κ_r, and change variable s=λ(x)u. Homogeneous h(1/u)=1−1/(2u) exactly for u≥1, so for R≥max λ finite, inside integral λ(x)[K_1+(1/2)log(R/λ(x))]; subtract κ log R, then κ. Gives stated formula D_0. No hidden rate of κ_n→κ_r invoked. Leading in probability dividing centered tight random variable by log n and κ_n→κ_r. 
All transfer from F_n to τ_n only when connectivity probability→1, e.g. large d_n≥M log n from parent proof; no moment matching of τ needed for distributional statements. At smaller d_n→∞ we assert forest theorem only.

## 6. Boundaries
This coherent α≤1 extension completes missing stable regime for actual independent positive-edge weight graph. Previous α>1 LLN and Weibull centered LLN are different scales; no claim here for centered α∈(1,2) stable fluctuations or CLT at α≥2. No arbitrary geometry-dependent edge cost, no disconnected largest tree transfer, no source literal conjecture count. Standard regular variation/PPP and Efron–Stein credited; exact component law already established independently in parent and credited, classical branching prior. No outside acceptance or first theorem claim.