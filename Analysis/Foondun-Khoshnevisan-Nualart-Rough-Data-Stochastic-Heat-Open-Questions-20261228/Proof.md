# Rough-data stochastic heat equations: two literal obstruction answers and a corrected local well-posedness theorem for log-Lipschitz drift and all globally Lipschitz noise

Two independent cold mathematical/source audits passed on the exact frozen proof; no external claim. Source M. Foondun, D. Khoshnevisan, E. Nualart, *On the local well-posedness of randomly forced reaction-diffusion equations with L² initial data and a superlinear reaction term*, PTRF196 (2026) 1897–1931, version of record April13 2026, DOI10.1007/s00440-026-01487-9 https://link.springer.com/article/10.1007/s00440-026-01487-9, arXiv:2510.00214. Source Theorem1.3 gives deterministic short time, continuous solution, weighted t^α sup for every α>1/4 with stretched-exponential moment exp(c M^(2/3)), L² convergence in probability at zero, and uniqueness in stated class. Open Problem1.4 asks whether same theorem holds for L^p initial condition p<2 (suspects p∈(1,2)); Open Problem1.5 asks same theorem for globally Lipschitz σ with sublinear and finally linear growth, without boundedness. As written the unchanged conclusions are false; this is NOT a disproof of qualitative existence. The repaired positive theorem below covers explicit log-Lipschitz drift, arbitrary globally Lipschitz σ, and every 1<p≤2.

Priority: classical Walsh stochastic integration/Picard/BDG, Dirichlet Gaussian kernel bounds, Kolmogorov continuity, and source's time-dependent drift clamp Eq(7.1), weighted-norm and stopping ideas all credited. Source cites Foondun–Khoshnevisan weighted norms and Dalang–Khoshnevisan–Zhang for conditional/global existence and Osgood growth; no claim of first standard SPDE local existence, comparison, PAM intermittency, or lognormal factor. Current direct title/ID/problem searches return source, related FKN arXiv2411.09381 (real line bounded data, regular local Lipschitz and at most linear growth), Chen–Foondun et al Osgood paper (real line bounded+Lp initial), not exact rough-data repair in present source. Live GitHub exact 2510.00214 and DOI yielded no paths. Indexed exact source specialty checks returned no matching answer. Priority provisional.

## 1. Literal OP1.4 and OP1.5 are negative

For any 1<p<2 select a∈(1/2,1/p). Take nonnegative compactly supported f(x)=|x−1/2|^(−a) on |x−1/2|<1/4, with zero elsewhere. Then f∈L^p but not L². Even b=σ=0, Dirichlet heat flow u(t)=G_t f has u(t,1/2)≥c t^(−a/2) as t↓0 by the local lower Gaussian kernel on |y−1/2|≤√t. Choose α∈(1/4,a/2). Then t^α||u(t)||∞→∞ instead of zero; the L² initial difference is infinite for every positive t because u(t) smooth bounded but f∉L². This is a direct negative to transferring unchanged Theorem1.3. The natural replacement is α>1/(2p) and L^p trace.

For OP1.5 choose b=0, σ(z)=z (globally Lipschitz), nonzero nonnegative smooth compactly supported initial f, Dirichlet heat equation on [0,1]. Its globally well-posed parabolic Anderson model is classical; fix t>0 and interior x. Decompose cylindrical white noise as spatial-constant orthonormal mode B and independent orthogonal residual white-in-time Gaussian field W_perp. The stochastic exponential E_t=exp(B_t−t/2) solves dE_t=E_t dB_t. Let v solve the same linear equation driven by W_perp; standard Walsh Picard applies since covariance is orthogonal projection and decreases L² integrand norm. Product Itô (or weak form, stochastic product with zero cross variation by independence) shows u(t,x)=E_t v(t,x). Uniqueness of linear globally Lipschitz mild solutions justifies this identity. v is independent of B, E v(t,x)=G_t f(x)>0 since centered stochastic integral and standard finite second moments. Hence P(|v(t,x)|≥c)>0 for some c>0. Conditional on that event, every E exp(λ|u(t,x)|^r) with λ,r>0 is infinite because B_t is nondegenerate centered normal: integral exp(λ c^r exp(r(B_t−t/2))) diverges. This proves failure of any positive-power exponential moment, and hence the source weighted-sup exp(2/3) assertion for every deterministic positive t0. Not a qualitative existence failure. This is an elementary prior-derived intermittency obstruction to the literal question, not a claim of first discovery of PAM tails.

