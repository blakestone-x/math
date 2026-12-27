# Sharp planar magnetic heat decay for smooth nonzero compact fields, all fluxes, including integer logarithm

Independently internally audited mathematical result, 28 Dec 2026. Prior-derived spectral transfer with separate nonvanishing argument. No public edit. No assertion of first magnetic spectral threshold, new physical response, device, or full C_c continuous-field result.

## 1. Exact source and priority

David Krejčiřík, The improved decay rate for the heat semigroup with local magnetic field in the plane, arXiv:1101.1806v1 https://arxiv.org/pdf/1101.1806, p2 Eqs(2)–(5), Theorem1, p18 §4 explicitly conjectures equality γ_B=(1+dist(Φ_B,Z))/2 for any field in its C_c^0 class, and p19 §4 specifically asks logarithmic improvement at integer flux without rotational symmetry. The project page https://fjfi.cvut.cz/cz/large-time-behaviour-evolution-systems still lists the integer-flux subpolynomial question. Source Gaussian norm weight K=e^{|x|²/4}. Source prior lower decay exponents and Cazacu–Krejčiřík arXiv1409.6433 general polynomial results credited. H. Kovařík arXiv1007.1851 establishes radial cases and integer logarithm in appropriate radial hypotheses. **Crucial prior:** Kovařík, Resolvent expansion and time decay of the wave functions for two-dimensional magnetic Schrödinger operators, arXiv1402.4379 https://arxiv.org/pdf/1402.4379, CMP337 (2015) 681–726, Theorems2.3–2.4 and 2.5–2.7, Eqs(2.6)–(2.9), (4.33)–(4.34), already proves all-flux threshold expansions and weighted unitary decay. We use these published results, not a fresh spectral theorem. Remark2.8 and Eq(3.1) also supply regularity of zero for V=0 nontrivial B. The result here is exact Gaussian-weighted **heat** norm from a direct sine spectral transfer and independently proved nonvanishing in all cases including zero flux. Conventional targeted searches on author's conjecture, integer flux nonradial logarithmic heat, these source IDs and WRS/Hexagon/AIProofWatch/clopen did not find exact general heat norm statement; exact repo searches 1101.1806,1409.6433,1402.4379 returned zero. Priority remains provisional. We explicitly restrict to smooth compact fields, not entire continuous class as in source.

## 2. Theorem

Let B∈C_c^∞(R²,R), B nonzero, A any smooth bounded real vector potential with curl A=B and H=(-i∇−A)² its nonnegative selfadjoint magnetic Laplacian. Put α=(2π)^−1∫B, μ=dist(α,Z)∈[0,1/2]. For any bounded strictly positive multiplication W with ρ^s W bounded for some s>5/2, ρ=1+|x|, there is a nonzero bounded positive operator C_W such that, in L² operator norm,
```
W e^(-tH) W = C_W t^(-1−μ)+o(t^(-1−μ)),   μ>0,
W e^(-tH) W = C_W t^(-1)(log t)^(-2)+o(t^(-1)(log t)^(-2)), μ=0.
```
For Gaussian W=K^−1/2=e^(−|x|²/8), exact source norm is then
```
||e^(-tH)||_(L²(K)→L²) ~ [||C_W||]^(1/2) (2t)^(-(1+μ)/2), μ>0,
||e^(-tH)||_(L²(K)→L²) ~ [||C_W||]^(1/2) (2t)^(-1/2)/log(2t), μ=0.
```
Both follow from ||e^(-tH) W||²=||W e^(-2tH) W||. In particular source γ_B equality holds throughout smooth compact class, and exact integer logarithmic gain even α=0 but B≠0. The weight can also be any bounded strictly positive faster-than-ρ^-s function. B=0 retains classical t^-1/2 no log and is not included. Gauge covariance ensures norms unchanged under smooth gauge transformations (multiplication phases commute W).

## 3. Prior spectral input and exact sign

Choose potential in Kovařík gauge, all field derivatives compactly supported meet Assumption2.1. No positive eigenvalues: outside sufficiently large disk, curl-free A is gauge equivalent to α∇θ, so angular modes obey radial Bessel positive-energy equation with order |m−α|. Both independent radial solutions behave r^-1/2 oscillatory at infinity; no nonzero combination square integrable in r dr. Angular Fourier coefficients of an L² eigenfunction must vanish outside disk. Elliptic unique continuation then gives zero globally. Zero L² eigenvector would have q[u]=||(-i∇−A)u||²=0, hence constant modulus, impossible nonzero L². Thus P_c in Kovařík Thms2.5,2.7 is identity. His Remark2.8, magnetic Hardy Eq3.1, ensure regular zero for V=0 and B nontrivial, including integer α. For α=0 his proof uses free Laplace/Murata rather than nonzero flux reference; Theorems explicitly include α=0. We use operator norm spaces B(s,−s) for s>5/2.

