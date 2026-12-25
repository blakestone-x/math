# Directional high-frequency Fourier energy of bounded BV functions and three anisotropic hyperuniform covariance regimes

Release note: this copy updates audit/provenance status of the exact original SHA-256 bf4081cd6ba3d0956fc2960ccb6f71caf645120126f38f70532ea8f793d27ed9. The mathematical argument is unchanged. Independent review receipts accompany the manuscript.

Reviewed mathematical manuscript, 25 December 2026. Two independent internal mathematical audits passed. The result below extends the radial spectral variance theorems of Antezana–Levi–Marzo–Ortega-Cerdà (ALMO, arXiv:2606.08304v2, Theorems 1.1 and 1.4) to anisotropic spectra, and the radial Fourier-energy theorem of Beretti–Gennaioli (arXiv:2407.13347, Theorem 1.2 and Corollary 1.3) to an exact directional measure limit. We credit those results; no first radial theorem, first BV jump-product identity, or first classification by a spectral exponent is claimed. The proof uses the elementary directional translation jump formula underlying the internally audited finite-perimeter covariance companion (exact source SHA-256 12fb8e8b40e1c1a9d1c14a4ec3bc79fae0f359eaaa230b90706018c6de819b1f). In fact, the directional formula plus Schwartz Fourier inversion suffices; we need no spectral measure uniqueness or regular surface geometry. The probability theorem applies to general stationary random measures with a bounded continuous Fourier-side covariance symbol, including cases where the real-space reduced covariance measure has no finite first absolute moment. Two independent internal mathematical audits passed; further literature screening remains provisional.

## 1. Fourier energy tangent measure

Let d≥1, let f be real in BV(R^d)∩L∞(R^d), with BV including L¹ membership, and put

    f̂(ξ)=∫_{R^d} e^{i x·ξ} f(x) dx,
    m_f(dξ)=(2π)^(−d)|f̂(ξ)|² dξ.

Thus m_f is finite (f is L²), positive and even. Define its high-frequency rescaling on R^d by

    M_R(E)=R m_f(RE), R>0.

Write J_f for the approximate jump set, ν(x) for either oriented unit normal, and [f](x)=f^+(x)−f^−(x) for the associated signed trace jump. Under changing its orientation, ν changes sign and [f] changes sign, so [f]² and the unoriented normal line are well-defined. The measure

    Λ_f(E)=(1/(2π))∫_{J_f} [f](x)²
                         ∫_{R\{0}} 1_E(t ν(x)) dt/t² dH^(d−1)(x)

on R^d\{0} is Radon and even. Indeed [f]² is integrable on J_f because |[f]|≤2||f||∞ and ∫_J|[f]|≤|Df|(R^d), and the inner radial measure is finite on compact subsets off zero.

**Theorem 1.** As R→∞, M_R converges vaguely on R^d\{0} to Λ_f. Moreover, there exists a dimensional constant c_d such that for all R,r>0,

    M_R({|ξ|>r})≤ c_d ||f||∞ |Df|(R^d)/r.                       (1)

Consequently, for every continuous even A:S^(d−1)→R, one has

    lim_(R→∞) R∫_{|ξ|>R} A(ξ/|ξ|) m_f(dξ)
      = (1/π) ∫_{J_f} [f]² A(ν) dH^(d−1),                     (2)

and

    lim_(R→∞) (1/log R)∫_{1<|ξ|≤R} |ξ| A(ξ/|ξ|) m_f(dξ)
      = (1/π) ∫_{J_f} [f]² A(ν) dH^(d−1).                     (3)

Equation (2) is a complete angular refinement of the previously established radial high-frequency energy asymptotic. Since m_f is even, non-even angular weights may be included by replacing A with their even parts.

### Proof

The directional BV jump calculation states that for every z∈R^d,

    lim_(R→∞) R∫ |f(x+z/R)−f(x)|² dx
       = ∫_{J_f} [f]² |z·ν| dH^(d−1),                         (4)

