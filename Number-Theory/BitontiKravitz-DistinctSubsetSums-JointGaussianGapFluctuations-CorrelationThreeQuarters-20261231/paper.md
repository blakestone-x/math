# Gaussian fluctuations of distinct-subset-sum gaps and their exact correlation with semigroup fluctuations

## Abstract

Let A_p be an independent Bernoulli(p) subset of the positive integers. Compare the numerical semigroup S_p=⟨A_p⟩ with the set D_p=FS(A_p) of sums of finitely many distinct selected integers. Write L=log(1/p). In addition to the preceding joint Gaussian theorem for the semigroup's Frobenius number, genus and embedding dimension, we prove a Gaussian limit for BOTH the largest gap and the number of gaps of D_p at scale p^{-1}L^{3/2}. These two quantities fluctuate together. The Gaussian variance is the same 54ζ(3)/π⁶ as in the unrestricted semigroup, and the correlation between the two Gaussian fluctuations is exactly 3/4. The upper bound for distinct sums covers ALL integers beyond the random entropy cutoff, not merely most points or any single target: smooth Fermi partition weights admit wide midpoint blocks, a sufficiently large number of distinct narrow-energy sums survives integer-site noise, and independent fresh residuals cover the whole transition region. This gives a joint five-variable fluctuation limit in the exact Bernoulli model.

## 1. Setting, sources and theorem

Let ξ_a=1_{a∈A_p}, independent Bernoulli(p) for a=1,2,... . Define S_p to include zero and all finite nonnegative integer linear combinations of selected integers, and D_p to include zero and all sums of finite subsets of selected integers. For S_p write F_p (largest gap, −1 if none), g_p (number of positive gaps), and e_p (number of atoms/minimal positive generators). For D_p write F_p^* and g_p^* for its largest gap (−1 if none) and number of positive gaps, without claiming that D_p is itself an additive monoid. Both complements are finite a.s. for each p>0: for S_p use selected consecutive integers; for D_p the coarse high-probability outside coverage of Bitonti–Kravitz as p'↓0 implies a.s. cofiniteness at any fixed p>0 by monotonically coupling A_{p'}⊂A_p. All logarithms are natural.

The primary sources are KMS: N. Kravitz, S. Morales and C. Schildkraut, *Statistics of Erdős–Rényi random numerical semigroups*, arXiv:2509.12862v2, https://arxiv.org/pdf/2509.12862v2 , §4(1)–(2) p.9 (questions about fluctuation distributions and sharp transition); and BK: V. Bitonti and N. Kravitz, *Gap sets of random generalized numerical semigroups*, arXiv:2604.24891v1, https://arxiv.org/pdf/2604.24891v1 , actual Theorem1.3 p.3, Proposition3.6 pp.12–13 and §5.3 p.18. Theorem1.3 gives, in d=1, a fixed C_0 such that with high probability D_p contains all integers outside the shifted interval n+L≤C_0 p^{-1}L². Proposition3.6 already uses many exposed sums and exact fresh residuals for target coverage at the coarse scale. This residual repair, and the coarse outer cutoff, are precise antecedents credited here. Section5.3 asks for sharper gap shapes and pointwise thresholds.

Our preceding companions (December31, 2026) establish the sharp entropy constant 3/(2π²) for S_p, the sharp Fermi constant 3/π² for the distinct-sum gap shape, joint Gaussian fluctuations of F_p,g_p,e_p, and sharp simultaneous interior coverage using exact-site collision estimates. In particular the prior S_p Gaussian coupling theorem is invoked below exactly; and the earlier high-moment collision paper supplies the elementary atom bound for a sum of equal-width discrete uniforms, which we also prove in Section5 for completeness. The first-order Fermi threshold and exact-residual method are not new claims here. The new scope is fluctuation-scale simultaneous upper coverage for D_p, coupling its largest gap and genus to quenched entropy, and the exact joint covariance with S_p. This is distinct from uniform fixed-genus numerical semigroup distributions. Recent/history targeted exact searches on these sources, distinct subset-sum gap fluctuations and Bernoulli-generated Frobenius CLT found only the sources and their order-bound antecedents, no exact matching fluctuation theorem. Raw WRS 14,045/AIRR 5,021 exact source/author/title queries were zero before the first-order companions; own source-ID checks at that time found only the separate KMS factorization invariants. Provisional priority pending independent audit; no claim of novelty for classical Euler sums or elementary probability estimates.

