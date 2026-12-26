# Torsion and first-eigenfunction maxima can separate by half the diameter, and reverse landscape control can vanish

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 61212ee71c5a0267eba01402ff2770aa602b4142d1da9725e86689d94037682b. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private mathematical candidate, 26 Dec 2026. Independent proof/priority audit required, no publication.

## Source and prior distinction
Benson, Laugesen, Minion, Siudeja, *Torsion and ground state maxima: close but not the same*, arXiv1507.01565, https://arxiv.org/pdf/1507.01565, printed p2 §1, disproves the earlier Cima–Derrick same-maximum conjecture (half-disk and right isosceles triangle) and asks to quantify maxima separation in terms of nonlinearities and geometry. **Important exact prior:** Thomas Beck, *The torsion function of convex domains of high eccentricity*, arXiv1809.09212, https://arxiv.org/pdf/1809.09212, Prop2.4 p7, already proves convex domains with separation at least c times the diameter and ground-state normalized value at torsion maximum at most 1−c, for an absolute unspecified c>0. This is explicitly credited; mere macroscopic separation not new. His example Eq6 has steep short wedge at one end and extremely gently declining width across remaining long part. We sharpen to the exact limiting separation 1/2 and normalized reverse landscape value zero, with a simple affine-sided trapezoid and a full nearly-parallel strip profile theorem. Neither a global upper bound of 1/2 over all convex domains nor a general semilinear quantitative bound is claimed.

Beck Prop2.3 also already establishes that torsion stays close to its maximum near eigenfunction maximum in highly eccentric convex domains; no contradiction. Grieser–Jerison's effective one-dimensional eigenfunction approximation (cited in Beck §1.3–2) and classical Brascamp–Lieb logconcavity credited. We give short self-contained variational argument for the exact thin near-parallel scaling in use. Direct primary sources both inspected. Current conventional exact-topic searches found Beck and related eigenfunction/landscape estimates, no matching exact half-diameter / zero reverse-value theorem. Live repo searches 1507.01565, 1809.09212 and all four author names zero at main ecd4e336b967bc004e31acfc9f84fdf0b19e7860; generic terminology hits unrelated files/indexes. Specialty prior archive unavailable earlier, no bypass. Priority provisional.

## 1. Exact profile theorem
Let f∈C²([0,1]) be concave with unique maximizer x_f∈[0,1] (may be endpoint). Fix α≥2. For sufficiently small ε>0 put hε(x)=1+ε^α f(x)>0 and the bounded open convex planar domain
\[
 \Omega_\epsilon=\{(x,y):0<x<1,\quad |y|<\epsilon h_\epsilon(x)/2\}.
\]
Its diameter tends to one. Let Tε solve −ΔTε=1 with zero Dirichlet boundary, and uε be positive normalized L² first Dirichlet eigenfunction (eigenvalue λ_ε). Let tε and zε be any maximizing points of Tε and uε. Define V_f(x)=−2π² f(x) if α=2, V_f=0 if α>2; let ψ_f>0 be the first L²-normalized Dirichlet eigenfunction of −d²/dx²+V_f on (0,1), with eigenvalue Λ_f and unique maximum x_g. Then
\[
 \lambda_\epsilon-\pi²/\epsilon²\to\Lambda_f,\quad
 t_{\epsilon,x}\to x_f,\quad z_{\epsilon,x}\to x_g,\quad
 t_{\epsilon,y}/\epsilon\to0,\quad z_{\epsilon,y}/\epsilon\to0.
\]
Moreover, on rescaled strip coordinates (x,s=y/ε), zero extended to a fixed bounding rectangle,
\[
 \sqrt\epsilon\,u_\epsilon(x,\epsilon s)\longrightarrow
 \psi_f(x)\sqrt2\cos(\pi s)\,1_{\{|s|<1/2,\ 0<x<1\}}
\]
uniformly as well as in L². In particular
\[
 \frac{|t_\epsilon-z_\epsilon|}{\operatorname{diam}\Omega_\epsilon}\to |x_f-x_g|,
 \qquad
 \frac{u_\epsilon(t_\epsilon)}{\max u_\epsilon}
 \to\frac{\psi_f(x_f)}{\max\psi_f}.
\]
For α>2, ψ_f=√2 sinπx, so x_g=1/2 and reverse value limit sinπx_f. Taking f(x)=x, α=3, gives ordinary convex trapezoids with exact half-diameter limiting separation and ground state at torsion maximum asymptotically zero relative to its maximum. Reflection gives opposite orientation. Taking f(x)=−(x−x_0)² with every x_0∈[0,1] realizes the full stated family of exact separation/value limits. The α=2 critical case gives an effective Schrödinger profile, not arbitrary rate variations below α=2.

