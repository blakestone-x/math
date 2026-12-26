# Exact calendar-time extremal gap for the instantaneous-tumbling particle

Author-side candidate, December 26, 2026. Source F. Mori, P. Le Doussal, S.N. Majumdar, G. Schehr, *Universal Properties of a Run-and-Tumble Particle in Arbitrary Dimension*, Phys Rev E102 (2020)042133, arXiv:2006.06989, §II A pp3 and III instantaneous-tumbling model with Poisson redraw rate γ, uniform directions, fixed speed or iid positive random speed; §VI p32 expressly asks for the time between the minimum and maximum of the projected RTP. Also Mori–Majumdar–Schehr arXiv:2002.12352 §VII p25 asks run-and-tumble extremal gaps. The existing public math repository 2006.06989 result concerns occupation-time universality and is not this gap question. Direct current repo exact source ID returned occupation papers; no calendar-time gap. A contemporaneous outside Astra session commit 3227ae3b65c27b004ee905e0fb07cfd2fd0ab17e contains exact signed discrete walk gap formula and stable scaling, and a range-biased stable bridge decomposition. The present proof is an explicit marked-duration extension of its signed deletion/rotation mechanism, which we credit fully, as well as the first author's earlier anti-periodic bridge proof (Mori 2022 thesis). No new claim on those mechanisms; no claim that same time-gap law is universal in dimensions. The distinct result is exact full fixed-calendar-time RTP gap law, atoms, nonuniversality and certified evaluation. Conventional focused RTP/time-gap searches returned source, marginal and occupation literature, no matching exact marked RTP formula. Priority provisional, no external peer review, no formal verification.

## 1. Model and statements

Let γ>0 and let V be any finite real random variable with symmetric law satisfying P(V=0)=0. Independent copies of V are drawn at time 0 and each event of a rate-γ Poisson process; between events the path X(t) is linear with this slope. This is exactly the projected instantaneous-tumbling RTP in every dimension d≥1 (uniform spherical direction, iid positive finite speed); the distribution of V may also be arbitrary symmetric nonzero, not necessarily continuous, with no moments assumed. Canonical one-dimensional fixed speed ±v redraws, including draws retaining the existing sign, are covered. If one instead defines telegraph flip rate β with actual forced sign reversals, the equivalent redraw rate is γ=2β. Source counts initial choice as tumble n=1; here N is number of redraws strictly after time 0. The number of linear segments is n=N+1.

For observation duration T>0, let t_min,t_max minimize/maximize X over [0,T], and G=t_max−t_min. By nonzero slopes and no ties among endpoint heights a.s., both times belong to segment endpoints uniquely. (Proof below.) Define from a free independent RTP over time L its range and twice centered absolute maximum:

    R_L = max_{0≤t≤L} X(t) − min_{0≤t≤L} X(t),
    U_L = 2 max_{0≤t≤L} |X(t)−X(L)/2|.

Notation R′ indicates independent path. Also N_L denotes this particular path's number of redraws in (0,L). Then the law of signed gap G is symmetric, has exactly two possible atoms ±T, and

    P(G=T)=P(G=−T)=(1−e^{−γT})/(2γT),                       (1)

    p_{γ,V}(T, d)=p_{γ,V}(T,−d)
       = (γ/2) E[(1+N_d)^{-1} 1{R′_{T−d}<U_d}],
                                   0<d<T,                  (2)

where independent RTPs of rate γ and same slope law are used on the two lengths d,T−d. This is a positive exact probability integral for each fixed T. An equivalent deterministic integral uses a variable rate only for the U path:

    p_{γ,V}(T,d)=(γ/2)∫₀¹ e^{-γ(1−x)d}
                   P(U_d^{(γx)}>R_{T−d}^{′(γ)}) dx.        (3)

All remaining mass is absolutely continuous; no mass at zero because path is not constant. The formula covers γ=0 by limits: purely ballistic, gap ±T each probability1/2.

Let D_k,W_k denote respectively range and twice centered absolute maximum of the unit-time piecewise-linear path with k segments, iid slopes V, and segment durations uniform on the (k−1)-simplex (summing to one). Use independent paths for W and D. For each fixed n≥1, conditional on N=n−1, G/T has atoms ±1 of mass 1/(2n) each and on (0,1) its positive density is

    f_n(t)=Σ_{j=1}^{n−1} β_{j,n−j}(t)/(2j)
                      P((1−t)D_{n−j}<t W_j),               (4)

    β_{j,k}(t)=(j+k−1)!/[(j−1)!(k−1)!] t^{j−1}(1−t)^{k−1}.

This supplies an explicit finite simplex-integral conditional law even with singular or atomic speed distribution.

The gap law is generally **not universal** across dimensions or slope laws, in contrast to survival and single maximum-time laws. For fixed speed v, dimension1 and dimension2 differ at every sufficiently small γT>0, e.g. in probability of |G|<T/4. Formula (4) identifies the first nontrivial one-redraw regime, as proved in §5.

## 2. Marked signed deletion and rotation

