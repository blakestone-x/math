# Hierarchical Lorentz mirror: marginal logarithmic conductance and Gaussian CLT in every higher dimension, with prior-aware moments

Internally audited final prior-aware manuscript. Primary original source Raphaël Lefevere and Hal Tasaki, *Hierarchical Lorentz Mirror Model: Normal Transport and a Universal 2/3 Mean–Variance Law*, Phys Rev Lett 137, 237101 (2026), DOI10.1103/mrqx-4nlv, latest arXiv:2602.07988v5 https://arxiv.org/html/2602.07988v5. Eq(2)–(5) exact matching, Eq(9)–(10) Gaussian-closure 2/3 and marginal slope, SM.3.5 Eqs(SM.18–20), SM.5.4–5.5 numerical Gaussianity, Discussion lines143–148 explicitly open rigorous hierarchical marginal and fluctuation phase. Their d≥3 mean order is prior. They also credit earlier field-theoretic and numerical original nonhierarchical d2 scaling in Nahum–Serna–Somoza–Ortuño, source ref27; no novelty claim on physical exponent prediction or nonhierarchical result.

MANDATORY NEWER PRIMARY PRIOR: Raphaël Lefevere and Ignacio Madrid, *Large deviations for the hierarchical Lorentz mirror model*, arXiv:2612.17868v1, https://arxiv.org/html/2612.17868v1, Dec2026. Their Lemma3.2 and Eq(2.3) prove μ_n/q^n→λ>A0−1/[4(q−1)]>0 for every positive even A0, d≥3; Theorem4.5 and Corollaries4.6,4.8 prove size-biased domination, v≤2μ and fourth≤12μ²+8μ (explicitly also apply d2). Their Props7.1–7.2 exactly prove d≥3 all-seed 2/3 law and first additive mean correction, with moment expansion akin to ours. These are rediscoveries/prior-derived here, NOT new. Their discussion §2.2 lines188–194 explicitly leaves Gaussian CLT at q^{n/2} open, and explicitly excludes d2 positivity/growth from their proof. Our two distinct advances are rigorous d2 large-even-seed growth n/12, variance n/18, Gaussian limit, and Gaussian CLT for d≥3 every positive even seed using their prior moments. Standalone fourth bootstrap below is independent proof supporting d2, not a first all-d moment method. No claims for small d2 seed, generic random conductance, higher cumulants, original lattice or apparatus. Classical Azuma, matching combinatorics and W2 contraction standard; Wehr–Woo JSP104 (2001) and Goldstein AAP14 (2004) hierarchical deterministic-map CLTs are contextual prior as credited by Lefevere–Madrid, not same random matching recursion.

Direct live repo exact2602.07988 zero; independent Prior direct WRS13,749 exact and alias Lorentz mirror zero, Diderot330 Lorentz mirror zero. Conventional search explicitly found mandatory LM later preprint; priority remains provisional on the two distinct claims.

## 1. The theorem
Fix d≥2, m=2^{d−1}, R=m/2. Set X_0=A0 a fixed positive even integer. Given 2m independent copies X_i of X_n, let a=Σ_{i=1}^m X_i, b=Σ_{i=m+1}^{2m} X_i; pair a+b distinguishable points in a uniformly random perfect matching, with a points left, b points right. Let X_{n+1} be the number of opposite-side matched pairs. This is exactly source Eq(2)–(3), with zeros allowed. Write μ_n=E X_n, v_n=Var X_n. For d=2 there is a finite threshold A_*(2) such that for every even A0≥A_*(2) all claims below hold. For d≥3 the CLT holds for every positive even A0 by the cited Lefevere–Madrid bounds, and their previously established mean/variance statements are included only as prior context. Our self-contained bootstrap proves the same order bounds when A0≥A_*(m):
1. v_n/μ_n→2/3, and (X_n−μ_n)/√μ_n converges in L²-Wasserstein law to N(0,2/3).
2. For d=2, μ_n/n→1/12, so μ_n∼log L_n/(12 log 2), v_n∼n/18, where L_n=2^n exactly as source.
3. For d≥3 the known Lefevere–Madrid λ=C(A0,m)>0 satisfies μ_n/R^n→λ and μ_n=λ R^n−1/[12(R−1)]+o(1). Our new consequence is (X_n−μ_n)/R^{n/2}→N(0,2λ/3) in W2, precisely their §2.2 open CLT. Their exact mean and variance results are not claimed new.
4. Uniform fourth moment E|X_n−μ_n|^4≤K_m μ_n² for the d2 large-seed and d≥3 large-seed self-contained proof, also follows eventually for all d≥3 seeds from prior bounds. All conclusions valid without numerical pruning. We do not assert optimal d2 threshold.

