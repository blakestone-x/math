# Critical active-bath oscillators: exact noncommuting noise exponents and universal finite-correlation power minimum

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `bae11a730807914dc8bd2142fe369bbebfdca7294c4e4928c4a8649baf7fd00c`. No external review or settled priority. Original §2.5.2 Eq.23 already gives the approximate large-correlation approach from below; credit that observation. The exact coefficient derived here differs (even at zero periodic modulation the source approximation predicts a spurious correction).
Internally audited mathematical proof, 26 December 2026. Primary A. Gopal, É. Roldán and S. Ruffo, *Energetics of critical oscillators in active bacterial baths*, J. Phys. A: Math. Theor. 54 (2021) 164001, DOI10.1088/1751-8121/abe5cb, arXiv:2011.00858v1. Source Eq(1–4) overdamped oscillator with OU-only noise, thermal bath negligible. Section2.3 Eq(17) conjectures power exponent 1/4 at critical torque for small D_a/τ; Fig3(b) caption expressly describes the 1/4 law “for any fixed τ”. Section2.2 Eq(15) already gives exact white-bath critical exponent 1/3 and constant in small-D limit. Section5 discusses observed finite-correlation power minimum above threshold and hypothesizes broader periodic-potential mechanism. We prove the precise distinctions: at every fixed positive correlation time the critical weak-noise exponent is actually 1/3, whereas at fixed positive D_a and τ→∞ the 1/4 exponent is correct with exact constant. Additionally every smooth nonconstant periodic drift strictly above depinning exhibits a global minimum of stationary speed at some finite positive correlation time, strictly below deterministic speed, for any fixed D_a>0. The latter proves a substantial general version of the observed phenomenon but not uniqueness of optimizer or arbitrary time-dependent drive. Direct repository exact ID search empty; conventional source/title/author and critical-colored-noise searches found source and classical white-noise depinning/colored-noise approximation work, no exact matching two-limit result. Historical priority provisional. Standard one-dimensional rotation, white stationary flux, and OU estimates are prior tools; white critical law itself credited explicitly. No measured bacterial/thermal device validation or accepted correction.

## 1. Model and theorems
Use velocity units as source Eqs(3–4). Write D=D_a>0 and
 dx_t/dt=b(x_t)+η_t,    dη_t=−η_t dt/τ+√(2D)dW_t/τ,
where b(x) is smooth L-periodic, η_t stationary OU marginal N(0,D/τ), W ordinary Brownian and L>0. The original b=f/γ−(k/γ)sin(2πx/L), η the physical force divided by γ, power f times stationary unwrapped speed. Let V(D,τ)=E[b(x)+η] for any invariant probability of (x mod L,η), well-defined and independent of invariant choice as established below. White-bath counterpart dx=b(x)dt+√(2D)dW has stationary speed V_W(D). 

**Critical theorem.** Suppose b≥0, not identically0, exactly one zero per period x_*, and b(x_*+z)=a |z|^m+O(|z|^{m+1}), a>0, m≥2 even, with b smooth C^{m+1}. For fixed τ>0 as D↓0,
 V(D,τ)∼ [L a^{2/(m+1)}/J_m] D^{(m−1)/(m+1)},
 J_m=∫_{−∞}^∞ du ∫_0^∞ dv exp(−∫_{−v/2}^{v/2}|u+s|^m ds).
For fixed D>0 as τ→∞,
 V(D,τ)∼ [L a^(1/m)/K_m] E[(Z_+)^{(m−1)/m}] (D/τ)^((m−1)/(2m)),
 K_m=∫_R(1+|u|^m)^−1du=2π/[m sin(π/m)], Z~N(0,1).
In particular original sine drift at f=k>0 has m=2, a=(k/γ)(2π/L)^2/2. Then J_2=√π 12^(1/6)Γ(1/6)/3, and
 V(D,τ) ∼ L a^(2/3) D^(1/3)/J_2 (D↓0, fixed τ),
 V(D,τ) ∼ √(2k/γ) 2^(-3/4)Γ(3/4)/√π (D/τ)^(1/4) (τ→∞, fixed D).
