# All Zhang intersection-body periods and global convergence by alternating Hölder maximization

We give a unified proof of global period classification in all dimensions n≥3, for the classical intersection body and every lower Zhang intersection-body order, and solve the associated global convergence problem in the classes stated below. The period-one and period-two classification of the classical operator by Milman–Shabelman–Yehudayoff (Invent. Math. 2025) had left the full Fish–Nazarov–Ryabogin–Zvavitch periodic-point question open. We explicitly credit the intervening Lin–Tang result (arXiv:2611.23812v2, December 2026), whose theorem on the composite bi-dual operator at its classical endpoint already implies the full classical period classification. Our direct single-step argument also handles the distinct lower Zhang operators and supplies global dynamics, which are not conclusions of that antecedent. The new step is an increasing affine-invariant Rayleigh quotient obtained by alternating exact Hölder maximization for the self-adjoint spherical Radon transform. For classical symmetric convex bodies this gives global attraction of the ellipsoid class; for every lower order it gives global uniform radial convergence to the ball for arbitrary star bodies. The period-one and period-two classification theorems themselves are essential prior results and are not reproved here.

## 1. Exact statements and source

Let σ be the spherical probability measure on S^{n−1}, n≥3, and let
\[
 R f(u)=\int_{S^{n-1}\cap u^\perp} f(v)\,d\sigma_{u^\perp}(v)
\]
be the probability-normalized Funk transform. For i=1,...,n−1 the Zhang intersection-body operator I_i has radial function a_n R(ρ^i), with a_n=ω_{n−1} the volume of the unit (n−1)-ball. The top order I_{n−1}=I is the classical intersection body. The multiplicative constant is irrelevant to projective shape iteration; a star body has continuous positive radial function ρ.

Write q=i+1 and q'=q/i. We use the normalized radial shape map
\[
 T_i r=\frac{R(r^i)}{\|R(r^i)\|_{q}},\qquad
 \|r\|_q=1.                                                    \tag{1}
\]
Throughout the proof, normalized L^p norms refer to σ. Normalizing a positive radial function to L^q norm one fixes dual volume, and is ordinary volume normalization at the top order. The homogeneity of I_i implies that its normalized iterates are exactly (1), whether one normalizes at every step or only at the end.

**Theorem 1 (all projective periods).** For any star body K in R^n and any integer m≥1, if I_i^m K=cK for some c>0, then:
* If i≤n−2, K is a centered Euclidean ball.
* If i=n−1 and m is even, K is a centered ellipsoid.
* If i=n−1 and m is odd, K is a centered Euclidean ball.

Conversely all bodies listed in their respective cases satisfy the projective periodic equation.

**Theorem 2 (global attraction).** For i≤n−2 and any star body K, the normalized radial iterates (1) converge uniformly to the constant 1. For i=n−1 and any origin-symmetric convex body K, the normalized iterates converge to the centered ellipsoid class in Banach–Mazur distance: their distance to the Euclidean ball tends to one. The same top-order conclusion holds whenever a top-order iterate is an origin-symmetric convex body. No assertion of global Banach–Mazur convergence of arbitrary nonsymmetric or nonconvex top-order initial shapes is made.

The two-cycle input is the following exact published theorem. E. Milman, S. Shabelman, A. Yehudayoff, *Fixed and periodic points of the intersection body operator*, Invent. Math. 241 (2025), 509–558, DOI 10.1007/s00222-025-01342-z, Theorem 1.1, classifies I²K=cK for all star bodies as centered ellipsoids; Corollary 1.2 gives centered balls for IK=cK. The paragraph following Corollary 1.2 explicitly describes their result as a partial answer to the periodic-point question raised by Fish, Nazarov, Ryabogin and Zvavitch. C. Lin and G. Xiong, *Fixed and periodic points of the intersection body operators of lower orders*, arXiv:2510.26381v1, Theorem 1.1, classifies I_i²K=cK as centered balls for i≤n−2. Both are invoked for continuous positive radial functions only. The lower-order source also states Theorem 1.3, a generalized Busemann inequality; we will obtain the needed bounded operator norm directly by interpolating the classical Busemann inequality.

