# Critical boundary diameters obstruct continuous Dirichlet eigenfunctions of the largest-Hessian operator

27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. Companion to the distinct previously internally audited Parini–Rossi–Salort shape-optimization program (Conjectures 4.1,4.2), but addresses a separate explicit question. No Conjecture 4.3 minimizing shape claim.

## 1. Source and exact answer

Enea Parini, Julio D. Rossi and Ariel Salort, *Reverse Faber-Krahn inequality for a truncated Laplacian operator*, [arXiv:2003.12107v1](https://arxiv.org/pdf/2003.12107), March 2020, published Publicacions Matemàtiques 66 (2022), 441–455, [journal issue](https://mat.uab.es/pubmat/volums/navegador/107). In the original arXiv PDF printed p4, §2, the authors state explicitly that the existence of a positive principal eigenfunction with continuous zero Dirichlet data is open for convex domains that are not strictly convex. Here the operator is the **single largest Hessian eigenvalue**, not the classical Laplacian. Write
```
mu_1(Omega)=sup{mu: ∃ u>0 in Omega, -lambda_max(D²u) >= mu u in Omega}
```
in the source viscosity convention (supersolution tested from below; the generalized definition does not require u=0 on the boundary). The eigenfunction being asked for is u∈C(cl Omega), positive in Omega, zero on the whole boundary, satisfying -lambda_max(D²u)=mu_1(Omega)u. Source Proposition3.1 gives mu_1(Omega)≤π²/diam(Omega)²; Corollary3.2 proves equality whenever Omega is contained in a ball with radius diam(Omega)/2. These facts are essential prior, not discoveries here.

Prior precursor Birindelli–Galise–Ishii [arXiv:1803.07362](https://arxiv.org/pdf/1803.07362) (Rev. Mat. Iberoam. 36 (2020),723–740, DOI10.4171/rmi/1146), printed p3, recalls the strict-convexity issue and explicit rectangle eigenfunctions, Theorem4. Thus strict convexity is not necessary for *every individual* domain: rectangles give positive Hölder-continuous boundary-zero eigenfunctions. This is compatible with the negative universal answer below. Their subsequent [arXiv:1902.08822](https://arxiv.org/pdf/1902.08822), Theorems 1,10 and related eigenfunction argument, establishes existence under strict convexity, and Proposition3 proves nonexistence for constant negative forcing with flat boundary. Their Theorem14/Remark15 gives a nonexistence result for operator including positive b|Du| on sufficiently flat regions; that is distinct: here no gradient term, homogeneous eigenvalue equation, and force -mu u vanishes where Dirichlet data vanish. In particular, the earlier inhomogeneous flat-boundary obstruction does not directly cover this theorem.

**Theorem.** Let Omega⊂R^N, N≥2, be a bounded open nonempty convex domain with diameter D>0. Suppose there are A,B∈∂Omega at distance D such that the whole closed segment [A,B] is in ∂Omega. If mu_1(Omega)=π²/D², then there is **no** u∈C(cl Omega), positive in Omega, satisfying the viscosity supersolution inequality -lambda_max(D²u)≥mu_1(Omega)u in Omega and zero on ∂Omega. In fact, any positive continuous interior supersolution at the critical spectral parameter π²/D² stays bounded away from zero along a specific straight approach to a point of the relative interior of this boundary diameter.

In particular, for **every dimension N≥2 and radius R>0**, the open half-ball
```
Omega={x∈R^N: |x|<R, x_N>0}
```
has generalized principal eigenvalue π²/(4R²), by the source Corollary3.2, but has no positive continuous boundary-zero principal eigenfunction. Its equatorial disk contains the segment between -R e_1 and +R e_1. This completely answers the source universal existence question in the negative. Rectangles and other nonstrict convex domains may still possess eigenfunctions; there is no characterization of every nonstrict convex domain in this theorem.

The same obstruction holds for all full-dimensional convex subsets of a ball of radius D/2 with such a diameter on the boundary (a broad class including half-balls and their compatible convex truncations). The generalized eigenvalue remains perfectly well-defined; for the half-ball, the radial cosine already supplies an interior positive critical eigenfunction without the required zero trace on the flat equator.

## 2. Viscosity directional restrictions

Let u∈C(Omega), u>0, be a viscosity supersolution of -lambda_max(D²u)≥k²u for k>0. If L is any straight interval (parametrized by Euclidean arclength) with compact image in Omega, its restriction w(s)=u(x+s e), |e|=1, is a viscosity supersolution of
```
-w'' >= k² w.
```

To prove this in the full ambient dimension, if a C² scalar test phi touches w from below at s0, subtract a positive quartic (s-s0)^4 to make the minimum strict without changing its second derivative there. In a small closed cylinder (s,z) about (s0,0), where z orthogonal to e, minimize u(x+s e+z)-phi(s)+|z|²/eta. By compactness and boundedness the minimizing z_eta tends to0. By continuity and the strict line minimum, s_eta tends to s0. Thus for sufficiently small eta all minima are interior. The ambient lower test is phi(s)-|z|²/eta+constant. Its largest Hessian eigenvalue is at least phi''(s_eta) (evaluate its quadratic form in e), so phi''(s_eta)+k²u(x+s_eta e+z_eta)≤0. Let eta decrease to zero. This proves the directional viscosity inequality.

For completeness it also holds distributionally. On a line interval choose a C² antiderivative F with F''=k² w. The continuous function w+F has every scalar lower test psi satisfying psi''≤0. It is concave: otherwise there is an interval whose affine endpoint interpolant exceeds it at an interior point. A sufficiently small positive-curvature quadratic with the same endpoint values also exceeds it somewhere; translating that quadratic downward by the negative minimum of the corresponding difference produces a lower touch at an interior point, contradicting the second-derivative condition. Thus (w+F)''≤0 as distributions, or w''+k²w≤0. No Alexandrov pointwise Hessian assumption, and no regularity assumption about u up to the boundary is needed. This same directional lemma appeared in our prior audited shape-optimization companion; the new ingredient here is a quantitative, noncritical sine comparison iterated along oblique near-diameter segments.

## 3. Quantitative sine comparison on short segments

Let positive continuous w on [0,L] satisfy w''+k²w≤0 distributionally in (0,L), with kL<π. For 0<a<b<L,
```
sin(k(L-b))/sin(k(L-a)) <= w(b)/w(a) <= sin(k b)/sin(k a).       (1)
```
Indeed on [a,L] the solution with boundary values w(a),0 is w(a)sin(k(L-s))/sin(k(L-a)); comparison gives the lower bound at b since w(L)≥0. Similarly on [0,b] the solution with boundary values 0,w(b) is w(b)sin(ks)/sin(kb); comparison at a gives the upper bound.

Here is a direct justification of the comparison valid even in the viscosity class. For a subinterval of length l<π/k, its difference z between the supersolution and exact sine solution is continuous, has z≥0 at endpoints and z''+k²z≤0 distributionally. In our application both endpoints are interior to the corresponding original line segment in Omega, so w is locally Lipschitz there by concavity of w+F proved above; thus z∈H¹ and z_-∈H¹_0. Test with z_- (approximate nonnegative by smooth compactly supported functions in H¹, or use the distributional weak inequality) to obtain ∫|(z_-)'|²−k²∫z_-²≤0. Sharp 1D Dirichlet Poincaré gives λ₁=π²/l²>k², so z_-=0. This proves comparison. It is enough to take endpoints of original segment in the domain, as done in §4.

Consequently if k=π/2 (unit normalization D=2), and L=2+O(t)<2, a=1/2+O(t), b=3/2+O(t), for small positive t then
```
|log w(b)-log w(a)| <= C t.                                 (2)
```
All four sine arguments in (1) converge to π/4 or 3π/4, whose sines are equal and positive. Their logs therefore have uniformly bounded derivative in a neighborhood; (2) follows. The constant depends only on the geometry determining the O(t) terms, not on u. Importantly (2) controls **relative** values even if both values tend to zero; additive errors would not suffice.

## 4. Triangle approach and dyadic contradiction

By Euclidean dilation normalize D=2, center A,B at the origin and take A=-e, B=e, |e|=1. Spectral scaling transforms the inequality to k=π/2. Choose C∈Omega not collinear with e, which is possible since Omega is full-dimensional, N≥2. Consider the triangle with vertices A,B,C, in its two-dimensional affine plane and expressed as
```
P(x,t)=x e+t C,     0<t<1,  |x|<1-t.
```
Every such point is inside Omega: it is a convex combination with strictly positive weight t on the interior point C, and the remaining mass on [A,B]⊂cl Omega. In an open convex domain every point strictly between an interior point and a closure point remains interior (a ball around C is contracted by t). This explains why no smooth boundary or special planar sections are required.

For small parameter t>0, consider the oblique segment
```
x -> P(x,T(x)),   T(x)=t(3/4+x/2),     -1+2t <= x <= 1-2t.
```
Throughout this segment t/4≤T(x)≤5t/4 and |x|≤1-2t, so T(x)>0 and |x|+T(x)<1; the entire closed segment is compactly contained in Omega. It passes through P(-1/2,t/2) and P(1/2,t), provided t<1/4. Its arclength scale is m_t=|e+(t/2)C|=1+O(t). Thus the segment length and the two arclength locations measured from the left endpoint are
```
L=(2-4t)m_t=2+O(t),
a=(1/2-2t)m_t=1/2+O(t),
b=(3/2-2t)m_t=3/2+O(t).
```
By full-dimensional openness its endpoints, being interior, cannot realize the diameter 2: if they did, the first endpoint could be extended slightly away from the other and remain interior, contradicting the definition of diameter. Hence L<2 and the sine comparison applies. It yields
```
|log u(P(1/2,t)) - log u(P(-1/2,t/2))| <= C_1 t.            (3)
```

Next take the horizontal segment x -> P(x,t/2), using the same x endpoints [-1+2t,1-2t]. It too is compactly contained in Omega and has length 2-4t, arclength locations 1/2-2t and3/2-2t. Applying (2) gives
```
|log u(P(-1/2,t/2)) - log u(P(1/2,t/2))| <= C_2 t.         (4)
```
Combining (3) and (4) proves
```
|log u(P(1/2,t)) - log u(P(1/2,t/2))| <= C_3 t
```
uniformly for 0<t<t_0, with C_3 independent of the supersolution. Let t_j=t_0'2^{-j}, for any fixed 0<t_0'<t_0. Summation gives
```
u(P(1/2,t_j)) >= u(P(1/2,t_0')) exp(-2C_3 t_0') >0
```
for all j. Since P(1/2,t_j)→e/2∈[A,B]⊂∂Omega, u cannot vanish continuously at that boundary point. This proves the theorem. In fact a uniform lower bound along the entire straight approach t↓0 follows by writing each t=t_base 2^{-j} with t_base∈[t_0'/2,t_0'], using continuity and positivity on that compact base interval. No claim that the boundary trace exists as a continuous function is necessary.

Notice the exact spectral threshold is essential: at k<π/2 the two limiting sine ratios in (1) do not collapse to 1, and the dyadic product may decay to zero. This is consistent with the prior rectangular positive eigenfunctions even though they have long flat sides: their diameter diagonals are not wholly in the boundary. It also explains why a simple flat-boundary inhomogeneous-barrier argument would not suffice.

## 5. Scope and prior review

This answers the published-source question at the generalized principal eigenvalue, not an arbitrary positive spectral parameter or arbitrary choice of boundary convention. A viscosity *solution* of the eigenvalue equation is a supersolution, so impossibility of a positive boundary-zero supersolution is stronger. The conclusion applies all ambient dimensions through the triangle; not merely an informal restriction to a planar PDE. In the explicit half-ball example, N≥2 ensures equatorial diameter; N=1 excluded, where the half-interval has its own ordinary Sturm–Liouville eigenfunction. The theorem does not contradict strictly convex existence, nor does it say strict convexity is necessary for every domain, nor does it settle full shape classification or source Conjecture4.3.

Direct conventional current searches for exact source ID/title, half-disk/half-ball truncated Laplacian eigenfunction nonexistence, largest-Hessian convex nonstrict eigenfunction, and indexed specialist searches found the source, prior BGI 1803.07362, BGI 1902.08822 inhomogeneous/gradient obstruction and unrelated classical Laplacian half-disk work, but no equivalent critical-boundary-diameter theorem or half-ball homogeneous no-gradient eigenfunction counterexample. Repository current full source ID search finds our **different** already public program Geometry/Parini-Rossi-Salort-Truncated-Laplacian-Two-Conjectures-Perimeter-Diameter-20261226 (which explicitly disclaims general existence), with constant-width companion; additional searches half disk truncated Laplacian, nonstrict truncated Laplacian find zero, half-ball eigenfunction only unrelated Wang heat-flux classical Laplacian, positive eigenfunction Parini only prior program. Repeat before release; priority provisional. New theorem uses source eigenvalue equality and existing 1D directional comparison framework, with new near-critical relative sine estimate and summable dyadic transport. No submissions, contact or priority certification.
