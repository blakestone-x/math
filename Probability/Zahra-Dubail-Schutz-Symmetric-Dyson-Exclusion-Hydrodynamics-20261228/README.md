# Symmetric Dyson exclusion: rigorous arbitrary-profile periodic Euler hydrodynamic limit, microscopic current and activity via exact characteristic-product residues

Internally audited resolution of the arbitrary-profile periodic weak hydrodynamic question of Ali Zahra, Jérôme Dubail and Gunter M. Schütz, *Emergent Hydrodynamics in an Exclusion Process with Long-Range Interactions*, arXiv:2508.09879v2 (31 March 2026; latest unversioned abstract still conjectures), https://arxiv.org/abs/2508.09879 and https://arxiv.org/pdf/2508.09879v2, SciPost Phys. 20, 141 (2026), DOI10.21468/SciPostPhys.20.5.141. The source's Eq(4) is the lattice rate, Eq(27) the conjectured nonlocal current, Eq(28) Hilbert transform, Eqs(36),(38) conjectured activity, Eqs(39),(43),(45) equivalent complex Hopf equations. The published SciPost page returned an automated-traffic protection page; no bypass, latest author arXiv directly used. This is a rigorous microscopic-to-macroscopic theorem in the source's finite periodic geometry with L sites and macroscopic position k/L, time Lt, every filling and every convergent initial empirical profile (including fully occupied and empty regions). It does not claim pointwise local occupation convergence or microscopic local equilibration.

Prior: source itself explicitly credits Abanov (2006, *Hydrodynamics of correlated systems*, pp. 139–161; cited in §3.3 of the latest version) for identical imaginary-time complex Hopf PDE of lattice free fermions in XX chain and [14–16] for SDEP model, [49–52] for continuous Dyson gas hydrodynamics; §3.1 conjecture derived via local stationarity. We do not claim novelty of the Hopf PDE, its equivalence, or free fermion Doob transform. New mechanism is exact finite configuration residue generator closure and uniform microscopic law of large numbers, bypassing local equilibrium entirely; extension to all measurable initial profiles and weak current/activity measures. Current conventional searches exact title, model and proof terms found source, Dec9 2026 Augsburg talk and unrelated exclusion hydrodynamics, no exact proof. Direct GitHub user repo exact 2508.09879 and broad Dyson exclusion/Zahra Dubail Schutz SDEP returned zero; source ID in SauersML/group-approximation and MColbrook/AIM zero. Indexed specialty searches WRS, LTS, Hexagon, certXiv, AI Proof Watch, TrueTuring found no matching proof. Direct Project Diderot UI (325 papers) searches Dyson exclusion, Zahra, Dubail, 2508.09879 had no matches. Priority provisional.