Multiplying by f gives work power. The first is exactly source white coefficient Eq15, now rigorously transferred to every fixed colored correlation time and contradicts the literal fixed-τ 1/4 weak-noise asymptotic. The second confirms 1/4 in the distinct slow-bath limit; no statement of a single exponent uniformly in all joint D,τ limits.

**Above-threshold theorem.** Suppose b is smooth L-periodic, strictly positive and nonconstant. Set R(u)=L/[∫_0^L(b(x)+u)^−1dx] for |u|<min b. Then for each fixed D>0,
 V(D,τ)=R(0)+D R''(0)/(2τ)+O_{D,b,L}(τ^-3/2), τ→∞,
where R''(0)<0, and lim_{τ↓0}V(D,τ)=V_W(D)>R(0). Also V is continuous on τ∈(0,∞). Consequently V(D,τ) attains its global minimum at some finite positive τ, with minimum strictly less than R(0). For the original f>k>0, multiply by f to get the asserted power minimum. No assumption of small D is needed here.

## 2. Elementary stationary and comparison facts
OU marginal stationary Gaussian, phase compact; Feller property follows from explicit OU solution and pathwise ODE dependence, and time-averaging tight by phase compactness and OU stationary marginal. Thus a stationary joint probability exists by Krylov–Bogoliubov. Every invariant joint law has the same OU Gaussian marginal (OU unique stationary). We need no uniqueness theorem for joint law. If two initial positions differ by at most L and share the same OU forcing realization, pathwise ordering and translation invariance of the ODE imply x_1(t)≤x_2(t)≤x_1(t)+L whenever x_1(0)≤x_2(0)≤x_1(0)+L. It follows that displacements over any interval of length T differ by at most L. Couple two invariant laws using shared η_0 and future W and their conditionally sampled initial phase representatives in [0,L). The overlap comparison shows their stationary velocities differ by ≤L/T for every T, hence equal. Stationary displacement mean is T V because the instantaneous periodic drift plus OU has stationary expectation. All integrals finite by b bounded and η Gaussian.

Similar pathwise order and interval property hold for scalar periodic SDEs with same additive Brownian noise: subtract common Brownian path and use uniqueness of the resulting random ODE. Consequently for white diffusion with periodic drift, any initial position (including random independent of future W) satisfies |E displacement at T−T V_W|≤L; compare to an invariant phase start using shared W. White invariant law exists on compact circle and positive smooth density explicitly below.

For finite τ continuity at τ0>0, couple OU processes at parameters τ and τ0 with η_0^τ=√(D/τ)Z_0 from same standard Gaussian and same future W. Explicit stochastic convolution yields E∫_0^T|η_s^τ−η_s^{τ0}|ds→0 for fixed T by dominated mean-square convergence of kernels, uniformly τ near τ0. Compare the τ process started at its coupled stationary position first to the τ0 forcing started at same position, using Gronwall on Lipschitz b; then to stationary τ0 position using the ≤L displacement bound (couple conditional phase distributions on η_0, independent future W). Divide by T, take τ→τ0 and T→∞. This proves continuity of V without requiring mixing rate.

For τ↓0, define y=x+τη exactly. Ito gives
 dy=b(y−τη)dt+√(2D)dW.
For τ fixed and stationary η, E|τη|=O(√(Dτ)). Compare to white SDE with same y_0 and W; Lipschitz b and Gronwall yield E|y_T−Y_T|≤C_{b,T}√(Dτ) for fixed T. E(y_T−y_0)=E(x_T−x_0) because η stationary. White displacement bound gives limsupτ↓0|V(D,τ)−V_W(D)|≤L/T. Let T∞. Thus white limit proved for every fixed D.