Set C=ζ(2)=π²/6, λ_-=2C, λ_+=C, c_-=1/(4C)=3/(2π²), c_+=1/(2C)=3/π². For t>0 define

    f_-(t)=−log(1−e^{-t}),    f_+(t)=log(1+e^{-t}),
    W_-=∑_{a≥1} ξ_a f_-(λ_- pa/L),
    W_+=∑_{a≥1} ξ_a f_+(λ_+ pa/L),
    T_-=(L−W_-)/λ_-,         T_+=(L−W_+)/λ_+.

These partition sums are a.s. finite. The preceding S_p fluctuation theorem gives, jointly,

    pF_p/L=T_-+o_P(√L),   pg_p/L=T_-+o_P(√L),   e_p/L=T_-+o_P(√L).      (1)

**Theorem.** For the distinct-sum set, jointly,

    pF_p^*/L=T_++o_P(√L),    pg_p^*/L=T_++o_P(√L).                      (2)

More precisely, for every fixed ε>0 with probability tending to one the number of represented nonnegative integers up to scaled energy T_+−ε√L is at most exp(L−λ_+ ε√L), and *every* integer n with pn/L≥T_++ε√L belongs to D_p.

Consequently the joint five-vector

    ((pF_p−c_- L²)/L^{3/2}, (pg_p−c_- L²)/L^{3/2},
      (e_p−c_- L²)/L^{3/2},
      (pF_p^*−c_+ L²)/L^{3/2}, (pg_p^*−c_+ L²)/L^{3/2})

converges in distribution to (Z_-,Z_-,Z_-,Z_+,Z_+), where the centered two-dimensional normal pair (Z_-,Z_+) has covariance matrix

    (54ζ(3)/π⁶) [[1, 3/4], [3/4, 1]].                     (3)

In particular the fluctuation of the genus difference pg_p^*−pg_p−(c_+−c_-)L², scaled by L^{3/2}, is normal with variance 27ζ(3)/π⁶. No fluctuation-scale moment convergence or higher-dimensional boundary-layer CLT is asserted.

## 2. Fermi entropy, lower cutoff, and smooth midpoint comparison

For the distinct-sum argument write λ=λ_+=C, c=c_+=1/(2C), h_0=p/L, t_a=h_0 a, and use smooth functions on [0,∞)

    F(t)=f_+(λt),
    M(t)=t/(1+e^{λt}),
    V(t)=t² e^{λt}/(1+e^{λt})².

These are the Bernoulli partition logarithm, weighted mean and weighted variance, respectively. They are twice continuously differentiable, bounded with bounded first and second derivatives (including at zero), and decay exponentially up to polynomial factors at infinity. The mean and variance integrals are

    ∫ F(t)dt = B/λ = 1/2,
    ∫ M(t)dt = B/λ² = c,
    ∫ V(t)dt = 2B/λ³ =: v >0,                            (4)

where B=(1−2^{-1})ζ(2)=C/2. For the first integral expand log(1+e^{-λt}) as its alternating exponential series, with absolutely integrable series of terms; for M expand (1+e^{λt})^{-1} similarly and integrate t. For V use M'(t) with respect to λ at fixed t, whose negative is V(t); differentiating ∫M=B/λ² is justified by a uniform integrable envelope for λ in a compact positive interval. This avoids any conditional convergence at zero. The usual integral approximation for a smooth integrable function G with integrable derivative gives

    |h_0∑_{a≥1} G(a h_0)−∫G| ≤ h_0∫|G'(t)|dt.

Indeed compare each right endpoint with the integral over its preceding cell and apply the fundamental theorem of calculus. The functions F,M,V and their powers used here satisfy these hypotheses. Thus ∑ξ_a F(t_a)=W_+=L/2+O_P(√L); ∑ξ_a M(t_a)=cL+O_P(√L) and ∑ξ_a V(t_a)=vL+o_P(L), since their means are the corresponding constants times L plus O(p), and variance p(1−p)∑ G(t_a)^2=O(L). In particular T_+=cL+O_P(√L).

