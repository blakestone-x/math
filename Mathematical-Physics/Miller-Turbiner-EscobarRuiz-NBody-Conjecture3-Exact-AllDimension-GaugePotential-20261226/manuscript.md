# Exact all-dimensional n-body gauge potential and Bures–Wasserstein geometry: Miller–Turbiner–Escobar-Ruiz Conjecture 3

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical and primary-source checks: [prior-audit.md](prior-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 ff22cf5a39b34ca552b1d25b91ccbcfb0abe943e3a5db7e8c77db8628a197ccd. Historical candidate wording below describes pre-audit state; internal audit complete. Novelty and external review remain provisional. See [priority review](priority-screen.md).

Candidate Dec26 2026, independent review required. This is a compounding companion to our explicit Grinberg–Olver mixed determinant/weighted simplex volume factor theorem. Source W. Miller Jr, A. V. Turbiner and M. A. Escobar-Ruiz, *The quantum n-body problem in dimension d≥n−1: ground state*, arXiv:1709.01108, https://arxiv.org/pdf/1709.01108, J.Phys.A 51 (2018) 205201, DOI10.1088/1751-8121/aabb10, physical pp20–21 Conjectures2–3 and Eqs(44)–(47). Conjecture3 asks exact gauge rotation to Laplace–Beltrami plus a special effective potential with two polynomial ratios through F₁,F₂. Grinberg–Olver arXiv:1802.02900v4 §5 separately asks for the geometric structure of this Riemannian manifold. We give the full gauge and the two polynomial ratios explicitly via the eigenvalues of the mass-whitened Gram matrix, and identify the metric as a rescaled Bures–Wasserstein metric. Standard Gram quotient geometry, Wishart generator and QR density are classical, not claimed new. The real Bures volume density itself appears in Menon et al., *Gibbs measures for the semidefinite program*, https://www.dam.brown.edu/people/menon/publications/sdp.pdf, p11 (independent audit identified; bibliographic/source check pending). No self-adjointness across the boundary, ground-state spectrum, or singular lower-dimensional continuation claim.

## 1. Exact statement and normalization

Let n≥2, r=n−1, a≥r the ambient Euclidean dimension (source d), masses m_i>0, α_i=1/m_i. Let X be the a×r relative position matrix of columns p_i−p_n, G=X^T X, K=diag(α₁,...,α_r)+α_n 11^T, H=K^{-1/2} G K^{-1/2}. Work on the open full affine rank configuration cone, H>0. Let λ₁,...,λ_r>0 be its eigenvalues, possibly repeated, and set t=a−r. Write S(λ)=∏_{i<j}(λ_i+λ_j). All sums over empty sets are zero, products one.

In the exact source normalization, the radial differential operator Δ_rad is the restriction of the positive-sign kinetic operator (1/2)∑_i α_i Δ_{p_i} to functions of squared pairwise distances, equivalent to (1/2)Δ_Y on functions of H=Y^T Y where Y=X K^{-1/2}.

**Theorem.** Its contravariant metric in Frobenius coordinates on SPD_r is J_H:Z↦HZ+ZH. Its covariant metric is

 g_H(U,V)=tr(U J_H^{-1}(V))=2 g_H^{BW}(U,V),

where g^{BW}=1/2 tr(U J_H^{-1}(V)) is the standard real Bures–Wasserstein Riemannian metric. Thus the Euclidean distance cone interior with the actual source metric is globally linearly coordinatized by twice the Bures–Wasserstein metric; its geodesic distance is √2 times the usual Bures–Wasserstein distance (if desired the standard known formula follows).

The source F₁ (square full simplex volume) is a positive constant depending only on masses and n times det H. Its F₂ from Conjecture2 is likewise a positive mass-dependent constant times S(λ), by our explicit determinant factor companion. Hence, up to a physically irrelevant positive constant,

 Γ=F₁^{(r−a)/4} F₂^{-1/4}=(det H)^{-t/4} S(λ)^{-1/4}.

On smooth functions on SPD_r, the full differential-expression identity is

 Γ^{-1} Δ_rad Γ = Δ_g − V_eff,

where the effective potential, in the source's normalization, is exactly

 V_eff = [t(t−2)/8] ∑_i 1/λ_i
       + (3/8)∑_{i<j} 1/(λ_i+λ_j)
       + (1/2)∑_{i<j<k}
         (λ_iλ_j+λ_iλ_k+λ_jλ_k)/
         [(λ_i+λ_j)(λ_i+λ_k)(λ_j+λ_k)].                       (1)

This is finite and symmetric for all λ>0, including repeated eigenvalues. The last two terms form a nonnegative function, independent of ambient a. The t(t−2) factor matches exactly the source (a−n+1)(a−n−1). For a=r or r+2 the first term vanishes, and for a=r+1 it is negative in general. This answers the precise gauge and two-denominator structure of Conjecture3, not a statement about global operator domains at the cone boundary.

## 2. Exact coordinates and metric, pushforward density, gauge

For any smooth function depending only on differences X, ∂_{p_i}=∂_{X_i} for i≤r and ∂_{p_n}=−Σ_j∂_{X_j}. Thus the full kinetic differential expression becomes (1/2)Σ_{i,j} K_ij ∇_{X_i}·∇_{X_j}. Under Y=X K^{-1/2}, direct linear chain rule changes its covariance to I, giving (1/2)Δ_Y. Squared distances determine G linearly via polarization, and G↦H is invertible linear congruence. Thus this is exactly the source radial operator, not a different stochastic model or special symmetric initial states. On functions f(H), with Frobenius gradient Z=∇_H f symmetric, differential dH=dY^T Y+Y^T dY gives ∇_Y(f∘H)=2YZ. Its second-order coefficient on a gradient Z is (1/2)||2YZ||²=2 tr(H Z²)=tr(Z J_H Z). Polarization gives the stated metric. Standard Bures geometry is credited to R. Bhatia, T. Jain and Y. Lim, *On the Bures–Wasserstein distance between positive definite matrices*, arXiv:1712.01504, Expo.Math.37 (2019), §4: they identify the usual quotient of Frobenius matrix space and metric g^{BW}(U,V)=1/2 tr(U J_H^{-1}V) on the real SPD submanifold. Equivalently this metric follows by minimizing ||dY||² subject to dH=U; the minimizer dY=Y J_H^{-1}U has squared Frobenius norm (1/2)tr(U J_H^{-1}U). Scaling Euclidean kinetic generator by half yields twice that covariant metric. The source full-rank cone corresponds bijectively to SPD: every positive G realized by full rank X in a≥r and distances recovered uniquely. No boundary or angular fibers need be identified to assert this interior isometry.

The Riemannian volume density in Frobenius coordinates is v(H) proportional to (det H S(λ))^{-1/2}, since J_H has eigenvalues 2λ_i and λ_i+λ_j on an orthonormal symmetric basis and hence det J_H=2^r det H S(λ).

The Euclidean Lebesgue pushforward from Y with a≥r onto H=Y^T Y has density proportional to

 w(H)=(det H)^((a−r−1)/2).

This is the classical real Wishart/Gram density without its Gaussian weight. A direct derivation uses positive-diagonal thin QR Y=Q R: sequential Gram–Schmidt polar coordinates for column i give r_ii^{a−i} times Lebesgue in its i−1 preceding orthogonal coefficients, radial coordinate r_ii, and spherical angle in the (a−i+1)-dimensional remaining space. Integrating all Stiefel angles yields a constant finite angular volume. Cholesky H=R^T R has Jacobian 2^r∏ r_ii^{r+1−i}; for completeness, separate final column z and diagonal r_rr: H top-left determined by R_{r−1}, off-diagonal R_{r−1}^T z with determinant ∏ previous diagonals, last diagonal ||z||²+r_rr² derivative 2r_rr. Induction gives the claimed Jacobian. The ratio yields ∏ r_ii^{a−r−1}=(det H)^((a−r−1)/2). This holds also a=r, when the final sphere in 1D consists of two points. All calculations are interior on full rank matrices.

The generator Δ_rad is symmetric for w(H)dH by Euclidean integration by parts on pullbacks of compactly supported functions on SPD. Those pullbacks are compactly supported in the full-rank region because ||Y||²=tr H is bounded and smallest singular value bounded away from zero on the support. By integration by parts with the already established contravariant coefficients, Δ_rad f=w^{-1} div(w J_H ∇ f); the identity also follows directly by the chain rule. For Δ_g the same formula uses v. Conjugate by Γ=√(v/w): since 2∇log Γ=∇log v−∇log w, product rule gives Γ^{-1} Δ_rad(Γ f)=Δ_g f+(Δ_rad Γ/Γ)f. Thus Γ precisely the source gauge and V_eff=−Γ^{-1}Δ_rad Γ. Its form has no assumption that f is invariant under H→O^THO; the gauge identity is for arbitrary smooth f on SPD. Only Γ itself is an invariant function, permitting the radial eigenvalue computation next.

## 3. Explicit potential computation

We use the classical eigenvalue generator of the real Wishart diffusion, in this normalization (one may derive it directly as follows). For distinct positive λ_i and symmetric smooth f(λ),

 Δ_rad f=∑_i [2λ_i ∂_i² f + (a+∑_{j≠i}(λ_i+λ_j)/(λ_i−λ_j)) ∂_i f].              (2)

To check normalization independently, diagonalize H by a constant orthogonal coordinate change of Y, and vary a single Y_{μ i}. First and second derivatives of H in that coordinate are e_i y_μ^T+y_μ e_i^T (y_μ the transposed row of Y) and 2 E_ii. At distinct diagonal eigenvalues the standard differentiation of simple eigenvalues gives λ'_j=(H')_{jj}, λ''_j=(H'')_{jj}+2∑_{l≠j}|(H')_{jl}|²/(λ_j−λ_l). This identity follows by differentiating H v_j=λ_j v_j with unit eigenvector, resolving first eigenvector derivative in the other coordinate directions. Summing over all (μ,i), the gradient cross products are 4 λ_j δ_{jl}; the sum of |(H')_{jl}|² for j≠l is λ_j+λ_l; half the sum of H''_{jj} is a. Applying half Laplacian proves directly (2). No stochastic noncollision theorem or boundary singularity behavior is needed.

