# Strong compression over all convex domains: exact limiting spectral shape optimization in every fixed dimension
Internally audited mathematical manuscript, 2026-12-28. Independent geometry and director mathematical reconstructions passed; external priority provisional. Substantial extension of the same ABF program from axis-aligned rectangles/boxes to arbitrary convex bodies, fixed-volume optimization and all fixed spectral indices. It is not a closed formula for the limiting optimizers, not the exact optimized coefficient over all nonconvex open sets, and not a complete solution of unrestricted Problem 1. No physical or engineering assertion.

## 1. Source and attribution

P. R. S. Antunes, D. Buoso, P. Freitas, *On the behaviour of clamped plates under large compression*, SIAM J. Appl. Math. 79(5) (2019), 1872–1891, DOI 10.1137/19M1249606, arXiv:1907.05052v1, 11 July 2019. Direct latest https://arxiv.org/abs/1907.05052 and exact PDF https://arxiv.org/pdf/1907.05052v1 independently checked. The printed (1.1) is Δ²u+αΔu=λu with clamped conditions, variational (2.1)/(2.2) on H_0², α>0 compression. Theorem 1.1 and Eq (1.4) give leading −α²/4 and O(α) fixed-domain first correction; Theorem 3.3 and ensuing ball inclusion bounds give positive order-α comparison for fixed domains. The translated-square identity already appears (3.9), §4. Section 5 Problem 1 poses fixed-measure spectral shape optimization, and §6 provides numerical investigations. We establish exact asymptotic coefficients for convex bodies only, with a variational characterization in new scaled coordinates. Do not claim new fixed-domain leading term, first disproof of global disk optimality, first fixed domain comparison, or solution of arbitrary finite compression optimization.

Essential prior within current program: energy lane's audited rectangles exact 13,568 bytes
 Antunes-Buoso-Freitas-ClampedPlate-StrongCompression-AllRectangles-Exact-AspectRatio-AlphaOneThird-OptimalEigenvalue-AlphaTwoThirds-Paraxial-GraphLimit-Companion-20261228.md
and all boxes/all-domain exponent exact 13,261 bytes
 Antunes-Buoso-Freitas-ClampedPlate-Compression-AllDimensions-AllFiniteVolumeDomains-Exact-Global-OptimalCorrection-Exponent-FourierRestriction-AllBoxes-ParaxialLimit-Companion-20261228.md .
The all-domain sharp exponent follows independently from the Stein–Tomas restriction theorem, already frozen by energy and audited; we do NOT duplicate that unrestricted-order result. The new part here is exact limiting coefficients over all convex bodies, arbitrary varying convex graph domains, and compact anisotropic shape recovery. The parent two-carrier mechanism is adopted and extended transparently.

Prior direct publication and focused searches on compressed clamped plates optimal convex shape asymptotics, paraxial limiting variational coefficient, eigenvalue α^{2/(d+1)} and current author publications found original ABF and nonnegative tension work (Freitas–Leylekian 2026, Δ²−τΔ, τ≥0, distinct). Author direct list https://www.math.tecnico.ulisboa.pt/~pfreitas/publications.html confirms. No matching convex exact asymptotic in indexed searches. Earlier rectangle packet had registry broad screening. No exhaustive priority assurance; same-program distinct extension rather than new count. Standard Blaschke selection, support functions, Rellich multiplier, compact form min–max and approximate identities credited. No novelty claimed for these classical ingredients.

## 2. Statements

Fix an integer d≥2 and Lebesgue volume 1. Let K range over compact convex bodies with nonempty interior, |K|=1, and Ω=int K. Put k=√(α/2). For j≥1 fixed, let E_{k,j}(Ω) be the jth min–max eigenvalue, counted with multiplicity, of the nonnegative quadratic form
q_k(u)=||(Δ+k²)u||²_2, u∈H_0²(Ω).
The physical eigenvalue is λ_{α,j}(Ω)=−k⁴+E_{k,j}(Ω), by integration by parts and source variational form.