## 2. Exact conditional matching and fourth noise
For even a,b≥0 put s=a+b, D=a−b. If s=0 set X=F=V=0. Otherwise let F=E(X|a,b), V=Var(X|a,b). Source exact
 F=ab/(s−1),
 V=2ab(a−1)(b−1)/[(s−3)(s−1)²]  (when s≥4; V=0 if s≤2).
If one side empty these are zero. One may derive from indicators of each left vertex paired right: P= b/(s−1); for two distinct left vertices both right P=b(b−1)/[(s−1)(s−3)]. In particular V≤C s uniformly; for s≥4 denominator ≥c s³ and numerator ≤C s⁴. 
Uniform conditional centered fourth moment E[|X−F|^4|a,b]≤C s². Expose uniform matching sequentially: choose least remaining label, reveal its uniformly chosen partner, continue. Conditional on current partial matching, two possible partners yield completion laws coupled through one matching switch (replace edges (u,v),(w,z) by (u,w),(v,z)); this bijection changes cross count at most 2. Thus conditional expectations of final X differ at most 2 between possible next choices. The Doob increments are bounded by 2, with s/2 steps (dummy steps if needed); Azuma gives tails ≤2 exp(−x²/(4s)) up to harmless constant, and integration gives stated fourth bound. Empty case immediate. All constants here absolute.

## 3. Uniform local expansion on moment-controlled inputs
Suppose X≥0 even valued, μ=E X sufficiently large, v=Var X≤K2 μ, E|X−μ|^4≤K4 μ² with K2,K4 fixed positive constants. Set Y_i=X_i−μ, A=a−mμ, B=b−mμ, S=A+B=s−2mμ, D=A−B=a−b. Then E S=E D=0, ES²=ED²=2mv, and E S⁴,E D⁴≤C_m(K4+K2²) μ² by expanding independent centered variables. Hereafter O constants may depend on m,K2,K4. All o terms uniform over the input class as μ→∞.

Write F=s/4+Q, with Q=(s−D²)/[4(s−1)] for s≥2 and Q=0 for s=0. The remainder satisfies E Q²=O(1). Indeed on s≥mμ, |Q|≤C(1+D²/μ), so E Q² bounded by fourth control. On s<mμ, |Q|≤Cs≤C μ because F≤s²/[4(s−1)]≤s/2 for s≥2, and P(s<mμ)≤C μ^{−2} from E S⁴. Thus L² bound. Moreover
 E Q=1/4−v/(4μ)+O(μ^{−1/2}).
To prove: on s≥mμ, s/(s−1)=1+O(μ^{-1}), and
 |1/(s−1)−1/(2mμ)| ≤ C(|S|+1)/μ².
Then E[D²(|S|+1)]≤(ED⁴ ES²)^{1/2}+ED²=O(μ^{3/2}). On s<mμ, E|Q|≤O(μ^{-1}), the missing constant has negligible probability, and E[D²; s<mμ]≤(ED⁴ P(s<mμ))^{1/2}=O(1), so approximating denominator 2mμ costs O(μ^{-1}). Insert ED²=2mv. Consequently, for μ'=E X' (output),
 μ'=R μ+1/4−v/(4μ)+O(μ^{-1/2}).   (M)