Put A=−t/4, B=−1/4 and f=log Γ=A∑_i log λ_i+B∑_{i<j}log(λ_i+λ_j). Write p_i=∑_{j≠i}1/(λ_i+λ_j), q_i=∑_{j≠i}1/(λ_i+λ_j)². Then f_i=A/λ_i+B p_i and f_ii=−A/λ_i²−B q_i. In (2) apply Γ^{-1}Δ_radΓ=∑_i[2λ_i(f_ii+f_i²)+(a+∑_{j≠i}(λ_i+λ_j)/(λ_i−λ_j)) f_i]. The terms involving only A yield

 [2A(A−1)+aA−A(r−1)]∑_i 1/λ_i=−t(t−2)/8∑_i 1/λ_i.

Here the interaction term combines each unordered pair through (λ_i+λ_j)/(λ_i−λ_j)(1/λ_i−1/λ_j)=−(1/λ_i+1/λ_j). The mixed AB and drift terms together have coefficient B(4A+a)=Br multiplying ∑ p_i.

For the remaining B terms write P=∑_{i<j}1/(λ_i+λ_j) and T_{ijk}=(λ_i+λ_j)(λ_i+λ_k)(λ_j+λ_k). Direct expansion gives ∑p_i=2P, ∑λ_i q_i=P, ∑λ_i p_i²=P+4∑_{i<j<k}(λ_iλ_j+λ_iλ_k+λ_jλ_k)/T_{ijk}. Also,

 ∑_i p_i ∑_{j≠i}(λ_i+λ_j)/(λ_i−λ_j)
 =∑_{i<j}(λ_i+λ_j)/(λ_i−λ_j)(p_i−p_j)
 =−∑_{i<j<k} [(λ_i+λ_j)²+(λ_i+λ_k)²+(λ_j+λ_k)²]/T_{ijk},

