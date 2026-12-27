# The whole response kernel determines the nonbursty renewal shot-noise threshold constant

Internally audited, including the independently audited stronger all-positive-wait companion. No external acceptance or first-priority claim. We explicitly separate the original exponential-response theorem from a literal extension remark. No claim for interarrival times approaching zero, nonmonotone responses, heavy-tailed marks or a general nonlinear-state dynamics.

## 1. Source and exact result

J. Brémont, *Beyond Poisson: First-Passage Asymptotics of Renewal Shot Noise*, Phys. Rev. Lett. 136, 107101 (2026), DOI https://doi.org/10.1103/bbh8-n8dt, current arXiv:2510.21670v2, https://arxiv.org/pdf/2510.21670#page=4. Eq.(1) gives the large-threshold MFPT for exponential marks of rate λ and exponential impulse response exp(−γt), renewal waiting transform ŵ(s), finite mean μ=1/r. The discussion immediately before Conclusion on printed p.4 extends it to smooth relaxation with the same initial slope, asserting validity of Eq.(1) under replacing each x_i exp(−γτ_i) by any smooth relaxation with initial slope −γx_i. We inspect the arXiv discussion; the journal abstract confirms the underlying exponential-response result, not the full detailed wording. This literal extension fails even with smooth strictly positive decreasing responses. If the intended remark only concerns logarithmic leading asymptotics or a restricted short-time regime, our theorem supplies the missing distinction rather than disputing that narrower scope.

Let τ_i be IID waiting times independent of IID exponential marks E_i of rate λ>0. Assume τ_i≥a>0 almost surely, μ=Eτ_i<∞. Let f:[0,∞)→[0,1] be continuous nonincreasing, f(0)=1, ρ=f(a)<1, and Σ_{j≥1} f(ja)<∞. Write t_n=Σ_{i=1}^n τ_i and define the genuine renewal shot process with zero initial state,

    X(t)=Σ_{n:t_n≤t} E_n f(t−t_n).

Define T_b=inf{t:X(t)>b}, and N_b=the arrival index of T_b. Let S_j be the sum of j IID waits. Define the finite constant

    C_f= E ∏_{j=1}^∞ [1−f(S_j)]^−1.                          (1)

Then

    e^−λb N_b ⇒ Exp(rate C_f),
    e^−λb T_b ⇒ Exp(rate C_f/μ),
    ET_b ∼ (μ/C_f)e^{λb}.                                   (2)

All positive moments of the normalized count converge. For calendar T_b, every p>0 with Eτ_1^p<∞ has convergent p-th moment (the assumed finite mean handles p≤1). In fact the exceedance point measure in arrival-index time converges to homogeneous PPP of intensity C_f under time scale e^−λb. We will prove this directly, including the fresh-start correction. Formula (1) detects the *whole* impulse response at all positive renewal ages, not merely its initial slope.

## 2. Stationary arrival-index sequence and exact marginal tail

Use a two-sided IID sequence of wait/mark pairs to define the stationary post-arrival value

    Y_i=E_i+A_i,
    A_i=Σ_{j≥1} E_{i−j} f(τ_i+...+τ_{i−j+1}).

Each sum converges a.s. and in L1 by E E_i<∞ and f(ja) summable. Define stationary M-memory truncation Y_i^(M) by stopping this sum at j=M. Since waits are independent of all marks, conditional on all waits,

    E exp(λ A_i) | waits = ∏_{j≥1} (1−f(τ_i+...+τ_{i−j+1}))^−1.

The exchange of infinite sum and exponential expectation follows from monotone convergence. The product is bounded by ∏_{j≥1}(1−f(ja))^−1<∞, because f(ja)≤ρ<1 and Σ f(ja)<∞. Its expectation is exactly C_f by the joint IID distribution of backward cumulative waits. Likewise C_M obtained by truncating the product tends up to C_f. These constants are ≥1.

Given A_i, the event Y_i>b has probability exp[−λ(b−A_i)_+], since E_i is independent. Thus

    e^{λb} P(Y_i>b) = E exp[λ min(A_i,b)] ↑ C_f,

and the same statement for Y_i^(M), constant C_M. For each M the nested event difference has exact marginal mass

    e^{λb} P(Y_i>b,Y_i^(M)≤b) → C_f−C_M.                     (3)

There is no approximation of the marks by asymptotic tails: the exponential identity is exact.

## 3. Uniform pair anti-clustering

Take distinct i<k. Condition on all waits. In Y_i+Y_k, the coefficient of E_i is at most 1+ρ, of E_k is 1, of E_j (j<i) is at most 2ρ≤1+ρ, and all other coefficients are at most 1. The sum of all coefficients is at most 2(1+Σ f(ja)), independent of lag or waits. Choose θ with λ/2<θ<λ/(1+ρ); this is possible since ρ<1. Then

    E exp[θ(Y_i+Y_k)] | waits
       = ∏_j (1−θ c_j/λ)^−1
       ≤ exp[C Σ_j c_j] ≤ K

