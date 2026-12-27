# All Euclidean ball dimensions: exact shrinking central observation cost and Airy correction
AI-assisted manuscript dated 27 December 2026. Two internal mathematical/source audits passed; priority provisional.

## Source and prior
C. Letrouit arXiv:2002.02398 §1.3 final item explicitly asks shrinking-to-point heat observability in dimensions >1 and notes failure of scalar moment method for the full multi-dimensional spectrum. We resolve the central ball model in every dimension d≥2, using rotational decomposition rather than attempting a scalar biorthogonal system on the full spectrum.
Substantial prior: C. Laurent and M. Léautaud, *Observability of the heat equation, geometric constants in control theory, and a conjecture of Luc Miller*, arXiv:1806.00969 https://arxiv.org/pdf/1806.00969, Theorem1.12 and §3.3 disk whispering gallery eigenfunctions with Agmon distance asymptotic log(1/r), and Theorem1.15 small-ball spectral inequalities implying order log²(1/r) for heat costs. Their Miller-conjecture counterexample and lower logarithmic-square order are prior, as is the generic optimization producing a factor 1/4 in the lower geometric heat-cost constant. The fixed-time exact matching upper/lower coefficient and Airy L^{4/3} correction here are distinct from that paper's short-time geometric constant and comparison estimates. Also credit Ervedoza–Zuazua ARMA202 (2011), 975–1017 DOI10.1007/s00205-011-0445-8 for sharp weighted observability and radial heat sectors, not claiming new moment-method fundamentals.
Uniform biorthogonal theorem used verbatim: P. Cannarsa, P. Martinez, J. Vancostenoble, *Precise estimates for biorthogonal families under asymptotic gap conditions*, arXiv:1706.02435 Theorem2.1 Eq2.5–2.6, §3.1 reversal, https://arxiv.org/pdf/1706.02435. Classical large-order Bessel zero asymptotic and Poisson integral: DLMF §§10.21(viii),10.9.4, https://dlmf.nist.gov/10.21 and https://dlmf.nist.gov/10.9. All exact dependencies credited, not new Bessel or moment theorem. Conventional searches exact coefficient/central disk shrinking control returned LL and related sharp time estimates, no equivalent fixed-T two-term asymptote found. Current repo gate initial Letrouit exact ID zero, but specialty archive gate incomplete. No first-priority claim.

## Theorem
Let Ω=B(0,R)⊂R^d, d≥2, R>0, Dirichlet heat semigroup S_t=e^{tΔ_D}, T>0 fixed. For 0<r<R denote standard UNSQUARED final-state-normalized observation constant
C(T,r)=inf_{a≠0} ||S_t a||_{L²((0,T)×B(0,r))}/||S_T a||_{L²(Ω)}.
With L=log(R/r), t*=T/R² and a_*=2^{-1/3}|a_1|, where a_1 is the largest negative Airy Ai zero,
log C(T,r)=−L²/(4t*) + 2a_* t* (L/(2t*))^{4/3}+o(L^{4/3}).
In particular log C / L²→−R²/(4T), and the minimum control cost (reciprocal of C) has opposite log asymptotic. No polynomial-in-r lower survives in d≥2. The result is at fixed positive T, not a uniform joint short-time statement or arbitrary detector center/domain. No physical detector or device claim.

## 1. Uniform sector extraction
Spatial scaling reduces to R=1, since unitary L² rescaling of initial and terminal data and time change give C_R(T,r)=R C_1(T/R²,r/R). Fix d,T. Orthogonally split into spherical harmonics of degree m≥0 with eigenvalue m(m+d−2), each multiplicity mode separate. For fixed harmonic the radial basis is U_{m,n}(ρ)=N_{m,n}ρ^{−(d−2)/2}J_ν(αρ), ν=m+(d−2)/2, α=j_{ν,n} the nth positive zero, normalized in L²((0,1),ρ^{d−1}dρ). Eigenvalue α². Both observation on central ball and terminal norm are orthogonal sums over these harmonic modes, including multiplicities. Therefore global squared worst inverse constant is supremum over radial-sector squared inverse constants; actual sums and supremum follow by Pythagoras, single sectors are admissible.

Uniform gaps of α within each sector: y(z)=√z J_ν(z) solves y''+[1−(ν²−1/4)/z²]y=0. On interval between consecutive positive zeros, multiply by y and integrate; Dirichlet Wirtinger gives spacing≥π when ν≥1/2, as potential≤1. Only exceptional possible ν<1/2 in integer d,m is d=2,m=0, ν=0. First positive zero >1 by e.g. Dirichlet domain monotonicity from containing cube (-1,1)^d whose first eigenvalue ≥dπ²/4; for subsequent zero interval potential≤5/4, spacing≥π/√(5/4). Thus all sectors share square-root gap≥2. Also α≥1 and α≥m from angular term in radial Rayleigh quotient; consequently ν≤α+C_d.

Apply Cannarsa–Martinez–Vancostenoble Theorem2.1 with γmin=1/2, γmin*=1, N*=1, M*=0, separately to λ_n=α_n² in each sector. Eq2.5–2.6 constants independent of sector: the possible λ_{N*}/√λ_n factor is α_1²/α_n≤α_n and can be absorbed in e^{Cα_n}. Reversing positive exponent biorthogonals as in their §3.1 cancels e^{-2λ_nT}. Thus for every sector there is a family q_{m,n} biorthogonal to e^{-α_n²t} on (0,T) with ||q_{m,n}||≤C_T e^{C_T α_n}, uniformly m,n. No full multidimensional spectrum separation assumed.

