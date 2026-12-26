# The second Robin eigenvalue is not concave on convex domains: counterexamples in every dimension

**Current verification status (26 December 2026):** Two independent cold mathematical audits passed; see audit reports. Frozen original audited source SHA256 `5be7947fc76439f3b7525f556679c18554d0f0a04add0a9ebaef4fef79588803`. This editorial copy updates status and minor wording only, not the proof or theorem. External expert review and comprehensive novelty remain provisional.

26 December 2026. Two independent internal mathematical audits passed. Source Richard S. Laugesen, *The Robin Laplacian – spectral conjectures, rectangular theorems*, arXiv:1905.07658 https://arxiv.org/pdf/1905.07658 p7 Conjecture C asks whether α↦λ_2(Ω;α) is concave for α>0 on all bounded convex domains. The same question is explicitly repeated as "Robin second eigenvalue concavity" in the 2023 Oberwolfach workshop report OWR-2023-36 p83, https://publications.mfo.de/bitstream/handle/mfo/4070/OWR_2023_36.pdf?isAllowed=y&sequence=4#page=83. We give negative answer already for planar convex trapezoids and convex polytopes in all dimensions. We do not address the separate conjectures about shape extremizers or monotonicity of spectral ratio (the latter has already been resolved by Dai et al arXiv:2609.23544). Direct source and workshop retrieved, exact source-ID live blakestone-x/math search zero, conventional exact author/title/ConjC/concavity/trapezoid and indexed aiXiv/TrueTuring/LeftToSolve/WRS search no matching proof. Prior thin-domain form convergence and simple-eigenvalue perturbation theory are standard tools credited; no external first-priority or acceptance. A separate December 2026 arXiv:2612.28981 addresses shape optimization of second Robin eigenvalue with negative parameters, not this concavity question.

## Theorem
For every dimension d≥2 there is a bounded open convex polytope Ω⊂R^d and three positive Robin parameters α_-,α_0,α_+ with α_0=(α_-+α_+)/2 such that
λ_2(Ω;α_0)< [λ_2(Ω;α_-)+λ_2(Ω;α_+)]/2.
In dimension2 Ω may be chosen as an arbitrarily thin nonrectangular trapezoid with arbitrarily small relative taper. This is a strict violation of Laugesen Conjecture C. All parameters are genuinely positive, and a fixed domain is used for each inequality (vary α only). No numerical eigenvalue estimate needed.