## 2. A strict-step Lyapunov function

The Funk operator is nonnegative, preserves constants and spherical integrals, and is self-adjoint in the dual pairing on appropriate L^p spaces:
\[
 \int f\,Rg\,d\sigma=\int Rf\,g\,d\sigma .
\]
Indeed, the probability measure on ordered orthogonal unit pairs obtained by first drawing u uniformly then v uniformly on its equator is invariant under exchange of the pair. Fubini proves the identity for bounded functions and then for the integrable dual expressions below by approximation.

Put r_j=T_i^j r_0, f_j=r_j^i and
\[
 a_j=\|Rf_j\|_q .
\]
Then f_j≥0, \|f_j\|_{q'}=1 and f_{j+1}=(Rf_j/a_j)^i. This is the unique nonnegative L^{q'} unit function maximizing its dual pairing with Rf_j, by Hölder's inequality and its equality condition. Consequently
\[
 a_j=\int f_{j+1} Rf_j\,d\sigma
     =\int f_j Rf_{j+1}\,d\sigma
     \le\|R f_{j+1}\|_q=a_{j+1}.                               \tag{2}
\]
Since q>1 and q'>1, the equality condition in the last inequality is exactly f_j=(Rf_{j+1}/a_{j+1})^i=f_{j+2}. Thus the sequence a_j is nondecreasing, and
\[
 a_{j+1}=a_j \quad\Longleftrightarrow\quad r_{j+2}=r_j.           \tag{3}
\]
The argument holds literally for continuous positive functions; it also holds for nonnegative normalized measurable functions in the indicated spaces whenever R maps L^{q'} boundedly to L^q, a condition proved in §4.

A projectively periodic star body has a periodic sequence r_j, so (2) is constant and (3) makes it period at most two. The cited two-cycle classification gives the only possible shapes. In the top order, an odd period and period two imply period one, so the fixed-point classification forces a ball. Conversely the cited fixed/two-cycle theorems provide all listed solutions, with positive proportionality constants. This proves Theorem 1. This argument uses no spectral perturbation, convexity, or symmetry assumption on the initial star body. The classical-order periodic conclusion also follows from Lin–Tang's recent theorem on the bi-dual operator proportional to I², as explained in §5; the present direct single-step proof applies to the lower Zhang operators as well.

## 3. Classical order: global Banach–Mazur convergence

For i=n−1 define the scale-invariant shape energy of a star body by
\[
 A(K)=\frac{|IK|^{1/n}}{\omega_{n-1}\omega_n^{(2-n)/n}
                 |K|^{(n-1)/n}}
      =\frac{\|R(\rho_K^{n-1})\|_n}{\|\rho_K\|_n^{n-1}}.         \tag{4}
\]
Here |K|=ω_n \int ρ_K^n dσ, so the equality of the two formulas follows directly by substitution. In particular the factor in the first denominator is ω_{n−1}ω_n^{(2−n)/n}. The classical Busemann intersection inequality says A(K)≤1 for centered star bodies, with equality for centered ellipsoids in n≥3; the source Milman–Shabelman–Yehudayoff §1 records the inequality and equality for general star bodies as well. Invertible linear maps act by the exact classical equivariance
\[
 I(LK)=|\det L|\,L^{-T}(IK).
\]
Thus A(LK)=A(K), and the successor energy gap
\[
 G(K)=A(IK)-A(K)\ge0
\]
is invariant under all invertible linear maps as well. Equation (3) and the prior two-cycle theorem say that G(K)=0 exactly for centered ellipsoids.

When K is an origin-symmetric convex body, each IK is again an origin-symmetric convex body by Busemann's convexity theorem. All these bodies admit a centered John normalization B⊂L_j I^jK⊂√n B. The normalized bodies converge along subsequences in the Hausdorff metric, by the Blaschke selection theorem, to origin-symmetric full-dimensional convex bodies in the same sandwich. On this sandwich radial functions converge uniformly under Hausdorff convergence (e.g. pass to the uniformly convergent gauges using polarity and the common positive inradius). Both A and G are therefore continuous there: the formula for R is a contraction in the uniform norm, and volumes are continuous by radial integration. The monotone bounded sequence A(I^jK) has a limit by (2), so G(I^jK) tends to zero. Every cluster point of the John-normalized bodies must satisfy G=0, hence is an ellipsoid by the prior classification. If the Banach–Mazur distance to the ball did not tend to one, some sequence of normalized bodies of distance bounded away from one would have such an ellipsoidal cluster point. This is impossible, since convergence to a full-dimensional ellipsoid in the uniform radial norm gives a multiplicative ellipsoid sandwich with ratio tending to one. This proves the top-order claim of Theorem 2. The same reasoning starts after any finite iterate that is an origin-symmetric convex body. An immediate additional global recurrence result requires no convexity: if I^m K=LK for any nonsingular linear L and integer m≥1, then affine invariance of A gives equality of the initial and mth energy and hence G(K)=0, so K is a centered ellipsoid by the prior two-cycle classification. More generally, suppose a subsequence I^{m_j} K, with m_j→∞, converges back to K in the multiplicative radial Banach–Mazur sense (there are nonsingular L_j with radial functions of L_jI^{m_j}K converging uniformly to ρ_K). Affine invariance and continuity of (4) under this convergence force the initial energy to equal its monotone limit, giving the same conclusion. These return claims concern centered linear coordinate changes, not translations.

## 4. Lower orders: subcritical compactness and regularity

We give all details needed to pass to nonnegative measurable limits of the normalized iterates, so the cited geometric classification is used only after the limits are shown to define actual star bodies.

### 4.1. Operator interpolation and compactness

The Busemann inequality recorded above, applied to a positive continuous function f=ρ^{n−1}, gives
\[
 \|Rf\|_n\le\|f\|_{n/(n-1)} .
\]
Nonnegative continuous functions follow by adding an arbitrarily small constant, then arbitrary nonnegative functions by density and bounded operator extension; signed functions follow from |Rf|≤R|f|. The probability averaging is also an L^∞ contraction and an L² contraction. Interpolation between the endpoint and L^∞ gives
\[
 \|Rf\|_{(n-1)p}\le\|f\|_p,\qquad p\ge n/(n-1),                \tag{5}
\]
for every finite p (and the obvious L^∞ endpoint). Interpolation between the endpoint and L² shows \|Rf\|_q≤\|f\|_{q'} when q=i+1, q'=(i+1)/i. In fact the map R:L^{q'}→L^q is compact whenever 1≤i<n−1. Here is a direct verification. The Funk transform is diagonal on spherical harmonics, with zero eigenvalues in odd degrees and in degree 2k the multiplier
\[
 (-1)^k\frac{1\cdot3\cdots(2k-1)}
                   {(n-1)(n+1)\cdots(n+2k-3)} .
\]
These multipliers tend to zero for n≥3, since the absolute ratio of successive terms is (2k+1)/(n+2k−1), with divergent sum of one-minus-ratios. This familiar identity follows by evaluating the Gegenbauer zonal polynomial of degree 2k at zero and dividing by its value at one (or applying the Funk–Hecke formula to the equatorial measure). Finite-dimensional harmonic subspaces form a complete orthogonal decomposition of L², so R is compact on L².

To transfer compactness, let J_ε be smooth positive approximate-identity convolution on the sphere by rotations, equivalently the spherical heat semigroup at a positive parameter tending to zero. It is a contraction on every L^p, converges strongly to the identity on L², and is smoothing. Compactness of R on L² implies \|(1−J_ε)R\|_{2→2}→0 (strong convergence is uniform on compact sets). Its norm L^{n/(n−1)}→L^n is bounded by 2, by the endpoint inequality and contraction. Interpolation gives \|(1−J_ε)R\|_{q'→q}→0 at every strict intermediate exponent; at i=1 it was already the L² assertion. For each ε>0, J_ε R:L^{q'}→L^q is compact because R is bounded into L^q and J_ε has a smooth bounded kernel on the compact sphere, mapping bounded L^q sets to uniformly bounded equicontinuous functions. The norm limit of compact operators is compact. This proves the claim.

### 4.2. A two-step kernel

The operator R² on the sphere has an ordinary convolution density
\[
 R^2 g(u)=c_n\int_{S^{n-1}}
             \frac{g(w)}{(1-(u\cdot w)^2)^{1/2}}\,d\sigma(w) .   \tag{6}
\]
Indeed draw v on u^\perp and then w on v^\perp. The rotational distribution of w about u is invariant; conditional on v, the coordinate u·w has the standard first-coordinate distribution of a uniform point on the sphere S^{n-2} in v^\perp. Its density is proportional to (1−t²)^{(n−4)/2}, whereas the first-coordinate density of a uniform point on S^{n-1} is proportional to (1−t²)^{(n−3)/2}. Their ratio is the asserted kernel (n=3 included), with c_n>0 chosen for probability normalization. Both distributions have no endpoint atoms. In particular the kernel is strictly positive almost everywhere, and belongs uniformly in u to L^s(dσ_w) for every 1≤s<n−1: near t=±1 this follows by integrating the power (n−3−s)/2. Therefore R² maps L^p boundedly to L^∞ if p>(n−1)/(n−2).

### 4.3. Compact orbit and star-body limit

Let r_0 be positive continuous, normalized \|r_0\|_q=1. On the sequence r_j, (2) implies a_j≥a_0>0 and a_j≤1 by §4.1. The power map r→r^i is continuous from the nonnegative L^q cone to L^{q'}, by the usual power-difference bound and Hölder. Compactness of R therefore implies that the sequence (r_j)_{j≥1} is relatively compact in L^q, after division by denominators uniformly bounded away from zero. Any cluster point r is nonnegative, has norm one, and has a=\|Rr^i\|_q≥a_0. The map T_i is continuous in L^q near r, and the successors have denominator at least a_0 as well. Pass to a convergent subsequence in the consecutive differences a_{j+1}−a_j→0. Continuity and (3) give T_i² r=r in L^q.

Write s=T_i r; then r=T_i s, and both are nonnegative with positive finite denominators. By (5) each step maps any radial input in L^b, b≥q, into L^{b(n−1)/i}. Since (n−1)/i>1, the two-cycle relation gives r,s in every finite L^b by iterating this integrability improvement. To upgrade to bounded functions, Jensen's inequality for the probability equatorial measure gives
\[
 R[(R(r^i))^i]\le R^2(r^{i^2}) .
\]
The right side is bounded by (6) and the arbitrarily high finite integrability of r. The two-cycle equation therefore gives r∈L^∞; the same argument bounds s.

We also need continuous representatives, not merely essentially bounded functions. The following estimate gives this and will be useful for uniform convergence. For nonnegative a,b with sufficiently high finite L^p norms,
\[
\begin{split}
 &\|R[(Ra^i)^i]-R[(Rb^i)^i]\|_\infty\\
 &\quad\le i\,\|R^2|a^i-b^i|^i\|_\infty^{1/i}
               \|R^2(a^i+b^i)^i\|_\infty^{(i-1)/i}.           \tag{7}
\end{split}
\]
For i=1 the last factor is interpreted as one and the estimate follows from positivity. For i≥2 use |x^i−y^i|≤i|x−y|(x+y)^{i−1}, positivity of R, Hölder in the outer equatorial integral with exponents i and i/(i−1), and Jensen in the inner integrals. Equation (6) bounds both factors whenever the indicated powers are in high enough finite L^p. Thus the map a→R[(Ra^i)^i] is continuous from the nonnegative L^b cone into L^∞ on bounded sets, for any fixed b>i²(n−1)/(n−2); this follows from the power map continuity in the corresponding finite L^p spaces. Approximate an arbitrary such a by nonnegative continuous functions in L^b. The images of those approximants are continuous, since R maps continuous functions to continuous functions by rotation covariance. Their uniform essential convergence gives a continuous version of the image, because the supremum and essential supremum of a continuous spherical function coincide. Apply this to the two-cycle relation to make r,s continuous. Their equation then holds pointwise.

They are strictly positive. If r(u)=0, its two-cycle equation says R[(Rr^i)^i](u)=0. Nonnegativity then gives Rr^i(v)=0 for equator-almost every v perpendicular to u, so R²(r^i)(u)=0. Formula (6) with continuous r≥0 not identically zero contradicts this. Hence r>0 everywhere, and similarly s>0. They are now genuine star bodies. The prior Lin–Xiong Theorem 1.1 makes r constant, hence r=1 by normalization. All cluster points in L^q equal one, proving r_j→1 in L^q.

### 4.4. Uniform convergence

The operator bound (5), continuity of the power map, and convergence a_j→1 (by L^q convergence and boundedness R:L^{q'}→L^q) give the following elementary bootstrap. If r_j→1 in L^b with b≥q, then r_j^i→1 in L^{b/i}, and hence Rr_j^i→1 in L^{b(n−1)/i}. Dividing by a_j→1 shows that r_{j+1}, equivalently the same tail sequence r_j, converges to one in the latter space. Iterate finitely many times to obtain convergence in any prescribed large finite exponent b. In particular take b>i²(n−1)/(n−2). By (7), the unnormalized two-step expression R[(Rr_j^i)^i] converges uniformly to one. Normalizing it in L^q gives exactly r_{j+2}; its denominator tends to one by this same uniform convergence. Thus r_j→1 uniformly, proving the remaining part of Theorem 2.

## 5. Scope and source checks

The classical Busemann inequality and Busemann convexity theorem are used as established results, as is the top-order GL equivariance recorded in Milman–Shabelman–Yehudayoff, Eq. (8.1). Exact references: their published article https://link.springer.com/article/10.1007/s00222-025-01342-z , Theorem 1.1 and Corollary 1.2; Lin–Xiong https://arxiv.org/html/2510.26381v1 , Theorem 1.1. Fish–Nazarov–Ryabogin–Zvavitch, *The unit ball is an attractor of the intersection body operator*, Adv. Math. 226 (2011), provides the original local attraction theorem and the periodic-point question. S. Spektor, arXiv:2607.09412v1 explicitly describes its own method as perturbative and leaves global periods m≥3 open as of that version. The subsequently updated Y. Lin and Z. Tang, *Fixed and periodic shapes of bi-dual intersection operators with integer indices*, arXiv:2611.23812v2 (15 December 2026), https://arxiv.org/html/2611.23812v2 , Theorems 1.1 and 1.2 and §1.2, establishes strict Lyapunov monotonicity and full fixed/periodic shape classification for its bi-dual family. Their endpoint m=n−1,q=n is a positive constant times I²; thus their theorem already implies all classical periods by applying it to (I²)^m, then using the parity classification. At m=n−1 and q<n their operator is proportional to I_{q−1} composed with the classical I, not the lower Zhang operator I_i itself. We credit the classical-period implication and the related composite power-step Lyapunov principle fully. The direct single-step argument here, its lower Zhang all-period scope, and the global convergence statements are the distinct contributions; no first classical-period result is asserted. The lower-order convergence is uniform in radial coordinates after the individual dual-volume normalization, not just Banach–Mazur convergence. The top-order convergence in this manuscript is restricted to symmetric convex bodies (or a finite preliminary iterate in that class), and is modulo ellipsoids. No global convergence claim for the entire top-order star-body class is made.

Current source and priority: primary MSY, Lin–Xiong, Spektor and Lin–Tang v2 directly checked. The updated Lin–Tang endpoint implication is explicitly credited above. The live WRS 14,045-record and AIRR 5,356-record full scans at 07:08 UTC on 2027-01-02 returned no matching lower Zhang all-period or global convergence theorem. The director's fresh broad canonical repository gate found the earlier translated local Gardner project only, a distinct scope. Four independent cold reconstructions (director and three reviewers) found no mathematical gap in the 17,289-byte core, including the compactness, two-step kernel and positivity arguments. These are internal mathematical reconstructions, not external peer review or formal proof certification.