## 2. Corrected positive theorem

Let 1<p0≤2, f∈L^{p0}(0,1), κ=1/(2p0)<1/2. Assume b locally Lipschitz with quantitative condition Lip(b;[−R,R])≤C(1+log_+ R) for R≥1, and σ arbitrary globally Lipschitz (possibly unbounded). Consider u_t=(1/2)u_xx+b(u)+σ(u) dot W, zero Dirichlet. There is a deterministic T>0 and predictable random-field solution on (0,T]×[0,1], continuous there almost surely, such that for every α>κ,

E[(sup_{0<t≤T}t^α ||u(t)||∞)^m]<∞ for every finite m>0,
lim_{t↓0}t^α||u(t)||∞=0 a.s.,
||u(t)−f||_{L^{p0}}→0 in probability.

It is pathwise unique among predictable continuous mild solutions on same noise with sup_{0<t≤T}t^α||u(t)||∞ finite a.s. for some α∈(κ,1/2). No unrestricted uniqueness for a class with only exponent α≥1/2, no exponential moment for general σ, and no assertion for arbitrary local Lipschitz drift without quantitative Lip control. This is a sufficient repaired version of both source directions simultaneously. T can be chosen depending on b,σ,p0 and clamp exponent, not on moment order.

### Step A: time-dependent clamps and two uniform weighted Picard bounds

Fix κ<α0<1/2, N≥e, t∈(0,1], b_N(t,z)=b(clamp(z;−N t^(−α0),N t^(−α0))). Then Lip_z b_N≤C_b(1+logN+|log t|) and b_N(t,0)=b(0). Extend beyond t=1 by same bounded spatial clamp at N, though we need only t≤1. For fixed moment m≥2 choose β_N=C_*(1+logN+m²), with constant C_* independent of N,m (may depend on κ,b,σ). Consider weighted norm

M_{m,a,β}(v)=sup_{0<t≤1,x} t^a e^(−βt)||v(t,x)||_{L^m(Ω)}.

For pointwise field take a=κ. Initial heat smoothing ||G_t f||∞≤C t^(−κ)||f||_{p0}. Uniform Lipschitz convolution contraction estimates:

drift coefficient ≤ C_a(1+logN+log(β+e))/β;
noise coefficient ≤ C_a sqrt(m) β^(−1/4).

Here drift estimate follows by bounding t^a ∫_0^t e^(−β(t−s)) s^(−a)(1+logN+|log s|)ds. For t≤1/β, substitute s=tu, get ≤C_a t(1+logN+|log t|), ≤C(1+logN+logβ)/β. For t>1/β, split s≤t/2 (exponential e^−βt/2 controls t times 1+|log t|) and s≥t/2 (t/s bounded and |log s|≤log(2β)); yields same bound. Noise estimate uses BDG with factor sqrt(m) and ∫G_{t−s}²dy≤C(t−s)^−1/2; key integral t^(2a)∫_0^t e^(−2β(t−s)) s^(−2a)(t−s)^−1/2 ds≤C_a β^−1/2. For t≤1/β Beta integral finite because a<1/2; for t>1/β split s≤t/2 then exponential tail and s≥t/2 then Laplace integral. Choose C_* large enough to make sum coefficients <1/2 uniformly (log(β+e)/β tends small on β≥C_*; (logN)/β≤1/C_* and sqrt(m)β^-1/4≤C_*^-1/4). Additive drift/noise values at zero controlled by these same integrals. Standard Banach fixed point for predictable random fields with weighted L^m uniform norm yields unique truncated mild solution, for each m (consistent across m via uniqueness in m=2). Thus

||u_N(t,x)||_m ≤ C_{m,κ,f} t^(−κ)e^{β_N t},                 (A)

where constant independent of N. Picard approximants also satisfy simultaneous energy estimate in H=L²(0,1). Set a_e=κ−1/4∈[0,1/4). Initial ||G_t f||₂≤C t^(−a_e)||f||_{p0}. In norm sup_t t^{a_e}e^(−βt)(E||v(t)||₂²)^(1/2) the same drift contraction holds by L² semigroup contraction. For noise Itô plus integration in x gives (E||∫G σ dW||₂²)≤C∫(t−s)^−1/2 E||σ(v(s))||₂²ds, since ∫G_{t−s}(x,y)^2 dx≤C(t−s)^−1/2. Same Beta/Laplace estimate with a_e applies. Thus the same Picard sequence converges also in this norm (enlarge C_* to cover a_e). Convergence identifies solutions since both give local spacetime L² for times bounded away from zero. Hence each N has

