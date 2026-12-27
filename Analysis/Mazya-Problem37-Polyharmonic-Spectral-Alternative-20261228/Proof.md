# Maz’ya Problem 37: positive answer in all orders and dimensions, with arbitrary-domain fractional and anisotropic extensions

Candidate for independent mathematical and prior audit. No public edits. The result concerns the nonnegative form realization of the indicated differential expression, which is the natural interpretation for a locally integrable nonnegative potential; not an assertion about arbitrary boundary conditions or arbitrary nonform selfadjoint extensions.

## 1. Exact source and prior

V. Maz’ya, "Seventy Five (Thousand) Unsolved Problems in Analysis and Partial Differential Equations", IEOT 90:25 (2018), DOI 10.1007/s00020-018-2460-8, author PDF https://users.mai.liu.se/vlama82/pdf/Problems2018l_0312.pdf §5.16 p20, final journal https://link.springer.com/content/pdf/10.1007%2Fs00020-018-2460-8.pdf#page=21, published Problem 37. The source asks whether for selfadjoint realization L of (−Δ)^m+q on L²(R^n), q locally integrable nonnegative, m>1 and 2m≤n, either σ_ess(L)=[0,∞) or 0∉σ(L). It explicitly credits Putnam for n=m=1, Glazman for m=1 all dimensions, Yafaev for 2m>n.

MANDATORY precise mechanism prior: V. Maz’ya's author-hosted survey https://users.mai.liu.se/vlama82/pdf/simon4a.pdf §19 Lemma19.1 p27 directly attributes the m=1 result to Glazman and gives the phase-modulation Weyl-sequence proof: taking uν=φν exp(i sqrt(α−Λ) Σx_k) on arbitrary domain, if bottom of essential spectrum Λ=0 then modulation makes every positive α essential. Thus phase modulation is classical and NOT claimed new. The present extension uses the weaker **form-dual Weyl criterion** rather than operator-norm control of high-order derivatives; it removes m/n restrictions even for arbitrarily singular nonnegative locally integrable potentials. Standard spectral theorem, quadratic-form representation and Weyl criteria credited. Source-cited Yafaev high-order regime attributed, full original historical papers not retrieved. Direct exact Problem37/title and spectral alternative/polyharmonic searches, including WRS/Hexagon/LeftToSolve/AIProofWatch indexing, returned source, Glazman survey and generic spectral literature, no exact low-dimension-restriction removal. Live repo search at main observed code results ref 277e83b209c36e1c4ccda6b5a26f34257339090f: 'polyharmonic spectral alternative', 'Mazya Problem37', 'perturbed polyharmonic' returned zero; 'Mazya spectral alternative' only unrelated terms in daily highlights. Priority provisional, particularly historical Yafaev full text.

## 2. General theorem

Let Ω⊂R^n be any nonempty open set. Let p:R^n→[0,∞) be continuous with:
(a) p(0)=0 and for each ε>0, inf_{|ξ|≥ε} p(ξ)>0;
(b) for every a∈R^n there is C_a<∞ such that 1+p(ξ+a)≤C_a(1+p(ξ)) for all ξ;
(c) p has at most polynomial growth, ensuring C_c∞ tests lie in the kinetic form domain.

Let q≥0 be locally integrable on Ω. Define the densely defined nonnegative quadratic form on C_c∞(Ω), using zero extensions to R^n and unitary Fourier normalization,
  Q[u]=∫_{R^n} p(ξ)|û(ξ)|²dξ +∫_Ω q(x)|u(x)|²dx.
Let L be the selfadjoint operator of its closure (Dirichlet/Friedrichs form realization). The form is closable: it is the restriction of the closed sum kinetic form on zero-extended L² and multiplication-by-q form, since first term is a closed Fourier multiplier form on R^n and zero extension is isometry onto a closed subspace, second is closed; the sum is closed in intersection graph norm. Density of C_c∞ follows from open Ω, and local integrability ensures finite potential integrals. We do not need to identify closure with the entire intersection domain; all estimates below extend to the closure directly.

Then
  0∈σ(L) ⇒ p(R^n)⊂σ_ess(L).
If p is unbounded, continuity and connectedness imply p(R^n)=[0,∞), so the source spectral alternative holds exactly. Examples: p(ξ)=|ξ|^{2s} for EVERY real s>0, including all positive integer m, in every n≥1; arbitrary continuous nonnegative coercive homogeneous elliptic symbols with positive homogeneous degree (e.g. positive elliptic homogeneous polynomials), satisfying (a),(b),(c). The result also applies to anisotropic sums p(ξ)=Σ_i c_i |ξ_i|^{α_i}, all positive α_i,c_i. More generally bounded p satisfying these hypotheses yields inclusion of the closure of its range in σ_ess(L); potential may add spectrum outside free band, not an equality claim.

## 3. Form-dual essential-spectrum criterion (self-contained)

Let L≥0 selfadjoint, Q its closed form with D(Q)=D((L+1)^{1/2}), norm ||v||_Q²=Q[v]+||v||². Suppose v_j∈D(Q), ||v_j||=1, v_j⇀0 weakly in Hilbert space, and for a real λ≥0,
  sup_{||w||_Q≤1}|Q(v_j,w)−λ⟨v_j,w⟩|→0.      (1)

Then λ∈σ_ess(L). Indeed spectral calculus and Riesz representation show that the squared dual norm in (1) is
  ∫_{[0,∞)} (s−λ)²/(1+s) d⟨E_L(s)v_j,v_j⟩.
