# Explicit smooth discretely self-similar domain with genuinely nonconstant Brownian log-periodic persistence and exact least period

Companion to the general Floquet survival and planar conformal mean theorems; two independent mathematical audits passed. Ye–Chaigneau–Grebenkov arXiv:2410.00808v2 PRE111:014153 (2025), Ye–Grebenkov arXiv:2507.08628 https://arxiv.org/pdf/2507.08628 Eq(9) predicts log-period 2log spatial shrink inverse, conclusion describes numerical log-oscillation near Koch boundaries. General Floquet theorem yields periodic amplitude and derivative, but not universally nonconstant. Here construct explicit analytic-sided nonconic planar domain with genuine nonconstant oscillations and prove exact least period. This is not a claim that the specific Koch boundary's coefficient is nonconstant or that every discretely self-similar boundary oscillates.

## 1. Theorem and domain

Let H upper half-plane, branch Log w with 0<arg w<π, fix a sufficiently small k>0, and real nonzero ε with |ε| sufficiently small depending k. Define
 Gε(w)=w(1+ε w^{ik}),  w^{ik}=exp(ik Log w),
 Dε=Gε(H), λ=exp(2π/k), P=2logλ=4π/k.
Then Gε conformal bijection onto its image, extends to a bi-Lipschitz homeomorphism of finite closures and Jordan boundary in sphere, 0/∞ remain respective endpoints. Dε has analytic boundary away from0 and∞, λDε=Dε (and not simply a straight wedge because actual nonconstant phase proven below). For any z0=x0+i y0∈H, y0>0, start Brownian in Dε at Gε(z0). Standard Brownian generator(1/2)Δ.

There is strictly positive smooth P-periodic function Aε(p), with **least period exactly P**, independent of start apart from positive factor y0, such that
 P(τ_{Dε}>t)= t^-1/2 (Aε(log t)+o(1)),
 LPE(t)=1/2 − Aε'(log t)/Aε(log t)+o(1).              (1)
The general Floquet theorem already gives quantitative O(t^-η) error (allow replacing η by min(η,1) when switching log(1+t) to log t). Here identify coefficient via explicit conformal clock and prove first Fourier coefficient nonzero. Thus LPE is itself nonconstant, with least logarithmic period P, because derivative log A has the same least period. Exact mean exponent1/2 also follows conformal formula G(λw)=λG(w). No external device/physical assertion.

## 2. Univalence and conformal Brownian clock

Let C=1+ik. On H, |w^{ik}|=e^-k arg w≤1, so |Gε'(w)−1|≤|ε C|<1. Integrating derivative along straight segment in convex H gives
 (1−|ε C|)|w−v|≤|Gε(w)−Gε(v)|≤(1+|ε C|)|w−v|.
Thus conformal bijection with derivative nonzero, bi-Lipschitz extends to closure; |Gε(w)| comparable |w| also follows direct factor. Extension at∞ gives homeomorphism of spherical closed half-plane onto closed Jordan image, and real-axis boundary analytic except at 0,∞ (each side has locally analytic branch continuation). λ^{ik}=1, so Gε(λw)=λGε(w). Complement open nonempty given Jordan boundary.

Lévy conformal invariance (standard time-change theorem) gives exact exit-clock law with W standard planar BM in H from z0, σ first vertical hit0:
 τ_{Dε} in law = A=∫_0^σ |Gε'(W_s)|² ds. 
Indeed derivative bounds above and below make clock strictly increasing and finite up to finite σ; boundary mapped exactly into ∂Dε, no escape or endpoint subtlety. σ density y0/(√(2π)u^{3/2}) exp(−y0²/(2u)), from 1D reflection principle. Horizontal BM independent of vertical component and σ.

## 3. Conditional long clock path

Given σ=u, define W^{(u)}_v=u^-1/2 W_{uv}, v∈[0,1]. Horizontal part has law x0/√u + B_v^(1), vertical part is positive first-hit Brownian bridge from y0/√u to0 of duration1. It equals the BES(3) bridge from y0/√u to0; this standard identity follows directly from finite-dimensional products of killed half-line kernel p^+(t,a,b)=p(t,b−a)−p(t,b+a) and final hitting density b exp(−b²/(2t))/(√(2π)t^{3/2}), or from BES3 Doob transform kernel (b/a)p^+ and bridge limit to zero. BES3 bridge to zero has law of Euclidean norm of 3D Brownian bridge from (y0/√u,0,0) to zero, by radial Markov symmetry. Thus all u can be coupled with same horizontal B and independent 3D centered bridge ᵊb: vertical = |(1−v)(y0/√u,0,0)+ᵊb_v|. Under this conditional coupling W^{(u)}→U uniformly a.s. as u→∞, where U_v=B_v^(1)+i|ᵊb_v|, horizontal standard BM, vertical standard Brownian excursion independent. U_v∈H all 0<v<1 a.s. (3D Brownian bridge does not hit origin in interior, by local absolute continuity to 3D Brownian). Endpoints irrelevant to integrals.

For path W^{(u)}, set
 J_u=∫_0^1 (W^{(u)}_v)^{ik}dv,  J_{2,u}=∫_0^1 |(W^{(u)}_v)^{ik}|²dv,
 J=∫_0^1 U_v^{ik}dv, J_2=∫_0^1 |U_v^{ik}|²dv.
