# Complete planar magnetic heat decay exponent and integer logarithmic gain for all continuous compact fields

Independently internally audited mathematical result, 28 Dec 2026; same Krejčiřík program. This companion removes the smoothness restriction of exact parent `Krejcirik-Kovarik-Planar-MagneticHeat-AllFluxes-SmoothCompactFields-Exact-GaussianWeighted-Decay-IntegerLogarithm-SineTransfer-Capacity-Companion-20261228.md` 11933B. It uses that parent's smooth all-flux heat conclusion as dependency. No approximation of long-time dynamics by smooth fields with t-dependent errors.

## 1. Primary scope and prior

Krejčiřík arXiv:1101.1806v1 https://arxiv.org/pdf/1101.1806, Theorem1 and §4 pp18–19, explicitly conjectures exact γ_B=(1+dist(Φ_B,Z))/2 and asks integer-flux logarithmic improvement without radial symmetry. Source field class real continuous compact support, Gaussian weighted L²→L² norm K=e^(|x|²/4). The author project https://fjfi.cvut.cz/cz/large-time-behaviour-evolution-systems still lists integer logarithm question. Prior Kovařík arXiv:1007.1851 radial case, Cazacu–Krejčiřík arXiv:1409.6433 polynomial decay, and especially Kovařík arXiv:1402.4379v2 §§2–4 spectral thresholds and weighted unitary asymptotic, fully credited in parent. The later author-hosted text https://cvgmt.sns.it/media/doc/paper/2383/mag-decay.pdf separates Assumptions2.1 and2.4; Remark2.9 explicitly notes C∞ assumption needed for high energies in unitary Theorems2.5,2.7. Its §4 same-flux gauge/perturbation method is prior, no claim of first same-flux resolvent comparison. Here the new negative-real resolvent-square transfer uses compact magnetic-energy embedding, avoids high-energy dispersive control, and obtains exact heat operator norm asymptotic from ordinary positive spectral measures. Targeted source/title/continuous compact integer log/current specialist indexed searches and exact current repo IDs yielded no matching exact heat result; priority provisional. No new count distinct from parent.

## 2. Full theorem

Let B∈C_c(R²,R), B nonzero; in fact proof works for B∈L∞ real compactly supported and nonzero as an L∞ equivalence class. Define selfadjoint H=(-i∇−A)² by magnetic energy q with a bounded local vector potential representing B; gauge choices are unitary and commute with weights. Put α=(2π)^-1∫B, μ=dist(α,Z), p=1+μ, and L(t)=1 when μ>0, L(t)=(log t)^−2 (for t>2) when μ=0. Let W=exp(−|x|²/8), or more generally bounded strictly positive multiplication with locally bounded reciprocal and W(x)≤C(1+|x|)^−s for some s>5/2.

Then there exists a nonzero positive bounded operator C_B,W such that
```
t^p / L(t) · W e^(−tH) W → C_B,W               (1)
```
in ordinary L² operator norm. In particular exact source norm
```
||e^(−tH)||_(L²(K)→L²) ~ sqrt(||C_B,W||) (2t)^−p/2 sqrt(L(2t)).
```
For nonzero B with integer total flux this is C/(sqrt(t) log t) with positive C, including zero total flux. For noninteger flux this is C t^−(1+μ)/2. Thus γ_B exactly source conjectured value, with full field regularity, and exact order of logarithmic improvement. For B=0 source explicit free case and γ_B=1/2, no log, remains as prior.

## 3. Compactly supported coefficient difference in a fixed common gauge

Choose smooth nonzero **radial** reference B_* of compact support with integral equal to B. For α≠0 scaled radial bump suffices; for α=0 choose difference of two smooth radial nonnegative bumps of equal integrals and different supports. Its smooth bounded radial-gauge potential A_* equals α∇θ outside large disk. Let b=B−B_*, bounded compact support and zero integral. Define Coulomb a_c(x)=(2π)^−1∫ (x−y)^⊥/|x−y|² b(y)dy. The integral is absolutely defined (kernel locally integrable), bounded and continuous by local L¹ translation continuity and uniform bounded b. Distributionally curl a_c=b, div a_c=0 (fundamental solution of Laplacian); outside support smooth. Since ∫b=0, a_c(x)=O(|x|^-2) by subtracting the kernel at x under integral and using derivative O(|x|^-2) for large x. In exterior of disk it is curl-free with zero circulation: circulation constant over concentric circles by Stokes on exterior, tends zero from O(r^-2). Thus a_c=∇χ on this exterior with single-valued smooth harmonic χ. Take smooth radial η=0 inside a bigger disk, =1 farther outside, transition contained in exterior where χ defined. Then
 a=a_c−∇(ηχ)
is bounded continuous, compactly supported, curl a=b and div a=−Δ(ηχ) smooth bounded compact support (Δχ=0 beyond transition). Extend ηχ by zero inside. Set A=A_*+a, so A agrees with A_* outside disk. This is valid for bounded measurable B too. On all R² any other continuous potential with same curl differs by distributional gradient, with local C¹ primitive; multiplication gauge yields same magnetic form and weighted norms. No topological phase ambiguity on simply connected whole plane; exterior integer/noninteger holonomy kept in A_*.

