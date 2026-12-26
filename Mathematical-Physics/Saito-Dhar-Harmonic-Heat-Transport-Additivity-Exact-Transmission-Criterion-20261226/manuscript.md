# Exact additivity-principle criterion for classical harmonic networks, finite-network obstruction, and full ordered-crystal ballistic limit

**Post-audit status (December 26, 2026):** Mathematical proof completed two independent cold checks, [independent-audit.md](independent-audit.md) and [probability-audit.md](probability-audit.md). Pre-status proof SHA-256 1e74054fa4a62a7fe837caaa0dc2ba5627cf9ed9d85d858cb5460c9e9a216cbe. Candidate wording below describes prior audit status and is superseded for internal mathematical review only. External verification and first-priority status remain outstanding. [Priority review](priority-screen.md).

Candidate December 26, 2026, not independent-audited. Source Keiji Saito and Abhishek Dhar, Additivity Principle in High-Dimensional Deterministic Systems, PRL107, 250601 (2011), DOI10.1103/PhysRevLett.107.250601, arXiv:1106.2907v2 https://arxiv.org/pdf/1106.2907. Printed p1 explicitly identifies lack of necessary/sufficient AP criterion; actual model Eq4–8 and Supp Eq19–22, ordered crystal Eq32. Numerical source finds agreement improving for disordered diffusive and anomalous regime, disagreement for ordered ballistic and small sizes. Here exact necessary/sufficient criterion for harmonic AP in terms of conductance-weighted transmission distribution (all arbitrary finite network sequences), rigorous finite-system impossibility with sharp analytic-continuation power, and exact ordered-crystal long N limit for fixed or growing transverse width. No independent assertion of disordered 3D thermodynamic limit or general nonlinear AP. The finite-network result does not contradict source numerical asymptotic agreement. No thermal hardware claim.

Prior: Saito–Dhar generating-function harmonic network formula PRE83 (2011) 041121, arXiv:1012.0622; Bodineau–Derrida PRL92 180601 (2004) and Hurtado–Garrido PRE81 041102 (2010) AP/KMP; Dorokhov (1982) and electronic diffusive transmission/FCS arcsinh² (Levitov–Lesovik and Lee–Levitov–Yakovets) prior, not claimed new. Source Eq32 exact finite ordered transmission and phase structure credited; use elementary averaging to establish full rigorous limit. Live repo code search source 1106.2907 zero at 18:22 UTC. Conventional direct source/author and exact harmonic AP/Dorokhov search found original and 2016 review, no exact combined theorem; indexed direct WRS/aiXiv query no relevant result. Priority provisional; check specialist literature before novelty. No first-priority claim.

## 1. Source AP closed form and transmission measures

Classical two-bath harmonic system with positive temperatures T_L≥T_R>0 (Boltzmann constant1), inverse β_a=1/T_a. Define
    z=T_L T_R λ(λ+β_R−β_L), 
    Φ(z)=arcsin²√z (0≤z<1),   Φ(z)=−arsinh²√(−z) (z<0),
    Φ(0)=0.
Φ is real analytic on (−∞,1), derivative φ'(z)=arcsin√z/[√z √(1−z)] with analytic continuation at nonpositive z. Let τ_j(ω) ∈ [0,1] be transmission eigenvalues, j finite, ω>0, and nonzero finite total conductance 
    G=∫₀∞ Σ_j τ_j(ω) dω/(2π).
Exact HC generating function (source Eq8):
    μ_HC(λ)=L(z), L(z)=∫ Σ_j −log(1−zτ_j(ω)) dω/(2π).
The physically used λ interval (−β_R,β_L) has z<1. Outside its z-image, the function L(z) for all z<1 is merely analytic extension of the expression, NOT assertion of physical real counting λ or moment existence outside domain.

The source's AP normalization is G=κ W²/N=κ̃/N. Its Supp Eq19–22 simplifies exactly to
    μ_AP(λ)=G Φ(z).
Derivation for monotonic-profile branch from Eqs14,15: set b=β_L,c=β_R,a=4K κ̃, then
    2λ+c−b=√(c²+a)−√(b²+a).
