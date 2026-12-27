# Anisotropic Hardy tails for whole-space FKPP steady states: exact angular spectral classification, critical logarithmic family and global ordering
Companion candidate, December 27, 2026. Independent review required; no publication or external acceptance claim.

## 1. Source, scope and theorem
Luca Rossi and Oliver Tough, *Sharp dimension threshold for unique FKPP steady states and BBM recurrence*, arXiv:2610.17121v1, https://arxiv.org/html/2610.17121v1, §4 Eq(47)–(49), Theorem4.1 and Question4.5, ask exhaustiveness in the asymptotically radial Hardy case. The internally independently reviewed companion
../paper.md (original audited draft), 21481B SHAe52ca98984f67c54b1ed48e01b98042f3b151fd035bf5e9f53ee1906fd8a23b7
proves the exact all-c radial-tail phase diagram. This new companion independently extends its framework to genuinely angular, nonconstant asymptotic Hardy tails. This is not a claim that the source asked the anisotropic extension literally, nor a resolution of the perforated-domain Q4.6.

Important prior: Cîrstea, Memoirs AMS227(1068), 2014, exact radial inverse-square potential with weighted absorption and classification of punctured-domain singularities; and Cîrstea et al., *Sharp existence and classification results for nonlinear elliptic equations in R^N\{0} with Hardy potential*, arXiv:2009.00157, https://arxiv.org/abs/2009.00157, JDE (2021), give full exact radial homogeneous punctured-space classifications including critical Hardy and a one-parameter family. Bidaut–Véron–Chen, *A quasilinear elliptic equation with absorption term and Hardy potential*, arXiv:2410.11659v2, https://arxiv.org/html/2410.11659, JDE473 (2026) 114390, DOI10.1016/j.jde.2026.114390, Thms2.2(ii),2.3(ii),2.5(ii), already give all exterior homogeneous radial-potential profiles for nonradial solutions, including the critical logarithm. Their parameters specialize via p=2, θ=0, q=1+ℓ, N=d, μ_source=−c, γ_source=β, S1=−a_−, S2=−a_+. Their exact homogeneous linear potential is radial, not arbitrary angular. The exact exterior radial profiles and homogeneous threshold are not claimed new. Felli–Ferrero–Terracini arXiv:0809.5002 https://arxiv.org/abs/0809.5002 (JEMS 2011), *Asymptotic behavior of solutions to Schrödinger equations near an isolated singularity of the electromagnetic potential*, and Felli–Marchini–Terracini arXiv:math/0701292 https://arxiv.org/abs/math/0701292, describe exact leading angular eigenfunction asymptotics for inverse-square anisotropic Schrödinger/semilinear finite-energy problems near singularities; Felli–Ferrero arXiv:1209.4852 treats borderline Hardy potentials via Almgren monotonicity. More specifically, Felli–Marchini–Terracini Theorem1.1 gives the leading principal angular power at an H¹ puncture in the sub-Hardy range, and Lemmas2.1,2.4,2.5 identify the angular Hardy eigenvalue threshold. Under Kelvin transformation our fast sub-Hardy branch maps to exponent −h+D in H¹ near the puncture, and the effective transformed absorption is lower order, so these local fast-type asymptotics under perturbation genuinely overlap this prior. Neither the angular Hardy threshold nor local fast spectral profile is claimed new; the global count, realization and ordering, including nonenergy slow/log/large branches, remain the distinct objective. This candidate is global classification of ALL bounded positive steady states, including slow/nonenergy and angular nonlinear large profiles, critical-log branch family and per-coefficient global existence/uniqueness, for bounded arbitrary cores with genuinely anisotropic power-rate tail. The prior literature is not an exhaustive survey; another auditor directly verified the recent Bidaut–Véron–Chen exact inverse-square result and the mapping stated above. Source-title and angular inverse-square absorption searches found the named prior but no matching global angular family theorem. Priority provisional.

Let ℓ>0, p=1+ℓ, β=2/ℓ, d>2+4/ℓ, h=(d−2)/2, H=h², A=d−2−2β>0, c0=β(d−2−β)=H−(h−β)^2. Consider bounded real measurable V on R^d, satisfying for some bounded real measurable angular function C on S^{d−1},
   |r²V(rω)−C(ω)|≤K r^-ε