For every ε>0 the factor (s−λ)²/(1+s) has strictly positive inf on nonnegative s with |s−λ|≥ε (continuous away zero and tends∞ as s→∞). Thus ||E_L((λ−ε,λ+ε))v_j||²→1. If λ were outside essential spectrum, some such interval projection would have finite rank (possibly zero), whose norm on weakly-null v_j tends zero. Contradiction. This proves criterion without any operator-domain requirement on v_j; no uncontrolled derivatives of order 2m−1 needed.

For clarity on Riesz formula, write w=(L+1)^−1/2 z; ||w||_Q=||z||. On spectral calculus the functional equals inner product of (L−λ)(L+1)^−1/2 v_j with z, where this operator is defined on D(Q) because its symbol grows at most like sqrt(1+s). Supremum over unit z proves exact identity.

## 4. Bottom-zero sequence and Fourier concentration

Assume 0∈σ(L). Nonnegativity gives infσ=0, so by spectral theorem/Rayleigh principle choose u_j∈D(Q) normalized with E_j=Q[u_j]→0. We may, if desired, choose u_j in C_c∞(Ω) by form-density approximation and renormalization. In either case both integral terms individually tend zero. In particular for each ε>0,
  ∫_{|ξ|≥ε}|û_j(ξ)|² ≤ E_j / inf_{|ξ|≥ε} p(ξ) →0.       (2)

These u_j are weakly null in L²(Ω): for any f∈L²(Ω) its zero-extension Fourier fhat has L² mass on |ξ|<ε tending to zero as ε↓0. Split inner product inside and outside this ball, Cauchy–Schwarz, (2), then ε→0. This holds even on disconnected or irregular Ω and avoids any assumption about geometric escaping supports. It also proves 0 cannot be a finite-multiplicity isolated eigenvalue in this setting.

Fix a∈R^n and λ=p(a). Define v_j(x)=exp(i a·x)u_j(x) on Ω. Norm1, weak null because unitary multiplication, and v_j∈D(Q). Indeed phase preserves smooth compact support and q-integral, and (b) bounds shifted kinetic norm by constant times original form norm; apply to closure if needed. Fourier transform shifts as vhat_j(ξ+a)=û_j(ξ). For w∈D(Q) with ||w||_Q≤1, the exact kinetic residual is
  ∫ [p(ξ+a)−p(a)] û_j(ξ) conjugate(ŵ(ξ+a)) dξ.
By weighted Cauchy–Schwarz its absolute value is bounded by
  [∫ F_a(ξ)|û_j(ξ)|²dξ]^{1/2},
where F_a(ξ)=|p(ξ+a)−p(a)|²/[1+p(ξ+a)], because the other squared factor is ∫(1+p(ξ+a))|ŵ(ξ+a)|²≤||w||_Q²≤1. Potential term ∫q v_j conjugate(w) bounded by E_j^{1/2}, since |v_j|=|u_j| and ∫q|w|²≤1.

Now F_a continuous, F_a(0)=0, nonnegative, and F_a(ξ)≤C'(1+p(ξ)) by (b): for t≥0, |t−λ|²/(1+t)≤2(1+λ²)(1+t), then translation bound. Therefore for any ε>0,
  ∫ F_a |û_j|² ≤ sup_{|ξ|≤ε}F_a(ξ) + C'∫_{|ξ|>ε}(1+p(ξ))|û_j|².
The last term tends zero by (2) and ∫p|û_j|²≤E_j. Taking limsup and then ε↓0 proves integral→0. Adding potential bound gives (1) at λ=p(a). The essential-spectrum conclusion follows from Section3 for every a. Since σ(L)≥0, if range p contains every nonnegative value, σ_ess(L)=[0,∞) and indeed σ(L)=[0,∞). This proves Maz’ya Problem37 affirmatively for source natural nonnegative form and much wider class.

## 5. Quantitative residual for fractional Laplacian

For p(ξ)=|ξ|^{2s}, s>0, (a) obvious and (b) follows from |ξ+a|≤|ξ|+|a| and (r+t)^{2s}≤2^{max(2s−1,0)}(r^{2s}+t^{2s}). Suppose λ=|a|^{2s}>0. On |ξ|≤min(1,|a|/2), F_a(ξ)≤C_{s,a}|ξ|² by finite derivative of p away from origin; on complement F_a≤C_{s,a}|ξ|^{2s}. If 0<s≤1 then |ξ|²≤|ξ|^{2s} for small |ξ|, so dual kinetic residual ≤C E_j^{1/2}. If s>1 then Hölder and ||u_j||=1 give ∫ |ξ|²|û_j|²≤(∫|ξ|^{2s}|û_j|²)^{1/s}≤E_j^{1/s}; hence total form-dual residual O_{s,a}(E_j^{1/(2s)}+E_j^{1/2}). λ=0 itself follows trivially from form Cauchy–Schwarz Q[u_j]→0 and weak null. These explicit bounds emphasize why high derivative operator Weyl estimates are unnecessary, including critical 2m=n.

## 6. Scope

For integer m and Ω=R^n, the form is the customary energy form for (−Δ)^m+q. For arbitrary open Ω, Dirichlet form here is specifically closure on C_c∞ with zero-extension Fourier energy, not a claim about unrelated fractional spectral Laplacian or every boundary realization. No q regularity or decay beyond nonnegative local integrability, no analytic ground state, no dimension restriction. Potential can grow, oscillate or vanish on arbitrary sets; assertion only conditional on bottom0, and does not characterize when bottom0 occurs (separate capacitary questions). No absolute-continuity or multiplicity claim beyond essential spectrum. General multiplier result and high-order form argument are distinct from credited classical Glazman modulation m=1. Independent review and historical prior checks required before release.