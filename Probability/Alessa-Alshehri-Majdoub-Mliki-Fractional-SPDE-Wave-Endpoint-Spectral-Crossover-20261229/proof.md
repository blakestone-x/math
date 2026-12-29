# Exact wave-endpoint crossover and microscopic Gaussian field for time-fractional SPDEs

Frozen 29 December 2026, candidate. Primary Rasha Alessa, Aisha Alshehri, Mohamed Majdoub and Ezzedine Mliki, *A Sharp Dalang Condition for Time–Space Fractional SPDEs Driven by Fractional Gaussian Noise*, arXiv:2612.09631v1, https://arxiv.org/html/2612.09631v1. Their Theorems1.6,1.8,1.11, Eq(1.12–1.14), Remark4.1 already establish strict α<2 and wave α=2 random-field thresholds, exact scaling and fixed-α high-frequency saturation constant. Lemma2.4 discussion line484 explicitly states no uniformity α→2− and does not quantify degeneracy; Remark4.1 lines817–826 describes threshold jump and divergent saturation. We quantify this endpoint by uniform two-parameter spectral crossover, exact variance phase and actual microscopic Gaussian finite-dimensional limit. Scope temporal WHITE noise (H=1/2), including arbitrary positive-degree homogeneous spatial spectral measures and general white space-time. No new Dalang existence theorem, no rough temporal H≠1/2 extension, no nonlinear or path regularity result. Classical Mittag–Leffler Laplace and contour inversion prior, source fixed-α exact variants credited. Own source ID0; initial prior focused, final direct WRS gate requested. No publication before dual hard review.

## 1. Setup and theorem

