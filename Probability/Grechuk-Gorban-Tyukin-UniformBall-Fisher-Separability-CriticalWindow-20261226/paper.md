# Exact critical-window Fisher separability of high-dimensional uniform-ball samples: Poisson components, directional multiplicities and escaped first moments

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. This is a full sample-probability refinement of earlier exact pair expectations, not a claim that prior pair estimates were mistaken.

## Source and prior
B. Grechuk, A. N. Gorban, I. Y. Tyukin, *General stochastic separation theorems with optimal bounds*, Neural Networks 138 (2021), 33–56, arXiv:2010.05241, https://arxiv.org/pdf/2010.05241#page=14. Their Theorem 7 (physical p.7) uses the first moment of ORDERED inseparable pairs; Corollary 4 (physical p.8) gives the exact first-moment threshold at alpha=1. Theorem 15, Proposition 7 and Corollary 6 pp.13–15 give the ordered pair asymptotics in distinct regimes either side of alpha=1/sqrt2 and sufficient sample size for actual separability. Their explicit conjecture after Proposition 7 is a finite-dimensional improvement to the prefactor in their bound (51); that conjecture is not asserted resolved here. Rather the present theorem replaces the Markov step with the exact limiting actual probability, with sharp critical sample size for all fixed alpha in (0,1], and gives the entire bad-pair graph count law. The distinction between expectation optimality and actual probability is central.

See also Sidorov–Zolotykh, *Linear and Fisher Separability of Random Points in the d-Dimensional Spherical Layer and Inside the d-Dimensional Cube*, Entropy22 (2020)1281, arXiv:2002.01306, §4.4, https://www.mdpi.com/1099-4300/22/11/1281, exact ordered pair p=2^(-d-1) in ball and ensuing union bound credited earlier to Gorban et al. No claim of solving stronger ordinary linear separation, covariance whitening or empirical center variants. Sample center is the fixed origin and metric is Euclidean.

The Poisson approximation is classical Arratia–Goldstein–Gordon, *Two moments suffice for Poisson approximations: the Chen–Stein method*, Ann. Probab.17 (1989),9–25, Theorems1–2, direct https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG-1.pdf. Distinct content is uniform bound on local dependency after cutting a vanishing lower radial tail, its retained first-moment fraction, and directional multiplicities. Conventional queries for exact all-sample Fisher separation probability Poisson threshold and critical window, including indexed specialist archive queries, retrieved earlier pair estimates and applied Fisher separation but no matching theorem. Live repo gates arXiv2010.05241 and Fisher separability negative before work. Priority provisional.

## Statement
For each dimension d, let X_1,...,X_M be independent uniform points in the unit Euclidean ball B_d. The sample is alpha-Fisher separable (0<alpha≤1) if all ordered distinct pairs satisfy X_i·X_j < alpha |X_i|². Equality has probability zero. An unordered pair {i,j} is called bad if either orientation fails, and double if both fail, single otherwise. Let W_1,W_2 count single and double bad pairs, W=W_1+W_2, and W_dir=W_1+2W_2 be the ordered failure count. Let p_d be the probability an unordered iid pair is bad.

For fixed 0<alpha<1, with M sqrt(p_d)→c∈(0,∞), (W_1,W_2) converges to independent Poisson variables of means (c²/2)(1−m_alpha) and (c²/2)m_alpha, where

    m_alpha = 1−2 alpha², if alpha<1/sqrt2,
              0, otherwise.

In particular P(separable)→exp(−c²/2). At alpha=1, with M/2^(d/2)→c∈(0,∞), the same count vector converges to (Poisson(c²/4),0), and P(separable)→exp(−c²/4), despite the exact mean E W=M(M−1) 2^(−d−1)→c²/2. Here convergence in law does not imply convergence of mean. At all fixed thresholds the unordered bad graph is a matching with probability tending to one on these critical scales. For c=0 or ∞, separability tends to 1 or 0 respectively on the same scales by monotonicity and finite positive c limits. (For c=0 the pair union bound suffices outright.) This determines actual critical sample sizes at any fixed success confidence in (0,1), not only a sufficient bound. The discrete vector count convergence is also total variation because the limiting law has unit mass and the integer lattice is discrete.

The exact unordered pair probability and its scales are

    p_d = E[min(1,(Z_+/alpha)^d)],
    p_d ∼ ((1−alpha²)/(1−2alpha²)) Q_d(alpha),   alpha<1/sqrt2,
    p_d ∼ (1/2)(sqrt2)^(-d),                    alpha=1/sqrt2,
    p_d ∼ (2alpha)^(-d),                        alpha>1/sqrt2,

