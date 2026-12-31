# Exact Hölder regularity for superunit intersection Minkowski data

Blake Stone — 31 December 2026

## 1. Main theorem and scope

Meng, Xi, Yang and Zhang, *Intersection Measures and Their Minkowski Problems*, arXiv:2612.03201v1 (2 Dec 2026), https://arxiv.org/html/2612.03201v1, §7.3 asks whether a convex body whose intersection measure has positive C^α density is necessarily smooth. This is stated there as known only in the ordinary surface-area cases k=0 or q=1. We establish the precise classical Hölder regularity for every q>1, all section dimensions, and arbitrary initially nonsmooth convex bodies. The subunit regime q∈(0,1) is not included.

Theorem. Let n≥2, 1≤k<n, q>1 and 0<α<1. Let K be any compact convex body with nonempty interior in R^n. If its intersection measure F_{k,q}(K,·) has density f∈C^{0,α}(S^{n−1}) with min f>0, then its support function and boundary are C^{2,α}, and all principal curvatures of ∂K are positive. Moreover, for bodies containing the origin in their interior the same implication holds for the cone intersection measure G_{k,q}(K,·).

We use exactly the normalization and measures (3.5), (3.6), (3.8) of the source. Let G(n,k) carry Haar probability ν_k; for z∈R^n and ξ∈G(n,k) set

V(z,ξ)=vol_k(K∩(z+ξ)),    M(z)=∫_{G(n,k)} V(z,ξ)^{q−1} dν_k(ξ).

Write N(z) for the outer unit normal, defined at H^{n−1}-almost every point of ∂K, and S_K=N_#(H^{n−1}|∂K) for surface area measure. By source (3.5),

F_{k,q}(K,·)=q N_#(M H^{n−1}|∂K).                         (1)

For origin-interior bodies, source (3.6) likewise gives

G_{k,q}(K,·)= [q/(n−k+kq)] N_#((z·N(z)) M H^{n−1}|∂K).     (2)

Notice that on the full-measure normal domain z·N(z)=h_K(N(z)). No support-function differentiability is needed to use either formula. All section volumes and powers in this proof are nonnegative, with 0^{q−1}=0.

## 2. A rough-body Hölder estimate in ambient space

Translate the body for convenience in (1) so B(0,r)⊂K⊂B(0,R), 0<r<R. In (2) this containment is achieved with the given origin. Every section has volume at most ω_k R^k, so M is bounded above. It has a positive uniform lower bound on the boundary and indeed on all of K: when z∈K, all planes ξ whose projection distance |P_{ξ^⊥}z| is at most r/2 cut B(0,r) in a k-ball of radius at least √3 r/2. For z≠0 the Haar probability of such planes is at least the positive probability that |P_{ξ^⊥}e|≤r/(2R), for a fixed unit vector e; for z=0 probability is one. Rotation invariance and full support of Haar measure justify positivity, uniformly in z. Thus

0<m≤M(z)≤M_0<∞,    z∈K.                                    (3)

The averaged section volume satisfies a Hölder bound even without boundary smoothness. For any z,w∈R^n,

|V(z,ξ)−V(w,ξ)|≤∫_ξ |1_K(z+x)−1_K(w+x)| dx.

Measurability follows by local orthonormal-frame parametrizations on the Grassmannian and Tonelli. The radial integral identity for nonnegative Borel g is

∫_{G(n,k)}∫_ξ g(x) dx dν_k(ξ)
= (|S^{k−1}|/|S^{n−1}|) ∫_{R^n} g(x)|x|^{k−n} dx.             (4)

Indeed apply k-dimensional polar coordinates inside each ξ and average its unit sphere against Haar probability; the resulting angular probability is rotation-invariant, hence uniform on S^{n−1}; use n-dimensional polar coordinates. The identity remains valid for k=1 with S^0 counting measure.

For δ=|z−w|∈(0,1), split the right side at |x|=a=δ^{1/n}. The part inside the ball is O(a^k). On the complement the weight is ≤a^{k−n}; the unweighted integral is vol_n((K−z)△(K−w))≤2ω_{n−1} R^{n−1} δ. The latter follows by projecting onto the hyperplane perpendicular to w−z: along each line the section of either untranslated body is an interval and the translated intervals' symmetric difference has length at most 2δ. Consequently

