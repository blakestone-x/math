# Li–Zhao local commutator conjecture: sharp slowest-eigenmode obstruction

Internally audited theorem, not priority-settled or externally accepted. Pure mathematical spectral theorem, no device assertion.

## Source and exact scope

Hui Li and Weiren Zhao, *Metastability for the dissipative quasi-geostrophic equation and the non-local enhancement*, arXiv:2107.10594v1 (22 July 2021), latest currently indexed as v1: https://arxiv.org/abs/2107.10594 ; direct text https://arxiv.org/pdf/2107.10594v1. Section 1.3 defines local comparator \(L^S_{\alpha,\nu,s}=\nu(-\Delta_\alpha)^s+i\alpha\cos y\), \(\Delta_\alpha=\partial_{yy}-\alpha^2\), \(A^S=\sin y\), periodic y, fixed \(|\alpha|\ge c_0>1\), \(s\in(0,1]\). Section 2.2, physical pp. 5–6, conjectures a uniform two-sided comparison of \(\|\sin y\,\hat\theta_\lambda\|_2\) with \(\|\hat\theta_\lambda\|_{H^{-1}}\) for its local spectral eigenfunction; it specifies "largest real part" for eigenvalue of the positive-diffusion operator. This eigenvalue does not exist for s=1. The natural repair selects minimum real part of L, equivalent to largest real part of −L (slowest decay). We disprove even the repaired local conjecture for s=1, every fixed nonzero α; no conclusion about nonlocal commutator conjecture or proved decay estimates.

Published version Commun. Math. Phys. 401 (2023), 1383–1415, DOI https://doi.org/10.1007/s00220-023-04671-3. Latest arXiv includes conjecture; full journal text could not be inspected, hence no claim it remains verbatim there. Direct source/latest check, conventional author/title and conjecture search, specialty indexed exact source searches (AI Proof Watch, WRS, Hexagon, etc.), live blakestone-x/math source-ID code query and direct Project Diderot search for “non-local enhancement”, “enhanced dissipation”, “2107.10594” showed no exact source-specific prior. Diderot broad “Li Zhao” matches not used as precise gate. Finite screening, not assurance of priority.

Classical related prior is substantial: Raphaël Henry, *On the semi-classical analysis of Schrödinger operators with purely imaginary electric potentials in a bounded domain*, https://arxiv.org/abs/1405.6183, leftmost eigenvalues governed by complex harmonic oscillator near critical points; Hitrik, *Boundary spectral behavior for semiclassical operators in one dimension*, https://arxiv.org/abs/math/0401288; related recent bounded-domain purely imaginary spectral asymptotics arXiv:2607.07301. Imaginary Mathieu spectral problem also has prior. Complex oscillator spectrum classical (Davies, *Linear Operators and their Spectra*, §14.5; Pravda-Starov DOI 10.1112/S0024610706022952). No claim of new harmonic approximation generally. Specific conclusion compares actual slowest right eigenfunction's negative Sobolev norm to its local commutator norm with exact coefficient, via direct periodic contour-resolvent proof, avoiding unverified boundary assumptions or inference from pseudomodes.

## Theorem

On circle length 2π, Lebesgue L² normalization, fix α≠0. Write a=|α|, h=√ν, \(\|u\|_{H^{-1}}^2=\sum_{m\in\mathbb Z}(1+m^2)^{-1}|\widehat u_m|^2\), \(\widehat u_m=(2\pi)^{-1/2}\int u(y)e^{-imy}dy\). Let normalized \(u_\nu\) be any eigenfunction of \(L^S_{\alpha,\nu,1}\) at an eigenvalue of least real part. This eigenvalue exists, and as ν→0,
\[
\min \Re \sigma(L^S_{\alpha,\nu,1})\sim \tfrac12\sqrt a\,\sqrt{\nu},
\quad \|\sin y\,u_\nu\|_2\sim a^{-1/4}\nu^{1/4},
\]
\[
\|u_\nu\|_{H^{-1}}\sim \frac{(4\pi)^{1/4}a^{-1/8}}{\sqrt{2\pi}}
\left(\sum_{m\in\mathbb Z}(1+m^2)^{-1}\right)^{1/2}\nu^{1/8}.
\]
Exact ratio:
\[
\frac{\|\sin y\,u_\nu\|_2}{\|u_\nu\|_{H^{-1}}}
\sim \frac{\pi^{1/4}a^{-1/8}}{(\sum_m(1+m^2)^{-1})^{1/2}}\nu^{1/8}.
\]
The lower bound fails. For α-adapted norm use weights (α²+m²)^−1 instead, same exponent. The zero-mode-omitted seminorm likewise has the same conclusion, with modified finite positive sum. No claim uniform for α growing with ν.

## 1. Periodic spectrum and localization

