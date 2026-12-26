# HMM minimax prediction in all observation-dominant alphabets: large-state completion and sharp leading lower constant

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source audits passed: [energy-audit.md](energy-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 789801a58db2b5c1a25d6c9bcb21e85343755c1196825320c919189cfcf4a1ce. The historical candidate wording below describes pre-audit state; internal audit is complete. Priority remains provisional; neither Lean formalization nor human peer review is claimed. See [priority review](priority-screen.md). 

Candidate, 26 December 2026. Primary source Yanjun Han, Tianze Jiang and Yihong Wu, *Prediction from compression for models with infinite memory, with applications to hidden Markov and renewal processes*, COLT 2024, PMLR247:2270–2307, arXiv:2404.15454, https://proceedings.mlr.press/v247/han24a/han24a.pdf. Their Theorem1.1 bounds stationary HMM prediction when n≥C k(k+ℓ) and lower bounds for ℓ≥k,n≥kℓ (or n very large compared to k). Here k hidden states, ℓ observation alphabet. We complete the complementary large-alphabet and intermediate regimes when ℓ≥k≥2, obtaining all-regime minimax order without mixing assumptions. The marker-synchronization lower bound and refined large-code entropy bound are added; source small-regime result, its stationarity/memory reduction Proposition2.1/3.1 and Eq14, and latent/emission coding Proposition3.2 are prior. This is a separate HMM extension from Han–Jana–Wu 2023 §6 Markov conjecture, not an assertion that the 2024 source explicitly conjectured exactly our formula.

Current direct ordinary and indexed specialist searches for title/author large-observation HMM prediction retrieved source and adjacent HMM/entropy work, not a competing exact completion. Live repo exact source arXiv2404.15454 and quoted title zero at selection/freeze. No settled priority or external review claim. Scope ℓ≥k≥2, stationary hidden chain; small observation alphabet ℓ<k and complexity lower bound untouched.

## 1. Result

Let Z_t stationary Markov chain on k hidden states with arbitrary transition kernel; conditional on hidden states, X_t independent on [ℓ] with unknown state-specific emissions. Observing X_1^n, predictor Q of X_{n+1} is compared under expected KL to actual conditional law P_θ(X_{n+1}|X_1^n), where θ specifies hidden transition and emission laws. Let R_HMM(n,k,ℓ) be minimax over all such stationary models as in source Eq(2), and Red_HMM(n,k,ℓ) the minimax trajectory average KL redundancy for length n.

For ℓ≥k≥2 and n→∞, uniformly in both alphabets,
 R_HMM(n,k,ℓ) ≍ F(kℓ/n),    F(x)=x log(1+1/x)+log(1+x),      (1)
with universal multiplicative constants. In the missing large-alphabet regime kℓ/n→∞, more precisely set
 r=kℓ/n, L=log(min{ℓ,r}).
Then
 (1−o(1))L ≤ R_HMM(n,k,ℓ)
 ≤ (1+o(1)) min{ log ℓ, log r+log(1+k²/n) },                 (2)
and the same bounds for Red_HMM(n,k,ℓ)/n. Thus both are Θ(L)=Θ(log r) because r≤ℓ² for n≥1. In either of the subregimes
 log(1+k²/n)=o(L),  or  log ℓ∼L,
we get the sharp leading constant
 R_HMM(n,k,ℓ)∼L,       Red_HMM(n,k,ℓ)∼n L.                 (3)
No sharp coefficient claimed when transition and emission terms both comparable and label cap nonleading. All o(1) terms concern stated diverging ratio sequences with n→∞. The small-regime prediction rate in (1) is prior Theorem1.1, not new. We make no corresponding small-regime redundancy equality claim.

## 2. Upper bound by exact row-type entropy and prior HMM memory reduction

Define U(D,N)=D log(1+N/D)+N log(1+D/N), D,N>0 (U=0 at N=0). For b independent parameter rows each categorical on q letters, with total N observations and row counts N_i, sequential add-one probability assignment has log likelihood ratio versus arbitrary rows at most
 Σ_i log binom(N_i+q−1,q−1) ≤ U(b(q−1),N).
Proof: row ML likelihood ≤∏ N_ij!/N_i! by multinomial probability bound; divide by add-one row code; binomial coefficient upper bounded by entropy using binomial probability≤1 and Jensen over row N_i (derivative of U with respect to N is log(1+D/N), decreasing). This is the exact refined entropy expression used in the preceding Han–Jana–Wu 2023 Markov extension; basic code and method prior.

Encode a complete joint hidden/observed trajectory Z_1^N,X_1^N by independent add-one codes for k hidden transition rows of size k and k emission rows of size ℓ, and initial hidden state uniformly. The true joint distribution obeys pointwise likelihood-ratio bound
 log P_θ(Z_1^N,X_1^N)/Q(Z_1^N,X_1^N)
 ≤ log k + U(k(k−1),N−1)+U(k(ℓ−1),N).                       (4)
Sum both joint probability assignments over latent sequences to preserve ratio bound for observed marginals Q_X. Thus Red_HMM≤the same bound (indeed pointwise redundancy). This code construction is source Proposition3.2; only retention of both entropy terms in each row is new to this parameter regime.

By source Proposition2.1, Proposition3.1 and Eq14, a stationary HMM predictor has worst-case expected KL bounded by [Red(Q_{X_1^{n+1}})+log k]/n, the extra log k memory bound. Therefore
 R_HMM≤[2 log k+U(k(k−1),n)+U(k(ℓ−1),n+1)]/n.              (5)
Uniform observation predictor gives independent cap log ℓ; uniform code gives Red_HMM/n≤log ℓ. Since ℓ≥k, both U terms ≤U(kℓ,n+1) by monotonicity in both arguments (differentiate, or use entropy formula). Except negligible initial log k/n, (5) is O(F(kℓ/n)); absorb that term when kℓ≤n using kℓ≥log k, and when kℓ>n using split k≤n versus k>n (if latter, kℓ/n≥k). This proves universal upper in (1).

For r→∞, U(k(ℓ−1),n+1)/n=log r+O(1)+o(log r) because first term≤n+1 and (ℓ−1)/ℓ→1; U(k(k−1),n)/n≤1+log(1+k²/n). Initial log k/n is o(L): if r≥√k, L≥(1/2)log k using ℓ≥k; else n≥k^{3/2} and log k/n→0. Together with uniform cap, this proves precise upper in (2) for prediction and redundancy. No claim that the code can be evaluated in polynomial time when k,ℓ grow; statistical rates only.

## 3. Lower bound by a marker in a stationary hidden cycle

Assume n≥2 (large sample asymptotic anyway) and very large ratio r=kℓ/n. Put k_0=min(k,n)≥2. Use only k_0 hidden states, arranged in a deterministic directed cycle with uniform random initial phase. Any remaining hidden states are unused (zero stationary probability), allowed in the source unrestricted stationary model. Reserve one observation symbol 0 as a unique deterministic marker at one hidden state. At each of the other k_0−1 states independently choose a uniformly random size-d subset S_i of the other L_0=ℓ−1 letters, with d chosen below. Emission law at that state is uniform on S_i, independent draws conditional on hidden cycle and sets. This is a stationary HMM with at most k states, valid without irreducibility assumption; θ consists of independent hidden support sets. The deterministic-cycle emission-prior method is already related to source's lower-bound strategy; the specific synchronization marker gives actual next-symbol conditional law and avoids an entropy loss in the very-large alphabet limit.

Since n≥k_0, every observed trajectory contains a marker. Every marker position identifies the phase of the deterministic cycle, regardless of θ. Thus for every θ and the actual observed path, the next hidden state i is determined. If it is marker state (uniform phase chance1/k_0), next law deterministic. Otherwise all prior emissions from that state in observed trajectory are identified, there are at most q=ceil(n/k_0) such observations. Let V_i be their distinct letters, u_i=|V_i|≤q. Conditional on entire path, S_i posterior uniform among size-d subsets containing V_i: likelihood for each such support equals d^{-number of emissions} and is zero otherwise; other row supports independent. Conditioning on initial phase causes no additional bias because marker already determines it.

Set d=ceil(C(1+n/k_0)), C fixed large, and assume r≥A sufficiently large universal so d≤L_0/3 (since k_0≤n, n/k_0≥1; if k≤n, d≤2C n/k+1 and ℓ/d≳r, if k>n then d constant and r>ℓ). The true conditional next law Rθ at nonmarker state is the mixture of uniform on unseen part S_i\V_i, with weight ω=(d−u_i)/d≥1−q/d≥1−1/C, and uniform on already observed V_i with remaining weight (if V_i empty weight0, if unseen empty not possible under d>q). Conditional posterior unseen part is uniform size-d−u_i subset of L_0−u_i available letters. Therefore its posterior mean is uniform over L_0−u_i≥ℓ/2 letters; for any predictor Q, its posterior expected KL divergence from this unseen component ≥log(ℓ/2)−log d by cross entropy minus entropy (identical elementary mixture lemma as preceding Markov manuscript). Since D(ωR+(1−ω)S||Q)≥ω D(R||Q)−log2, conditional Bayes risk at nonmarker state is at least
 (1−1/C) log(ℓ/(2d))−log2.
Probability nonmarker≥1/2. As k_0=min(k,n), d≈C(1+n/k_0), 
 log(ℓ/d)=log(min(ℓ,kℓ/n))−O(log C)=L−O(1)
in the large ratio regime. Increase A so L sufficiently large; this proves R_HMM≥c L. The predictor's target is the observed-process conditional law, not hidden-state conditional law with an illicit oracle; the marker ensures they are equal for fixed model on every observed path. This is the key distinction.

For redundancy, use same hidden cycle and support prior at horizon n. Let Φ be uniform initial phase, independent of θ. Then
 I(θ;X_1^n)≥I(θ;X_1^n|Φ)−H(Φ)≥I(θ;X_1^n|Φ)−log k_0.
Conditional on phase, every prefix has current state known even before marker. For every nonmarker observation's conditional prediction, previous sample count of its row≤q; the same posterior support and mixture lower bound holds with Φ included, by chain rule. Average over phase gives expected n(1−1/k_0) nonmarker times. Thus
 Red_HMM ≥ I(θ;X^n) ≥ n(1−1/k_0)[(1−1/C)log(ℓ/(2d))−log2]−log k_0.
This is Ω(n L) uniformly when r≥A and n→∞. The phase entropy loss is negligible relative to nL by the same argument as §2 (or log k_0≤log n). No need any conditional entropy of the original source's other latent random processes.

## 4. Exact leading lower coefficient and asymptotic regimes

For any sequence r→∞ and n→∞, L→∞. If k_0→∞ choose C=e^{√L}, d=ceil(C(1+n/k_0)). Then log(ℓ/d)=L−√L+O(1)∼L; in particular d≤(ℓ−1)/3 eventually. The already observed fraction q/d≤1/C→0, marker fraction 1/k_0→0. Therefore lower bounds from §3 give (1−o(1))L and (1−o(1))nL for prediction and redundancy.

If along a subsequence k_0 remains bounded, then since n→∞, k remains bounded. Use instead the iid subclass (one used hidden state emitting uniformly on a random d-subset of [ℓ], no marker), with d=ceil(e^{√L}(1+n)). For each prefix, previously observed distinct letters≤n and posterior support uniform among completions, same unseen mixture lower with fraction→1. Here k bounded and r→∞ imply ℓ/n→∞, L=log(ℓ/n)+O(1); thus log(ℓ/d)∼L. Gives identical sharp lower, including both prediction and redundancy chain rule, without marker loss. On any sequence, every subsequence has a further subsequence either with k_0→∞ or bounded; hence sharp lower holds globally. Combining with §2 proves full (2). Under either extra regime in (3), its upper equals (1+o(1))L: if logℓ∼L use uniform cap; if log(1+k²/n)=o(L), then either L=logℓ (cap) or L=log r and refined code upper matches. This yields (3) exactly.

## 5. Merge with prior small-regime theorem and intermediate comparison

When n≥C kℓ for large fixed C and ℓ≥k, source Theorem1.1 gives matching lower and upper (kℓ/n)log(n/(kℓ))+(k²/n)log(n/k²). Its second term is at most a universal constant times the first: x↦x log(1/x) is increasing on (0,e^-1), hence take k²/n≤kℓ/n≤1/C≤e^-1. Thus this is comparable to F(kℓ/n) in small ratio regime. Our large-ratio theorem proves matching order when kℓ/n≥A.

For the bounded-ratio intervening range 1/C≤kℓ/n≤A, choose smaller hidden/observed alphabets
 k'=max(2,floor(k/B)),  ℓ'=max(k',floor(ℓ/B²)),
for a sufficiently large fixed B depending A and the source small-regime constant. As n→∞ in this range, ℓ→∞ and ℓ'≤ℓ, k'≤k. For k≥2B, k'≤k/B and ℓ'≤ℓ/B, so k'ℓ'≤kℓ/B². For k<2B, k'=2 and for all sufficiently large ℓ, ℓ'≤ℓ/B², so k'ℓ'≤kℓ/B². In either case k'≥k/(2B), ℓ'≥ℓ/(2B²) eventually, hence k'ℓ'≥kℓ/(4B³). Choosing B large gives n≥C_source k'ℓ' and ratio k'ℓ'/n bounded below by a fixed positive constant. Source small-regime lower is then a positive constant. HMM minimax prediction risk is nondecreasing in each alphabet: embed unused hidden states with zero stationary mass and unused emission letters with zero probability, and normalize any full-alphabet prediction on smaller emission support to lower KL. Thus the smaller model lower transfers to original. In the intermediate bounded ratio, F bounded above and below by positive constants, closing (1).

The preceding argument settles statistical prediction rate throughout ℓ≥k≥2. It uses the 2024 source's exact memory framework; no new solution of computational HMM prediction claims or cryptographic lower bounds. It gives a physically interpretable model-specific lower (unseen emission supports even when hidden phase recoverable). No claim about ℓ<k, where hidden transition complexity and observability are genuinely different; no nonstationary extension or general memory growing with n. The source's small-regime prior and deterministic-cycle related approach credited; priority of this specific large-alphabet completion provisional.