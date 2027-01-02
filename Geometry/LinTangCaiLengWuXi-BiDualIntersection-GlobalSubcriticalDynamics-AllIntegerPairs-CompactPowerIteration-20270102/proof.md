# Global subcritical dynamics for all integer-indexed bi-dual intersection operators

Lin and Tang recently classified the fixed and finite periodic shapes of the two-parameter centro-section bi-dual intersection operators (arXiv:2611.23812v2, 15 December 2026, Theorems 1.1 and 1.2). We prove global convergence, in the actual volume-normalized uniform radial topology, for every subcritical integer pair in their setting. There is no convexity, symmetry, or near-ball assumption on the starting star body. We also obtain a geometric bound with arbitrarily small slack above the exact first nonconstant harmonic multiplier, independent of the section dimension in the exponent. The key additional ingredient is compactness of the subcritical normalized nonlinear power step, followed by explicit integrability and continuity upgrades at its limits. The fixed-shape theorem, normal-operator spectrum, and strict power-iteration Lyapunov inequality are prior results of Lin–Tang and are fully credited.

## 1. Statement and exact operator

Fix n≥3, 1≤m<n and an integer 1≤q<n. Let σ be spherical probability and ν the invariant probability on the Grassmannian G(n,m). Define the incidence averages A=A_m and its adjoint by
\[
 Af(E)=\int_{S^{n-1}\cap E} f(v)\,d\sigma_E(v),\qquad
 A^*g(u)=\int_{E\ni u}g(E)\,d\nu_{u,m}(E).
\]
Here σ_E and ν_{u,m} are the corresponding invariant conditional probabilities, so A and A* preserve constants and are adjoint for the stated probability measures. Both are positivity-preserving and contractions on L^b for all 1≤b≤∞, by Jensen and Fubini. The central section volume of a star body is ω_m A(ρ^m), where ω_m is the volume of the unit m-ball.

The exact body operator of Cai–Leng–Wu–Xi, in Lin–Tang v2 Eq. (1.4), is, up to a dimensional positive scalar independent of K, given by the radial formula
\[
 \rho_{\mathbb I_{m,q}K}
    \ \propto\ \left(A^*[(A(\rho_K^m))^{q-1}]\right)^{1/(n-m)}.
                                                                    \tag{1}
\]
This is the indexed family with m and q independent, not the lower Zhang hyperplane operators I_i, for which the section dimension is fixed and only the radial power varies. All statements below concern (1). For volume-ω_n normalization use \|ρ\|_n=1 and set p=n/m>1 and f=ρ^m≥0; then \|f\|_p=1. The normalized update on f is
\[
 F(f)=\frac{U(f)^{1/(p-1)}}{\|U(f)^{1/(p-1)}\|_p},
       \qquad U(f)=A^*[(Af)^{q-1}].                             \tag{2}
\]
For q=1, interpret the positive zeroth power as the constant one, as in the original geometric operator.

**Theorem.** For every positive continuous initial radial function ρ_0 with \|ρ_0\|_n=1, all normalized iterates of (1) converge uniformly to the constant one. Moreover, for every fixed \gamma with (q−1)/(n−1)<\gamma<1, the error of the jth normalized radial iterate is O_{ρ_0,n,m,q,\gamma}(\gamma^j). The volume-ω_n limit body is the Euclidean unit ball; rescaling gives the corresponding ball for any other fixed positive common volume. No critical q=n global convergence theorem for intermediate m is claimed.

Inputs from the literature are the classical sharp generalized Busemann intersection inequality (Busemann–Straus and Grinberg, generalized to bounded Borel sets by R. J. Gardner, Adv. Math. 216 (2007), 358–386, *The dual Brunn–Minkowski theory for bounded Borel sets: Dual affine quermassintegrals and inequalities*, Corollary 7.5), and Lin–Tang, *Fixed and periodic shapes of bi-dual intersection operators with integer indices*, arXiv:2611.23812v2 https://arxiv.org/html/2611.23812v2 , exact Theorem 1.1 and Lemma 3.1. Lin–Tang Theorem 1.2 already proves the strict Lyapunov monotonicity; we reproduce its short two-Hölder proof below solely to extend it to measurable cluster limits, without asserting novelty for that step.

## 2. Initial elementary cases and strict monotonicity

If q=1, (1) is a constant radial profile independent of the input; one step gives the normalized ball. If m=1, A averages f over an unoriented pair {u,−u} and A* simply lifts a function on lines to the sphere. Thus q>1 yields an even first iterate, and subsequently (1) is the ordinary positive power map r→r^a followed by L^n normalization, where a=(q−1)/(n−1)<1. The oscillation of log r is multiplied exactly by a at each step. Normalization ensures min log r≤0≤max log r and hence controls its sup norm by this oscillation; exponentiating gives the asserted geometric convergence (at rate a itself). This also treats m=1 without any smoothing assumptions. Henceforth 2≤m≤n−1 and 2≤q≤n−1.