and the normalized integral on the left is bounded by 2||f||∞|z||Df|(R^d). For completeness, slice by e=z/|z| when z≠0. On each relevant line the derivative is a finite signed measure μ, and the normalized squared increment of the one-dimensional BV function at displacement ℓ>0 has exact integral

    ℓ^(−1)∫(f_line(u+ℓ)−f_line(u))² du
       = ∬ (1−|s−t|/ℓ)_+ μ(ds) μ(dt).

This follows by the length of overlapping intervals and absolute Fubini. Dominated convergence yields Σ_{s} μ({s})², i.e. the sum of squared jumps on the line. The line bound 2||f||∞ Var(f_line) is integrable over the base space by the BV slicing theorem. Transverse jumps of the sections agree with the corresponding oriented ambient traces, and the area formula for orthogonal projection contributes |e·ν|. Multiplying by |z| proves (4), with z=0 trivial. The global bound also follows directly from the L¹ BV translation inequality. No differentiability or compact spatial support is required.

Plancherel gives the positive kernel identity

    ∫ (1−cos(z·ω)) M_R(dω)
       = (R/2) ∫ |f(x+z/R)−f(x)|² dx.

By (4), its limit is H(z)/2 with H(z)=∫_J[f]² |z·ν|, and its absolute value is bounded by ||f||∞ |Df|(R^d)|z|.

For each real even φ∈C_c^∞(R^d\{0}), Fourier inversion in the same convention gives φ(ω)=∫ k(z) cos(z·ω) dz with an even real Schwartz k. Since φ(0)=0, ∫k=0 and therefore

    φ(ω)=∫ k(z)(cos(z·ω)−1) dz.

Signed Fubini is justified when integrating against M_R by the preceding O(|z|) bound and Schwartz decay. The dominated convergence theorem proves

    lim_R ∫φ dM_R = −(1/2)∫ k(z)H(z) dz.                       (5)

On the other hand,

    ∫(1−cos(z·ω))Λ_f(dω)
      = (1/(2π))∫_J [f]² ∫_R (1−cos(t z·ν))/t² dt dH^(d−1)
      = H(z)/2,

using the elementary real integral ∫_R(1−cos(ut))dt/t²=π|u|. Tonelli applies since the integrand is nonnegative. The same Fourier inversion and Fubini (bounded by |z| times finite jump energy) show that the right side of (5) equals ∫φ dΛ_f. All non-even test functions reduce to even parts by symmetry.

For the uniform mass estimate (1), integrate ∫(1−cos(z·ω)) M_R(dω) against the centered Gaussian probability in z of covariance r^(−2)I. Its characteristic function turns the left side into ∫(1−exp(−|ω|²/(2r²)))M_R(dω). On {|ω|>r} the multiplier is at least 1−e^(−1/2). The right side is bounded by ||f||∞|Df| E|Z| = c'_d ||f||∞|Df|/r. Absorb 1/(1−e^(−1/2)) into c_d. This establishes (1) for arbitrary positive r and R, and uniform boundedness of M_R on each compact annulus. Smooth functions compactly supported off the origin approximate continuous test functions there uniformly; using the annular mass bound and local finiteness of Λ_f extends (5) to the asserted vague convergence.

Λ_f has zero mass on every sphere centered at the origin because the inner measure dt/t² has no point atoms. Thus for an annulus 1<|ω|≤b with b>1, multiplying by continuous angular A and by |ω| or by 1 is legitimate under vague convergence on a slightly larger compact annulus (boundary measure zero). For (2), first restrict to 1<|ω|≤b; then use (1) and the exact tail O(1/b) of Λ_f to let b→∞. The radial integral ∫_{|t|>1}dt/t²=2 gives the coefficient 1/π for even A.

For (3), the shell integral

    ∫_{R<|ξ|≤2R}|ξ|A(ξ/|ξ|) m_f(dξ)
     = ∫_{1<|ω|≤2}|ω|A(ω/|ω|) M_R(dω)

