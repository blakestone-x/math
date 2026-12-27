# Exact domain criterion for universal isotropic spectral heat-content perimeter law

Independently internally audited companion. This is a prior-derived geometric transfer plus universal path-probe necessity, not a claim of discovering the deterministic anisotropic outer Minkowski content formula. Source R. Sarkar, Small time asymptotics of spectral heat content of isotropic processes, arXiv:2512.08595v4 Nov27 2026, Assumption1.1 and Eq1.2 on printed p2, open C^{1,κ} question on printed p4, https://arxiv.org/pdf/2512.08595v4. Companion to the elementary Lipschitz chart proof Sarkar-SpectralHeatContent-C1Kappa-OpenQuestion-AllBoundedLipschitz-Domains-AllIsotropic-Cadlag-Exact-Perimeter-Law-GraphChart-Threshold-Review-20261228.md; do not count the same source question separately.

## Essential geometric prior

Markus Kiderlen and Jan Rataj, On the (outer) Minkowski content with lower-dimensional structuring element, arXiv:2504.03339v1 4 April 2025, Theorem2(ii), Corollary3, physical p8, https://arxiv.org/pdf/2504.03339v1. Journal Advances in Calculus of Variations, DOI10.1515/acv-2025-0047, accepted Oct20 and published Nov28 2026, final Theorem5(ii) and Corollary6, https://www.degruyterbrill.com/document/doi/10.1515/acv-2025-0047/html. Precisely: if A⊂R^d has finite perimeter and its ordinary exterior ball Minkowski content equals P(A), then for every nonempty compact Q its outer Q-Minkowski content exists and equals the anisotropic perimeter
P_Q(A)=∫_{∂*A} h_{Q∪{0}}(ν_A(x)) dH^{d−1}(x),
where h_K(v)=sup_{z∈K} z·v, ν_A outer measure-theoretic normal. The theorem allows unbounded A of finite perimeter. Earlier Kiderlen–Rataj 2018, arXiv1708.09191, Thm1.1 for finite Q (even without the isotropic content hypothesis), and Chambolle–Lisini–Lussardi 2014, arXiv1203.5190, Thm3.4 for convex full-dimensional Q, are ingredients. The April2025 preprint Thm2(i) prints r→∞ in formula (12), a typo since proof uses r→0 and final corrected; the required Thm2(ii) and Cor3 are exact. The first variation for fixed compact Q is thus strictly prior to Sarkar's paper. We supply the uniformity of this result over potentially varying path shapes, and apply it to the stochastic problem with an exact necessary condition. Related earlier heat-content/dilation results do not imply priority of this specific universal iff; current search is provisional.

## Theorem (exact universal class)

Let Ω be any bounded open subset of R^d with finite De Giorgi perimeter, d≥1. Write
T_Ω(r)=|{x∈Ω: dist(x,Ω^c)≤r}|.
Then the following are equivalent:

(i) The inner ball Minkowski content exists and equals perimeter:
lim_{r↓0} T_Ω(r)/r = Per(Ω).

(ii) For EVERY translated isotropic càdlàg process X starting at 0 under P_0, satisfying Assumption1.1 of Sarkar, and having µ(t)>0 for arbitrarily small t, the spectral heat content satisfies
|Ω|−Q^X_Ω(t)=Per(Ω) µ(t)+o(µ(t))
as t↓0 along µ(t)>0.

(iii) The same as (ii) but only for continuous isotropic processes.

Here µ(t)=E[min(1,sup_{s≤t} X_s·e_1)] and Assumption1.1 is P(sup_{s≤t}X_s·e_1>η)=o(µ(t)) for every fixed η>0. No Markov or increment independence assumption is imposed, precisely because the source allows general processes. The heat loss integrates exit by time t of translated paths. If µ vanishes on an initial interval, isotropy forces immobility almost surely there and heat loss zero; no ratio asserted there.

Every bounded Lipschitz Ω satisfies (i) by classical inner tubular content equals perimeter (equivalently apply Ambrosio–Colesanti–Villa Theorem5, cited in Kiderlen–Rataj, to the complement with compact Lipschitz boundary). The criterion also includes domains without Lipschitz charts, and detects cracks not seen by finite perimeter. It characterizes universal validity over all source processes, not over Brownian or Lévy alone.

