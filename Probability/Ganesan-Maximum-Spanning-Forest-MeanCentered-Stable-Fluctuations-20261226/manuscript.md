# Mean-centered stable fluctuations in every Ganesan geometric maximum-spanning-forest regime, 1<α<2

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [geometry-audit.md](geometry-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 caad1137782f7137be06ee122555558fca5ebafea101abf3005b9e9f140b7efe. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

Candidate Dec 26 2026. Companion to the sharp component-density/LLN and α≤1 stable proofs in the same source program, not an additional named problem count. Primary G. Ganesan arXiv:2608.08529v1, §2, Eqs2.1–2.3 and Thm2.1, https://arxiv.org/html/2608.08529v1, independently checked: independent positive weights and Bernoulli retention, bounded above/below density in Euclidean square; original bounds on the largest component tree under logarithmic-degree connectivity, upper bound tail condition exponent >2. The broader fixed-dimensional norm and all diverging expected degree forest model is as in parent. Prior Ganesan arXiv:2609.26162 concerns mark-dependent edge costs, not this independent-weight model; standard regular variation, stable Poisson convergence, Kruskal layer cake, and Efron–Stein credited. Fresh exact source-ID GitHub searches in blakestone-x/math and lefttosolve2/open-math-agents returned zero indexed results; independent title/author and maximum-spanning-tree heavy-tailed stable-fluctuation searches retrieved original and related marked-graph papers but no exact theorem. Priority provisional, no outside acceptance.

## 1. Main result (actual mean centering, no geometry fluctuation condition beyond model)

Let X_i be iid on [0,1]^d with density f bounded above and below by positive constants, K the unit ball of a fixed norm of volume v, r_n→r∈[0,1], 0<r_n≤1, and independent Bernoulli p_n retention of eligible edges {i,j} with X_j−X_i∈r_n int K. Each pair has an independent iid positive weight W, independent of location and retention. Set d_n=n r_n^d p_n→∞, and let F_n be the maximum spanning forest weight (one spanning tree per component); τ_n the maximum tree weight of a largest component. Let Q(w)=P(W>w)=w^-α ℓ(w) for large w with 1<α<2 and slowly varying ℓ. Choose quantiles B_n,A_n with d_n Q(B_n)→1 and n d_n Q(A_n)→1. Define
 κ_n=(n−1)/(2n r_n^d) P(X_2−X_1∈r_n int K), κ_n→κ_r.
Then κ_0=(v/2)∫f², and for r>0 the limit is P(X_2−X_1∈r int K)/(2r^d). In particular κ_r∈(0,∞).

**Theorem.** For every sequence d_n→∞ and r_n→r as above, including n-scale d_n, arbitrary bounded measurable nonconstant f, and fixed positive radii, one has
 (F_n−E F_n)/A_n ⇒ Z_α,
where Z_α is the mean-zero spectrally positive α-stable random variable with characteristic exponent
 log E exp(iu Z_α)=κ_r∫_0∞(e^{iux}−1−iux) α x^{-α−1}dx.
In particular E exp(−s Z_α)=exp(−κ_r Γ(1−α)s^α) for s≥0. The same convergence holds jointly with the extreme selected edge-weight point process vaguely away from zero: its limit is a Poisson point process Ξ of intensity κ_r α x^{-α−1}dx, and 
 Z_α=lim_{ε↓0}[∫_{x>ε} x Ξ(dx)−κ_r α/(α−1) ε^{1−α}].
The compensated small jumps converge in L² and almost surely, while large jumps have finite first moment. The full ranked mass no longer converges in ℓ¹ on this scale because the forest has nonnegligible mean of order nB_n ≫ A_n; no ℓ¹ claim.

If d_n≥M log n for sufficiently large fixed M (depending on model constants and α), then the same theorem holds with τ_n−Eτ_n in place of F_n−EF_n. With mere asymptotic connectivity, EF_n remains a valid deterministic center for τ_n in distribution, but replacing it by Eτ_n requires the stronger failure-tail estimate shown below. Below connectivity no largest-component law asserted.

The key geometric issue is the Efron–Stein location term. A crude incident-weight Lipschitz bound would give n d_n²(EW)², which can exceed A_n² in dense regimes. The actual low-threshold rank is deterministic whenever its graph is connected; controlling only the high-threshold rank changes restores the stable phase uniformly at every d_n.

## 2. Extreme PPP and exact rank decomposition

The expected retained edge count is n d_n κ_n. The limit κ_r follows from integrated translation continuity at r=0 and boundary-null/dominated convergence at positive r. Joint extreme PPP follows from the same direct factorial-moment proof as the α≤1 companion: k distinct pairwise disjoint edges contribute product of asymptotic intensities by independence, while an overlapping edge graph with v' vertices and c components contributes at most
 C_k n^{c−k}(n r_n^d)^{v'−c−k}.
Indeed constrain geometry along one spanning forest of that graph, each edge contributes at most C p_n Q(A_n)=O((n²r_n^d)^-1), and v'−c≤k. Overlap means c<k; nr_n^d≥d_n→∞. Independent Poisson factorial moments in any finitely many disjoint bins bounded away from zero and tail counts above R give vague PPP and upper-tail tightness. Expected adjacent pairs of retained edges with weights exceeding εA_n are O_ε(1/n), so those edges form a matching with probability→1, hence all are kept by descending Kruskal. This gives identical selected/eligible extreme point processes away from zero, with no graphon independence approximation for overlapping labels.

Write E_n(w) for the threshold edge count, J_n(w)=n−C_n(w) for threshold graph rank, and D_n(w)=E_n(w)−J_n(w)≥0. Exact Kruskal layer cake gives F_n=∫_0∞J_n(w)dw. Every rejected threshold edge has a shared endpoint with another threshold edge, hence D_n(w)≤2 × number of adjacent edge pairs. Conditional on the common location, edge eligibility/weight/retention events independent with uniform geometry probability at most C r_n^d. Therefore
 E D_n(w)≤C n d_n² Q(w)².                                      (1)

Choose δ=1/(2α), T_n=B_n n^δ. Potter quantile inversion gives
 A_n/B_n=n^{1/α+o(1)}, T_n/A_n=n^{-1/(2α)+o(1)},
 d_n Q(T_n)=n^{-αδ+o(1)}=n^{-1/2+o(1)}.
The ratio claim applies even when d_n rises subpolynomially, by applying Potter upper and lower ratio bounds between B and A, using Q(A)/Q(B)∼1/n. Karamata on Q² of index −2α gives
 A_n^-1 E ∫_{T_n}∞ D_n(w) dw
 ≤C n d_n² T_n Q(T_n)²/A_n
 =n^{-1/(2α)+o(1)}→0.                                         (2)
Let F_n^cap=∫_0^{T_n}J_n(w)dw, actual max forest with min(W,T_n) weights. Let S_n=Σ_eligible (W−T_n)_+. Then there is the exact identity F_n=F_n^cap+S_n−∫_{T_n}∞D_n(w)dw, and the final term, centered or not, is negligible in L¹ after normalization A_n. All finite n expectations exist since EW<∞.

## 3. Capped-forest Efron–Stein: eliminating geometry fluctuations at all degrees

Write U=min(W,T_n). For edge-variable resampling (Bernoulli and W for one pair), the value difference is bounded by the sum of its old/new capped weights if geometric. This follows by comparing maximal forest values on the complete graph with absent edges of weight zero, or by threshold rank Lipschitz. Summing squared contributions over O(n²) edges gives O(n d_n E U²). For resampling one location X_i, only its incident edges can change eligibility. With no geometry refinement, squared value difference has expectation ≤C[d_n E U²+d_n²(E U)²] by conditional independence of incident weights given the central position, applied separately to old and new graph and (a+b)²≤2a²+2b². Thus total old bound is Cn[d_n E U²+d_n²(EU)²].

The first term is always negligible:
 n d_n E U²/A_n² ≤C n d_n T_n² Q(T_n)/A_n²
 = n^{-(2−α)/(2α)+o(1)}→0,                                   (3)
by Karamata E min(W,T)²=2∫_0^T wQ(w)dw=O(T²Q(T)) and quantile ratio. EW finite.

To handle the second term, use the following deterministic split at each n. Put K0=3. If B_n≤(log n)^4, Potter (e.g. ℓ(B)≥c B^-1 eventually) implies d_n=1/Q(B_n)·(1+o(1))≤C (log n)^{4(α+1)}, so the crude bound's second term divided by A_n² is
 ≤C n^{1−2/α+o(1)}·polylog(n)→0,
using A_n/B_n=n^{1/α+o(1)} and B_n→∞.

On the other branch B_n>(log n)^4 define L_n=B_n/(log n)^3→∞ along the branch. Potter at L_n,B_n with ε=α/2 gives
 d_n Q(L_n)≥c (log n)^{3α/2}≫log n.
The threshold graph at L_n is therefore connected with failure probability O(n^-D) for every prescribed fixed D, for all large n along this branch. Here the elementary cell proof, also in parent, is important: tile by side 1/ceil(C_K/r_n) with C_K large enough that equal and face-adjacent cells are mutually geometric. Number cells O(r_n^-d)≤O(n), all occupancies m≥c n r_n^d except failure O(n exp(−c n r_n^d)). Conditional on locations, inside-cell threshold ER graph retention q=p_n Q(L_n), and disconnected event bounded by union of smaller cuts Σ_{j≥1}(n exp(−qm/2))^j≤2n exp(−c d_n Q(L_n)). Each adjacent cell pair has no edge with probability ≤exp(−q m m')≤exp(−c d_n Q(L_n)). Union gives O(n² exp(−c d_n Q(L_n))) including occupancy failures, hence any polynomial exponent D. This bound also holds in the independently resampled-location graph because it has the same marginal distribution; no independence of the two connectivity events is needed.

On the event both old/new threshold graphs are connected at L_n, their ranks are BOTH identically n−1 for every w≤L_n (monotonicity). Since L_n<T_n, the difference of capped forest values is exclusively the integral over [L_n,T_n] of rank changes. Changing one incident edge changes threshold rank by at most one, so by summing over all old and new affected edges, the absolute difference is at most the sum of old and new retained/geometrically eligible incident weights with magnitude (U−L_n)_+, bounded above by Y=U 1{W>L_n}. On the exceptional event both capped forest values are at most nT_n, so their difference is bounded by nT_n. Conditional on each central position, Y-marked eligible incident weights are independent, with first and second moments at most C r_n^d p_n EY and C r_n^d p_n EY², respectively. Hence the sum of position Efron–Stein squared differences is at most
 Cn[d_n E Y²+d_n²(EY)²]+C n³ T_n² n^-D.
The first is controlled by (3), since Y≤U. The last is o(A_n²) for D>4. The second is small because Karamata with α>1 gives EY≤E[W 1{W>L_n}]≤C L_n Q(L_n). Potter in the reverse direction bounds
 d_n E Y≤C d_n L_n Q(L_n)≤ C B_n (log n)^{3(α−1+ε)}
for any fixed ε>0 (e.g. ε=1). Thus its normalized contribution is
 ≤C n B_n² polylog(n)/A_n²=n^{1−2/α+o(1)} polylog(n)→0.
Both branches yield Var(F_n^cap)/A_n²→0 and the centered capped forest is negligible in L². This uses actual connectivity ONLY at a low weight threshold where effective degree ≫log n, forced whenever B_n is large. The other branch works below global connectivity, and no extra geometric fluctuation hypothesis has been introduced.

## 4. Centered high excess stable limit

Let H_n=Σ_eligible W 1{W>T_n} and N_n=E_n(T_n); S_n=H_n−T_n N_n. Independent disjoint edges and shared-position bounds give
 Var N_n≤C[n d_n Q(T_n)+n d_n²Q(T_n)²].
Consequently T_n² Var N_n/A_n²→0: first term is (3), and second is
 n(T_n/A_n)²[d_nQ(T_n)]²=n^{-1/α+o(1)}.
Thus (S_n−ES_n)/A_n and (H_n−EH_n)/A_n have same limit.

For fixed ε>0 eventually T_n<εA_n. The PPP gives 
 A_n^-1 Σ_eligible W1{W>ε A_n}⇒∫_{x>ε} x Ξ(dx),
including unbounded upper tail by expected count above R, and ordinary Karamata gives exact expectation limit
 n d_n κ_n E[W1{W>εA_n}]/A_n → κ_r α/(α−1) ε^{1−α}.
Indeed E[W1{W>x}]=x Q(x)+∫_x∞Q and α>1. For U_ε=W1{T_n<W≤εA_n}, centered intermediate sum V has variance at most C[n d_n E U_ε²+n d_n²(EU_ε)²] because distinct disjoint edges are independent and covariance of overlapping edges bounded by product geometry bound times (EU_ε)². The first normalized term has limsup ≤ C ε^{2−α} by truncated second moment and regular variation at εA_n relative to A_n. The second normalized term tends to zero:
 d_n E U_ε≤ C d_n T_n Q(T_n)=B_n n^{δ(1−α)+o(1)},
 so n d_n² (EU_ε)²/A_n² ≤n^{1−2/α+2δ(1−α)+o(1)}→0.
The exponent is strictly negative for 1<α<2, each summand negative or nonpositive. Therefore ε↓0 after n→∞ makes V/A_n negligible in probability (even in second moment in double limit).

The compensated PPP small jumps converge in L² and a.s. as ε↓0, since ∫_0^1 x² κ_r α x^{-α−1}dx<∞; large jumps have finite first moment as α>1. Hence by converging-together, (H_n−EH_n)/A_n⇒Z_α. The same approximation jointly gives vague extreme PPP and centered mass: restrict to any fixed bins away from zero along the truncation; the remaining mass error is controlled in probability, and a countable determining family yields joint convergence. Standard compensated Poisson exponential formula yields the displayed characteristic exponent. The Laplace exponent is obtained by integration by parts:
 ∫_0∞(e^{-sx}−1+sx)α x^{-α−1}dx
 = s∫_0∞(1−e^{-sx})x^{-α}dx=−Γ(1−α)s^α.
The Laplace identity follows directly from this convergent compensated integral (not assumed by distributional convergence of finite-n Laplace moments). The stable law has mean zero since compensated small jumps are L² mean zero and large compensated jumps finite mean zero. Combining centered exact rank decomposition (2) with centered Fcap and count concentration proves actual mean-centered theorem.

## 5. Largest component and scope

On actual connectivity τ_n=F_n, so any theorem with deterministic centering EF_n transfers in distribution if P(disconnected)→0. For the actual mean Eτ_n, choose p0∈(1,α). Parent LLN moment bound gives ||F_n||_{p0}≤C nB_n; alternatively directly by layer cake, ||J_n(B_n s)/n||_{p0}≤min(1,C s^{-(α−ε)/p0}) for s≥1, integrable with α−ε>p0. Since τ_n≤F_n and equality on connectivity, Hölder gives
 |EF_n−Eτ_n|/A_n≤ C nB_n/A_n · P(disconnected)^{1−1/p0}.
The cell bound at actual graph effective degree d_n≥M log n gives P(disconnected)=O(n^-D) with D arbitrarily large by taking fixed M sufficiently large. Since nB_n/A_n=n^{1−1/α+o(1)}, choose D>(1−1/α)/(1−1/p0) to make mean difference o(A_n). Joint point process convergence likewise transfers on connectivity. Without that quantified failure probability, no Eτ_n claim.

No precise deterministic replacement for actual EF_n at scale A_n without further assumptions is claimed; first-order EF_n∼nB_n C_r(α) by parent, which is not automatically an A_n-accurate center. No normal CLT at α≥2, moment convergence beyond this weak limit, arbitrary mark-dependent edge costs, correlated weights, unknown geometry beyond fixed norm/bounded density, or largest-tree claim below connectivity. No Lean or external-review claim. The substantive improvement over naive stable approximation is the actual threshold connectivity cancellation of vertex-location fluctuations, allowing mean-centered stable law at every diverging degree rather than a restricted sparse-degree range.