converges to (log 2)/π ∫_J[f]² A(ν), by vague convergence (the inner radial integral over 1<|t|≤2 equals 2 log 2). On each shell the absolute integral is bounded by 2R||A||∞m_f({|ξ|>R})≤2c_d||A||∞||f||∞|Df|, using (1) at rescaling parameter 1. Summing the dyadic shells with R=2^j, j=0,…,N−1, Cesàro convergence gives (3) along R=2^N. The leftover partial shell for arbitrary R has uniformly bounded integral, so its contribution divided by log R is negligible. This proves (3).

## 2. Stationary spectral model

Let X be a stationary nonnegative random measure on R^d with finite first intensity and locally finite second moments. Suppose that the covariance quadratic form on Schwartz real test functions admits a bounded continuous spectral symbol S:R^d→[0,∞), even, under this Fourier convention:

    Var X(f) = (2π)^(−d)∫ S(ξ)|f̂(ξ)|² dξ.                    (6)

This is an explicit assumption, not a property of all stationary random measures. It includes finite reduced covariance C=λ_Dδ₀+K with S=Ĉ, as in Krishnapur–Yogeshwaran arXiv:2411.08848v2, Eq. (2.3)/(2.6), without requiring a finite first absolute moment of K. More generally it includes any bounded continuous spectral density when (6) is normalized in the convention used.

The formula extends from smooth tests to real L¹∩L² functions: approximate in L¹ and L² by C_c^∞, and use the constant mean intensity to deduce X(f_j)→X(f) in L¹. For centered statistics, the bounded S in (6) controls squared L² differences by ||S||∞||f_j−f_k||²₂ by Plancherel. Thus the centered smooth approximation converges in L² to the centered statistic (by equality of limits in probability), and (6) extends, including finite variance. Polarization gives covariance as the corresponding real bilinear Fourier form.

For L>0 put X_L(f)=∫ f(x/L) X(dx). Scaling the Fourier transform gives exactly

    Var X_L(f)=L^d ∫ S(ξ/L) m_f(dξ).                           (7)

### Theorem 2: anisotropic hyperuniform scaling

For real bounded BV functions f,g, under (6) the following three regimes hold. In particular there is no isotropy assumption on S.

**Regime I.** If for some ε>0 we have S(ξ)=O(|ξ|^(1+ε)) as ξ→0, then

    lim_(L→∞) L^(1−d) Cov(X_L(f),X_L(g))
        = ∫_{J_f∩J_g} γ_S(ν) [f]_ν [g]_ν dH^(d−1),           (8)

where, on the unit sphere,

    γ_S(ν)=(1/π)∫_0^∞ S(tν) dt/t².

Here γ_S is finite, even, continuous and nonnegative, and γ_S(ν)=0 exactly when S is identically zero along the line Rν. The product of two oriented jumps uses aligned normals as in Section 1.

**Regime II.** If S(rθ)=r A(θ)+o(r), uniformly over the unit sphere as r↓0, with continuous even A≥0, then

    lim_(L→∞) [L^(1−d)/(log L)] Cov(X_L(f),X_L(g))
        = (1/π)∫_{J_f∩J_g} A(ν)[f]_ν[g]_ν dH^(d−1).          (9)

**Regime III.** If 0<α<1 and S(rθ)=r^α A(θ)+o(r^α) uniformly over the sphere, with continuous even A≥0, then

    lim_(L→∞) L^(α−d) Cov(X_L(f),X_L(g))
        = (2π)^(−d) Re∫ |ξ|^α A(ξ/|ξ|)
                        f̂(ξ) overline(ĝ(ξ)) dξ.             (10)

The fractional-energy integral is finite. In all three statements zero coefficients are allowed; no nondegenerate limiting law or power-law asymptotic on any smaller scale is asserted.

### Proof, Regime I