We detail the finite combinatorial argument, so the calendar weighting is not inferred from discrete index laws alone. Fix n>0 and a random sequence of n marked increments (l_i,ξ_i), with durations l_i>0 and increments ξ_i=l_i V_i. Assume its law invariant under all permutations of the pairs and independent sign flips of the increments with durations unchanged. No nonempty signed subset of the ξ_i has zero sum a.s. is a sufficient generic condition. The actual simplex/exponential model has this condition: conditional on any nonzero slopes V_i, a signed subset sum of ξ_i is affine linear in the uniform duration vector. Its linear coefficients are ±V_i for selected indices and 0 otherwise. It cannot vanish identically on the simplex because that would require every coefficient equal to zero (if all equal nonzero, sum is that coefficient times total positive length). So each such zero hyperplane has simplex measure zero unless n=1, where the nonzero coefficient makes it impossible directly. Finite union over subsets and signs completes the proof. This includes fixed-magnitude slopes and arbitrary nonatomicity of durations; no lattice-increment obstruction. Genericity ensures that all height comparisons below, including on signed reassembled paths, are strict except forced endpoint repetitions.

Let the min vertex occur j steps before the max vertex. The deleted middle j-block starts at its minimum, ends at its maximum, and all interior values lie in (0,y), where y>0 is its height gain. Remove this block and concatenate the remaining prefix with the subsequent suffix with signs reversed. The resulting residual walk has its minimum at the join and range < y. To check: translate the join to zero; original prefix heights relative to min lie in [0,y) (strict away from join), and the reversed-sign suffix heights relative to original max are y−(original relative heights), likewise in (0,y) except its starting point. Conversely take any residual walk of k=n−j steps with range < y, insert the positive-strip middle block at the unique min of the residual, and negate the later residual increments. This reconstructs a unique original path whose extrema are exactly the inserted endpoints; their time distance is the sum of the middle durations. For k=0 use the unique empty residual and range0. Partition by residual minimum index; every transformation in each part is a fixed permutation and sign flip of marked pairs. Thus probability of the original event with any weight which depends only on the middle total duration, or any other quantity preserved in the transformation, equals probability of the prefix j-block having positive strip endpoint y with that weight and remaining block range < y. The event union over insertion positions is disjoint (unique residual minimum) and exhaustive. No independence of the two blocks is asserted at this step; exchangeability suffices.

For the j-block with increments ξ_i form centered walk C_i=S_i−S_j/2 on indices0,…,j, and extend anti-periodically C_{i+j}=−C_i, hence period2j. There is a unique minimum among the first 2j vertices by genericity: equalities within a half would be zero contiguous sums, while between opposite halves are zero signed sums with coefficients −1,0,1 after writing C_i+C_k= S_i+S_k−S_j (the nonempty set may have coefficients ±1 in prefix and suffix; even when i+k special, a forced empty relation only occurs for the same periodic vertex, not distinct). More explicitly, if 0≤i≤k<j then the coefficients of the latter expression are +1 through i, 0 from i+1 to k, and −1 from k+1 to j, so at least final coefficient −1. Therefore unique minimum; its antipode is unique maximum. The 2j signed cyclic rotations cycle the marked pairs, negating all wrapped increments; durations travel with their pair but are never changed. Exactly one of these transformations has endpoints as strict min then max. For this rotation the endpoint height y=2 max_i |S_i−S_j/2|=U_j. The total middle duration and residual range are unchanged. Averaging the positive-strip event and any weight in the middle total duration over the 2j invariant signed rotations yields exactly 1/(2j) times the comparison R_residual<U_j, with that same weight.

We obtain, for every bounded measurable h≥0 and every j=1,…,n,

    E[h(G/T) 1{G>0, max-index−min-index=j}]
      = (1/(2j)) E[h(L_j/T) 1{R_{n−j}<U_j}],              (5)