For μ>0, prior threshold expansion has R(λ+i0)=F0+F1(λ+i0)^μ+o(|λ|^μ). In particular for λ=−ε<0 define G=e^(iπμ)F1, so R(−ε)=F0+G ε^μ+o(ε^μ). Selfadjoint monotonicity of negative resolvent proves weighted G selfadjoint negative semidefinite and weighted F0 positive. Prior Theorem2.5 gives W e^(-itH)W=K_W t^(-1−μ)+o, with
 K_W=i e^(−iπμ/2) (sin(πμ)/π) Γ(1+μ) W G W.
For μ=0, R(−ε)=F0−F1/|log ε|+o(1/|log ε|), because log(−ε+i0)=log ε+iπ. F1 weighted positive selfadjoint. Prior Theorem2.7 gives W e^(-itH) W=−i W F1 W/(t log²t)+o. Multiplications W allowed by composing prior weighted operator on both sides with bounded ρ^s W. These expressions hold after weighting even though F_j may not be bounded on ordinary L². Signs follow from R(−ε) monotone as ε↓0; no assumed positivity preserving kernel.

## 4. Universal sine transfer

For nonnegative selfadjoint H without zero eigenprojection and bounded W, spectral calculus gives
```
W e^(-tH) W = (2/π)∫_0^∞ [s/(s²+t²)] W sin(sH)W ds,      (A)
```
as improper strong operator integral and in operator norm whenever weighted sine decays as here. For scalar λ>0 this is elementary Fourier sine transform of s/(t²+s²) (e.g. differentiate cosine transform of 1/(t²+s²)); λ=0 yields zero, irrelevant with no atom. Truncated scalar integrals uniformly bounded in λ and truncation: on s≤t absolute bound log2/2; on t≤s≤1/λ (if nonempty) use sin≤λs and kernel≤1/s, integral≤1; for s≥max(t,1/λ) kernel decreasing, Dirichlet integration by parts bounds partial integrals by 3 f(s0)/λ≤3, f=s/(s²+t²). Thus spectral dominated convergence yields (A) strongly. Weighted operator integral itself converges in norm because sine bounded at small s and decays at large s (and norm measurability via strong integral/weak inequalities; weighted sine may be only strongly continuous, but estimated operator-norm tails ensure norm convergence of strong integrals). Taking negative imaginary selfadjoint part of prior wave expansion gives:
μ>0, W sin(sH)W ∼ S_W s^(-1−μ) in operator-norm leading-coefficient sense, where S_W=−cos(πμ/2) sin(πμ) Γ(1+μ) W G W/π;
μ=0, leading S_W=W F1 W, scale s^-1(log s)^-2.
For either let scale r(s)=s^-1−μ L(s) with L=1 or L(s)=log^-2s. Small fixed s interval contributes O(t^-2), negligible since μ≤1/2. On s≥S, substitute s=tu:
```
∫_S^∞ [s/(s²+t²)] r(s) ds
= t^(-1−μ)L(t) ∫_(S/t)^∞ [u^-μ/(1+u²)] L(tu)/L(t) du.
```
Potter bounds for L permit integrable majorant near0 and∞ (choose exponent ε<1−μ), giving limit ∫_0∞u^-μ/(1+u²)du=π/[2cos(πμ/2)]. Remainder o(r(s)) by splitting fixed S larger and uniform asymptotic tail; operator norm estimate. Hence heat C_W=S_W/cos(πμ/2). Explicitly μ>0,
 C_W=− sin(πμ) Γ(1+μ) W G W/π,
and μ=0, C_W=W F1 W. Positive by preceding resolvent sign or heat positivity as operator. No pointwise kernel sign claim.

## 5. Nonvanishing independent of explicit prior F1 formulas