Use coordinates (X,Y)∈R×R^{d−1} and
A_k(X,Y)=(k^{(d−1)/(d+1)}X,k^{−1/(d+1)}Y), det A_k=1.
Let P=2i∂_X+Δ_Y. For any compact convex body B with nonempty interior define the closed form domain
D(B)={ f∈L²(R^d): supp f⊆B, Pf∈L²(R^d) distributionally}.
Define μ_m(B), m≥1, the ordered min–max spectrum of ||Pf||² on D(B) in L²(B) (zero extended). We prove compact embedding, dense form domain and graph density of C_c∞(int B), so the eigenvalues are well-defined, positive and discrete. Write
c_{d,m}=inf_{B convex body, |B|=1} μ_m(B).
We prove this infimum is positive, finite, and attained, for every fixed m.

**General convex varying-domain spectral limit.** For ANY compact convex bodies B_k→B in Hausdorff distance, with B of nonempty interior (volumes need not be equal here), and each fixed j,
 k^{−4/(d+1)} E_{k,j}(int(A_k B_k)) → μ_{ceil(j/2)}(B).      (2.1)
The doubling represents the two real-frequency longitudinal carriers. This is independent of how the shapes B_k were selected and requires no smooth boundary or side product representation.

**Global convex shape optimization.** For every fixed j≥1,
 inf_{K convex body, |K|=1} λ_{α,j}(int K)
 =−α²/4 + c_{d,ceil(j/2)}(α/2)^{2/(d+1)}+o(α^{2/(d+1)}).   (2.2)
Every asymptotically minimizing shape family has longitudinal diameter Θ(k^{(d−1)/(d+1)}) and all successive transverse projection diameters Θ(k^{−1/(d+1)}). After translations and rotations to any successive diameter frame, anisotropic rescaling A_k^-1 gives convex bodies in a fixed bounded set, and every subsequential Hausdorff limit has volume 1 and minimizes μ_{ceil(j/2)}. Conversely any limiting minimizer B yields a recovery family K_k=A_k B whose λ_j satisfies (2.2). This localizes near-minimizers without an assumption that an optimizer is rectangular, ellipsoidal, smooth, unique, or preselected. Equivalently ratio of long diameter to each successive short width is Θ(k^{d/(d+1)})=Θ(α^{d/[2(d+1)]}); d=2 gives α^{1/3}. Fixed-volume convex finite-compression first-index or jth existence follows by a simpler compactness argument recorded at the end; no novelty claim on general existence theory.

For a fixed volume V>0, scale physical shape by V^{1/d}; compression transforms α→V^{2/d}α and eigenvalue →V^{−4/d} times unit-volume value. Thus leading −α²/4 and next coefficient c_{d,ceil(j/2)} V^{−4/(d+1)}(α/2)^{2/(d+1)} (check: −4/d+4/[d(d+1)]=−4/(d+1)). No simultaneous V,α scaling is needed.

## 3. Uniform diameter frame and coercivity

### 3.1. Geometric box and segment comparison

Let K be any compact convex body volume 1. Choose unit vector e_1 along a diameter segment of K of length D_1. Project K orthogonally onto e_1⊥, choose e_2 along a diameter segment of that projection of length D_2. Repeat on successive orthogonal complements until e_d. All projected sets are full-dimensional convex within their respective spaces; compactness gives diameter pairs. Projection cannot increase diameters, so D_1≥D_2≥...≥D_d>0. The coordinate width of K along e_i equals D_i: in that projected set the chosen endpoints differ by D_i e_i, giving width at least D_i, and diameter bounds all coordinate differences from above. K therefore lies in a box of side lengths D_i, giving |K|≤∏D_i.

