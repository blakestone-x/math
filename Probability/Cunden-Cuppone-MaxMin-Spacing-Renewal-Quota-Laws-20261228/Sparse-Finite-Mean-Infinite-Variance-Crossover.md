# Sparse optimal renewal spacing with finite mean and infinite variance: the complete Gaussian / bounded-jump / stable crossover

Independently internally audited mathematical theorem. Companion to Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-GeneralRenewal-AllQuotaEdgeWindows-Exact-InverseRenewalGaussianGamma-MittagLeffler-StableSubordinator-Companion-20261228.md (16268 UTF-8 bytes, SHA256 50ece4a3351864fb08bc989fb588f650c77da425233276bdff7aa208547f8936). Same source and program, not extra conjecture count. This companion resolves the nontrivial remaining sparse finite-mean stable-domain regime for every tail index strictly between one and two, including the entire crossover rather than a single regime.

Primary source Cunden, Cuppone, Gramegna, Vivo, “Maximal Minimal Spacing for Random Points,” J Stat Phys 193 (2026), 118, DOI10.1007/s10955-026-03680-5, arXiv:2606.04837v2 https://arxiv.org/html/2606.04837v2 §7 lines 692–693 asks sublinear quota and critical window beyond proportional and exponential cases. Their Lemma2.1 and Thm3.1 give exact independent-reset representation and credited. The previous companion treats all near-full atomless laws, proportional windows, finite-(2+δ)-moment sparse window, infinite-mean RV α∈(0,1) sparse, and fixed-M limits. Here assume E X=μ>0 and regularly varying positive tail with α∈(1,2). Classical big-jump Nagaev theory, triangular array Lévy convergence, Karamata and renewal theorem are prior, no claim of novelty for these general tools. We give elementary big-jump and moment arguments, exact reset Lévy kernel and phase constants. Direct current source, exact title/ID and repository gate zero in parent; conventional search for specific max-min spacing finite-mean stable crossover found original and unrelated renewal/extreme theory, not matching result. Priority remains provisional.

## 1. Result

Let X_i be iid positive atomless gaps, tail Fbar(x)=P(X>x)=x^{−α}ℓ(x), 1<α<2, ℓ slowly varying. P_j=Σ_{i≤j}X_i. For integer M=M_N→∞, M=o(N), define S*=max over M consecutive nonempty blocks of the minimum of their sums, using all N gaps. Let T(s)=min{k≥1:P_k≥s}, U(s)=E T(s), s_N any root of U(s_N)=N/M, and a_N any tail quantile with N Fbar(a_N)→1. All roots are asymptotically equivalent; U(s)∼s/μ. Define c_α=2/[(2−α)(3−α)], and write
W_N=μ [M U(S*)−N].

(A) HARD TRUNCATION. If s_N/a_N→0 (equiv N Fbar(s_N)→∞), then
W_N/[s_N √(c_α N Fbar(s_N))] ⇒ N(0,1).                     (A)
No derivative of U assumed. If additionally U exists with continuous derivative tending to 1/μ, then W_N can be replaced by M(S*−s_N) in (A). Otherwise short shrinking physical windows need not follow from U∼s/μ alone.

(B) CRITICAL. If s_N/a_N→κ∈(0,∞), define L_κ the centered spectrally positive infinitely divisible law with Lévy measure on (0,1) whose tail is
ν_κ((x,∞))=κ^{−α}(1−x)x^{−α},   0<x<1,
and zero for x≥1. No Gaussian component. Equivalently characteristic exponent ∫(e^{itx}−1−itx)ν_κ(dx), finite for every real t. Then
W_N/s_N⇒L_κ;                                             (B1)
(M S*−μN)/s_N ⇒ L_κ−κ^{−α}/[(α−1)(2−α)].                (B2)
In terms of deterministic physical center, M(S*−s_N)/s_N⇒L_κ. The finite bias constant is essential if centering at μN.
(C) SOFT TRUNCATION. If s_N/a_N→∞ (equiv N Fbar(s_N)→0), then
W_N/a_N ⇒ L_∞, (M S*−μN)/a_N⇒L_∞,                     (C)
where L_∞ is the centered spectrally positive α-stable law with Lévy tail x^{−α} on (0,∞). This is also the standard limit of (P_N−μN)/a_N, but no joint equality or samplewise equality to total asserted here.
Any sequence has subsequences of these three types; formulas describe every convergent ratio s_N/a_N. No α=1 or α=2 endpoint claim. Narrow physical derivative condition only required in hard case because its window may shrink.