for a fixed K, using −log(1−x)≤x/(1−x_max) for x≤x_max<1. Therefore, uniformly for all distinct i,k,

    P(Y_i>b,Y_k>b) ≤ K e^−2θb = o(e^−λb).                    (4)

The bound also holds for each truncation, since Y_i^(M)≤Y_i. Thus overlap of the same big marks at several arrivals does not form macroscopic clusters.

## 4. Finite-memory exceedance PPP

Set u_b=e^−λb. For each fixed M, the sequence Y_i^(M) is M-dependent in arrival index, because it depends only on marks E_{i−M},...,E_i and waits τ_{i−M+1},...,τ_i. The indicator I_i=1{Y_i^(M)>b} has probability q_b∼C_M u_b. To show PPP, consider finitely many bounded disjoint half-open intervals J_1,...,J_h of nonnegative rescaled arrival time, and let counts Z_l=Σ_{i:u_b i∈J_l} I_i. For arbitrary nonnegative integer orders r_l, let r=Σr_l. The joint factorial moment expands as sum over distinct ordered r-tuples in respective intervals.

Tuples with every pair separated by >M have independent indicators. Their count differs from the total O(u_b^−r) tuple count by O_M,r(u_b^{−(r−1)}), hence independent contribution tends ∏_l(C_M |J_l|)^{r_l}. For all remaining tuples sort their indices and group consecutive indices separated by gaps ≤M into clusters. Distinct clusters are independent. If k clusters with s singleton clusters and k−s≥1 nonsingleton clusters, there are O_{M,r,J}(u_b^−k) such tuples: choose starting index in each cluster and at most M choices per intra-cluster gap, account finite orderings. The joint probability is at most (O(u_b))^s (K e^−2θb)^{k−s}=o(u_b^k) by (4); a nonsingleton cluster probability is bounded by one pair, regardless of its size. Thus the entire bad contribution tends zero. This verifies all joint factorial moments of independent Poisson counts. Their distribution follows by tightness (first moments), higher moments for subsequence moment preservation, and multivariate determinate Poisson law (finite exponential moment); alternatively expand the generating function on sufficiently small arguments via the finite dependence bound. Hence finite-dimensional point counts converge to those of a PPP, and bounded expected local counts yield random-measure tightness on compact intervals (standard vague criterion). The finite-dimensional limits determine the PPP.

## 5. Infinite memory and actual fresh-start process

On [0,L] in rescaled arrival time, stationary full and M-truncated point measures can differ at most at indices with Y_i>b≥Y_i^(M). By (3) and union/Markov,

    limsup P(any such difference at i≤L/u_b) ≤ L(C_f−C_M).

Let M grow after b→∞. The PPP laws of intensity C_M converge to intensity C_f; this coupling proves stationary full-process PPP convergence on every compact, hence globally in vague topology on [0,∞).

For the fresh start, actual post-arrival values Z_i=Σ_{j=0}^{i−1} E_{i−j} f(τ_i+...+τ_{i−j+1}) lie below Y_i, and above Y_i^(M) for i≥M+1. The first M actual or stationary indices exceed b with probability O(Mu_b), by the marginal bound in §2. Thus the exact same coupling argument proves fresh-start point process convergence. Because f is nonincreasing and marks positive, X(t) is nonincreasing between successive arrivals; first threshold crossing occurs at an arrival. All finite post-arrival laws have no atom at b by the exponential current mark. The probability of zero points in [0,t] now tends e^−C_f t, proving count convergence in (2). No assumption of independent threshold attempts beyond the finite-truncation argument.

## 6. Calendar time and all available moments

Let G_b=inf{i≥1:E_i>b}. These indicators are independent Bernoulli(u_b), and N_b≤G_b because all older contributions are nonnegative. In particular N_b finite, and all moments of u_b N_b uniformly integrable, since u_b G_b has uniformly bounded moments of every finite order by its geometric tail. This gives E N_b∼C_f^−1/u_b and all normalized count moments.

The IID strong law for waits gives t_n/n→μ a.s. On each sample path N_b→∞ as b→∞: every fixed finite set of marks and waits has bounded post-arrival values. Thus T_b/N_b=t_{N_b}/N_b→μ a.s. No independence of count and waits is used here. Slutsky gives the calendar distribution in (2).

To obtain moment convergence at every available p, note T_b≤H_b=Σ_{i=1}^{G_b}τ_i, where G_b is independent of the waiting sequence. For p>1 with Eτ_1^p finite, split waits into bounded and tail terms at cutoff K. Let H_b^(K)=Σ_{i≤G_b}(τ_i∧K). Then u_b H_b^(K)≤K u_b G_b, so each fixed-K family has all moment bounds. Conditional on G_b=g, convexity gives

    E[(u_b(H_b−H_b^(K)))^p | G_b=g]
       ≤ (u_b g)^p E[(τ_1−K)_+^p].