For the reverse comparison, lift each chosen projected diameter pair to points a_i,b_i in K. Their difference vectors v_i=b_i−a_i are triangular in this ordered orthonormal frame: components along e_j with j>i vanish, while e_i component is D_i (orient appropriately). Thus |det(v_1,...,v_d)|=∏D_i. By convexity the Minkowski average of the d segments [a_i,b_i] lies in K. That average is a nondegenerate parallelepiped of volume d^{−d}∏D_i. Hence
       1 ≤ ∏D_i ≤ d^d.                            (3.1)
This uses no delicate John-ellipsoid constants or Rogers–Shephard inequality. In particular D_1≥1. Translation of K so that some point of it is at the origin puts coordinate absolute values ≤D_i. All statements hold for every choice of the successive diameter endpoints.

### 3.2. Coordinate virials for clamped functions on arbitrary convex domains

For normalized u∈H_0²(int K), extend by zero to H²(R^d), denote R=||(Δ+k²)u|| and G=||∇u||. Apply the 1D clamped multiplier y∂_y+1/2 in coordinate i, centered at the midpoint of the supporting interval of length D_i, and Fourier transform the remaining coordinates. For smooth compact test the identity is −Re⟨f''+a f,yf'+f/2⟩=||f'||² for any real a. By Poincaré on the supporting interval and |y|≤D_i/2, residual norm ≥4 D_i^-2||f||, as in audited rectangle packet (2π²/(π+1)>4). This remains true on any subdomain of the supporting slab by zero-extension and C_c∞ approximation in H_0². Plancherel gives
       R≥4 D_i^-2 for every i.                      (3.2)
No assumption that K is a Cartesian product or slices have same length.

Full dilation multiplier (z−z_0)·∇+d/2 about any z_0∈K is skew in real part and gives G²=−Re⟨(Δ+k²)u, Au⟩. Thus
G²≤R(D_1 G+d/2),   |G²−k²|≤R.
Here ||z−z_0||≤D_1. If R≥k²/2 and k≥1, then R≥k/(2D_1) since D_1≥1. Otherwise G≥k/√2≥1/√2, giving D_1G+d/2≤(1+d/√2)D_1G and R≥k/[(√2+d)D_1]. In both cases
       R≥a_d k/D_1, a_d=min(1/2,1/(√2+d)).          (3.3)
Density and H² convergence justify multipliers in nonsmooth domains. These estimates concern all normalized trials.

Combine (3.1)–(3.3): product of lower bounds for D_i (use D_1≥a_d k/R, D_i≥2 R^-1/2 for i≥2) implies
d^d≥a_d 2^{d−1} k R^{−(d+1)/2}.
Therefore R≥c_d k^{2/(d+1)} and E_{k,1}≥c'_d k^{4/(d+1)} uniformly over convex bodies. This is independent of the unrestricted Stein–Tomas lower bound already proved in energy program.

For any family with E_{k,1}≤C k^{4/(d+1)}, take a normalized near-minimizer satisfying R≤C' k^{2/(d+1)}. Then D_1≥c k^{(d−1)/(d+1)} and each D_i≥c k^{−1/(d+1)}. Use ∏D_i≤d^d with all other lower bounds to obtain matching D_1 upper bound and each transverse D_i upper bound:
 D_1≍k^{(d−1)/(d+1)}, D_i≍k^{−1/(d+1)} (i≥2).     (3.4)
Uniform constants depend on d and the energy budget only. Since E_{k,j}≥E_{k,1}, the same shape localization holds at any fixed-index budget.

### 3.3. Compact normalized geometry