Fix θ>0, N>=1, σ≠0. Let μ be a nonzero symmetric locally finite tempered positive Borel measure on R^N, homogeneous of degree κ>0: μ(cE)=c^κ μ(E). It has no atom at zero, 0<μ(B_1)<∞, and radial pushforward κ μ(B_1) r^{κ−1} dr. Set η=κ/θ, assume 0<η<3/2. Space-time white noise is μ=(2π)^(-N) Lebesgue, κ=N. Other homogeneous spatial spectral measures, e.g. source fractional spatial Brownian sheets with temporal H=1/2, included. Use exact source Fourier convention: temporal white noise and spatial spectral measure μ give covariance of real centered stochastic convolution Z_α (the source stochastic part only):
 Cov(Z_α(t,x),Z_α(t',x'))=σ² ∫ e^{iξ·(x−x')} ∫_0^{min(t,t')} g_α(t−r,ξ) g_α(t'−r,ξ) dr μ(dξ),
 g_α(s,ξ)=s^(α−1) E_{α,α}(−s^α |ξ|^θ).
Symmetric μ makes integral real; for α near enough to2, source Dalang ensures square-integrability because η<2−1/α. We never assert a pointwise deterministic δ-initial-data contribution in its singular dimensions.

Write ε=2−α→0+, a=−cos(π/α)>0, b=sin(π/α)>0, so a∼πε/4,b→1; β_α=2−α(2−η), β*=2η−2, and K=σ² κ μ(B_1)/θ (white spatial K=σ² ω_{N−1}/[(2π)^N θ]).

(A) Uniform spectral crossover, valid for every λ=|ξ|^θ>0 and t>0, R=t λ^(1/α):
 Ψ_α(t,ξ):=σ²∫_0^t g_α(s,ξ)^2 ds
 = σ² λ^(−2+1/α) [ (1−exp(−2aR))/(α² a) + O(1) ],          (1)
where bracket error bounded absolutely by a universal constant for all α in [α0,2) with fixed α0 sufficiently close2 (e.g. α0=7/4) and all R>=0. In particular, along ANY simultaneous α→2−,R→∞, the ratio to displayed leading term tends1 (since (1−e^(−2aR))/a is comparable to min(R,1/a), tends∞). Wave-like regime aR→0 yields bracket ~2R/α², saturated regime aR→∞ yields ~1/(α²a), intermediate explicit crossover. No relative claim R bounded.

(B) Exact variance phase for any fixed t>0:
 - η<1: Z_α(t,x)→Z_2(t,x) in L² under the same Gaussian white-time driving noise, indeed each fixed finite list of points jointly in L². Z_2 is source wave stochastic convolution with g_2(s,ξ)=sin(s|ξ|^(θ/2))/|ξ|^(θ/2). Limit variance
   V_2(t)=2K t^(3−2η)/(3−2η) ∫_0^∞ u^(2η−3) sin²u du.
 - η=1: Var Z_α(t,x)∼ K t log(1/ε).
 - 1<η<3/2: Var Z_α(t,x)∼ K Γ(2η−2)(2/π)^(2η−2) t^(3−2η)/(3−2η) ε^(−(2η−2)).
For η>=3/2 the source strict threshold excludes all α<2 near endpoint; no such fields asserted.

(C) Actual microscopic Gaussian FDD when 1<η<3/2. Fix t0>0. Define real Gaussian fields for bounded microscopic times τ when t0+ετ>0:
 Y_ε(τ,y)=ε^(β_α/2) Z_α(t0+ετ, ε^(α/θ)y).
As ε↓0, for every finite list of (τ,y)∈R×R^N, these random vectors converge in law to a centered stationary-in-(τ,y) Gaussian field with covariance
 C_{t0}(τ−τ',y−y')=σ²/π ∫ e^{ik·(y−y')} |k|^(−3θ/2)
   [1−e^(−π t0 |k|^(θ/2)/2)] cos(|k|^(θ/2)(τ−τ')) μ(dk).       (2)
The integral finite because near zero power −θ and at infinity −3θ/2, with κ between these. Positive-definiteness follows from FDD covariance limit, or direct spectral representation as frequencies ±|k|^(θ/2) with positive weights, and symmetry μ; nondegenerate variance positive. Replacing ε^(β_α/2) by ε^(β*/2) same limit since change ε logε→0. No path tightness statement, no endpoint process Z_2 random field in this phase.

## 2. Uniform scalar kernel representation

Let h_α(u)=u^(α−1) E_{α,α}(−u^α) for u>0, h_α(0)=0 when α>1. Its Laplace transform is 1/(z^α+1) (source Eq3.1, or termwise at sufficiently large positive z and analytic continuation). Principal branch cut negative real axis. For α∈[7/4,2), the two simple poles in cut plane are z_±=exp(±iπ/α)=−a±ib. At a pole z, derivative α z^(α−1), and z^(1−α)=−z, hence residue is −z/α. Bromwich inversion, moving contour to left and around the negative ray, gives exact
 h_α(u)=p_α(u)+r_α(u),
 p_α(u)=(2/α)e^(−au)(a cos bu+b sin bu),
 r_α(u)=(sin πα)/π ∫_0^∞ e^(−u v) v^α/[1+2v^α cos πα+v^(2α)] dv.       (3)
For precision: inverse on vertical Re z=c>0 absolutely converges because α>1. Close by left semicircle centered c, radius R, joining endpoints c±iR, avoiding cut and fixed poles with small indentations; |e^(uz)|<=e^(uc) on semicircle, resolvent O(R^−α), arc contribution O(R^(1−α))→0. Along upper/lower banks, inverse jump is −(1/π) times imaginary upper value, which equals sinπα v^α/(π denominator), producing (3). Small circle near zero O(radius) because denominator→1; dominated convergence bank integrals since α>1, and u>0 (also u=0 continuous limit). Pole contributions as displayed. This establishes inversion without using fixed-α large-u asymptotic constants.

On α∈[7/4,2), cosπα>=0, |sinπα|<=π ε, and denominator>=1+v^(2α). For 0<=u<=1, use ∫_0∞ v^α/(1+v^(2α))dv <=∫_0^1 v^α dv+∫_1∞v^−α dv uniformly bounded since α>=7/4. For u>=1, denominator>=1, ∫_0∞ e^−uv v^α dv=Γ(α+1)u^(−α−1). Thus
 |r_α(u)| <= C ε min(1,u^(−α−1)).                          (4)
In particular ||r||_1 and ||r||_2 are O(ε), uniformly α. The pole p bounded and |p(u)|<=C e^−au. Also near zero
 |h_α(u)|<=C u^(α−1), 0<u<=1,
by Mittag–Leffler defining series uniformly absolutely bounded for α∈[7/4,2], u≤1 (Gamma growth, terms uniformly summable; e.g. Γ(α(k+1)) grows uniformly). Thus globally
 |h_α(u)|<=C min(u^(α−1),1),       ∫_0^∞ h_α(u)^2du <=C/a.    (5)
For fixed u>0, (3)-(4) yield h_α(u)→sin u.

## 3. Uniform spectral and lagged integral

Since a²+b²=1, choose φ=arcsin(a), so a cos bu+b sin bu=sin(bu+φ). For every R,D>=0, pole products obey
 ∫_0^R p_α(u)p_α(u+D)du
 = e^(−aD) cos(bD) (1−e^(−2aR))/(α² a) + O(1).             (6)
Indeed sin times sin is 1/2[cos(bD)−cos(2bu+bD+2φ)], with prefactor (4/α²)e^−aD e^−2au. Oscillatory integral universally bounded by 2/|2a−2ib|=1 (since modulus denominator2). The error from replacing pole by full h is O(ε) uniformly R,D>=0, because p bounded, ||r||_1=O(ε), ||r||∞=O(ε), and shifting u+D only integrates a subinterval of [0,∞). Therefore (6) holds for full h with uniform O(1). At D=0 gives ∫_0^R h² formula. Scaling
 g_α(s,ξ)=λ^(−1+1/α) h_α(s λ^(1/α)),
hence (1) exact bracket. For later domination, (5) and Cauchy–Schwarz give
 |∫_0^R h_α(u)h_α(u+D)du| <= C min(R,1/a) for all R,D.    (7)

## 4. Variance phase and strong wave convergence

By nonnegative radial integrals and homogeneous μ (pushforward radial density κ μ(B_1) r^{κ−1}), substitute v=s^α r^θ then v=u^α. The exact variance is
 V_α(t)=K [α t^(1−β_α)/(1−β_α)] J_α,
 J_α=∫_0^∞ u^(β_α−1) h_α(u)^2 du.                         (8)
Indeed time exponent 2α−2−αη=−β_α, with β_α<1 near2 since η<3/2, and spatial radial integral ∫v^(η−1)|E_{α,α}(−v)|²dv=α J_α. This is source scaling with new α-uniform analysis.

If η<1, then β*<0. Choose α0 closer to2 if needed so β_α<=β*/2<0. At u>=1, use (5) to bound integrand by C u^(β*/2−1), integrable. At u<=1, (5) gives C u^(β_α−1+2α−2)=C u^(αη−1), uniformly integrable because α>=α0>0, η>0. DCT gives J_α→∫u^(2η−3) sin²u du, hence V_2 formula. To establish actual same-noise L² convergence rather than only variances, use common white-time spectral Gaussian integral. For each s>0,ξ≠0, g_α→g_2 (from (3)-(4) and scalar scaling). On λ=|ξ|^θ<=1, global bound in (5) gives |g|≤C s^(α−1), bounded for s in [0,T] and α>=α0, so low radial measure finite. On λ>=1, |g|²≤C λ^(−2+2/α) via (5), uniformly ≤C λ^(−2+2/α0), integrable in ξ provided η<2−2/α0, which can be arranged for η<1. Same domination for wave kernel and cross difference. DCT plus Gaussian isometry proves pointwise L² convergence with the SAME noise, and any finite list jointly via sum of L² differences.

For η=1, β_α=ε>0. On u≤1, contribution J bounded uniformly (near-zero bound just given). On u>=1, branch difference between h² and p² contributes O(ε) by (4) and bounded pole, since β_α stays below fixed 1. Pole square:
 (2/α²) e^−2au [1−cos(2bu+2φ)].
The oscillatory term, weighted by u^(β_α−1), integral over [1,∞) uniformly bounded: the amplitude e^−2au u^(β_α−1) positive decreasing, initial value≤1, integration by parts against bounded sine antiderivative (b bounded below). Main term
 I_α=∫_1∞ u^(ε−1) e^−2au du ∼ log(1/ε).
To verify, split at 1/a. On [1,1/a], u^ε=1+o(1) uniformly by ε log(1/a)→0. Replacing damping by1 costs at most ∫_1^(1/a) u^−1 (2au)du=O(1) times uniform u^ε. On [1/a,∞), change v=au gives a^−ε ∫_1∞ v^(ε−1)e^−2v dv=O(1). Thus J_α∼ (1/2)log(1/ε); α→2 and t^(1−β)/(1−β)→t in (8), critical constant Kt.

For 1<η<3/2, β*∈(0,1), and β_α bounded in a compact subinterval of (0,1) near endpoint. Branch replacement error O(ε) with weight both on u<=1 and u>=1 (4), because β bounded away from0. Oscillatory weighted pole-square integral uniformly bounded by splitting [0,1] (integrable u^(β−1)) and integration-by-parts on [1,∞) with decreasing amplitude as above. Consequently
 J_α=(2/α²) Γ(β_α)(2a)^−β_α+O(1).
Since 2a∼πε/2 and β_α−β*=O(ε), relative factor ε^(β_α−β*)→1. Hence J_α∼ (1/2)Γ(β*)(2/π)^β* ε^−β*. Combining with (8), gives the exact power and coefficient of theorem (B).

## 5. Actual microscopic space-time FDD law

Take fixed τ,τ', y,y'. Suppose τ'≥τ; write physical times t=t0+ετ, t'=t0+ετ', both positive eventually. The white-time covariance formula in §1, substitute original ξ=ε^(−α/θ) k, using μ homogeneity and spatial positions ε^(α/θ)y. On k≠0, λ=ε^−α |k|^θ, u=(t−r)λ^(1/α), so delay in h variables is D=(τ'−τ)|k|^(θ/α), and integration endpoint R=t ε^−1 |k|^(θ/α). Scalar scaling and normalization ε^β give exact covariance of Y_ε:
 σ² ∫ e^{ik·(y−y')} |k|^(−θ(2−1/α))
      [ε ∫_0^R h_α(u)h_α(u+D)du] μ(dk).                    (9)
To check ε exponent explicitly, scalar kernel pair gives δ factor ε^(2α−2), time change ε, frequency measure ε^(−αη), and field normalization ε^β; total exponent 2α−1−αη+β=1. (Here all factors ε are the same endpoint parameter.)

For fixed k≠0 use (6): ε/(α²a)→1/π, e^−aD→1, cos(bD)→cos((τ'−τ)|k|^(θ/2)), and 2aR→(π/2)t0 |k|^(θ/2). The additive error ε O(1)→0. The power converges to |k|^−3θ/2, yielding integrand (2) pointwise.

DCT: by (7) and a∼πε/4, with t≤t0+1 eventually, absolute bracket in (9) ≤ C min(|k|^(θ/α),1). For |k|≤1, entire magnitude except σ² bounded by C|k|^(−θ(2−2/α))≤ C |k|^−θ, integrable since κ>θ. For |k|≥1 choose α0 sufficiently close2 that θ(2−1/α0)>κ, then uniform C |k|^(−θ(2−1/α0)), integrable since κ<3θ/2. μ({0})=0. Thus every covariance entry converges, for either temporal ordering by symmetry. The fields are centered joint Gaussian by deterministic stochastic integrals, and convergence of finite covariance matrices gives convergence of all finite-dimensional distributions. Limit covariance valid and stationary in the microscopic variables by (2); for each pair positivity also follows directly from positive mixture of character pairs at temporal frequencies ±|k|^(θ/2) and spatial μ. Nonzero variances follow μ nonzero and strictly positive radial weight away from0. This is the requested actual simultaneous scale behavior, no inference about sample path topology.

## 6. Source and limitations

Source white/existence/Dalang thresholds, Eq1.12 high-frequency constant and Remark4.1 wave threshold discontinuity already known and explicitly credited. Our exact saturation coefficient tends 1/(π ε) inside bracket, consistent with source Λ_α(∞)/α asymptotic from Eq1.12; this coefficient alone is not new. New candidate is uniform crossover across R and α, exact pointwise variance divergence and microscopic FDD for fixed homogeneous spatial degree including anisotropic μ. Only temporal white case; homogeneous exponent positive, no arbitrary colored measure tail or rough fractional temporal noise assertion. Critical η=1 only variance, no log-space process assertion; η<1 same-noise L² finite-point convergence; η>1 microscopic FDD only. No nonlinear, physical, or device claims. Direct priority provisional, awaiting dual independent hard audits.