First take f=g. Multiplying (7) by L^(1−d) gives exactly ∫S(ω) M_L(dω). On compact annuli the vague convergence of Theorem 1 applies. Far from zero the mass O(1/r) and bounded S make the contribution uniformly vanish as the cutoff radius tends to infinity.

Near zero, take δ>0 in the region where S≤C|ω|^(1+ε), decompose 0<|ω|≤δ into shells δ/2^(j+1)<|ω|≤δ/2^j, j≥0. On each shell the function is bounded by C(δ/2^j)^(1+ε), and the mass by c_d||f||∞|Df|·2^(j+1)/δ by (1). The resulting sum is O(δ^ε) uniformly in L. There is no atom at ω=0 because m_f has a Lebesgue density. The limiting Λ_f has identical bounds, or directly radial integrability. This proves convergence of ∫S dM_L to ∫S dΛ_f, i.e. the variance version of (8).

The radial integral for γ_S is finite and continuous by the global boundedness and uniform near-zero upper bound; evenness and nonnegativity are immediate, and the line zero criterion follows by continuity. No real-space first-moment spectral identity is needed. When such covariance moment exists, the preceding finite-perimeter candidate independently verifies γ_S agrees with −1/2∫ |z·ν|K(dz).

### Proof, Regime II

From (7), the normalization is (L/log L)∫ S(ξ/L) m_f(dξ). Fix δ>0 small enough that the uniform slope error on 0<r≤δ is at most η r, for a given η>0. For sufficiently large L, split at radii 1 and δL.

On |ξ|≤1, L S(ξ/L) is bounded by C|ξ| uniformly, so the contribution before dividing by log L is O(1). On |ξ|>δL, the bounded symbol and mass estimate (1) at parameter R=1 give the same O(1/δ) bound.

On 1<|ξ|≤δL, the integrand L S(ξ/L) differs from |ξ|A(ξ/|ξ|) by at most η |ξ|. The latter absolute moment on this annulus is O(log L), uniformly for δ≤1, by the dyadic shell bound in Theorem 1. Its angular main term, divided by log L, converges by (3) to (1/π)∫_J [f]² A(ν), since log(δL)/log L→1 for fixed δ. The error divided by log L is O(η), with a constant independent of δ and η (for η≤1). Letting η↓0 proves the variance version of (9).

### Proof, Regime III

The tail bound (1) at R=1 implies ∫|ξ|^α m_f(dξ)<∞: split at 1 and use dyadic shells with geometric factor 2^{j(α−1)} on large frequencies. The uniform asymptotic and bounded S imply a global estimate S(ω)≤C|ω|^α for all ω (outside the given small ball enlarge the constant). Thus L^α S(ξ/L) is bounded by C|ξ|^α and converges pointwise for ξ≠0 to |ξ|^α A(ξ/|ξ|). Dominated convergence in (7) proves (10) for f=g.

### Bilinear form

In each regime apply the variance result also to f+g and f−g and use Cov(U,V)=(Var(U+V)−Var(U−V))/4. For the surface expressions this yields the product of aligned jumps on J_f∩J_g: up to H^(d−1)-null sets the common tangent planes agree on intersections, and both functions have approximate traces on the countably rectifiable union. On a jump set of only one function the other has equal traces almost everywhere (the approximate discontinuity set minus its jump set is H^(d−1)-null for BV); on shared jump sets the oriented jumps add or subtract. Cancellation in f±g simply makes that jump zero. The resulting expression is precisely (8) or (9). In Regime III ordinary Fourier polarization gives (10), and Cauchy–Schwarz with the finite α-moments ensures absolute convergence. This proves all claims.

## 3. Consequences and limits of scope

For indicators of any finite-volume finite-perimeter sets A₀,B₀, the surface formulas involve only shared reduced boundaries with positive sign for matching exterior normals and negative sign for opposing normals. In Regime I this extends the Krishnapur–Yogeshwaran smooth-domain surface coefficient to nonsmooth sets under the Fourier-side power condition, even if the covariance measure lacks a finite absolute first moment. The separate preceding audited companion established the different finite-first-moment setting and only boundedness of one of the two test functions. Here both test functions are bounded; we do not assert that one bounded factor is sufficient under an arbitrary spectral symbol.

