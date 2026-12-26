# Aperiodicity exactly implies Stenlund's alternating-return condition for uniformly elliptic balanced walks

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical audits passed. Primary source M. Stenlund, *A local limit theorem for random walks in balanced environments*, Electron. Commun. Probab.18 (2013),19, DOI10.1214/ECP.v18-2336, arXiv1206.5182 https://arxiv.org/pdf/1206.5182, Theorem3 assumption (A4) and discussion on p5. Stenlund explicitly suggested (A4) may be equivalent to aperiodicity, based on simulation, under the other local-limit hypotheses. E. Csáki and A. Földes, *Some Open Questions About the Anisotropic Random Walks*, Entropy26 (2024),1082, DOI10.3390/e26121082, §4 Questions4,5,6, https://www.mdpi.com/1099-4300/26/12/1082, reprints (A4) as condition (iii) of Theorem15 and repeats that open issue; underlying source is their *On the local time of anisotropic random walk on Z²*, J. Theor. Probab.37 (2024),1654–1673, arXiv2302.10041 https://arxiv.org/pdf/2302.10041, Theorem C (A4), Remark3 and Theorem1.1. Conventional exact author/condition and alternating return queries found only those primary sources, not a matching proof. Live repo commit searches Stenlund,1206.5182 and anisotropic aperiodicity returned no hits at freeze. Priority remains provisional. Existing lazy sufficient condition, Stenlund heat bounds and surrounding local-limit theorem are credited as prior.

## Theorem

Consider the balanced nearest-neighbor Markov chain on Z with

    P(y,y+1)=P(y,y−1)=p_y,    P(y,y)=r_y=1−2p_y,

where δ≤p_y≤1/2 for some δ>0. The following statements are equivalent:

1. At least one p_y<1/2, equivalently the chain is aperiodic.
2. For one (equivalently each) fixed starting site x, Stenlund's condition (A4) holds:

       sup_{n≥0}√n sup_{N≥n} Σ_{m=n}^N
          [P^(2m+2)(x,x)−P^(2m+1)(x,x)] <∞.

In fact under (1), for each fixed x the series of absolute differences has a quantitative tail:

    Σ_{m≥n}|P^(2m+2)(x,x)−P^(2m+1)(x,x)| ≤ C_x/√(n+1).         (1)

This uses only the lower ellipticity δ and existence of a single holding site (not uniformly positive holding, any averaged regularity, a scaling limit, or spatial stationarity). It resolves the literal equivalence suggested by Stenlund within his uniformly elliptic subclass. In the Csáki–Földes source Theorem15 the lower ellipticity is already required, and their assumed common γ>1 excludes p_y≡1/2. Thus condition (iii) is redundant: Theorem15 holds with its assumptions (i) and (ii) alone. In particular it yields the common generalization of the source periodic return Theorem12 and periodic-like Theorem15 asked in Q6, still retaining those explicit common-γ, Eq9 rate and lower-ellipticity assumptions. Q4 and Q5 are answered in that class. No claim of arbitrary vanishing p_y, unequal γ, or full Q8/Q9 under only averaged limits.

## 1. Parity conjugation and spectral separation

On ℓ²(μ) with μ(y)=1/p_y, P is a bounded self-adjoint Markov contraction by detailed balance. Let Jf(y)=(-1)^y f(y), a unitary involution. Directly on each coordinate,

    J(I+P)J = (I−P)+2r =: A,

where r is the multiplication operator by r_y. Indeed offdiagonal nearest-neighbor terms are negated by J while the holding terms are unchanged. The right side has nonnegative quadratic form equal to the nearest-neighbor energy plus nonnegative killing potential. The semigroup e^(-tA) is the transition sub-Markov semigroup of the continuous-time reversible walk with jump rate p_y to each neighbor, killed at rate 2r_y. This follows by its bounded-rate generator −A=P−I−2r; equivalently by Feynman–Kac for the walk of generator P−I and nonnegative potential. All rates bounded, so nonexplosion holds.

Let ν_x be the probability spectral measure of P at normalized point mass δ_x/√μ(x). Then

    P^k(x,x)=∫_{[-1,1]}λ^k ν_x(dλ),
    ∫ e^(-t(1+λ))ν_x(dλ)= (e^(-tA))(x,x),                       (2)