Since F=s/4+Q, Var(F)=Var(s)/16+O(√μ)=m v/8+O(√μ), by covariance Cauchy and bounded EQ².
For the conditional variance V, V/μ tends in probability to m/4 uniformly over these moment-controlled inputs: a/μ,b/μ→m by Chebyshev and exact rational formula, whose limiting value at balanced point is m/4. Also V/μ≤C s/μ, and E(s/μ)² uniformly bounded, hence uniform integrability. This gives E V=(m/4)μ+o(μ) uniformly. Law total variance then
 v'= (m/4)μ+(m/8)v+o(μ).    (V)
In particular v'/μ' =1/2+(v/μ)/4+o(1). These exact expansions derive what the source heuristically obtained without any Gaussian hypothesis.

## 4. Preserving the fourth moment: global outlier split
This is the substantive uniform bootstrap; a naive Taylor expansion requires eighth moments and does not close. Define F0(a,b)=ab/(a+b) for a+b>0 and 0 at zero. It is globally 1-Lipschitz in either nonnegative argument (partial derivatives in [0,1]), and |F−F0|≤1/2 because difference ab/[s(s−1)]≤s/[4(s−1)] for s≥2. We prove constants λ_m<R², C_m(K2)<∞ such that, for fixed K4 as μ→∞,
 E|F−Rμ|⁴ ≤ λ_m K4 μ² + C_m(K2) μ² + o_{m,K2,K4}(μ²).     (F4)
The coefficient λ_m may be chosen before K4. Fix η>0 small and use |u+w|^4≤(1+η)|u|^4+C_η |w|^4 (Young). Fix ε>0 small depending on η,m.

On the event G that every |Y_i|≤ε μ, s≥2mμ(1−ε). The expression for Q gives |Q|≤C_m(1+ε Σ_i |Y_i|), since |D|≤Σ |Y_i|≤2m ε μ. Writing F−Rμ=S/4+Q,
 E[|F−Rμ|⁴;G] ≤ (1+η)E(S⁴)/256 + C_{m,η}(1+ε⁴ EΣ|Y_i|⁴).
Here (Σ |Y_i|)^4≤(2m)^3Σ|Y_i|^4 absorbed in constant. Exact independent centered fourth expansion ES⁴=2m E Y⁴+6 binom(2m,2) v². So this contribution is ≤[(1+η)2m/256+C_{m,η}ε⁴] K4 μ²+C_{m,η}K2² μ²+O(1).

On G^c use union bound over outlier events E_i={|Y_i|>εμ}; no need for disjointness or multiple-outlier special case. Replace every other child by μ. If i in left half, compare F0(mμ+Y_i,mμ) to Rμ; mμ+Y_i≥0 and
 F0(mμ+Y_i,mμ)−Rμ=[mμ/(2(2mμ+Y_i))]Y_i,
 whose absolute value ≤|Y_i|/2 (indeed Y_i≥−μ). Same for right. Lipschitz comparision and |F−F0|≤1/2 imply 
 |F−Rμ|≤|Y_i|/2+Σ_{j≠i}|Y_j|+1/2.
On E_i apply Young and independence:
 E[|F−Rμ|⁴;E_i] ≤(1+η) E|Y_i|⁴/16+C_{m,η} P(E_i)(1+Σ_{j≠i} E|Y_j|⁴)
 ≤(1+η)K4 μ²/16+O_{m,η,ε,K4}(1),
since P(E_i)≤K4/(ε⁴ μ²). Summing 2m terms and adding G gives (F4) with λ_m arbitrarily close above 2m/256+2m/16=17m/128. This is strictly below R²=m²/4 for every m≥2. Fix suitable η,ε and λ_m once and for all.

The output deviation is (X'−F)+(F−Rμ)+(Rμ−μ'). By conditional fourth noise estimate and E s²=O_m(μ²+K2 μ), its L4 norm is at most C_m(K2)√μ. The last difference is O(1) by (M) once μ large (constant fixed K2). Minkowski and (F4) give
 ||X'−μ'||_4/√μ ≤ (λ_m K4+C_m(K2)+o(1))^{1/4}+C'_m(K2)+o(1).