The generating product for distinct coefficients, ∏_{a∈A_p}(1+e^{-λ t_a})=exp W_+, majorizes the number of distinct represented n of energy ≤E by exp(W_++λE) pathwise, for every E≥0. Substitute the random E=T_+−ε√L (positive with high probability). Since W_++λT_+=L, this gives at most exp(L−λε√L) represented integers below that cutoff, exactly the claimed lower assertion. This bounds F_p^* and g_p^* from below by floor[(T_+−ε√L)L/p] minus ceil(exp(L−λε√L)), as in the preceding S_p gap argument; the normalized loss is o(√L).

The upper cutoff requires more distinct attainable values than a modular argument alone typically yields at this narrower window. We use wide midpoint blocks whose entropy error is of smaller order than √L. Fix a constant exponent γ in (1/2,3/4), e.g. γ=5/8, and let h=ceil(p^{-1}L^γ) be an integer. Partition positive integers into complete disjoint blocks B_b={bh+1,...,(b+1)h}, b=0,1,... . Their common scaled width δ=p h/L∼L^{γ−1}, and their exact midpoint scaled weight (average over the h integer sites) is

    w_b = (p/L)(b h+(h+1)/2).

Use only the main blocks with upper scaled endpoint (b+1)δ≤R_p, where R_p=K log L and K is a fixed sufficiently large positive constant. All integers in the last partial block and beyond are unexposed; the excluded tail starts at scaled energy >R_p−δ. Choose K sufficiently large for L times the tail integrals of F,M,V beyond R_p−1 to be o(1). Let n_b be the selected count of each main block. Define count-measurable rounded sums

    W̃=∑ n_b F(w_b),    M̃=∑ n_b M(w_b),    Ṽ=∑ n_b V(w_b),
    T̃=(L−W̃)/λ.

We claim

    W̃−W_+=o_P(√L),  M̃=cL+O_P(√L),  Ṽ=vL+o_P(L),  T̃−T_+=o_P(√L).  (5)

