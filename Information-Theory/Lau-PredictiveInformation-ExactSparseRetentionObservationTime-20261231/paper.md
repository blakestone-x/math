# Exact observation-time tradeoffs under increasingly sparse input retention

Companion to the Gaussian–Poisson crossover proof (frozen SHA256 c5cdb9c6c4a783e09c915084add9c483cf23739f1e2722c6bf39a65b3dec86f4). This note draws hitting-time consequences that answer the source's partial-recording question quantitatively. It uses the same binary permutation model and regular output cancellation J>0. No new limit theorem is assumed beyond that companion.

Write

  P(u,v)=1−2B(u,v)+B(2u,2v)

for the two-resource limiting predictive information. Here u,v respectively count scaled weak-output time and the expected number of retained inputs per half-window. Let e∈(0,1) be a fixed predictive-information target, and let L_e(ε,α) be the minimum window length per side attaining it in the stationary partially retained record, when it exists.

**Corollary.**

1. If α_ε/ε²→β∈[0,∞), then

   ε² L_e(ε,α_ε) → t_e(β),

where t_e(β)>0 is the unique solution of P(t,βt)=e. At β=0 it is the Gaussian coefficient Ψ^(-1)(e)/J of the baseline.

2. If q₀≠q₁, α_ε→0 and α_ε/ε²→∞ as ε→0 through nonzero values, then

   α_ε L_e(ε,α_ε) → v_e,

where v_e>0 is the unique solution of P(0,v)=e. Thus a vanishing fraction of recorded settings suffices to reduce the window order from ε^(-2) to α_ε^(-1), with an exact leading coefficient. In the perfectly revealing case (disjoint supports q₀ and q₁),

   v_e = −log(1−√e).

This includes both regular and period-two phase updates. It asserts no comparable tradeoff if the recorded mark channel itself is uninformative at cancellation.

**Proof.** We first establish the needed strictness and continuity of the limit functions. By §5 of the Gaussian–Poisson companion, P(u,v) is the mutual information between two independent copies of a specific experiment conditional on a common uniform binary sign. In one half, the experiment consists of an independent Gaussian sign channel with strength Ju, and a disclosed Poisson(v) count of IID auxiliary marks (each is a uniform independent bit A revealed along with a label m sampled from q_(S⊕A)). When q₀≠q₁ this auxiliary mark channel is informative: some measurable event in the bit-and-label observation has different probabilities for the two signs.

For an arbitrary binary sign with a strictly nondegenerate prior, any two informative channels C,D that are conditionally independent given the sign have I(C;D)>0. To prove this, choose one measurable event from each channel whose conditional probabilities differ between the signs. The covariance of their indicators equals π(1−π) times the product of those two nonzero differences, and hence is nonzero. Thus their joint law cannot be the product law; equivalently their mutual information is strictly positive.

The half-experiment at finite scales (u,v) is equivalent, up to extra information independent of the sign, to its observation at smaller scales (u',v') plus independent conditional increments of the Gaussian and marked Poisson channels, when u≥u',v≥v'. For Gaussian observations this follows by orthogonal rotation of independent Gaussian noises; a signal observation of strength Ju combines smaller strength Ju' and additional strength J(u−u'). For the Poisson component split labels by independent thinning, or combine independent Poisson counts of marked observations; the allocation tags conditional on the pooled count and marks have no sign dependence because the marks are identically distributed. These transformations preserve all relevant mutual informations with the sign and with the other half.

Suppose the smaller half-experiment is informative, and the additional increment channel is also informative. Let U,V denote the smaller two independent halves conditional on the sign, and C an independent additional increment on the first half. The smaller U leaves a strictly nondegenerate posterior on the event that its Poisson count is zero (probability e^(−v')>0): finite Gaussian likelihoods of both signs are everywhere positive, or no Gaussian signal is present. Conditional on any such observation of U, the channels C and V remain conditionally independent given the sign, with the same informative conditional laws. The elementary binary covariance lemma therefore gives I(C;V|U)>0. Hence

  I(U,C;V) = I(U;V)+I(C;V|U)>I(U;V),

and adding the other half's increment cannot decrease information. Thus P strictly increases along any ray of scales on which the initial positive-scale half and the increments are informative. From the zero scale the same covariance lemma applied to the first two informative halves gives strict positivity.

For t>0 the half-experiment at (t,βt) is informative because J>0 and its Gaussian channel is nonzero, and increasing t adds an informative Gaussian increment. This proves strict monotonicity of t↦P(t,βt) on [0,∞). If q₀≠q₁ the Poisson half at any v>0 is informative because its count has positive probability of being one (and the count distribution itself is sign-independent); increasing v adds an informative Poisson increment. Therefore v↦P(0,v) is likewise strictly increasing. Both functions are continuous: in the Gaussian–Poisson representation, Gaussian noises can be coupled continuously in strength, Poisson counts are continuous in total variation in their parameter, and the posterior entropy is bounded and continuous on the finite log scores with value zero at perfectly revealing +∞. At zero, both functions equal zero. Along the first ray as t→∞ the Gaussian signal alone identifies the sign with vanishing error. Along the pure Poisson ray, if q₀≠q₁, the sign is identified with vanishing error by the increasing number of IID informative auxiliary marks (Poisson count→∞ in probability; e.g. a frequency of a mark event with distinct sign probabilities distinguishes the signs). The binary conditional entropy therefore goes to zero, by the ordinary binary Fano inequality, and the two-half information goes to one. Thus each inverse threshold in the corollary exists and is unique.

For any fixed ε and α, predictive information is nondecreasing with the integer window length L by nested windows/data processing. In case 1 choose t_-<t_e(β)<t_+ positive and put L_±=floor(t_±/ε²). Then L_±ε²→t_± and L_±α_ε→β t_±. The Gaussian–Poisson theorem gives the limiting predictive informations P(t_±,β t_±), which strictly bracket e. Hence for all sufficiently small ε the minimum exists and lies between these lengths. Letting the two choices approach t_e proves the first limit.

In case 2 choose v_-<v_e<v_+ and L_±=floor(v_±/α_ε); now L_±ε²→0 and L_±α_ε→v_±. The same theorem and strict monotonicity of the pure Poisson profile bracket the minimum and give the second limit. Using the baseline L_e(ε,0)∼[Ψ^(-1)(e)/J]ε^(-2), the time-saving ratio is asymptotic to [Ψ^(-1)(e)/(J v_e)] α_ε/ε², which diverges despite α_ε→0. Finally the perfectly revealing profile P(0,v)=(1−e^(−v))² yields the displayed closed form for v_e. QED.