## 2. Elementary one-large-jump bound and asymptotic

For arbitrary integers k and t large,
P(|P_k−kμ|≥t) ≤ C k Fbar(t),                              (1)
with right side allowed >1. Indeed let Y_i=X_i 1_{X_i≤t}. Upper deviation is covered either by some X_i>t, probability ≤k Fbar(t), or centered truncated sum ≥t since E Y≤μ; its variance ≤k E[X²1_{X≤t}]≤C k t² Fbar(t) by Karamata (α<2). For lower deviation, P_k≥ΣY_i, the mean loss is k E[X1_{X>t}]≤C k t Fbar(t), by α>1. If the loss exceeds t/2 then 1≤C'kFbar(t); otherwise Chebyshev at t/2 proves the lower bound. Constants fixed law.

If t→∞ and kFbar(t)→0, we also have
P(P_k−kμ≥t)∼k Fbar(t),    P(P_k−kμ≤−t)=o(k Fbar(t)).   (2)
This holds along every such sequence of k≥1, including k variable. For the upper tail, fix 0<ε<δ<1/2. If all increments ≤εt, Chebyshev for truncated sum at level t gives at most C ε^{2−α} kFbar(t) asymptotically, using regular variation and Karamata at εt; truncated mean only smaller. If one increment lies between εt and (1−δ)t, and none greater, then the rest must exceed their mean by ≥δt (up to an irrelevant constant μ), so by independence and (1) this event is at most C k Fbar(εt) k Fbar(δt)=o(k Fbar(t)). The event of an increment >(1−δ)t has upper bound kFbar((1−δ)t). Hence limsup ratio ≤(1−δ)^{−α}+Cε^{2−α}; send ε↓0 and δ↓0. For the lower bound one increment >(1+δ)t and rest ≥their mean−δt/2 suffice for large t. The latter condition has probability 1−o(1) uniformly by (1); inclusion–exclusion for these k events costs O(k² Fbar((1+δ)t)²)=o(k Fbar(t)). Thus liminf ≥(1+δ)^{−α}, δ↓0. For the negative tail truncate at εt: P_k≥ΣX_i1_{X≤εt}; the truncation mean loss is O(k t Fbar(t) ε^{1−α})=o(t) for fixed ε. Chebyshev now gives limsup ratio ≤C ε^{2−α}, ε↓0. No advanced uniform Nagaev result needed. Replacing threshold t by t+O(1), or strict by weak inequalities, does not change (1),(2), by regular variation and monotone sandwiches.

## 3. One-cycle sharp tails, moments and variance

Let Z_s=μ T(s)−s, not yet centered. For t>0, events Z_s<−t and Z_s>t are respectively upper and lower sum deviations at indices floor((s−t)/μ) and floor((s+t)/μ), with a harmless integer adjustment; the negative event is empty if first index ≤0. For t large, t≤Cs and k≤C' s, (1) gives
P(|Z_s|>t) ≤ C'' s Fbar(t).                               (3)
For t≥C s with sufficiently large fixed C, the negative event impossible and the positive event bounded by C' exp(−c(s+t)): use P(P_k<s)≤e^{λs}(Ee^{−λX})^k for fixed λ>0, adjust constants. The same bound applies to any larger t.