Choose K4 sufficiently large (depending only m,K2) so the right side is strictly below R^{1/2} K4^{1/4} for all sufficiently large μ: possible since λ_m<R². Since μ'/μ→R uniformly, output E|X'−μ'|⁴≤K4 μ'^2. This ordering of constants does not use the desired conclusion; K2 fixed first, λ and K4 next, μ threshold last. Thus closes exactly rather than circularly.

## 5. Induction, two-thirds and the precise means
Choose K2=9/10, K4 as above, and μ threshold large enough for all uniform estimates. From (V)/(M), v'/μ'≤1/2+K2/4+o(1)<K2. From (M), μ'≥R μ+(1−K2)/4+O(μ^-1/2)≥Rμ+c for a fixed c>0 once threshold large enough. Thus both moment bounds and μ≥threshold are preserved. Initially X_0=A0 deterministic, v=0, fourth=0, so every even A0 above threshold starts the induction. For m=2, μ_n grows at least linearly hence →∞; for m>2 it grows geometrically. The uniform errors tend to zero. Set r_n=v_n/μ_n; r_{n+1}=1/2+r_n/4+o(1). Iteration of stable scalar contraction gives r_n→2/3. Now (M) gives μ_{n+1}=R μ_n+1/12+o(1). For R=1, Cesàro summation yields μ_n/n→1/12 and v_n/n→1/18. For R>1, set e_n=μ_{n+1}−Rμ_n bounded with e_n→1/12. Then μ_n/R^n=A0+Σ_{j=0}^{n−1}e_j/R^{j+1}→C>0 (all e_j≥c by induction), and
 C R^n−μ_n=Σ_{l≥0} e_{n+l}/R^{l+1}→1/[12(R−1)]
by dominated convergence. This reconstructs the precise d≥3 additive correction already proved by Lefevere–Madrid, while the d2 conclusion is distinct.

## 6. Conditional matching CLT and full output CLT
For d≥3 no seed restriction is needed from here onward. Invoke explicitly Lefevere–Madrid Lemma3.2/Eq(2.3) for μ_n→∞ and μ_{n+1}/μ_n→R, Corollaries4.6,4.8 for all sufficiently large n v_n≤2μ_n, E|X_n−μ_n|^4≤13μ_n² (taking μ_n≥8), and Prop7.1 for variance ratio. These satisfy the local expansion assumptions in §3 with K2=2,K4=13; positivity of drift or the bootstrap in §4 is not needed. The d2 large-seed case follows from §§3–5 self-contained. In both cases the next conditional CLT and W2 smoothing proof apply.
For completeness prove the needed elementary conditional CLT, rather than invoking an unverified source Gaussian closure. As even a,b→∞ with a/b→1, s=a+b, put l0=ab/s (not necessarily even), and σ_s²=2 a² b²/s³. The exact mass K(l|a,b) from source Eq(3), l even, has ratio
 K(l+2)/K(l)=(a−l)(b−l)/[(l+1)(l+2)]
whenever consecutive points are inside the support. This follows by cancelling double factorials and two binomial ratios. For |l−l0|≤M√s fixed M, all arguments of logs are comparable to s, and Taylor gives uniformly
 log[K(l+2)/K(l)] = −[s³/(a²b²)](l−l0)+O_M(1/s),
since replacing (l+1)(l+2) by l² changes log by O(1/s), and second derivative bounded C/s², times central displacement² O(s). At l0, a−l0=a²/s, b−l0=b²/s, so derivative −1/(a−l0)−1/(b−l0)−2/l0=−s³/(a²b²). Summing along step 2 from a nearest even l_* to l (|l_*−l0|≤1), total error O_M(s^-1/2) and central profile
 K(l)/K(l_*) = exp(−(l−l0)²/(2σ_s²)+o_M(1)).