a.e. for r outside a ball, with K,ε>0. The steady equation is Δu+V u=u^p, u>0 bounded weak solution. As usual interior regularity gives u∈W^{2,q}_loc for all finite q and continuous positive representative.

Write μ for the largest eigenvalue of the selfadjoint angular operator L_S=Δ_S+C on L²(S^{d−1},dω/|S|), and let φ>0 be its eigenfunction with ∫φ² dω/|S|=1. It is simple and separated from the next eigenvalue, with φ∈W^{2,q} for every finite q and 0<min φ≤max φ<∞, by compact elliptic spectral theory and strong positivity. A proof of the needed simplicity: variational maximizer can be taken nonnegative by absolute value, Harnack makes it strictly positive; for any other eigenfunction f at the same eigenvalue, integrate φ²|∇(f/φ)|²=0 by the ground-state identity, forcing proportionality. All other eigenfunctions continuous and individually bounded, and spectrum discrete tending to −∞.

Set λ=inf spectrum of −Δ−V on L²(R^d), equivalently bottom Rayleigh value. Define s_±=−h±√(H−μ) for μ≤H. Then:

**Theorem.** The complete bounded positive solution classification depends on μ, not on the pointwise min/max or spherical average of C.

(i) If μ≤c0, there is no solution when λ≥0 and exactly one when λ<0. In the latter case
   u(rω)=(K_f+o(1))r^{s_-}φ(ω),  K_f>0.
(ii) If c0<μ<H, there is exactly one large solution
   u_L(rω)=r^-β [W(ω)+o(1)],
where W is the unique positive angular logistic equilibrium
   (Δ_S+C−c0)W=W^p.
There is exactly one solution with u_κ(rω)=(κ+o(1))r^{s_+}φ(ω) for each κ>0. There is exactly one fast solution u_F with u_F(rω)=(K_f+o(1))r^{s_-}φ(ω), K_f>0, iff λ<0.
(iii) If μ=H, there is exactly one large solution with the above W. For each κ>0 exactly one log branch
   u_κ(rω)=(κ+o(1))r^-h log r φ(ω).
There is exactly one fast solution u_F=(K_f+o(1))r^-h φ(ω) iff λ<0.
(iv) If μ>H, there is exactly one bounded positive solution, the large branch u_L with W as above.

All o(1) uniform in ω. All stated branches exhaust all solutions. In the many-solution regimes, u_L maximal, u_F minimal whenever it exists, and u_κ strictly increasing with κ. If C constant c then μ=c, φ=1, W=(c−c0)^{1/ℓ} where positive, recovering the prior radial-tail companion. For nonconstant C, W is necessarily nonconstant and generally not a scalar multiple of φ (indeed W=kφ would force k^{ℓ}φ^{ℓ} constant wherever φ>0, so C constant). No pointwise angular restriction C≥0 is needed.

## 2. Uniform decay, cylinder limits and angular equilibria

Scaling about x0 with |x0|=R, U(y)=R^βu(x0+Ry) solves ΔU+R²V U=U^p on |y|<1/2 with uniformly bounded coefficient. The blow-up barrier K(1−4|y|²)^−β is a supersolution for large fixed K: derivative magnitudes yield power β+2 exactly matching βp, and K^p dominates linear K. Compare by ratio positive-part (see §5) inside where U exceeds barrier; boundary blow-up ensures compact support. Thus u(x)≤C_u r^-β with a universal tail bound. Set t=log r, v(t,ω)=r^βu(rω), e(t,ω)=r²V−C(ω)=O(e^-εt). Then
   v_tt+A v_t+L_S v−c0 v−v^p+e v=0.                         (1)
Uniformly bounded v on all late cylinder slabs gives uniform W^{2,q} interior estimates and C¹ compactness on narrower slabs. This uses smooth principal geometry, merely bounded lower-order C,e, no derivatives thereof. Harnack for linear equation with bounded coefficient C−c0−v^ℓ+e and drift A gives slab positive sup/inf comparison, in particular
   sup_ω v(t,ω)≤K_1 m(t),  m(t)=∫φ v dω/|S|>0.
Here φ bounded away from zero. Same comparison applies to translates normalized by m.

