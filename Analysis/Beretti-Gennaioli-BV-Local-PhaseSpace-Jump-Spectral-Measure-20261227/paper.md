# Exact phase-space high-frequency jump measure for bounded BV functions
AI-assisted manuscript dated 27 December 2026. Two independent math/source audits passed; priority provisional.

## Source and internal dependency

Thomas Beretti and Luca Gennaioli, *Fourier transform of BV functions and applications*, arXiv:2407.13347v2 (2 Dec 2024), J. Funct. Anal. 292 (2027) 111700, DOI10.1016/j.jfa.2026.111700, Theorem 1.2 and Corollaries 1.3–1.4, prove isotropic exact weighted high-frequency energy and jump identities. Thomas Beretti, *The Fourier transform of planar convex bodies and discrepancy over intervals of rotations*, arXiv:2408.15412v3 (1 July 2025), Adv. Math. 503 (2026), 111220, DOI10.1016/j.aim.2026.111220, Lemma 3.5 p6 obtains two-sided order bounds for angular and dilation-averaged Fourier magnitude of planar convex bodies. Lemma 3.9 p8 discusses the separate pointwise spherical average and the perimeter constant. The latter is not settled by radially averaged statements.

**Mandatory internal prior credit:** our project already has the full global directional annular spectral measure and proof, *Directional high-frequency Fourier energy of bounded BV functions and three anisotropic hyperuniform covariance regimes*, 25 December 2026, https://github.com/blakestone-x/math/blob/c0c8bfcff30abe8c96eb98b5f464b5849b88bda3/Probability/Anisotropic-Hyperuniform-BV-Spectral-Three-Regimes-20261225/manuscript.md, Theorem 1. It uses exactly the unweighted directional squared-translation BV slicing formula and Schwartz inversion. That theorem is not new here. Global angular/dilation statements below are explicit consequences of that prior theorem; the distinct contribution is an exact **position-and-frequency phase-space Weyl measure**, resolving the jump location together with its conormal line, for general nonseparable test symbols. Conventional searches for BV jump semiclassical/Wigner measures and exact local high-frequency directional energy did not identify this statement; indexed repository query for Wigner BV jump semiclassical returned zero. Microlocal defect and semiclassical Wigner measures are of course classical tools. Priority remains provisional, and the present proof is intentionally elementary.

## 1. The phase-space law

Use the Fourier convention \(\hat u(\xi)=\int_{\mathbb R^d} e^{-2\pi i x\cdot\xi}u(x)dx\). Let d>=1 and let u be real in BV(R^d)∩L∞(R^d), where BV includes L¹ membership. Thus u∈L². Let J_u denote its approximate jump set, ν_u(x) either choice of unit jump normal, and [u](x)=u^+(x)−u^−(x) the trace difference in that orientation. The product [u]² and the unoriented line Rν_u are independent of this choice.

For any smooth compactly supported symbol
\[
 a\in C_c^\infty(\mathbb R_x^d\times(\mathbb R_\eta^d\setminus\{0\})),
\]
write
\[
 k(x,z)=\int_{\mathbb R^d}e^{2\pi i z\cdot\eta}a(x,\eta)\,d\eta .
\]
Define its Weyl operator at scale 1/R by
\[
 A_R u(x)=R^d\iint e^{2\pi iR(x-y)\cdot\eta}
                  a((x+y)/2,\eta)u(y)\,d\eta\,dy .
\]
Its quadratic form is understood by integration in η first, or equivalently by the absolutely integrable kernel expression below. This is the standard Weyl convention with momentum measured in the displayed Fourier-frequency units, not angular frequency.

**Theorem 1.** For every such real bounded BV function and every such symbol, not necessarily separable,
\[
 \lim_{R\to\infty} R\langle A_Ru,u\rangle
 =\frac{1}{4\pi^2}
  \int_{J_u}[u](x)^2
       \int_{\mathbb R\setminus\{0\}}a(x,s\nu_u(x))\frac{ds}{s^2}
        \,d\mathcal H^{d-1}(x). \tag{1}
\]
Here the pairing convention is \(\langle Au,u\rangle=\int (Au)\bar u\). The right side is the pairing with a positive Radon phase-space measure away from zero momentum, concentrated on the jump locations and their conormal frequency lines. It vanishes entirely for BV functions without jumps. Real even momentum symbols suffice, since both sides are unchanged on replacing a by \((a(x,\eta)+a(x,-\eta))/2\) when u is real. Complex symbols follow by taking real and imaginary components.