Indeed summing linear slope over arithmetic step2 gives factor 1/4, and σ_s²=2 a² b²/s³. Exact F−l0=O(1) and V/σ_s²→1 by formulas above. Chebyshev hence uniformly tight standardized laws. To normalize, let Z=(l−l0)/σ_s, mesh 2/σ_s, and c_s=K(l_*) σ_s/2. The relative profile gives P(|Z|≤M)=c_s (∫_{−M}^M e^{-x²/2} dx+o(1)). For fixed M, c_s bounded above; for large fixed M tightness and lower bound on probability give positive liminf. Along any subsequence c_s→c, all compact CDF interval masses tend to c times Gaussian integrals; letting M→∞, tightness forces c=1/√(2pi). Thus conditional CLT, uniformly along arbitrary sequences with ratio→1; exact F centering equivalent. Combined with fourth noise estimate, this yields convergence in W2 for variance-normalized noise along these sequences (weak plus second moment or uniform fourth).

Now write Z_n=(X_n−μ_n)/√μ_n and output at generation n+1 using iid Z_{n,i}. Its decomposition:
 Z_{n+1}= a_n Σ_{i=1}^{2m} Z_{n,i}+ E_n + N_n,
 a_n=√(μ_n/μ_{n+1})/4→a=1/√(8m),
 E_n=(Q−E Q)/√μ_{n+1}→0 in L²,
 N_n=(X_{n+1}−F)/√μ_{n+1}.
Conditional on children, E(N_n)=0. With probability tending to one a,b (the counts, not coefficient a_n) satisfy a/μ_n,b/μ_n→m and hence conditional variance V/μ_{n+1}→1/2. The conditional CLT just proved gives conditional noise law weak and W2 to N(0,1/2) in probability, by the sequential characterization: any deterministic sequence of inputs with a/μ_n,b/μ_n→m satisfies it. Explicitly for any subsequence take a further subsequence on which these ratios converge almost surely by Chebyshev and subsequence extraction; apply deterministic conditional result. Conditional fourth bound ≤C s²/μ_{n+1}², whose expectation uniformly bounded; conditional squared W2 distance to N(0,1/2) ≤2(V/μ_{n+1}+1/2), uniformly integrable since V≤Cs and E(s/μ_{n+1})² bounded. Consequently expected conditional squared W2 distance→0.

Use one independent uniform quantile to realize actual conditional X_{n+1} and G_n∼N(0,1/2) in their optimal one-dimensional W2 coupling, G_n independent of all children, with ||N_n−G_n||_2→0. Thus W2 distance between law Z_{n+1} and law a Σ_i Z_{n,i}+G_n tends zero, using E_n L² and |a_n−a|→0 times bounded L² sum. Let G∼N(0,2/3). It is fixed by smoothing map T(ν)=law(a Σ_{i=1}^{2m}U_i+G_n) on centered probability laws, since (2m)a²=1/4 and noise variance1/2. The W2 distance of T(ν),T(ν') for centered laws is ≤1/2 W2(ν,ν'): take independent copies of centered optimal coupling (U,U'), use same independent normal; squared difference expectation a² 2m E|U−U'|² by vanishing cross means. Therefore W2(law Z_{n+1},law G)≤o(1)+1/2 W2(law Z_n,law G), giving convergence. With fourth bound, moments of order <4 also converge; do not claim fourth-moment convergence or rate. This gives the new CLT for all d≥3 positive even seeds and d2 sufficiently large even seeds. For d≥3 multiply by √(μ_n/R^n)→√λ. For d2 multiply by √(μ_n/n)→1/√12 to get (X_n−μ_n)/√n→N(0,1/18) in W2.

## 7. Scope and significance
The genuinely distinct results are exact d2 hierarchical large-seed logarithmic asymptotic, variance law and CLT, and the all-positive-even-seed d≥3 CLT explicitly open in the later Lefevere–Madrid primary preprint. The d2 proof closes rare-event fourth moments without assuming Gaussianity and bootstraps positive drift. The d≥3 CLT uses their prior moment estimates and positive mean coefficient; their precise asymptotics and 2/3 are credited, not a first proof. No claims on third/fourth cumulants, optimal d2 seed threshold, d2 A0=90 numerically, nonhierarchical lattice, generic conductance or apparatus. Two independent mathematical/source audits and final prior-aware rechecks passed; priority remains provisional for distinct claims only.