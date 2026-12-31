# Sharp rational pseudospectral exponents and locally trivial pseudospectra for periodic block-lattice operators

**Source and scope.** Drysdale, Colbrook and Woodley, *Computation and Verification of Spectra for Non-Hermitian Systems*, Phys. Rev. Lett. 135 (2025), 170202, arXiv:2511.22469, equation (2), introduce locally trivial pseudospectra (LTP) and explicitly leave further work on continuous spectra (p. 5). Their treatment of isolated semisimple eigenvalues, compact resolvent, spectral pollution and robust computation is credited. Here we analyze the bounded translation-invariant finite-range block-lattice class, including genuine continuous Bloch spectra; the standard Fourier fiber representation, finite-matrix resolvent identities, real algebraic Puiseux theory, and existing spectral algorithms for periodic operators are not claimed novel. The proposed new content is the exact range and sharp asymptotic of global resolvent growth powers, realizability of every rational exponent, a thin-spectrum LTP characterization, a dimension-contrast defective-band obstruction, and exact finite error certification in this class. No finite-section edge effect or experimental hardware claim is made.

## 1. Model and exact resolvent envelope

Let d≥1 and m≥1 be integers. A finite-range translation-invariant block operator on ℓ²(Z^d,C^m) is

  (Hu)_n = Σ_{r∈F} C_r u_{n+r},   F⊂Z^d finite, C_r∈C^{m×m}.

Grouping each finite periodic cell into a block includes the corresponding finite-range periodic lattice models. Under the unitary Fourier transform it is multiplication by a continuous Laurent-polynomial matrix A(ζ)=Σ C_r ζ^r on T^d (the convention for Fourier signs is immaterial). Put S=⋃_{ζ∈T^d} σ(A(ζ)). This is compact and nonempty: its incidence set is closed, with spectral values bounded by max ||A(ζ)||. Classical direct-integral facts give

  σ(H)=S,
  ||(H−λI)^−1|| = max_{ζ∈T^d} ||(A(ζ)−λI_m)^−1||,  λ∉S.       (1)

For completeness, if λ∉S the fiber inverses are continuous uniformly bounded and define the inverse multiplier. If λ∈S take a unit kernel vector of A(ζ0)−λ and normalize vector-valued test functions concentrating around ζ0; their residual tends to zero by continuity and positive measure of neighborhoods. This proves inclusion in the approximate point spectrum. For λ outside S the operator norm of continuous matrix multiplication is its maximum pointwise norm (upper bound immediate, lower by concentrating a maximizing vector near a maximizing point). These arguments also hold with any closed positive-measure parameter neighborhood in place of T^d as long as its points belong to the essential closure of its interior, a fact used below.

Define δ(λ)=dist(λ,S) and for δ>0

  M(δ)=max_{λ:δ(λ)=δ} ||(H−λI)^−1||.

The maximum is over a nonempty compact set in the resolvent region. Nonemptiness follows, for instance, by taking a point w with maximal real part in S and λ=w+δ; then its exact distance is δ. Compactness follows from the distance equation and boundedness of S. Continuity of the resolvent norm gives attainment. This definition measures the *global distance to the full Bloch spectrum*, not the smaller class of distances to a particular fiber's eigenvalues, nor to its essential-spectrum boundary selected by a winding number.

**Theorem A.** There exist a uniquely determined rational p∈[1,m] and a constant C>0 such that

  M(δ) = C δ^(−p)(1+o(1))  as δ↓0.                             (2)

If the real and imaginary parts of every C_r are algebraic, p and C can be obtained by a finite effective real-algebraic procedure (no efficiency claim). The exponent is exactly the optimal power in a uniform resolvent-growth bound, and the ε-pseudospectral outward displacement satisfies

  sup_{λ∈Sp_ε(H)} dist(λ,S) = (C ε)^(1/p)(1+o(1)) as ε↓0,        (3)

where Sp_ε(H)={λ:||(H−λI)^−1||^−1≤ε}, including S by inverse norm zero. In particular the original LTP condition of Drysdale–Colbrook–Woodley holds exactly when p=1.

### Proof of Theorem A