This is a genuine local law: the limiting measure on physical space and nonzero frequency simultaneously is
\[
 \mathcal M_u(dx,d\eta)
 =\frac{[u](x)^2}{4\pi^2}\mathcal H^{d-1}|_{J_u}(dx)
       \int_{\mathbb R\setminus\{0\}}\delta_{s\nu_u(x)}(d\eta)\frac{ds}{s^2}.
\]
Its spatial marginal on radial shells gives the local jump energy measure; its global frequency marginal gives the already established global annular measure, with the conversion of Fourier conventions. Since \([u]^2\le2\|u\|_\infty|[u]|\) and \(\int_{J_u}|[u]|\,d\mathcal H^{d-1}\le|Du|(\mathbb R^d)\), the measure is locally finite off zero frequency. The theorem is distributional convergence against smooth symbols, not vague convergence of positive prelimit Wigner measures: Wigner distributions need not be positive.

## 2. Weighted directional squared increments

We first upgrade the unweighted directional increment identity in the prior internal theorem to a weighted midpoint identity. For fixed z∈R^d and any bounded continuous scalar b on R^d, complex allowed, define
\[
 H_R(z;b)=R\int_{\mathbb R^d} b(x)
      |u(x+z/(2R))-u(x-z/(2R))|^2\,dx.
\]
Then
\[
 H_R(z;b)\ \longrightarrow\
 \int_{J_u}b(x)[u](x)^2|z\cdot\nu_u(x)|\,d\mathcal H^{d-1}(x). \tag{2}
\]
Uniform domination:
\[
 |H_R(z;b)|\le 2\|b\|_\infty\|u\|_\infty |z|\,|Du|(\mathbb R^d). \tag{3}
\]

Proof: z=0 trivial. Otherwise write e=z/|z|, ℓ=|z|/R, and apply classical BV slicing parallel to e. For almost every perpendicular base point p, the slice f(t)=u(p+te) is bounded one-dimensional BV with derivative signed measure μ. At almost every t the increment f(t+ℓ/2)−f(t−ℓ/2) equals μ((t−ℓ/2,t+ℓ/2]) (changes at endpoints occur on a null set for integration). Set b_p(t)=b(p+te). On that line, signed Fubini gives
\[
 \frac1\ell\int b_p(t)(f(t+\ell/2)-f(t-\ell/2))^2\,dt
 =\iint \frac1\ell\int_{[r-\ell/2,r+\ell/2]\cap[q-\ell/2,q+\ell/2]}
            b_p(t)\,dt\,\mu(dr)\mu(dq). \tag{4}
\]
The kernel is bounded by ||b||∞. It vanishes eventually for r≠q and tends to b_p(r) for r=q by continuity. The product total variation is finite on each relevant line, hence (4) converges to \(\sum_r b_p(r)\mu(\{r\})^2\). Only atomic derivative jumps remain. The left side is absolutely bounded by \(2\|b\|_\infty\|u\|_\infty\operatorname{Var}(f)\): use bounded increment and the BV L¹ translation inequality. This bound is integrable over p by the slicing theorem; use dominated convergence over p. Slice jump points correspond to the transverse ambient jump points with the same trace differences up to a sign, and integration of the slice sums contributes the projection Jacobian |e·ν| by the rectifiable area formula. Multiplication by |z| yields (2). Inequality (3) follows from the same slicing bound, and directly from \(\|\tau_hu-u\|_1\le|h||Du|\). These steps require no trace regularity or smooth boundary beyond the standard BV slicing theorem.

## 3. Proof by the midpoint kernel cancellation

Put \(u_\pm=u(x\pm z/(2R))\). Changing variables to midpoint x and displacement z/R in the Weyl form gives exactly
\[
 R\langle A_Ru,u\rangle=R\int dx\int dz\, k(x,z)u_+u_-. \tag{5}
\]
The inverse-frequency kernel k has rapid z-decay uniformly in x, as do all x derivatives, and compact x support. Thus (5) is absolutely integrable for each R: Cauchy–Schwarz of the translated u factors gives bound ||u||₂² times an integrable function of z.

Because a(x,0)=0, \(\int k(x,z)dz=0\) for every x. In (5) use
\[
 u_+u_-=\tfrac12(u_+^2+u_-^2)-\tfrac12(u_+-u_-)^2 .
\]
After changes of x in the averaged squares and subtracting \(u(x)^2 k(x,z)\), which integrates to zero, their contribution equals
\[
 \frac R2\int dz\int dx\,u(x)^2
 \{k(x-z/(2R),z)+k(x+z/(2R),z)-2k(x,z)\}.
\]
For all z and R this is absolutely bounded after x integration by
\[
 \frac{C}{R}\|u\|_2^2\int |z|^2
       \sup_x\|D_x^2 k(x,z)\|\,dz=O_a(R^{-1}).
\]
Indeed the central second difference has size at most \(|z|^2/(4R^2)\sup_x\|D_x^2 k(x,z)\|\). This exact midpoint cancellation is why spatial variation in the symbol creates no additional term at this order.