## 3. Critical fixed-τ small-D transfer
Fix τ>0. Keep y=x+τη. Set block T=D^-1 (sufficiently large for every finite m), and good event E_D={sup_{0≤s≤T}|τη_s|≤u_D}, where u_D=√(Dτ) log(1/D) for D<e^-1. Stationary standard OU Z_s=η_s√(τ/D) satisfies over each time block of length τ a uniform subGaussian sup bound: explicit OU solution from block start Gaussian, plus e^-t times time-changed Brownian of bounded clock in τ-scaled time; union and Brownian reflection bound give P(sup in block>z)≤C e^-c z². Union over O(1+T/τ) blocks gives P(E_D^c)≤C(1+D^-1/τ)e^-c log²(1/D)=o(D^j) every j. All constants may depend on fixed τ.

Because b has nondegenerate order-m zero, B(x)=b(x)^(1/m) is globally Lipschitz: away from zero smooth positive; near zero B= a^(1/m)|z|(1+O(z)), with bounded first derivative off zero by Taylor of b,b'. For any A≥0 and error |e|≤K|u|, elementary convex-power Young inequality yields, for δ∈(0,1/2),
 (1−δ) A^m−C_m δ^(1−m)|e|^m ≤ (A+e)^m ≤(1+δ)A^m+C_m δ^(1−m)|e|^m
when A+e≥0. This follows from mean value/binomial bound and Young termwise, or convexity weighted with fraction of order δ; lower by applying upper to A=(A+e)−e and dividing by 1+δ/2. Hence for |u|≤u_D, δ_D=D^(1/12) (eventually<1/2),
 b_−(y)≤b(y−u)≤b_+(y), 
 b_±=(1±δ_D)b±h_D, h_D=C δ_D^(1−m)u_D^m=o(D^(m/(m+1))).
Last relation uses exponent m/2−(m−1)/12>m/(m+1) for all m≥2, with fixed τ and logarithms harmless.

Let Y^± be white diffusions with drift b_±, diffusion D, same initial y_0 and Brownian path. The random ODE comparison on E_D gives Y^-≤y≤Y^+ throughout the block. To remove event restriction, all displacements have L² norm O(T) for fixed τ and small D: y drift b bounded and additive Brownian, b_± uniformly bounded, so E|displacement|²≤C(T²+DT), independent of initial absolute position. Thus expected inequality holds with additive error O(T√P(E_D^c))=o(T D^j) every j. White stationary displacement bound, independence of y_0 from future Brownian, and mean stationarity of y−x give
 V_W^-(D)−L/T−o(D^j)≤V(D,τ)≤V_W^+(D)+L/T+o(D^j).
Here L/T=L D=o(D^((m−1)/(m+1))). It remains to compute uniform white critical asymptotic for precisely these drift perturbations.

## 4. White critical asymptotic with vanishing relative and additive drift
For a smooth periodic drift c(x) with positive average, white equation dY=c(Y)dt+√(2D)dW has unique periodic stationary density and constant current j=c p−Dp'. Solving first-order ODE with periodic constraint gives
 V_c(D)=D L(1−exp(−∫_0^L c/D)) / Den,
 Den=∫_0^L dx∫_0^L dr exp(−D^-1 ∫_x^{x+r}c(z)dz).
Indeed p(x)=j/[D(1−e^-∫c/D)] times the inner integral; normalizing p determines j and V=L j. This classical flux formula is prior.