With normalized sphere measure define
   E(t)=∫[ v_t²/2−|∇_S v|²/2+(C−c0)v²/2−v^{p+1}/(p+1)].
The bounded energy is locally absolutely continuous by W^{2,q} and ∂t of bounded C independent of time is never needed. Test (1) with v_t, angular integration by parts:
   E' = −A∫ v_t²−∫ e v v_t.
The last term integrable by exponential uniform e and bounded v,v_t. A>0 implies energy limit and ∫_T^∞∫v_t²<∞. Along any sequence t_n→∞ compact cylinder translates converge C¹_loc along subsequence to nonnegative t-independent limit w solving (L_S−c0)w=w^p. Weak passage with bounded C and e→0 is valid. By Harnack w=0 or w>0.

Integrating against φ shows (μ−c0)∫φ w=∫φ w^p, hence no positive w if μ≤c0. If μ>c0, a small multiple kφ is a positive subsolution because (μ−c0)>k^ℓ||φ||∞^ℓ, while a sufficiently large constant M is a supersolution since C bounded. Standard monotone iteration on compact sphere with shifted invertible linear operator (−Δ_S+M0) produces positive W between them. It is unique: for w1,w2 positive, the exact quotient identity div(w2²∇(w1/w2))=w1w2(w1^ℓ−w2^ℓ) permits test (w1/w2−1)_+ on closed sphere, forcing ≤1, swap. Therefore all possible translated limits are 0 and this single profile W. Their projected means are distinct scalars 0 and ∫φW>0. Continuity of m(t) rules out accumulation on both without intermediate accumulation, impossible by compactness. Hence v→0 or v→W uniformly, with W possible only μ>c0. The large profile is identified exactly even for C merely measurable.

## 3. Small branch: complete scalar rates and angular eigenmode suppression

Assume v→0. Project (1) onto φ to obtain
   m''+A m'+a m=q(t)m,
   a=μ−c0, q=∫φ(v^p−e v)/m,
with q→0. For a>0, the companion matrix of m''+A m'+a m=0 is Hurwitz (A>0), so its semigroup norm≤C exp(−γt) for some γ>0 including a repeated root. Linear perturbation q→0 and Duhamel-Gronwall give exponential decay of (m,m') on a sufficiently late half-line. For a≤0, m''+A m'=−a m+∫φ v^p−∫φ e v≥−K e^-εt using m bounded. Integrate derivative factor exp(At) to get m'≥−K' e^-δt with δ∈(0,min(A,ε)); integrate to ∞ using m→0 to get m≤K''e^-δt. Harnack sup v≤K_1m now implies q=O(e^-ηt) for some η>0. No derivatives of angular C or e needed.

Set Z=e^{At/2}m. Since A²/4−a=H−μ,
   Z''=[H−μ+q(t)]Z.                                        (2)
If μ>H, positivity of Z impossible: eventually Z''≤−b Z with b>0, derivative strictly decreasing. Negative derivative at any time forces eventual zero, and if nonnegative forever then Z≥Z(T)>0 gives derivative eventually negative. Thus no small branch.

If μ<H put D=√(H−μ)>0. For completeness construct fundamental solutions: on sufficiently late t, Volterra equation
   z_-(t)=e^-Dt+∫_t^∞ sinh(D(s−t))/D q(s) z_-(s)ds
is contraction in norm sup e^{Dt}|z|, since kernel weighted bound≤|q(s)|/(2D). It gives z_-=e^-Dt(1+O(e^-ηt))>0 eventually and differentiated equation (2). Reduction of order z_+=2D z_-(t)∫_T^t z_-(s)^-2 ds has z_+∼e^Dt. A positive Z is a linear combination with positive coefficient on leading nonzero term, hence m∼κ exp(σt), σ=−A/2±D and κ>0; a≤0 excludes plus root because σ≥0 incompatible m→0. If μ=H use contraction z0=1+∫_t^∞(s−t)q(s)z0(s)ds, giving z0=1+O(e^-ηt)>0; z1=z0∫_T^t z0^-2=t+O(1), so positive Z∼κ or κ t. These explicit constructions are same as radial-tail companion and hold for bounded measurable q.