where L_j is total duration of first j marks after putting these in canonical first block order and both ranges refer to their actual marked subwalks (the residual's free displacement increments ones after j). This is the weighted form needed here. The sign-reflected probability follows from law invariance under negating all increments. Formula (5) and its weight preservation beyond index counts are the bridge between the credited discrete signed gap mechanism and actual calendar times.

## 3. Uniform simplex conditioned law

In a Poisson redraw process, conditional on N=n−1, the redraw times are ordered iid Uniform(0,T). The n durations, including the censored final run, are uniform on the positive simplex Σ l_i=T. The independent iid slopes remain unchanged even conditional on durations; V independent of N. Thus the marked pairs satisfy the invariances in §2 despite dependence through their sum duration.

For 1≤j<n, the fraction t=L_j/T is Beta(j,n−j), and conditional on t the two blocks' normalized duration vectors are independent uniform simplices (each obtained by dividing their durations by its own total). Their iid slope sequences are independent as well. This follows from the constant simplex density and the elementary block rescaling Jacobian t^{j−1}(1−t)^{n−j−1}. A block of duration Tt has range twice-centered maximum Tt W_j; the other range T(1−t)D_{n−j}. Substitute into (5) to get (4) for j<n. For j=n the remaining walk is empty, comparison always true, L_n/T=1, and the weight is 1/(2n), giving the atom. The signs exhaust all possibilities, and normalization follows directly from the bijection; no fitted constant.

## 4. Poisson mixing and certified evaluation

For positive d=G with 0<d<T, convert density in fraction t to d by dividing by T. Mix (4) over n−1~Pois(γT). For j,k≥1 with n=j+k the coefficient of the comparison probability is exactly

    e^{-γT}(γT)^{j+k−1}/(j+k−1)! * β_{j,k}(d/T)/(2jT)
      = γ/(2j) [e^{-γd}(γd)^{j−1}/(j−1)!]
                 [e^{-γ(T−d)}(γ(T−d))^{k−1}/(k−1)!].

These latter Poisson factors are exactly the independent free RTP counts on durations d,T−d, and their conditional normalized simplex shapes are precisely W_j and D_k scaled by respective time lengths. Summing gives (2), Tonelli justified by nonnegative terms. The Poisson expectation of 1/(1+N_T) is (1−e^{-γT})/(γT), by summing the elementary series or integrating E x^{N_T} over x∈[0,1], proving (1). For (3) use 1/(1+N_d)=∫₀¹ x^{N_d}dx and the fact conditional path given count does not depend on γ; multiplication by x^{N_d} under rate γ gives unnormalized rate γx Poisson path law times e^{−γ(1−x)d}. At x=0 take the purely ballistic law. All Tonelli nonnegative.

Practical evaluation is certified in the following exact sense. Formula (4) uses finite-dimensional integrals over known iid slope distributions and uniform simplices. For (2), truncating to independent counts N_d<J and N_{T−d}<K removes at most

    (γ/2)[P(Pois(γd)≥J)+P(Pois(γ(T−d))≥K)]
      ≤ (γ/2)[P(Pois(γT)≥J)+P(Pois(γT)≥K)]                 (6)

pointwise from the nonnegative density. This is uniform for 0<d<T. For arbitrary measurable slope laws not effectively specified, we claim mathematical integral characterization but no uniform computable numerical complexity; given explicit finite or continuous densities one can perform the finite integrals using separate numerical accuracy control. Formula (6) certifies the infinite-Poisson truncation error, not quadrature errors. Likewise truncating the conditional n mixture for the whole probability law removes only P(Pois(γT)≥N). The two endpoint probabilities are elementary and exact. No formal proof of any implementation or hardware claim.

## 5. Nonuniversality and small-rate signature

Let λ=γT. Conditional on n=2 (one redraw), j=1 is the only interior gap term in (4). For magnitudes A,B independent with law |V|, W_1=A, D_1=B and β_{1,1}(t)=1. Thus the interior positive gap density for G/T at n=2 is

    f_2(t)=(1/2) P(t A>(1−t)B), 0<t<1.                      (7)

Its negative counterpart is the reflection. Since A,B positive iid, integration over t yields E[A/(A+B)]=1/2 by symmetry, so its total mass on both interiors is 1/2; the remaining 1/2 consists of the universal endpoint atoms. This provides an independent normalization check. For fixed speed in one spatial dimension, A=B=v deterministically, so the interior density vanishes for 0<t<1/2 and is exactly1/2 for 1/2<t<1. In dimension2 with uniform angle and fixed positive speed, A=v|cosΘ| has positive probability in every open subinterval of (0,v), so for every t>0 the strict comparison tA>(1−t)B has positive probability by taking A>v/2 and B sufficiently small. Hence

    b = P_dim2(|G|/T<1/4 | n=2) >0,
    P_dim1(|G|/T<1/4 | n=2)=0.

For n=1 both dimensions have only ballistic atoms. For n≥3 the total unconditional mass is P(Pois λ≥2)=O(λ²). Consequently for sufficiently small λ,

    P_dim2(|G|<T/4)−P_dim1(|G|<T/4)
       ≥ b λ e^{−λ}−P(Pois λ≥2)>0.                           (8)

The complete two-extrema-time statistic is therefore not universal across dimensions, even though the one-extremum and occupation statistics are universal; no contradictory generic dimension-independence assertion is used. More generally (7) identifies the ratio of two iid slope magnitudes from the exact one-redraw gap shape. This is a low-rate diagnostic, not an identifiability theorem for the whole speed law (different magnitude laws may have same ratio distribution).

## Scope and citations

The source is specifically the instantaneous-tumbling model of its §II/III. Models with nonzero waiting time in resting phases can produce plateaus and tied extremum times; we do not claim the same formulas for them. Arbitrary renewal durations conditioned on a final observation horizon do not generally give uniform/exchangeable simplex including the censored terminal run; thus no arbitrary-renewal claim. No external force, drift, continuous reorientation inside a run, nonzero zero-velocity atom, or dependent redraws assumed. The formula is for one fixed projection, not joint vector extrema of several coordinates. The existing occupation law paper on the same source remains distinct; the current signed deletion count derives explicitly from concurrent outside session's general walk mechanism (3227ae3...), ancestor is Mori's 2022 thesis anti-periodic signed rotation. The new result transfers that mechanism to the actual first/last censored calendar segments via mark preservation and Poisson-beta mixing, proving the separate time-gap source question and sharp qualitative contrast to the occupational universality. No claim first-published or externally accepted.