For δ sufficiently small, |λ| and ||A(ζ)|| are uniformly bounded. The adjugate entries of A−λI are bounded polynomials on this compact parameter set (if m=1 use adjugate 1). Because each fiber eigenvalue lies in S,

  |det(A(ζ)−λI)|=Π_{j=1}^m |λ_j(ζ)−λ| ≥ δ(λ)^m.

The adjugate inverse formula gives M(δ)≤C0 δ^(−m). The standard spectral-radius lower estimate ||(H−λ)^−1||≥1/δ(λ) follows from (1) by choosing a fiber eigenvalue in S nearest λ and its eigenvector, or from the spectral radius of the inverse. Thus δ^(−1)≤M(δ)≤C0 δ^(−m).

To see semialgebraicity, write ζ_j=x_j+i y_j on x_j²+y_j²=1, so ζ_j^(−1)=x_j−iy_j. The complex determinant equation becomes two real polynomial equalities, whose projection is S by Tarski–Seidenberg. The graph of δ(λ) is semialgebraic: δ≥0, there exists w∈S with |λ−w|²=δ², and all w'∈S satisfy |λ−w'|²≥δ². For λ∉S, use the matrix inverse identity or the least singular value description (minimizing ||(A−λ)v||² over unit complex vectors v) to express the graph of inverse norm semialgebraically; maxima over the compact torus and over the exact distance set are expressible by first-order quantified polynomial relations. Equivalently M(δ)=max_{λ,ζ,v} 1/||(A(ζ)−λI)v|| with δ(λ)=δ, ||v||=1. All denominators in these relations are positive off S. Hence M:(0,∞)→(0,∞) is semialgebraic.

The classical one-variable positive semialgebraic growth dichotomy yields M(δ)=C δ^q(1+o(1)) with rational q and C>0. One direct justification: after quantifier elimination, the graph of M is a semialgebraic curve. On a small interval it is a branch of the zero set of a nonzero polynomial P(δ,y) (a graph has empty interior; at least one of the finitely many polynomial atoms defining it must vanish, and the corresponding projected zero sets have finitely many endpoints). Newton–Puiseux expansion after inversion in y if needed gives a nonzero leading real-positive coefficient and a rational leading power. The semialgebraic monotonicity/cell theorem ensures one branch is used throughout a sufficiently small interval. The two previous bounds force q=−p with 1≤p≤m. Uniqueness follows because different power exponents cannot have a finite positive common leading coefficient.

For algebraic coefficients, the Tarski formulas can be eliminated exactly over the real algebraic numbers. From the finite collection of nonzero polynomials in a quantifier-free description of M's graph, enumerate candidate Newton polygon slopes p: for positive unbounded y≈δ^(−p), at least two exponent terms x^i y^j have equal minimal i−pj (otherwise the unique dominant monomial cannot vanish). Thus compute the finite set of rational candidates p∈[1,m]. For each rational candidate test the first-order formula ∃c1,c2,δ0>0 ∀0<δ<δ0: c1≤δ^p M(δ)≤c2, introducing an auxiliary positive variable to encode the rational power via polynomial equations. The proven asymptotic gives exactly one successful candidate. Its leading constant C is uniquely characterized as the positive real satisfying ∀η>0 ∃δ0>0 ∀0<δ<δ0: |δ^p M(δ)−C|<η. This is again semialgebraic (rational powers encoded), and quantifier elimination determines its unique algebraic value. The same procedure can certify rational positive upper constants for δ^p M at small δ and a rational cutoff. No bit-complexity guarantee follows.

For (3), the pseudospectrum is closed and bounded for bounded H, and its maximal distance tends to zero with ε by compactness and positivity of inverse norm off S (for large |λ| Neumann expansion gives exclusion). For any fixed 0<η<1, (2) gives (1−η)C δ^(−p)≤M(δ)≤(1+η)C δ^(−p) for sufficiently small δ. A distance δ with (1−η)C δ^(−p)≥1/ε is attained by an ε-pseudospectral point; conversely every such point must obey δ≤[(1+η)Cε]^(1/p) for small ε. This brackets the displacement from below by [(1−η)Cε]^(1/p). Send η→0. The statement about LTP follows by equivalence of its defining inclusion and a linear bound on inverse norm at points near S; outside a small neighborhood of S, resolvent boundedness on compact sets gives the rest of their local inclusion. QED.

