# Integrated variance alone does not determine stochastic-wave moment growth: smooth nonstationary Gaussian pulse example
28 December 2026. Internally audited theorem: two independent cold mathematical/source reviews passed. This is not a counterexample to the literal restricted Qian Remark 8.2.2 (whose specified temporal family satisfies row balance; see the nonnegative-spatial scope of the companion). It demonstrates a sharp obstruction to the unrestricted variance-only principle suggested in Qian §1.5.

## Source and scope
Ruxiao Qian, arXiv:2504.14457v1, https://arxiv.org/html/2504.14457v1, §1.5 describes the broad conjecture that the time growth of noise variance rather than covariance structure determines moments of stochastic heat/wave solutions. In Chapter 5 (5.1)–(5.6) and Remark 8.2.2 the actual positive conjecture is for Γ(s,r)=(sr)^a1 |s−r|^a2, 2a1+a2=2H−2, a1≥0, −1<a2≤0, with DO weighted delta as limiting covariance. That family satisfies row balance and matching exponents, not contradicted here. The present construction has a different nonstationary covariance, not pointwise comparable to the generalized fractional family. It shows that integrated variance asymptotic t^{2H} by itself is insufficient, even for a smooth nonnegative positive-definite covariance function and the exact spatially constant covariance f(x)=1 (bounded smooth case) of the source. No statement about sign-changing noise, Stratonovich solutions, or experiment.

Prior through 28 Dec UTC: direct WRS, Diderot, Luminary exact and alias searches negative (full details in positive row-mass companion); conventional exact Qian pulse variance-only and nonstationary hyperbolic Anderson model searches retrieved source and stationary results but no matching construction. Balan–Conus1311.0021 and Hu–Wang2109.03473 known stationary moment powers; Balan–Chen–Wang2611.37647v2 known exact stationary d1 colored covariance leading constant. Standard Hermite chaos, Wick multiplication and deterministic Volterra/Picard estimates are not claimed new. No priority guarantee.

## 1. Statement
Fix 1/2<H<1. There is a centered Gaussian noise Ẇ(t,x)=Ẇ(t) spatially constant in every dimension, with almost surely C∞ sample paths in t and C∞, symmetric, nonnegative positive-semidefinite covariance function Γ(s,t), such that
Var(∫_0^T Ẇ(t)dt) ∼ T^(2H).
Equivalently a spatial test region A has integrated spacetime noise variance |A|² T^(2H), matching the smooth f≡1 fractional family (normalization constants can be scaled to match exactly). The unique square-integrable Skorohod mild wave solution with u(0,x)=1, ∂_t u(0,x)=0, is spatially constant q(t), and
log E|q(T)|² = (2H−1)T log T + O(T).                         (1)
In particular it is o(T^((2H+2)/3)), whereas actual smooth-spatial fractional/DO wave noise of the same integrated time variance growth has log E|u(T,x)|² ≍ T^((2H+2)/3). The ratio tends to zero since (2H+2)/3>1. Thus the broad variance-only interpretation fails. The positive row-mass theorem in companion establishes a sufficient corrected hypothesis.

A second elementary white-in-time version below exhibits the same scale; the smooth version is the main result and avoids any issue of covariance distributions.

## 2. Smooth pulse definitions
Take fixed nonnegative φ∈C_c^∞((0,1)) with ∫φ=1. For integer n≥1 let
A_n=(n+1)^(2H)−n^(2H) ∼ 2H n^(2H−1),
ε_n=min(1/4, 1/(1+A_n)),  c_n=ε_n√A_n ≤1.
Let Z_n be independent standard normals and define
b_n(t)=√A_n ε_n^-1 φ((t−n)/ε_n),
Ẇ(t)=Σ_{n≥1} b_n(t) Z_n .
The supports lie in disjoint (n,n+ε_n), and on any compact interval only finitely many terms. Sample paths and covariance Γ(s,t)=Σ b_n(s)b_n(t) are smooth by the compact support of φ; Γ nonnegative and PSD by sums of rank-one kernels. The integral over a full pulse is √A_n Z_n. For any T, all pulses with n+ε_n≤T complete and at most one partly contributes. Hence integrated variance is between sums over n≤floor T−1 and n≤floor T, i.e. between (floor T)^(2H)−1 and (floor T+1)^(2H)−1, proving exact normalized limit one. The spatial covariance f=1 uses perfectly correlated noise at all spatial positions. This is legitimate spatially homogeneous covariance (spectral point mass at 0, satisfies Dalang). The local time marginal Γ(ds,[0,T]) has finite density bound for each T but not the balanced uniform shape; in each gap it vanishes completely.

