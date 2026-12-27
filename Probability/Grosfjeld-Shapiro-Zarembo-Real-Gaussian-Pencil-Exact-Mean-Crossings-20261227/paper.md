# Real Ginibre matrix pencils: exact mean real crossing integral, linear asymptotic order, and dimension-three formula

Candidate research note, 27 December 2026 UTC. No public release or priority assertion. Independent cold review required, especially the discriminant hypersurface parameterization and normalization.

## 1. Direct original and current sources

Tobias Grøsfjeld, Boris Shapiro and Konstantin Zarembo, Level crossing in random matrices. II. Random perturbation of a random matrix, J. Phys. A: Math. Theor. 52 (2019) 214001, DOI10.1088/1751-8121/ab1733, primary preprint arXiv:1806.08732, https://arxiv.org/pdf/1806.08732. In the real nonsymmetric Gaussian case, §1 printed p6 after Conjecture3 reports numerical average number of real crossings close to √[n(n−1)], with observed ratios 1.0405, 1.0404, 1.04957 for n=3,4,5; Lemma4 proves exact √2 for n=2. The precise article does not formulate exact finite-n equality as a numbered conjecture, nor does it prove asymptotic order. Its numbered Conjecture3 is instead the entire complex-sphere empirical distribution.

Author Boris Shapiro's direct 2018 lecture Random matrix pencils and level crossings, Albeverio Fest, slide printed/physical p20, https://staff.math.su.se/shapiro/Mylectures/Albeverio.pdf#page=20, explicitly puts the exact mean √[n(n−1)] in a conjecture box. Our exact n=3 computation below disproves that exact lecture formula, NOT the article's approximate numerical observation (with which the calculation agrees). No conflation with article Conjecture3.

Recent source B. Shapiro, Level Crossing in Random Matrices. III, arXiv2604.25785, https://arxiv.org/pdf/2604.25785, studies the full crossing distribution under spectral-energy hypotheses. Important independent direct archive prior LO-2026-0741/v1, The level crossings of a random real matrix pencil become uniform on the sphere, https://research.luminaryoddities.org/LO-2026-0741/v/1/read, December 2026, proves uniform sphere limit and o(n²) real proportion for broad real iid laws and in Section9 **Question9.2** explicitly leaves E real crossings/n→1 for Gaussian and other laws. This text cites the earlier numerical ratio and gives additional numerical calculations. Our result proves exact linear order for Gaussian law, much stronger than o(n²) expectation, but DOES NOT answer exact limiting coefficient 1. The prior sphere limit is not claimed new. In particular the present theorem is a substantial partial answer to LO Question9.2 and an exact finite-size answer to the original mean-calculation problem, not a full asymptotic constant theorem.

## 2. Statements

Let A,B be independent n×n matrices with iid standard real Gaussian entries. Let R_n be number of distinct real projective parameter values at which the pencil A+zB has repeated eigenvalues, including infinity if applicable. Almost surely the discriminant has degree n(n−1), simple zeros and no root at infinity; hence counting with multiplicity is immaterial. The nontrivial real crossings are generically defective real double eigenvalues, not two disjoint or nonreal repeated pairs. The overall variance normalization (e.g. entries variance 1/n) does not affect crossing locations.

For n≥2 write m=n−2. Let C be m×m iid real standard Gaussian, a,c independent m-dimensional standard Gaussian vectors, b independent standard Gaussian scalar, and λ independent N(0,1/2). Define D=λI_m−C. Empty determinants are 1 for m=0 and empty vectors zero. Then

(1) E R_n = [√π/m!] E[(det D)² |b+aᵀ D⁻¹ c|]
          = [√2/m!] E[|det D| √det(DDᵀ+ccᵀ)].

The integrands can always be interpreted continuously at singular D (null event), using |detD| |b detD+aᵀ adj(D)c| in the first representation. The result is an explicit finite Gaussian integral in dimension (n−2)²+2(n−2)+2 rather than an expectation of a discontinuous n(n−1)-degree polynomial root count. By rotational invariance of the A,B pair, the expected real crossing measure in z∈R has density E R_n/[π(1+z²)], with zero mass at infinity.

Let w_k=binom(2k,k)/4^k, S_m=Σ_{k=0}^m w_k, Q_m=Σ_{k=0}^m (m−k)w_k. For m≥1,

(2) (2√2/π) Q_m/√m ≤ E R_n ≤ √[2 S_m(S_m+Q_m)].

In particular

(3) 8√2/(3π√π) ≤ liminf_{n→∞} E R_n/n ≤ limsup_{n→∞} E R_n/n ≤ 4/√(3π).

Thus E R_n=Θ(n), with explicit constants. No existence or value of limiting coefficient is asserted.

The exact small sizes are