Translate by some point of K_k and pass to the above orthonormal frame, which does not affect isotropic physical spectrum. By (3.4), B_k=A_k^-1 K_k in that frame lies in a fixed cube and contains 0. It is a compact convex set of volume1. Blaschke selection gives subsequential Hausdorff convergence to a compact convex B. To verify volume and interior explicitly, B_k⊂B+ε B_unit eventually. Volume outer continuity for these shrinking compact neighborhoods gives 1≤|B|; hence B has nonempty interior (a convex set with empty interior is lower-dimensional). Fix an interior ball B(z_0,ρ)⊂B. Under Hausdorff convergence, support functions converge uniformly, |h_{B_k}(v)−h_B(v)|≤dist_H(B_k,B) for all unit v. For each 0<t<1 the contracted set z_0+t(B−z_0) has a positive uniform inward margin: adding ball radius (1−t)ρ still lies in B by convexity. Consequently all points of the contracted set lie in B_k eventually by support functions. Taking volumes gives 1≥t^d|B|, t↑1 gives |B|≤1. Thus |B|=1 exactly. The same support-function argument shows any compact subset of int B is contained in int B_k eventually (take margin distance to ∂B). This handles upper test recovery across arbitrary varying convex supports and avoiding smooth-boundary assumptions.

## 4. Supported graph domain on all convex sets

For any compact convex B with nonempty interior, D(B) is closed in norm (||f||²+||Pf||²)^1/2, by distributional differentiation continuity and closed support condition. It is a dense domain in L²(B), since boundary has measure zero and smooth compact functions in int B are dense.

**Graph-norm density of smooth compact functions.** This requires care because the anisotropic dilation used for rectangles need NOT shrink an arbitrary convex B into itself. Instead use ordinary mollification followed by ordinary isotropic contraction, which costs a controlled first-order commutator.

Let f∈D(B) and f_ε=ρ_ε*f for a nonnegative C_c∞ mollifier supported in radius ε, integral1. Then f_ε and Pf_ε converge strongly in L² to f,Pf, and supp f_ε⊂B+ε B_unit. Pick B(z_0,ρ)⊂B. For ε<ρ/4 set t=1−2ε/ρ and define S_t g(z)=t^{−d/2} g(z_0+(z−z_0)/t). The new support is contained in z_0+t(B−z_0)+tε B_unit. The contracted B plus (1−t)ρ ball lies inside B by convexity. Since (1−t)ρ−tε≥ε, the support is strictly inside int B. Thus S_t f_ε∈C_c∞(int B).

For P=2i∂_X+Δ_Y,
  P S_t f_ε=t^{−2} S_t Pf_ε+2i(t^{−1}−t^{−2})S_t ∂_X f_ε.    (4.1)
The mismatch is only the first derivative, not second derivative, since the common factor is t^-2. Its norm tends to zero: ε||∂_X f_ε||_2→0 by Plancherel and dominated convergence, because the multiplier ε ξ_X ρ̂(εξ) is uniformly bounded (Schwartz) and tends to zero pointwise, multiplying hat f∈L². Also |t^−1−t^−2|=O(ε), and S_t is unitary on L². By strong continuity of S_t as t↑1 and f_ε,Pf_ε→f,Pf, (4.1) converges to Pf while S_t f_ε→f. This proves graph density without incorrectly assuming ∂_X f itself is L² or Δ_Y f itself is L².

**Graph compactness.** If supports lie in a common bounded cube, for smooth functions integrate the transverse dilation identity in partial Fourier X, with shift a=−2ξ:
||∇_Y f||² ≤ ||Pf||(M||∇_Y f||+(d−1)||f||/2).
Here |Y|≤M; −Re⟨Δ_Y f+af,(Y·∇_Y+(d−1)/2)f⟩=||∇_Yf||² by integration by parts. This gives a uniform ∇_Y bound in graph norm. Also pointwise in ξ, by inner product and absolute value of a,
 2|ξ| ||hat f(ξ,·)||² ≤ ||∇_Yhat f(ξ,·)||² + ||hat Pf(ξ,·)||·||hat f(ξ,·)||.
