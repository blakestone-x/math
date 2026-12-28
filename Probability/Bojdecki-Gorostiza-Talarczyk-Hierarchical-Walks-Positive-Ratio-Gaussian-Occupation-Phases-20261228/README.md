# Hierarchical random walks with arbitrary asymptotically geometric distance laws: all positive ratio limits and exact occupation-time fluctuation phases
28 December 2026 UTC. Internally audited resolution of the Gaussian occupation fluctuation extension explicitly proposed by Bojdecki–Gorostiza–Talarczyk (BGT), *Oscillatory Fractional Brownian Motion and Hierarchical Random Walks*, arXiv:1201.5084, §4.4, https://arxiv.org/html/1201.5084 . Two independent cold mathematical/source reviews passed; direct current registry screening found no matching extension. Priority remains provisional; no first-publication, external acceptance or Lean claim.

## 1. Scope, prior, main theorem

BGT §4.4 (HTML lines 937–942) conjectures that a positive limiting ratio r_{j+1}/r_j→a<1 governs the same occupation-time limits as geometric c-random walks, with degree γ=log_{1/a}M−1, and that a=1 gives their transient Brownian limits. Their §§2.1–2.2 Theorems 2.2,2.4,2.6 and Proposition 2.8/Remark 2.9 establish or discuss the nonbranching and binary branching Gaussian cases for r_j=(1−c/M)(c/M)^{j−1}. This manuscript proves the general ratio extension for those Gaussian regimes, and in particular identifies the missing critical normalizers where an asymptotically geometric law does not have exactly geometric tail. The separate §4.5 infinite-variance branching conjectures and §4.3 equilibrium-initial conjecture are not claimed.

Priority screening: exact arXiv 1201.5084 live repository query zero; conventional exact §4.4, title, authors, hierarchical ratio and oscillatory occupation queries find source, related earlier number variance and degree work, not an equivalent extension. Direct WRS archive (13646 papers) exact ID, 'hierarchical random walks', 'oscillatory fractional Brownian' all zero; direct Diderot (330 papers) 'hierarchical' and 'occupation time' zero, direct Luminary (806 papers) 'hierarchical random walks' zero. Prior Dawson–Gorostiza–Wakolbinger (DGW), arXiv:math/0401422, Pot. Anal. 22 (2005) 305–350 DOI10.1007/S11118-004-1327-6, gives general spectral/degree theory; DGW arXiv:math/0005231 gives occupation fluctuations at final time and geometric comparison; BGT arXiv:1011.4763 concerns number variance, discrete spatial scale, and general degree theory, distinct from full occupation-time temporal limits. We credit these and BGT 2012 for kernel/moment methodology, geometric-limit processes and their covariance formulas. The distinct proof is the general tail-ratio extension and exact phase classification incl arbitrary slowly varying critical corrections. Novelty remains provisional.

Let M≥2 integer and Ω_M the direct sum of countably many cyclic groups of order M, with norm |x| largest nonzero coordinate index (origin norm0). The unit-rate continuous-time walk chooses distance j≥1 with probability r_j and uniformly jumps on that sphere. Assume r_j>0 eventually and r_{j+1}/r_j→a∈(0,1]. Define
λ_j=M/(M−1) r_{j+1}+Σ_{k≥j+2}r_k, j=0,1,...,
w_j=(1−1/M)M^(−j), p(t)=P_t(0,0)=Σ_{j≥0}w_j e^(−λ_j t).
Set ν=log M/log(1/a) if a<1 and ν=∞ if a=1. For a<1 and t large select n=n(T) by λ_n T≥1>λ_{n+1}T (λ_j is eventually strictly decreasing). Along any subsequence with θ_T=T λ_n→θ∈[1,1/a], set
K_θ(t)=(1−1/M)Σ_{j∈Z} M^(−j) e^(−θ a^j t), t>0.
Functions U(T)=∫_0^T p(t)dt and W(T)=∫_0^T∫_0^T p(u+v)dudv. Write G as the motion's potential and G² as its twice-composed potential where finite. Put m=Eη, v=Varη, with η the fixed initial i.i.d. nonnegative integer count law, Eη³<∞. For variable Poisson initial intensity write H_T>0. All results centered by their own exact expectation. Test functions have finite support; several functions jointly by Cramér–Wold.

