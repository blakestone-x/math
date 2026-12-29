# Critical fractional-to-wave SPDE: logarithmic space–time covariance and angular-atom resonance

Frozen 29 December 2026, companion to dual-HARD13962B /agent_notes/AlessaAlshehriMajdoubMliki-FractionalSPDE-WaveEndpoint-ExactSpectralCrossover-AllHomogeneousSpatialWhiteTime-MicroscopicGaussianFDD-20261229.md. Primary Alessa–Alshehri–Majdoub–Mliki arXiv:2612.09631v1, https://arxiv.org/html/2612.09631v1, source Lemma2.4 line484 explicitly no α→2 uniform quantification, Thm1.8 saturation and Remark4.1 wave threshold prior. Earlier companion gives uniform lagged kernel formula and critical variance Kt log(1/ε), but *explicitly not critical space-time covariance*. This note resolves that critical covariance at exact power-separated points, including resonance of angular atoms on a light-cone direction when θ=2. Scope temporal white noise, homogeneous spatial degree κ=θ, arbitrary symmetric angular law (including atoms), actual Gaussian FDD only. No path tightness or rough temporal extension. Source and earlier companion's proofs credited; classical fractional oscillation residue Gorenflo–Mainardi arXiv0805.3823 §3.2 prior. Direct focused priority gate requested before investment; no publication until two independent reviews.

## 1. The precise theorem

Fix θ>0, N>=1, σ≠0 and nonzero symmetric locally finite homogeneous positive spectral measure μ on R^N of degree κ=θ. Let ν be its angular probability law, defined by
 ν(D)=μ({ξ:0<|ξ|≤1, ξ/|ξ|∈D})/μ(B_1)
on S^{N−1}. Homogeneity and κ>0 give radial-angular factorization μ(dξ)=θ μ(B_1) r^{θ−1}dr ν(dω), ξ=rω, from its values on radial-angular rectangles; no atom at 0. White time stochastic convolution Z_α as in prior companion, source Fourier convention. ε=2−α↓0+, L=log(1/ε), K=σ² μ(B_1), a=−cos(π/α)∼πε/4,b=sin(π/α)→1. Here η=κ/θ=1; for α sufficiently near2, source Dalang holds. Fix pairs of physical points (t_ε,x_ε), (t'_ε,x'_ε), times positive and uniformly bounded with t_ε∧t'_ε→T>0. Suppose differences are EXACT powers
 x_ε−x'_ε=ε^(2p/θ)y,        t_ε−t'_ε=ε^q u,
where p,q>=0 are fixed real numbers, y∈R^N,u∈R fixed. Zero y or u permitted. The microscopic observation here is log-normalized, not prior power-phase scaling. Then
 lim_{ε↓0} Cov(Z_α(t_ε,x_ε),Z_α(t'_ε,x'_ε))/(K L)
   = T ∫_{S^{N−1}} ℓ_θ(p,q; ω·y,u) ν(dω).                (T)

Define for A,B real, p_eff=p if A≠0 and +∞ if A=0; q_eff=q if B≠0 and +∞ if B=0. Put ordinary
 ℓ_base=min(1,p_eff,q_eff).
Then
 ℓ_θ(p,q;A,B)= ℓ_base except in the following exact case:
 θ=2, p=q, and |A|=|B|>0, where
 ℓ_2(p,p;A,B)=(1+min(1,p))/2.                            (R)
If both arguments zero, base value1. The exceptional case matters only for p<1; if p>=1 both expressions1. It can contribute for angular measures with atoms on directions satisfying |ω·y|=|u|, and more generally any angular mass on that set. No assertion of resonance for merely asymptotic equality of moving separations: exact powers (or separately controlled perturbations) are essential in the resonant case.

In particular, for fixed common p,q>=0, t0>0 and any finite list (τ_i,y_i), take
 W_ε(τ_i,y_i)= Z_α(t0+ε^q τ_i, ε^(2p/θ)y_i)/sqrt(K L),
requiring t0+τ_i>0 for q=0 (otherwise eventually positive). These centered Gaussian vectors converge in law to centered Gaussian vectors of covariance (T), with T=t0 if q>0, T=min(t0+τ_i,t0+τ_j) if q=0, and A=ω·(y_i−y_j), B=τ_i−τ_j. More generally same holds for finite point arrays with pairwise exact differences of possibly differing powers and positive pairwise minimum time limits. No path process topology is claimed; covariance is positive semidefinite as matrix limit. Diagonal variance limit is its time T, consistent prior critical variance.

If angular law is uniform (spatial white noise at N=θ, or isotropic critical colored spectrum), N≥2 and y,u both nonzero, the zero set ω·y=0 and resonance set |ω·y|=|u| have zero surface measure (including extremal directions). Thus generic distinct spacetime points give T min(1,p,q), equal-time give T min(1,p), equal-space give T min(1,q), while same point variance T. For N=1 spatial white θ=1, no θ2 resonance; isotropic N=1 colored θ=2 may have angular resonance and formula (R) covers it. This is an anisotropic angular law result, not a claim all μ have Lebesgue direction densities.