Equation (2) is also a direct geometric observation: the evenized measure of surface normal directions, weighted by squared jumps, is recovered from high-frequency angular Fourier energy. For indicators of centrally symmetric convex bodies, this is the ordinary even surface area measure up to the displayed constant. The classical Minkowski uniqueness theorem then recovers such a body up to translation. This is a consequence of the formula and existing uniqueness theory, not a new geometric inverse uniqueness theorem.

The deterministic theorem has no hyperuniformity assumptions; it concerns every real bounded BV function. The probabilistic theorem assumes bounded continuous spectral density and specified uniform near-zero expansion. It does not assert a Gaussian limit, nor cover diffraction with singular spectral components or Bragg peaks, nor the general case of arbitrary slowly varying factors.

## 4. Prior-art record

[1] M. Krishnapur, D. Yogeshwaran, Stationary random measures: Covariance asymptotics, variance bounds and central limit theorems, arXiv:2411.08848v2, https://arxiv.org/pdf/2411.08848v2 ; Theorem 3.1(2) and exact covariance identity Eq. (2.3)/(2.6). Their Theorem 3.1 uses bounded open C¹ sets and finite absolute first covariance moment, with explicit general finite-perimeter expectation in following paragraph. Prior finite-perimeter companion is a dependency for the directional jump proof (reproduced here). Their Remark 4.4 etc. concerns CLT, which we do not claim here.

[2] J. Antezana, M. Levi, J. Marzo, J. Ortega-Cerdà, Functions of Bounded Variation and Point Processes, https://arxiv.org/pdf/2606.08304v2 , June 2026. Direct Thm1.1 gives radial Fourier multipliers and Thm1.4 gives bounded-BV variance for all three spectral regimes for isotropic hyperuniform unit-intensity point processes; they use the Fourier convention exp(−2πix·ξ). Those radial statements are prior. The present novelty candidate is the full anisotropic symbol and explicit normal-direction measure, with Fourier constants in exp(i x·ξ) convention and general covariance-symbol setting. The different radial constants are consistent after rescaling frequency.

[3] T. Beretti, L. Gennaioli, Fourier transform of BV functions and applications, https://arxiv.org/pdf/2407.13347 ; Theorem 1.2, Corollaries 1.3, 1.4, radial cutoff high-frequency weighted energy and L²-jump product, plus Fourier characterization of finite perimeter. Those are prior; (2) refines Corollary 1.3 by every continuous angular weight and (1) gives an elementary standard-type tail bound. The key distinct claim is the full annular measure limit with directional line measure, not discovery of radial Fourier jump energy.

[4] L. Ambrosio, N. Fusco, D. Pallara, Functions of Bounded Variation and Free Discontinuity Problems, Oxford 2000, DOI 10.1093/oso/9780198502456.003.0003, classical BV slicing, jump traces and rectifiable projection.

Conventional indexed searches (25 December 2026) for anisotropic hyperuniform covariance BV spectral normal direction; angular high-frequency Fourier jump measure; anisotropic extensions of arXiv:2606.08304; and anisotropic Beretti–Gennaioli formula returned the credited sources, general physical hyperuniformity reviews, and unrelated anisotropic fractional perimeter/sharp Fourier decay results. Direct primary PDFs [2] and [3] show radial hypotheses and no text match for “anisotropic”. WRS domain-indexed searches for these exact IDs and anisotropic BV Fourier names returned no exact result, but the direct WRS catalog URL was not reachable through the current search tool, and no full direct-catalog search is asserted. Independent mathematics audit completed; cached public WRS metadata scan zero relevant hits, current full-text access unconfirmed. Definitive priority and human acceptance remain pending. No claim of a separate named full open-conjecture solution is made for this generalization. 