where Z is the inner product of independent uniform sphere directions, Z_+=max(0,Z), Q_d(a)=P(Z>a), and
    Q_d(a) ∼ (1−a²)^((d−1)/2)/(a sqrt(2πd)),     fixed 0<a<1.
At alpha=1, p_d=2^-d exactly.
These scales include the boundary alpha=1/sqrt2 omitted in the two strict asymptotic regimes of Proposition 7. For alpha<1/sqrt2, ordered mean pair probability is p_d(1+m_alpha)/2 asymptotically, reproducing Proposition 7 coefficient (51). For alpha≥1/sqrt2, ordered mean pair probability is asymptotic to p_d/2, including the exact alpha=1 identity.

Two additional varying-threshold crossovers follow from the same proof:
(A) If alpha_d→1/sqrt2 with 2 sqrt(d)(alpha_d²−1/2)→b∈R, then p_d ∼ (2alpha_d)^(-d) Φ(b). On M sqrt(p_d)→c, W→Poisson(c²/2), W_dir=W with probability tending to one, and success exp(−c²/2).
(B) If alpha_d→1 with sqrt(d)(1−alpha_d)→b∈[0,∞] and M/(2alpha_d)^(d/2)→c, then W→Poisson((c²/2) Φ(b)), W_dir=W with probability tending to one, and success exp(−c² Φ(b)/2), with Φ(∞)=1. Pair mean tends to c²/2 throughout (B); the retained mean fraction is Φ(b). Both crossovers have unordered matching whp. Here Φ is the standard normal CDF.

## 1. Pair and double-pair probabilities

Write X=R U with U uniform sphere independent of R, P(R≤r)=r^d on [0,1]. For two iid radii, set S=max(R1,R2) and T=min(R1,R2)/S. Since R_i^d iid uniform[0,1], elementary order-statistic density gives independent S^d (density 2s on [0,1]) and T^d (uniform). Their directions are independent of both. The bad and double events are respectively Z>alpha T and Z>alpha/T. This proves the first formula by conditioning on Z, as well as
    p_d = ∫_0^1 d t^(d−1) Q_d(alpha t) dt,
    q_d := P(double)=∫_0^1 d t^(d−1) Q_d(alpha/t) dt,
where Q_d=0 above 1. Neither formula double-counts an unordered edge.

The first coordinate sphere density is c_d (1−z²)^((d−3)/2) on [−1,1], c_d=Γ(d/2)/(sqrtπ Γ((d−1)/2))∼sqrt(d/(2π)). Laplace endpoint integration gives the Q_d formula, uniformly on compact a⊂(0,1). One elementary uniform justification uses substitution u=1−z²: integrate u^((d−3)/2)/(2 sqrt(1−u)) from 0 to 1−a², concentrate normalized beta power at its upper endpoint; the smooth denominator at that endpoint equals 1/(2a). It also gives the bound Q_d(a)≤c_d(1−a²)^((d−1)/2)/(a(d−1)) for every a>0, with zero above 1.

For fixed alpha<1/sqrt2 put T=e^(−x/d), x∈[0,∞), density e^−x. For bounded x the cap ratios Q_d(alpha e^∓x/d)/Q_d(alpha) tend to exp(±k x), k=alpha²/(1−alpha²)<1. For the plus sign of the ratio (smaller threshold), the cap bound and fixed-alpha asymptotic yield, uniformly all x≥0,
    Q_d(alpha e^−x/d)/Q_d(alpha) ≤ C exp(x/d + k x).
Indeed log[(1−alpha² e^−2x/d)/(1−alpha²)]≤2k x/d by concavity in x. This bound times e^-x is integrable uniformly for all sufficiently large d. For the larger threshold the ratio ≤1. Dominated convergence gives p_d/Q_d(alpha)→1/(1−k) and q_d/Q_d(alpha)→1/(1+k), yielding q_d/p_d→1−2alpha². Also conditional on bad, x=d log(1/T) is tight by the same domination, so T→1 in probability.

For alphad above the endpoint, a second exact representation is useful:
    p_d = alpha_d^(-d) E[Z_+^d 1_{Z≤alpha_d}] + Q_d(alpha_d).