(4) E R_2=√2,
    E R_3=(2√3/π)[1+(3/√2) asin(1/√3)] > √6.

The first is a prior result (original Lemma4), recovered by the general formula. The second is nontrivial exact elementary evaluation and disagrees with the exact lecture formula while agreeing with the article's numerical ratio near 1.04.

## 3. Gaussian Crofton identity

Let N=n², and let Σ be the regular hypersurface of real matrices with exactly one defective real double eigenvalue and all other eigenvalues simple and different from that value. The remaining real discriminant strata have codimension at least two: a real triple root or two independent real double roots imposes two polynomial multiplicity conditions; a nonreal repeated eigenvalue entails its conjugate repeated; the semisimple real double has larger codimension than the defective double. This also follows from real Jordan type dimension counting: for fixed Jordan type the dimension of the conjugacy orbit is N−centralizer dimension, plus the number of free real spectral parameters (two per nonreal conjugate pair); generic one real defective double has centralizer dimension n and n−1 real parameters, others dimension ≤N−2. At a regular defective double eigenvalue its local discriminant varies to first order in the direction that connects its eigenvector to generalized eigenvector chain (equivalently the lower-left Jordan entry), with nonzero coefficient, since remaining eigenvalues are distinct. Thus Σ is a smooth cooriented locally hypersurface (normal can be chosen locally).

The Gaussian circle M(t)=A cos t+B sin t, 0≤t<π, parameterizes the real projective pencil with a nonzero scalar multiplier wherever tan t finite. The iid standard Gaussian law in R^N is invariant under this two-dimensional rotation, and M'(t)=−A sin t+B cos t is an independent iid standard Gaussian vector at each fixed t. Almost surely the curve avoids the codimension≥2 strata and intersects Σ transversely; one may show via the smooth surjective parameter map (A,B,t)↦M(t) and its joint value/velocity map, whose rank is full. The bad strata have semialgebraic stratifications and projections of dimension below the full parameter dimension; tangency additionally imposes one independent velocity condition along Σ, with time contributing one dimension. This proves null probability. The generic discriminant in t projectively is nonzero and simple by the same argument for real roots; complex nonsimplicity also excluded by algebraic genericity (generic matrix pencil) but no complex simplicity claim is needed for counting real crossings. In any case real roots are finite and ≤n(n−1), and there is no root at a fixed projective point since Gaussian matrix has simple spectrum a.s. One can weaken the initial description of complex genericity to precisely these real facts without changing any result.

Standard hypersurface Kac–Rice/Crofton, here derived directly by incidence coarea: with f_N(X)=(2π)^−N/2 exp(−||X||_F²/2),

