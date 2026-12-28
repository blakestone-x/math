# Uniform chronological graph growth: explicit quadratic rate, its zero set and its exact continuity locus

Two independent internal mathematical audits passed; priority remains provisional. No first large deviation principle is claimed. This is an explicit evaluation and structural analysis of the rate function for the particular chronological graphon.

## 1. Sources and priority

Severini–Weisstein arXiv:2608.19467v2, Eq. (2), §11 Problem 25 (v1 Problem 23), studies the finite graph likelihood in precisely this model: at vertex j, choose the number of neighbors among the j−1 earlier vertices uniformly from 0,…,j−1, then choose a uniform subset of that size. The equivalent beta-binomial model independently draws P_j uniform on [0,1] and, conditional on P_j, draws the j−1 incident earlier edges independently with probability P_j. The probability assigned to an isomorphism class G is L_n(G). See https://arxiv.org/html/2608.19467v2.

The exact latent graphon sampling representation is old: Janson–Severini, *An example of graph limits of growing sequences of random graphs*, J. Combinatorics 4 (2013), DOI 10.4310/JOC.2013.v4.n1.a3, Construction 3.1, Example 3.4 and Theorem 5.1, https://www2.math.uu.se/~svantejs/papers/sj269.pdf. On the unit square with independent uniform (t,p), the kernel W_0((t,p),(s,q)) is p if s<t and q if s>t. Sorting independent latent times is exactly the model.

**Mandatory direct priority:** Grebík–Pikhurko, *Large deviation principles for graphon sampling*, EJP 31 (2026), DOI 10.1214/26-EJP1512, arXiv:2311.06531v3, https://arxiv.org/html/2311.06531v3, proves general linear speed sampling LDP and other speeds except arbitrary quadratic speed. Xuyang Peng, *Quadratic large deviations for graphon sampling*, Hexagon 2612.04411v1, December 2026, https://hexagonmath.org/pdf/2612.04411v1, Theorem 1.1 and Proposition 5.1, proves the general quadratic-speed LDP with a lower semicontinuous relaxation of latent-law/edge-kernel relative entropy and identifies its zero set abstractly as the reweighting closure RN(W). Corollary 5.2 covers all speeds. The present model is an immediate instance of those existence results. We make no first LDP claim, no first speed-classification claim, and no first abstract zero-set claim. Our explicit rate evaluation and full continuity locus below use the separate point-probability exponent.

We rely on the earlier independently cold-audited Severini–Weisstein graphon exponent companion, exact 19798 bytes, [Uniform-Graphon-Exponent.md](Uniform-Graphon-Exponent.md). He, WRS-P008800-v1 (Dec. 13, 2026), *Maximum probability and block dispersion in chronological graph growth*, https://worldresearchstate.com/research/papers/WRS-P008800/v/1/, has exact prior finite block-dispersion bounds, not the graphon or rate theorem. Our lane independently reconstructed the point exponent but explicitly credits that companion; no duplicated manuscript.

## 2. Definitions and theorem

Write h_2(p)=−p log_2 p−(1−p)log_2(1−p), including continuous endpoint values. For any symmetric measurable graphon W:[0,1]^2→[0,1] define its graphon entropy H(W)=1/2∫h_2(W). Let Γ be probability measures on [0,1]^2 with both coordinate marginals Lebesgue measure; call the coordinates x (vertex) and t (chronological time). Define

r_γ(x,t)=∫_{s<t} W(x,y)dγ(y,s),

F_W(γ)=∫ t h_2(r_γ(x,t)/t)dγ(x,t),       J(W)=min_{γ∈Γ} F_W(γ),

where the t=0 integrand is zero. The previously audited theorem establishes the quantitative graphon-continuity of J in the cut metric, the unlabeled probability exponent uniformly over all n-vertex graphs,

−n^(−2)log_2 L_n(G)=J(W_G)+o(1),

and 0≤J≤1/2 with equality J=1/2 iff W is the constant 1/2 in the graphon quotient. We prove the following further conclusions.

(A) On the compact graphon cut-metric quotient, the distribution of W_{G_n} obeys the quadratic-speed LDP with **explicit good rate**

I_2(W)=(ln 2)[J(W)−H(W)].

This has no opaque relaxation or limiting neighborhood optimization. The minimum in J is attained for every W.

(B) I_2(W)=0 iff W is weakly isomorphic to the following chronological propensity kernel: there exists an arbitrary probability ν on [0,1]^2 of coordinates (t,p) with t marginal Lebesgue, such that the kernel on this space is p for t>s and q for s>t. No independence or density assumption on ν is required. Ties are null. In particular all constant graphons have zero quadratic rate. This gives a concrete closed description of RN(W_0) in Peng's general result.