## 1. Uniform geometric derivative, prior-derived

Put A=Ω^c, closed (possibly unbounded), finite perimeter P=Per(Ω). Define for nonempty bounded S⊂R^d containing 0
D(r,S)=|(A+rS)\\A|, r>0,
with actual Lebesgue measure when measurable, otherwise outer measure. A is closed and for all compact S the Minkowski sum is closed, since sum of closed and compact sets is closed. For Borel S the sum is analytic, hence Lebesgue measurable; this suffices for actual càdlàg ranges below. Finite S always causes no measurability issue. Since A^c bounded, excess finite. Define P_S(A) as the same integral of h_S on ∂*A; support depends only on closure and is bounded by P times sup norm.

Assumption (i) is precisely D(r,B_d)/r→P, because A closed and nearest point attained. Thus Kiderlen–Rataj gives for each fixed compact S containing 0,
D(r,S)/r→P_S(A).
We prove its uniform version:
lim_{r↓0} sup_{S⊂B_d, 0∈S} |D(r,S)/r−P_S(A)|=0.          (U)
The supremum may be restricted to Borel S or interpreted with outer measure; either case same proof. It is important that S need not be convex or closed, and may vary with r.

Suppose not; choose r_j↓0 and S_j⊂B_d containing0 violating uniform convergence. Compactness of nonempty compact subsets of the closed unit ball in Hausdorff metric gives, after subsequence, closure(S_j)→K compact, 0∈K. Support functions converge uniformly on the unit sphere, hence P_{S_j}(A)→P_K(A) by bound P(A) times Hausdorff distance.

For upper bound, any fixed δ>0 gives S_j⊂K+δB_d eventually. Monotonicity of D and the fixed compact prior yield
limsup_j D(r_j,S_j)/r_j ≤ P_{K+δB_d}(A)=P_K(A)+δP.
Let δ↓0. For lower, choose any finite F⊂K containing0. For each x∈F choose x_j∈S_j converging to x; choose 0 exactly for 0. Let F_j be these points. Monotonicity gives D(r_j,S_j)≥D(r_j,F_j). In turn the elementary comparison of finite unions gives
D(r_j,F_j) ≥ D(r_j,F) − Σ_{x∈F} |(A+r_j x_j) △ (A+r_j x)|
≥ D(r_j,F) − r_j P Σ_{x∈F}|x_j−x|.
The last is the standard BV translation inequality, valid here even for unbounded A because χ_A=1−χ_Ω and χ_Ω integrable of finite variation. Taking liminf and using the fixed compact (or earlier finite Q) prior gives ≥P_F(A). Choose finite F successively dense in K, containing0, so support functions converge uniformly and P_F→P_K. Together the upper and lower force limit P_K, contradicting assumed violation. Thus (U). If P=0 this argument still holds; for a nonempty bounded open set with P=0 there is no issue (indeed none by isoperimetric inequality), empty domain trivially satisfies. No normalization by P used.

## 2. From inner Minkowski content to heat law

Fix a source process. Let R_t=sup_{0≤s≤t}|X_s|. It is a.s. finite and tends to zero a.s. by càdlàg regularity at t=0. Isotropy under orthogonal transformations gives for fixed η>0
P(R_t>η) ≤2d P(sup_{s≤t}X_s·e_1>η/√d)=o(µ(t)).
On R_t≤η≤1, R_t≤Σ_i [sup_s X_s·e_i + sup_s(−X_s·e_i)], all summands nonnegative and ≤1, so E[R_t;R_t≤η]≤2dµ(t). Also for every deterministic unit v,
E[sup_s X_s·v;R_t≤η]=µ(t)+error with |error|≤P(R_t>η),
uniformly in v, since normal supremum has the same distribution by isotropy and on the small event is ≤1.