## 2. Torsion maximizers despite vanishing width variation
Suppress ε. Let v(x,y)=ε² h(x)²/8−y²/2. It equals zero on curved top/bottom, nonnegative on vertical ends, and
\[
 -\Delta v=1-\frac{\epsilon²}{4}(h'^2+hh''),
 \quad |-\Delta v-1|\le C_f\epsilon^{2+\alpha}.
\]
Uniform h≤3/2 eventually; compare T to enclosing infinite strip torsion to get 0≤T≤Cε². Set B=C_f ε^{2+α}T, so −ΔB dominates the magnitude of v's equation defect. On vertical ends v≥0, so u−v (here u=T) is nonpositive on boundary and comparison gives T≤v+B globally. For lower bound introduce harmonic
\[
 H(x,y)=C\epsilon²\cos(y/\epsilon)
 (e^{-x/\epsilon}+e^{-(1-x)/\epsilon}).
\]
Both terms harmonic by second derivatives canceling. On Ω, |y|/ε≤3/4 so H nonnegative and on vertical ends its lower bound with fixed large C dominates v there. Since v−T=0 on lateral curved sides and v≥0 on ends, weak comparison gives v−T≤B+H. Consequently, uniformly for all x,y in Ω,
\[
 T(x,y)\le \epsilon²h(x)^2/8-y²/2+C_f\epsilon^{4+\alpha}.
 \tag{1}
\]
At any fixed x∈(0,1), evaluating lower bound at y=0 yields
\[
 T(x,0)\ge\epsilon²h(x)^2/8-C_f\epsilon^{4+\alpha}
 -C\epsilon²(e^{-x/\epsilon}+e^{-(1-x)/\epsilon}). \tag{2}
\]
These estimates capture even the ε^{2+α} width variation, not just the leading torsion height. In particular, for any neighborhood U of x_f in [0,1], unique maximizer gives sup_{x∉U} f(x)<f(x_f) (if complement nonempty). Choose fixed interior x' with f(x')>sup_{x∉U} f(x), possible even if x_f is an endpoint by continuity. The width-squared gain between v(x',0) and every x∉U is at least c ε^{2+α} for small ε, while both error terms at fixed x' in (2) and global upper error in (1) are o(ε^{2+α}). Thus no torsion maximizing point can have x outside U. This proves x→x_f for all maximizing choices. Comparing (1) with (2) at one fixed interior x also gives y²/ε²=O_f(ε^α)+o(1) at any maximizing point, so rescaled y→0. Boundary effects only exponential away from ends and cannot compete with a polynomially tiny slope; this is why a nearly rectangular trapezoid suffices.

## 3. Ground-state dimensional reduction
On Ω'_ε={(x,s):0<x<1, |s|<hε(x)/2}, let wε(x,s)=√ε uε(x,εs) with norm1. It minimizes
\[
 \int(|\partial_x w|²+\epsilon^{-2}|\partial_s w|²)
\]
among H¹₀(Ω'_ε) norm1. Extend by zero on fixed Q=(−1,2)×(−1,1), still H¹₀(Q) for small ε. For each x, transverse Dirichlet ground energy π²/h² gives nonnegative transverse excess. Set Vε(x)=π² ε^{-2}(hε^{-2}−1), which converges uniformly to V_f for α≥2. Then
\[
 \lambda_\epsilon-\pi²/\epsilon²
 \ge\|\partial_x w_\epsilon\|_2²+\int V_\epsilon(x)|w_\epsilon|².
 \tag{3}
\]
For upper bound use any F∈C_c^\infty(0,1) with ∫F²=1, times the normalized first transverse eigenfunction
\[
 \phi_{\epsilon,x}(s)=\sqrt{2/h_\epsilon(x)}
 \cos(\pi s/h_\epsilon(x))\,1_{\{|s|<h_\epsilon(x)/2\}} .
\]
This product is admissible H¹₀; the zero value on its moving sides means the extended x weak derivative has no surface delta. The x-derivative of φ has L²(s) norm O_f(ε^α) uniformly x by explicit differentiation; ∫φ ∂xφ=0 by normalization. Thus trial energy shifted by π²/ε² equals ∫|F'|²+∫Vε F²+O_f(ε^{2α}). Density of C_c^\infty in H¹₀ proves limsup shifted eigenvalue≤Λ_f. In particular shifted energies bounded above and Vε bounded, (3) gives uniformly bounded x derivative. Also ∫|∂s wε|²≤ε² λ_ε≤π²+O(ε²). Rellich on Q gives subsequential strong L² convergence and weak H¹ to norm1 w. Since supports Ω'_ε converge to closed rectangle [0,1]×[−1/2,1/2], limit vanishes a.e. outside, hence belongs to H¹₀ that Lipschitz rectangle by standard zero-extension characterization. Nonnegative, and transverse Poincare lower π² plus preceding liminf upper forces equality: w(x,s)=F(x)√2 cosπs with F∈H¹₀(0,1), F≥0, norm1. Taking liminf in (3) gives effective energy of F≤Λ_f. Thus F=ψ_f by simplicity/positivity of 1D ground state, and eigenvalue shifted converges exactly. Since every subsequence has this limit, full strong L² convergence holds.

## 4. Upgrade to uniform convergence and maxima
It is not valid to conclude maximizing-point convergence from L² alone. Here the needed extra ingredient is classical Brascamp–Lieb log-concavity of positive first Dirichlet eigenfunctions on convex domains. Affine rescaling and multiplying by √ε preserve log-concavity (include the zero extension). Write w(x,s)=ψ_f(x)√2 cosπs on the open rectangle, extended by zero; continuous, positive inside, zero on boundary. We prove the needed compactness directly.

For any compact K in interior rectangle, choose finitely many small balls contained in the interior whose centers are vertices of simplices covering neighborhoods of K with positive margin. Since w continuous and strictly positive on these balls, L² convergence implies each ball contains a point at which wε≥c>0, for common c for small ε (otherwise L² discrepancy bounded below by its volume times a positive constant). Choose balls sufficiently small that convex hulls of such arbitrary sampled points still cover K and a fixed small neighborhood. Log-concavity gives uniform positive lower bound c there. In particular on one fixed interior ball of positive volume wε≥c. For any x with wε(x)>0 one has wε((x+y)/2)²≥wε(x)c for y in that ball. Integrating over the translated half-scale ball and using ||wε||₂=1 gives a uniform upper bound on wε(x), independent x. On any compact interior neighborhood, logs therefore uniformly bounded above and below; their concavity implies uniform local Lipschitz bounds on smaller compact subsets (slope on line bounded by oscillation divided by available margin). Hence Arzelà–Ascoli, and L² convergence identifies every limiting function uniquely as log w. This gives local uniform convergence on the rectangle interior and also log-concavity of w there.

For any sequence xε tending to a rectangle boundary point x*, if wε(xε)≥a>0 on a subsequence, fix one interior point y with wε(y)≥c>0. For fixed t∈(0,1), zε=(1−t)xε+t y tends to the interior point z=(1−t)x*+t y. Log-concavity and local uniform convergence imply w(z)≥a^{1−t}c^t. Taking t↓0 contradicts continuity and w(x*)=0. Points with limit outside closed rectangle have wε=0 eventually (supports converge). Sequential compactness of fixed Q now gives uniform convergence of zero extensions on Q, and outside Q both zero.

Finally ψ_f is logconcave by the above limiting statement (restrict s=0). Its maximum set is an interval. If nontrivial, ψ_f constant positive there and the ODE forces V_f=Λ_f on an interval. Since V_f convex (f concave or V_f=0), a constant interval lies at its global minimum, but Λ_f≥π²+min V_f>min V_f by 1D Poincare. Hence the maximum is unique. The transverse cosine has unique maximum s=0. Uniform convergence on fixed Q gives convergence of every maximizing point to (x_g,0) and of maxima values. Combined with the established torsion location, evaluate wε at rescaled tε to obtain exact normalized reverse value limit. Physical y=ε s so Euclidean separation tends |x_f−x_g|, diameter→1 (x range1 and y range O(ε)). This completes theorem.

## 5. Scope
The exact examples answer negatively any uniform assertion that normalized ground state at torsion maximum is bounded away from zero in convex planar domains, strengthening Beck Prop2.4. They quantify one important regime of the Benson et al source's open geometric question, but do not solve all semilinear nonlinearities or give the global optimal separation. Classical log-concavity, transverse eigenfunction and thin-domain effective operator methods credited; joint point/value limit and sharp explicit trapezoid family are the contribution. No physical claim, no external edits.