The source requires sharp lower not just improved bound, so must exclude zero leading coefficient. This also handles α=0, when prior explicit reference formula differs. Outside disk containing field, A=α∇θ+∇χ with smooth single-valued real χ, since curl-free difference has zero period. Work in gauge eliminating ∇χ there (global smooth extension of change on bigger exterior annulus, harmless). Let m integer minimizing |m−α|=μ. Construct smooth complex u equal to r^-μ e^(imθ) for all r sufficiently large, cut off smoothly to zero inside smaller disk. If μ=0, exterior u=e^(imθ) covariantly constant. In either case f=H u∈C_c∞, because exterior radial harmonic covariant mode. q[u]<∞, and u lies in completion of smooth compactly supported functions in q-norm. For μ>0 use ordinary radial cutoff on R≤r≤2R, energy error O(R^-2μ). For μ=0 use log cutoff equal1 inside R, zero outside R², derivative ≤C/(r log R); energy error O(1/log R). Thus q[u] well-defined; pairing q[u,v]=<f,v> initially for compact v by integration by parts and extends to H¹ form domain by density (q-norm continuity and f∈L²).

For ε>0, H+ε coercive and variational completion of square gives exact
```
D(ε):=q[u]−<f,(H+ε)^-1 f>
      = inf_(v∈D(q)) [q[u−v]+ε||v||²].
```
This tends zero since compact cutoff approximations in energy, then ε→0 for each fixed cutoff. Therefore <f,F0 f>=q[u] by prior weighted resolvent limit, and D(ε) has leading −<f,Gf> ε^μ for μ>0, <f,F1 f>/|log ε| for μ=0. In particular f cannot vanish once lower below established.

If μ>0: on exterior annulus Rε≤r≤2Rε, Rε=ε^-1/2 large, every angular mode has magnetic energy ≥μ²/r², since Fourier series for α∇θ. Thus q[u−v] controls μ² ε/4 times ||u−v||² on this annulus. Add ε||v||² ≥ ε||v||²_annulus, use ||u−v||²+||v||²≥||u||²/2. Then D(ε)≥c ε∫_annulus r^-2μ dx≥c' ε^μ, uniformly all v, proving −<f,Gf>>0, also at half-integer flux.

If μ=0: first obtain local magnetic Poincaré on fixed disk D containing nonzero B and shell [R,2R] of pure gauge. The magnetic Neumann form on D has strictly positive lowest energy: if a normalized sequence q_D→0, bounded A gives H¹ compactness and a nonzero weak limit with covariant derivative zero. Its modulus constant a.e.; distributional commutator gives B times limit=0, contradicting B≠0 there. Thus q_D[z]≥c_D||z||²_D all H¹(D), apply to z=u−v. Write E=q[u−v]+ε||v||². If E≥fixed sufficiently small E0>0, desired log bound trivial. If E<E0, choose r0∈[R,2R] where angular mean a(r0) of e^(-imθ)(u−v) has |a(r0)|≤C_R sqrt E by shell L² bound. Also choose r1∈[ε^-1/2,2ε^-1/2] where angular mean of e^(-imθ)v has modulus≤C sqrt E, by ε||v||²≤E and shell area order ε^-1. Traces and radial means defined for a.e. r, locally absolutely continuous in radial coordinate. Since gauged u=1 exterior, a(r1)=1−mean(v), hence |a(r1)−a(r0)|≥1/2 choosing E0 small. Radial derivative of a controlled by covariant derivative on exterior after integer gauge:
```
1/4 ≤ |a(r1)−a(r0)|²
 ≤ (∫_(r0)^(r1) |a'(r)|² r dr) log(r1/r0)
 ≤ q[u−v] log(r1/r0)/(2π).
```
Consequently E≥c/log(1/ε) uniformly all v, so D(ε)≥c/log and <f,F1 f>>0. No requirement of prescribed sign or net flux; B nonzero only.

This proves nonzero C_W for W strictly positive: f compact can be tested in prior weighted domain, and W is strictly positive so W L² is dense in relevant weighted domain (truncate compact and where W bounded away from zero), hence nonzero weighted operator cannot vanish under further multiplication W. In Gaussian case simpler f/W∈L² since compact smooth f and Gaussian W positive bounded below on compact support. This finishes exact norm rates.

## 6. Scope and next stage

This gives sharp all-flux heat norm for smooth compact fields via direct mathematical transfer of prior Kovařík spectral theorem, and a short independent nonvanishing proof. It is not a new proof of his difficult threshold theory. Krejčiřík's source assumes only continuous compact B, and Kovařík spectral input in this form requires all derivatives decay; no unjustified approximation in t is used. Extending to continuous compact B needs low-energy threshold transfer for form perturbations or direct exterior DtN analysis with quantitative bounds. Likewise not arbitrary tails, field-dependent constants uniform, or microscopic transport/hardware. Independent cold audits required.