Take c=(1+o(1))b+h where |h|=o(D^(m/(m+1))) as above (the multiplicative coefficient constant). Average positive eventually. Let ρ=(D/a)^(1/(m+1)). Change x to signed midpoint distance z from x_* modulo L, so for fixed r, dx=dz on [-L/2,L/2). Den contributions with r≥L/4 are exponentially small since each interval of length≥L/4 within one period has uniformly positive integral of b, perturbation h=o(1). For r<L/4 there is constant c0>0 with ∫_{x}^{x+r} b ≥c0(r |z|^m+r^(m+1)): if |z|≤L/4 no seam in midpoint coordinates and b≥c dist(x,x_*)^m, integrate |z+s|^m over [−r/2,r/2], which by convexity gives ≥r|z|^m and separately ≥r^(m+1)/[2^m(m+1)] (centered interval minimizes it). If |z|>L/4, every point in the interval stays at least L/8 from critical point modulo L, giving ≥c r and desired bound since |z|,r≤L/2. Thus after z=ρu,r=ρv, all integrands dominated by exp[−c1(v|u|^m+v^(m+1))+C v] for small D; additive drift contribution hρ/D=o(1) times v. This is integrable over R×(0,∞) by integrating u first (constant v^-1/m), then v at zero and infinity since m>1. Pointwise Taylor b(x_*+ρw)=aρ^m |w|^m(1+o(1)) proves rescaled integral→J_m by dominated convergence. Hence Den∼ρ² J_m, numerator→DL, yielding V_c(D)∼L a^{2/(m+1)}D^((m−1)/(m+1))/J_m. This applies to b_± and proves fixed-τ colored asymptotic.

For m=2: ∫_{−v/2}^{v/2}|u+s|² ds=v u²+v³/12; integrate u and then v to obtain J2=√π12^(1/6)Γ(1/6)/3. Source sine a=v_k(2π/L)^2/2, v_k=k/γ; gamma duplication and reflection give
 L a^(2/3)/J2 = [3^(4/3)Γ(2/3)^2/(4π)^(2/3)] v_k^(2/3)L^-1/3,
 exactly source Eq15 coefficient after multiplying by f.

## 5. Critical slow-bath exact law
Fix D>0 and let τ→∞, ε=√(D/τ). Choose T=τ^(3/4), which diverges but T/τ→0. Write η_t=ε Z_t and O_T=sup_{s≤T}|Z_s−Z_0|. By OU scaling to unit correlation time, O_T→0 in L^q for each finite q (explicit solution, Gaussian initial term and Brownian maximal moment), and sup moments of |Z_0|+O_T uniformly bounded. Compare actual ODE over [0,T] to deterministic equations with constant offset u_±=ε(Z_0±O_T), pathwise same x0. No independence of offsets from paths needed for deterministic comparison.

For any continuous periodic b+u, its constant-force rotation speed R(u) is L/[∫ dx/(b+u)] when b+u>0 everywhere, negative analogous when b+u<0 everywhere, and 0 when it has a zero (trajectories trapped between adjacent equilibrium points). In running case any initial phase displacement differs from T R(u) by at most L: complete periods each take same time, final partial period has displacement and speed*time both between 0 and L (or sign reflected). In pinned case displacement bounded by L. Thus
 E R(u_−)−L/T ≤ V(D,τ) ≤ E R(u_+)+L/T.
For u↓0 positive, around sole zero b~a|x−x_*|^m, by scaling x−x_*= (u/a)^(1/m) z and DCT using b≥c|x−x_*|^m near zero, far region bounded, we obtain ∫1/(b+u)∼a^-1/m u^(1/m−1) K_m. For u negative near0, R(u)=0. K_m beta integral exact. Thus with β=(m−1)/m,
 R(ε z)/ε^β→L a^(1/m) (z_+)^β/K_m,
 uniformly for z in each bounded interval (ratio asymptotic at small positive u, continuous at0, exactly zero small negative). Global bound |R(u)|≤C(|u|^β+|u|) holds: near zero above asymptotic and pinning, far zero bounded by sup|b+u|≤C(1+|u|)≤Cδ(|u|^β+|u|) for |u|≥δ. Thus normalized |R(ε Z)| has uniform higher moment bounds for Z=Z0±O_T, ε≤1. Since u/ε→Z0 in probability, expectations converge to claimed Gaussian positive-part factor. Error (L/T)/ε^β→0 as β<1 and T=τ^3/4. For original sine b, exact R(u)=√((v_k+u)^2−v_k²) for u>0, asymptotic √(2v_k u), agreeing with general coefficient L a^1/2/K2=√(2v_k). Gaussian half-moment E Z_+^1/2=2^-3/4 Γ(3/4)/√π. This proves 1/4 at fixed D large τ.

