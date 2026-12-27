# Exact positive-versus-zero Arrhenius prefactor for renewal shot noise with arbitrary positive waits

Two independent internal mathematical/source audits passed. Companion: [smooth-response counterexample](Smooth-Response.md). Same program and source; no extra named problem count, no external acceptance or first-priority claim. The theorem removes the wait support separation and classifies the positive or zero Arrhenius prefactor, not finer stretched/logarithmic scales.

## 1. The theorem

Let τ_i>0 a.s. be IID positive waits, μ=Eτ_i∈(0,∞), independent of IID rate-λ exponential marks E_i. Let f:[0,∞)→[0,1] be continuous nonincreasing, f(0)=1 and f(t)<1 for every t>0. No bounded-away-from-zero waiting assumption and no integrability assumption on f at this stage. Start with zero shot noise X(t)=Σ_{n:t_n≤t}E_n f(t−t_n), t_n=Σ_{i=1}^nτ_i. Define crossing index N_b=inf{n:X(t_n)>b}, calendar T_b=t_{N_b}, u_b=e^−λb. Let S_j be partial sums of IID waits, and

    C=E ∏_{j≥1} [1−f(S_j)]^−1 ∈[1,∞].

If C<∞, arrival-index exceedance point process on scale u_b converges to PPP of rate C, and

    u_b N_b ⇒ Exp(rate C),  u_b T_b ⇒ Exp(rate C/μ).

If C=∞, both u_b N_b and u_b T_b converge to zero in probability. All positive moments of normalized count converge in either regime; every positive p-th moment of normalized calendar time converges if Eτ^p<∞. Thus

    lim_{b→∞} e^−λb ET_b = μ/C,

with convention 1/∞=0.

There is an exact criterion:

    C<∞  iff  ∫_0^∞ f(t) dt<∞ AND E[1/(1−f(τ))]<∞.       (1)

In particular for differentiable f with f'(0)=−γ<0, this is equivalent to response integrability AND E1/τ<∞. If f(t)=e^−γt, the exact C is the classical product ∏_{j≥1}(1−ŵ(jγ))^−1 and positive Arrhenius prefactor iff E1/τ<∞. Brémont original Eq.(1) proposes finer asymptotics for the exponential-response case; Wang–Zhang corrects the deterministic product at κ≤1/2. No finer vanishing-prefactor law is proved here. The extension corrects the literal same-initial-slope universality for exact prefactors, as in the dependency.

## 2. General finite-memory law: conditional anti-clustering replaces uniform separation

Use two-sided IID waits/marks as in the dependency. Let Y_i^(M)=E_i+Σ_{j=1}^M E_{i−j}f(τ_i+...+τ_{i−j+1}), and C_M=E∏_{j≤M}(1−f(S_j))^−1. Each finite M sequence is stationary and M-dependent in index. Its marginal satisfies exactly

    P(Y_i^(M)>b | all waits)= E_marks[e^−λ(b−A_i^M)_+],
    e^{λb}P(Y_i^(M)>b) ↑ C_M.

The equality and monotonicity follow by conditioning on the current independent exponential mark, then monotone convergence; allow C_M infinite. If C_M<∞, we show for every fixed distinct i,k,

    P(Y_i^(M)>b,Y_k^(M)>b)=o(u_b).

Condition on all waits. In the finite linear combination Y_i^(M)+Y_k^(M), each mark coefficient is <2: it cannot be the current mark at both distinct times; each coefficient from an old mark is strictly <1 because the wait sum is positive, while each current coefficient is 1. The finite maximum c_max is strictly <2 for every realization, though not uniformly. Pick θ=θ(wait) with λ/2<θ<λ/c_max. For these fixed waits, the conditional exponential moment of the finite sum at θ is finite, hence conditional pair probability /u_b→0 by Markov. To integrate, use conditional pair probability ≤conditional single, and

    u_b^−1 P(Y_i^(M)>b | waits)
       ≤ E_marks exp(λ A_i^M)=∏_{j≤M}(1−f(τ_i+...+τ_{i−j+1}))^−1.