Nonbranching:
* If 0<ν<1, F_T=T M^(−n/2). On every phase-convergent subsequence the occupation field F_T^(-1)∫_0^(Tt)(N_s−EN_s)ds converges jointly for finitely many tests in continuous-path topology on compact time intervals to a centered Gaussian scalar field constant in space (evaluation multiplied by Σφ). Scalar covariance:
C(s,t)=∫_0^s∫_0^t [m K_θ(|u−v|)+(v_initial−m)K_θ(u+v)]dudv, where v_initial=Varη (to distinguish it from the integration variable). This is exactly the BGT ofBm/osfBm/η^H family, in their kernel normalization with parameter H=(2−ν)/2 and b=θ. All positive times T are covered by subsequential phases; geometric subsequences are one choice, not required.
* If ν=1 and Σ w_j/λ_j=∞, use F_T=√(T U(T)). Limiting finite-dimensional field is scalar Brownian covariance 2m(s∧t) times (Σφ)(Σψ).
* If G finite, meaning ν>1 or ν=1 and Σw_j/λ_j<∞, use √T. Limiting f.d.d. Gaussian Brownian field covariance 2m(s∧t)〈φ,Gψ〉. In particular ν=∞ (a=1).
The last two assertions are f.d.d. (like source Proposition 2.8), not path-tightness claims. With trivial m=0 all these fields are zero.

Binary critical branching (each particle rate B>0 replaces by zero or two equiprobably; offspring variance1), Poisson initial intensity H_T; for a fixed η law read H_T=1 and multiply limits by m as specified below.
* If 0<ν<2, F_T=√H_T T^(3/2) M^(−n/2). Assume H_T/(T M^(−n))→∞. This is automatic for fixed positive Poisson intensity when ν>1; when ν=1 it is the sharp sufficient high-density condition here expressed in intrinsic scale (not asserted necessary for a Gaussian limit), and for ν<1 it is the general analog of source high-density condition. On each phase-convergent subsequence the scalar Gaussian limit exists in continuous-path topology on compact time intervals; covariance
B∫_0^s∫_0^t∫_0^(u∧v) K_θ(u+v−2r) dr du dv,
times (Σφ)(Σψ). This is the source osfBm when 1<ν<2, its H=1 limiting variant at ν=1, and its onsfBm when 0<ν<1, with H=(3−ν)/2 and b=θ. For fixed initial law η and T M^(-n)→0, set H_T=1, multiply this covariance by m; no Poisson restriction. Thus the extension also proves the finite-third-moment version of source Remark 2.5.
* If ν=2 and Σ w_j/λ_j²=∞, F_T=√(H_T T W(T)), assume H_T T/W(T)→∞ (automatic at fixed positive intensity). Limiting f.d.d. scalar Brownian covariance B(s∧t)(Σφ)(Σψ); fixed η version multiply by m, H_T=1.
* If G² finite, i.e. ν>2 or ν=2 and Σw_j/λ_j²<∞, F_T=√(H_T T), assume H_T T→∞. Limiting f.d.d. Brownian field covariance (s∧t)〈φ,(2G+B G²)ψ〉, fixed η version multiply by m, H_T=1.
In the critical divergent normals, U(T)~Σ_{j≤n(T)} w_j/λ_j and W(T)~Σ_{j≤n(T)}w_j/λ_j² respectively. These functions are slowly varying in T (with exact summability distinction). In particular at the critical ratios, power-law ratio alone does not always imply √(T log T); a slowly varying factor can even make the potential finite. Full result includes the entire originally stated positive-ratio Gaussian regime with the precise necessary choice of scaling.

## 2. Spectral input and uniform phase kernel