(C) The upper semicontinuous envelope of I_2 is precisely (ln2)J. The rate is continuous at exactly the random-free graphons, i.e. those having values 0 or 1 almost everywhere. Its supremum is (ln2)/2 and is not attained. Thus the rate can be discontinuous even at every nontrivial constant graphon.

## 3. Proof of rate evaluation

The Chatterjee–Varadhan dense ER LDP (arXiv:1008.1946; European J. Combin. 32 (2011) 1000–1017) for edge probability 1/2, natural-log speed n², has good rate I_ER(W)=ln2(1/2−H(W)). See https://arxiv.org/abs/1008.1946. It applies to the same unlabeled graphon distributions, because pushing forward through the quotient is built into that theorem.

For graph isomorphism class G with a(G)=|Aut G|, the ER probability equals [n!/a(G)]2^(−binom(n,2)). Thus

n^(−2)log [L_n(G)/P_ER(G)] = (ln2)(1/2−J(W_G))+o(1)

uniformly: the factorial term lies between 0 and log n!, and binom(n,2)/n²→1/2. The empirical graphon identifies its graph isomorphism class among fixed-n simple graphs; alternatively this identity holds at the unlabeled graph distribution and can be pushed forward even without such identification. The potential g(W)=(ln2)(1/2−J(W)) is bounded continuous. Uniform exponentially tilted LDP transfers directly: for closed set C cover by finitely many neighborhoods on which g oscillates by ≤ε, apply the ER upper bound to C intersect closed neighborhoods and maximize; for open O choose W∈O with finite I_ER, use a smaller open neighborhood with g≥g(W)−ε and ER lower bound. Send ε→0. The measures already have exact total mass one, so no additional normalization constant; equivalently Varadhan's formula gives sup(g−I_ER)=0. The new rate I_ER−g is the expression in (A). Lower semicontinuity and goodness follow from those of I_ER and continuity of g on the compact graphon quotient.

A direct positivity proof also illuminates equality: since γ has uniform time marginal, each past slab has γ mass exactly t. Conditional Jensen for the concave h_2 gives

t h_2(r_γ(x,t)/t) ≥ ∫_{s<t}h_2(W(x,y))dγ(y,s).

Integrating and swapping independent two samples from γ using symmetry of W, and no time ties, gives F_W(γ)≥H(W).

## 4. Attainment and precise zero sets

The coupling space Γ is weakly compact (compact square and closed fixed marginal condition). For interval-step graphon U with finite intervals C_i, let μ_i(A)=γ(C_i×A). Then each μ_i≤Leb, and r_γ(x,t)=Σ_j U_ij μ_j([0,t)) for x∈C_i. If γ_m→γ weakly, μ_i^m→μ_i weakly: test continuous function in t; boundaries of C_i have zero mass by the marginal. Their distribution functions are uniformly 1-Lipschitz and converge pointwise at every t, hence uniformly. The perspective t h_2(r/t) is jointly continuous on the compact triangle 0≤r≤t≤1, including origin. Consequently the integrands on C_i, expressed as functions of t, converge uniformly and their μ_i-integrals converge. Thus F_U is continuous.

Approximate W by interval-step graphons U in L¹, for example by conditional expectations on dyadic squares. Uniformly in γ,

∫ |r_{γ,W}−r_{γ,U}|dγ ≤ ∫∫ |W(x,y)−U(x,y)|dγ(x,t)dγ(y,s)=||W−U||_1.

Uniform continuity of the perspective, splitting the integral at |r_W−r_U|≤η and its complement (mass ≤||W−U||_1/η), proves uniform convergence F_U→F_W. Thus F_W is continuous on Γ and attains its minimum. This proof is for a fixed graphon representation and needs no regularity even at endpoints.

Strict concavity of h_2 on [0,1] means equality in conditional Jensen holds exactly when W(x,y) is γ-a.s. constant on the past slab for γ-a.e. (x,t), as all those slabs have positive mass for a.e. t. Define measurable p(x,t)=r_γ(x,t)/t. Then for two independent points z=(x,t), z'=(y,s) sampled from γ, the pullback kernel W(x,y) equals p(x,t) when s<t and p(y,s) when t<s, jointly a.s. Let ν be the pushforward of γ by (x,t)↦(t,p(x,t)). The pullbacks of both original W and the resulting chronological kernel agree on this common probability space, by the displayed equality; both maps are measure preserving by definition, hence weak isomorphism. The time marginal is uniform. Conversely suppose the kernel has that form. Its time marginal is atomless, so the standard Borel probability space carrying ν is atomless and has a measure-preserving representation on [0,1] (a measure-preserving map suffices). Pair each represented vertex x with its actual time T(x), which gives an admissible γ. Every past slab then has constant kernel value P(x) and Jensen is equality. Thus J=H for that representation, hence for the given W by quotient invariance.