The untruncated moment E Z_+^d=2^-d exactly by beta/gamma duplication. Under the probability tilted by Z_+^d, Z is positive and Z² has Beta((d+1)/2,(d−1)/2) law. Under this tilt
    2 sqrt(d)(Z²−1/2) ⇒ N(0,1).
This follows by representing beta as ratio of independent gamma sums (parameters half-integers; standard gamma CLT). For fixed alpha>1/sqrt2 the truncation retains asymptotically all mass, for equality half, and for crossover (A) Φ(b). For fixed alpha≥critical with alpha<1, Q_d(alpha)/(2alpha)^(-d)=O(d^-1/2)[2alpha sqrt(1−alpha²)]^d, tending to zero (and Q_d(1)=0). Same vanishing holds for crossover (A), uniformly alpha near 1/sqrt2. For alpha_d→1, the cap bound or Q_d monotonic gives exponential negligible cap term uniformly (e.g. alpha≥0.9; 2alpha sqrt(1−alpha²)≤r<1 there, treat the (1−alpha²)^-1/2 via exponent d−1 rather than a diverging prefactor). This proves the asserted p_d asymptotics. q_d≤Q_d(alpha) yields negligible double fraction throughout these regimes. The alpha=1 exact identity follows directly.

Conditional on a bad edge and on Z within the first term (Z≤alpha), the variable T is distributed as (Z/alpha) V^(1/d) with V independent uniform[0,1]. Thus T→1/(sqrt2 alpha) for fixed alpha>1/sqrt2 and T→1 for equality or crossover(A). Because S is independent of badness, S→1 too. This also identifies the source radius saddle at alpha=1, equal to the radial extreme threshold, unlike all strictly smaller alpha.

## 2. Radial cutoff and local dependence

We give a proof valid whenever M has the positive finite critical scaling specified above. Other success regimes follow by sample inclusion monotonicity. Choose a fixed a∈(0,1/2), say a=1/4, and define lower radial cutoff
    r_d = (d^-a/M)^(1/d).
Then P(any sample radius below r_d)≤M r_d^d=d^-a→0. Delete all bad edges incident to any radius below r_d, obtaining indicators I_ij^*. Their graph and counts agree with the original with probability tending to one. We must estimate BOTH the retained edge mean and the maximum conditional edge probability. The latter controls intersecting candidate edges without assuming global independence.

Given a fixed sample point x at radius r≥r_d, failure in orientation from x requires Z>alpha r/R_y≥alpha r, hence probability ≤Q_d(alpha r_d). Failure in orientation from y requires Z>alpha R_y/r; integrating R_y^d uniform gives E[min(1,(r Z_+/alpha)^d)]≤p_d. The same bounds apply after imposing the cutoff on y. For r below cutoff probability zero. Therefore
    sup_x P(I_xY^*=1 | x) ≤ h_d:=Q_d(alpha r_d)+p_d.
We claim M h_d→0. Clearly M p_d→0. For fixed alpha<1/sqrt2, log M /d→−(1/4)log(1−alpha²), r_d→(1−alpha²)^(1/4), and
    lim (M Q_d(alpha r_d))^(2/d)
       = [1−alpha² sqrt(1−alpha²)] / sqrt(1−alpha²) <1.
To see strictness set u=sqrt(1−alpha²)>1/sqrt2, then 1−(1−u²)u<u iff u(1+u)>1, true even at u=1/sqrt2. For fixed 1/sqrt2≤alpha<1, log M/d→(1/2)log(2alpha), r_d→(2alpha)^(-1/2), so the corresponding limit is 2alpha−alpha²<1. This also covers crossover (A) by taking alpha→1/sqrt2 and the specified scale.

