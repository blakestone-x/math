# Cold independent proof: block-beta wet depth, vertex order, and Conjecture5.2

2026-12-26. Root provided headline claim only, before author's proof. Source Besau–Gusakova–Thäle arXiv2411.19163v1 *Random polytopes in convex bodies: Bridging the gap between extremal containers*, §1 definition (1.8) beta block density, Thm1.1 facet order requires every β_i≥0, Cor1.2 and §5 Conj5.2. Direct source §5 Conj5.4 asks extension of facets/all-face results to negative parameters; no such full general claim here. Model n iid points in product Euclidean balls of dimensions d_i≥1, total d≥2, independent block beta densities ∝(1−||x_i||²)^β_i, β_i>−1. The actual normalization constant is immaterial to order; use probability densities. Source (1.8) HTML denominator shows d instead of d_i likely typographical; each block density normalized.

For interior x=(x_i) set δ_i=1−||x_i||∈(0,1], a_i=β_i+(d_i+1)/2>0, T(x)=∏δ_i^{a_i}, r_i=(β_i+1)/a_i∈(0,1], r=min_i r_i and q=# attaining r. All constants depend on fixed model parameters only.

## Depth

Let D(x)=inf over closed halfspaces through x of their probability mass (same inf over halfspaces containing x by translation). For block norm u and cap outward at threshold u·x_i, rotational marginal density in unit direction is ∝(1−t²)^{β_i+(d_i−1)/2}, t∈(−1,1). For d_i=1 this is original 1D density; for d_i≥2 integrate transverse ball with radial rescaling √(1−t²), factor (1−t²)^{β+(d_i−1)/2}, transverse constant finite since β>-1. Cap of height h∈(0,1] has mass comparable h^{a_i} by t=1−z and (2−z)^power bounded for z∈[0,1]. For h>1 up to2 mass between positive constant and1.

For any full halfspace {Σ_i u_i·(y_i−x_i)≥0}, product of block halfspaces with same inequalities separately is contained in it. The block outward height≥δ_i by Cauchy–Schwarz, or full block if u_i=0. Independence gives D(x)≥c T(x). Conversely choose unit radial directions v_i=x_i/||x_i|| (arbitrary fixed direction if x_i=0) and weights 1/δ_i. The halfspace through x with this weighted normal imposes Σ_i(1−v_i·y_i)/δ_i≤m, where m=#blocks and all deficits nonnegative. Thus each block lies in cap height min(2,mδ_i); each cap mass≤C δ_i^{a_i}, giving D(x)≤C T(x). Boundary points have T=0 and depth0 but sampling interior a.s.

## Pointwise vertex probability, local enclosing simplex

Conditional on first sampled point x, P(x extreme among n points)=P(x∉conv(other n−1)), a.s. distinct samples; boundary equality probability zero, but bounds don't need this distinction. For the deterministic halfspace above of mass≤C T(x), if no other point lies in it, x is exposed; mass of its boundary hyperplane zero. In particular T≤1/(C' n) with C'≥2C implies vertex probability≥(1−1/(2n))^(n−1)≥constant.

For upper, in each block choose orthogonal coordinates with radial first axis v_i and let A_i be diagonal stretch δ_i in that direction, √δ_i in d_i−1 tangential directions; d_i=1 has no tangential part. Let A=diag blocks. For ||w||≤1/8, y=x+A w has for each block ρ_i=||x_i||,
  1−||y_i||²=δ_i[(1+ρ_i)−2ρ_i w_rad−δ_i w_rad²−||w_tan||²].
Bracket uniformly positive and bounded above (1−1/4−1/64 to 2+1/4 suffice), so y lies in interior and block beta density comparable δ_i^{β_i}, valid for either sign of β_i. Jacobian det A=∏δ_i^{(d_i+1)/2}. Thus any fixed positive-volume patch inside normalized ball of radius1/8 has image probability comparable T(x), uniformly in x. Choose a regular d-simplex centered0 with vertices in that ball, each with small disjoint closed ball neighborhood contained in radius1/8. Take radii less than its positive inradius/2. For every choice of one point from each neighborhood, support function of resulting simplex differs from original by at most ball radius in each unit direction; its convex hull contains ball about0 of positive radius. Affine images thus strictly enclose x. If every image patch occupied by some other point, x interior to their convex hull, not extreme. By union bound
  P(vertex|x)≤(d+1) exp(−c(n−1)T(x)).