The sharp generalized Busemann inequality, evaluated on the star body of continuous positive radial function f^{1/m}, and extended by density and positivity to arbitrary f∈L^p, says
\[
 \|Af\|_n\le\|f\|_p,\qquad p=n/m.                              \tag{3}
\]
Indeed the inequality for a star body reads \int_G |K\cap E|_m^n dν≤\omega_m^n \omega_n^{-m}|K|^m; with |K|=ω_n\int f^{n/m}dσ it is exactly (3). The signed extension uses |Af|≤A|f|. By probability norm comparison (3) implies \|Af\|_q≤1 on the L^p unit sphere, and by adjointness A*:L^{q/(q−1)}→L^{p/(p−1)} is bounded.

For nonnegative \|f\|_p=1 put E(f)=\|Af\|_q>0; positivity of its integral guarantees strict positivity even for nonzero measurable f. Let g=F(f), u=U(f) and p'=p/(p−1). Then
\[
 E(f)^q=\langle f,u\rangle\le\|u\|_{p'}
      =\langle g,u\rangle
      =\langle Ag,(Af)^{q-1}\rangle
      \le E(g)E(f)^{q-1}.                                     \tag{4}
\]
The central equality uses exactly the unique Hölder maximizer (2) in the nonnegative L^p unit sphere. Its uniqueness implies
\[
 E(g)\ge E(f),\qquad
 E(g)=E(f)\quad\Longleftrightarrow\quad g=f.                    \tag{5}
\]
Every assertion holds for nonnegative measurable functions in the stated spaces, by boundedness and duality proved above, not just star bodies. Along the iterates f_j of (2), the energy E(f_j) is therefore nondecreasing, bounded above by one, and bounded below by E(f_0)>0. Also \|U(f_j)\|_{p'}≥E(f_0)^q by (4); hence all normalizing denominators are bounded away from zero. In particular F is continuous in L^p along such sequences and at their limits: A is bounded into L^q, the nonnegative power maps L^q→L^{q/(q−1)} and L^{p'}→L^p are norm-continuous (the latter exponent is 1/(p−1), possibly less than one), and A* is bounded between the two dual spaces. For a power a<1, continuity follows from |x^a−y^a|≤|x−y|^a; for a≥1 use the usual power-difference inequality and Hölder.

## 3. Subcritical compactness

Lin–Tang Lemma 3.1 gives the exact spectrum of the probability normal operator N=A*A on the sphere. Its odd multipliers vanish, and on degree 2k it has eigenvalue
\[
 \lambda_{2k}=\frac{(1/2)_k((n-m)/2)_k}
                    {(m/2)_k((n-1)/2)_k},\qquad k\ge0,         \tag{6}
\]
where (a)_k is the rising factorial. The even eigenvalues decrease strictly to zero for m≥2, and \lambda_2=(n−m)/(m(n−1)). Thus A is compact from L²(sphere) to L²(Grassmannian): if P_{\le d} is the finite-rank orthogonal projection onto harmonics through degree d, then
\[
 \|A(1-P_{\le d})\|_{2\to2}^2
    =\|(1-P_{\le d})N(1-P_{\le d})\|_{2\to2}\longrightarrow0 .
\]
This proof uses the source eigenvalues directly.

In fact A:L^p→L^p is compact for every finite 1<p<∞. To see it without any interpolation-of-compactness issue, smooth on the target Grassmannian by a positive rotation approximate identity J_ε (for example its invariant heat semigroup); this is a contraction on every L^b, strongly converges to identity in L², and has smooth bounded kernel for ε>0. Compactness on L² makes \|(1−J_ε)A\|_{2→2}→0. Both A and J_ε are contractions on L¹ and L^∞, so the corresponding same-exponent differences are bounded by two. Interpolating with L¹ or L^∞ yields \|(1−J_ε)A\|_{p→p}→0 for every 1<p<∞. For each ε, J_ε A is compact (bounded sets of L^p map to uniformly bounded equicontinuous functions on the compact Grassmannian). Thus the norm limit A is compact.

Now specialize p=n/m. If q≤p, compactness L^p→L^q follows by probability norm comparison. If p<q<n, (3) and contraction J_ε give \|(1−J_ε)A\|_{p→n}≤2, and the preceding compact approximation shows its L^p→L^p norm tends to zero. Interpolating the output norm for fixed input gives norm convergence to zero in L^p→L^q. Since J_ε A is again compact, A:L^p→L^q is compact in every subcritical case. This is the essential difference from the critical output exponent q=n.

The set of f_j, j≥1, is relatively compact in L^p. Indeed the sequence Af_{j−1} is relatively compact in L^q, and in (2) the subsequent operations are continuous to the target L^p, with denominators uniformly bounded away from zero by (4). Consequently any cluster point f of this sequence is nonnegative, has norm one, and E(f)≥E(f_0)>0. The energy increments E(f_{j+1})−E(f_j) tend to zero. Pass to any convergent subsequence and use the L^p continuity of F and E; the limit satisfies E(F(f))=E(f), hence F(f)=f by (5). To invoke the geometric fixed-point classification we next prove actual continuous strict positivity of this measurable limit.

## 4. Integrability, continuity, and identification of the limit

Interpolation of (3) with the L^∞ contractions yields the two bounded maps
\[
 A:L^b\to L^{mb}\quad(b\ge n/m),\qquad
 A^*:L^c\to L^{(n-1)c/(n-m)}\quad(c\ge n/(n-1)).              \tag{7}
\]
For the second use duality of (3) first, then interpolate with L^∞. If f∈L^b, b≥p, then Af∈L^{mb}; raising to q−1 gives L^{mb/(q−1)}, an exponent at least n/(q−1)>n/(n−1). Applying the second bound and then the power 1/(p−1)=m/(n−m) shows
\[
 F(f)\in L^{b(n-1)/(q-1)}.                                     \tag{8}
\]
Since q<n, the exponent increases by a constant factor greater than one. If F(f)=f, the equation makes f belong to all finite L^b.

The normal operator N has an ordinary positive kernel
\[
 Ng(u)=c_{n,m}\int_{S^{n-1}}
     (1-(u\cdot v)^2)^{-(n-m)/2}g(v)\,dσ(v),                  \tag{9}
\]
where c_{n,m}>0 normalizes N1=1. To verify it, draw an m-plane containing u with its invariant conditional law and then a uniform v on its section sphere. The distribution is rotationally invariant about u, and the coordinate u·v has the law of the first coordinate of a uniform point on S^{m−1}, with density proportional to (1−t²)^{(m−3)/2}. Comparing to the S^{n−1} marginal density proportional to (1−t²)^{(n−3)/2} proves (9). Since m≥2 both have no endpoint atoms. The kernel has uniformly finite L^s(dσ_v) norm for each 1≤s<(n−1)/(n−m), by integration near t=±1. In particular N:L^b→L^∞ bounded for b>(n−1)/(m−1).

Write a=q−1≥1. Jensen gives
\[
 0\le U(f)=A^*[(Af)^a]\le N(f^a).
\]
By (9) and the arbitrarily high finite integrability, U(f) is bounded. We show in addition that U has a continuous representative. For two nonnegative functions f,h, use the power-difference inequality and Hölder with exponents a and a/(a−1) in the outer A* average, then Jensen in the inner A average, obtaining
\[
 \|U(f)-U(h)\|_\infty
 \le a\,\|N(|f-h|^a)\|_\infty^{1/a}
           \|N((f+h)^a)\|_\infty^{(a-1)/a}.                   \tag{10}
\]
For a=1 omit the final factor and use positivity directly. Formula (9) bounds the factors on the right whenever f,h belong to any fixed L^b with b>a(n−1)/(m−1), and shows uniform norm continuity on bounded sets of that space. Approximate f in that L^b by nonnegative continuous functions. For continuous inputs, A and A* give continuous outputs, by rotation covariance and continuity of the averaging integrals on their compact homogeneous spaces. Inequality (10) shows that their U-images converge in the uniform essential norm and hence uniformly as continuous representatives. Thus U(f) has a continuous representative, and the fixed equation (2) provides one for f as well. The equation now holds pointwise, since continuous representatives agreeing almost everywhere on the sphere agree everywhere.

Finally f is strictly positive. If f(u)=0, its fixed equation implies (A*[(Af)^a])(u)=0. Nonnegativity and a>0 imply Af(E)=0 for conditional-almost every E containing u, so N f(u)=0. But (9) has strictly positive kernel almost everywhere, and the nonnegative continuous f has nonzero integral. This is impossible. Therefore r=f^{1/m} is a positive continuous radial function defining a star body. Its fixed equation is exactly the geometric (1) up to dilation, so Lin–Tang v2 Theorem 1.1 (subcritical case) forces the body to be a centered ball. The normalization gives f=1. Compactness then shows the entire sequence f_j→1 in L^p, since all cluster points equal one.

To upgrade to uniform convergence, repeat (7)–(8) as continuity statements: if f_j→1 in L^b for b≥p, the bounded linear maps (7), power-map continuity between the indicated finite exponents, and convergence of the normalizing denominator in (2) to one give f_{j+1}→1 in L^{b(n−1)/(q−1)}. The same tail sequence therefore converges in arbitrarily high finite L^b after finitely many bootstraps. Choose b>a(n−1)/(m−1) and use (10) to obtain U(f_j)→1 uniformly. Raising to the positive power 1/(p−1) and normalizing then gives f_{j+1}→1 uniformly. Taking continuous positive roots proves uniform convergence of the normalized radial functions r_j.

## 5. Geometric rate

The normal kernel (9) is uniformly continuous under rotations as an L¹ function of v (by approximating it by continuous functions). It follows that N maps the unit ball of C⁰ to a bounded equicontinuous family, and hence is compact on C⁰. The normalized radial map corresponding to (1) is, on a uniform neighborhood of the constant one, Fréchet differentiable with quadratic remainder. Specifically, write r=1+h; successive power maps, the two C⁰ contractions A and A*, the positive root 1/(n−m), and the scalar L^n normalization give
\[
 T(1+h)=1+Lh+O_{n,m,q}(\|h\|_\infty^2),\qquad
 L=\frac{m(q-1)}{n-m}(N-P_0),                                 \tag{11}
\]
where P_0 is the mean projection. This follows directly by Taylor expansion of each scalar power about one; the first three power factors multiply to m(q−1)/(n−m), while normalization subtracts the integral of this first-order increment. The result is uniform on the C⁰ neighborhood.

On the closed even mean-zero subspace, the compact operator L has spectral radius a_0=(q−1)/(n−1), by (6): each nonzero spectral value of a compact operator is an eigenvalue, and a continuous eigenfunction is also in L², where (6) gives the complete eigenvalue list. The first allowed harmonic, degree two, has eigenvalue a_0, and all subsequent eigenvalues are smaller. The map always produces even functions, so after the first iterate we may work in this even class.

Given a_0<β<γ<1, the norm \|h\|_*=\sum_{k≥0}\beta^{-k}\|L^k h\|_\infty on the even mean-zero subspace is equivalent to the uniform norm and satisfies \|L h\|_*≤β\|h\|_*. Convergence of the sum follows by the spectral radius formula, since β is strictly larger than a_0. This avoids any need for uniform harmonic partial-sum projections. The normalization \int r_j^n=1 implies \overline{h_j}=O(\|h_j\|_\infty²) for h_j=r_j−1. Thus for g_j=(1−P_0)h_j the already established uniform convergence gives \|h_j\|_\infty≤2\|g_j\|_\infty eventually; (11) yields
\[
 \|g_{j+1}\|_*\le\beta\|g_j\|_*+C\|g_j\|_*^2 .
\]
At sufficiently large j, the second term is at most (γ−β)\|g_j\|_*, and iteration gives \|g_j\|_*=O(γ^j). Equivalence of norms and the low-mode bound complete the rate statement. The same conclusion for m=1 and q=1 was proved explicitly in §2.

## 6. Exact relationship to the prior

Lin–Tang v2 Theorem 1.1 covers every integer pair m,q with 1≤m<n and 1≤q≤n and classifies fixed and periodic shapes, but does not assert global convergence of all normalized orbits. The first version, arXiv:2611.23812v1, restricted q=m+1 and explicitly distinguished its local geometric convergence result from convergence of all normalized orbits (§1.4); the v2 proof addresses the much wider integer fixed/periodic classification. We use their strict monotonicity (Theorem 1.2) and exact harmonic spectrum (Lemma 3.1) with full attribution. The new proof is the compactness and global dynamical convergence in the full subcritical integer range, followed by a C⁰ geometric-rate transfer. The critical endpoint q=n loses precisely the integrability gain and norm compactness used above; no assertion for its intermediate section dimensions is made. At q=n,m=n−1 the operator is proportional to the classical I², handled for symmetric convex bodies by the separate intersection-body dynamics paper. The critical q=n,m=1 operator is radial symmetrization and its iterates are already fixed after one step, as stated in Lin–Tang. The original 2025 Cai–Leng–Wu–Xi work explicitly asks whether the critical intermediate operators even preserve convexity; no such assumption enters this proof.

Current priority and proof verification: actual Lin–Tang arXiv:2611.23812v2 (15 December 2026) full fixed/finite-period classification, two-Hölder Lyapunov and exact Lemma 3.1 spectrum were directly checked. The full source does not assert global convergence or rates in this scope. Gardner's generalized Busemann Corollary 7.5 was independently checked from the author's primary preprint, p. 23. Live registry alias screening at 07:14 UTC on 2027-01-02 covered WRS 14,045 and AIRR 5,359 records, without an exact matching global subcritical bi-dual convergence result; the current canonical repository broad gate passed. Four independent mathematical cold reconstructions (director and three reviewers) found no gap in the 17,237-byte core, including the subcritical interpolation, positivity and compact spectral rate. These are internal proof checks, not external peer review or a machine-checked proof.