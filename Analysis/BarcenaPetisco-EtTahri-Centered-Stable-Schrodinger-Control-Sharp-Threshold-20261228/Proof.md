# Sharp stable-index threshold for averaged random Schrödinger null control

Candidate, independently unaudited, priority provisional. Main theorem resolves the centered (strictly stable) part of the source question, including every skewness and one-sided Lévy; location shifts below or at the threshold are NOT covered.

## Primary and prior
J. A. Bárcena-Petisco and F. Et-Tahri, *Averaged Controllability of the Random Schrödinger Equation with Diffusivity Following Absolutely Continuous Distributions*, latest arXiv:2503.04465v2, https://arxiv.org/abs/2503.04465 and https://arxiv.org/pdf/2503.04465, §6 physical p22 first bullet explicitly leaves stable index r≤1/2 (one-sided Lévy at r=1/2 included) open; Theorem3.1, Hypothesis(H), Remark2.16 already give positive r>1/2. Published SIAM J. Control Optim.64(1), 387–408 (2026), DOI10.1137/25M1739698. We use their exact averaged adjoint and dual observability (Prop2.5, Remark2.9, Fourier representation), not a fictitious time-fractional equation.

For r=1/2 the averaged adjoint is a Poisson semigroup at time √t, possibly with complex diffusion coefficient. Prior half-heat noncontrollability on a circle by planar holomorphic Runge is well known (Koenig lecture 2020 https://koenig.perso.math.cnrs.fr/beamers/2020chales.pdf pp30–33). Koenig arXiv1804.10581, SIAM JCO 2020 DOI10.1137/19M1256610, proves subcritical Fourier-multiplier failure on line/torus including rotated fractional heat and associated Kolmogorov applications. Micu–Zuazua 2006 DOI10.1137/S036301290444263X gives scalar-control 1D spectral fractional heat obstruction; not a distributed-control all-d theorem. Newer half-heat arXiv2502.15532 treats circle and exact null-controllable initial states. We explicitly credit all of these; no first claim for half-heat failure in their settings, no first claim for fractional critical exponent concept. Distinct here is all bounded connected Lipschitz domains and arbitrary measurable observation with missed interior ball, all skew stable parameters including complex Poisson coefficient, using a coercive elliptic-cylinder dual Runge argument and local spectral Gevrey method. Both arguments are supplied. Searches exact source ID in live main returned zero before work. Direct current conventional/adjacent and indexed specialty searches including clopen, Hexagon, certXiv, LTS, WRS, aiXiv and AIProofWatch returned no matching source-specific solution; this is not exhaustive or expert priority validation. Related 2026 same authors' time-fractional Schrödinger preprint studies a different time evolution.

## Theorem
Let G be any bounded connected Lipschitz domain in R^d, d≥1, let A=−Δ_D be its nonnegative Dirichlet operator. Let ω⊂G be measurable with positive measure and assume a nonempty open ball B compactly contained in G has |ω∩B|=0. Let α be a real stable random variable with index r in (0,2], nondegenerate scale, and for r≤1/2 assume zero location in the usual r≠1 characteristic-function parametrization. For r≠1 write for ξ≥0
 Φ(ξ)=E exp(iαξ)=exp(i m ξ − z ξ^r), z=c(1−iβ tan(πr/2)), c>0, |β|≤1.
Changing conjugation sign is immaterial. For r≤1/2 take m=0; no restriction on β.

Consider the source random Schrödinger equation with deterministic L² initial datum and deterministic L²((0,T)×ω) control, independent of α, and ask to make the average at T zero. For every T>0:
- For r>1/2, positive null controllability under the source's assumptions (already their Theorem3.1 and Remark2.16).
- For every 0<r≤1/2 with m=0, averaged null controllability fails for every T.
The negative includes the one-sided Lévy law (r=1/2, |β|=1, zero location), all scales c and all admissible domains and control sets with a missed open ball. Full measure control is different: below we give a direct uniform bound for every r. No claim that every positive-measure but dense control set with no missed ball fails, nor about shifted laws m≠0 in the lower index range.

Proof uses source duality: average adjoint solution from f at backwards-time zero is Φ(tA)f. Null control requires finite C satisfying
 ||Φ(TA)f||² ≤ C ∫_0^T ||1_ω Φ(tA)f||² dt. (1)
Indeed for bounded terminal control map K and averaged free propagator M, if Range(M)⊂Range(K), Douglas lemma gives MM*≤C KK* (or bounded minimum norm map by closed graph), yielding this condition. Conversely (1) gives control by Riesz on the observation range exactly as source Prop2.5. Thus failure of uniform (1) proves some L² initial state cannot be driven to zero, not merely large costs.

## 1. Subcritical 0<r<1/2: Gevrey packets on any domain
Choose real nonzero bump a supported in B with compact support and Gevrey order σ satisfying 1<σ<1/(2r). Such bumps exist for every σ>1 (usual exp(−(1−|x|²)^−b) bump with b≥1/(σ−1), scaled into B). In particular for each multi-index γ its L² derivatives are bounded by C^{|γ|+1}(|γ|!)^σ. Normalize ||a||₂=1. Use f_k(x)=e^{ik x_1}a(x) for k→∞. The functions lie in all D(A^m); powers of the differential operator preserve compact support in B. Put L=k². Derivative expansion
 (A−L)^m f_k=e^{ikx_1}(−2ik∂_1−Δ)^m a
 gives, with a constant C depending on a,d but not m,k,
 ||(A−L)^m f_k||₂ ≤ C^{m+1}[k(2m)^σ+(2m)^{2σ}]^m (m≥1).
Indeed terms with l Laplacians have derivatives of order m+l, coefficients bounded by binomial times (2k)^{m−l}d^l, with Gevrey derivative bound ≤C^{m+l+1}(2m)^{σ(m+l)}; the binomial theorem gives the display.

For each t∈[0,T] the scalar function F_t(q)=exp(−z(tq)^r) on q≥0 is holomorphic on a disk |q−L|<c0 L with uniform modulus ≤1 there, for fixed sufficiently small c0>0. This uses Re z>0 and choice of principal power, since arg z ∈(−π/2,π/2) and the disk angle can be made as small as required. It is also bounded on all q≥0. Hence Taylor polynomial P_{m,t,L} at L of degree m−1 satisfies for all q≥0
 |F_t(q)−P_{m,t,L}(q)| ≤ (C1/L)^m |q−L|^m, (2)
uniformly m,k,t. For |q−L|≤c0 L/2, sum analytic Taylor tail using Cauchy; coefficients ≤(c0 L)^−j. Outside this smaller disk put x=|q−L|/L≥c0/2, and bound each monomial by (x/c0)^j, plus 1 for F. Since x≥c0/2, each is ≤(C x)^m, summing m absorbs into constant to the m-th power. At t=0 identity trivial. No assumptions about complex q far from disk.

By spectral theorem and (2),
 ||(F_t(A)−P_{m,t,L}(A))f_k||₂
 ≤(C1/L)^m ||(A−L)^m f_k||₂.
The polynomial term is supported in B, so zero on ω. Choose m=floor(ε k^{1/σ}) with sufficiently small fixed ε>0 so the preceding Gevrey estimate after multiplication by (C1/L)^m is bounded by C 2^−m. Indeed the base is bounded by C2[(2ε)^σ+(2ε)^{2σ}] and may be made <1/2. Thus uniformly in 0≤t≤T,
 ||1_ω Φ(tA)f_k||₂ ≤ C exp(−c1 k^{1/σ}). (3)
On the other hand, since ||(A−L)f_k||₂=O(k), spectral mass of f_k in [L/2,2L] tends to 1 by Chebyshev. Therefore
 ||Φ(TA)f_k||₂ ≥ (1−o(1)) exp(−Re(z)(2T L)^r)
 ≥ (1/2) exp(−C_T k^{2r}). (4)
As 1/σ>2r, (3)–(4) contradict (1), for each T and every skew. No microlocal nonlocal boundary estimate was used; only interior compactly supported powers of the actual Laplacian.

## 2. Critical r=1/2: exact complex elliptic-cylinder Runge argument
Write S=√T, u_f(s)=exp(−z s A^{1/2})f for s≥0. Average Φ(tA)f=u_f(√t). The map e^(−z s A^{1/2}) is contractive on L² for Re z>0. It solves
 L_z u:=−∂_s²u−z²Δ_x u=0
 on D=G×(0,∞), with lateral Dirichlet data zero and base trace f. For f∈C_c^∞(G) this is a finite-energy H¹ function, as shown by the Dirichlet eigenbasis: each mode decays e^(−Re(z)√λ s), and both squared spatial and vertical derivative integrals are bounded by constants times ∑ √λ |f_λ|². Poincaré in x gives an L² bound. This is the unique energy solution for the trace by the coercivity below.

Let O=ω×(0,S), and choose a small closed Euclidean ball K of positive volume with an enlarged concentric ball K' compactly contained in G×(S,∞). We claim
 (0 on O, 1 on K) ∈ closure in L²(O)⊕L²(K) of {(u_f|O,u_f|K): f∈C_c^∞(G)}. (5)
The sets O,K are disjoint. They need not have regular boundaries for L² duality.

Let g∈L²(D), supported almost everywhere in O∪K, annihilate these restrictions under the complex L² pairing ∫ u_f overline(g)=0. Solve the Dirichlet adjoint equation L_{bar z} w=g on D with w∈H0¹(D) (closure of smooth compact test functions). Existence/uniqueness by Lax–Milgram: for z=|z|e^{iθ}, |θ|<π/2, the adjoint sesquilinear form
 a_barz(w,v)=∫ [∂_s w ∂_s overline(v)+bar z² ∇_x w·∇_x overline(v)]
 after multiplication e^{iθ} has real part cosθ times (||∂_s w||²+|z|²||∇_x w||²). Uniform cross-section Poincaré ensures H¹ coercivity also on infinite cylinder. g∈L² defines bounded functional. No end condition beyond finite energy needed.

For smooth compact base datum f, the Green identity gives the distributional outward normal derivative of w on the base paired with f equal to minus or plus ∫g overline(u_f) according to normal convention; hence zero. Here is a verification avoiding unproved global boundary regularity. For any H¹ finite-energy lift v with lateral zero trace and base trace f, the functional
 a_barz(w,v)−∫ g overline(v)
 depends only on trace f since differences lie in H0¹(D). Taking v=u_f gives a_barz(w,u_f)=overline(a_z(u_f,w))=0 by the weak homogeneous equation, and annihilation gives second term zero. Thus conormal vanishes in distributions on every relatively compact open base patch; the s-conormal is just normal ∂_s since coefficient 1. Standard trace kernel applies to the Lipschitz cylinder, also by compact truncation for the local fact.

In a small cylinder over the missed ball B near s=0, g=0 and both base trace and conormal of w vanish. Extend w by zero below s=0 inside this neighborhood. Zero trace ensures H¹ extension; zero conormal ensures the constant coefficient equation L_barz w=0 distributionally across flat base by testing the weak form. This operator is elliptic, even complex: principal symbol ξ_s²+bar z²|ξ_x|² cannot vanish on any nonzero real covector because multiplication by e^{iθ} has positive real part. Constant coefficient elliptic homogeneous distributional solutions are real analytic locally (classical analytic elliptic regularity). Since the zero extension vanishes on the lower open half, it vanishes in an upper neighborhood. Equivalently one can invoke uniqueness across the noncharacteristic flat base.

Analytic unique continuation in D\(closure of O ∪ K) along the missed-ball column reaches G×(S,∞)\K; to handle pathological ω simply use the open region ((B×(0,∞))∪(G×(S,∞)))\K, where g=0 a.e. This region contains a path from the base to every point above S outside K. Removing a compact embedded ball from the connected cylinder above S does not disconnect it: every path crossing the ball can detour within a slightly enlarged ball and the ambient dimension d+1≥2. If the missed-ball column intersects K, the connection can enter the upper cylinder at heights just above S below K first. Hence w=0 throughout G×(S,∞)\K, in particular on the annulus K'\K.

Choose smooth cutoff χ compactly supported inside K', identically 1 near K, with derivative supported outside K. Testing L_barz w=g against χ gives ∫_K g=0, since g has no other support in K', while all derivatives of χ are where w and its derivatives vanish. Thus every annihilator annihilates (0,1), yielding (5) by Hilbert-space orthogonal complement. This establishes the needed special Runge statement, no blanket claim of arbitrary approximation across holes.

By (5) choose f_j with ||u_fj||_{L²(O)}→0 and ||u_fj−1||_{L²(K)}→0. Let interval I=[s_-,s_+] be the vertical range of K, so s_->S. By contraction for s≥S, 
 ||u_fj||_{L²(K)}² ≤ |I| ||u_fj(S)||₂².
Left side→|K|>0, so terminal norm has positive lower bound, while actual observed time integral
 ∫_0^T ||1_ω Φ(tA)f_j||₂² dt = ∫_0^S 2s ||1_ω u_fj(s)||₂² ds ≤2S ||u_fj||_{L²(O)}²→0.
This contradicts (1) for all T. All complex z with Re z>0 are allowed, particularly every r=1/2 scale and skew. Domain topology beyond connectedness not needed. No claim about ordinary deterministic Schrödinger wave propagation or actual individual random-state control.

## 3. Full-domain contrast and scope
If ω=G up to null sets, the observability ratio is diagonal. For any zero-location stable r>0, λ≥λ_1>0,
 |Φ(Tλ)|² / ∫_0^T |Φ(tλ)|² dt
 = λ exp(−2 Re(z)(Tλ)^r) / ∫_0^{Tλ} exp(−2 Re(z)q^r)dq
 is uniformly finite, since denominator has positive lower bound and numerator decays at infinity. r=1 uses the same modulus and is already covered by source positive theorem. Thus spatial localization, rather than a universal law of the random variable alone, causes the lower-index obstruction. For r≤1/2 and arbitrary m≠0 the extra conservative factor e^(im tA) is not covered by local argument: at time scales beyond λ^-1 it changes spatial localization and the critical cylinder identity. Dense proper measurable observation sets without an open missing patch also remain distinct. The source unrestricted stable question is answered negatively as a universal all-distributions/all-sensors assertion, and sharp phase determined on the stated standard location-zero/missed-ball class only. No external acceptance or publication claim.