∫_{G(n,k)} |V(z,ξ)−V(w,ξ)| dν_k(ξ) ≤ C δ^{k/n}.             (5)

On the bounded volume range, t↦t^{q−1} is γ-Hölder for γ=min{1,q−1} (concavity for powers below one, mean value theorem otherwise). Jensen for the concave power γ and (5) yield

|M(z)−M(w)| ≤ C |z−w|^{θ},   θ=(k/n)min{1,q−1}>0.           (6)

For larger separations the same bound with adjusted C follows from boundedness. Constants depend on K,n,k,q. No claim of uniform constants across degenerating K is required.

## 3. First classical Minkowski regularity bootstrap

By (1), (3), the measure S_K lies between fixed positive multiples of F_{k,q}. With positive bounded f this means

S_K=g dσ,   0<c≤g≤C<∞ a.e.                                 (7)

Here σ is spherical surface measure. In (2), h_K is bounded above and below by R and r; the same comparison holds. At this point g is merely a measurable density, not presumed to equal a pointwise support-function expression.

We recall the standard consequences of Caffarelli's local Monge–Ampère localization and interior estimates for the classical Minkowski problem. In the present setting (7), the body is strictly convex with C^1 boundary and h_K∈C^{1,β} on the sphere for some β∈(0,1). For clarity, the support-chart argument is as follows. In a chart e∈S^{n−1}, set v(x)=h_K(e+x) for x∈e^⊥, extending h_K homogeneously to R^n. The Aleksandrov Monge–Ampère measure is

det D²v = (1+|x|²)^{−(n+1)/2} g((e+x)/√(1+|x|²)) dx          (8)

in the sense of measures. This is the standard planar chart formula for the surface area measure: subgradients of v are projections onto e^⊥ of the support faces; the orthogonal projection Jacobian on a face with unit normal u is e·u, while the radial map x↦(e+x)/√(1+|x|²) has spherical Jacobian (1+|x|²)^{−n/2}. The Gauss-change-of-variables formula with nonsmooth faces gives (8), also the classical source cited below.

On every bounded chart ball the density in (8) lies between two positive bounds. For each z∈∂K, choose e=(z−o)/|z−o| where o is an interior ball center with radius r. Every unit supporting normal u at z has (z−o)·u≥r, so u·e≥r/diam K>0. Its normal cone sliced by the affine plane e+e^⊥ is therefore a nonempty compact convex set. It is precisely the contact set of the affine support x↦z·(e+x) for v. If this set has at least two points it has an extreme point in the interior of a sufficiently large chart ball, contrary to Caffarelli's localization theorem for convex Aleksandrov solutions with positive bounded density. Hence each boundary point has a unique normal. This implies strict convexity of the chart function v on every chart: affinity on a nontrivial segment would give a common subgradient and hence a boundary point with two normals. In dimension one the same conclusion follows immediately from the positive measure lower bound. The interior C^{1,β} theorem for strictly convex Aleksandrov solutions now applies on the charts. A finite chart cover yields h_K∈C^{1,β}(S^{n−1}) (take the smallest exponent). In particular every support face is a singleton and the boundary is C^1 (its unique normal varies continuously by compactness). These facts require no higher regularity of g. See Caffarelli, *A localization property of viscosity solutions to the Monge–Ampère equation and their strict convexity*, Ann. Math. 131 (1990), 129–134; and the Caffarelli regularity results presented in Károly J. Böröczky, Alessio Figalli, João P.G. Ramos, *Isoperimetric inequalities, Brunn-Minkowski theory and Minkowski-type Monge-Ampère equations on the sphere* (13 May 2026), Chapter 9, Theorems 9.1.2–9.1.3 and Remark 9.2.5, https://www.renyi.hu/~carlos/Book-Brunn-Minkowski.pdf (printed pp390–398).

Define the continuous inverse Gauss map Z(u)=∇h_K(u), the Euclidean gradient of the homogeneous extension. It is β-Hölder. Because the Gauss map and support-point map are now single-valued inverse homeomorphisms, (1) gives exactly

g(u)=f(u)/(q M(Z(u))) a.e.                                  (9)

The right side is a Hölder continuous representative of g with exponent α_0=min{α,θβ}>0 by (3),(6). For cone measure (2), the representative is

g(u)=[(n−k+kq)/q] f(u)/[h_K(u) M(Z(u))],                    (10)