Both H,H_* have domain H²(R²) in this chosen gauge. Indeed A bounded, div A bounded distribution represented by a function. Expansion
 H=−Δ+2i A·∇+i div A+|A|²
gives symmetric first-order perturbation with relative −Δ bound zero on H², by Fourier interpolation of ∇. Kato–Rellich gives selfadjointness; its closed form is magnetic q on H¹ because A bounded and graph form norm equivalent usual H¹. Similarly H_*; hence
 T=H−H_*=2i a·∇+i div a+2A_*·a+|a|²                 (2)
is first-order compactly supported bounded coefficients. In particular T maps local H¹ near fixed support boundedly to compactly supported L². These statements use only bounded b, not derivatives of B.

## 4. Magnetic energy completion and compact weighted embedding

For either nonzero field with potential A just described, let E=completion C_c∞ under ||u||_E=q[u]^{1/2}. This is norm: covariant derivative zero implies modulus constant and compact support then u=0. We show local H¹ continuous embedding and J:E→L², Ju=Wu, compact.

On any fixed disk D containing a region where B is nonzero in distribution, magnetic Neumann form obeys q_D[u]≥c_D||u||²_D for u∈H¹(D). Otherwise normalized sequence q_D→0, bounded A gives bounded H¹ and Rellich subsequence strong L² limit u nonzero, covariant derivative zero. Distributional ∂_j u=iA_j u implies |u| constant via product derivative, so positive constant modulus. Since A bounded, u∈W^{1,∞}_loc, continuous representative, and derivative iAu continuous since A continuous; thus u∈C¹. Locally nonvanishing C¹ phase φ gives A=∇φ, forcing zero distributional curl B throughout D, contradiction. This works when B merely bounded measurable nonzero. Thus fixed interior L² controlled by q, and local H¹ similarly by ∇u=iAu plus covariant derivative estimate. Any fixed enlarged disk containing B has its own strictly positive c_D (no uniform domain constant needed).

Outside large radius R, A=α∇θ, radial component zero. For u∈C_c∞ choose r0∈[R,2R] with ||u(r0,·)||²_(L²θ)≤C_R q[u], by local shell mass estimate. Then for any r≥2R, fundamental theorem in radial coordinate with Cauchy–Schwarz weighted r dr gives
```
||u(r,·)||²_(L²θ)
≤ 2||u(r0,·)||² + 2 log(r/r0) ∫_(r0)^r ||∂_r u(v,·)||²_(L²θ) v dv
≤ C (1+log r) q[u].                                    (3)
```
Thus weighted tail ∫_{|x|>R1}|Wu|² ≤ C q[u]∫_(R1)^∞ r(1+log r) sup_θ W(r,θ)^2 dr→0 relative to q as R1→∞. For measurable W with pointwise upper bound use essential sup. Combining local H¹ compactness (Rellich) and uniform weighted tails proves J bounded compact on the completion; each E-element has consistent local H¹ representative and multiplication by W well-defined. Indeed q-Cauchy convergence gives local H¹ convergence on all disks, and norm zero iff covariant gradient zero in L², which ensures no hidden nonlocal components. T extends boundedly E→L² with fixed compact support by local H¹, and W^-1 T likewise (reciprocal bounded on support). All these estimates apply reference E_* too.

## 5. Negative-energy resolvent square asymptotics transfer in operator norm

Write R_ε=(H+ε)^−1, R_*ε=(H_*+ε)^−1, ε>0. For z∈E, the functional v↦q(z,v) on H¹ is bounded for q+ε L² norm; use Lax–Milgram to define S_ε z∈H¹ with
 q(S_ε z,v)+ε<S_ε z,v>_L²=q(z,v)
for all form v. H¹ continuously maps into E by usual C_c∞ approximation. By minimization of q[z−v]+ε||v||², S_ε:E→E contraction (also test by itself). For z∈C_c∞, choosing v=z in minimization yields ||S_ε z−z||_E²≤ε||z||². Density and contractions imply S_ε→I strongly on E. Let J* be adjoint of compact J using E inner product q. Since J* compact and S_ε uniformly bounded, convergence on compact sets gives
```
R_ε W = S_ε J* → J*  in B(L²,E).                        (4)
```
Identity because q(J*g,v)=<Wg,v> and weak resolvent characterization, using fixed consistent complex inner-product convention. Thus no unweighted L² convergence assertion. In particular W^-1 T R_ε W→W^-1 T J* in ordinary L² operator norm. Reference identical bounded argument.