For this noise, the scalar Wick wave equation q''(t)=q(t)⋄Ẇ(t), q(0)=1,q'(0)=0 is precisely the spatially constant solution of the wave PDE in Skorohod sense (G_t total mass t for wave, or directly Δ on spatial constants zero). Define p(t)=q'(t). On gaps, free transfer (q,p)→(q+ℓp,p). On pulse n only Z_n acts. Initial state q_n=q(n),p_n=p(n) depends on Z_1,...,Z_{n−1}, independent of Z_n. Wick multiplication by Z_n maps probabilists' Hermite polynomial H_k(Z_n) to H_{k+1}(Z_n), and ordinary multiplication by a function of previous independent normals coincides with Wick multiplication across independent chaos factors. We now justify that pulse transfer converges in L² and preserves nonnegative Hermite coefficients.

## 3. Exact pulse transfer bound
Inside pulse use scaled time r=(t−n)/ε_n, state X=(q, ε_n p). Its first-order equation in Wick sense is
dX/dr = J X + c_n φ(r) K (Z_n ⋄ X),
J=[[0,1],[0,0]], K=[[0,0],[1,0]].
The free evolution matrix F(r)=I+rJ has nonnegative entries and uniformly bounded norm for 0≤r≤1. The dimensionless transfer matrix on pulse from 0 to r has expansion
M_n(r,Z_n)=Σ_{k=0}∞ c_n^k D_k(r) H_k(Z_n),                 (2)
D_0(r)=F(r),
D_k(r)=∫_{0<s_1<...<s_k<r} F(r−s_k) K F(s_k−s_{k−1})... K F(s_1) ∏_j φ(s_j) ds_j,
with omitted middle factors when k=1. Every entry nonnegative, since all matrices and φ are nonnegative; ||D_k(r)||≤ C_0^{k+1}/k! because ∫φ≤1 over the pulse and ordered time simplex has ∫ product φ ≤1/k!. Thus by Hermite orthogonality E H_k²=k!,
||M_n(r)||_{L²(Frobenius)}≤ C Σ_{k≥0}(C c_n)^k/√(k!)≤C' uniformly since c_n≤1. Also the k≥1 part has L² norm≤C c_n, since the same series after factoring c_n is bounded for c_n≤1. The series and its once differentiated Volterra expansion converge in L² uniformly in r; differentiation is also valid termwise in integral form, because multiplying by Z_n in the Wick sense changes each norm factor √k! to √(k+1)!, whose extra factor √(k+1) preserves summability. This verifies the rescaled mild evolution, not an unproven formal series. The inverse scaling to physical (q,p) is
T_n(r,Z_n)=diag(1,ε_n^-1) M_n(r,Z_n) diag(1,ε_n).
The k=0 term is F(ε_n r) and hence bounded. Every matrix entry of k≥1 part has L² norm at most C c_n/ε_n=C√A_n (other entries bounded better). Consequently
E ||T_n(r,Z_n)||_F² ≤ C(1+A_n),                               (3)
uniformly over pulse time r. Since the initial state is independent of Z_n, conditional multiplication and (3) imply
E(q(t)²+p(t)²) ≤ C(1+A_n) E(q_n²+p_n²).
This applies recursively up to every fixed finite time and shows all second moments finite. Indeed hypercontractivity in (2) shows finite all p moments per pulse, since additional (p−1)^(k/2) leaves factorial series summable.

Construction is the actual scalar Skorohod solution: start from deterministic state and recursively use the convergent Wick-integral equation on disjoint pulses and gaps, with noise smooth and finite-dimensional on every horizon. The full time Volterra solution is equivalently its usual ordered chaos/Picard expansion from q=1; by iterating the causal recursion this is exactly the above product since disjoint pulse variables are independent. The Skorohod divergence criterion follows from factorial term bounds (each finite time has only finitely many Z_n), so equation holds in L², not merely as a random formal ODE. Uniqueness follows by matching chaos coefficients of the Volterra equation degree by degree. For spatial model, constant forcing mode f=1 means noise cumulants constant spatially, and spatially constant initial conditions force the same Picard kernels after integrating each Green function to its mass. Thus mild PDE solution is q(t) everywhere, uniqueness as usual. One can restrict to d=1 if one wishes to avoid higher-dimensional distributional Green notation; the counterexample already suffices there.