with the same regularity because h_K is positive and Lipschitz. Every surface area measure has zero first moment, so this representative also satisfies that compatibility condition. The classical Caffarelli Minkowski theorem (same book, Theorem 9.2.6, printed p397) gives h_K∈C^{2,α_0} and ∂K∈C^{2,α_0}_+, i.e. all its principal curvatures strictly positive. This initial exponent may be much smaller than α. The next step removes the loss.

## 4. Tangential Lipschitz regularity of the averaged moment

Assume only for this section that K is C² with strictly positive principal curvatures. Compactness yields fixed inner and outer rolling ball radii a,b>0: for every z∈∂K,

B(z−aN(z),a) ⊂ K ⊂ B(z−bN(z),b).                           (11)

Here the outer ball encloses the *entire* body, not just a local neighborhood. One justification is to use the support radius-of-curvature matrix D_S²h+hI, whose eigenvalues lie in a fixed positive interval [a,b]. Then h−a and b−h are support functions: their homogeneous extensions have nonnegative transverse Hessian and are convex (equivalently integrate along great circles the nonnegative radius matrix). Their support inequalities at normal u show that h(v) lies between the support functions of the two balls centered at Z(u)−au and Z(u)−bu. Alternatively these are the usual global rolling-ball theorems for compact uniformly convex C² bodies. The normal field satisfies |N(y)−N(z)|≤C|y−z| on ∂K: local C¹ charts and compactness give a uniform bound for neighboring points, and larger separations follow from |N|=1.