Conjugation treats α<0. For α>0 subtract h²α² from L and put \(P_h=-h^2\partial_y^2+iV\), \(V(y)=\alpha\cos y\), domain H² periodic. Bounded perturbation gives compact resolvent (far-negative real shift invertible via Neumann series). Each spectral point is eigenvalue, imaginary parts lie in [−α,α], real parts nonnegative. For each fixed h>0, choose disjoint circles of fixed radius r>α around h²m² for sufficiently large positive integers m; distance to any unperturbed eigenvalue at least r on circles. Along perturbation homotopy t iV, t∈[0,1], Neumann inversion on these circles by \(\|tV\|/r<1\). Riesz projection rank constant, equals 2 at t=0. Thus eigenvalues of arbitrarily large real part. Spectrum discrete with bounded imaginary parts, so minimum real part attained, maximum nonexistent.

Suppose \(P_hu=(A+iB)u\), \(\|u\|_2=1\), A≤Ch. Pair with u:
\[
h^2\|u'\|^2=A,\quad B=\int V|u|^2.
\]
Put δ=α−|B| and \(w^2=\|(V-B)u\|^2\). Imaginary part of eigen-equation paired with (V−B)u after derivative integration by parts gives
\[
w^2\le h^2\|V'u\|\|u'\|\le C h^{3/2}\sqrt\delta,
\]
since \(\|V'u\|^2=\alpha^2-\int V^2|u|^2\le\alpha^2-B^2\le2\alpha\delta\). δ,w>0 because concentration on a measure-zero level set cannot hold for normalized u. Thus \(w\le C h^{3/4}\delta^{1/4}\).

If δ≥Kh for sufficiently large fixed K then 2w≤δ/2. Band \(\{|V-B|\le2w\}\) has length ≤ \(C_\alpha w/\sqrt{\delta}\) because \(|V|\le\alpha-\delta/2\) on band and \(|V'|\ge c_\alpha\sqrt\delta\) on each of two monotone cosine segments. Chebyshev gives ≥3/4 squared norm inside. Elementary periodic 1D Sobolev bound \(\|u\|_\infty^2\le C(\|u\|^2+\|u\|\|u'\|)\le Ch^{-1/2}\) implies
\[
3/4\le C h^{-1/2}w/\sqrt\delta\le C(h/\delta)^{1/4}.
\]
With complementary δ<Kh this establishes δ=O(h), w=O(h).

Pick \(y_0=0\) if B≥0, \(y_0=\pi\) otherwise; representative \(z=y-y_0\in[-\pi,\pi]\). Exact variance decompositions:
\[
\int(1-\cos z)|u|^2=\delta/\alpha,\qquad
\int(1-\cos z)^2|u|^2=(w^2+\delta^2)/\alpha^2.
\]
Since \(1-\cos z\ge cz^2\), obtain \(\int z^2|u|^2=O(h),\int z^4|u|^2=O(h^2)\).

## 2. Blowup and oscillator eigenvalue characterization

On expanding interval \(|x|\le\pi/\sqrt h\), put \(v_h(x)=h^{1/4}u(y_0+\sqrt h\,x)\); extend by zero for L² considerations only. Norm one, interval derivative L² bounded, second/fourth squared-mass moments uniformly bounded. Local Rellich plus tail second moment give subsequential strong L² convergence to norm-one v and local weak H¹. Selected endpoint fixed on a further subsequence. Extract \(\zeta_h=(A+iB-iV(y_0))/h\to\zeta\), bounded by above estimates. Compactly supported tests in scaled equation yield
\[
-\partial_x^2v+\beta^2 x^2v=\zeta v,\qquad
\beta^2=iV''(y_0)/2,\ \Re\beta>0.
\]
Fourth moment gives x²v∈L²; distribution equation then v''∈L², hence H². At y0=0, β=√α(1−i)/2; at π conjugate.

Classical oscillator eigenvalues must be (2n+1)β, n≥0, ground eigenspace span exp(−β x²/2). To see directly: Hermite functions \(g_n=e^{-\beta x^2/2}H_n(\sqrt\beta x)\) satisfy eigen-equation by differentiation. Conjugates are adjoint test eigenfunctions; integration by parts valid in H² with x² weighted L². The conjugate functions are complete: orthogonality to all means v has zero moments against e^(−β x²/2) times every polynomial. Fourier transform of this Gaussian-weighted v is entire (Cauchy–Schwarz with Gaussian for complex arguments/derivatives), derivatives at zero all vanish, hence transform identically zero, v=0. Eigenfunction at ζ other than (2n+1)β is orthogonal to all conjugate functions, impossible. At ζ=β, ground pairing \(\int e^{-\beta x^2}dx=\sqrt{\pi/\beta}\ne0\) permits subtracting a multiple of g₀ to annihilate ground pairing too; all higher pairings already vanish. Completeness gives ground simplicity. These steps suffice for our spectral exclusion argument.

## 3. Actual eigenvalue existence, not pseudomodes