This characterization is a sharpened explicit evaluation of the general prior zero-set relation; for this model every zero-rate class has an actual chronological representation, not merely an abstract closure of reweighted W_0. For completeness the same closure can be seen directly: approximate an arbitrary ν with uniform time by averaging its conditional p-law over fine time bins and smoothing p into [0,1] while keeping t uniform. Couple the times identically, and p approximate within o(1) except negligible probability; for chronological kernels the pointwise difference then has L¹ expectation at most 2E|p−p'|, so δ_cut→0. The smoothed measure has bounded density relative to uniform square. Conversely weak limits of latent laws can be rank-normalized as below and compactness of ν can be used, or directly use the closed I_2 zero set.

## 5. Exact continuity and supremum

The graphon entropy H is upper semicontinuous in cut distance, equivalently I_ER is lower semicontinuous. Every graphon W is a cut limit of finite random-free graphons, e.g. sample graphs G(n,W) and choose one almost-sure convergent sequence, or use the standard graphon approximation theorem. For this approximating sequence W_j, H(W_j)=0, while J(W_j)→J(W). For any other convergent sequence V_j→W, we have I_2(V_j)≤ln2 J(V_j), so limsup≤ln2 J(W). Together these prove the exact upper semicontinuous envelope. At H(W)=0 this upper bound matches I_2(W) and lower semicontinuity, so continuity. At H(W)>0, the random-free approximation has limiting rate larger than W's rate by exactly ln2 H(W)>0, hence discontinuity. Since h_2 only vanishes at 0 and 1, this proves (C)'s continuity classification.

I_2≤(ln2)/2 by J≤1/2. Take finite random-free quasirandom graphons tending to 1/2, for which J→1/2 and hence I_2→(ln2)/2. Equality would require simultaneously J=1/2 and H=0. But the earlier point exponent theorem gives J=1/2 only for the constant 1/2, with H=1/2. There is no maximizer.

## 6. Optional linear-speed normalization, expressly prior-derived

Grebík–Pikhurko already give the linear-speed rate as the infimum of D(μ||Leb²) over vertex-law changes yielding the desired sampled graphon class. This specializes to the chronological kernel. With any finite relative-entropy μ, the time law has a density, so its cumulative-distribution function F_T(T) is uniform and preserves pair order a.s.; flat gaps have zero μ-time mass. Replace T by U=F_T(T). By KL chain rule and a measurable a.s. inverse of the rank transform on its support,

D(μ||Leb²)=D(μ_T||Leb)+∫ D(μ(dp|t)||Leb)dμ_T(t) ≥ ∫D(ν(dp|u)||Leb)du,

where ν is the joint law of (U,P), with uniform U. The graphon class is unchanged. Conversely a uniform-time ν with conditional densities is already admissible at equality. Thus the exact same (prior) rate may be written as

I_1(W)=inf_{ν: ν_T=Leb, [chronological(ν)]=W} ∫ D(ν(dp|t)||Leb)dt.

Use +∞ if the representation family admits no absolutely continuous ν of finite entropy. At any constant W≡a, the propensity is almost surely a because each past slab has positive mass almost surely and its kernel must equal a; the latent p-law then is a point mass, singular. Hence I_1(W)=∞ for every constant graphon, despite I_2(W)=0. Likewise random-free zero-rate graphons necessarily have p∈{0,1} almost surely. This sharp separation of linear and quadratic levels follows from the prior-derived rates; no first speed classification.

## 7. Scope and priority discipline

The explicit rate evaluation uses the special uniform chronological likelihood, not arbitrary varying attachment kernels. The previous point-probability graphon exponent is an acknowledged dependency; LDP existence is fully prior. The substantive companion is the exact cancellation of unlabeled combinatorial entropy yielding I_2=ln2(J−H), attainment without relaxation, the concrete closed chronological zero set, and full topological phase of its continuity and supremum. No finite minimizer is identified; no source maximal-likelihood problem is solved. Independent cold audit and specialist priority review needed before release.