## 6. Strict finite-correlation minimum above depinning
Assume b>0 nonconstant. At u in a fixed neighborhood |u|<δ0<min b, R(u)=L/A(u), A(u)=∫_0^L 1/(b+u). Define smooth bounded periodic phase corrector
 χ(x,u)=∫_0^x [R(u)/(b(z)+u)−1]dz
for x∈[0,L], extend periodically. Its derivative has zero period integral, and χ and derivatives in x,u uniformly bounded on any compact u-neighborhood. Multiply by smooth OU-coordinate cutoff supported |u|<δ0 and equal 1 on |u|≤δ0/2, giving globally smooth bounded periodic χ̃(x,u). Let R̃ be any smooth bounded extension of R agreeing on |u|≤δ0/2.

Since x has finite variation, Ito on x+χ̃(x,η) yields expected stationary velocity
 V(D,τ)= E[(1+χ̃_x)(b+η)]+E[−η χ̃_u/τ +D χ̃_uu/τ²].
Corrector endpoint expectations cancel by stationarity, and stochastic term mean zero by bounded derivative. For |η|≤δ0/2 the first integrand is R(η). Outside, difference from bounded R̃ at most C(1+|η|), with expectation O(exp(−cτ)) for fixed D by Gaussian stationary tail. Last two terms are O(E|η|/τ+D/τ²)=O_D(τ^-3/2). Therefore
 V(D,τ)=E R̃(η)+O(τ^-3/2)
 =R(0)+(D/(2τ))R''(0)+O(τ^-3/2),
using smooth Taylor and centered Gaussian third absolute moment O(τ^-3/2). Now write A_j=∫_0^L b(x)^−j dx, j=1,2,3. Then R''(0)=2L(A_2²−A_1 A_3)/A_1³<0 by strict Cauchy–Schwarz for b^-1/2 and b^-3/2 because b nonconstant. This proves speed approaches deterministic limit strictly from below at sufficiently large finite τ, with exact first correction, not just numerical observation.

At white limit τ↓0 fixed D, flux formula can rewrite Den/(1−e^-∫b/D) as integral x∈[0,L], r∈[0,∞) of same integrand, by splitting r into full periods plus remainder. For every r>0, Jensen gives
 exp(−D^-1∫_0^r b(x+s)ds) ≤ (1/r)∫_0^r exp(−r b(x+s)/D)ds.
Integrating x periodic and then r yields integral ≤ D∫_0^L 1/b(x)dx. Strict for all r≥L because b nonconstant, so actual V_W(D)>L/(∫1/b)=R(0). By §2 continuity at finite τ and white limit, and §6 large τ below R0 with limit R0, choose one finite τ1 with V<R0. Near τ↓0 and τ→∞, velocities both strictly greater than V(τ1) by limits. On the remaining compact interval continuity gives a global minimizing τ*∈(0,∞), with V(τ*)≤V(τ1)<R0. This proves the source's above-threshold minimum phenomenon for every smooth nonconstant periodic positive drift and all noise strengths D>0, not only sinusoidal forcing or fitted examples. It does not prove uniqueness or describe below-threshold currents.

## 7. Scope explicitly
The fixed-τ small-D law corrects the literal Eq17/Fig3(b) power exponent as asymptotic, not the finite-range simulation fit. The slow-τ law establishes the same 1/4 exponent in a different parameter limit, not a claim source's measurements invalid. The two regimes do not exhaust all joint τ,D parameter sequences (finite nonzero crossover clock not addressed here). Smooth higher even critical flatness theorem extends source normal-form idea. Above-threshold minimum requires b strictly positive and nonconstant, and excludes arbitrary time-dependent drive, finite thermal white component, underdamped motion and different colored noise laws. All statements mathematical, not actual device or experimental results; external priority and accepted correction unresolved.
