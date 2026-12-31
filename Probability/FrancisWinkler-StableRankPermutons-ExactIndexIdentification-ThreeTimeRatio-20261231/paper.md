# Exact stable-index identification of Lévy rank permutons from three-time ordinal probabilities

## Abstract

The continuous symmetric stable rank-permuton family interpolates between the recursive separable and Wiener permutons, all with the same two-dimensional arcsine intensity. We show that the full permuton laws are pairwise distinct: three-point ordinal probabilities with constrained horizontal locations already identify their stable index. An exact characteristic function and a sharp small-time-ratio asymptotic give two independent scalar identification formulas. No path reconstruction from the permuton is needed.

## 1. Setting and statement

Our companion, *A continuous stable Lévy rank-permuton family between the recursive separable and Wiener permutons* (immutable repository commit a245632ebd98ece92f5190064b7c545e6373f64c, https://github.com/blakestone-x/math/commit/a245632ebd98ece92f5190064b7c545e6373f64c), defines for 0<α≤2 the random graph permuton M_α of the symmetric strictly α-stable process L_α on [0,1], normalized by E exp(iu L_α(t))=exp(−t|u|^α). Its height function is H_α(L_α(t)) where H_α is the continuous CDF of that path's occupation probability. It defines M_0 as the unbiased random recursive separable permuton, proves weak continuity of α↦Law(M_α) on [0,2], and that all laws have the common Francis–Winkler two-dimensional arcsine intensity. We use those conclusions, especially continuity at zero, as direct antecedents. Francis–Winkler arXiv:2312.09368v2 studies the Wiener and recursive separable endpoints and their separate discrete interpolation, not this stable-index identification.

For a>0 choose three fixed times in (0,1),

    t_0=1/4,       t_1=t_0+a/[4(1+a)],       t_2=1/2.

The respective adjacent spacings have ratio a. For δ>0 small enough that the three intervals [t_j,t_j+δ] are disjoint and inside (0,1), take three independent samples from the random permuton, condition the jth sample's horizontal coordinate to lie in the jth interval, and let P_(α,δ)(a) be the averaged conditional probability that their vertical coordinates in time order have pattern 132 (first smallest, second largest, third intermediate). Define

    F_α(a)=4 lim_{δ↓0} P_(α,δ)(a).                             (1)

This is a scalar determined by the law of the random permuton, not by its intensity alone.

**Theorem.** The limit in (1) exists for all a>0 and α∈[0,2]. For α>0, let Y,Y' be independent copies of the standard symmetric α-stable random variable of characteristic function exp(−|u|^α). Then

    F_α(a)=Pr(a^(1/α)|Y|>|Y'|).                                (2)

The function x↦F_α(exp x) is the CDF of the symmetric real random variable R_α=α(log|Y|−log|Y'|), whose characteristic function is

    E exp(iu R_α)=(2/α) tanh(παu/2)/sinh(πu),                  (3)

with value one at zero, and

    Var R_α=π²(1/3+α²/6).                                     (4)

At α=0, the exact formula is F_0(a)=a/(1+a), the CDF of the standard logistic law at log a; its characteristic function is πu/sinh(πu), with variance π²/3. Consequently, the laws M_α are pairwise distinct for α∈[0,2]; explicitly α is recovered by sqrt[6(Var R_α/π²−1/3)]. The previously established continuous family is thus homeomorphic, in its random-permuton law topology, to the closed interval [0,2].

A second identification is provided by the exact small-a asymptotics:

    F_0(a) ~ a,
    F_α(a) ~ [2 tan(πα/2)/(πα)] a,                 0<α<1,
    F_1(a) ~ (4/π²) a log(1/a),
    F_α(a) ~ [4/(πα sin(π/α))] a^(1/α),           1<α≤2.       (5)

In particular the subcritical coefficient is strictly increasing from 1 to infinity as α rises from zero to one. Neither exact stable ratio distributions nor stable tail or fractional-moment formulas in isolation are claimed as novel; their recovery from the constrained ordinal permuton law is the contribution.

## 2. Recovering exact time-local ordinal probabilities

For a permuton μ and fixed disjoint intervals I_j as above, the conditioning event for three independent samples from μ has probability δ³, since each horizontal marginal is uniform. Thus its conditional pattern probability, averaged over a random μ, is exactly δ^(−3) times the averaged mass under μ⊗3 of the set

    x_j∈I_j for j=0,1,2,     y_0<y_2<y_1.

This depends solely on Law(μ). Moreover it is continuous in that law in the weak topology: for deterministic permuton convergence, the discontinuities of the indicator are contained in the horizontal interval-end hyperplanes and vertical equality hyperplanes. Each has product-measure mass zero under every permuton, by its uniform marginals. Weak product convergence and Portmanteau therefore give continuity of the conditional pattern probability as a bounded real function of μ, and thus continuity of its expectation under convergence in law.

For α>0, conditional on L_α, samples of M_α correspond to uniform observation times in the respective intervals. Their vertical ranks agree with the ranks of the process values themselves almost surely. Indeed the occupation CDF is nondecreasing and the random-time transformed values have no ties: their conditional joint law before restricting to intervals has independent uniform vertical marginals, so the tie event of probability zero stays null upon the positive-probability conditioning. Consequently the conditional time-averaged pattern probability may be computed from the original process. At the fixed three times, the consecutive differences are independent stable variables with scales proportional to the 1/α powers of the time lengths. A strictly stable variable is atomless (its characteristic function is integrable), as is their sum. Stochastic continuity as the intervals shrink gives joint convergence in probability of the three observations to the fixed-time values, whose ordinal comparisons have no ties almost surely. Equivalently use right continuity of the paths by coupling each time to t_j+δ V_j with fixed independent uniforms V_j. Therefore the conditional pattern limit equals the exact fixed-time ordinal probability.

The event 132 means first increment positive, second negative and the first magnitude exceeds the second magnitude. Symmetric atomless increments have fair signs independent of magnitudes, and the two increments are independent. Their common absolute scale cancels and the time-length ratio is a, proving (2).

Taking logarithms in (2) gives Pr(R_α>−log a). R_α is symmetric with continuous distribution (each log magnitude has a density by the stable density), so this equals Pr(R_α≤log a). This proves the CDF interpretation.

## 3. Exact ratio transform

For completeness we derive the stable complex moment used here. Let 0<α<2, γ=α/2 and let S_γ be the positive standard stable variable with Laplace transform E exp(−tS_γ)=exp(−t^γ). Take a standard normal G independent of S_γ. The Gaussian subordination identity follows immediately from conditional characteristic functions:

    Y has the law of sqrt(2S_γ) G.

For t>0, Tonelli and the gamma integral give

    E S_γ^(−t)
     = Γ(t)^(−1) ∫_0^∞ u^(t−1) exp(−u^γ) du
     = Γ(1+t/γ)/Γ(1+t).

For 0<t<γ, similarly use x^t=[t/Γ(1−t)]∫_0^∞(1−exp(−ux))u^(−t−1)du; substitution v=u^γ and the same identity give E S_γ^t=Γ(1−t/γ)/Γ(1−t). Both formulas extend to the open vertical strip of complex moments by analyticity: between any two real moment orders strictly in the strip, absolute values (including logarithmic derivative factors on smaller strips) are bounded by the sum of moments at slightly enlarged real endpoints. This yields the holomorphic expectation and the identity theorem applies. The Gaussian absolute moment integral is E|G|^s=2^(s/2) Γ((1+s)/2)/sqrt(π) for Re s>−1. Independence therefore gives the familiar Mellin identity, in particular on the imaginary axis,

    E|Y|^s
      = 2^s Γ((1+s)/2) Γ(1−s/α) /
              [sqrt(π) Γ(1−s/2)],        −1<Re s<α.          (6)

For α=2, Y has law sqrt(2)G and the same formula holds (the last gamma ratio cancels; all positive moments then exist). Thus (6) follows from elementary gamma integrals and known Gaussian subordination, not a new stable-moment result.

By independence and conjugation,

    E exp(iu R_α)= |E |Y|^(iαu)|².

The identities |Γ(1+ix)|²=πx/sinh(πx) and |Γ(1/2+ix)|²=π/cosh(πx), each from the reflection and recurrence formulas, turn (6) into

    [1/cosh(παu/2)] [πu/sinh(πu)] [sinh(παu/2)/(παu/2)]
      =(2/α) tanh(παu/2)/sinh(πu).

This proves (3). Finite positive and negative fractional moments from (6) imply finite second moments of log|Y| (a squared logarithm grows slower than any fixed positive power at infinity and any fixed negative power near zero). Expanding tanh z=z−z³/3+O(z⁵) and sinh z=z+z³/6+O(z⁵) gives

    E exp(iu R_α) = 1−π²(α²/12+1/6)u²+O_α(u⁴),

so its variance is (4).

## 4. Endpoint α=0 and full identification

As α↓0, (3) tends pointwise to πu/sinh(πu), continuous at zero. This is the characteristic function of the standard logistic distribution with CDF x↦1/(1+exp(−x)): if U is uniform on (0,1), then log[U/(1−U)] has this CDF, and its characteristic function is the beta integral B(1+iu,1−iu)=Γ(1+iu)Γ(1−iu). Thus R_α converges weakly to R_0 with this law, by Lévy's continuity theorem. Since the CDF is continuous, F_α(a)→a/(1+a) for each a>0.

We must also check that the restricted time probability used in (1) for M_0 has this endpoint value. Fix the three disjoint intervals at positive δ. For M_α with α>0, use the time-conditioned independent-increment analysis of Section 2 before shrinking the intervals: conditional on their actual sorted times T_0<T_1<T_2, the probability of 132 is (1/4) F_α((T_1−T_0)/(T_2−T_1)). The times are independently uniform in their assigned intervals and do not depend on the law M_α, because the horizontal marginal is deterministic. For each such triple, the ratio is strictly positive. Bounded convergence as α↓0 therefore gives the averaged endpoint probability (1/4)E[A/(1+A)] where A is this random time ratio. By the companion's established weak continuity of Law(M_α) at zero and the continuity of the constrained sample probability from Section 2, this is exactly P_(0,δ)(a). Sending δ↓0 gives F_0(a)=a/(1+a), as asserted. No pointwise representative of the recursive separable permuton graph is required.

Since equal permuton laws would give the identical CDF x↦F_α(exp x), their corresponding finite variances must coincide. The formula π²(1/3+α²/6) is strictly increasing on [0,2], including the logistic endpoint. Thus each α is uniquely identified. The continuous injective map established by the companion is defined on the compact interval [0,2] and takes values in the Hausdorff space of probability laws on the compact metric permuton space. It is a homeomorphism onto its image.

## 5. Sharp small-time-ratio behavior

Write X=|Y|, X'=|Y'|, independent, and let ε=a^(1/α). Set h(x)=the density of X on x>0, and h(0)=2 f_Y(0)>0. Since exp(−|u|^α) is integrable, Fourier inversion gives a bounded continuous density f_Y with

    f_Y(0)=Γ(1/α)/(πα).

For 1<α≤2, (6) gives E X=2 Γ(1−1/α)/π<∞. The distribution function H of X obeys H(t)/t→h(0) at zero and H(t)≤||h||∞ t for all t. Then

    ε^(−1)F_α(a)= E[H(ε X)/ε] → h(0) E X

by dominated convergence. Gamma reflection simplifies this to 4/[πα sin(π/α)], exactly the last case of (5).

For 0<α<1 use the classical stable tail formula

    Pr(X>x) ~ C_α x^(−α),   C_α=2Γ(α)sin(πα/2)/π,

credited to Samorodnitsky–Taqqu, *Stable Non-Gaussian Random Processes* (1994), Property 1.2.15. It yields the all-x upper bound Pr(X>x)≤C' x^(−α) by adapting the constant on bounded x. For comparison, one can derive this same constant by applying the standard Karamata Laplace Tauberian theorem to S_γ: its tail is asymptotic to x^(−γ)/Γ(1−γ) since 1−E exp(−tS_γ)~t^γ; conditioning on G in the subordination identity and dominating by a constant times |G|^α gives the tail constant 2^αΓ((1+α)/2)/[sqrt(π)Γ(1−α/2)], equal to C_α by reflection and duplication.

Now F_α(a)=E[Pr(X>X'/ε | X')]. Upon division by a=ε^α the integrand tends to C_α (X')^(−α) and is bounded by C' (X')^(−α). This is integrable (bounded density at zero and α<1, bounded negative power past one). Hence

    F_α(a)/a → C_α E X^(−α).

Formula (6) at s=−α gives E X^(−α)=2^(−α)Γ((1−α)/2)/[sqrt(π)Γ(1+α/2)]. Multiplying by C_α, applying duplication to Γ(α), recurrence to Γ(1+α/2) and reflection to Γ((1+α)/2)Γ((1−α)/2) gives 2 tan(πα/2)/(πα). This coefficient strictly increases because tan t/t strictly increases on 0<t<π/2 (equivalently t sec²t−tan t>0 by integration or differentiation). Its limits are 1 and infinity.

For α=1, Y is the standard Cauchy with density 1/[π(1+x²)], by Fourier inversion, so

    F_1(a)= (4/π²) ∫_0^∞ arctan(ax)/(1+x²) dx.

Split at x=1 and x=1/a. For 0<a<1 the outer regions each contribute O(a): at x≤1 use arctan(ax)≤ax, and at x≥1/a use arctan≤π/2 and the integrable x⁻² tail. On [1,1/a], arctan(ax)=ax+O(a³x³), since ax≤1. Integrating the error divided by 1+x² gives O(a) because ∫_1^(1/a) x³/(1+x²)dx=O(a⁻²). The main term is (a/2)[log(1+a⁻²)−log2]~a log(1/a). Thus the Cauchy case follows. The α=0 case is immediate from its exact logistic formula. This proves (5).

## 6. Attribution and exact scope

This companion uses the previous continuous stable rank-permuton theorem; it does not reclaim that family construction, the common intensity, Linnik sampling, or the distinct earlier discrete interpolation. Classical stable law formulas and subordination are explicitly acknowledged, and the exact ratio transform is derived rather than asserted as a new stable-distribution identity. The new result recovers these ratios from constrained ordinal probabilities of the permuton, yielding full pairwise index identification. See Francis–Winkler, *Permutations from Random Walk*, arXiv:2312.09368v2, https://arxiv.org/abs/2312.09368, in particular Theorems 16,29,31–34; stable tail antecedent Samorodnitsky–Taqqu (1994), Property 1.2.15; Laplace-tail equivalence is Karamata's Tauberian theorem, e.g. Bingham–Goldie–Teugels, *Regular Variation*, §1.7 and §8.1. No claim about all other Lévy parameters, skew-stable laws, identifiability from a single unconstrained fixed-size pattern, or mutual singularity is made.