For angular uniformity normalize on full translated cylindrical slabs v_n(s,ω)=v(t_n+s,ω)/m(t_n). Scalar equivalents and Harnack give uniform bounds on each compact slab; compactness gives nonnegative limit z(s,ω) satisfying
   z_ss+A z_s+(L_S−c0)z=0,    ∫φ z(s,·)=exp(σs)
for all real s, with σ the relevant root (at μ=H the log factor cancels in the translated ratio, so σ=−A/2). Let φ_j for j≥2 be real orthonormal angular eigenfunctions with eigenvalues μ_j<μ. Every φ_j bounded, hence |φ_j|≤K_j φ. Thus b_j(s)=∫φ_j z satisfies
   b_j''+A b_j'+(μ_j−c0)b_j=0,   |b_j(s)|≤K_j e^{σs}.
Its two distinct roots are −A/2±√(H−μ_j), which are strictly below and above σ respectively since μ_j<μ≤H. The bound for all s∈R forces both exponential coefficients zero (s→+∞ kills larger exponent, s→−∞ smaller). Completeness of selfadjoint angular eigenbasis yields z(s,ω)=e^{σs}φ(ω), using normalization ∫φ²=1. Every subsequence at s=0 thus tends uniformly to φ. Undo normalization and r^β: σ−β=−h±D. At critical t factor becomes log r. This exclusion of nonprincipal angular modes uses only positivity and global two-ended translated bounds, not energy integrability of the slow/critical solutions.

## 4. Comparison, spectral obstruction and ordering

For any positive steady solutions u,w,
   div(w²∇(u/w))=u w(u^ℓ−w^ℓ).
If at infinity u/w has limsup≤1, test with positive part of u/w−(1+δ) supported in a sufficiently large ball. RHS nonnegative and strictly positive where test>0; integration gives contradiction unless test0. Let δ↓0. This works for supersolutions with inequality in appropriate direction as well. Equal-coefficient asymptotics uniform with positive common angular profile bounded away zero give uniqueness, strict coefficient ordering and decay-order comparison. Distinct positive ordered solutions satisfy a linear difference equation with bounded local coefficients, hence strictly ordered everywhere by strong maximum principle.

Two putative fast solutions u,w have bounded ratios on R^d (uniform tail comparison and positivity on compact), not necessarily same coefficient. For z=u/w test identity with χ²(z−1)_+, compact smooth χ, Young:
   1/2∫χ²w²|∇(z−1)_+|²
   +∫χ²uw(u^ℓ−w^ℓ)(z−1)_+
   ≤2∫w²(z−1)_+²|∇χ|².
For μ<H ordinary cutoff 1 on B_R, 0 outside B_2R, derivative≤C/R, error O(R^{d−2+2s_-})=O(R^-2D)→0; angular φ bounded. For μ=H fast use log cutoff 1 inside R, 0 outside R², derivative≤C/(r log R), error≤C/(logR)²∫_R^{R²}dr/r→0. Thus local positive integrand vanishes and u≤w, swap. Likewise testing equation with χ²u gives
   ∫(|∇(χu)|²−Vχ²u²)+∫χ²u^{p+1}=∫u²|∇χ|².
If λ≥0 first term nonnegative and right tends0 by same cutoff for fast branch; contradiction. Hence fast requires λ<0, sufficient established below. No unproven square-integrability of critical fast branch assumed. This argument is directly inherited from earlier radial-tail proof, angular factors bounded.

## 5. Existence of all global branches, genuine angular barriers