Let E_j be the averaging projection over the ball of radius j (E_0=identity), acting on ℓ² counting measure; the symbol E denotes projection, not expectation here. Balls are finite nested subgroups of size M^j, hence E_j E_k=E_max(j,k). Orthogonal projections D_j=E_j−E_{j+1} resolve identity strongly by E_j→0 strongly (first on δ_0 by norm M^(−j/2), then density). The sphere-i transition is (M E_i−E_{i−1})/(M−1). Acting on range D_j, it is identity for i≤j, scalar −1/(M−1) for i=j+1, zero for i≥j+2. The generator's positive eigenvalue is thus λ_j above. P_t=Σ e^(−λ_j t)D_j, with D_j(0,0)=w_j. More explicitly for y with |y|=k≥1,
p_t(0,y)=−M^(−k)e^(−λ_{k−1}t)+Σ_{j≥k}w_j e^(−λ_j t).
Consequently p_t(0,y)≤p(t) by Cauchy–Schwarz on two half-time kernels, and p_t(0,y)−p(t)=O_y(e^(−δ_y t)) for a fixed y, some δ_y>0 (r has unbounded support). All these formulas are classical general hierarchical spectral facts; direct proof supplied for normalization.

The ratio assumption implies for a<1, Σ_{k≥j+2}r_k/r_{j+1}→a/(1−a) by eventual geometric domination of the sum. Hence λ_{j+1}/λ_j→a. If a=1, tail/r_{j+1}→∞ (any fixed number of successive ratios tend to1); tail has successive ratio1 and hence λ does too. In both cases λ_j decreases eventually since λ_j−λ_{j+1}=(Mr_{j+1}−r_{j+2})/(M−1)>0. Rooth-growth λ_j^(1/j)→a. In particular all powers of the potential are finite when a=1; specifically Σ w_j/λ_j^k converges for each finite k>0 by ratio test. For a<1, Σ w_j/λ_j^k converges if ν>k, diverges if ν<k; ν=k depends on the actual sum (degree alone does not decide boundary). This is the source DGW degree theory.