## 1. Thin trapezoid and exact effective 1D limit
For 0<ε<1 put h(x)=1+εx, 0<x<1, and Ω_{δ,ε}={(x,y):0<x<1, 0<y<δ h(x)}. It is bounded convex, intersection of four affine open halfplanes, and its boundary Lipschitz. The Robin form at α=δβ (β≥0 fixed) is
q_{\delta,\beta}[v]=∫_{Ω}|\nabla v|² dxdy+δβ∫_{∂Ω}|v|² ds,
on H¹(Ω). Use pullback v(x,δh(x)s)=u(x,s) to the fixed unit square Q=(0,1)². Divide both mass and form by δ, so mass m(u)=∫_Q h(x)|u|² dxds independent of δ. Direct gradient and boundary calculations yield normalized form
\[
a_{\delta,\beta}(u)=\int_Q h\left|\partial_x u-\frac{s h'}{h}\partial_s u\right|^2 dxds
+\delta^{-2}\int_Q h^{-1}|\partial_s u|^2 dxds
+\beta\int_0^1 [|u(x,0)|^2+\sqrt{1+\delta^2(h')^2}|u(x,1)|^2] dx
+\beta\delta \int_0^1 [h(0)|u(0,s)|^2+h(1)|u(1,s)|^2]ds.
\]
This follows by the bi-Lipschitz coordinate map (for each fixed δ>0), Jacobian δh and chain rule; trace lengths of lower side dx, upper sqrt(1+δ²h'²)dx and end segments δh(0,1)ds. Both numerator and mass normalized by same δ, hence eigenvalues unchanged. β≥0 ensures all terms nonnegative.

For each fixed ε, β and k≥1,
\[
\lambda_k(\Omega_{\delta,\epsilon};\delta\beta)\longrightarrow \Lambda_k(\epsilon,\beta)\quad(\delta\downarrow0),
\]
where the right side is kth eigenvalue of the weighted 1D form
\[
a_{\epsilon,\beta}(U)=\int_0^1 h|U'|^2 dx+2\beta\int_0^1 |U|^2 dx,
\qquad m_\epsilon(U)=\int_0^1 h|U|^2 dx,\quad U\in H^1(0,1).
\tag{1}
\]
Proof by minmax only. For upper bound trial functions independent of s from first k eigenfunctions of (1) produce exactly limiting gradient, boundary main terms converging, and end terms vanishing; convergence of quadratic forms is uniform on the fixed finite-dimensional trial sphere, giving limsup. For lower bound let δ_j→0 realize liminf for kth value. Take first k eigenfunctions of normalized 2D form orthonormal in m. Their m-norms and energies uniformly bounded by preceding upper bound. Since h bounded away from0 and β≥0, transverse derivatives have L² norms O(δ_j). Longitudinal derivatives bounded by triangle inequality using first term and h'/h bounded. Thus u_i^j bounded H¹(Q); by weak H¹, strong L² Rellich and finite subsequence extraction, converge to functions U_i independent of s, orthonormal in mε. Top/bottom trace convergence in L² follows directly: for each x, |u(x,b)−∫_0^1 u(x,s)ds|²≤∫_0^1|∂_s u|² ds by fundamental theorem/Cauchy–Schwarz for b=0 or1. Vertical averages converge strongly in L², so traces converge; the coefficient sqrt(1+δ² h'²) tends uniformly1. First gradient term lower semicontinuous by weak derivative and transverse derivative strongly→0. Nonnegative end and transverse costs can be discarded. These facts hold for any fixed linear combination of k eigenfunctions. Hence a_{ε,β}(Σ c_i U_i)≤liminf a_{δ_j,β}(Σ c_i u_i^j)≤(liminf λ_k)Σ|c_i|², since quadratic form diagonal on orthonormal eigenfunctions. On the k-dimensional limit trial space minmax gives Λ_k≤liminf λ_k. This proves exact convergence, and needs no uniformity in β because only three fixed positive values used below.

## 2. Positive second derivative in effective problem for weak taper

Write weighted Hilbert space H_ε=L²(h dx). Let L_ε be nonnegative weighted Neumann operator with form ∫h|U'|² and natural Neumann endpoints (h positive). Its eigenvalues μ_j(ε), indexed j=0,1,2,... in increasing order, are simple by regular Sturm–Liouville uniqueness: an eigenfunction solves −(hU')'=μ hU, U'(0)=U'(1)=0, initial U(0) determines solution. μ_0=0 and ground constant; compact H¹→L² gives complete orthonormal eigenbasis. Let e_j^ε normalized real. At ε=0, μ_j=(jπ)², e_0=1, e_j=√2 cos(jπx), j≥1.

The effect of β in (1) is a bounded multiplication operator V_ε=2/h on Hε. Thus Λ_2(ε,β) is second eigenvalue of Lε+βVε. It is analytic near β=0 by simple isolated eigenvalue perturbation theory (regular Sturm–Liouville also gives simplicity for all β). The standard second derivative formula, from differentiating normalized eigenvector equation and expanding resolvent on orthogonal complement, is
\[
\partial_\beta^2\Lambda_2(\epsilon,0)=2\sum_{j\ne1}
\frac{|\langle e_j^\epsilon,V_\epsilon e_1^\epsilon\rangle_\epsilon|^2}{\mu_1(\epsilon)-\mu_j(\epsilon)}.
\tag{2}
\]
To derive without reliance on a sign convention: let eigenvector branch e with ||e||=1, real phase, e'⊥e. Differentiate (L+βV)e=Λe at0, project onto e_j (j≠1), obtaining ⟨e_j,e'⟩=⟨e_j,V e_1⟩/(μ_1−μ_j). First derivative Λ'=⟨e,V e⟩; second=2⟨e',V e⟩. Series absolutely converges because isolated gap and bounded V. Thus lower eigenmode contributes positively, higher eigenmodes negatively, unlike principal eigenvalue.

Subtract constant 2 from V_ε in all off-diagonal coefficients and write W_ε=(V_ε−2)/ε=−2x/(1+εx), uniformly tends to −2x. From (2),
\[
\frac{\partial_\beta^2\Lambda_2(\epsilon,0)}{2\epsilon^2}
\ge \frac{a_\epsilon}{\mu_1-\mu_0}
-\frac{b_\epsilon-a_\epsilon}{\mu_2-\mu_1},
\quad
a_\epsilon=|\langle e_0,W_\epsilon e_1\rangle_\epsilon|^2,
\quad b_\epsilon=\|W_\epsilon e_1\|_\epsilon^2-|\langle e_1,W_\epsilon e_1\rangle_\epsilon|^2.
\tag{3}
\]
Here b is total off-diagonal norm, and each higher denominator magnitude ≥μ_2−μ_1; signs give the stated lower bound.

As ε→0, μ_j(ε)→(jπ)² by simple form comparability: 1≤h≤1+ε implies each Rayleigh quotient between (1+ε)^−1 and (1+ε) times ordinary Neumann one; apply minmax. e_0,e_1 converge up to sign strongly L²(dx) to the corresponding unweighted functions: bounded form implies H¹ compactness; weak eigen-equation passes to limit by h→1 uniformly and eigenvalues convergence, strong L² and normalized mass, and simple limiting eigenvalue. Choose e_1 sign by positive first overlap, or note a,b sign-independent. Uniform Wε→−2x and h→1 give limits of a,b. Explicit integrals at ε0:
\[
|\langle1,x\sqrt2\cos\pi x\rangle|^2=8/\pi^4,\quad
\int_0^1 x\,2\cos^2 \pi x\,dx=1/2,\quad
\int_0^1 x^2\,2\cos^2\pi x\,dx=1/3+1/(2\pi^2).
\]
The last two are from 2cos²=1+cos2πx and integration by parts. Therefore a_0=4·8/π⁴ and b_0=4·(1/12+1/(2π²)). The lower bound in (3) converges to
\[
\frac{4}{3\pi^2}\left(\frac{32}{\pi^4}-\frac1{12}-\frac{1}{2\pi^2}\right)>0.
\tag{4}
\]
Strict positivity after multiplication by 12π⁴ is 384>π⁴+6π²; follows even from π²<10 (right side<160), for which π<22/7 suffices. Thus for every sufficiently small positive ε, \partial_\beta² Λ_2(ε,0)>0. This is a rigorous existence interval, not a floating-point assertion; taper can be arbitrarily small. By analyticity near0, second derivative remains strictly positive for all β in some positive interval (0,b_ε). Choose any equally spaced β_-,β_0,β_+ there, all >0, to obtain strict midpoint convexity
Λ_2(ε,β_0)< [Λ_2(ε,β_-)+Λ_2(ε,β_+)]/2.
This proves the effective one-dimensional mechanism: small asymmetric cross-section gives a positive contribution from coupling to the ground state that overwhelms all higher-state negative terms.

## 3. Transfer to actual planar convex trapezoid
Fix any sufficiently small ε and three β values as just proved. For each independently, thin-domain convergence in Section1 holds with same sequence δ→0. The strict midpoint violation has a fixed positive margin on the limiting weighted problem. Therefore for all sufficiently small δ>0, λ_2 of the one fixed Ω_{δ,ε} at α_i=δβ_i satisfies the same strict inequality, by convergence at the three points. All α_i positive and equally spaced; Ω convex and genuinely nonrectangular (ε>0). Hence conjecture false even in d=2. We do not need claim on curvature at a particular explicit numerical δ, nor uniform asymptotic over β; existence of a fixed domain and strict inequality is certified by actual limiting sequences.

## 4. Higher-dimensional convex polytopes
For d≥3 use Cartesian product Ω_{δ,ε}×(0,ℓ)^{d−2}, with ℓ=1/2 (or sufficiently small fixed length). This is a bounded convex polytope, and Robin eigenvalues at same parameter α separate additively as sums of factor eigenvalues. Indeed tensor product orthonormal eigenfunctions form a complete L² basis by Fubini, and product form is the sum of factor forms; coordinatewise integration and Robin traces verify eigen-equations. Thus λ_2 of product equals λ_1 factors sum plus smallest first gap among factors. At α_i=δβ_i, the interval Neumann limits as δ→0 are ground0 and gap π²/ℓ²=4π², by continuity in α. The planar gap tends to Λ_2(ε,β_i)−Λ_1(ε,β_i), near π² by the previous ε limit and small β choices. Shrink ε and β interval if needed so all three gaps <2π² (simple bounded perturb and continuity; this does not affect strict convexity). For every sufficiently small δ all interval gaps then exceed planar first gap, so product λ_2=planar λ_2+(d−2)interval λ_1. The interval λ_1(δβ_i)→0 at each point, hence the same strictly positive limiting midpoint violation survives. For fixed d choose δ small enough. All dimensions d≥2 disprove conjecture with same asymptotic construction.

## Scope and prior
The result resolves the all-convex-domain concavity conjecture negatively (even arbitrarily nearly parallel-sided thin trapezoids) while remaining consistent with prior concavity for symmetric domains whose second mode is odd and for rectangular boxes. We do not claim smallest/simple numerical dimensions, explicit optimized taper, positive gap monotonicity or spectral ratio. The nearby thin-domain reduction and simple eigenvalue perturbation formulas are standard; contribution is their exact use to obtain the strict positive curvature and transfer to fixed convex domains. Dedicated external priority search remains provisional; two independent internal cold mathematical reviews have passed. No asserted physical device implications.