Integrate Cauchy–Schwarz. Pass to graph-domain elements by the density just proved (or mollification separately, increasing the uniform support cube only by ε), weak derivative and Fourier lower semicontinuity. Thus finite uniform graph norm bounds the first Fourier moment in X and full transverse gradient norm. For displacement h in X, L² translation squared difference bounded by C|h| times first moment using |e^{iξh}−1|²≤C|ξh|; in Y bounded by |h|²||∇_Y f||². Uniform bounded support gives tightness. Kolmogorov–Riesz gives compact embedding, with constants uniform over all bounded supports. The sesquilinear closed form ||Pf||² is densely defined and compactly embedded; associated ordered min–max eigenvalues μ_m(B) exist and diverge. Positivity follows from transverse clamped virial plus Poincaré in any supporting transverse interval (same partial Fourier argument after density) or from the physical lower bound and limit in Section 6. No regularity of B beyond convexity or assumption of simple graph eigenspectrum.
 
## 5. Varying-body limit, all fixed eigenvalues

Write N=k^{2d/(d+1)}. The determinant-one physical scaling A_k gives
 k^{−2/(d+1)} (Δ+k²)u = L_N v,
 L_N=N^-1 ∂_X²+Δ_Y+N,
where v=u∘A_k has support B_k (the equality evaluated at scaled coordinates), and the corresponding min–max correction is ||L_Nv||². Every supported H_0² function has zero extension in H². Let B_k→B with limit interior nonempty; all supports lie in a common cube.

Let P_±=±2i∂_X+Δ_Y, with graph domains D_±(B). Complex conjugation identifies the two graph forms antiunitarily and preserves eigenvalues. The direct sum graph form
 q_∞(f^+,f^-)=||P_+ f^+||²+||P_- f^-||²
on L²(B)⊕L²(B) therefore has jth min–max value ν_j(B)=μ_ceil(j/2)(B), multiplicities counted (even if some μ already repeated).

### 5.1. Compactness and lower bound for arbitrary normalized bounded-energy sequences

Suppose ||v_N||=1, v_N supported in B_k, ||L_N v_N|| bounded. Partial Fourier in X gives a_N(ξ)=N−ξ²/N. Applying transverse dilation with shift a_N real gives uniform ∇_Y v_N bound. Inner-product estimate as in Section 4 implies
 ∫ |a_N(ξ)| ||hat v_N(ξ,·)||² dξ ≤ ||∇_Y v_N||²+||L_Nv_N||·||v_N|| ≤C.
Since |a_N(ξ)|=((|ξ|+N)/N)||ξ|−N|≥||ξ|−N|, Fourier mass stays within tight first moment of ±N. Split orthogonally by sign of ξ with projections Π_± and define f_N^±=e^{∓iNX}Π_±v_N. Norm squares sum1; gradient in Y and first X Fourier moment uniformly bounded. Translation continuity follows.

For physical X tightness despite sign projection nonlocal, choose χ∈C_c∞(−1/2,1/2), equal 1 near0 and 0≤χ≤1. Replace Π_± by multiplier χ((ξ∓N)/N), yielding squared L² error O(N^-1) by first moment distance from shell (away from a fixed fraction of N). After demodulation the smoother envelope is simply convolution in X of e^{∓iNX}v_N with rescaled Schwartz kernel N K_χ(NX). For every η>0, its part outside the Euclidean η-neighborhood of B_k has L² norm →0: if |X shift|<η and Y unchanged, translating a source point of B_k cannot go outside that neighborhood, so only kernel tail |shift|≥η contributes. Young's inequality gives L¹ tail bound tending zero. This proves not only bounded support tightness, but support in the actual possibly nonrectangular limiting B for every L² limit, by Hausdorff convergence and arbitrarily small η. Kolmogorov–Riesz now gives subsequential f_N^±→f^± strongly in L², with sum of squared norms1.

Demodulated residuals g_N^±=e^{∓iNX}Π_±L_N v_N have uniformly bounded L² norms and their squares sum ||L_N v_N||². Exact commutation of multipliers and differentiation gives
 g_N^±=(P_±+N^-1∂_X²) f_N^±.