Thus z=[bc+a−√((b²+a)(c²+a))]/(2bc). If a≤0, θ_α=arcsin(√(−a)/β_α), then z=sin²[(θ_L−θ_R)/2], Eq19 gives G(θ_L−θ_R)²/4 =G Φ(z). If a≥0, set ξ_α=arsinh(√a/β_α), and z=−sinh²[(ξ_L−ξ_R)/2]; Eq19 gives −G(ξ_L−ξ_R)²/4 =G Φ(z). Both time-reversed counting signs give same z by source symmetry. For nonmonotonic branch Eq18 gives magnitude |2λ+c−b|=√(c²+a)+√(b²+a) with a≤0; one gets z=[bc+a+√((b²+a)(c²+a))]/(2bc)=sin²[(π−θ_L−θ_R)/2]. Eq19 again agrees. Equilibrium T_L=T_R follows directly nonmonotonic branch or continuous limit (same analytic Φ).

Define conductance-weighted probability measure on [0,1]:
    ν(f)=G^−1 ∫ Σ_j τ_j(ω) f(τ_j(ω)) dω/(2π).
Then normalized L(z)/G =∫ k_z(t) ν(dt), k_z(t)=−log(1−zt)/t for t>0, k_z(0)=z, continuous in t. This avoids infinite unweighted number of near-zero channels. AP target is ν_*=Beta(1,1/2) density [2√(1−t)]^−1 on (0,1). Indeed its kernel integral at zero is0 and derivative
    ∫ ν_*(dt)/(1−zt)=∫₀¹ dx/[1−z+z x²]
      = arcsin√z/[√z√(1−z)] = Φ'(z)
for 0<z<1 by substitution t=1−x²; analytic continuation to z≤0. Thus the electronic-prior Dorokhov unweighted density 1/[2t√(1−t)] gives exactly the source thermal AP function. No novelty of Dorokhov density itself; exact general heat criterion below.

## 2. All-sequence AP iff, quantitative checks

For ANY sequence of classical harmonic networks (sizes, geometry, conductance arbitrary nonzero G_n), with Eq8 transmission formula and τ∈[0,1], following equivalent:

(A) ν_n converges weakly on [0,1] to ν_*.
(B) For every k≥1,
    ∫ Σ_j τ_j(ω)^k dω / ∫ Σ_j τ_j(ω)dω → m_{k−1}^*,
    m_{k−1}^*=Γ(k)Γ(3/2)/Γ(k+1/2)
              = (2k−2)!!/(2k−1)!!.
Values k=1..4: 1, 2/3, 8/15, 16/35. These are all exact cumulant-based test ratios.
(C) L_n(z)/G_n→Φ(z) on any one subset of (−∞,1) with accumulation there (in particular all λ in any fixed nontrivial physical interval at fixed bath temperatures).
(D) convergence locally uniform on (−∞,1) of normalized L_n and all z derivatives; likewise locally uniform holomorphic on slit C\[1,∞) choosing principal log; thereby all physical λ-cumulants normalized by G_n converge to AP.
If T_L=T_R, λ↦z=T²λ² is not locally one-to-one at zero but its interval image still includes a positive interval with accumulation; equivalence remains.

Proof: A⇔B by compact support and Weierstrass density. A⇒D since k_z(t) and all derivatives jointly continuous on compact parameter subsets and t∈[0,1], including t=0 from integral representation k_z(t)=z∫₀¹(1−zts)^−1 ds. Equicontinuity and finite-net proof yields uniform convergence. D⇒C immediate. If C, every subsequence ν_n has a weakly convergent further subsequence, giving some ν with L_ν(z)=Φ(z) on indicated set. Holomorphy on connected slit and identity theorem imply equality near zero. Taylor series k_z(t)=Σ_{k≥1} z^k t^{k−1}/k for |z|<1 recovers every moment m_j of ν_*. Thus unique ν=ν_* by compact moment determinacy and all subsequences converge. Exact equality for one fixed network on any interval likewise iff ν=ν_*.