The remaining term in (5) is \(-\frac12\int H_R(z;k(\cdot,z))dz\). For each fixed z equation (2) applies to the continuous bounded kernel in x; equation (3) and uniform Schwartz decay supply integrable domination in z. Consequently
\[
 \lim_R R\langle A_Ru,u\rangle
 = -\frac12 \int_{J_u}[u](x)^2
      \int_{\mathbb R^d}k(x,z)|z\cdot\nu_u(x)|\,dz
      \,d\mathcal H^{d-1}(x). \tag{6}
\]
All interchanges here are absolutely justified by finite jump energy and the |z|-weighted Schwartz bound.

For each x,ν we identify the inner integral without requiring distributional ambiguity at zero frequency. The elementary identity
\[
 \int_{\mathbb R}(1-\cos(2\pi s\,z\cdot\nu))\,\frac{ds}{s^2}
       =2\pi^2|z\cdot\nu|
\]
holds by the standard integral \(\int_{\mathbb R}(1-\cos t)/t^2\,dt=\pi\). Fourier inversion, a(x,0)=0, and the even part in η give
\[
 -\frac12\int k(x,z)|z\cdot\nu|\,dz
 =\frac1{4\pi^2}\int_{\mathbb R}
       \frac{a(x,s\nu)}{s^2}\,ds .
\]
To check this use \(\int k(x,z)(\cos(2\pi s z\cdot\nu)-1)dz=\tfrac12(a(x,s\nu)+a(x,-s\nu))\). Signed Fubini is justified by the displayed cosine-defect integral and integrable \(|z||k|\). The integral in s of a is finite because its support avoids zero uniformly in x. Substitution into (6) proves (1). This argument does not rely on abstract microlocal compactness or subsequence uniqueness.

## 4. Bilinear and local observables

For real u,v∈BV∩L∞ and real a, Weyl A_R is selfadjoint (kernel symmetry). Polarizing the quadratic theorem gives the exact limit for \(R\,\operatorname{Re}\langle A_Ru,v\rangle\), with [u]² replaced by the product of aligned trace jumps on \(J_u\cap J_v\). Indeed the countably rectifiable jump sets have parallel unoriented normals at H^{d−1}-almost every common point; use the same oriented line normal there. On one-only jump portions the other function has equal approximate traces almost everywhere (up to the standard H^{d−1}-null exceptional set). Therefore the jump square of u+v minus those of u,v gives exactly 2[u]_ν[v]_ν on their intersection, also when opposite jumps cancel. This statement is for the real symmetric bilinear form, not an unjustified claim for the imaginary part of a general cross-Wigner transform.

For a window χ∈C_c^\infty(R^d), χu is bounded BV and its jumps are χ(x)[u](x) with the same normals away from zeros. The already proved global theorem applied to χu yields the true localized Fourier energy, consistent with (1) for χ²(x) times a pure frequency symbol. This gives a nonnegative windowed version without requiring Wigner positivity. The local phase-space theorem is stronger than separately treating one window and one direction because a can be arbitrary smooth, nonseparable and jointly dependent on x and η. Spatially localized anisotropic observables are thus determined exactly by the signed-normal jump geometry, not by the continuous or Cantor parts of Du.

## 5. Exact angular and dilation average (explicit prior-derived consequence)