For a fixed realized path, let S_t={−X_s/R_t:0≤s≤t} if R_t>0; if R_t=0 use S_t={0} and set resulting loss zero. S_t contains0 and lies in closed unit ball. It is Borel: closure of the range of a càdlàg function on a compact time interval adds only possible left limits at jump times, hence at most countably many points, by extracting a monotone subsequence of times converging to any given limiting point. All relevant Minkowski sums are therefore measurable (analytic subsets of Euclidean space suffice). Exit up to time t is equivalent to some path point lying in Ω^c, including actual time t; closed target and right continuity guarantee that a finite first-hit infimum is attained. Thus realized volume of initial positions exiting by time t is exactly
L_t= D(R_t,S_t)
if R_t>0. This identity uses actual range, not its closure; a left-limit point on boundary need not be an actual hit. The uniform (U) includes the actual range and avoids replacing it by closure in this equality. Joint exit event can be treated in the completed product of path law and initial Lebesgue measure: evaluation at variable time on càdlàg Skorokhod space is Borel, projection of the Borel hit relation is analytic and universally measurable. Therefore heat loss E L_t is well-defined and equals the integrated exit probability by Tonelli (using completed measures). Equivalently usual canonical first-exit time construction gives this standard identity.

Let ν_Ω be outward measure-theoretic normal on reduced boundary ∂*Ω. Complement relation ν_A=−ν_Ω, reduced boundaries agreeing H^{d−1}-a.e. By (U), for 0<R_t≤η, with ω(η)→0 deterministic,
|L_t − ∫_{∂*Ω} sup_{s≤t} X_s·ν_Ω(x) dH^{d−1}(x)| ≤ R_t ω(η).
At R=0 both sides zero. Take expectation restricted to small paths: error ≤2d ω(η)µ(t). The expected normal integral on the small event differs from P µ(t) by at most P P(R_t>η), by Tonelli and the uniform truncated normal estimate. The omitted heat loss on R_t>η is ≤|Ω|P(R_t>η). Hence
limsup_{t↓0, µ>0} |(|Ω|−Q^X_Ω(t))/µ(t)−P| ≤2d ω(η).
Let η↓0. This proves (ii) from (i), even for varying microscopic shape with shrinking amplitude and no untruncated moment.

## 3. Exact necessity by continuous space-filling isotropic probe

( ii ) implies (iii). Suppose (i) fails: choose strictly decreasing r_n>0, r_n↓0, r_1<1, along a failing sequence on which |T_Ω(r_n)/r_n−P|≥ε0 for some ε0>0 (including divergent limsup). Take deterministic times t_n=2^-n. On each interval [t_{n+1},t_n], construct a continuous path γ_n starting and ending at 0 and with range exactly the entire closed Euclidean ball r_n B_d. Such a path exists: a continuous Peano surjection from [0,1] onto the unit cube, then a continuous retraction by radial truncation onto the closed ball (the cube contains the ball, hence surjection), and prepend/append straight segments from/to 0 within the convex ball. Rescale time and radius. For d=1 a simple out-and-back path visiting both endpoints suffices. Glue these intervals, let γ(0)=0, γ(t)=0 for t≥t_1. Continuity holds at interval endpoints and at0 because all late radii r_n→0. For each n, the complete range over [0,t_n] is exactly r_n B_d: the n-th interval fills it and all intervals later in n are entirely contained in it. For every t>0 the range includes a positive-radius ball from some earlier physical interval (larger index), so µ(t)>0 after randomization.

Choose one Haar-uniform random orthogonal matrix O∈O(d), and put X_t=Oγ(t). Its law as an entire path is invariant under all orthogonal transformations by Haar invariance, starts0, is continuous, and X^x_t=x+X_t defines the required translated family. For each n, rotation does not change the range r_n B_d on [0,t_n], so sup_s X_s·e_1=r_n exactly, µ(t_n)=r_n. Moreover sup norm over [0,t] tends to zero deterministically as t↓0, so for every fixed η>0 the numerator of Assumption1.1 is identically zero for all sufficiently small t; denominator positive. Thus this is an admissible isotropic continuous source process. Its exit volume at t_n is exactly T_Ω(r_n), since the realized path range is the entire ball and A=Ω^c closed. Therefore (iii) applied to it would force T_Ω(r_n)/r_n→P, contradicting chosen radii. Hence (iii) implies (i).

This necessity intentionally uses a very general non-Markovian path allowed by Sarkar, not an actual diffusion or Lévy process. It shows failure for every domain outside the geometric class by a probe adapted to its bad scales. In particular no claim that Brownian alone characterizes all such domains. The sufficiency is a transparent prior-derived geometry plus uniform compactness argument, with no novelty claim for fixed-shape Minkowski first variation. Exact independent review and full source-priority caveat required before publication.