Resolvent identity on H² common domains:
```
R_ε W = R_*ε W D_ε,       D_ε=I−W^-1 T R_ε W,
R_*ε W = R_ε W E_ε,       E_ε=I+W^-1 T R_*ε W.             (5)
```
Here W^-1 only applied to compactly supported T-output, bounded there, so compositions legitimate. D_ε→D=I−W^-1 T J* in operator norm, E_ε bounded uniformly (indeed convergent). Thus
 W R_ε² W=D_ε* (W R_*ε² W) D_ε.
Also ||R_*ε W||≤||R_ε W||·||E_ε||.

Use smooth reference all-flux theorem from parent, which has nonzero positive C_* and W e^(−tH_*)W∼C_* t^−p L(t) as operator asymptotic (exact leading coefficient). Spectral theorem gives
 W R_*ε² W=∫_0∞ t exp(−εt) W e^(−tH_*)W dt.
Bounded small t contribution negligible, regular variation by substitution x=εt, Potter with μ<1 integrable near0, exponential tail, gives in operator norm
```
ε^(1−μ) / L(1/ε) · W R_*ε² W → Γ(1−μ) C_*.
```
Composition (5) transfers exactly:
```
ε^(1−μ) / L(1/ε) · W R_ε² W → Γ(1−μ) C,
C=D* C_* D.                                                 (6)
```
C positive, and C≠0 follows reverse norm bound in (5) together with nonzero C_* limit because ||R_*ε W||²=||W R_*ε² W||, so limit norm of C bounded below by ||C_*|| divided by squared bound on ||E_ε||. Thus even zero total flux (reference chosen nonzero) retains sharp positive coefficient. There is no assumption of small B−B_* or uniform in field magnitude.

## 6. Operator Tauberian transfer proved directly

Use spectral measures of H≥0. For any unit g define positive locally finite scalar ν_ε^g on [0,∞) by
 ν_ε^g(E)= ε^-p / L(1/ε) · <Wg, P_H(ε E) Wg>.
For fixed a>0, (6) at aε and slow variation imply uniformly in unit g
```
∫ (x+a)^−2 dν_ε^g(x)
− Γ(1−μ) a^(μ−1) <g,Cg> → 0.                         (7)
```
Indeed L(1/(aε))/L(1/ε)→1, and ε^(2−p)=ε^(1−μ). This handles integer logarithm without differentiating a slowly varying resolvent expansion or assuming an operator-valued density.

To prove uniform heat test, consider any sequence ε_n↓0 and unit g_n. Extract subsequence with c_n=<g_n,Cg_n>→c≥0. Finite positive measures M_n=(1+x)^−2 ν_εn^gn have bounded mass by (7) at a=1. They are asymptotically tight: for fixed a≥1, on x≥a one has ((1+x)/(a+x))²≥1/4, so
 limsup_n M_n([a,∞))≤4Γ(1−μ) a^(μ−1) c →0 as a→∞.
Thus any subsequential weak limit M is finite; for every fixed a>0, (1+x)^2/(x+a)^2 bounded continuous, (7) gives for ν=(1+x)^2 M
 ∫(x+a)^−2 dν=Γ(1−μ) a^(μ−1)c.
We can ensure all rational a simultaneously by same weak subsequence, extend to all a by bounded dominated continuity against M. There is unique such ν: candidate
 ν(dx)=c x^μ dx/Γ(1+μ)
since beta integral ∫x^μ/(x+a)^2 dx=a^(μ−1)Γ(1+μ)Γ(1−μ). For uniqueness, (x+a)^−2=∫_0∞ t e^(-(x+a)t)dt, Tonelli, so Laplace uniqueness in a of locally integrable t times transform of ν gives ∫e^(-tx)dν uniquely for a.e. t>0, then all by continuity (ν has finite (1+x)^−2 weighted mass). Laplace uniqueness once more (exponential-weight finite measure) determines ν. No moment beyond given transform needed.

Therefore every such weak limit yields same integral of bounded continuous e^-x(1+x)^2:
```
∫ e^-x dν_εn^gn(x) → c/Γ(1+μ) ∫ e^-x x^μ dx=c.
```
By subsequence contradiction, ∫e^-x dν_ε^g−<g,Cg>→0 uniformly in all unit g. For bounded selfadjoint operators supremum of absolute quadratic forms equals norm; taking ε=1/t gives exactly (1). Also any positive time rescaling yields same regular variation. This completes the precise coefficient formula C_B,W=D* C_* D with no uncontrolled derivatives or high-frequency estimates for rough B.

## 7. Scope and interpretation

The source entire C_c continuous-field polynomial exponent conjecture and integer-flux logarithmic improvement follow, with sharp exact Gaussian weighted heat norm and stronger doubly weighted operator limit. Actually bounded measurable compact fields covered by the argument. Reference spectral facts are classical published Kovařík; same-flux compact perturbation principle prior there. Distinct contribution is energy completion + compact factorization of negative resolvent square and exact Tauberian transfer, leveraging smooth heat parent. No unitary asymptotic for rough fields, no arbitrary noncompact slowly decaying B, no quantitative uniform field-amplitude estimates, no physical transport device claim or priority guarantee. Independent cold audits required.