For |z|≤r<1 and M≥1, explicit finite-moment certificate
    |L(z)/G−Φ(z)| ≤ Σ_{k=1}^M (r^k/k)|m_{k−1}−m^*_{k−1}| + r^{M+1}/[(M+1)(1−r)],
because two moment sequences in [0,1] differ by at most1. On any real compact I⊂(−∞,1) another bound is
    sup_{z∈I}|L(z)/G−Φ(z)| ≤ C_I W_1(ν,ν_*),
C_I=sup_{z∈I,t∈[0,1]} |∂_t k_z(t)| finite by integral formula. This gives direct scheme-independent sufficient approximation tests for full generating functions, not just current. Conductance scaling by itself (even giving correct Fourier conductivity exponent) does not mathematically imply (A); no claim that AP universally fails in actual diffusive source crystal.

## 3. Finite exact impossibility and sharp rational high-frequency exponent

White-noise classical harmonic network with finite real symmetric force matrix K (positive definite, or any stable Eq8 setup), positive definite finite mass matrix M, bath friction positive semidefinite Γ_L,Γ_R. Transmission amplitude
    B(ω)=2ω Γ_L^{1/2} [K−ω² M−iω(Γ_L+Γ_R)]^−1 Γ_R^{1/2}
and τ_j eigenvalues of BB†, zeros padded. This is equivalent to source T(ω) usual Caroli matrix with Γ_α(ω)=ωΓ_α. We assume exact Eq8 valid and nonzero conduction, no undamped mode issue (isolated removable poles irrelevant a.e.). For ω where inverse exists, scattering matrix is unitary: put W=[Γ_L^{1/2},Γ_R^{1/2}], G^+=(K−ω²M−iω W W†)^−1, R=W†G^+W. Resolvent difference R−R†=2iω RR†, so S=I+2iωR is unitary. Off-block B differs from S_LR only by unit phase, hence ||B||≤1. Rational entries and M invertible imply B=O(ω^−1); conductance finite (also at zero since τ≤1). Nonzero conductance means B not identically zero, so at infinity a first nonzero Laurent coefficient exists:
    B(ω)=ω^−m B_m+O(ω^−m−1), m∈positive integers, B_m≠0.
Let positive singular values of B_m be s_j. Then exact large-negative argument asymptotic
    −L(−q) ~ q^{1/(2m)} [Σ_j s_j^{1/m}]/[2 sin(π/(2m))], q→∞.      (3)
Proof: finite interval ω≤ω0 contributes O(log(1+q)). For tail set ω=q^{1/(2m)}x. Pointwise q B B†→x^−2m B_m B_m† for x>0. Bound log determinant ≤d log(1+C x^−2m) on rescaled tail using uniform norm bound, integrable both near0 (log) and ∞ (m≥1). Extend integrand by zero below moving cutoff and apply dominated convergence. Integral identity
    ∫₀∞ log(1+A x^−p)dx = π A^{1/p}/sin(π/p) (p>1),
by integration by parts and beta integral. Factor 1/(2π) gives (3). Sharp coefficient positive.

In contrast −Φ(−q)=arsinh²√q∼(log q)²/4. Power in (3) therefore disproves exact AP at every finite conducting white-noise harmonic network; if equality held locally at any physical counting interval, analytic identity would force equality at all z<1, contradiction. Finite source Eq8 exact never equals Supp Eq19 beyond isolated values, even when numerical discrepancies tiny. This high-q statement is about analytic extension in z, not rare-current estimates at infeasible λ. Zero-conductance trivial case excluded.

For source physical scalar spring network with positive masses diagonal M, positive springs on graph (K off-diagonal entries ≤0), diagonal friction on disjoint nonempty sets L,R, connected by springs. If graph distance d between L,R, then m=2d+1, and B_m entries (ℓ,r) at minimal distance d are, up to sign, 2√(γ_ℓ γ_r) times sum over shortest paths ℓ→r of product of springs divided by product of masses on path; all shortest terms same sign. Proof expand
    G^+=−ω^−2 [I+iω^−1 M^−1Γ−ω^−2 M^−1K]^−1 M^−1.