In the 2π Fourier convention, the prior global annular theorem states
\[
 M_R(B)=R\int_{\xi/R\in B}|\hat u(\xi)|^2\,d\xi
 \ \xrightarrow{\mathrm{vague}}\ 
 \frac1{4\pi^2}\int_{J_u}[u]^2\int_{\mathbb R}\mathbf1_B(s\nu)\frac{ds}{s^2}\,d\mathcal H^{d-1}.
\]
It also proves \(M_R(\{|\eta|>r\})\le C_d\|u\|_\infty|Du|/r\). Both are already public Dec25. For an angular continuous g (or bounded Borel g whose discontinuities have zero measure under the symmetrized squared-jump normal distribution), any q>1 gives
\[
 R^{1-q}\int_{|\xi|\le R}|\xi|^qg(\xi/|\xi|)|\hat u(\xi)|^2d\xi
 \longrightarrow \frac1{4\pi^2(q-1)}
     \int_{J_u}[u]^2(g(\nu)+g(-\nu))\,d\mathcal H^{d-1}. \tag{7}
\]
Proof: this is the global measure integrated against \(|\eta|^q g(\eta/|\eta|)\mathbf1_{|\eta|\le1}\). Away from zero, portmanteau for the finite annular measure gives convergence; the sphere radius1 has zero limit mass. The deleted small ball of radius ε costs O(ε^{q−1}) uniformly by dyadic shells and the tail bound. The radial limit integral is \(\int_0^1 s^{q-2}ds=(q-1)^{-1}\). There is no hidden regularity or positive curvature assumption.

Take u=1_E for any measurable E of finite measure and perimeter in R^d. Let S_E be its reduced-boundary unit normal measure on S^{d−1}, so \(S_E(g)=\int_{\partial^*E}g(\nu)d\mathcal H^{d-1}\). For g as above, using \(\widehat{1_{\delta E}}(\rho\omega)=\delta^d\widehat{1_E}(\delta\rho\omega)\) and ordinary unnormalized surface-area measure dσ,
\[
 \rho^{d+1}\int_{S^{d-1}}g(\omega)\int_0^1
      |\widehat{1_{\delta E}}(\rho\omega)|^2\,d\delta\,d\sigma(\omega)
  \longrightarrow\frac{S_E(g)+S_E(g(-\cdot))}{4\pi^2d}. \tag{8}
\]
Indeed substitute r=δρ: the left side is
\(\rho^{-d}\int_{|\xi|\le\rho}|\xi|^{d+1}g(\xi/|\xi|)|\widehat{1_E}(\xi)|^2d\xi\).
This is (7) with q=d+1. For the full sphere g=1, the constant is Per(E)/(2π²d). In dimension 2 for a convex body and a rotation interval I whose endpoints are not atoms of its surface-area measure or its reflection, g=1_I gives exactly \([P_E(I)+P_E(I+\pi)]/(8\pi^2)\), compared to Beretti Lemma3.5's two-sided order. At intervals whose endpoints carry normal atoms (e.g. a facet normal), this formula is not asserted; weak convergence alone does not decide how boundary angular mass is split. No formula for an undilated spherical pointwise limsup follows. The explicit angular asymptotic is a short application of the Dec25 theorem, not a new independent global result.

In particular for convex E the unwindowed limiting normal measure only recovers the **even** part of the surface-area measure; it generally cannot recover the full shape. Spatial localization in (1) resolves where the unsigned normals occur and gives exactly the boundary jump-energy locations. There is no claim here of uniqueness of E from global modulus alone or of reconstructing a shape from finitely many approximate measurements.

## 6. Review and prior scope

- BG (2024/2027) isotropic jumps, including cross-jump identity, are direct prior and credited. Dec25 internal global angular measure and the same unweighted slicing mechanism are also exact prior, not re-counted.
- The author Beretti's Dec2 2026 Bologna seminar https://seminari.dm.unibo.it/mat/seminars/2026/12/02/thomas-beretti explicitly discusses BV averaged jump energy and the challenge of extending beyond BV to a suitable frequency-based space; no claim to resolve that broader Tartar/Besov problem.
- Conventional searches for a local Weyl/Wigner jump-energy identity for all bounded BV, conormal semiclassical jump measures, and finite-perimeter phase-space origin localization found classical microlocal measure literature, the BV slicing references, and BG's scalar identities, no exact statement. The argument here relies on the elementary local weighted slice identity, not a claim of a novel Wigner method. Direct specialist registry screening remains provisional.
- Source 2408.15412 exact open pointwise constant after Lemma3.9 remains separate; the companion pointwise theorem is restricted to C¹ convex bodies. The present result does not establish pointwise spherical decay bounds for general sets.
- Audit needs check Weyl midpoint sign/scale, weighted slice diagonal limit and area factor, actual cancellation of averaged squares, exact 1/(4π²) normalization, real bilinear scope, and angular null-boundary conditions. No public publication or external contact.


**Prior/local-window clarification:** Beretti–Gennaioli arXiv:2407.13347v2 Eq.4.3 p14 already evaluates the isotropic radial dilation integral for g=1; this and the internal Dec25 global angular result are prior. The distinct theorem here is the nonseparable position-and-frequency Weyl symbol limit. Local multiplication windows χ used with χ² are real-valued smooth compactly supported functions.