The last term tends to zero in distributions by bounded L². Weak L² limits of g_N^± are consequently P_±f^±, putting f^± in D_±(B). Weak lower semicontinuity supplies the direct-sum form lower bound, and the argument holds for every finite collection of bounded-energy sequences simultaneously by subsequence extraction.

### 5.2. Upper min–max

Fix j and any j-dimensional subspace of D_+(B)⊕D_-(B) with form supremum near ν_j(B) at unit norm. Approximate an orthonormal basis in graph norm by pairs of smooth compact functions in int B (Section 4 and conjugation), taking approximations accurate enough that the resulting Gram matrix is nonsingular and Rayleigh supremum remains within arbitrary ε of ν_j. This follows by finite-dimensional Gram matrix continuity for both norm and form. For each pair (f^+,f^-), use physical rescaled test v_N=e^{iNX}f^++e^{-iNX}f^-. Its support is inside int B_k eventually by Hausdorff/support-function fact; v_N∈C_c∞(int B_k). Norm Gram matrix tends to pair Hilbert Gram matrix by Riemann–Lebesgue: cross terms involve factor e^{2iNX} times products of compact smooth functions in L¹. Also
 L_N v_N=e^{iNX}(P_+f^++N^-1∂_X² f^+)+e^{-iNX}(P_-f^-+N^-1∂_X² f^-).
The correction terms vanish in L², and residual cross terms again vanish by Riemann–Lebesgue. Thus form Gram matrix converges to pair form matrix. For large N trial space dimension j and its supremum converges to that of the approximating pair subspace. Min–max yields limsup k^−4/(d+1)E_{k,j}≤ν_j(B). Complex tests legitimate: real quadratic operator complexification has the same ordered eigenvalues with multiplicities by spectral theorem; no need separate complex-only min–max assumption.

### 5.3. Lower min–max

Along a liminf subsequence of the bounded normalized jth eigenvalues, take the first j orthonormal rescaled eigenfunctions v_{N,1},...,v_{N,j}. Boundedness follows from upper bound; each satisfies residual energy ≤the jth value. Extract common subsequence from Section 5.1 so each envelope pair converges strongly to (f_l^+,f_l^-) and its residual weakly. Orthogonality is preserved EXACTLY in the pair Hilbert spaces: for any two v_l,v_m,
 ⟨Π_+v_l,Π_+v_m⟩+⟨Π_-v_l,Π_-v_m⟩=⟨v_l,v_m⟩,
and modulation on each sign is unitary. Hence the j limiting pairs are orthonormal. For every coefficient vector a∈C^j, the weak lower bound applied to the linear combination gives
 q_∞(∑ a_l(f_l^+,f_l^-))
 ≤ liminf ||L_N∑ a_l v_{N,l}||²
 ≤ (liminf kth-normalized E_{k,j})∑|a_l|²
along this subsequence, using diagonalization in the physical eigenbasis and the convergence of the jth value. The inequality for all coefficients follows just by the same finite linear weak convergence; no separate coefficient-dependent subsequence required. Min–max on the span of the limiting orthonormal pairs gives ν_j(B)≤liminf normalized E_{k,j}. Together with upper this proves (2.1), for all fixed j and arbitrary Hausdorff-varying convex supports. In particular multiplicities of the graph spectrum need no simplicity hypothesis.

## 6. Convex optimization and recovery

Let I_{k,j}=inf_{|K|=1 convex} E_{k,j}(int K). For any fixed volume-one B, K=A_k B is admissible and Sections 4–5 give finite scaled upper limit ν_j(B). Thus I bounded at the normalized scale, e.g. using any fixed unit box. Uniform convex coercivity from Section 3 gives positive normalized lower bound.