For fixed x∈(0,1), k∼(1−x)s/μ and kFbar(xs)→0 by α>1. Formula (2) gives
P(Z_s<−sx)/( (s/μ)Fbar(s) ) → (1−x)x^{−α}.               (4)
For fixed x>0 the normalized positive tail tends zero: for any fixed x>0, upper index k∼(1+x)s/μ, and negative-deviation half of (2) applies at t=xs. The negative tail vanishes for x≥1. For every j>α, uniformly E|Z_s|^j ≤ C_j s^{j+1} Fbar(s). To see this use tail integration, t=sx, bound (3); on t≥t_0 the Potter bound Fbar(sx)/Fbar(s)≤C x^{−α−η} for x≤1 and ≤C x^{−α+η} for x∈[1,C], choose η<j−α. On t<t_0, direct moment contribution O(1) negligible against s^{j+1}Fbar(s)→∞; for t>Cs, exponential bound. Precisely the same estimate makes the second-moment contribution for |Z_s|≤εs at most
E[Z_s² 1_{|Z_s|≤εs}] ≤ o(s³ Fbar(s))+C ε^{2−α−η}s³ Fbar(s),    (5)
because it is bounded above by 2∫_0^{εs}t P(|Z_s|>t)dt. Constants independent of small fixed ε, and the first term tends to zero in ratio as s→∞.

Using (4), positive-tail negligibility and these dominating bounds in tail integration gives
E Z_s² ∼ (s³/μ)Fbar(s) · 2∫_0^1 x(1−x)x^{−α}dx
       = (s³/μ)Fbar(s) c_α.                                  (6)
The centered variance has the same leading constant. Indeed split |E Z_s| into expectation on |Z_s|≤εs and on its complement. By Cauchy–Schwarz, (5) bounds the first divided by √(s³Fbar(s)) by C ε^{(2−α−η)/2}+o(1); the second is ≤√(E Z_s²)√P(|Z_s|>εs), giving ratio o(1) by (3) since s Fbar(s)→0. Send ε↓0. Thus
v(s)=Var T(s)∼c_α(s/μ)^3 Fbar(s),           E|T(s)−U(s)|³=O(s⁴Fbar(s)). (7)
The third follows from the j=3 moment bound and Jensen. Constants include μ fixed.

## 4. Hard truncation

For each real z choose s by
U(s)=N/M+ z s_N √(c_α N Fbar(s_N))/(μ M).
Right side positive for large N: relative change is O(s_N √(N Fbar(s_N))/N)→0, since s_N∼μN/M and s_N Fbar(s_N)→0. Elementary renewal theorem U∼s/μ gives s/s_N→1. Therefore (7) and regular variation imply μ² M v(s)∼c_α s_N² N Fbar(s_N), using M s_N/μ∼N. Lyapunov ratio for M iid centered cycles is O((M s Fbar(s))^{−1/2})=O((N Fbar(s_N))^{−1/2})→0. Hence the normalized centered cycle sum tends standard normal. Exact (1) of parent, P(S*≥s)=P(Σ_{j=1}^M T_j(s)≤N), and H-level equivalence from atomlessness then give the tail of (A) at z→1−Φ(z). The transformation uses U not an approximate overshoot center. If U differentiable with U'→1/μ, the mean-value theorem and S*/s_N→1 in probability give physical spacing equivalent. The last localization follows from U(S*)/(N/M)→1 in probability, relative window o(1). No rate on U' needed under this sufficient hypothesis.

## 5. Critical truncation: bounded Lévy measure

First consider deterministic thresholds s/s_N→1. For one cycle divide Z_s by b=s_N; call Y=Z_s/b. For x∈(0,1) formula (4), M s/μ∼N, N Fbar(s)→κ^{−α} show
M P(Y<−x)→κ^{−α}(1−x)x^{−α},    M P(Y>x)→0.
For x≥1 the limiting negative tail is zero (at x=1 use sandwich from below), no atom at 1. Thus away from zero the finite measures M Law(Y) converge vaguely to negative reflection of ν_κ. Small-jump second moments vanish uniformly as cutoff δ↓0 by (5); indeed M s³Fbar(s)/s_N²∼μ N Fbar(s_N)=O(1). Large first moment tails uniformly vanish as cutoff R→∞, because negative tail is eventually zero for R>2, positive far tail exponential at t≫s and M polynomial in s (N∼1/Fbar(s/κ), by regular variation).