For alpha=1 or crossover (B), write M=c_d' (2alpha_d)^(d/2), c_d'→c∈(0,∞). Then
    alpha_d² r_d² = (alpha_d/2) exp(−(2/d)(a log d + log c_d')).
The uniform cap bound of Section1 gives
    M Q_d(alpha_d r_d)
       ≤ C d^-1/2 (2alpha_d)^ (d/2) (1−alpha_d²r_d²)^(d/2)
       ≤ C' d^(a−1/2) [2alpha_d(1−alpha_d/2)]^(d/2)
       ≤ C' d^(a−1/2).
Here alpha_d→1 and alpha_d²r_d² stay away from 0 and 1, so changing exponent (d−1)/2 to d/2 costs a bounded factor. For the second inequality use log(1+z)≤z and 1−exp(−u)≤u, with u=2(a log d+log c_d')/d>0 eventually; the factor multiplying a log d is alpha_d/(2−alpha_d)≤1. Thus M h_d→0 uniformly also on this boundary. In particular choosing a<1/2 was essential; a lower cutoff that is merely arbitrarily small could fail the conditional bound.

## 3. Retained mean

Let p_d^*=P(I_12^*=1). Since smaller radius is ST, p_d^*/p_d=P(ST≥r_d | bad). For fixed alpha≤1/sqrt2 or crossover(A), ST→1 under badness, whereas r_d converges to a constant strictly below 1, so the ratio tends to one. For fixed 1/sqrt2<alpha<1, ST→1/(sqrt2 alpha) while r_d→1/sqrt(2alpha), strictly smaller, so again ratio tends to one. For the double mark when alpha<critical, the discarded probability is at most p_d−p_d^*=o(p_d); hence q_d^*/p_d→m_alpha. In the other nonboundary cases q_d^*≤q_d=o(p_d).

At alpha=1 or crossover(B), use the tilted beta representation, with negligible cap term and truncation Z≤alpha_d of probability tending to one under that tilt. Independently of tilted Z, let S have its original max-radius law and V be uniform as above. The event retained is
    Z² S² V^(2/d) ≥ alpha_d² r_d².
The log of S and log V are O_P(1/d) and O_P(1), respectively, so S² V^(2/d)=1+O_P(1/d), also under the tilted conditional law. The cutoff threshold squared equals alpha_d/2+O(log d/d) uniformly alpha→1. Accordingly
    2 sqrt(d)(alpha_d²r_d²−1/2)
        = −sqrt(d)(1−alpha_d)+o(1).
The tilted beta CLT shows retained fraction Φ(b) for finite b and one for b=∞ (tightness suffices), including 1/2 at alpha=1. This computes the lost first-moment fraction despite P(any removed sample radius)→0; conditioning on a bad edge biases toward atypically low radii. Double probability negligible. No unjustified convergence of expectations is inferred from agreement whp.

## 4. Poisson approximation, matching and marked law

Use unordered index pairs as indicator labels, with dependency neighborhood comprising all pairs sharing at least one endpoint. Disjoint pairs use disjoint independent samples, even after cutoff, hence b3=0. There are O(M²) labels, O(M) neighbors each, and
    b1=O(M³(p_d^*)²)→0
because M²p_d=O(1) and M→∞. For distinct incident pairs, conditional independence given their common sampled point gives
    E I_12^* I_13^* = E[(P(I_12^*=1|X_1))²] ≤ h_d p_d^*.
Thus b2=O(M³ h_d p_d^*)=o(1) as M h_d→0. The classical local-dependency Poisson bound yields total variation convergence to a Poisson variable of limiting mean binom(M,2)p_d^*. Also the expected number of intersecting retained bad pair edges tends to zero by the same b2 bound. Original and retained graphs agree whp, proving the matching property and count convergence.

For marks, for arbitrary z_1,z_2∈[0,1] independently retain each bad pair with probability 1−z_1 or 1−z_2 according to its single or double mark, using a fresh independent uniform per unordered pair. New thinned indicators have the same dependency neighborhoods and upper bounds. Probability none survive equals E[z_1^{W_1^*} z_2^{W_2^*}] exactly. Applying the same Poisson estimate now yields exp(−lambda_1(1−z_1)−lambda_2(1−z_2)), with lambda_j the limits of binomial count times the corresponding retained mark probabilities. This is the joint pgf of independent Poisson variables; tightness follows from W^* tight, so pgf convergence implies joint law. Because original and retained counts agree whp, all assertions follow. At the subunit critical scale with alpha fixed less than 1, the limiting expected ordered count agrees with the prior pair expectation; at alpha=1 and near-one finite crossover it does not, as explicitly quantified. No unproved finite-sample uniform moment assertion is made.

## 5. Scope

The result sharpens actual separability probability, not the known pair mean. It provides exact critical threshold, the marked graph's count law, and a near-one crossover illustrating why first-moment sharpness does not imply probability sharpness. It neither proves the finite-dimensional prefactor conjecture after prior Proposition7 nor asserts empirical-whitening, ordinary separating hyperplane or sphere shell variants. The method uses a classical Poisson approximation; its specific radial cutoff and limiting intensity are the candidate contribution. All claims require independent reviews and provisional priority language. No public edits or external communication.