## 2. Realization of every rational power in the entire optimal range

**Theorem B.** For every integer m≥1 and every rational p∈[1,m] there is a finite-range one-dimensional block operator with block size m and real integer Laurent matrix coefficients whose exponent in (2) is exactly p. For all p<m, the example has every fiber semisimple. In particular pointwise semisimplicity does not imply LTP, even when the total spectrum is real and every Bloch band is entirely real. The m=1 case has p=1 identically for all scalar symbols.

For m=1, scalar multiplication is normal, so M(δ)=1/δ exactly. For m≥2, choose integers a≥1 and 0≤b≤a with b/a=(m−p)/(m−1); this is possible and includes b=0,p=m and b=a,p=1. For ζ=e^{it}, define x=2−ζ−ζ^(−1)∈[0,4], f=x^a, g=x^b (for b=0,g≡1). Let

  A(ζ)=diag(f,2f,…,mf)+g J_m,

where J_m has ones on its immediate superdiagonal and otherwise zeros. This is a finite Laurent polynomial with integer real coefficients. Its total spectrum is [0,m 4^a], since each diagonal branch covers [0,j4^a]. For x>0 the diagonals are distinct and hence the fiber is semisimple; at x=0 and b>0 the matrix vanishes, also semisimple. At b=0 the x=0 fiber is the full nilpotent Jordan block.

For λ outside S and δ=dist(λ,S), the upper-triangular inverse has, for i≤j and k=j−i, entries of magnitude

  |g|^k / Π_{l=i}^j |lf−λ|.                                    (4)

At f=0,b>0 interpret this directly as the scalar diagonal inverse; at f=0,b=0 the same Jordan formula holds. Write r=b/a∈[0,1]. If 0≤f≤δ then |g|=f^r (or 1 for r=0), so (4)≤δ^(−(k+1−kr)). If f≥δ, the k+1 real diagonal entries in (4) have separation exactly f. At most one of their distances to λ can be strictly below f/2 by the triangle inequality; all denominators are at least δ. Thus their product is ≥δ(f/2)^k, and (4)≤2^k δ^−1 f^{−k(1−r)}≤2^k δ^{−(k+1−kr)}. The same bound with k=0 is immediate. For δ≤1 the largest exponent occurs for k=m−1, and the matrix norm is at most m times the largest entry. By (1), M(δ)≤C_m δ^{−[m−(m−1)r]}.

For the lower bound take λ=iδ (exact distance δ from real interval S) and choose ζ with f=δ, possible for all small positive δ. Then the top-right entry has magnitude δ^{r(m−1)}/[δ^m Π_{l=1}^m|l−i|], giving M(δ)≥c_m δ^{−[m−(m−1)r]}. These two-sided bounds identify the sharp p=m−(m−1)r, including both endpoints and all allowed rational values. The leading constant C need not be this particular lower-bound constant; its existence is given by Theorem A. QED.

## 3. Global LTP and bounded similarity to normal in the thin-spectrum class

**Theorem C.** In arbitrary lattice dimension, H is boundedly similar to a normal operator if and only if every A(ζ) is semisimple and the norms of the spectral projections onto its distinct eigenvalues are uniformly bounded over all ζ. If S has empty interior in the plane, these are also equivalent to the LTP condition p=1. In particular the equivalence is exact for all one-dimensional block-Laurent operators, whose total spectral set is semialgebraic of real dimension at most one. It also applies to real-spectrum operators in any lattice dimension; in that case the similar normal operator is selfadjoint. No regularity of a global labeling of Bloch eigenvalues or eigenvectors is assumed.

### 3.1 Uniform semisimplicity and bounded projections imply normal similarity