No geometrical covering net or density boundedness at boundary required.

## Product-depth tail and integration

The radial deficit δ of each block has density ∝(1−δ)^{d_i−1} δ^{β_i}(2−δ)^{β_i} on (0,1); d_i=1 radial |x_i| density includes both signs, same formula. Put W_i=−log(δ_i^{a_i})≥0. Exact change of variables gives density ∝ e^{-r_i w}(1−e^{-w/a_i})^{d_i−1}(2−e^{-w/a_i})^{β_i}, bounded above C e^{-r_i w} all w≥0 and below c e^{-r_i w} for w≥1. Let V=sum q variables with r_i=r, W=sum other independent ones (zero if no others). Convolution gives density of V bounded above C s^{q−1}e^{-r s} for s≥0, lower c(s−q)^{q−1}e^{-r s} for s>q (integrate shifted orthant simplex). These include q=1. Hence P(V≥z) comparable e^{-rz} z^{q−1} for large z, upper C e^{-rz}(1+z)^{q−1} all z≥0. Nonminimal W has finite exp moment E e^{r W} because every r_i>r. Then
 P(V+W≥z)≥P(V≥z);
 P(V+W≥z)≤ P(W>z)+E[1_{W≤z}P(V≥z−W|W)]
 ≤ C e^{-rz} (1+z)^{q−1} E e^{rW}.
Thus P(T≤t)≍ t^r (log 1/t)^{q−1} as t↓0 (r>0). Constant rescaling and D≍T give same wet-depth distribution order, not exact constants.

For t∈(0,1], bound global CDF by C t^r(1+log1/t)^{q−1}. Laplace transform E e^{-b n T}=e^{-bn}+bn∫_0^1 e^{-bn t} P(T≤t)dt by integration by parts; lower via T≤1/n. Upper substitute u=bn t; 1+log(bn/u)≤C(1+log n+|log u|) for 0<u≤bn, so integral ≤C n^-r(1+log n)^{q−1}∫_0∞e^-u u^r(1+|log u|)^{q−1} du finite. Consequently exact growth order E f0 = n E P(vertex|X) ≍ n^(1−r)(log n)^{q−1}, for ALL β_i>-1. Weighted missing probability E μ(K\P_n) same order divided by n via Efron shift n+1; this is not unweighted Lebesgue missing volume for nonzero β.

## All face numbers in source scope

Absolute continuity even singular boundary densities ensures full-dimensional simplicial polytope a.s. n≥d+1 (determinant zero set etc.). Every j-face shares j+1 vertices, each vertex belongs to at least one j-face (extend face chain in some facet), hence f_j ≥ f_0/(j+1). Every j-face lies in at least one simplicial facet, each facet has binom(d,j+1) j-faces; f_j≤binom(d,j+1)f_{d−1}. For β_i≥0 Theorem1.1 gives facet order n^{(kmax−1)/(kmax+1)} log^{#kmax−1}, k_i=(d_i+β_i)/(1+β_i); 2/(k_i+1)=r_i, so exponent =1−r, ties q. Sandwich yields full all-face equality in order, Conj5.2 in stated nonnegative-β regime. For arbitrary β>-1 also all faces when d=2 (f0=f1) or d=3 (simplicial Euler gives f2=2f0−4, f1=3f0−6); no blanket negative β facets in higher d. Source Conj5.4 generally remains unresolved. If all d_i=1 then r_i=1, q=m=d≥2, expected vertices pure logarithm regardless β. Fixed dimensions/parameters only, no asymptotic constant or uniform parameter limit.

Primary source verified exact theorem and conjecture. Priority provisional; no direct archive search or denied route. This is independent cold proof and not external/Lean review.