## 2. Uniform lag formula (prior companion) and logarithmic reduction

Recall h_α(v)=v^(α−1) E_{α,α}(−v^α) with h_α(0)=0. From prior companion, for α∈[7/4,2) and all R,D≥0:
 H_α(R,D):=∫_0^R h_α(v) h_α(v+D)dv
 = e^(-aD)cos(bD) [1−e^(-2aR)]/(α² a) + O(1),              (1)
 |H_α(R,D)|≤C min(R,1/a),
 |h_α(v)|≤C min(v^(α−1),1).
These are exact uniform bounds previously derived via classical damped residue plus branch O(ε min(1,v^(-α−1))). No fixed-α estimate is used to interchange the critical limit. The source physical kernel is g_α(s,ξ)=λ^(−1+1/α) h_α(sλ^(1/α)), λ=|ξ|^θ.

Let s_ε=min(t_ε,t'_ε), d_ε=|t_ε−t'_ε|=ε^q|u|; both bounded. Substitute radial frequency z=r^(θ/α), μ angular factor as above. Product white-time covariance integral transforms exactly into
 Cov = K α ∫_S∫_0^∞
       cos(A ε^(2p/θ) z^(α/θ)) z^(−α) H_α(s_ε z,d_ε z) dz ν(dω).    (2)
Indeed radial measure θ μ(B_1) r^(θ−1)dr=α μ(B_1) z^(α−1)dz, multiplier pair integrated in time contributes z^(−2α+1) H, so product z^(−α). Symmetry ν makes spatial exponential real, giving cosine. A=ω·y and B=u; cosine of signed temporal lag allowed.

For z<1, both H arguments ≤Cz. The bound |h(v)|≤C v^(α−1) holds globally (because min), so |H(s z,d z)|≤C z^(2α−1) by bounded s,d. Then z^(−α) H ≤C z^(α−1), integrable uniformly. For z>1/ε, lag bound C/a yields tail ≤C a^(-1) ε^(α−1)/(α−1)=O(ε^(α−2))=O(1) because a∼πε/4 and ε^(-ε)→1. These two regions contribute O(1) uniformly in direction and moving points (time bounds fixed).

For 1≤z≤1/ε, insert (1) with its O(1) error, whose integral against z^−α is uniformly bounded. Replace [1−e^(-2as_ε z)]/a by 2s_ε z: error ≤C a z², from |1−e^(-v)−v|≤v²/2 for v≥0. Replace e^(-a d_ε z) by 1 at additional error bounded by C a z² because the leading factor is O(z) and d_ε bounded. Integrating either error against z^−α gives ≤C a ε^(-(3−α))=O(1). Replace cos(b d_ε z) by cos(d_ε z), error ≤C ε² z (since b=1+O(ε²), d bounded); after leading prefactor O(z) and radial power z^−α this integrates to O(ε² ε^(-(3−α)))=O(ε^{α−1})=o(1). All these estimates ignore spatial cosine using its absolute bound1. Thus (2) becomes
 Cov = K (2s_ε/α) ∫_S∫_1^(1/ε) z^(1−α)
    cos(A ε^(2p/θ) z^(α/θ)) cos(B ε^q z) dz ν(dω) + O(1).  (3)
Write z^(1−α)=z^(−1) z^ε and replace latter multiplier by1 at absolute error o(L), since 1≤z≤1/ε implies sup|z^ε−1|≤exp(εL)−1→0. After w=log z/L, (3) gives
 Cov/(K L) = (2s_ε/α)∫_S I_ε(A,B)ν(dω)+o(1),
 I_ε(A,B)=∫_0^1 cos(A exp[L((α/θ) w−(2/θ)p)])
                         cos(B exp[L(w−q)]) dw.            (4)
All errors uniform in direction; no angular regularity used. Since 2s_ε/α→T, dominated convergence will finish once scalar logarithmic average is identified.

## 3. Scalar logarithmic phases: nonresonant θ≠2

We prove I_ε(A,B)→ℓ_θ for every fixed real A,B. If A=B=0 integral1. If exactly one coefficient is zero, ignore its phase and interpret its threshold as +∞. For a nonzero spatial phase put c=2/θ and e_1(w)=c(w−p), with prelimit slope c_ε=α/θ=c−ε/θ, exponent e_{1,ε}(w)=c_ε w−cp→e_1 uniformly. The temporal exponent is e_2(w)=w−q.

Use cos product identity cos X cos Y=[cos(X+Y)+cos(X−Y)]/2. Suppose first both nonzero and θ≠2, so c≠1. There are at most three exceptional log-scale positions in [0,1]: roots of e_1,e_2 and crossing e_1=e_2 (slopes unequal; possibly coincide or outside). Remove open neighborhoods of arbitrarily small total length around these positions and endpoints if necessary. The remaining finite union of closed intervals has either both exponents strictly negative with a fixed uniform margin, or a unique strictly larger exponent positive with a fixed margin above zero and above the other exponent. In the first case both phases uniformly tend0, so cos product tends1.

On any second-type interval, for either sign, write combined real phase
 f_ε(w)=A exp(L e_{1,ε}(w)) ± B exp(L e_2(w)).
The term corresponding to the larger limiting exponent dominates uniformly with exponential ratio (uniform exponent convergence preserves at least half the gap). Both f'_ε and f''_ε have the same dominant term after differentiation, with extra factors L times positive slopes, or L² times their squares; c_ε bounded away from0. Thus for all sufficiently small ε, f'_ε has one nonzero sign and is monotone, and |f'_ε|≥c_1 L exp(L c_2) with c_2>0 fixed on interval. Elementary integration by parts yields
 |∫_I e^{if_ε(w)}dw|≤3/min_I |f'_ε|
because inverse derivative has bounded total variation by monotonicity (boundary terms ≤2/min and variation ≤1/min). Hence integral of either cosine tends0. Deleted neighborhoods contribute at most their length, which can be sent to0. The total low-scale interval where both exponents negative has length min(1,p,q). If one coefficient is zero, do the identical one-phase proof omitting the crossing and absent root. This gives ordinary min(1,p_eff,q_eff) for all θ≠2, including p,q zero and ≥1. No phase nonstationarity assumed at crossing: it was removed as a set of arbitrarily small normalized measure.

## 4. Exact possible light-cone resonance at θ=2

Now c=1, c_ε=1−ε/2. Replace spatial phase A ε^p z^(1−ε/2) by A ε^p z in log measure on [1,1/ε]. Indeed |1−z^(−ε/2)|≤(ε/2)log z. On 1≤z≤1/(ε L²), phase difference bounded by |A| ε^p z(ε/2)L≤|A|/(2L), since p>=0. Remaining log measure length 2 log L divided by L tends0. Using |cos U−cos V|≤min(2,|U−V|), the difference in I_ε tends0. This step is necessary: mere relative phase convergence would not control high frequency. Temporal cosine already has exact phase B ε^q z in (4).

Thus replacing the power, cos product reduces to 1/2 of two logarithmic cosine averages with linear phase coefficients A ε^p ± B ε^q:
 J_ε(C_ε)=L^(-1) ∫_1^(1/ε) cos(C_ε z) dz/z.
If C_ε=0 identically, J=1. If C_ε=C ε^r(1+o(1)) for fixed C≠0,r>=0, J→min(1,r). For proof, use w=log z/L: below w=r with positive margin the phase tends0, above w=r it has derivative of absolute value ≥c L exp(c'L), monotone, so integration-by-parts bound as §3; delete arbitrarily small neighborhood of r and endpoints. This proves all cases:
 - If A or B zero, both averages give the remaining threshold or1 if both zero.
 - If both nonzero and p≠q, both combinations have leading term of smaller exponent, so both averages give min(1,p,q).
 - If p=q and neither A+B nor A−B zero, both averages give min(1,p).
 - If p=q and |A|=|B|>0, exactly one combination vanishes IDENTICALLY while the other is nonzero, so average limit (1+min(1,p))/2. This is (R).

Bound |I_ε|≤1 and measurability permit angular dominated convergence for arbitrary ν. This proves (T). For isotropic N≥2 angular law, the specified hyperplane and fixed latitude sets have zero surface measure, yielding simplified formulas; no analogous claim for anisotropic measures. For exact equal-space/time difference zero the corresponding exponent is irrelevant by convention p_eff/q_eff=∞.

## 5. Actual Gaussian laws and scope

For any finite list described in theorem, divide pairwise covariance by K L and apply (T). Gaussian integrals have centered jointly Gaussian finite-dimensional laws, so convergence of all covariance matrix entries implies convergence in law of vectors (characteristic functions exp(−1/2 ξ^T C ξ)). Matrix limit automatically PSD; for fixed points diagonal variance T>0. This proves exact joint FDD, not just pairwise covariance estimates. Formulas include fixed spacetime separations p=q=0, and arbitrary logarithmic-scale overlaps, with directional resonance for θ=2. Critical η=1 is the case left open as a field limit in earlier companion; noncritical power-phase FDD and same-noise subcritical already there. Source wave threshold and saturation prior, Gorenflo–Mainardi classical envelope, other general log-correlated field literature conceptually adjacent. No generic first log correlation claim. No inference about fixed-input perturbation stability in resonant case, no approximate power differences without extra rates, no tightness, no nonwhite temporal noise, and no nonlinear result. Direct prior gate provisional; do not release until two independent hard reviews.