For each G=F,M,V compare ∑ξ_a G(w_b) with ∑ξ_a G(t_a) over the full main blocks. Their difference is a sum of independent signed terms. For each block, the first-order term in G(w_b)−G(t_a) about w_b sums to zero, since ∑_{a∈B_b}(t_a−w_b)=0 exactly. Bounded second derivative gives a bound O(h δ²) for the absolute total signed difference of G-values over each block, and each individual difference is O(δ) by bounded first derivative. Thus the absolute expectation of the selected signed difference is at most O(p·#main-sites·δ²)=O(L log L·δ²), and its variance is at most O(p·#main-sites·δ²)=O(L log L·δ²) as well, by independence of ξ. Here #main-sites≤R_p L/p. Since δ∼L^{γ−1}, the expectation bound is O(L^{2γ−1}log L)=o(√L) by γ<3/4, and the variance bound is o(L). Chebyshev shows the signed difference is o_P(√L). The omitted tail from scaled energies >R_p−δ has expected sum o(1), by positive integral tail bounds and K choice. These estimates prove (5). This signed midpoint argument is essential: bounding the absolute first-order rounding discrepancy for wide cells would be too large.

The total number n of selected main slots is O(L log L) with high probability by independent binomial Chernoff. The number having rounded midpoint weight in [1,2] is at least ρ L with high probability for some fixed ρ>0, because the number of sites in those complete blocks is (1+o(1))L/p. Also each midpoint weight is positive and ≤R_p. All these restrictions are measurable in main counts. Conditional on all main block counts, label their selected vectors independently in uniformly random order within each block. The actual slot lists are conditionally uniform ordered distinct sites in their respective blocks and independent across blocks. Couple to independent uniformly sampled actual sites with replacement in each block. The conditional failure is at most ∑binom(n_b,2)/h≤n²/(2h)=O(p L^{2−γ}log²L)=o(1) on the count-good event, since h≈p^{-1}L^γ. This is a coupling of full integer sites, not just modular residues. We will prove the collision and cost assertions under the iid actual-site comparison law, after conditioning on the counts; the label-specific block midpoints remain deterministic under this conditioning.

## 3. A conditional binary Gibbs shell and its many profiles

Conditional on the main block counts, let K_j be independent Bernoulli auxiliary coefficients on each labeled main slot of midpoint weight w_j, with

    Pr_Gibbs(K_j=1)=1/(1+e^{λw_j}).

These choices are just an auxiliary profile law, independent of actual site locations. Their weighted energy Y=∑ w_j K_j has conditional mean M̃ and variance Ṽ. For each binary profile ω,

    Pr_Gibbs(ω) = exp(−W̃−λ∑_j w_j ω_j).

The sum of absolute third centered moments of these independent weighted Bernoulli variables is at most ∑ w_j³≤nR_p³=O(L log^4 L) on the count-good event. By (5) the conditional variance is in [vL/2,2vL] with high probability; hence Berry–Esseen gives a conditional standardized normal CDF error O(log^4 L/√L)=o(1), uniformly over those good counts. This use of the upper bound on midpoint weights and counts makes no claim of an exact local limit.

Fix ε>0. Restrict the midpoint energy to the shell

    I=[A_-,A_+]=[T̃+(ε/4)√L, T̃+(ε/2)√L].

Since T̃−M̃=O_P(√L), for every prescribed arbitrarily small γ_0>0 there is a fixed K_0 such that |T̃−M̃|≤K_0√L with probability at least 1−γ_0−o(1). Intersect with the other count-good events just defined. On this event standardized endpoints lie in a fixed compact interval and have separation at least ε/(4√(2v)); the normal CDF and conditional Berry–Esseen bound therefore ensure shell probability at least a_0>0 uniformly for all sufficiently large L (depending on ε,K_0). The zero profile does not lie in this shell with high probability since T̃∼cL and the shell has positive lower endpoint. We may include this as another count-good restriction.

Let U be the set of all binary profiles in this shell and N=|U|. They depend only on block counts and deterministic midpoints, not on actual site locations. By the Gibbs mass and individual profile probability at most exp(−W̃−λ A_-),

    N ≥ a_0 exp(W̃+λ A_-)
      = a_0 exp(L+(λε/4)√L) ≥ exp(L+κ_ε√L)             (6)

for some κ_ε>0 and all large L. The Gibbs weight ratio between two shell profiles is at most exp(λ(A_+−A_-))=exp(O(√L)); the uniform law on U has density relative to the original Gibbs law bounded by

    exp(W̃+λ A_+)/N ≤ exp(λ(A_+−A_-))/a_0 = exp(O(√L)). (7)

We will use this universal density comparison to preserve overwhelmingly typical overlap patterns when conditioning on the narrow shell. The main count events and tight-mean restriction have probability at least 1−γ_0−o(1); constants may depend on γ_0 but final conclusions let γ_0↓0.

## 4. Signed integer-site jitter leaves many cost-good profiles

Under the iid site comparison conditional on block counts, each actual site a_j is uniform in its assigned contiguous block of h integers, and hence t_{a_j}−w_j has mean zero and range length at most δ, independently over slots. Fix any ω∈U (it is deterministic under count conditioning). The difference between the actual scaled energy of its sum and its midpoint energy is ∑ ω_j(t_{a_j}−w_j), a sum of at most n independent bounded centered terms (zero slots cause no problem). Hoeffding gives uniformly in every such profile,

    Pr_sites(∑ ω_j(t_{a_j}−w_j) > (ε/4)√L)
      ≤ exp(−c_ε L/(n δ²))
      ≤ exp(−c'_ε L^{2−2γ}/log L) = o(1).                (8)

The exact constants are unimportant; the exponent diverges. This does not require all profiles to have small jitters. Average (8) over the uniform profile family U, and apply Markov to the random fraction violating the actual energy upper bound A_++(ε/4)√L. With conditional probability 1−o(1), at least half the N profiles have their actual scaled sum at most

    T̃+(3ε/4)√L.                                       (9)

Call those profiles cost-good. This statement and the collision estimate below hold simultaneously with high probability under the iid full-site law by union bound, not by claiming that the cost-good family is independent of locations. Indeed we estimate collisions of the entire U before selecting the cost-good subfamily. Every cost-good profile is binary, and when transferred back to the actual distinct-slot model it uses each selected generator at most once.

## 5. A large number of genuinely distinct cost-good sums

Let H be the normalized collision count over ALL profiles in U, in the iid actual-site model:

    H=N^{-2}∑_{ω,ω'∈U}1{∑_j(ω_j−ω'_j)a_j=0}.

We show uniformly on the count-good and tight-mean event

    E_sites H ≤ C/(h√L).                                 (10)

Here and below fixed constants may depend on the chosen ε,γ_0. First recall a standard elementary atom bound: the sum of m independent discrete uniforms each on a contiguous integer interval of the same cardinality h≥2 has any point mass at most C/(h√m), uniformly for m≥1, even if intervals differ by integer translations. Indeed after removing translations the characteristic function has modulus |sin(ht/2)/(h sin(t/2))| for |t|≤π. For |t|≤1/h it is ≤exp(−c h² t²), by squaring its modulus, applying cos s≤1−c_0 s² on |s|≤1, and using E(Z−Z')²=(h²−1)/6. On 1/h≤|t|≤C_0/h for fixed C_0>2π it is uniformly below some q_0<1, since the scaled ratio tends uniformly to |sin(s/2)/(s/2)| on 1≤|s|≤C_0 (and finitely many small h follow from compactness away from t=0). For larger t, sin(|t|/2)≥|t|/π bounds the modulus by π/(h|t|). Fourier inversion, integrating the m-th powers over these three regions, gives O(1/(h√m))+O(q_0^m/h)+O((π/C_0)^m/h) for m≥2 (the last estimate by integrating s^{-m} from C_0), and m=1 has exact atom 1/h. This proves the bound.

Choose two independent uniformly random profiles from U to compute E_sites H by interchanging expectation with the finite pair average. Before restricting to U, two independent Gibbs profiles have, in each of the at least ρL moderate slots w∈[1,2], probability bounded below by a positive constant of coefficient pair (1,0). These events are independent across slots, so Chernoff gives probability exp(−Ω(L)) of fewer than ρ' L such slots for a fixed ρ'>0. Multiplying by the density ratio (7) for the two uniform profiles preserves an exp(−Ω(L)) bound. Thus a typical pair has at least ρ' L columns with difference coefficient +1. Conditional on all other sites, the corresponding exact collision equation requires the sum of those independent uniform sites of common width h (though different block translations) to hit one integer. The atom bound just proved gives conditional collision probability ≤C/(h√L). No bound on any of the other coefficients or residual locations is needed.

For an atypical but distinct pair, there is at least one nonzero difference coefficient, necessarily ±1. Conditional on all other sites, a collision fixes that chosen site's exact value and has probability at most 1/h. The pair's exp(−Ω(L)) fraction is negligible relative to (h√L)^{-1}. Identical pairs have probability 1/N and collision probability one, and by (6) their contribution is also o((h√L)^{-1}), because h√L≈e^L L^{γ+1/2} while N≥e^{L+κ_ε√L}. These three disjoint possibilities prove (10). This is the one-collision case of the high-moment argument of the preceding exact-site coverage companion; for the present one-dimensional global window its first moment suffices.

Fix any 0<β<γ−1/2. Markov yields H≤L^β/(h√L) with conditional probability 1−O(L^{-β}). Combine this event with the at-least-half cost-good event of Section4. If m_s^good is the number of cost-good profiles having actual integer sum s, then ∑m_s^good≥N/2 and ∑(m_s^good)²≤N² H since the total collision count includes all cost-good pairs. Cauchy–Schwarz gives the number T_good of distinct actual cost-good sums satisfying (9) as at least

    T_good ≥ (N/2)²/(N² H) ≥ h√L/(4 L^β).               (11)

This is a lower bound on distinct INTEGER sums, not residues or representations. In particular p T_good≥constant·L^{γ+1/2−β}, whose exponent is strictly greater than 1. Both the actual-energy and integer-collision assertions transfer from the iid site model to the actual uniformly chosen distinct site lists via the conditional O(n²/h)=o(1) coupling from Section2. They hold with conditional probability 1−o(1), uniformly on the count-good and tight-mean event. If the iid comparison contains repeated sites, the transferred assertions for the actual selections still correspond to distinct subsets, since each actual slot represents a distinct selected integer and the profiles are binary.

## 6. Independent exact residuals cover the entire remaining interval

Reveal the actual Bernoulli selections in all main blocks and their auxiliary orderings. No site outside these deterministic main blocks has yet been exposed. On the event (11), take one representative for every distinct actual cost-good sum s (or take a finite subset of size the stated integer lower bound, choosing via a deterministic order). All such sums have scaled energy ps/L≤T̃+(3ε/4)√L by (9).

For any integer target n with pn/L≥T̃+(7ε/8)√L, define the list of residual integers n−s as s ranges over these distinct sums. Each residual is positive and has scaled value at least (ε/8)√L>R_p for all small p. Thus it lies strictly outside the entire exposed main-block region. Distinct sums yield distinct residual integers. Conditional on the exposed data, for this given target the residual locations are determined, and selections at these locations remain independent Bernoulli(p). Consequently the conditional probability of failing to find any selected residual is at most

    (1−p)^{T_good} ≤ exp(−pT_good)
                   ≤ exp(−c L^{γ+1/2−β}).

Whenever one is selected, n=s+(n−s) is an exact sum of DISTINCT selected integers: the main sum has binary coefficients and the fresh residual is outside every main block, so it cannot already be a summand of s.

Choose a fixed C_1>C_0+1, where C_0 is the direct source Theorem1.3's outer constant in dimension one. The number of integer targets from the (random, already count-measurable) lower endpoint above up to ceil(C_1 L²/p) is at most O(e^L L²) on every realization if truncated below at zero. Since γ+1/2−β>1, the union bound on conditional failure over *all* these targets is

    O(e^L L²) exp(−c L^{γ+1/2−β}) = o(1).

We do not assert independence of failures for different targets; their residual lists can overlap extensively, but the union bound needs no independence. This uses a single main exposure and a single cost-good family over the whole interval, not a separate pointwise argument. Beyond ceil(C_1 L²/p) all integers belong to D_p with high probability by the source outer containment. The source event need not be independent of the exposed data or residual events. Intersect the two high-probability assertions.

Finally, by (5) we may assume |T̃−T_+|≤ε√L/8 with probability tending to one. Therefore all integers of energy pn/L≥T_++ε√L belong to D_p on the constructed event. The only count restriction not already tending to probability one was the tight-mean event at probability ≥1−γ_0−o(1); all estimates conditional on it were uniform for fixed K_0. Since γ_0 is arbitrary, the unconditional failure probability tends to zero. This proves the simultaneous upper assertion in the theorem. Contrast with the earlier pointwise exact Fermi threshold: here the wide midpoint cells and distinct exact-site collision estimate provide pT_good growing strictly faster than L, enough to cover exponentially many targets even at fluctuation accuracy.

Together with the lower partition count in Section2, the largest gap and genus are sandwiched between floor[(T_+−ε√L)L/p] minus ceil(exp(L−λε√L)) and ceil[(T_++ε√L)L/p]. Since p·exp(L−λε√L)/L=o(√L) and ε>0 is arbitrary, this proves (2) jointly. Combining with (1) is valid without any independence assumption: all the o_P(√L) estimates hold jointly by a finite union bound on the same Bernoulli selection set.

## 7. Joint partition CLT and the closed covariance coefficient

We now calculate the exact covariance. For each a set t=pa/L, and regard (W_-,W_+) as sums of independent two-dimensional vectors ξ_a(f_-(λ_-t),f_+(λ_+t)). Their expectations are both L/2+o(√L), by (4) and the earlier S_p partition calculation. For any fixed real linear combination of the two weights, the cubed absolute value is bounded by a constant times the sum of their cubes; each is integrable on the half-line, with at most logarithmic singularity at zero for f_- and no singularity for f_+. The independent centered summands have total third absolute moments O(L), and variance divided by L converging to the integral of the squared combined weight. This follows from monotone Riemann sums for the squares and cross product, all nonnegative integrable decreasing functions individually; linear combinations of those three limits determine the variance. The same finite truncation/positive exponential-tail estimate as in the S_p proof justifies applying Lyapunov's triangular-array CLT to these countable sums. Therefore by Cramér–Wold the centered pair divided by √L converges to a two-dimensional Gaussian with covariance entries

    J_{--}=∫ f_-(2Ct)² dt,
    J_{++}=∫ f_+(Ct)² dt,
    J_{-+}=∫ f_-(2Ct) f_+(Ct) dt.

In the limiting cutoff fluctuations one divides the two variables by −λ_- and −λ_+, respectively, since T_±−c_±L=−(W_±−L/2)/λ_±. It remains to evaluate three elementary classical integrals.

Put I_- =∫_0∞ f_-(x)² dx, I_+=∫_0∞ f_+(x)² dx. Substituting u=e^{-x} gives I_-=∫_0^1 log²(1−u)/u du=2ζ(3), as proved in the S_p companion by a positive series. For I_+,

    I_+=∫_0^1 log²(1+u)/u du
        =2∑_{n≥2} (−1)^n H_{n−1}/n² = ζ(3)/4,

where H_n=∑_{k=1}^n1/k. To verify the last expression, expanding log²(1+u) gives coefficient at u^n of (−1)^n·2H_{n−1}/n; termwise integration is absolutely summable since ∑ H_{n−1}/n²<∞. Then H_{n−1}=H_n−1/n, and use the classical alternating Euler sum ∑_{n≥1}(−1)^{n−1} H_n/n²=5ζ(3)/8, together with ∑(−1)^{n−1}/n³=3ζ(3)/4. The alternating harmonic identity is explicitly established in C. Li and W. Chu, *Evaluating Infinite Series Involving Harmonic Numbers by Integration*, Mathematics 12 (2024), 589, Theorem2, DOI 10.3390/math12040589, https://www.mdpi.com/2227-7390/12/4/589 ; it is an exact classical input, not claimed novel. Thus 2(−5/8+3/4)ζ(3)=ζ(3)/4.

For the cross integral use the pointwise elementary identity

    f_-(2x)=f_-(x)−f_+(x),

from 1−e^{-2x}=(1−e^{-x})(1+e^{-x}). Squaring and integrating yields

    I_-/2 = I_-+I_+−2∫ f_-(x)f_+(x)dx.

Consequently

    ∫ f_-(2x) f_+(x) dx
       = (I_-/2−I_+)/2 = 3ζ(3)/8.

All integrals converge absolutely by the stated envelopes. By rescaling x=Ct, J_{--}=ζ(3)/C, J_{++}=ζ(3)/(4C), J_{-+}=3ζ(3)/(8C). Divide these respectively by λ_-²=4C², λ_+²=C² and λ_-λ_+=2C² to obtain the covariance entries of the limiting cutoff pair:

    Var(Z_-)=Var(Z_+)=ζ(3)/(4C³)=54ζ(3)/π⁶,
    Cov(Z_-,Z_+)=3ζ(3)/(16C³)=(3/4)·54ζ(3)/π⁶.

The matrix is positive definite since diagonal variance positive and correlation 3/4 strictly between −1 and 1. The earlier and new couplings (1)–(2) and Slutsky's theorem now prove the joint five-dimensional statement and the variance of the difference, exactly (3).

## 8. Scope

The fluctuation theorem covers the largest gap and genus of distinct subset sums as well as the prior three semigroup invariants, under the same Bernoulli generator realization. It does not merely show the sharp Fermi leading scale or the marginal normality: the two random entropy thresholds have a computable joint covariance. It uses smooth Fermi weights at zero for the signed midpoint comparison, conditional count-dependent Gibbs shell, full integer-site sampling and collision bound to obtain enough distinct low-cost sums, and the source-credited fresh residual union bound. In dimension one this proves sharp simultaneous coverage at fluctuation scale; the earlier higher-dimensional interior results remain separately scoped at the leading scale. No claim of higher-dimensional fluctuation covariance, centered-moment convergence, or a complete finer pointwise membership profile is made.