Every offdiagonal move comes from K and costs two powers of ω^-1. At least d moves, total leading exponent 2+2d before multiplying B by ω, and shortest walks have all offdiagonal K factors. Diagonal Γ insertions and diagonal K steps cost extra powers, cannot alter leading coefficient; no cancellation from positive spring signs. For overlapping contacts d=0 formula same with mass inverse; if general signed interactions possible cancellations m may be larger. For actual source length N≥2 disjoint faces, distance d=N−1, so m=2N−1, explicitly finite-network asymptotic q^{1/(4N−2)}. No interchange of q→∞ and N→∞. Formula (3) applies to arbitrary finite M,K as above regardless lattice, and is independent of whether Fourier conductivity holds.

## 4. Ordered model full ballistic generating-function limit

Take actual source ordered masses1, spring constants1, fixed boundary conditions longitudinally and periodic transverse, pinning k0≥0, friction γ>0 on both faces. Let transverse modes k=(2πj/W,2πl/W), a_k=k0+4sin²(k_1/2)+4sin²(k_2/2). Use correct unitary Fourier transform transversely (real cosine-only formula Eq25 in source can be understood via full real sine/cos pairs), giving W² independent tridiagonal scalar chains with diagonal a+2, offdiag −1 and endpoint damping. On passband ω=√(a+2−2cosθ), θ∈(0,π), let
    ρ=ρ(a,ω)=4γ²ω² sin²θ/(1+γ²ω²)².
This lies in (0,1] in interior. Source Eq32 transmission T_N(a,ω) =
    4γ²ω² sin²θ /
    {[(1−γ²ω²)cosθ sin(Nθ)+(1+γ²ω²)sinθ cos(Nθ)]²
        +4γ²ω² sin²(Nθ)}.
Here γ parameter and endpoint conventions exactly source; formula follows also by tridiagonal determinant recursion with Chebyshev U_N. In the denominator as quadratic form in (sin Nθ, cos Nθ), put g=γ ω, A=(1−g²)² cos²θ+4g², B=(1+g²)² sin²θ, C=(1−g²)(1+g²)cosθ sinθ. Trace=(1+g²)²+4g² sin²θ and determinant=4g² (1+g²)² sin²θ. Thus eigenvalues (1+g²)² and 4g² sin²θ, and after phase shift T_N equals
    ρ/[ cos² φ+ρ sin² φ],
with φ=Nθ plus θ,a-dependent shift. Rotation choice immaterial in phase average (including equal eigenvalue case). For real z<1, define
    F_ρ(z)=2 log[(1+√ρ)/(√(1−zρ)+√ρ √(1−z))].
Direct phase integration over uniform φ modπ gives mean −log(1−zT)=F_ρ(z). Use identity (1/π)∫₀^π log(A cos²φ+B sin²φ)dφ=2 log[(√A+√B)/2] for A,B>0 (prove via derivative in A / elementary tangent integral and value at A=B). Denominator Q−zρ has eigenvalues 1−zρ and ρ(1−z), so difference of log averages gives formula. Its derivative at0 is √ρ, the phase mean transmission. Same expressions extend holomorphically near zero; no singularity for real z<1. 

Define for a≥0
    Ψ_a(z)=∫_{√a}^{√(a+4)} F_{ρ(a,ω)}(z) dω/(2π),
    C_a=Ψ_a'(0)=∫_{√a}^{√(a+4)} √ρ(a,ω) dω/(2π)>0.
Then for each fixed width W, or any sequence W=W_N (possibly growing arbitrarily fast),
    sup_{z∈I}| L_{N,W}(z)/W² − W^−2 Σ_k Ψ_{a_k}(z)|→0
on each compact real I⊂(−∞,1), with same claim for z derivatives locally. For W_N→∞ the finite transverse average converges to the Brillouin-zone integral (2π)^−2∫_[0,2π]² Ψ_{a(k)}(z) dk. For bounded varying width, formula gives all subsequential fixed-width limits. In particular source ballistic conductivity κ_N/N→ fixed-width or infinite-width average of C_a, but normalized CGF does not match AP.

