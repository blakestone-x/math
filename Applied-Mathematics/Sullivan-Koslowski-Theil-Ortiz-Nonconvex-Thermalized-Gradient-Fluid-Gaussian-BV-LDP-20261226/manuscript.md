# Nonconvex thermalized rate-independent systems: strict energetic stability, exact fluid and Gaussian limits, and sharp initial-stability obstruction

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical/source reviews: [independent-audit.md](independent-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status source SHA-256 0b440e35da355cb8398f1314ddc755bfe369434125816cf81eccfd294f3bc623. Initial candidate wording is retained, superseded only for internal audit completion. Literature priority remains provisional and no external peer review or first-priority claim is made. [Priority review](priority-screen.md).

Candidate, not externally audited. Source Sullivan, Koslowski, Theil and Ortiz, Thermalization of rate-independent processes by entropic regularization, DCDS-S 6(1) (2013), 215–233, DOI10.3934/dcdss.2013.6.215, arXiv:1209.3619v1, https://arxiv.org/pdf/1209.3619. Section 5 first direction asks for extension of Theorem 4.4 to nonconvex energies without the convexity/composite monotonicity assumptions (4.9),(4.10); third direction suggests fluctuations/large deviations of X−y. Below proves the nonconvex extension on the precise strict energetic-stability domain, with all fixed moments of stopped error and a full Gaussian functional fluctuation theorem on uniform partitions. No unrestricted nonconvex evolution or zero-temperature selection or LDP claim. Source first-order convex result credited; standard stochastic Euler martingale CLT machinery is prior.

Live default branch GitHub code search exact arXiv ID 1209.3619 returned no matches at 18:14 UTC Dec26 2026, provisional because indexing lags. Direct author/journal search yielded source https://www.aimsciences.org/article/doi/10.3934/dcdss.2013.6.215 and Caltech https://authors.library.caltech.edu/records/21ykn-a9q36. Targeted nonconvex extension searches found original source only; indexed WRS/aiXiv exact title searches no matching result. No first-priority claim. Need live tree/recent archive check and independent cold audits before release.

## 1. Model and theorem

Let Ψ:R^d→[0,∞) be a continuous convex positively one-homogeneous dissipation with c|z|≤Ψ(z)≤C|z|. Not necessarily symmetric. Let E:[0,T]×R^d→R be jointly continuous, uniformly bounded below, spatially C² with derivatives jointly continuous, and gradient jointly locally Lipschitz in (t,x). For the fluctuation theorem assume also spatial Hessian jointly locally Lipschitz (continuous suffices with a uniform little-o Taylor remainder). Fix θ>0. Source Eq(2.14) transition, at t_i to t_{i+1} with h_i>0 and ε_i=θh_i, is the Lebesgue density proportional to
    exp(−[E(t_{i+1},x+z)−E(t_{i+1},x)+Ψ(z)]/ε_i) dz.
Normalizers are finite positive due to lower bound and coercivity of Ψ. Write
    H(t,x,z)=E(t,x+z)−E(t,x)+Ψ(z),
    m(t,x)=min_{|u|=1}(∇E(t,x)·u+Ψ(u)).
For w with m(w)>0 let Z(w)=∫exp(−w·u−Ψ(u))du, F(w)=log Z(w), M(w)=−∇F(w), C(w)=D²F(w). This C is strictly positive definite as covariance of the full-support tilted increment law. The drift b(t,x)=θ M(∇E(t,x)) is exactly the source ODE (3.3).

Define open strict energetic-stability set
    U={ (t,x): m(t,x)>0 and H(t,x,z)>0 for every z≠0 }.
Assume the ODE y'=b(t,y), y(0)=x0, exists on [0,T] and its graph lies in U. No convexity in E, no (4.9), no source structural assumptions on global stable components. Then for arbitrary deterministic partitions with max mesh h→0, the càdlàg source interpolation converges in probability uniformly to y, with probability bound O_p(h^{p/2}) for any fixed p≥2 and fixed positive error tolerance. More precisely, up to first exit of a fixed small tube around y its maximum pth error moment is O_p(h^{p/2}). On uniform partitions h=T/n, along ANY coupling of the chains, convergence is almost sure by summable p>2 probabilities.

On uniform partitions the process (X^h−y)/√h converges in law in D([0,T],R^d) with J1 to the continuous solution
    dV_t = A(t)V_t dt + θ C(∇E(t,y(t)))^{1/2} dB_t,  V_0=0,
    A(t)=D_x b(t,y(t))=−θ C(∇E(t,y(t))) D_x²E(t,y(t)).
All covariances determined by the linear equation dΣ/dt=AΣ+Σ A^T+θ² C. No low-temperature limit (θ fixed), and no full un-stopped moment claim without global growth conditions on E. This is Gaussian CLT, not LDP.

Conversely, at initial (0,x0) interior local yield m>0, global strict energetic stability cannot be replaced by non-strict global stability or local yield alone: if H(0,x0,z0)<0 for some z0, or if H≥0 everywhere and H(0,x0,z0)=0 at some z0≠0, the autonomous chain with E independent of time has probability tending to 1 of a macroscopic first step, despite locally well-defined continuous ODE. Examples below give even stationary limiting ODE and smooth nonconvex bounded-below energy.

## 2. Uniform local exponential control without convex E

We first prove U is relatively open, and compact subsets admit a common δ>0 with H(t,x,z)≥δ|z| for ALL z. On a compact subset K of U, m has positive minimum m0. For small |z|, uniform continuity of ∇E on an enlarged compact neighborhood gives H≥m0|z|/2. For large |z|, global lower bound E≥−L and compact upper bound E(t,x)≤L' give H≥c|z|−L−L'≥c|z|/2 past a fixed R. On the annulus r≤|z|≤R use strict positivity and compactness. The same inequalities, initially for one (t,x), continue in a small neighborhood by continuity, proving openness. Since graph y compact, choose r0>0 such that tube K={(t,x): |x−y(t)|≤2r0} is compact and contained in U. Every conditional moment for next increment from a current point in the narrower tube can use the uniform estimates on K, for small h.

Writing actual jump ΔX=εu, scaled density proportional to exp(−H(t,x,εu)/ε), with time t=t_{i+1}. Uniform bound e^{−δ|u|}. Limiting density proportional to exp(−∇E(t,x)·u−Ψ(u)), with same type of upper bound (possibly smaller δ). Normalizers uniformly bounded below: for |u|≤1, local gradient bounded and Ψ≤C|u|. For ε|u|≤r fixed small, bounded Hessian gives
    |H(t,x,εu)/ε−(∇E(t,x)·u+Ψ(u))|≤K ε |u|².
Use |e^{-a}−e^{-b}|≤|a−b| exp(−min(a,b)). Outside that region both exponential tails; integrate. For every fixed k≥0, weighted L1 difference of normalized densities, weight 1+|u|^k, is O_k(ε). Therefore uniformly in tube
    E[ΔX | x] = h_i b(t_{i+1},x)+O(h_i²),
    Cov(ΔX | x) = θ² h_i² [ C(∇E(t_{i+1},x))+O(h_i)],
    E[|ΔX|^p | x] ≤ C_p h_i^p, p>0.
No global Taylor expansion; large jumps controlled by exact energy gap. This is the mechanism that fails under mere local stability for nonconvex E.

## 3. Stopped fluid error, arbitrary partitions

Let τ be first grid index i for which |X_i−y_i|>r0, set τ=N+1 if none. Define increments multiplied by 1_{i<τ}; in particular include the increment that causes exit. For active increments conditional mean above applies: if x=X_i, then |X_i−y(t_{i+1})|≤r0+O(h)≤2r0. Conditional drift errors O(h_i²) total O(h). Martingale increments D_i=1_{i<τ}(ΔX_i−E[ΔX_i|F_i]) satisfy E[|D_i|^p|F_i]≤C_p h_i^p; predictable norm² sum≤CΣ h_i²≤CTh. Standard discrete Burkholder/Rosenthal and maximal inequality give E max_{j≤N}|Σ_{i<j}D_i|^p≤C_p[(Σ h_i²)^{p/2}+Σ h_i^p]≤C'_p h^{p/2} for fixed p≥2 and small h. For vector finite d use coordinatewise inequalities.

The stopped error e_{j∧τ}=X_{j∧τ}−y_{j∧τ}, compare drift b(t_{i+1},X_i) with y step integral. On tube b uniformly locally Lipschitz in space and time, y Lipschitz, so subtracting gives cumulative deterministic mismatch ≤LΣ_{i<j}h_i|e_{i∧τ}|+O(h). Segments between y_i and X_i inside tube; use bounded derivative or local Lipschitz finite compact. Discrete Gronwall implies max_{j≤N}|e_{j∧τ}|≤e^{LT}(max martingale+Ch). Hence pth moment O(h^{p/2}) and P(τ≤N)≤r0^{−p}O(h^{p/2}). For any tolerance η>0, entire grid error event bounded by exit event plus stopped error>η; interpolation adds O(h). Uniform arbitrary-partition convergence follows. For uniform h=T/n, ∑n h^{p/2}<∞, p>2, so Borel–Cantelli proves almost sure convergence regardless coupling.

## 4. Gaussian fluctuations

Uniform grid. Scale stopped martingale M^h(t)=h^{-1/2}Σ_{t_{i+1}≤t}D_i. Conditional covariance sum is Σ h 1_{i<τ} θ² [C(∇E(t_{i+1},X_i))+O(h)], converges uniformly in probability to ∫₀ᵗ θ² C(∇E(s,y(s))) ds by fluid convergence/exit probability and uniform continuity on compact tube. Lindeberg follows Σ E[|D_i|^4]/h² ≤C N h²=O(h); for threshold η, second-moment contribution ≤η^{−2} times this. Standard triangular-array martingale functional CLT gives continuous Gaussian martingale M(t)=∫θ C^{1/2} dB. Source explicitly suggested rescaling X−y but this Gaussian result uses prior martingale CLT, not a new general CLT.

Taylor b in space around y_i, replacing t_{i+1} by t_i costs O(h²) per grid step before scaling. ODE local discretization O(h²). On no exit, scaled error satisfies
    V_j=M^h(t_j)+Σ_{i<j} h A(t_i)V_i + o_P(1)
uniformly, because sum Taylor remainder /√h bounded C Σ h |e_i|² /√h = O_P(√h) by stopped p2 estimate; continuous Hess derivative suffices via modulus times O_P(1). Uniform bounds in probability follow from p2 stopped bound. Riemann-sum replacement gives integral equation; using piecewise constant V and continuous A, remainder bounded by continuity times max V+O(h) max V. Probability of exit→0 so all equations in probability valid for original process. Continuous mapping via deterministic Volterra resolvent, continuous at continuous M in J1 (equivalent uniform convergence there), proves stated FCLT. Difference between centering y(t_i) and actual continuous y(t) ≤Ch/√h→0. Matrix covariance PSD roots continuous. This closes the fluctuation CLT direction under the same strict-stability hypothesis, not proposed full LDP.

## 5. Exact sharp initial obstruction

First consider autonomous E and fixed x0 with m(x0)>0. Then for some r>0 H(z)≥δ|z| on |z|≤r; hence total unnormalized mass of steps in that ball is at most C ε^d. If H(z0)<0 at any point, continuity yields a fixed positive-volume region outside ball with H≤−a<0, whose mass ≥V exp(a/ε); probability local step tends to zero.

More subtly assume H≥0 everywhere but H(z0)=0 at z0≠0. Let e=z0/|z0|. Function s↦H(z0+se) is C² near s=0: Ψ on that ray is linear, E C². It attains minimum zero, so first derivative zero and H(z0+se)≤C s². Uniform local Lipschitz H in all coordinates follows Ψ convex finite global Lipschitz, E C¹. Therefore for transverse v⊥e with |v|≤ε, |s|≤√ε, one has H(z0+se+v)≤C' ε. This tube lies outside an origin ball of radius r chosen <|z0|/2, has Lebesgue volume ≥c ε^{d−1/2} (d=1 transverse dimension zero), so total normalizer ≥c' ε^{d−1/2}. Thus probability |ΔX|≤r ≤C√ε→0. Local gradient interior alone, even supplemented by ordinary global energetic stability with equality at another configuration, is insufficient for source continuous ODE convergence. The first step takes macroscopic size with probability→1 as t=h→0, while any continuous ODE with y(0)=x0 has vanishing move. This is rigorous even when Ψ nonsmooth at other points, owing to radial linearity. No assertion of necessity of strict stability at isolated later times.

Smooth explicit 1D example, Ψ(z)=|z|, x0=0: choose C∞ bump χ supported in (1,3), 0≤χ≤1, equal to 1 on neighborhood of 2. Set E(x)=χ(x)[(x−2)^2−x], identically zero outside. E bounded, smooth and nonconvex (nonconstant bounded smooth function cannot be convex). E(0)=E'(0)=0, so local yield interior and ODE y=0 stationary. For x>0, H(x)=(1−χ)x+χ(x−2)^2≥0; for x≤0, H=|x|. H(2)=0. The tie theorem gives macroscopic first jump despite ordinary energetic stability. A deeper well E_a(x)=E(x)−aχ(x), a>0, gives H(2)=−a and even strict failure of global stability. Both refute unqualified extension.

## 6. Scope and nonempty nonconvex domain

The strict condition is not merely disguised convexity. For example E autonomous periodic E(x)=a sin x (1D) with |a|<1, Ψ=|z|: Lipschitz constant <1 gives uniform H≥(1−|a|)|z|, so U entire, smooth bounded b globally Lipschitz and theorem holds for all finite T and all initial x. More generally any jointly continuous bounded-below energy with global gradient norm uniformly below inradius of elastic set gives global U, including many multimodal nonconvex energy landscapes. Even if outside this global small-slope class, the theorem localizes at any strictly stable path; perturb any strictly stable convex energy away from a compact neighborhood of its path by a nonnegative nonconvex bump, preserving exact H along path and drift. Unrestricted nonconvex path including energetic switching, hysteresis selection as θ→0, rate functions, infinite dimensions are genuinely different open directions, not solved by this result. Source §5 wording is generalization by controlling errors locally, not a formal universal conjecture including unstable points; the counterexample delineates the new theorem, not a claimed error of the original convex theorem.