Suppose the projections P_j(ζ) for the distinct eigenvalues are semisimple Riesz projections with sup_{j,ζ}||P_j||≤P. There are at most m projections at each ζ, and Σ P_j=I, P_iP_j=δ_ij P_i. Use a measurable labeling: eigenvalues are semialgebraic multifunctions and a lexicographic order on distinct complex roots gives Borel branches on the finitely many semialgebraic strata with fixed number of roots (definable selection also suffices). On each such branch P_j=Π_{k≠j}(A−λ_k I)/(λ_j−λ_k) by polynomial interpolation, so the projections and their sum below are measurable. Define

  Θ(ζ)=Σ_j P_j(ζ)^*P_j(ζ).

Cauchy–Schwarz applied to x=Σ P_jx gives ||x||²≤m Σ||P_jx||², while ||P_jx||≤P||x|| shows Θ lies between m^(−1)I and mP²I. Hence Θ^(1/2) and its inverse are bounded measurable positive matrix multipliers. The identities ΘP_j=P_j^*Θ=P_j^*P_j show that Q_j=Θ^(1/2) P_j Θ^(−1/2) are selfadjoint projections, mutually orthogonal and summing to I. Consequently Θ^(1/2)AΘ^(−1/2)=Σ λ_j Q_j is normal fiberwise, and multiplication by these normal fibers is a bounded normal operator. This provides the bounded similarity. In the real-spectrum case each conjugated fiber is Hermitian, yielding selfadjointness. It is not claimed that Θ has finite Laurent bandwidth or continuous entries at crossings.

Also directly the semisimple resolvent expansion gives ||(A(ζ)−λ)^−1||≤Σ||P_j||/|λ_j−λ|≤mP/δ(λ), hence LTP in every dimension.

### 3.2 Global normal similarity necessarily implies uniform fiber projections, even when S has interior

Suppose B=XHX^(−1) normal with X bounded invertible and K=||X||||X^−1||. Work in Fourier space. For any small closed parameter ball E with nonempty interior in T^d, multiplication by 1_E is an orthogonal projection P_E commuting with H. The bounded idempotent Q_E=XP_EX^−1 commutes with B. Fuglede's theorem implies it commutes also with B^*, so its closed range reduces B. The restriction H_E to range P_E is similar to the normal restriction B|_{range Q_E}, with similarity bounds at most K (restrictions of X and X^−1). Therefore

  ||(H_E−λ)^−1|| ≤ K/dist(λ,σ(H_E)),  λ∉σ(H_E).              (5)

Fix ζ0 in the torus and λ outside σ(A(ζ0)). For sufficiently small centered balls E around ζ0, all fiber eigenvalues on E stay arbitrarily close to σ(A(ζ0)) by continuity of the multiset of roots of the characteristic polynomial. From the proof of (1), σ(H_E) is the union over ζ∈E, contains σ(A(ζ0)), and converges in Hausdorff distance to σ(A(ζ0)) as the balls shrink. Here ζ0 is an interior point of each ball, so the resolvent norm of H_E bounds that of A(ζ0). Let E shrink in (5); for each fixed λ outside the fiber spectrum this yields the uniform finite-matrix bound

  ||(A(ζ0)−λ)^−1|| ≤ K/dist(λ,σ(A(ζ0))).

Approach any distinct fiber eigenvalue along a sufficiently small line avoiding the finitely many others. The Laurent expansion of the finite-matrix resolvent about that eigenvalue has pole order equal to its largest Jordan block size; a first-order norm bound forces semisimplicity and the residue then gives ||P_j(ζ0)||≤K. These bounds are uniform in ζ0. This proves the normal-similarity necessity independently of the shape of S.

### 3.3 LTP necessity when S has empty planar interior

If S is semialgebraic and has empty interior, its real dimension is at most 1. A compact semialgebraic set of dimension at most 1 decomposes into finitely many points and C¹ semialgebraic arcs; at their ends the normalized tangent/secant direction has a unique one-sided limit, by semialgebraic monotonicity and curve selection. Equivalently, the set of unit limiting directions D(w)={(limits of (s−w)/|s−w| as s∈S\{w}, s→w)} is finite at every w∈S with a uniform bound N on its cardinality. One can get uniformity either from a finite C¹ arc decomposition with endpoint direction limits, or from the semialgebraic graph of D(w) and the standard uniform finiteness theorem for finite semialgebraic fibers. At an isolated point it is empty. We need only this finite bound, not any uniform radius on which arcs are straight.