Proof details:
(i) Uniform band-interior averaging. For θ∈[ε,π−ε] and a∈[k0,k0+8], ω>0 with lower bound depending ε. Transmission expression Q in sin/cos bounded away from0 uniformly by smaller eigenvalue 4g² sin²θ>0. Integrands −log(1−zT)×dω/dθ jointly continuous in (a,θ,z,φ), π-periodic in φ. On compact rectangle, approximate uniformly by Fejér Fourier polynomial in φ; each nonconstant Fourier component is a continuous function of (a,θ,z) times exp(2iℓ Nθ). Its oscillatory integral tends to zero uniformly in compact (a,z): coefficient family compact in C(θ) by continuous dependence, apply finite-net Riemann–Lebesgue argument. Constant component is stated phase mean. No continuous choice of diagonalizing phase or differentiability required. Same for derivatives of integrand on compact I. 
(ii) Band ends uniformly small. dω/dθ=sinθ/ω≤1 because ω²≥4sin²(θ/2), and integrands bounded uniformly (τ≤1). Removed θ endpoint intervals weigh O(ε). Thus passband average uniform.
(iii) Offband contribution vanishes uniformly a. On bounded ω range, remove distance δ in ω² to either band endpoint (measure O(√δ) uniformly a). Remaining ω with ω² outside [a,a+4] by δ: bare inverse g=(K_N(a)−ω²I)^−1 real symmetric, norm≤1/δ, offdiag g_{1N} decays uniformly exponentially in N. Proof: positive or negative definite tridiagonal matrix with spectrum bounded away0 and above by fixed C_R; write inverse by geometric Neumann expansion after scaling sign to [δ,C_R], then offdiag vanishes for first N−2 powers of banded matrix. Adding endpoint damping via 2×2 Woodbury, endpoint submatrix g_B gives damped offdiag g_{1N}/det(I−iγω g_B), denominator abs≥1 since symmetric real g_B. Hence T_N≤4γ²R² |g_{1N}|²→0 uniformly. On all near-end removed intervals use τ≤1 and compact-z bounded kernel. For ω≥R, K_N(a) operator norms uniformly bounded, Γ bounded; direct Neumann high-frequency expansion gives τ≤C/ω² uniform N,a, and integrands O_I(τ) uniformly there. Tail integral O(1/R). Passband proof and offband estimates imply uniform a and compact-z convergence; same estimates for derivatives. Transverse average immediate with uniform result, and continuity of Ψ_a by dominated integral in θ gives Riemann-sum limit.
(iv) Non-AP in every width limit. Phase-averaged system has transmission distribution integrating only over finite bands, with total unweighted channel-frequency mass per width bounded by 2/(2π) (width in ω ≤2) and conductance bounded below since C_a continuous positive on compact a. Therefore for any limit mixture of modes (finite width or Brillouin zone), analytically extended −Ψ(−q) = O(log(1+q)), while target conductance×−Φ(−q)~C (log q)²/4 with C>0. Analytic identity fails, even locally. In fact for each nonzero transmission inside band, log(1+qτ)/log q→1, dominated by log(1+q)/log q; by dominated convergence exact leading coefficient of −Ψ(−q) is total passband width/(2π) × averaging, not quadratic log. This gives rigorous full ballistic discrepancy beyond source numerics, without claiming at every single λ point or even sign of discrepancy on entire physical interval.

## 5. Conclusions and boundaries

Necessary and sufficient AP criterion for the whole harmonic CGF (Eq8), equivalently conductance-weighted spectral limit or complete moment ratios: rigorous model-specific answer to source discussion of unknown AP criteria. This does not establish whether the source's actual disordered diffusive/anomalous cubic system satisfies the criterion, a genuinely substantial random transmission-spectrum problem. Exact finite-system obstruction and full ordered ballistic CGF are separate rigorous consequences for the same line, not additional conjecture counts. Standard electronic Dorokhov/FCS and harmonic determinant identities acknowledged, no first discovery of arcsine/arcsinh function itself. Finite high-negative analytic extension is not physical large negative λ; no experimental device claim, no full nonlinear MFT result.