Take a near-infimum sequence K_k with E_{k,j}(int K_k)−I_{k,j}=o(k^{4/(d+1)}). Rotate/translate into a successive diameter frame and rescale by A_k^-1. Spectra invariant under original rotations/translations. Because E_{k,1}≤E_{k,j} and bounded upper budget, Section 3 ensures normalized convex bodies B_k in common cube, each volume1. Along a subsequence realizing liminf of normalized objective, Blaschke gives B_k→B with volume1 and nonempty interior. By (2.1), this liminf equals μ_ceil(j/2)(B)≥c_{d,ceil(j/2)}.

Conversely for ANY volume-one B, the stretched shape recovery K=A_k B gives normalized limit μ_ceil(j/2)(B), so limsup of normalized infimum ≤inf_B μ_ceil(j/2)(B)=c_{d,ceil(j/2)}. Equality follows. Because a subsequential limit B exists in the lower argument and attains this infimum, the minimizing class is nonempty; positivity and finiteness follow from physical coercivity and fixed-box upper. This proves (2.2), and gives limiting minimizers of μ_m for every m (choose j=2m−1). No need a priori compactness of the entire unconstrained variational class B.

For every asymptotically minimizing family and every admissible successive diameter frame, shape estimates (3.4) hold, and the normalized sequence precompact. Every subsequential Hausdorff limit B must achieve μ_ceil(j/2)(B)=c_{d,ceil(j/2)}, since normalized energy already tends to that number. Equivalently distance to the set of limiting minimizers tends to zero among these normalized shapes (otherwise a subsequence at positive distance has a convergent subsubsequence to a minimizer). Conversely each volume-one graph minimizer B gives recovery along K=A_k B without needing its original axes to be diameter axes. The physical shape may have different limiting orientation, but that does not change recovery or the statement.

For every fixed bounded domain, the original ABF comparison yields first correction of order α, and higher eigenvalues ≥first; in d≥2 the optimized convex correction grows as α^{2/(d+1)}=o(α). Thus no fixed shape, including ball or cube, remains a minimizer for all sufficiently large α. This is a rigorous convex-domain consequence, consistent with source numerical observation, not first disproof of global ball optimality.

## 7. Optional finite-compression compactness (standard, no first claim)

For fixed α≥0 (including k=0), a finite energy budget ||(Δ+k²)u|| bounds every coordinate width below via (3.2) for normalized first near-minimizer, and (3.1) therefore bounds all diameters above. A minimizing sequence for jth eigenvalue has no larger first eigenvalue, hence translated convex shapes Hausdorff precompact with volume preserved as in Section 3. For first or any fixed j, take its first j orthonormal zero-extended eigenfunctions; residual bounds imply uniform ||Δu||≤R+k² and hence H² bound via Fourier identity. Compact support and Rellich give strong L² convergence to orthonormal limit functions supported in B. Such a supported H² function belongs to H_0²(int B) by isotropic contraction into interior followed by smooth compact mollification (H² strong continuity under fixed-point contraction and convolution); no exterior-boundary smoothness assumption. Weak lower-semicontinuity of residual form for finite linear combinations supplies lower min–max limit; upper recovery via smooth compact tests in interior as before. Consequently the infimum over convex volume-one bodies is attained at each finite α≥0. This is standard compact shape-existence reasoning recorded for self-containment, not a claimed new finding.

## 8. Verification targets and limitations

Independently reconstruct volume frame using lifted triangular diameter segments and Minkowski average; check all-coordinate and full virial with H_0² zero extension, d factors, upper/lower D scales; volume-preserving anisotropic scaling N=k^{2d/(d+1)}; exact shape compactness and support-function recovery; arbitrary convex graph density (isotropic vs parabolic scaling and commutator uses FIRST derivative only); actual support B not merely bounding cube via cutoff tails in Euclidean neighborhood; paired complex min–max doubling and orthogonality, all fixed j but not growing index. Verify source scopes and prior energy unrestricted exponent/boxes credited. No explicit minimizer B or uniqueness, no exact optimized coefficient for unrestricted nonconvex domains, no source full Problem 1 solve, no physical performance statement. External priority still provisional. 