Standard ordered sub/supersolution iteration on growing balls is applicable to bounded V and p>1: choose M0 so f(x,u)+M0u increasing on barrier bounded range, solve Dirichlet −Δ+M0, iterate between barriers with compatible boundary values, extract locally C¹ limits by elliptic regularity. Positive solution follows from a nonzero nonnegative subsolution and strong maximum principle. For weak supersolutions their minimum is a supersolution of −Δu−Vu+u^p≥0 (distributional Kato/minimum property). Here is the precise justification used below. On a domain where both w1,w2 are locally H¹ and bounded with residual −Δwi+F(x,wi)≥0, test separately by η times a Lipschitz decreasing cutoff of (w1−w2)/ε and its complement for η≥0. Their extra derivative term is nonpositive since it is η times derivative≤0 times |∇(w1−w2)|². Summation and passage ε→0 gives ∫∇min(w1,w2)·∇η+F(x,min)η≥0 (gradients coincide a.e. on equality set). Thus patching a global constant supersolution M≥||V_+||∞^{1/ℓ} with an angular exterior supersolution w≥M on a whole neighborhood outside r=R via min(M,w), and using M inside, is supersolution globally. This avoids an invalid patch to a constant at nonconstant angular boundary values. Choose w's amplitude large enough at r=R, continuity in r and positive min φ ensure neighborhood. Tail decaying w eventually chosen exactly. For subsolutions zero cutoffs across a spherical interface with continuous zero boundary value and nonnegative outward radial derivative jump contribute nonnegative Δ measure, as explained in radial companion; this remains valid with angular multiplication by positive φ. No derivative singularity in angular direction beyond W^{2,q}.

### Large if μ>c0
Choose t≥T with a+e≥a/2, 0<k small so k^ℓ||φ||∞^ℓ≤a/2, δ∈(0,A). Set
   v_-(t,ω)=k φ(ω)(1−e^-δ(t−T))_+,
zero below T. Its derivative terms v_tt+A v_t=kφ δ(A−δ)e^-δ(t−T)≥0, and (L_S−c0+e)v−v^p= v(a+e−v^ℓ)≥0. At T upward derivative jump. Then u_-=r^-β v_- global nonnegative subsolution with nonzero late scaling; large constant supersolution dominates. Iteration yields solution v cannot tend0, hence tends W. Comparison uniqueness and μ>H exclusion already prove (iv).

### Fast if λ<0, μ≤H
Let s_f=s_-, gμ(s)=s²+(d−2)s+μ. Choose 0<δ<min(ε,|s_f|). Exterior
   w(r,ω)=C_* r^{s_f}φ(ω)[1−(R/r)^δ/2], r≥R.
Since gμ(s_f)=0 and gμ(s_f−δ)>0, its main linear residual Δw+r^-2 C(ω)w =−(C_*/2)R^δ gμ(s_f−δ) r^{s_f−δ−2}φ. The error from actual V bounded by K C_* r^{s_f−2−ε}φ is dominated uniformly for R large (δ<ε). Nonlinearity helps supersolution. Use patch min with fixed constant M by taking C_* large at fixed R; all positive. A sufficiently large ball has negative first Dirichlet eigenvalue of −Δ−V by λ<0 and compactly supported approximate Rayleigh test. Its normalized positive eigenfunction scaled small is a subsolution: inside residual −λ_ball τψ−(τψ)^p≥0, zero extension contributes nonnegative boundary distribution since outward derivative nonpositive; bounded potential elliptic C¹ regularity and usual sign of normal derivative justify. Scale below positive patched supersolution on compact ball. Iteration yields nonzero solution whose upper O(r^{s_f}φ) excludes all slower equivalents and large. Hence fast exists exactly λ<0, and unique by §4. This applies also μ≤c0 where no other branch is permitted.

### Prescribed intermediate κ if c0<μ<H
Set s=s_+<−β, s_f<s, and choose δ∈(0,min(ε,s−s_f,−ℓs−2)). Then gμ(s−δ)<0. On r≥R use
   w_+=φ(κ r^s+C_* r^{s−δ}),
   w_-=φ(κ r^s−C_* r^{s−δ})_+,
with w_- zero inside crossing r_C=(C_*/κ)^{1/δ}≥R. Upper linear residual C_* gμ(s−δ)r^{s−δ−2}φ negative and dominates error for R large uniformly C_*≥κ (including main κ correction); absorption helps. Lower residual positive magnitude C_*|gμ(s−δ)|r^{s−δ−2}φ, dominates perturbation Kκ r^{s−2−ε}φ and nonlinear ≤κ^p r^{ps}φ^p for r≥r_C as C_* large; δ<−ℓ s−2 and bounded φ^ℓ ensure exponent and constants. Crossing derivative κδ r_C^{s−1}φ>0. Upper patch as above by increasing C_*; lower ≤ upper for r≥R and is itself ≤M everywhere for C_* sufficiently large, because r_C→∞ and s<0, sup w_-≤κ r_C^s||φ||∞→0. Thus lower below min(M,w_+) globally. Iteration squeezes tail to prescribed κ r^s φ. Uniqueness and strict ordering as §4.