since p_i−p_j=−(λ_i−λ_j)∑_{k≠i,j}1/[(λ_i+λ_k)(λ_j+λ_k)]. Substituting B=−1/4 yields the B-dependent part of Γ^{-1}Δ_radΓ as

 (5/8−r/2)P +(1/2)∑_{i<j<k}(λ_i+λ_j+λ_k)²/T_{ijk}.

The identity (x+y+z)² = (x+y)(x+z)+(x+y)(y+z)+(x+z)(y+z)−(xy+xz+yz) rewrites the triple sum as (r−2)P−∑(λ_iλ_j+λ_iλ_k+λ_jλ_k)/T. Thus negating Γ^{-1}Δ_radΓ gives exactly (1), with pair coefficient3/8 independent of r. For r=1 the sums over pairs and triples are empty; the same algebra gives the first term only. All intermediate simple-eigenvalue denominators cancel. The final expression is continuous for every SPD H; symmetric sum of rational functions of eigenvalues with positive denominator is smooth (see next paragraph). Both Γ and all differential operations are smooth on SPD, hence continuity from the dense set of simple spectra establishes (1) at repeated eigenvalues, without limits to the rank-deficient boundary.

## 4. Exact conjectured two-volume-ratio form, special-case checks

The first term of (1) is [t(t−2)/8] e_{r−1}(λ)/e_r(λ). Thus, because e_r(λ)=det H is a mass-dependent positive constant multiple of F₁, it equals t(t−2) Q/F₁, where Q is a constant multiple of e_{r−1}(λ) of degree r−1=n−2 in squared distances. The pair and triple terms together have common denominator S(λ)=∏ pair sums, each term's denominator a product of distinct factors of S; multiplying by S leaves a symmetric polynomial of degree p−1=(n(n−3))/2 where p=r(r−1)/2. For r=1 this entire term is zero and P=0. The fundamental theorem of symmetric polynomials expresses it in elementary e_k(λ); our companion gives these as weighted sums of squared subsimplex volumes divided by the mass constant det K, so it is precisely of the polynomial-in-volume-invariants form required by Conjecture3. Explicitly, if F₁=C₁ e_r and F₂=C₂ S for positive constants C₁,C₂ depending only on masses and n, then

 Q=(C₁/8)e_{r−1},
 P=C₂ S [(3/8)∑_{i<j}(λ_i+λ_j)^{-1}+(1/2)∑_{i<j<k}(λ_iλ_j+λ_iλ_k+λ_jλ_k)/T_{ijk}].