For a<1 let n=n(T) and θ_T as above. For each fixed u>0 and |y| fixed, on phase-convergent sequences
M^n p_{Tu}(0,y)→K_θ(u).
Proof for y=0: express the sum with shifted indices k=j−n. For k≥0 exponential ≤1 and weights M^(−k) sum. For k<0, choose a_+∈(a,1); eventual λ_{j+1}/λ_j≤a_+, thus λ_{n−d}/λ_n≥C a_+^(−d) for all 0≤d≤n, with a single C>0 incorporating finitely many exceptional indices. Consequently M^d exp(−c a_+^(−d)u) dominates the terms and is summable at fixed u>0. Termwise limit is e^(−θ a^k u). Fixed spatial displacement correction is exponentially small even after M^n factor. The same estimate, summing over the full negative half and splitting where a_+^(−d)u≈1, yields for each S>0
M^n p(Tu)≤C_S (1+u^(−ν_+)), 0<u≤S,
ν_+=log M/log(1/a_+)>ν.
A proof of the geometric split: d up to floor(log(1/u)/log(1/a_+)) sum of M^d≤C u^(−ν_+); remaining d write as this integer plus l≥1, exponential decays e^(−c'a_+^(−l)) and geometric prefactor ≤C u^(−ν_+)M^l, summable. u≥1 trivial. Constants uniform in T large. Also M^n≤C T^ν_+ by λ_n≤C a_+^n. We may choose ν_+<1 for nonbranching long range or ν_+<2 for branching long range, arbitrarily close to ν.

## 3. Exact potential normalizers and Brownian regimes

For k=1,2 define
R_k(T)=Σ w_j[(1−e^(−λ_j T))/λ_j]^k.
Then R_1=U, R_2=W by Tonelli. If ν<k, phase kernel convergence and its integrable singularity on the relevant k-dimensional cube yield R_k(T)≈T^k M^(−n), with positive constants uniform in phase (phase compactness and K continuity). If ν>k (incl ∞), R_k increases to the finite sum. At ν=k, put s_j=w_j/λ_j^k and S_n=Σ_{j≤n}s_j; successive s ratios tend1. For T with n(T)=n,
R_k(T)=S_n+O(s_n),
uniform in its phase. For j>n, the tail term is ≤T^kΣ_{j>n}w_j=O(s_n) since Tλ_n is bounded. For j≤n, the difference to the untruncated sum is ≤k Σ_{j≤n}s_j e^(−Tλ_j). Eventually s_{j+1}/s_j lies between e^(−ε) and e^ε, for arbitrary fixed ε>0, hence s_{n−d}≤C s_n e^(ε d) for all 0≤d≤n, including the finitely many early indices. The superexponential bound in §2 sums this error to O(s_n). If S_n→∞, s_n/S_n→0: each fixed number of preceding terms is asymptotic to s_n, and the number can be arbitrarily large. If S_n converges then s_n→0. In both cases R_k(T)~S_n, and for each t>0, n(Tt)−n(T)=O_t(1) because λ ratios tend a<1. It follows R_k(Tt)/R_k(T)→1. This proves the exact critical formulas, including divergence mechanism and slowly varying property.

Some useful consequences: when R_1 finite, R_2(T)/T→0 by dominated convergence in ∫_0^T∫_0^T p(s+t) dsdt/T =Σ w_j (1−e^−λT)^2/(Tλ_j²)≤Σ w_j/λ_j and pointwise limit zero. If ν=1 and R_1 divergent, R_2/T=O(s_n^(1)) by the ν<2 formula above, where s_n^(1)=w_n/λ_n; divide by R_1~S_n≫s_n. Thus R_2/(T R_1)→0 in all Brownian nonbranching regimes. Also R_1(T)=o(T) since p(t)→0. Whenever R_2→∞, R_1/R_2→0: writing z_j(T)=(1−e^-Tλ_j)/λ_j, split at large fixed index j0 (so 1/λ_j is large beyond j0); for T sufficiently large and j≥j0, z_j(T)≥A with A arbitrarily large (function decreases in λ, λ eventually decreases). Then tail Σw z≤A^-1 Σw z², finite prefix bounded, and send A→∞.

For finite-support φ,ψ the kernel C_{φψ}(t)=〈φ,P_tψ〉 differs from (Σφ)(Σψ)p(t) by a finite linear combination of exponentially decaying terms (fixed displacement). In critical divergent cases these terms are negligible after dividing by R_k, while in finite potential cases their integrals are exactly the spatial G/G² contributions. This proves, for example, ∫_0^∞∫_0^∞ C_{φψ}(u+v)dudv=〈φ,G²ψ〉 whenever R_2 finite, by Tonelli for nonnegative φ,ψ and then linearity.

## 4. Covariances in all regimes

Use m=Eη,v_initial=Varη. For nonbranching i.i.d. initial counts, independence within/between starting sites and motion symmetry give exact field covariance
Cov(N_u(φ), N_v(ψ))=m〈φ,P_|u−v|ψ〉+(v_initial−m)〈φ,P_(u+v)ψ〉.
This is source Eq.(3.15) and its immediate mixed-test extension; no Poisson assumption. For 0<ν<1, after integrating over [0,Ts]×[0,Tt], §2 dominated convergence proves the stated oscillatory covariance.

For transient/critical-divergent Brownian nonbranching, the second term has magnitude ≤C R_2(CT) with C fixed from horizon/φ,ψ; after dividing by T U(T) if U divergent, or T if U finite, it vanishes by §3. The first term consists of the integral of C_{φψ} over the two halves of the rectangle; divide by T and U(T) (if divergent). For U finite, ordinary dominated convergence gives 2m(s∧t)〈φ,Gψ〉; for U divergent critical, each interval integral ∫_0^(T z) C_{φψ} for z fixed >0 is asymptotic to (Σφ)(Σψ)U(T), uniformly bounded by C U(CT), and dominated convergence of the rescaled rectangle slicing yields 2m(s∧t) times the spatial factor. For signed tests use nonnegative decomposition.

Binary branching adds exactly m B∫_0^(u∧v)〈φ,P_(u+v−2r)ψ〉dr to the fixed initial-count covariance. Standard many-to-two identity: at each possible common split time r each ancestor at site z generates the ordered two distinct surviving offspring lineages with factorial offspring mean1 times rate B, and independent motion gives product of descendant mean kernels. Sum over z under constant m and symmetry gives the stated convolution. The nonbranch covariance remains, incorporating initial v_initial. For Poisson intensity H_T, m=v_initial=H_T and only the independent motion and branching terms remain. This is source Eq.(3.23)–(3.25).

For ν<2 the branching term with time change and F²=H_T T³M^−n converges by §2 integrated against the finite triple kernel. Its singularity is integrable: against u,v,r with 0≤r≤u∧v, let x=u−r,y=v−r; near x=y=0 integrate (x+y)^−ν_+, ν_+<2, with r of bounded range. Nonbranch motion and start term vanish: absolute covariances ≤C H_T[T U(CT)+W(CT)] (or fixed constant for fixed η), divided by H_T T W(T) (comparable to F²). Then U/W→0 and W(CT)/W(T)=O(1). For fixed η replace final multiplier by m and the same estimates; if m=0 particles absent.

In critical-divergent/high branching regimes, the branch covariance is exactly
m B∫_0^(Ts∧Tt)∫_0^(Ts−r)∫_0^(Tt−r) C_{φψ}(x+y) dx dy dr.
After r=Tw, for w<min(s,t) the inner rectangle is squeezed between squares of fixed positive multiples of T. When R_2 divergent critical, both square integrals divided by R_2(T) converge to (Σφ)(Σψ) by §3; when finite, both converge to 〈φ,G²ψ〉; domination by the horizon square and integrate over w. The nonbranch part is negligible in the former (U finite since ν=2, W→∞), and gives prior 2G term in latter. Fixed initial fluctuation term W(CT)/F² negligible. This verifies all limiting covariance formulas and constants.

## 5. Gaussian law: Lyapunov bounds

We give uniform absolute third-moment controls to justify Gaussian convergence and the infinite sum over initial sites. Write φ≥0 finite support, use a large enough horizon constant multiplied into T (does not affect orders); absolute values of any fixed linear combination of occupation tests bounded by a constant times single positive φ occupation over entire horizon. For one nonbranching particle starting x, let A_x=∫_0^T φ(Z_x(s))ds. Expanding the ordered times and summing x by invariance gives
Σ_x E A_x³≤6T ||φ||_1³ U(T)²,
since sup P_tφ≤||φ||_1 p(t) and integrate. Independent copies per site, Jensen (sum of k nonnegative variables)^3≤k² Σ of cubes, hence random count η costs only Eη³. Centering costs at most constant by Jensen. Different sites independent. Lyapunov numerator /F³ vanishes: in low regime U≈T M^−n, F³=T³M^−3n/2, ratio O(M^−n/2); critical divergence F³=(T U)^3/2 gives O(√(U/T))→0; finite U F³=T^3/2 suffices. This proves joint Gaussian f.d.d. by Cramér–Wold and the countable-array Lyapunov theorem (finite truncations in each row approximate the full centered variable in L² by the finite variance covariance identities and the nonnegative upper bounds).

Binary branching one ancestor yields occupation A_x with third moment controlled by the four positive genealogical terms of source (3.29)–(3.31). For clarity derive them by differentiating at q=0 the standard Laplace equation
v_q(t)=∫_0^t P_(t−s)[qφ(1−v_q(s))−(B/2)v_q(s)²]ds,
v_q=1−E_x e^−q A_x; population dominated on finite windows by rate-B pure birth Yule, finite third occupation moment, justifies differentiation. The first derivative is G_tφ; negative second derivative is integral of P(2φ G_sφ+B(G_sφ)^2); third derivative equation yields four terms exactly as source: two factors φ, φ followed by squared G term, Gφ times a φ-Gφ term, Gφ times a squared G term. All nonnegative, and replacing truncated G_s by G_T on nonnegative quantities and summing against counting measure removes the outer semigroup. Let g=G_Tφ and K=G_T δ_0 (convolution kernel). Then
Σ_x E A_x³≤C T[U(T)²+U(T)W(T)+W(T)²].
Indeed sup g≤||φ||_1 U; ||g||_2²≤||φ||_1² W by Young; W=||K||². First term Σ φ G_T(φ g)≤C U². Second Σ φ G_T(g²)≤||φ||_1 sup K ||g||²≤C U W. Third Σ g G_T(φ g)=Σ φ g G_T g≤C U W, using sup G_T g≤||K||²_2||φ||_1= W||φ||_1. Fourth Σ g G_T(g²)=Σ g² G_T g≤C W². These bound all source coefficients harmlessly by C depending on B,φ. No dimensional power estimate imported. Since U(T)²≤W(T) by K(0)²≤||K||²_2, and W(T) is bounded below for T≥1, the entire bound is C T W(T)². For fixed η, multiply by Eη³ as above and center; for Poisson intensity H_T, use Poisson independent ancestor characteristic functions directly: centered log characteristic exponent is H_T Σ_x [E e^(iz A_x/F)−1−iz E A_x/F]; quadratic term is the exact second moment integral and the absolute Taylor remainder ≤C H_T Σ E|A_x|³/F³. The compensation is legitimate since total first moment finite for finite T (constant intensity and test finite support), so both expansions use summable quantities. Thus for fixed η, independent-site Lyapunov applies, and for variable Poisson the analogous remainder is at most C√(W(T)/(H_T T)) whenever F²≈H_T T W(T). This tends to zero precisely under the stated sufficient density conditions in each branch regime, by §3. For fixed η low use W(T)/T≈T M^−n→0; at critical ν=2, W(T)/T→0 by §3 and subexponential ratio; high finite immediate. This proves Gaussianity all claimed cases, not just covariance convergence.

## 6. Functional convergence in all oscillatory regimes

Each finite-T integral gives continuous paths a.s. (finite expected time-integrated mass locally, countable particles, no explosion of each finite-window lineage). For nonbranching ν<1, use exact covariance increment on square [s,t]^2 and dominate absolute integrands by p(T|u−v|)+p(T(u+v)). The latter ≤the former since p decreasing and u,v≥0. Normalize and §2 with ν_+<1 gives uniform E|X_T(t)−X_T(s)|²≤C(t−s)^(2−ν_+) on compact horizons. exponent>1, yields tightness via Kolmogorov (zero initial). Joint finite tests by coordinate tightness.

For branching ν<2, take ν_+∈(max(1,ν),2). Normalized branching increment is bounded by C∫_s^t∫_s^t∫_0^(u∧v)(u+v−2r)^−ν_+ dr du dv plus smoother integral; integrating r bounds by C|u−v|^(1−ν_+), yielding C(t−s)^(3−ν_+). For the independent-motion and initial terms, their normalizing kernel is M^n p(Tu)/T on u=|u−v| or u+v, up to fixed factors depending on η. Since p≤1, M^n≤C T^ν_+ from §2, and normalized phase estimate M^n p(Tu)≤C u^−ν_+ on bounded u>0 (adjust constants for large u), we have
(M^n/T)p(Tu)≤C min(T^(ν_+−1),T^−1 u^−ν_+)≤C u^(1−ν_+).
The first branch handles u≤1/T and the second u≥1/T. Again integrating yields C(t−s)^(3−ν_+), exponent>1. This proves tightness for all low branching regimes, including high density and ν=1 endpoint, using only variance. No fourth-moment/functional convergence claimed for finite-potential or divergent-critical Brownian regimes, where source Proposition 2.8 is also just f.d.d.

## 7. Relation to source and exact meaning of critical corrections

The kernel K_θ is the exact geometric lattice spectral sum with exponent ν and rate-phase parameter θ; integrated covariance formulas in §4 are precisely source (3.18)–(3.20) and (3.27), with phase b replaced by θ under our intrinsic λ normalization. These identify the source oscillatory Gaussian processes, including negative-subfractional when ν<1 in branching high-density. We do not claim identical absolute multiplicative constants if one instead kept the source's geometric power normalizer T^((1−γ)/2) or T^((2−γ)/2): general r_j introduces a slowly varying scale correction and T M^−n/2 etc. are the exact intrinsic replacements. For exact geometric r_j, λ_j=b a^j and T=a^(-j), θ=b times a fixed index shift; our norm differs by a fixed multiplicative constant, and the same covariance under its corresponding phase. One may equivalently choose T=1/λ_n directly, θ=1.

At ν=k critical, e.g. choose tails r_j proportional to a^j j^d, so s_j=w_j/λ_j^k≈C j^(−kd). If kd>1 the potential remains finite; if kd=1 divergent normalizer grows like log n; if kd<1 it grows as n^(1−kd). Since n(T)≈log_{1/a}T, the normal fluctuations may involve √(T loglog T) or arbitrary powers of log T, or ordinary √T even at the nominal critical ratio. Thus replacing exactly geometric rate by limiting ratio alone necessitates a genuine boundary distinction. Source §4.4 is answered at the Gaussian level with this correction, not a mere formal substitution into geometric formulas. No assertion that all Gaussian limits hold for density below the proven sufficient bounds, no infinite-variance branching, no full convergence without passing to phases in oscillatory regimes, and no all-rate Brownian functional convergence claimed.

## Equilibrium initial configurations

[Equilibrium-start theorem](Equilibrium-Start.md) resolves source §4.3 and extends to every transient positive-ratio law. Includes critical ν=1 transient random-slope phase, remote-past third moment, low-phase functional and high-phase f.d.d. convergence. Two independent cold reviews passed. No infinite-variance or nontransient equilibrium claim.

## Lean kernel verification

[27 declarations](SpectralProjection-Lean/README.md) verify the actual finite-deviation configuration carrier, coordinate averages, ball and sphere projections, spectral weights and exact finite plus infinite summable-rate generator eigenvalues. Independent replay passed. Classical spectral facts credited; semigroup convergence, equilibrium and stochastic limits remain prose.

## Infinite-variance branching (§4.5)

[Strict-intermediate functional stable theorem](Stable-Intermediate.md) completes the explicit preliminary §4.5 regime with all asymptotically geometric ratios and both homogeneous Poisson and canonical equilibrium starts. [Upper-critical/large stable temporal theorem](Stable-Critical-Large.md) contributes exact summable-vs-divergent Green-power boundary, stable independent increments and both starts. Both passed separate two cold mathematical audits; earlier Euclidean analogues and DGW single-time high case expressly credited. The latter theorem is finite-dimensional only; no jump-process Skorokhod claim or general offspring domain-of-attraction.


## Further stable boundary regime

   [Lower summable persistence boundary](Probability/Bojdecki-Gorostiza-Talarczyk-Hierarchical-Walks-Positive-Ratio-Gaussian-Occupation-Phases-20261228/Stable-Lower-Persistence.md): full C-path convergence, fresh H=1 oscillatory stable and equilibrium stable random slope under exact summability of the lower-tail ratio law; two cold reviews, no divergent-integral claim.


## Further supporting formal verification

   [29 Lean actual finite ultrametric shell counts and Green-power convolution declarations](Probability/Bojdecki-Gorostiza-Talarczyk-Hierarchical-Walks-Positive-Ratio-Gaussian-Occupation-Phases-20261228/GreenShell-Lean/README.md), separately replayed; no infinite stochastic-limit formalization.