E R_n = ∫_0^π ∫_Σ f_N(X) E[|⟨M'(t),ν_X⟩| | M(t)=X] dH^{N−1}(X) dt
      = √(2π) ∫_Σ f_N(X) dH^{N−1}(X).

To justify use without a global signed distance, exhaust the smooth hypersurface by relatively compact coordinate patches and a partition of unity. In each patch take a smooth local defining submersion F, apply one-dimensional root-count coarea to F(M(t)), and ambient coarea for F; ratio of time slope to spatial gradient equals the absolute normal velocity. Equivalently apply the area formula to incidence manifold parameterized by (t,X,V) with X∈Σ and unconstrained velocity V=M'(t), then project to (A,B) using inverse orthogonal rotation. The Jacobian relative to dt dH(X)dV equals |⟨V,ν_X⟩| because the normal component of the time tangent is exactly that scalar; this alternative uses no limiting Kac–Rice interchange and yields the displayed identity immediately by nonnegative integrands. The E|N(0,1)|=√(2/π) factor is constant. Rotation stationarity also gives uniform expected projective angle measure on any interval, hence stated Cauchy intensity in z.

## 4. Parametrization of the hypersurface and exact Jacobian

At X∈Σ its unique right and left real eigenvectors for the repeated real eigenvalue, normalized to unit length, are perpendicular. Indeed for defective Jordan chain (X−λI)w=v, uᵀ(X−λI)=0 implies uᵀv=0. Thus there are four sign choices of the ordered orthonormal frame (v,u), one per sign of each vector; no other choice of lines is possible. In an orthonormal basis ordered (v, remaining m coordinates, u), the matrix is

T = [[λ, aᵀ, b],
     [0, C,  c],
     [0, 0,  λ]].

The block ordering puts the unique eigenline first and co-eigenline last, so all omitted entries vanish. On the generic chart det D≠0 and C has simple spectrum. Defectiveness at λ is equivalent to b+aᵀ D⁻¹ c ≠0, obtained by solving middle block equation for a generalized vector. Conversely these conditions produce exactly one defective real double eigenvalue and no other repeated eigenvalues. Orthogonal conjugation preserves the Frobenius metric and norm, so Gaussian weight = exp[−(2λ²+||C||²+||a||²+||c||²+b²)/2].

Use local smooth orthonormal completion of the ordered frame; changing completion is an orthogonal basis change of the block variables with unit absolute Jacobian. The natural frame measure means surface measure dv on S^{n−1}, followed by uniform (unnormalized) sphere measure du on the perpendicular S^{n−2}; its local tangent coordinates are independent p∈R^m, q∈R^m and r∈R for variations of v and u. An infinitesimal skew matrix generating the change of basis can be chosen with entries K_{W,v}=p, K_{u,W}=qᵀ, K_{u,v}=r, and skew transposes, with no rotation within W at the point. Then d v=(0,p,r) and d u=(−r,−q,0). The sequential sphere measure in these coordinates has volume element dp dq dr: p,r are the first sphere tangent, q the second fiber tangent, the forced −r component of u lies in the horizontal variation. Any other choice of connection adds internal rotation or fiber shifts of determinant one.

The free entries a,b,C,c are coordinate orthonormal in Frobenius space. The λ derivative has norm √2, since it occupies the two diagonal entries equally. First remove their span. In the remaining tangent coordinates choose the blocks W,v and u,W, plus (u,u−v,v)/√2. The coordinate u,v is identically zero to first order and is the unit normal (the defective double perturbation gradient is a nonzero multiple of the outer product u vᵀ). Differentiating orthogonal conjugation gives [K,T], and on the remaining tangent coordinates:

W,v:        D p−c r,
u,W:        −qᵀ D+r aᵀ,
diag_diff:  (aᵀp+qᵀc+2 b r)/√2.

Eliminate the first two blocks, with determinants det D each in absolute value. At fixed r the solution is p=D⁻¹ c r, qᵀ=r aᵀ D⁻¹. The last coordinate coefficient becomes √2(b+aᵀD⁻¹ c). Hence the full Jacobian, including the λ norm √2 and all free entries, is

J=2 |det D|² |b+aᵀD⁻¹ c|.

The sequential frame volume is |S^{n−1}| |S^{n−2}|. Almost every point of Σ has exactly four preimages due to independent signs; the gauge completion of W is not an extra choice of frame. With a partition of unity over local completions, the area formula therefore divides by 4. The quotient frame volume is

F_n=|S^{n−1}| |S^{n−2}|/4
   = π^{n−1/2}/[Γ(n/2)Γ((n−1)/2)].

This includes n=2, where the S^0 second sphere has exactly two points.

The number d of free block parameters, including λ, is m²+2m+2=N−2n+2. The Gaussian integral over them has normalization √π (2π)^{(d−1)/2}, with λ~N(0,1/2). Multiplying the surface identity by √(2π), the factor J=2 times determinant expression, frame volume, and (2π)^−N/2, gives

E R_n= [2√π F_n (2π)^{−(n−1)}] E[(detD)² |b+aᵀD⁻¹c|].

By gamma duplication the bracket equals √π/(n−2)!, proving the first (1). Conditional on λ,C,c, the scalar b+aᵀD⁻¹c is centered Gaussian variance 1+||D⁻¹c||²; integrate its absolute value. The determinant lemma gives det(DDᵀ+ccᵀ)=(detD)²(1+||D⁻¹c||²), proving the second (1). All integrals finite: the first integrand is absolute polynomial at nonsingular D, so growth is polynomial. The direct Jacobian also supplies an independent Euclidean hypersurface derivation of Crofton with all constants.

## 5. Explicit second-moment identities and linear-order estimates

For arbitrary fixed λ and independent m×m standard Gaussian C, the determinant expansion along chosen diagonal factors in det(λI−σC) gives

E det(λI−σC)² = m! Σ_{k=0}^m λ^{2k} σ^{2(m−k)}/k!.

Proof: select k diagonal λ factors, leaving a determinant of the complementary principal centered submatrix. Distinct chosen index sets give zero mixed expectation because some independent centered variable occurs once in every product pairing. For equal index sets the centered determinant square has expectation (m−k)!σ^{2(m−k)}, since only identical permutations survive independence and centering. Multiply by binom(m,k). Since determinant is multiaffine in each Gaussian entry, differentiation with respect to common entry variance v=σ² gives exactly E||adj(λI−σC)||_F². More explicitly, one-coordinate variance differentiation of E det² equals E(∂det/∂entry)², either by conditioning and linearity or Gaussian heat identity; sum over coordinates. At σ=1,

E_C ||adj D||_F² = m! Σ_{k=0}^m (m−k) λ^{2k}/k!.

Averaging λ~N(0,1/2), its moments give E λ^{2k}/k!=binom(2k,k)/4^k=w_k. This proves

E(detD)²=m! S_m,   E||adj D||²=m! Q_m.

From (1), first integrate the independent c with Jensen:

E_c sqrt(1+||D⁻¹ c||²)≤sqrt(1+||D⁻¹||_F²).

Then Cauchy–Schwarz on D yields upper E R_n≤(√2/m!) sqrt(E det² · E(det²+||adj||²))=√[2 S_m(S_m+Q_m)].

For the lower bound, for any fixed matrix R, E_c||R c||≥√(2/π)||R||_F: in singular vector coordinates, divide singular-value squares by their sum and use the pointwise weighted quadratic-mean ≥ weighted absolute-mean inequality; the latter Gaussian expectations equal √(2/π). Discarding the 1 in the square root in (1) gives

E R_n≥(2/(√π m!)) E[|detD| ||adjD||_F].

For m≥1 let g_i be the row-cofactor vector corresponding to row i of D, so it is measurable with respect to all other rows and λ. Its total squared norms sum to ||adjD||_F². Conditional on those other rows and λ, detD is a Gaussian linear form of row i, with variance ||g_i||² and possibly nonzero mean. Its expected absolute value is at least √(2/π)||g_i|| (absolute mean minimized at zero by symmetry and convexity). Also ||adjD||_F≥m^-1/2 Σ_i||g_i||. Consequently

E|detD| ||adjD||_F≥√(2/π) m^-1/2 E||adjD||_F²,

giving lower (2).

Finally w_k~1/√(π k) by Stirling. Therefore S_m~2√(m/π), and Q_m=Σ_{j=0}^{m−1}S_j~4m^{3/2}/(3√π) by summing the asymptotic S_j (or Riemann integration). Substitute in (2), using m/n→1, to obtain (3). This is a lower and upper bound on the mean; no concentration or almost sure order follows automatically. Markov does show R_n=O_P(n), but a lower-probability estimate is not asserted. Exact source Question9.2's coefficient remains open.

## 6. Exact n=3 evaluation and strict comparison

For m=0, (1) is √2. For m=1, X=λ−C~N(0,3/2), Y=c~N(0,1) independent. Formula (1) becomes √2 E|X|√(X²+Y²). Put X=√(3/2) U,Y=V with U,V independent standard normals. In polar coordinates U=r cos θ,V=r sin θ, E r²=2, θ uniform. The expression is

√2 · [4√(3/2)/π] ∫_0^{π/2} cosθ sqrt(1+(1/2)cos²θ)dθ
 = [4√3/π] ∫_0^1 sqrt(3/2−u²/2)du
 = [2√3/π] [1+(3/√2) asin(1/√3)].

The ratio to √6 equals (√2+3 asin(1/√3))/π. Since asin x≥x for x∈[0,1], it exceeds (√2+√3)/π>1. For an elementary strict rational comparison, π<22/7 and (√2+√3)²=5+2√6>484/49=(22/7)² because √6>239/98 (check 6>(239/98)²). Thus E R_3>√6. Numerically ratio about 1.038, consistent with article's 1.0405 empirical estimate. The exact finite-size equality cannot hold, but this says nothing definitive about coefficient 1 as n→∞.

## 7. Priority and scope

Live GitHub search before proof, current indexed immutable f4a451d0339817ff1c1569e84c6ed8976891cbc5 (near latest), exact 1806.08732, exact 1404.4113 and broad Grøsfjeld/Shapiro/Zarembo level crossing terms returned no matching program. Conventional focused primary literature searches found 1806.08732, author own lecture exact equality proposal, 2604.25785 and direct LO-2026-0741 with Question9.2 still open; no exact Gaussian real count mean formula or Θ(n) bound found there. Prior independent related techniques include Gaussian Crofton/Kac–Rice integral geometry, real partial Schur decomposition (Edelman et al. classical Gaussian eigenvalue counting; Fyodorov 2018 eigenvector overlap formula DOI10.1007/s00220-018-3163-3), standard determinant square identities, and characteristic polynomial moment literature. The distinct calculation here is the real defective-double hypersurface flag Jacobian with Gaussian surface weighting, yielding a specific exact collision count and linear-order estimates. No first-priority assertion and no claim over non-Gaussian entry laws. In particular LO sphere convergence is prior and is not superseded by this one-dimensional analysis. Specialist archive broad direct gates and independent verification remain mandatory.

The formal real hypersurface count excludes higher codimension singularities; no stochastic-process crossing claim for nondifferentiable Brownian matrix paths, whose collision-time set can have quite different structure. The finite-dimensional formula applies precisely to the independent Gaussian linear pencil (or rotated equivalent smooth circle). It gives a mathematically defined answer also to a smooth-pencil instance of the collision question in arXiv1404.4113, but does not claim to solve its heuristic dynamical explanation for near-real eigenvalue depletion.