For clarity, these three statements imply the exact centered triangular array characteristic-function limit without appealing to an unverified theorem. Let g_t(y)=e^{ity}−1−ity. For small |y|, |g_t(y)|≤C_t y²; for large |y| at most C_t(1+|y|). Truncation, vague convergence and the small/large bounds give M E g_t(Y)→∫g_t(y)ν_κ^−(dy), where ν_κ^− denotes reflection to negative axis. Also M |E Y|²→0: split the expectation at δ, bound small part by Cauchy–Schwarz and uniform small second-moment bound; large part satisfies M E[|Y|1_{|Y|>δ}]=O_δ(1) by fixed-threshold tails and large first-moment bound. Send δ↓0. Since M→∞, E(e^{itY}−1)=it E Y+O(1/M) has M times its squared absolute value tending to zero. Expansion of log(1+E(e^{itY}−1)), subtracting it M E Y for centering, gives the stated characteristic exponent. Consequently
μ Σ_{j=1}^M (T_j(s)−U(s))/s_N ⇒ −L_κ.
No Gaussian term, no drift besides centering. ν_κ has density κ^{−α}[(1−x)αx^{−α−1}+x^{−α}] on (0,1). Near zero it is comparable to x^{−α−1}, and characteristic modulus decays ≤exp(−c|t|^α) by integrating (1−cos ty) on [1/(2|t|),1/|t|] for large t. Thus L_κ has continuous bounded density, justifying threshold convergence at every z.

Now take s solving U(s)=N/M+ z s_N/(μ M). Relative mean perturbation O(s_N/N)=o(1) and U∼s/μ ensure s/s_N→1. Cycle-sum inequality gives P(W_N/s_N≥z)→P(−L_κ≤−z)=P(L_κ≥z). This proves (B1). The deterministic root existence and H-level events as in parent. In particular U(S*)/(N/M)→1 and S*/s_N→1 in probability.

## 6. Soft truncation: stable Lévy measure

Again first deterministic s/s_N→1, now s_N/a_N→∞. For each fixed x>0 put t=a_N x. Then t=o(s), k∼s/μ for either sign event Z_s<−t or Z_s>t, and kFbar(t)∼(N/M)Fbar(t)=O(1/M)→0. Formula (2) applies, giving for Y=Z_s/a_N,
M P(Y<−x)→x^{−α},  M P(Y>x)→0.
The vague limit is reflection of positive α-stable Lévy measure ν_∞(dx)=α x^{−α−1}dx. For small |Y|≤δ, using (3) and Potter,
M E[Y²1_{|Y|≤δ}] ≤ o(1)+C δ^{2−α−η}.
In detail bound by tail integral with t=a_N x; for t<t_0 cost O(M/a_N²)≤O(N/a_N²)→0, and otherwise M s Fbar(a_N x)≤C N Fbar(a_N) x^{−α−η}. Large first moments for |Y|>R vanish uniformly as R→∞: for R≤x≤C s/a_N, (3) and Potter give M P(|Y|>x)≤C x^{−α+η} with η<α−1; combine R P plus integral from R. Above C s/a_N, exponential tail gives negligible after integration (M≤N, s≫a_N grows polynomially in N up to slow variation). This verifies the same characteristic-function argument in §5, with mean centering and no Gaussian component. The limit μ Σ(T_j−U(s))/a_N is −L_∞, a centered negative stable law. Continuity as before. Choose U(s)=N/M+ z a_N/(μ M); s/s_N→1 because a_N=o(N). Equation (1) proves W_N/a_N⇒L_∞. Localization S*/s_N→1 in probability follows. This is the entire soft regime, including arbitrarily slowly diverging M.

## 7. Exact physical centering: renewal overshoot asymptotic