The unconditional bound tends uniformly to zero as K→∞. Therefore the family u_b H_b has uniformly integrable p-th powers: Lp approximation by uniformly integrable bounded-cutoff families, using Minkowski and the elementary inequality |x^p−y^p|≤p|x−y|(x+y)^{p−1} with uniform Lp norms. The same reasoning at p=1 gives UI of u_b H_b, which implies UI of powers for p≤1. Domination transfers UI to u_b T_b. This proves all stated calendar moments, including at the finite p-moment boundary without requiring a higher moment. In particular ET_b∼μ/C_f u_b^−1. An independent mean check is Wald: {N_b≥i} depends only on pairs before i, so ET_b=Σ E[τ_i 1{N_b≥i}]=μ EN_b.

## 7. Exponential response recovers Brémont; smooth same-slope strict counterexamples

For f_0(t)=exp(−γt), γ>0, let λ A be the stationary dimensionless pre-arrival old contribution. Then A obeys the distributional recursion A =_d exp(−γτ)(E+A'), with independent τ,E,A', and E exponential rate λ. Put c_k=E[(λ A)^k]/k!, c_0=1. Binomial expansion and E[(λ E)^j]=j! give, for k≥1,

    c_k = ŵ(kγ) Σ_{j=0}^k c_j,
    Σ_{j=0}^k c_j = (1−ŵ(kγ))^−1 Σ_{j=0}^{k−1} c_j.

Monotone summation at λ yields C_{f_0} = E exp(λ A)=∏_{k≥1}(1−ŵ(kγ))^−1. (The product also follows from the source moment identity; not a novel exponential response formula.) Since waits≥a, this product converges absolutely and matches the limit of the source Eq.(1) finite product as b→∞.

Now choose any η>0 and f_η(t)=exp(−γt−ηt²), a smooth strictly positive strictly decreasing response on [0,∞), same f(0)=1 and f'(0)=−γ. For every possible positive S_j, f_η(S_j)<f_0(S_j); both products in (1) are finite, and the product for f_η is strictly smaller (already its first factor strictly smaller). Thus C_{f_η}<C_{f_0}, giving a strictly larger limiting MFPT coefficient than the initial-slope-only source Eq.(1). This is within IID waits with a density, e.g. uniform [a,2a], finite every moment. It is not a pathology of deterministic or infinite-mean waiting times. In fact f_η→0 at every positive renewal age as η→∞, hence C_{f_η}→1 by dominated convergence, giving a full strict discrepancy continuum.

An even more explicit exact finite-b counterexample uses the smooth nonnegative response f(t)=exp(−γt−t²/(a²−t²)) for 0≤t<a, zero for t≥a. It is smooth at a by flat exponential cutoff, nonincreasing, same derivative at zero. No old impulse survives to a subsequent arrival, so N_b=G_b exactly and ET_b=μ e^{λb} for every b≥0. The source exponential response coefficient μ∏_{k≥1}(1−ŵ(kγ)) is strictly smaller since the first factor <1 and all factors positive. The positive f_η family suffices even if a compactly supported function is excluded by the intended notion of relaxation.

## 8. Priority and limitations

Current exact source and DOI checked. Wang–Zhang arXiv2611.18675 already establishes finite-threshold exponential-response transform and mean; the internal Dec25 *Brémont matrix-exponential Markov-renewal shot noise* extends the joint transform for matrix-exponential marks but expressly excludes arbitrary response kernels. Live repo exact 2510.21670 and response/relaxation searches found that companion and unrelated workload citation, not present source extension correction. We do not claim the first finite-threshold or exponential-response law. Classical extremal methods for renewal shot noise go back at least to Hsing and Teugels, *Extremal properties of shot noise processes* (Advances in Applied Probability), https://www.cambridge.org/core/journals/advances-in-applied-probability/article/abs/extremal-properties-of-shot-noise-processes/4ABCF407A3FA1579F30FEA7EA5BD086A, which develops arrival-index extremes for bounded positive nonincreasing compactly supported unmarked response. The 1997 heavy-tailed amplitude extension concerns regularly varying marks and extremal indices potentially below 1. Standard rare-event PPP and product-conditioning ideas are classical. Current topical searches for exponential marks/general response/renewal extrema/source-specific correction did not locate exact global-kernel constant and same-slope disproof in inspected results; priority provisional. No claim that the cutoff argument is novel as a general trick. The robust source-level correction and the quantitative all-summable-kernel nonbursty law are the contribution.

The source's exponential model Eq.(1) is recovered in the nonbursty regime proved here. Wang–Zhang corrects its deterministic-product relative asymptotic at κ≤1/2; no unrestricted endorsement is intended. The source extension claim concerns exact asymptotic equivalence, not merely logarithmic Arrhenius exponent: that exponent remains λ for every response in our theorem. If source intended only a logarithmic equivalence under unrestricted smooth decays, we have instead established the nonuniversality of the precise prefactor. We make no assertion for arbitrary near-zero waits: there, numerous close shots and different scaling corrections require another argument. All proofs use renewal times bounded below and a monotone summable response, and not a Markov scalar state for general f.