Fix a C¹ arclength path z=z(s) in ∂K (or a C¹ path with |z'|≤1), a plane ξ, and let λ(s)=|P_ξ N(z(s))|. By (11) its k-dimensional section has

ω_k a^k λ^k ≤ V(z,ξ) ≤ ω_k b^k λ^k,   |y−z|≤2bλ for every y in the section.     (12)

To see this, intersect the tangent balls from (11) with the plane. Each intersection has center z−aP_ξN(z) (respectively z−bP_ξN(z)), radius aλ (respectively bλ), and contains z on its boundary. In particular λ=0 if and only if V=0.

Suppose λ>0. At any boundary point y of the section, the supporting normal N(y) satisfies

N(y)·(y−(z−aN(z))) ≥ a

because the inner tangent ball at z is contained in K. Write c=z−aP_ξN(z) for the projection of that ball's center onto the plane. As |c−(z−aN(z))|=a√(1−λ²), it follows that

P_ξN(y)·(y−c)=N(y)·(y−c)
≥ a(1−√(1−λ²))≥aλ²/2.

By (12), |y−c|≤(2b+a)λ, and so

|P_ξN(y)|≥ [a/(2(2b+a))] λ.                                (13)

This is a uniform quantitative transversality estimate for the entire boundary of the slice, including near almost tangent planes. Also z'·N(z)=0, whence

|N(y)·z'|≤|N(y)−N(z)|≤C|y−z|≤Cλ.                            (14)

On the open set of s with λ(s)>0, the section boundaries are C¹ hypersurfaces inside the fixed plane after translation by −z(s), with (13) guaranteeing transversality. The usual moving-level-set volume derivative is

|dV/ds| ≤ ∫_{∂(K∩(z+ξ))} |N(y)·z'|/|P_ξN(y)| dH^{k−1}(y). (15)

For completeness, locally use a signed distance defining function to ∂K in physical space; inside ξ the moving domain has defining function D(z(s)+x). Its normal velocity is −∂_s D/|∇_ξ D| by the implicit function theorem. Finite local charts on the compact boundary plus a partition of unity and one-dimensional differentiation of integrals yield (15) (indeed the signed equality). For k=1 the two endpoints obey the corresponding implicit differentiation formula and H^0 counts them.

Sections are convex inside a k-ball of radius bλ. Monotonicity of surface area of convex bodies in R^k (Cauchy projection formula), or two-endpoint counting when k=1, bounds their boundary area by Cλ^{k−1}. From (13)–(15),

|dV/ds|≤Cλ^{k−1},    |d(V^{q−1})/ds|≤Cλ^{k(q−1)−1}.       (16)

The last estimate uses both lower and upper bounds in (12), according to the sign of q−2.

Uniform Haar averaging makes the potentially singular right side of (16) integrable. For any unit normal u, the variable λ²=|P_ξu|² has Beta(k/2,(n−k)/2) distribution. Indeed choose a Haar orthogonal frame, so the relative coordinates of u are uniform on the sphere, represented by an independent standard Gaussian vector divided by its norm; the squared lengths split into independent chi-squares with k,n−k degrees of freedom. Thus its λ density is a constant multiple of λ^{k−1}(1−λ²)^{(n−k)/2−1} on (0,1). The expectation

∫_{G(n,k)} λ^{k(q−1)−1} dν_k(ξ) <∞                         (17)

because near zero the power is kq−2>−1 (kq>1), while the other endpoint is integrable as n−k≥1. Its value is independent of u. If the exponent is negative, define the integrand at λ=0 as zero for the purpose of the integral; this is a Haar-null set for each u. The proof only differentiates on λ>0.

We justify passing from the pointwise derivative estimates to global boundary Lipschitzness without assuming differentiability at tangencies. For fixed ξ, W(s)=V(z(s),ξ)^{q−1} is continuous for q>1. On the positive-λ set it is C¹ by transversality, and at λ=0 continuity with value zero follows from (12). For any interval [s,t], partition its intersection with {λ>0} into open-component intervals. On each compact subinterval of a component integrate (16) by the fundamental theorem of calculus. Pass to the component endpoints by continuity and monotone convergence for the nonnegative upper bound; if the derivative bound diverges the inequality is vacuous but still valid. If s,t lie in distinct components, the absolute difference is bounded by W(s)+W(t), each estimated by integrating to its nearest intervening zero endpoint. If a point lies in {λ=0} its W value is zero; if both lie in one component use the direct bound. Consequently, in all cases,

|W(s)−W(t)|≤C∫_s^t 1_{λ(v)>0} λ(v)^{k(q−1)−1} dv.

Integrating in ξ and using Tonelli and (17) yields

|M(z(s))−M(z(t))|≤C|s−t|.

Every pair of sufficiently close boundary points is joined by a boundary C¹ path of length at most C|y−z|, using finitely many fixed local graph charts and smaller subcharts covering the compact surface. For larger distances boundedness of M gives the same inequality with a larger constant. Hence M|∂K is Lipschitz with respect to the ambient distance.

## 5. Full exponent and conclusion

Return to the initially rough solution of Section 3, now known to be C^{2,α_0}_+. In particular its inverse Gauss map Z=∇h is globally Lipschitz, by bounded derivatives on the compact sphere. Section 4 makes M∘Z Lipschitz, so the positive density representative (9) (and (10)) is actually C^{0,α}. Another application of the exact classical Minkowski regularity theorem 9.2.6 yields C^{2,α} boundary and support function, with positive principal curvatures. This proves the stated theorem, with no small-data, symmetry or prior smoothness hypothesis.

We do not claim C∞ automatically from C^α data, nor full higher-order bootstrapping for q>1. The essential result is the classical sharp Hölder order upgrade under the hypotheses of source §7.3. For 0<q<1 the power of section volume is singular at zero, and the rough-body lower bound on the averaged moment in Section 2 cannot be upgraded by the same reasoning to an upper bound; near tangent cones of nonsmooth bodies are not controlled. That range remains outside the theorem.

## 6. Antecedents and scope

- Meng–Xi–Yang–Zhang primary source actual §7.3, (3.5)–(3.9), and Eq. (1.8) for the smooth equation as stated above. The source supplies the geometric measure and existence, not the regularity result for general k.
- Classical Monge–Ampère regularity: Caffarelli 1990 localization and subsequent interior regularity; exact chart and classical Minkowski theorem stated in the Böröczky–Figalli–Ramos book cited in Section 3. No new classical Monge–Ampère theorem is claimed.
- Hu, Huang and Lu, *On the regularity of the chord log-Minkowski problem*, prior work for k=1, arXiv:2304.14220v5, including smooth boundary Riesz potential estimates and Theorems 1.1–1.3. The slice-moment estimate above concerns all k, and is not a new first chord regularity assertion. The chord case is a consistency check.
- The repository's earlier Kelvin work on this same source addresses §7.1 zero-power limits, not this §7.3 superunit regularity. The exact source and current/historical scope checks found no matching all-section-dimensional superunit regularity theorem; the established chord antecedents are expressly credited.