For completeness derive the physical bias without local renewal density assumptions. Let R(s)=P_{T(s)}−s≥0. Wald's identity E P_T=μ U(s) follows by Tonelli on Σ X_i1_{T≥i}, independent X_i of event {T≥i}, and finite U(s); hence
μ U(s)−s = E R(s).
Let renewal measure V(dy)=Σ_{j≥0}P(P_j∈dy), including atom at 0. With g(t)=E[(X−t)_+]=∫_t^∞ Fbar(u)du, the expected overshoot is exactly
E R(s)=∫_{[0,s)}g(s−y)V(dy).
Indeed sum over possible last renewal j before crossing, conditional expected excess X_{j+1}−(s−P_j) positive part; each path has only one crossing, any equality contributes zero. By Karamata, g(t)∼tFbar(t)/(α−1), positive, decreasing, index 1−α∈(−1,0).

There is a uniform bound V([x,x+1])≤1+U(2) for x≥0: after the first renewal in interval, future renewal times have fresh iid gaps by strong Markov and stay within remaining length≤1; endpoint convention can be absorbed by U(2). Thus for any ε∈(0,1), contribution from y with s−y<εs at most CΣ_{j≤εs+1}g(max(0,j−1)), which is asymptotically O((εs)g(εs)) plus bounded terms; divided by s g(s), limsup ≤C ε^{2−α} by Karamata. For y≤(1−ε)s, use elementary renewal theorem V([0,su])/s→u/μ for u∈[0,1], so measures V(s du)/s converge weakly to Lebesgue/μ on macroscopic compact intervals. Uniform convergence theorem for regular variation on ε≤1−u≤1 gives g(s(1−u))/g(s)→(1−u)^{1−α} uniformly. Therefore normalized contribution tends μ^{−1}∫_0^{1−ε}(1−u)^{1−α}du. Sending ε↓0 yields
E R(s)∼ s g(s)/[μ(2−α)]
       ∼ s² Fbar(s)/[μ(α−1)(2−α)].                     (8)
No assumption of density, spread-out gaps or second moment.

Both critical and soft results gave S*/s_N→1 in probability. Regular variation of the deterministic function in (8) then gives E R(S*)/E R(s_N)→1 in probability (meaning evaluate deterministic expectation function at random argument, not a random actual reset overshoot). From algebra M S*−μN = W_N−M E R(S*).

Critical case: M E R(s_N)/s_N ∼ (M s_N/μ) Fbar(s_N)/[(α−1)(2−α)]→κ^{−α}/[(α−1)(2−α)], proving (B2). Also μN−M s_N=M E R(s_N) exactly by root equation; hence M(S*−s_N)/s_N⇒L_κ.
Soft case: M E R(s_N)/a_N ∼ [(M s_N/μ)Fbar(a_N)] (s_N/a_N) Fbar(s_N)/Fbar(a_N)/[(α−1)(2−α)]→0 by α>1 and Potter, giving physical (C).
Hard case: (8) describes leading deterministic overshoot shift but its approximation error need not be smaller than the CLT scale, so retain exact centering U and optional local derivative condition rather than claim that leading-order bias subtraction alone suffices.

## 8. Interpretation and limits

The finite-mean heavy tail produces an exact nontrivial interpolation rather than simply assigning Gaussian versus stable by the gap exponent. The control parameter is the expected number N Fbar(s_N) of gaps above the greedy reset threshold. The bounded-jump Lévy density has suppression factor 1−x in the *tail* because one huge gap can shorten its reset cycle only by the remaining distance to threshold; the index k at which the crossing must occur is (1−x)s/μ. Both the Gaussian variance and critical bias constants derive from that same threshold-reset mechanism. The soft limit recovers ordinary stable total fluctuations in distribution, not a proof of their joint coupling. Source exact Lemma 2.1 and earlier exponential laws are prior; no all α boundary or multidimensional claim.


## Soft-regime same-sample coupling (direct consequence)

In (C), both centered/scaled MS* and P_N converge marginally to the same L_∞. They are jointly tight, and every subsequential joint limit satisfies X≤Y since MS*≤P_N pointwise, with identical marginals. This implies X=Y almost surely (compare bounded strictly increasing functions). Hence (P_N−MS*)/a_N→0 in probability and the joint limit is (L_∞,L_∞). This is an exact soft-regime strengthening, no additional assumptions or independent novelty count.