For a radial solution Σ a_n e^{-α_n²t} U_{m,n}(ρ), let M_{m,n}(r)=||U_{m,n}||_{L²((0,r),ρ^{d−1}dρ)}. Time extraction as Hilbert-valued integration gives |a_n|M_{m,n}≤||q_{m,n}|| times whole sector observation norm. This first on finite sums, then density by L² contraction and bounded restriction. Therefore squared inverse observation constant in that sector at most
C_T Σ_n e^{-2Tα_n²+2C_T α_n}/M_{m,n}(r)².
A single eigenmode also gives global inverse cost ≥e^{-Tα²}√(2α²)/M_{m,n}(r), since ∫_0^T e^{-2α²t}dt≤1/(2α²).

## 2. Elementary uniform radial mass bounds
Poisson representation for ν≥0:
J_ν(z)= (z/2)^ν/[√π Γ(ν+1/2)] ∫_{−1}^1 cos(zs)(1−s²)^{ν−1/2} ds, z≥0.
Let A=(α/2)^ν/Γ(ν+1). Integration of weight gives |J_ν(αρ)|≤Aρ^ν for all 0≤ρ≤1; for αρ≤1, J_ν(αρ)≥cos(1) A ρ^ν. Normalization denominator of squared radial mass is ∫_0^1 J_ν(αρ)^2 ρ dρ (because powers of radial eigenfunction and measure cancel), at most A²/(2ν+2), at least cos²(1)A² α^{−2ν−2}/(2ν+2) integrating to 1/α≤1. Hence uniformly for all ν,α,
cos(1) min(r,1/α)^{ν+1} ≤ M_{m,n}(r) ≤ (cos1)^{-1}(α r)^{ν+1}.
Upper may exceed1, harmless. The lower is essential for all radial modes and requires no asymptotic under a varying order/argument. With L=log(1/r), log inverse mass differs from (ν+1)L by at most O((ν+1)log α+1) in the useful low-frequency region; globally lower bound inverse mass≤C exp[(ν+1)(L+log α)].

## 3. Exact asymptotic optimization
Define
F(L)=max_{m≥0}[(ν+1)L−T j_{ν,1}²], ν=m+(d−2)/2.
We first show log(1/C)=F(L)+O_T,d(L log(L+2)). Lower by first radial eigenmode in any chosen sector with ν=O(L): mass upper gives log inverse cost≥(ν+1)L−T j_{ν,1}²−(ν+1)log j_{ν,1}+log j_{ν,1}+O(1). The maximizing ν is O(L), because j_{ν,1}≥m and comparing to fixed m excludes ν≫L. Standard j_{ν,1}=ν+O(ν^{1/3}+1) then ensures error O(L logL). Thus lower bound.
For upper, from the sector extraction sum, split α≤K L and α>K L, fixed sufficiently large K depending T,d. In the low range ν≤α+C_d=O(L), mass lower and q bound yield each summand≤C exp[2F(L)+O(L logL)] since α≥j_{ν,1}. Gap ensures at most O(L) radial modes in that range uniformly. For α>K L, exponent ≤−2Tα²+2(α+C_d)(L+logα)+O_T(α)≤−Tα² for all large L by K sufficiently large (choose K>8/T and absorb logα terms in quadratic). Uniform gap ensures the sum tail is bounded by a fixed convergent Gaussian lattice sum, in fact exponentially small in L². Since F(L) grows at least cL² via large m first mode, this tail is negligible. Sup over sectors after taking square roots proves upper with stated log error. Crucially no angular multiplicity penalty, as orthogonality gives a supremum not sum (even summing polynomial multiplicities would not change leading correction).

Now the fixed-first-zero, large-order Airy expansion is
j_{ν,1}=ν+a_* ν^{1/3}+O(ν^{−1/3}), a_*=2^{-1/3}|a_1|.
Thus j_{ν,1}²=ν²+2a_*ν^{4/3}+O(ν^{2/3}), uniformly as ν→∞ with fixed index1. Let ν_0=L/(2T). Write
(ν+1)L−T j_{ν,1}² = L²/(4T)−T(ν−ν_0)² −2a_*T ν^{4/3}+L+O_T(ν^{2/3}).
Choosing nearest admissible ν to ν_0 gives at least L²/(4T)−2a_*T ν_0^{4/3}+o(L^{4/3}), as rounding O(1) and linear L are negligible. Conversely any maximizer has ν=O(L), tends to infinity, and ν/ν_0→1 by comparison at scale L² and quadratic deficit; fixed ν cannot maximize. Dropping nonpositive quadratic deficit and using ν/ν_0→1 in Airy term bounds above by L²/(4T)−2a_*T ν_0^{4/3}+o(L^{4/3}). Hence exact F(L). The earlier O(L logL) is o(L^{4/3}), and reversing sign proves stated log C and scaling. No interchange of short-time and detector limits, and no claim of next linear/log correction.

The mechanism supplies a concrete higher-dimensional answer to the source's fourth open question in the rotationally symmetric central model. It also identifies the dominant adverse angular momentum m∼R² log(R/r)/(2T) at exponential scale, with Airy correction arising from first radial boundary confinement. We have not proved an exact worst-state profile or arbitrary geometry extension.

**Source normalization clarification:** the source's displayed initial-state norm normalization with the observation integral is literally inconsistent with its subsequent positive observability law and HUM argument (high frequencies make that literal infimum zero). This companion uses the intended unsquared final-state norm quotient, consistently with the base manuscript. No accepted erratum is claimed.