## 4. Lower and upper sharp log-growth
For r=1, the lower-left coefficient of H_1(Z_n) in T_n(1) is exactly √A_n:
indeed D_1(1)_{21}=∫_0^1 φ(s)ds=1 because (F(1−s) K F(s))_{21}=1, and scaling sends c_n to c_n/ε_n=√A_n. Every Hermite coefficient of T_n is entrywise nonnegative. Multiplication by free gap F(ℓ_n) with ℓ_n=1−ε_n≥3/4 preserves this property. Thus in q_{n+1}, the coefficient of H_1(Z_n) multiplying q_n is ≥ℓ_n√A_n. All other coefficients from q_n,p_n nonnegative as products of previous transfer matrices with initially (1,0). More explicitly, expand q_n,p_n in products of H_{k_j}(Z_j) for j<n; nonnegative coefficients are preserved inductively by multiplication with functions of the independent new Z_n. Every squared L² norm is the sum of the squared nonnegative coefficients times ∏k_j!; no cancellation can occur when adding the additional terms in q_{n+1}. Therefore
E q_{n+1}² ≥ ℓ_n² A_n E q_n² ≥(9/16) A_n E q_n².            (4)
No assumed samplewise positivity of q or p (Hermite polynomials may change sign). Coefficient positivity is sufficient.

Upper by (3) and free F(ℓ_n) bounded norm gives
E(q_{n+1}²+p_{n+1}²) ≤ C(1+A_n) E(q_n²+p_n²).                (5)
At integer n use q_1=1,p_1=0 (no noise before time 1). Iterating (4)–(5) and A_n~2H n^(2H−1) with exponent positive,
Σ_{j=1}^{n−1} log A_j = (2H−1) n log n + O(n),
Σ_{j=1}^{n−1} log(1+A_j)=(2H−1)n log n + O(n).
Hence (1) at integers. To interpolate all real T, note Hermite coefficients of q(t) nonnegative and nondecreasing in t: for t within any pulse the coefficient derivative p(t) is nonnegative by the same nonnegative matrices (physical p scaling positive), and on gaps free transfer maintains derivative coefficients nonnegative. Extend coefficient arrays by zeros for future Gaussian variables. L² norm² is therefore nondecreasing. Alternatively the direct Volterra expansion q(t)=1+Σ∫ ordered ∏[(s_{j+1}−s_j) b_{i_j}(s_j)] H_{	ext{counts}}(Z) ds has nondecreasing coefficients because as t increases the last time gap and domain increase. For T∈[n,n+1], squeeze E q_n²≤E q(T)²≤E q_{n+1}². Changing n by one changes leading term O(log n), smaller than O(n). This proves (1) in full continuous time.

## 5. Simpler weighted white version
For comparison set a(t)≥0 smooth pulses with support (n,n+ε_n), integral A_n, bounded by C A_n/ε_n. Let dq=p dt, dp=q√a(t)dB_t; this is both Itô and Skorohod for adapted state. Integrated noise variance ∫a∼T^{2H}. Let m=E q²,c=E qp,k=E p². Itô gives m'=2c,c'=k,k'=a m, all nonnegative initially (m=1,c=k=0) and preserve nonnegativity. Between pulses free system m(t+ℓ)=m+2ℓc+ℓ² k, and on pulse k increases by at least A_n m(n). Subsequent free gap gives same lower (4). For upper, compare with constant a*=C A_n/ε_n on pulse using entrywise positive linear-system comparison. The 3×3 matrix L=[[0,2,0],[0,0,1],[a*,0,0]] satisfies L³=2a* I. Therefore its exponential across ε_n equals sum of three matrix terms I, ε_n L, ε_n² L² with bounded scalar coefficients: regroup power series modulo 3, parameter 2a* ε_n³=2C A_n ε_n²≤2C. Each term's norm O(1+A_n) using ε_n≤1 and a* ε_n=A_n C. Hence m+c+k ≤C(1+A_n) times its entering value, then free gap bounded. The same products and monotonicity prove (1). This version has delta time covariance but supports same result independently; main smooth covariance example makes that distinction immaterial.

## 6. Limits of inference
No contradiction of Qian's literal restricted family, only of the broad variance-only extension when pointwise/profile assumptions are dropped. A positive-definite nonnegative smooth covariance can have precisely the same endpoint integrated variance as the regular fractional model while producing parametrically different growth. The integrated variance does not encode distribution of the noise within a long time window; concentration in isolated tiny pulses converts amplification into products of polynomial factors, rather than sustained superexponential amplification. This is an exact mathematical statement, not extrapolation to physical systems.