### Prescribed critical κ if μ=H
For exterior u=r^-h φ(ω) F(t), t=log r,
   Δu+Vu−u^p = r^{-h−2} φ
      [F''+e(t,ω) F− exp(−(hℓ−2)t) φ(ω)^ℓ F^p].
Here hℓ−2>0 and principal angular eigenvalue exactly H. Choose T large, C_*≥κ and t≥T,
   F_+=κ t+C_* √t,   F_-=(κ t−C_* √t)_+.
Lower zero inside t_C=(C_*/κ)²≥T. Upper F_+''=−C_*/(4t^{3/2}) dominates the perturbation uniformly for all t≥T since F_+≤C_*(t+√t), exponential e. Lower F_-''=C_*/(4t^{3/2}) dominates |e|κ t and nonlinear exp(−(hℓ−2)t)||φ||∞^ℓ(κt)^p for t≥t_C for C_* large. At crossing F_-'=κ/2>0. Upper patch min with M by increasing C_* at fixed T. Lower ≤M because sup_{t≥t_C}e^-ht κ t||φ||∞→0. Therefore ordered global barriers, squeeze u_κ to κ r^-h log r φ. Critical fast exists iff λ<0 from above; large because H>c0. No new radiality assumption.

This completes existence/exhaustiveness, ordering and uniqueness in all μ regimes.

## 6. Exact anisotropic Hardy threshold, explicit genuine angular example
For test functions supported away from origin, radial Hardy inequality at each ω and angular Rayleigh inequality at each r give
   ∫(|∇f|²−r^-2 C(ω) f²)dx ≥ (H−μ)∫r^-2 f² dx.              (3)
Both sides extend to H¹ by usual radial Hardy estimate d≥3 and bounded C. To see sharpness, take f(x)=r^-h φ(ω) χ(log r), with smooth χ compactly supported in a progressively long annulus in logarithmic radius. Direct change-variable cancels first-derivative cross term, yielding
   [∫(|∇f|²−r^-2 C f²)]/[∫r^-2 f²]=H−μ+ (∫|χ'|² dt)/(∫χ² dt).
Angular φ smooth enough for H¹ test, compact annulus. Scaling χ to very long t interval sends derivative quotient→0. Translate to sufficiently far annuli so actual perturbation |r²V−C| uniformly arbitrarily small. Thus μ>H implies λ<0. Always λ≤0 by large supports far away where V→0 and Laplacian Rayleigh→0. If μ≤H and V≤r^-2 C(ω) globally, then (3) gives λ≥0, hence λ=0.

An explicit anisotropic upper-critical example: choose φ proportional to 1+η ω_1, with 0<η<1 sufficiently small and normalize L²; set
   C(ω)=H+(d−1)ηω_1/(1+ηω_1).
Since Δ_S ω_1=−(d−1)ω_1, (Δ_S+C)φ=Hφ and φ>0 ensures μ=H. For small η, C is bounded positive nonconstant. For M>0 define bounded V(x)=min(M,C(x/|x|)/|x|²) away from origin (set V(0)=M), exact angular inverse-square outside large ball. Then λ=0 by (3), so theorem gives exactly one genuinely nonconstant large angular profile and uncountably many log profiles with angular φ, no fast branch. This is a concrete nonradial model of critical coexistence, not a new exact radial example.

## 7. Scope
Strict d>2+4/ℓ and a power-rate asymptotic error are essential for this proof; no claim for equality dimension, arbitrarily slow tail convergence, arbitrary anisotropic diffusion tensor, or perforated domains. C arbitrary real L∞ but fixed independent of r; V arbitrary bounded core. Angular Hardy principal eigenvalue replaces scalar c in all thresholds; nonlinear large profile determined by positive sphere equation, not assumed proportional to ground state. The log family at equality is full and every amplitude uniquely realized. Standard compact cylinder, angular spectral, nonlinear quotient comparison and local sub/supersolution methods credited. Independent priority audit required, especially exact singular/local anisotropic energy asymptotics and recent inverse-square homogeneous classifications. No public edits.