Fix endpoint y0 and small ε>0 with circle \(\Gamma:|\zeta-\beta|=\varepsilon\) containing no model eigenvalue on contour. For all small h prove \(z_h(\zeta)=iV(y_0)+h\zeta\) belongs to resolvent set of P_h for all ζ∈Γ, and
\[
\sup_{\zeta\in\Gamma}\|(P_h-z_h(\zeta))^{-1}\|\le C_\varepsilon/h.
\]
Fredholm index zero (factor via far-negative resolvent point, compact difference) reduces to lower bound ch on residual norms for unit domain vectors. Contradiction otherwise gives sequence h→0, normalized u, ζ_h∈Γ, residual r=o(h). Real energy identity gives h²||u'||²=O(h); imaginary part directly gives \(\int V|u|²=V(y_0)+O(h)\). Set \(B=\int V|u|²\), δ=O(h). Test with (V−B)u as previously: mismatch B−Im z cancels since \(\int (V-B)|u|²=0\), residual error ≤o(h)w. Thus \(w²\le Ch²+o(h)w\), w=O(h). Both moments and compact blowup apply with same endpoint. Scaled residual goes to 0; yields norm-one oscillator eigenfunction at a limit ζ∈Γ, impossible. Uniform contour bound follows.

Fixed smooth cutoff equal one near y0, compactly supported in representative, applied to scaled normalized oscillator ground \(g=(\Re\beta/\pi)^{1/4}e^{-\beta x²/2}\), gives normalized periodic domain vector φ_h with residual
\[
\|(P_h-iV(y_0)-h\beta)\phi_h\|=o(h).
\]
Indeed Taylor \(V(y_0+z)=V(y_0)+V''(y_0)z²/2+O(z⁴)\), Gaussian moments remainder O(h²), cutoff derivative terms exponentially small. Alone a pseudomode would not prove existence; contour bound supplies implication. Resolvent identity
\[
(z-P_h)^{-1}\phi_h=(z-z_h(\beta))^{-1}
[\phi_h+(z-P_h)^{-1}(P_h-z_h(\beta))\phi_h].
\]
Integrate over positive contour length 2πhε, distance from center hε, resolvent norm O(h^-1). Riesz projection sends φ_h to φ_h+o(1), hence nonzero, actual eigenvalue inside circle.

Since ε arbitrarily small, least real part divided by h has limsup ≤Reβ=√α/2. Thus every slowest right eigenfunction satisfies section 1 uniformly; subsequential limits in section 2 have Reζ≤Reβ, forcing ζ=β and ground g up to phase. Both endpoints allowed. All subsequences give same spectral real-part limit. Added scalar h²α² negligible.

## 4. Exact norm asymptotics

Fourth-moment tightness and local strong L² give \(\|xv_h\|²\to\|xg\|²=(2\Re\beta)^{-1}\) along each convergent blowup subsequence. On expanding interval, \(|\sin(y_0+\sqrt h x)|/\sqrt h\le|x|\), converges to |x| locally. Fourth-moment bound controls tails, hence \(\|\sin y\,u\|/h^{1/2}\to(2\Re\beta)^{-1/2}=\alpha^{-1/4}\).

L¹ tails uniformly controlled:
\[
\int_{|x|>R}|v_h|\le
(\int x^2|v_h|²)^{1/2}(\int_{|x|>R}x^{-2}dx)^{1/2}=O(R^{-1/2}).
\]
Local strong L² thus gives global L¹ convergence. For each fixed integer m on representative centered at y0,
\[
h^{-1/4}e^{imy_0}\widehat u_m=(2\pi)^{-1/2}\int v_h(x)e^{-im\sqrt h x}dx
\to(2\pi)^{-1/2}e^{i\varphi}\int g .
\]
Uniform L¹ bounds dominate scaled squared Fourier terms against summable weights (1+m²)^−1; dominated convergence gives H^-1 coefficient. Explicit absolute Gaussian integral:
\[
|\int g|=(\Re\beta/\pi)^{1/4}\sqrt{2\pi/|\beta|}
=(4\pi)^{1/4}\alpha^{-1/8},
\]
independent of endpoint/phase. Every subsequence has further subsequence with identical limits, so arbitrary choices of slowest eigenvectors obey these limits. Conjugation α<0. Dividing yields ratio ν^{1/8} times displayed positive constant. Mechanism: negative Sobolev norm dominated by low Fourier coefficients of the concentrated Gaussian, whose scaled integral is nonzero; commutator vanishes linearly at localization point.

## Scope and independent audit

Literal positive-operator largest-real-part typo is distinct from counterexample to intended slowest-decay conjecture. Local comparator s=1 suffices to disprove any universal local uniform assertion including s=1. Fractional 0<s<1 and genuinely nonlocal eigenmode claim not inferred. This does not contradict proved metastability/enhanced dissipation results. Full journal wording remains unverified. Prior harmonic-oscillator theory explicitly credited; exact periodic norm ratio and source-specific counterexample are the contributions. Two independent cold mathematical/source audits passed, including the contour estimate, adjoint oscillator completeness, and source quantifiers. External review and priority remain provisional.