Integrands bounded by1 for k>0, continuous on H, so J_u→J and J_{2,u}→J2 a.s. by dominated convergence. Define at endpoint0 arbitrarily, null time measure. Conditional clock given σ=u then has exact law
 A/u=1+2ε Re(C u^{ik/2} J_u)+ε² |C|² J_{2,u}.          (2)
It is between (1−|εC|)^2 and (1+|εC|)^2.

## 4. Uniform phase asymptotic and scalar threshold

Fix phase p∈[0,P], let t→∞ along any sequence with log t mod P→p. Substitution u=t s in σ density, conditioning via (2), gives
 t^{1/2}P(A>t)
 = c ∫_0∞ s^-3/2 exp(−y0²/(2ts)) P[s F^{(ts)}_ε(log t+log s)>1] ds,
 c=y0/√(2π),
 F^{(u)}_ε(v)=1+2ε Re(C e^{ikv/2}J_u)+ε²|C|²J_{2,u}.
For u=ts fixed s>0 and t→∞, conditional path coupling gives convergence to
 F_ε(v)=1+2ε Re(C e^{ikv/2}J)+ε² |C|² J2
as v→p+log s modulo P. Uniform boundedness ensures integrand zero for s<(1+|εC|)^-2; majorant c s^-3/2 integrable beyond this lower bound. To handle indicator at equality rigorously, fix realized limiting J,J2. Define g_p(s)=s F_ε(p+log s). Its derivative in s is
 1+2ε Re(C(1+ik/2)e^{ik(p+log s)/2}J)+ε²|C|²J2.
Choose |ε| small enough 2|ε||C||1+ik/2|<1/2; derivative ≥1/2 uniformly s,p,paths. g_p starts0 at s↓0, tends∞; unique root s_*(p,J,J2)>0 with g_p=1, within fixed band [(1+|εC|)^-2,(1−|εC|)^-2]. Equality thus one s per path, zero product ds×path measure by Fubini; indicator convergence almost everywhere jointly even if distribution J has atoms. Dominated convergence therefore yields
 lim t^{1/2}P(A>t) = c E∫_{s_*}∞s^-3/2 ds = 2c E[s_*(p,J,J2)^-1/2] =: Aε(p).  (3)
The implicit equation derivative uniformly positive and root confined to compact positive band implies continuous (indeed smooth) p→s_* with bounded derivatives for fixed ε,k; differentiate via standard implicit equation, bounds uniform J,J2. Thus A continuous smooth periodic. Compact phase subsequence argument proves t^{1/2}P(A>t)−Aε(log t)→0 over all t, not only selected phases. Since general Floquet theorem applies to Dε and conformal exponent1/2 (or read exponent from (3) positive bounds), uniqueness along each phase identifies A in (3) with its actual smooth phase amplitude, including derivative LPE formula from theorem. No invalid differentiation of an unquantified first-passage limit.

## 5. First Fourier coefficient nonzero and least period

As ε→0 with k fixed, root band gives s_*=1+O_k(|ε|) uniformly p,J,J2. Expand equation g_p(s_*)=1: log s_*=O_k(|ε|) and |e^{ik log s_*/2}−1|≤C_k |ε|, hence
 s_*−1=−2ε Re(C e^{ikp/2}J)+O_k(ε²),
 s_*^-1/2=1+ε Re(C e^{ikp/2}J)+O_k(ε²),
uniformly over all samples, phases and either sign ε. Equation (3) gives
 Aε(p)/(2c)=1+ε Re(C e^{ikp/2} E J)+O_k(ε²).           (4)
Here E J=E∫ U_v^{ik}dv is continuous in k at zero with value1: for almost every interior v/path U_v∈H, U_v^{ik}→1 as k↓0, bounded modulus≤1. Thus choose any fixed k>0 sufficiently small that |EJ|≥1/2. Complex Fourier coefficient at first frequency k/2=2π/P of normalized Aε is (ε/2) C E J+O_k(ε²), so nonzero for all sufficiently small nonzero ε. This proves Aε genuinely nonconstant and least period P: if a continuous P-periodic function has any other period Q, its first Fourier coefficient equals itself times exp(i2πQ/P) by translating the period integral, so nonzero forces Q integer multiple P. 

For LPE periodic limit Lε=1/2−Aε'/Aε, a constant would force log A affine then periodicity constant A, contradiction. More generally if Q is a period of Lε then log A(p+Q)−log A(p) independent of p; iterate integer shifts and use boundedness of positive A to conclude difference0, hence Q period of A. Therefore LPE least period exactly P as well. The unperturbed wedge ε=0 gives constant amplitude; this construction proves rigorous nonconstant cases, not universal nonconstancy by discrete scaling alone.

## 6. Priority and scope

Classical conformal Brownian time change, reflection principle hitting density, BES3 bridge/positive Brownian excursion identity, elementary perturbation and Fourier period test are prior standard tools. Source Eq9 natural period 2log λ numerical prediction credited; our general Floquet theorem separate proof. Hardy/Burkholder and Karafyllia prior as in conformal companion. Conventional searches for log-periodic Brownian survival in discrete scaling domains and direct WRS source2507.08628 / Koch persistence zero previously, live repo exact source IDs zero. This explicit analytic-sided perturbation and proof of nonzero first harmonic is a distinct genuine-oscillation example, not a claim of first general log-periodic stochastic phenomenon, no source-specific Koch amplitude proof or exact least period of every dilation domain. Refreshed prior gate recommended before release.