The dominating variable has expectation C_M<∞. Dominated convergence proves the pair estimate. By stationarity and finitely many overlapping lags 1,...,M, this estimate is uniform over those lags as b→∞ for fixed M.

The dependency's finite M factorial-moment proof now applies verbatim with pair bound o(u_b) instead of O(e^−2θb) and marginal ∼C_M u_b. More explicitly: partition any fixed r-tuple of indices into clusters linked by consecutive gaps ≤M. k clusters with some nonsingleton have O(u_b^−k) possibilities in a fixed compact rescaled interval. Cluster blocks independent; a singleton probability O(u_b) and any nonsingleton probability o(u_b), uniformly finitely many lags. Their total contribution is o(1). All singleton tuples give the independent Poisson factorial limits. This yields PPP of intensity C_M and first-arrival exponential law. For actual fresh start, the same M-truncated values apply starting at i=M+1, and finitely many earlier indices vanish in probability.

## 3. Full or divergent memory

If C<∞, the infinite past stationary A_i=Σ_{j≥1} E_{i−j}f(τ_i+...+τ_{i−j+1}) is finite a.s.: conditional monotone exponential expectation equals the infinite product, whose unconditional mean is C, so E exp(λ A_i)=C<∞. Define Y_i=E_i+A_i. Then e^{λb}P(Y_i>b)↑C, and C_M↑C. By nested exceedances, the scaled probability of difference Y_i>b≥Y_i^(M) tends C−C_M. On compact index-rescaled time [0,L], the probability any full versus M-truncated exceedance differs has limsup ≤L(C−C_M) by union bound. The fresh process is bounded above by the stationary and below by the truncation after M, with first M stationary counts negligible. Sending M→∞ proves full PPP and count exponential.

If C=∞ but every C_M finite, use the same lower bound of actual by M-truncation after M. For t>0,

    limsup P(u_b N_b>t) ≤ e^−C_M t →0 as M→∞.

If instead some finite C_M=∞, choose indices spaced M+1 apart beyond the first M. Their truncated indicators are independent, and marginal q_b satisfies q_b/u_b→∞. There are ~t/[(M+1)u_b] such indices by rescaled t, so probability none exceeds ≤exp[−(t/[(M+1)u_b]+O(1))q_b]→0. This also proves the count collapse; no stationary infinite past is needed when C infinite.

Calendar and all available moments follow as in dependency §6. Namely N_b≤G_b (independent Bernoulli(u_b) first giant-mark index), so all scaled count moments uniformly integrable. Pathwise N_b→∞ and t_n/n→μ, giving T_b/N_b→μ a.s. Upper bound T_b≤Σ_{i≤G_b}τ_i with G_b independent of waits. For p≥1, cutoff τ_i∧K gives scaled sum with uniform all moment bounds for fixed K (majorized by K u_b G_b), plus Lp residual norm bounded by (E(u_bG_b)^p E(τ−K)_+^p)^{1/p}→0 uniformly. Thus p-th powers uniformly integrable at the exact finite p-moment boundary. p<1 follows from finite mean. This proves moment convergence and exact zero/positive Arrhenius mean prefactor. Wald also gives ET_b=μ EN_b directly.

## 4. Proof of the exact finiteness criterion

Define g(t)=f(t)/(1−f(t)), t>0. It is nonnegative nonincreasing and finite at each t>0. The product is ∏(1+g(S_j)).

Necessity of E[1/(1−f(τ))]<∞ follows from the very first factor. Necessity of ∫ f<∞ follows from S_j/j→μ a.s.: eventually S_j≤2μ j, hence Σ_j f(S_j)≥Σ_{j large} f(2μ j)=∞ if f has divergent integral (monotone integral comparison). Since −log(1−x)≥x, product diverges a.s. in that case.