For each w∈S choose a unit vector n(w) whose angular separation from every direction in D(w) is at least π/(N+1) when N≥1 (take the midpoint of a largest gap on the unit circle; if D(w) empty any direction works). There is a fixed c>0 depending only on N, for example c=sin(π/(2(N+1))) when N≥1 and c=1/2 when N=0, such that

  liminf_{t↓0} dist(w+t n(w),S)/t ≥ c.                         (6)

To justify this without uniform radius: suppose the ratio were <c along t_k↓0, and take nearest points s_k∈S. Then (s_k−w)/t_k has bounded norm and a subsequential limit v. If v=0 its distance from n is 1; otherwise v is a nonnegative multiple of some limiting direction in D(w), whose separation from n implies its distance from n is at least min(1,sin(π/(N+1)))≥c (for angular separations ≥π/2 use the distance 1 to the positive ray). Contradiction. The isolated case is immediate. Thus along the selected ray the spectral distance is ≥ct/2 for all sufficiently small t (depending on w). These ray points are genuinely outside S.

Assume p=1, so there is a uniform resolvent bound C1/δ(λ) near S by (2). Fix ζ0 and any eigenvalue w of A(ζ0). The ray from (6) gives ||(A(ζ0)−(w+tn)I)^−1||≤2C1/(ct) by (1). The finite-matrix Laurent expansion about w forces semisimplicity at w as in §3.2. After multiplying by t and taking the limit it gives ||P_w(ζ0)||≤2C1/c. Although each ray's valid small scale depends on w, this residue limit yields a uniform projection bound because C1,c are independent of w. Apply §3.1. In dimension d=1, the incidence algebraic equation has finite nonempty fibers in λ over T, so its real dimension is 1 or less by the standard semialgebraic fiber-dimension theorem. Its projection S also has dimension at most 1 and hence empty interior. This verifies the stated special case. QED.

## 4. Sharp endpoint obstruction and genuine dimensional contrast

**Theorem D.** If p=m for m≥2, there is some ζ* and a spectral boundary point w*∈∂S such that A(ζ*) has a single Jordan block of size m at w*. Conversely, when S has empty interior, such a fiber forces p=m. Thus if every fiber is semisimple, p<m, but p can approach m arbitrarily closely by Theorem B. In dimensions d≥2, LTP need not imply semisimplicity or bounded similarity to normal; this persists even for m=2.

Proof of the endpoint necessity. Pick δ_k↓0 and maximizing pairs ζ_k, λ_k in the definition of M(δ_k), with δ(λ_k)=δ_k, and pass to a convergent subsequence ζ_k→ζ*, λ_k→w*∈∂S (boundary because exterior points approach). If not all m eigenvalues of A(ζ*) equal w*, then at least one determinant factor remains bounded away from zero along the subsequence by root continuity. The other m−1 factors have modulus≥δ_k; bounded adjugate then gives ||R||=O(δ_k^(−(m−1))), contradicting M(δ_k)~C δ_k^(−m). Hence all eigenvalues coalesce at w*. Also determinant modulus≥δ_k^m and M(δ_k)≥c δ_k^(−m) imply adjugate norm≥c. Taking limits gives adj(A(ζ*)−w*I)≠0. Since this matrix is singular, nonzero adjugate implies exact rank m−1, so the kernel dimension is 1; with one eigenvalue of algebraic multiplicity m this means one full Jordan block. Conversely if S thin and this fiber exists, choose the ray from (6); the resolvent's leading pole of order m gives norm comparable below to t^(−m) on the ray. As δ(λ)≥ct/2 (and ≤t), equation (1) forces p≥m. Theorem A gives equality. This proves the equivalence in the thin case; no converse for arbitrary thick spectral sets is claimed.

