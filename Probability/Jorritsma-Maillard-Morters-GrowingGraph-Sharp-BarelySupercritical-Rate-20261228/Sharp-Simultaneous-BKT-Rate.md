# Sharp simultaneous infinite-order logarithmic rate beyond the growing-graph window

Editorial strengthening of exact20827 B parent proof, Giant-Exponent.md. Same source Jorritsma–Maillard–Mörters arXiv:2512.18937v1 Conjecture 2.6 / Remark 2.11; no new named count. Previously source Eq.2.4 gives infinite-order limiting giant fraction in a sequential limit (n→∞ first at fixed β), not the simultaneous moving parameter below. Two independent internal mathematical/source audits passed for both.

**Theorem.** For fixed 0≤γ<1/2, put β_c=(1−2γ)/4. In the exact source independent-edge graph, let β_n→β_c with
 liminf 4β_c(β_n−β_c)(log n)^2>π².
Set κ_n=sqrt(4β_c(β_n−β_c))→0. Then
 κ_n log(n/|L_n|) → π/2 in probability.
Equivalently |L_n|=n exp[−(π/2+o_P(1))/κ_n]. This proves the entire sharp simultaneous **exponential-rate part** of Conjecture 2.6, including all rates such that κ_n log n→∞; unlike mere polynomial exponent convergence in that regime, the deficit log(n/|L_n|) is itself controlled to relative error o_P(1). It does not prove the conjecture's positive multiplicative constant or equality-window case. It also implies |L_n|/n→0.

## 1. Parameters

Fix η>0 sufficiently small that (1+η)π/liminf(κ_n log n)<1 (interpret ratio zero for liminf infinite; choose e.g. any sufficiently small η∈(0,1)). Consider two old-age cutoffs:
 ℓ_−=(1+η)π/κ_n, m_−=ceil(n exp(−ℓ_−)) for lower bound;
 ℓ_+=(1−η)π/κ_n, m_+=ceil(n exp(−ℓ_+)) for upper bound.
Then ℓ_±→∞, and ℓ_±≤(1−d_0)log n for some d_0>0 and all sufficiently large n. In particular m_±≥n^{d_0}. Further, log(n/m_±)=ℓ_±+o(1). For each cutoff set ℓ=ℓ_± and h=ℓ^{-4}; retain/cover all age bins as in parent Sections 1–2, so K h=ℓ+O(h+1/m), K=O(ℓ^5), N_0≈m h, N_{K−1}≈n h. Here and throughout estimates with poly(ℓ) mean bounded by a fixed positive power of ℓ times constants independent of n (depending on a=1/2−γ and η). Rounding errors O(h+1/(m h))=o(ℓ^{-2}) because m≥n^{d_0}, ℓ≤log n.

Use exactly the parent block upper and lower construction with L replaced by ℓ (not by log n) everywhere: ε=ℓ^{-4}, lower b=β_n−ζ/ℓ² for ζ>0 small fixed, sprinkle ζ/(C m ℓ²) in oldest bin; upper b^+=β_n+o(ℓ^{-2}). Vertex-wise domination and all integer trial-set details are unchanged.

## 2. Spectral asymptotics and signed distances from criticality

Parent Section 2 gives μ_j=(j²π²+o(1))/K² for fixed j=1,2, using tridiagonal Toeplitz inverse and Robin extension; H/K=O(1/ℓ), since H≈1/(ah) and K h≈ℓ. Thus with a=2β_c and A_b=4β_c(b−β_c) ℓ²,
 λ_j=b h(1−r²)/[(1−r)^2+r μ_j]
 =1+(A_b−j²π²)/(a² ℓ²)+o(ℓ^{-2}).
For upper cutoff A_{b^+}=(1−η)^2π²+o(1)<π², so norm of young probability restriction is ≤1−c/ℓ². For lower cutoff A_b=(1+η)^2π²−4β_c ζ>π² choosing ζ sufficiently small. Then λ−1 comparable to ℓ^{-2}, gap λ−λ_2≥c'/ℓ². Discrete concavity gives normalized Perron min v_i≥c/ℓ; u=ceil(Cℓ² logℓ) makes relative projector error at most 1/2, and λ^u=poly(ℓ). All lower and upper spectral constants uniform in n for fixed η.