(E||u_N(t)||₂²)^(1/2) ≤ C t^(−a_e)e^{β_N t}.              (B)

β_N can here be chosen with moment m=2, which suffices. No uniform bound independent of N without damping asserted.

### Step B: weighted supremum via dyadic parabolic increment estimates

Fix α>κ and choose 0<θ<min(1/2,2(α−κ)). Moment m large so m θ/2>2. We derive uniform bound

||sup_{0<t≤T} t^α ||u_N(t)||∞||_m
≤ C_{m,α,f} (1+logN) exp[β_N T]                            (C)

for any 0<T≤1, with constants independent N and T. Use Dirichlet 1D heat kernel bounds for q=1,2:
||G_u(x,·)||_q ≤ C u^{−(1−1/q)/2},
||G_u(x,·)−G_u(x',·)||_q ≤ C u^{−(1−1/q)/2} min(1,|x−x'|/√u),
||G_{u+δ}(x,·)−G_u(x,·)||_q ≤ C u^{−(1−1/q)/2} min(1,δ/u),
from Gaussian image sums and first spatial/time derivatives, valid u,u+δ≤2. Their interpolated forms replace min by z^θ or z^{θ/2}. For initial heat term use q=p0/(p0−1) with same derivative bounds (including q>2, follows from image Gaussian); on t∈[a,2a] initial spatial increment ≤C a^(−κ)(|x−x'|/√a)^θ, temporal ≤C a^(−κ)(δ/a)^(θ/2).

For stochastic term spatial increment with h=|x−x'|, BDG and (A) give squared L^m bound
C_m e^{2β_NT} h^{2θ}∫_0^t (t−s)^(−1/2−θ) s^(−2κ)ds
= C_m e^{2β_NT} h^{2θ} t^(1/2−θ−2κ),
finite because θ<1/2, κ<1/2. Its square root is bounded on t∈[a,2a] by C_m e^{β_NT} a^(1/4−κ)(h/√a)^θ. Temporal increment δ≤a: old integral using time bound δ^{θ/2} u^−θ/2 has same Beta bound with δ^θ replacing h^{2θ}. New integral s∈[t,t+δ] has squared bound C e^{2β_NT} a^−2κ δ^1/2, hence root ≤C e^{β_NT} a^(1/4−κ)(δ/a)^1/4≤C e^{β_NT} a^(1/4−κ)(δ/a)^(θ/2). These apply within t,t'≤T. For deterministic drift, |b_N(s,u_N)| in L^m ≤C(1+logN+|log s|)(1+s^−κ e^{β_N s}). Minkowski and L¹ kernel differences give spatial increment ≤C_m e^{β_NT}(1+logN+|log a|)a^(1−κ)(h/√a)^θ (log-integrable Beta kernel); old temporal similar with (δ/a)^(θ/2), new temporal ≤C e^{β_NT}(1+logN+|log a|)a^(1−κ)(δ/a). Because a≤1, a|log a| bounded, all parts combined obey on dyadic [a,2a]∩(0,T], with rescaled time z=t/a,

||u_N(az,x)−u_N(az',x')||_m
≤ C e^{β_N T}(1+logN)a^(−κ−θ/2) (|z−z'|^{θ/2}+|x−x'|^θ).

The base value at a fixed point likewise by (A). Dyadic-grid moment chaining on a 2-dimensional unit box gives sup L^m norm bounded by same prefactor: at resolution 2^−j there are O(2^{2j}) neighbor increments of norm ≤C 2^{−j θ/2}; max L^m ≤C 2^{2j/m}2^{−j θ/2}, summable because m θ/2>2. This yields continuous modification and explicit moment bound, not just a vague Kolmogorov constant. For truncated dyadic interval extend grid by rescaling the shorter time interval, preserving same estimates. Multiply by (2a)^α and sum over all dyadic shells with a=T2^(−j−1), j≥0; geometric sum finite because α−κ−θ/2>0. This proves (C).

### Step C: patch the stopped clamps, choose deterministic time, all moments

Define τ_N=inf{0<t≤1:t^α0 ||u_N(t)||∞≥N} (∞ if absent). Each u_N has t^α0 sup finite and t^α0||u_N||∞→0 a.s. using (C) with any exponent α'∈(κ,α0), and positive-time continuity. Thus τ_N>0. Clamped solutions for N<N' agree up to min(τ_N,τ_N'). For clarity let τ=min and form stopped forcing difference D via integrating 1_{s<τ} times differences of b_N,b_N' and σ up to time t (not stopping t inside kernels). For t<τ D(t,x)=u_N−u_N'; for s<τ both values in ±N s^−α0 range, original b Lipschitz there ≤C(1+log N'+|log s|), σ globally Lip. Hence weighted M_{2,κ,β} contraction estimates from StepA applied to D with integrands 1_{s<τ}D(s) yield D≡0; integrability follows from truncated moments. Continuity gives equality through min endpoint, and if τ_N'<τ_N then common weighted size would equal N'>N contradicting no N exit. Hence τ_N nondecreasing and paths patch.

Choose deterministic T∈(0,1) with C_*T<1/4, independent of m. Estimate (C) at exponent α0 gives for every sufficiently large fixed m
P(τ_N≤T) ≤ N^−m C_m (1+log N)^m exp(m β_N T) ≤C'_m (1+logN)^m N^(−3m/4).
Constants depend m but not N. Thus τ_N>T eventually almost surely and patched u solves original on [0,T] in mild sense, with continuous paths for t>0. For any α>κ, taking N=ceil R and combining P(τ_N≤T) plus Markov bound for truncated weighted α supremum at R yields
P(sup_{0<t≤T} t^α||u(t)||∞>R) ≤ C_{m,α}(1+log R)^m R^(−3m/4)
for large R and every sufficiently large finite m. So all positive moments finite. Smaller exponent α' gives a.s. limit zero at all α>κ (countable rational choices suffice).

For initial trace, fix N and use (B) plus L² drift convolution contraction and integrated Itô. The drift perturbation relative to G_t f has L²(Ω×space) norm O_N(t^(1−a_e)(1+|log t|)), noise O_N(t^(1/4−a_e)), both →0. Since p0≤2, L^{p0} norm bounded by L² on [0,1], and deterministic G_t f→f in L^{p0}. Thus u_N→f in L^{p0} probability. P(τ_N≤T)→0 and agreement yield same for u. Pathwise uniqueness among mild solutions with sup t^α finite for some α<1/2 follows by choosing a common larger exponent α0'<1/2 and stopping both at thresholds N. The stopped forcing difference has weighted moment bound with exponent α0' (before τ all fields bounded N t^−α0'), drift/time-log and noise same contractions imply equality; send N→∞. If exponents random, countable choices of deterministic larger rationals and localized thresholds suffice (one can formulate uniqueness for deterministic α, then take countable union). This establishes all claimed repaired properties.

## 3. Exact source limitation and unresolved scope

The source Assumption1.1 requires only local Lipschitz b and growth O(|z|log|z|), not the stronger quantitative Lip bound used above. Its accessible arXiv v1 Step2 (after Eq7.9) invokes Theorem6.3 for b_N(t,z) from arbitrary b via the clamp Eq7.1. Theorem6.3 explicitly requires Assumption6.1(1), Lip(b_N(t))≤K+L log_+(1/t), which does NOT follow from value-growth O(|z|log|z|). For example b(z)=z sin(e^{z²}) is smooth locally Lipschitz and at most linear in |z|, but derivatives grow faster than log and violate the required time-Lip condition near zero (take z large with cos(e^{z²})=1). This identifies a missing justification in the literal Step2 if no separate argument supplies existence of those clamps. It is NOT a counterexample to their qualitative theorem, nor proof that no repair exists. The present theorem explicitly assumes quantitative log-Lipschitz to avoid this gap. General arbitrary locally Lipschitz drift well-posedness and broad uniqueness classes remain outside this proof.

The source's more precise bounded-noise stretched moment is not claimed here, and is impossible for all Lipschitz noise by §1. Global continuation for appropriate bounded-time states has substantial prior DKZ; this candidate asserts only the deterministic local rough-data theorem. No empirical, hardware, or application performance assertion. Both cold audits verified constants, weighted integral bounds, dyadic sup, stopping consistency and literal arXiv v1 source question.