For the dimensional counterexample, in d=2 define ζ1,ζ2∈T, f=ζ1+ζ2, g=(ζ1−ζ2)^2, and A=f I_2+g J_2. Then S={f:ζ1,ζ2∈T} is the closed disk |w|≤2 (two unit vectors can realize every vector of norm ≤2). The fiber is defective whenever ζ1≠ζ2. Nevertheless |g|=|ζ1−ζ2|²=4−|f|²≤4(2−|f|). For λ outside S put δ=|λ|−2>0 and a=2−|f|≥0. The inverse is a scalar diagonal term and one off-diagonal term, so

  ||(A−λ)^−1|| ≤ 1/(δ+a)+4a/(δ+a)^2 ≤ 5/δ.

The inequality uses |λ−f|≥δ+a. The lower bound M≥δ^−1 shows p=1. Theorem C's arbitrary-d normal-similarity necessity excludes normal similarity because defective fibers exist. Extra lattice coordinates may be ignored, giving examples in any d≥2. For larger m append scalar zero blocks (whose spectrum is contained in the same disk) to retain the example; m=1 scalar always normal. In this example the spectral interior hides pointwise exceptional points from the outer spectral-distance resolvent bound; this is a mathematical contrast, not a hardware or boundary-mode prediction. QED.

## 5. Practical rigorous residual-to-distance certification

With exact algebraic finite coefficients as in Theorem A and any prescribed bounded λ-window, compute p and a rational C0 such that ||R_H(λ)||≤C0 δ(λ)^−p for all λ in the window outside S (use its small-distance asymptotic followed by compactness away from S; constants can also be found by semialgebraic QE over the window). Then, writing s(λ)=min_ζ σ_min(A(ζ)−λI), with s=0 on S,

  δ(λ) ≤ (C0 s(λ))^(1/p).                                    (7)

For a uniform Fourier grid with angular covering radius h, set s_h(λ)=min_grid σ_min(A(ζ)−λI). Matrix coefficients give an explicit Lipschitz constant L (for the product torus angular Euclidean metric take Σ_r ||C_r||||r||₂). Singular-value min is 1-Lipschitz in operator norm, hence s≤s_h≤s+Lh. A complex λ-grid of covering radius η across a square containing S then gives the finite output set Γ={grid λ:s_h(λ)≤η+Lh}. Every spectral point lies within η of Γ; for every λ∈Γ, equation (7) and s≤s_h give δ(λ)≤[C0(η+Lh)]^(1/p). Consequently d_H(Γ,S)≤max(η,[C0(η+Lh)]^(1/p)). With algebraic coefficient matrices use equally spaced roots of unity for the torus grid, rational λ-grid, algebraic singular values and certified rational upper bounds for L,h (and a containing square), so all finite membership comparisons and the bound are implementable in the real algebraic field. One can use approximations with rigorously outward-rounded thresholds if desired. This is an explicit certified use of the sharp global growth exponent, not a priority claim for periodic spectral computation or Floquet algorithms themselves (Ben-Artzi–Marletta–Rösler, arXiv:2104.09575 Theorems 1.1 and 3.3, and standard Floquet theory).

## 6. Prior scope

The motivating 2025 source explicitly discusses LTP for continuous spectra and calls further investigation future work, not a single named theorem for the block-lattice class. The present proofs rely on standard finite-matrix adjugate/residue algebra, Fourier multiplication, Tarski–Seidenberg and one-variable semialgebraic growth dichotomy (e.g. Bochnak–Coste–Roy, *Real Algebraic Geometry*), and Fuglede commutation; these are credited. The known universal algorithms for spectra of discrete periodic and Schrödinger operators (J. Ben-Artzi, M. Marletta, F. Rösler, arXiv:2104.09575, Theorems 1.1 and 3.3 (guaranteed error bounds for periodic banded matrices)), and Banach algebra methods for block operators with continuous symbols are closely related antecedents. Dritschel–Estévez–Yakubovich arXiv:1704.08135 discusses linear resolvent growth and similarity to normal for general operators with spectra on curves, with additional hypotheses; no implication for general operators with thin spectrum is claimed here. Scalar one-sided Toeplitz resolvent growth, including the separate open question of Golinskii–Kupin–Vishnyakova arXiv:2401.12095, is not addressed by bilateral multiplier formulas. Claims of novelty are limited to the exact joint classification and realizability in the specified finite-range translation-invariant block class, sharp error-power calculation and dimensional contrast; specialist priority review remains prudent.