## 3. Branching coupling lower with growing time horizon

Parent Sections 3–5 apply literally with every polynomial in L replaced by polynomial in ℓ, using N_i'=floor((1−ε)N_i), k_0=N_0', φ_i=v_i sqrt(k_0/N_i'), and φ_i N_i≥c k_0/ℓ. In particular weighted branching variance Var(W_s)≤C λ^{2s} φ_0/(λ−1) and expected cumulative weighted population ≤C λ^s/(λ−1). These bounds are geometric series valid for any s, with no requirement s≤poly(ℓ). Choose t=floor(log(k_0^{c_0})/log λ) for fixed 0<c_0<1/2. Although this can be order ℓ² log n, the proof only uses λ^t≈k_0^{c_0}; all weighted mean, variance and total-progeny errors remain poly(ℓ) times k_0^{c_0}. After u more generations, each experiment has probability≥ℓ^{-B} to contain ≥k_0^{c_0}/ℓ^B oldest and ≥k_0^{c_0} sqrt(N_{K−1}'/k_0)/ℓ^B youngest vertices, for fixed B. Conditional relative variance ≤poly(ℓ)/W_t vanishes since W_t≥k_0^{c_0}/poly(ℓ), k_0 grows polynomially in n and ℓ≤log n. Expected cumulative weight of one experiment ≤k_0^{c_0}ℓ^B.

Run J=floor(k_0^{1−c_0}/ℓ^{A_1}) independent binomial experiments (A_1>B+10). Markov global budget ≤k_0/ℓ^6 whp; type-wise discovered fraction O(ℓ^-5) is strictly below ε/2. Fresh unused subsets of size N_i' available as in parent; no change to exact conditional edge independence. Chernoff success count ≥J/(2ℓ^B) whp, since k_0^{1−c_0}/poly(ℓ)→∞. Independent oldest-bin sprinkle joins these disjoint connected sets, because induced ER mean degree ≥k_0^{c_0}/poly(ℓ)≫log J (indeed k_0≥n^{d_0}/polylog n). Hence lower largest size
 |L_n| ≥ sqrt(k_0 N_{K−1}')/ℓ^C ≥ n exp(−ℓ_−/2)/ℓ_−^{C'}
with probability tending to one.

## 4. Matching upper and convergence

For upper cutoff use norm of P≤1−c/ℓ_+²; resolvent norm≤Cℓ_+². Parent Section 6 path argument gives expected number of vertices in full components touching old labels [m−1] ≤C sqrt(nm)ℓ_+², and expected squared-size sum within graph induced on young labels ≤C n ℓ_+². Apply Markov with extra factor ℓ_+² for the first and to squared-size sum for the second; whp all old-touching component sizes ≤C sqrt(nm)ℓ_+^4 and all young-only component sizes ≤C sqrt n ℓ_+². Since m≥n^{d_0}, latter is negligible compared to former scale. Thus
 |L_n| ≤ n exp(−ℓ_+/2) ℓ_+^C
whp (enlarge C to absorb constants and rounding). 

Taken together, with probability tending to one,
 ℓ_+/2−C log ℓ_+ ≤ log(n/|L_n|) ≤ ℓ_−/2+C' log ℓ_−.
Multiply by κ_n. As κ_n log ℓ_±→0, liminf/limsup in probability lie between (1−η)π/2 and (1+η)π/2. Let η decrease to zero among fixed values permitted by liminf κ_n log n>π. This proves the theorem for all moving sequences, without ever needing to assume a limit of A_n. The divergence of susceptibility follows either directly from lower m≥n^{d_0} or parent proof. No claim about multiplicative constants, finer critical window, unconditional moments of L_n or uniqueness.

Priority scope: retain source credit for sequential BKT rate; exact simultaneous moving-window result is the distinct proposed contribution, two independent internal audits passed, direct WRS and conventional priority checks as in parent; priority remains provisional. All prior gate conditions in parent remain applicable.