Both P,Q are polynomial expressions after cancellation, not ratios in λ with residual singularities, and V_eff=P/F₂+(a−n+1)(a−n−1)Q/F₁. In fact their coefficients in λ are nonnegative because products and sums of positive-variable polynomial factors, although no assertion of nonnegative coefficients in elementary symmetric variables. This also demonstrates smoothness of the terms on SPD through their characteristic coefficients.

For n=2, λ₁=ρ₁₂/(α₁+α₂), t=a−1; formula (1) is (a−1)(a−3)(m₁+m₂)/(8m₁m₂ρ₁₂), the published Eq following Conj3. For n=3, λ₁+λ₂=P_m/M with P_m the source weighted squared edges, and e₂=det H=4m₁m₂m₃ S_△²/M. Thus ∑1/λ=e₁/e₂=P_m/(4m₁m₂m₃ S_△²). Formula (1) becomes 3M/(8P_m)+(a−2)(a−4)P_m/(32m₁m₂m₃ S_△²). The factor 1/32 is equivalent to the source's squared-distance denominator 2(ρ₁₂²+ρ₁₃²+ρ₂₃²−2ρ₁₂ρ₁₃−2ρ₁₂ρ₂₃−2ρ₁₃ρ₂₃) via Heron 16S_△²=−[...] in its Eq34. The source's alternate printed geometric Eq35 appears to omit that factor16 if read literally with ordinary triangle area; rely on the source actual Eq19/44 operator and direct differential computation, and check source normalization/editorial issue. Equal-mass expanded example allows more comparisons but not needed for proof. No discrepancy with the n=2 case or gauge/source operator.

## 5. Scope and prior

The full algebraic/differential Conjecture3 about Γ and two ratios is proved on the nonsingular Euclidean distance cone in the source admissible a≥n−1. The physical matrix positivity and factorization existence from Grinberg–Olver2019, earlier n=2,3,4 checks in Miller–Turbiner–Escobar-Ruiz2018 and later four-body works, and classical Bures, Wishart and Schur identities are credited. Our candidate distinct contribution is their exact all-dimension combination and closed effective potential with only pair/triple denominators, together with explicit metric identification in the source normalization. Exact source ID/title/gauge conjecture and Bures-n-body queries, WRS/Hexagon/TrueTuring/EvidencePress indexed searches found original and adjacent small-n work, not this full potential; further prior checks necessary and no first-priority claim. Independent exact rational check script separately provided. No Lean formal verification or external acceptance claim. No assertion about essential self-adjointness on every potential domain, boundary extension, or any new physical experiment. 