where J maps this point mass to either sign itself. We prove the right side ≤C_x(t+1)^(-3/2) under one nonzero killing rate. This is the key negative-spectral-edge estimate.

## 2. Kernel upper bound and survival at one defect

The unkilled continuous-time chain of generator P−I has uniform transition upper bound C(t+1)^(-1/2). This is the classical 1D Nash estimate (cf. Stenlund's heat bound, Lemmas 9–10; numbering depends on version). For clarity, under δ≤p_y≤1/2 the reversible norms for μ are uniformly comparable to counting norms and Dirichlet energy E(f)=Σ_y(f(y+1)−f(y))². Fourier splitting on Z gives ||f||_2^6≤C E(f)||f||_1^4: bound low frequencies by Cr||f||_1² and high by Cr^-2 E, absorb with r proportional to ||f||_2²/||f||_1². For the evolving probability density u(t)=e^{t(P−I)}δ_x/μ(x), the L¹ norm remains one and d/dt||u(t)||²=-2E(u)≤-c||u||_2^6. Hence ||u(t)||²≤C(t+1)^(-1/2) (bounded initial value), and reversible Cauchy–Schwarz splits time to obtain the all-pair density bound. Multiplication by μ(y), bounded uniformly above, gives the transition bound. In particular the killed semigroup has transition probabilities at most those of the unkilled one.

Choose one holding site a with r_a>0. To upper-bound survival it suffices to kill only at a at rate κ=2r_a, while deleting all other killing rates; pathwise Feynman–Kac or independent kill clocks prove this domination. The continuous-time unkilled walk has independent fair signs in its embedded jump chain (because the two rates at each site coincide). The wait at y is exponential rate2p_y≥2δ, so its elapsed hitting times are stochastically bounded above by the sum of iid Exp(2δ) waits over the corresponding SSRW jump count, using independent uniforms for holding times. The SSRW hitting time of a fixed point from a fixed starting point has discrete tail C_x/√(k+1), by reflection principle; the same holds with absolute constant for starts a±1. For continuous time t, the probability of not hitting by t is ≤P(jump-count hitting time>floor(δt))+P(sum of floor(δt) iid Exp(2δ)>t) ≤ C_x/√(t+1), using an exponential Chernoff bound on the second term and enlarging the constant for small t. This also covers first arrival from x=a trivially.

At a, the competing killing and departure clocks have combined rate κ+2p_a and probability q=κ/(κ+2p_a)>0 of killing first. The waiting time until the first event is independent of its type (competing exponentials); on departure the walk goes to either neighbor uniformly and then returns to a almost surely, since the embedded SSRW is recurrent. By strong Markov the number of surviving departures before killing is geometric, and is independent of the excursion durations and event waiting times conditional on departure count: the fresh race type at each return is independent of past durations and its own waiting time. We may construct these quantities using independent sequences, including potentially unused excursions. Thus the lifetime from x for the single-defect killing is distributed as an initial hitting time plus a sum of G excursions and G+1 event waits, with G geometric and each duration tail C_x/√(t+1) or C/√(t+1) uniformly over its neighbor starting point. A union bound conditional on G=k at threshold t/(2k+2) for each term gives ≤C_x(1+k)^(3/2)/√(t+1), including the initial hit (adjust constants for small t). Taking expectation and the geometric moment gives

    s_x(t):=Σ_y (e^(-tA))(x,y)≤ C_x/√(t+1).                    (3)

This is uniform in elapsed time for each fixed x, not uniform as the starting point goes far from the holding site. The latter is not needed.

## 3. Triple splitting gives the t^-3/2 diagonal

Write K_t=e^(-tA) and split time into thirds. By reversibility relative to μ, and the uniform unkilled bound in Section 2,

    K_(3t)(x,x)
       = Σ_{y,z} K_t(x,y)K_t(y,z)K_t(z,x)
       = Σ_{y,z} K_t(x,y)[K_t(y,z)/μ(z)] μ(x)K_t(x,z)
       ≤ C μ(x)(t+1)^(-1/2) [Σ_y K_t(x,y)]²
       ≤ C_x (t+1)^(-3/2).

This uses the killed kernel density in the middle (bounded by the unkilled density), and two survival factors from the fixed observation point. A two-way split that supplied just one survival factor would not suffice. Reparameterize 3t and use (2) to obtain

    ∫ e^(-t(1+λ))ν_x(dλ)≤C_x(t+1)^(-3/2).                     (4)

For completeness, the ordinary (positive-edge) discrete diagonal P^(2m)(x,x)≤C(m+1)^(-1/2) is Stenlund's prior uniformly elliptic heat bound. It can also be seen directly from the same continuous-time estimate and (4): for λ≥0, λ^(2m)≤e^(-2m(1−λ)), whose integral is bounded by the unkilled continuous-time diagonal; for λ<0, |λ|^(2m)≤e^(-2m(1+λ)), bounded by (4). Thus no assumption about spectral positivity of P itself has been made.

## 4. Absolute summability tail and converse

For m≥0, the difference appearing in (A4) is

    d_m=∫ λ^(2m+1)(λ−1)ν_x(dλ).

The contribution from λ≥0 is nonpositive; its sum of absolute values over m≥n equals

    ∫_[0,1) λ^(2n+1)(1−λ)/(1−λ²)ν_x(dλ)
       ≤∫_[0,1] λ^(2n)ν_x(dλ)≤C(n+1)^(-1/2).

At λ=1 the difference is zero; dropping that term is legitimate. The contribution from λ<0 is nonnegative, and

    0≤ λ^(2m+1)(λ−1)
       = |λ|^(2m+1)(1+|λ|)
       ≤ 2 e^(-(2m+1)(1+λ)).

Integrating using (4) and summing yields C_x∑_{m≥n}(m+1)^(-3/2)≤C'_x(n+1)^(-1/2). Tonelli applies to nonnegative contributions separately. The triangle inequality now proves (1) for each fixed x, and hence (A4).

Conversely if every p_y=1/2, chain is ordinary SSRW and P^(2m+1)(x,x)=0 while P^(2m+2)(x,x)~1/√(π(m+1)), a nonsummable positive sequence. Thus for any n≥1 the inner supremum over N is infinite and (A4) fails. Positivity of every p_y makes the chain irreducible. If at least one r_y>0, its self-loop yields period one at that vertex and hence at every vertex; if no self-loop the walk is exactly bipartite period two. This proves all stated equivalences.

## 5. Applications to the exact source theorems

Theorem15 in Csáki–Földes 2024 §4 assumes (i) source Eq9 with 1<γ<∞ and 1/2<η<∞, (ii) inf_y p_y>0, (iii) exactly the (A4) sum. Their Eq9 common average implies at least one p_y<1/2 because all equal1/2 would give γ=1, so our theorem proves (iii) from (i),(ii). Therefore their exact earlier return conclusion

    P(C(2N)=(0,0)) ~ 1/[4π N p_0 √(γ−1)]

holds assuming only (i) and (ii). We do not rederive the planar local-limit steps or claim their source conclusion as a new theorem under unchanged hypotheses; new content is removal of condition (iii). All periodic environments have inf p_y>0 and satisfy source Eq9 for any fixed η∈(1/2,1) by bounded period partial sums (the source uses little-o, so η=1 is not inferred), provided γ>1 as in the source. Hence this result contains their older periodic Theorem12 and periodic-like Theorem15 as special cases, answering the specific common generalization Q6 with quantitative (A4) proof. The literal Q4 asks a class beyond full laziness, and Q5 conditions equivalent and simpler; here a single holding row is necessary and sufficient in the uniformly elliptic class.

Stenlund's original Theorem3 discrete-time local limit conclusion (9) also now follows from its other hypotheses in every uniformly elliptic aperiodic balanced environment. That is a direct application of his prior theorem, not an independent derivation of the same local limit. He did not assume uniform ellipticity in every formulation; our equivalence is explicitly conditional on it. Positive holding at just one site may occur even when inf_y r_y=0. In particular no global spectral gap near −1 has been asserted: the polynomial decay at a fixed observation site is sufficient and handles a genuinely nonlazy, potentially spectrally degenerate environment.

For the broader Q8 with common γ, the strengthened return result is still under Eq9's rate and uniform ellipticity. The case γ=1, unequal γ, arbitrary slower convergence in the average, or degenerate lower rates is not settled. No external mathematical acceptance or exhaustive prior claim.