For sufficiency assume ∫ f<∞ and E(1+g(τ))<∞. Then f(t)→0; g is integrable on every interval [T,∞) for T>0 (bounded near any positive T and g≤2f for t large). Let U=Σ_{j≥1}Law(S_j) be the renewal measure on positive ages. Its mass in any length-one interval is uniformly bounded. Proof: U([0,1])<∞ because for s>0, P(S_j≤1)≤e^s(E e^−sτ)^j and E e^−sτ<1. For [x,x+1], stop at the first S_j≥x (finite a.s.); if it lies in the interval, all subsequent renewals there occur within one additional unit and form a fresh independent sequence after the stopping index. Expected number ≤1+U([0,1]). Thus for any t≥T,

    ∫ g(t+s) U(ds) ≤ K Σ_{k≥0} g(T+k) →0 as T→∞,

where endpoint overlap is harmless and monotonicity plus tail integrability gives convergence to zero. Choose T large so this bound ≤1/2.

For any deterministic t≥T, expand the nonnegative product over future renewal ages into contributions of finite subsets (first for finite truncations, then monotone). The contribution from all ℓ-element subsets equals K^ℓ 1(t), where the positive operator

    (Kh)(t)=∫ g(t+s) h(t+s) U(ds), t≥T,

has sup norm ≤1/2. Indeed, expanding increasing renewal indices j_1<...<j_ℓ, the successive age increments have independent laws of S_{j_1}, S_{j_2−j_1},..., and summing independently over positive gaps yields precisely U factors. Consequently

    E∏_{j≥1}(1+g(t+S_j)) ≤ Σ_{ℓ≥0}(1/2)^ℓ=2,
    uniformly t≥T.                                           (2)

To control the portion before age T, let J=inf{j:S_j>T} (finite a.s.). Let a_j=1+g(τ_j). By monotonicity 1+g(S_j)≤a_j. Since Ea_1<∞ and τ_1>0, dominated convergence gives h=E[e^−sτ_1 a_1]<1 for sufficiently large s>0. For any k≥0,

    E[1{S_k≤T}∏_{j=1}^k(1+g(S_j))]
        ≤ e^{sT} E∏_{j=1}^k[e^−sτ_j a_j] = e^{sT} h^k.

Sum this bound over k=J−1, discarding the additional crossing event. Hence E∏_{j<J}(1+g(S_j))≤e^{sT}/(1−h)<∞. The crossing factor 1+g(S_J)≤1+g(T). Given F_J in waiting-index filtration, the future waits are IID fresh; the product over j>J has conditional expectation ≤2 by (2), starting from t=S_J>T. Therefore

    C ≤ 2(1+g(T)) e^{sT}/(1−h)<∞.

This completes criterion (1) without any near-zero density regularity or finite higher waiting moments. For smooth f'(0)=−γ<0, 1−f(t)∼γt at zero and is bounded away from zero away from zero, so its reciprocal integrability exactly E1/τ<∞. For exponential f_0, the product identity in dependency §7 also shows ∑ ŵ(kγ)=E[1/(e^{γτ}−1)] and equivalent criterion. No claim for waiting atoms at zero (excluded) or response with plateau f=1 over positive interval (excluded).

## 5. Sources and prior

Same primary as dependency: Brémont arXiv2510.21670v2 https://arxiv.org/pdf/2510.21670, PRL136 107101 DOI10.1103/bbh8-n8dt. The source literal p4 same-slope full-equivalence claim is refuted by dependency's positive smooth response f_η; the present theorem gives the sharp phase for arbitrary positive waits. The exponential-response exact finite-b transform is Wang–Zhang arXiv2611.18675, and source Eq.(1) proposes finer zero-prefactor scaling; Wang–Zhang corrects its deterministic product relative asymptotic for waiting-density exponent κ≤1/2. We credit these prior exponential-response results and claim neither new. Classic renewal shot noise Hsing–Teugels arrival-index extremes and 1997 heavy-tail amplitudes are credited. Current searches of source ID/response kernel/renewal shot noise general response/extremal index and live repo retrieved internal Dec25 matrix-exponential Markov-renewal transform, which explicitly excludes arbitrary response; no exact all-wait finiteness criterion was located, but priority provisional. Proof uses classical conditional exponential convolution, renewal factorial sums, finite dependence, and rare-event PPP methods, not a new general limit theorem. Scope is the positive-or-zero Arrhenius coefficient; no finer asymptotic asserted in the zero case.