**Substantial later prior, same authors.** Ali Zahra, Jérôme Dubail and Gunter M. Schütz, [Exact Results for the Symmetric Dyson Exclusion Process](https://arxiv.org/abs/2607.28807), arXiv:2607.28807v1 (July 30, 2026), §4 derives the deterministic-start finite/infinite determinantal interpolation kernel; Theorem 5.3 gives real-line power-moment polynomials, Lemma 5.4 and Theorem 5.5 use shifted Lagrange interpolation and determine configuration-independent infinite-line jump rates and moments. Theorem 6.2 proves the single densely packed infinite-line block's pointwise expected Euler density in the liquid region, agreeing with the conjectured PDE; §7 explicitly leaves arbitrary initial hydrodynamics and fluctuations for further work. This is substantial overlapping and earlier progress, not a first microscopic verification claim. The present theorem concerns arbitrary finite-ring initial empirical profiles and their stochastic weak path limit, together with current/activity, using multiplicative Laurent residues closely related to the earlier interpolation algebra. No claim of a new finite-ring determinantal kernel or first local profile result.

## 1. Precise statements

Fix w>0, length L≥3, N_L≤L, q=exp(2πi/L), and run the exact source SDEP on subsets of N_L sites of Z/LZ. Particle i at k_i has allowed ± neighbor jumps with rates

 r_i^±(k)= (w/2) ∏_{j≠i} sin(π(k_i±1−k_j)/L)/sin(π(k_i−k_j)/L),

where occupied targets give zero and the ratio has its positive continuous orientation for a one-step move including periodic wrap. Define μ_L(t)=L^-1 Σ_i δ_{k_i(Lt)/L} on T=R/Z. Assume initial μ_L(0)→ρ_0(x)dx weakly in probability for a deterministic profile 0≤ρ_0≤1 a.e. (any such limit is automatically of this type), and N_L/L→a=∫ρ_0. No initial mixing, independence, or smoothness assumption. Then for each finite T_0, μ_L converges uniformly over t∈[0,T_0] in probability in the weak measure metric to deterministic continuous measure path ρ_t dx. Here 0≤ρ_t≤1 a.e., ∫ρ_t=a.

For t>0 let H be periodic Hilbert transform H exp(2πimx)=−i sgn(m)exp(2πimx). The limit satisfies, distributionally including initial data,

 ∂_tρ + ∂_x j=0,    j=(w/π) sin(πρ) sinh(πHρ).

The weak activity law is A=(w/π)sin(πρ) cosh(πHρ). Both belong to L∞(T) for every t>0 with O_w(1+t^-1/2) bounds, and are integrable in time down to zero. At a=0 or1 the solution constant, and j=A=0. In particular Eq(27) of the source holds as exact empirical hydrodynamic PDE, not just heuristic. The limiting path uniquely characterized in its analytic-transform class below, no claim of uniqueness among arbitrary formal distributional solutions which might have singular transform boundary defects.

For each microscopic bond b→b+1 let current J_b=rate of right jump across b minus rate of left jump across b, and activity A_b=sum. Then macroscopic instantaneous rate measures J_L(t)=L^-1Σ_b J_b(k(Lt)) δ_{b/L} and A_L similarly converge weakly in probability, uniformly on every compact time range [δ,T_0] with δ>0, to j_t dx and A_t dx. At t=0 they also have weak deterministic limits from the analytic Fourier coefficients; those may be singular, and no ordinary density at t=0 is asserted. These measures are conditional rates from instantaneous states, not individual raw occupation at a specified site. Realized signed jump and total jump empirical currents integrated in macroscopic time have the corresponding deterministic weak limits as well, when each jump is given mass L^-2 (details §5).

## 2. Exact finite independent-of-configuration formulas

Set z_i=q^{k_i}; for ε=±1 let qε=q^ε and

 R_ε(z)=∏_{j=1}^N (qε z−z_j)/(z−z_j).

For any allowed microscopic step the rate formula becomes

 r_i^ε=(w/2) qε^{-(N−1)/2} ∏_{j≠i}(qε z_i−z_j)/(z_i−z_j).

Indeed e^{2πix} differences equal 2i e^{πi(x+y)}sin π(x−y), yielding exactly phase qε^{(N−1)/2} canceled in this expression. For ± wrap use integer lift k_i±1 without reduction; moving particle by 2π does not change z and all phase and sine signs cancel (ratio depends only on qε). A collision gives zero. For L≥3 a noncollision one-step integer lift cannot cross another distinct site on the circle; sine factors have same sign in numerator and denominator except equivalent period lift so rates are nonnegative. We use qε^real=exp(ε 2πi real/L).

Residues at z_i are (qε−1)z_i ∏_{j≠i}(qε z_i−z_j)/(z_i−z_j). The rational function tends qε^N at infinity and poles are simple distinct (some removable, residue zero). Consequently for integer m≥1,

 Σ_i z_i^m r_i^ε = (w/2) qε^{-(N−1)/2} /(qε−1) [z^-m]R_ε(z).       (1)

For m=0 evaluate the partial fraction at z=0, R_ε(0)=1, obtaining

 Σ_i r_i^ε=(w/2) qε^{-(N−1)/2}(qε^N−1)/(qε−1)
           =(w/2) sin(πN/L)/sin(π/L).                             (2)

This gives exact configuration-independent total intensity O(wL), and exact right/left equality, consistent with source Eq(17) Doob energy and Eq(25) activity. Empty N=0 product1 and full N=L all blocked trivially satisfy these identities for m fixed. The identity at m≥1 works even if q^m=1.

Write empirical positive Fourier moments M_m=L^-1Σ z_i^m, |M_m|≤1; M_0=N/L. For |z|>1

 qε^{-(N−1)/2} R_ε(z)
   = exp( ε iπ(N+1)/L + L Σ_{l≥1} (1−qε^-l) M_l z^-l/l ).       (3)

This follows exact log expansion log(1−qε^-1 z_i/z)−log(1−z_i/z), choosing logs by convergent power series, no log branch issue. In particular for every fixed m, its Laurent coefficient is a polynomial in M_1,...,M_m with bounded continuous coefficients; as L→∞ it converges uniformly on |M_l|≤1, N/L∈[0,1] to coefficient of

 exp( ε iπ F(z)),       F(z)=a+2Σ_{l≥1} M_l z^-l,

with error O_m(L^-1+|N/L−a|). Indeed L(1−exp(−ε2πil/L))/l→ε2πi uniformly on the finite indices with O_m(L^-1), including constant phase. Thus no uncontrolled series tails enter any fixed moment identity.

The scaled process's backward generator is L times microscopic generator. One ± jump changes M_m by (qε^m−1)z_i^m/L. Formula (1) gives its exact macro drift

 B_{L,m}=(w/2) Σ_{ε=±1} (qε^m−1)/(qε−1)
               [z^-m](qε^{-(N−1)/2}R_ε).
 
Since first factor→m, uniform drift limit is
 B_m(M_1,...,M_m)=w m [z^-m] cos(πF(z)).                          (4)

Linear coefficient in highest M_m is −2π w m sin(πa); remaining polynomial in lower M_l. Every rate formula derived for arbitrary state, not expectation or local equilibrium.

## 3. Martingale LLN and analytic dynamics

For each m≥1, coordinate jump size ≤2πm/L², macro total transition intensity by (2) ≤C_w L², so predictable complex martingale quadratic variation (sum for real/imag) ≤C_{w,m}T_0/L². Doob L² gives sup |martingale|=O_{L²}(L^-1). Thus for each fixed m, M_m(t)=M_m(0)+∫B_{L,m}(M(s))ds+martingale. Uniform drift convergence (3)–(4) and finite-dimensional polynomial Lipschitz on bounded moments yield by Gronwall convergence uniformly t≤T_0 in probability to deterministic solutions of triangular ODEs

 dM_m/dt=w m [z^-m] cos(πF_t(z)),  M_m(0)=∫e^{2πimx}ρ_0(x)dx.   (5)

For detail existence uniqueness for any finite vector follows successively from inhomogeneous linear equations with continuous forcing; it is global finite time and consistent as highest number enlarged. Since microscopic coordinates bounded by1, limits likewise. Negative moments are conjugates and M_0=a fixed. The space of positive measures mass≤1 on compact circle is compact for weak topology. At each t limit moments uniquely specify measure by density of trigonometric polynomials; uniform-in-time weak convergence follows by standard metrization ∑2^-m |M_m−M'_m| on this compact space, truncating tail. Existence measure path can be seen by compactness at each time or positive moment limits. Continuity follows from continuous limiting moments. Since for every nonnegative continuous φ, μ_L(t)(φ)≤L^-1Σ_{k=0}^{L−1}φ(k/L)→∫φ, hence limiting measures dominated by Lebesgue, densities between0,1. For varying random t convergence follows same uniform metric. This proves path LLN, arbitrary initial deterministic profile; conditional on random initial profile analogous path sampling statement not needed.

Use interior analytic transform
 P_t(u)=π(a+2 Σ_{m≥1} \overline{M_m(t)} u^m),   |u|<1.
Real part is π times Poisson extension of ρ_t, so lies in [0,π], strictly between for 0<a<1. Coefficient convergence and analytic normal bounds imply P_t holomorphic, jointly continuous in t and locally uniform in u. Its time derivative may be taken termwise by (5): for any circle radius r'<1, cos(πF) or interior cos P bounded uniformly in t because |M_m|≤1 and fixed r', and Cauchy coefficients bounded C_r' r'^-m, so differentiated series converges uniformly on smaller disk. Taking conjugate of (5) and summing gives
 ∂_tP_t=2π w u∂_u cos P_t.                                      (6)

In upper half-plane parameter ζ_position=x+iy, u=e^{2πi ζ_position}, this is ∂_tP+i w∂_{ζ_position} cos P=0, matching source Eq(43) with w restored and x on unit circle. The boundary transform is P_t(e^{2πix})=π(ρ_t+iHρ_t) in a.e. radial/L² sense because ρ_t bounded, Fourier harmonic conjugate in L² and Fatou radial limits. This matches source Eq(42). Analytic-class uniqueness of measure path satisfying (6) and bounded density follows immediately by Taylor coefficient triangular ODE (5). This proof asserts global analytic solution even for discontinuous initial profiles; local stationarity absent.

## 4. Exact actual boundary PDE, integrable flux and activity

An issue when starting with discontinuities is whether analytic boundary current has singular measure not captured by the pointwise nonlinear expression. This section removes that issue for every positive time.

Let U_t(u)=sin P_t(u). Since 0≤Re P≤π, Re U=sin(Re P)cosh(Im P)≥0. U_t(0)=sin(πa)=s, real. Differentiate (6):
 ∂_tU+2πw u U∂_u U=0.                                         (7)
For any |u|<1 and t>0 the backward complex characteristic solves dz/dr=2πw z U_r(z) with z(t)=u. Along it U_r(z(r)) constant by (7). Because Re U≥0, modulus is nonincreasing backward; the curve remains in closed disk |z|≤|u|<1 where vector field jointly regular and bounded, so exists to zero. Hence exact implicit formula
 U_t(u)=U_0(u exp(−2πw t U_t(u))).                               (8)
No branch selection is assumed in derivation. If s=0, the positive harmonic real part of U has zero mean, so U=0 identically and density constant from a=0,1.

For s>0, Herglotz/Poisson positive harmonic estimate Re U_0(v)≤s(1+|v|)/(1−|v|) for |v|<1, e.g. apply Poisson formula on radius R>|v| then R↑1. With b=Re U_t(u)>0 and |v|≤exp(−2πw t b), (8) yields
 b≤s coth(πw t b)≤s[1+(πw t b)^−1].
Solving quadratic yields uniform b≤s+sqrt(s/(πw t)) for all |u|<1. Thus Re sin P_t bounded harmonic and |Im cos P_t|=sin(Re P_t)|sinh(Im P_t)|≤Re sin P_t, also bounded harmonic. Their boundary functions are actual radial traces, identified by P_t L² radial boundary a.e.; no singular remainder. Specifically
 j_t=−(w/π) Im cos P_t|boundary=(w/π) sin(πρ_t)sinh(πHρ_t),
 A_t=(w/π) Re sin P_t|boundary=(w/π) sin(πρ_t)cosh(πHρ_t).
Both bounded uniformly by (w/π)(s+sqrt(s/(πwt))) and thus in L¹_time down to zero. Measurability follows radial approximations/weak continuous Fourier coefficients. Taking real part of upper-half-plane analytic equation yields ∂tρ= (w/π)∂x Im cos P on heights y>0. Pass to boundary distribution by dominated time integration using the just-proved bound, and Poisson L² convergence of density. This gives claimed PDE on all positive times with initial condition in weak sense since μ_t weakly continuous. The two-component equation (43) is used rather than potential normalization mismatch in printed Eq(40); current Eq(27) verified directly. No assumption of smoothness at frozen regions or arctic boundaries. Also the weak current/activity convergence below closes directly, independently of formal boundary derivation.

## 5. Full weak current and activity measures, including realized time integrals

Let m≥1, weight z_b^m=e^{2πim b/L}. A right jump from i uses bond b=k_i; a left jump uses b=k_i−1, hence bond weight q^-m z_i^m. Therefore positive Fourier moments of instantaneous measures are exactly
 J_{L,m}=(1/L)Σ_i z_i^m(r_i^+−q^-m r_i^-),
 A_{L,m}=(1/L)Σ_i z_i^m(r_i^++q^-m r_i^-).
By (1)–(3), q^-m→1 and L(qε−1)→ε2πi, so uniform in configurations these converge as polynomials of empirical moments to
 J_m=w/(2π i) [z^-m] cos(πF_t(z)),
 A_m=w/(2π) [z^-m] sin(πF_t(z)).
Check factors: positive branch w/(4πi) coeff e^{iπF}, negative branch −w/(4πi) coeff e^{-iπF}; for difference take sum and for sum take difference. Zero moments exactly J_{L,0}=0 and A_{L,0}=w sin(πN/L)/(L sin(π/L))→w s/π by (2).
Since exterior transform F has boundary ρ−iHρ and cos exterior is conjugate to cos interior P, positive Fourier coefficient of Im cos exterior is [z^-m]cos/(2i). Likewise Re sin exterior is [z^-m]sin/2. Thus these are precisely positive Fourier moments of j and A in §4 for t>0. Mean j=0 by harmonic analytic constant cos(πa) real; mean A=w s/π. Negative moments conjugates.

Total activity A_L(T)=w sin(πN/L)/(L sin(π/L)) bounded deterministically, and |J_L|≤A_L as total variation domination of signed measure. Therefore moment convergence gives uniform weak convergence of signed/positive measures by polynomial approximation, t∈[δ,T_0], indeed to weak continuous measure-valued paths all t≥0 with uniquely specified moments. Existence of initial limiting positive activity/signed current measures follows weak compactness at t=0; they may have singular parts, so only t>0 literal bounded densities. Continuity in weak measure topology includes t=0. For realized jump measures cumulative over times [0,t] (macroscopic clock), give each jump across its bond weight L^-2 and sign ± for current, + for activity. Conditional compensators exactly ∫_0^t J_L(s)ds, A_L(s)ds because accelerated rate L, and jump magnitude for any bounded test ≤||φ||∞/L². Quadratic variation ≤C T_0||φ||∞²/L², so centered martingales vanish uniformly in probability. Total realized jump activity tight (mean ≤CT_0), trigonometric approximation or finite testing gives weak time-integral law. Limits equal ∫_0^t j_s dx ds and ∫_0^t A_s dx ds (t=0 point measure irrelevant, positivity and bound ensure integrability). This proves not only density PDE but microscopic empirical drift/current/activity as proposed in Eqs(27),(36),(38). No pointwise convergence of local occupation/activity nor spatially microscopic near-interface law. Also no assertion of fluctuation CLT or optimal rates in distances stronger than weak topology.

## 6. Increasingly long-scale interpretation
The exact limiting decay of first Fourier mode is M_1(t)=e^{-2πw sin(πa)t}M_1(0), recovering source sound velocity. Every higher fixed mode satisfies linear damping with exponent −2π w m sin(πa) and polynomial lower-mode forcing. For 0<a<1, inductively each mode tends zero (indeed finite polynomial times e^{-2πw m sin(πa)t}, since monomials in lower modes have index sum m). Thus deterministic macroscopic path converges weakly to constant density. This is consequence in iterated limit (L→∞ at fixed macro times, then t→∞), not uniform finite-L mixing or pointwise convergence. Exact finite coefficient identity and microscopic LLN establish the general periodic weak-limit statement; prior complex PDE and free fermion framework properly credited. Two independent cold mathematical/source audits passed. External review and worldwide priority remain provisional.
