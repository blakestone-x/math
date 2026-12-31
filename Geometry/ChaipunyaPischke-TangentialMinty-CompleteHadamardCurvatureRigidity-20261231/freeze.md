# Universal tangential Minty surjectivity characterizes real space forms

## 1. Exact theorem, source and scope

Let M be a connected finite-dimensional smooth Hadamard manifold: complete, simply connected, without boundary and with nonpositive sectional curvature. For y∈M, T_yM is the actual Riemannian tangent space and log_y z is the globally defined Riemannian logarithm. A (possibly multivalued) tangent field A is monotone exactly when
    ⟨v,log_y z⟩+⟨w,log_z y⟩≤0 for all (y,v),(z,w)∈gr A.
It is maximal if the graph is inclusion maximal among monotone graphs in TM, and its resolvent at a target x and parameter λ>0 is J_A^λ(x)={z:λ^−1 log_z x∈A(z)}. The domain of A is not assumed to be all M.

**Theorem.** For every such M of dimension n≥2, the following are equivalent:
(i) every maximally monotone tangent field on M has nonempty resolvents at every x∈M and every λ>0;
(ii) the assertion in (i) holds already for λ=1 and all x;
(iii) M has constant sectional curvature (necessarily nonpositive), hence is Euclidean or real hyperbolic space up to scale.
More strongly, on every nonconstant-curvature M there is a monotone graph of just three point-vector pairs, a target x and arbitrarily small positive common rescalings of its vectors, such that no monotone extension admits a unit-parameter resolvent at x. A maximal monotone extension therefore fails surjectivity. In dimension one the complete simply connected manifold is Euclidean, so the property holds.

The statement is about **unrestricted-domain** maximal tangent fields and is not a counterexample to any full-domain Hadamard theorem. It resolves the complete geometric classification on smooth finite-dimensional Hadamard manifolds, not on arbitrary CAT(0) spaces. The positive direction in Euclidean space is classical Minty. For real hyperbolic space it was established by the weighted Lorentz certificate of the accompanying paper on hyperbolic Hilbert spaces; for self-containedness we also give the finite-dimensional proof in §6 using the structural criterion proved here. The negative direction is new in scope relative to the existing explicit H²×R counterexample.

Primary sources: Chaipunya arXiv:2610.25080v1, Question 1 and §4.3 Lemmas 4.8/4.9, Thm4.10 and Example4.12; the stated positive theorem uses properness, convex half-spaces and full domain; Pischke arXiv:2609.16439v3, Remark4.1 and Question4.2 (lines467–473 in HTML), explicitly asks whether the full-domain assumption can be omitted even in Hadamard manifolds. Li–López–Martín-Márquez–Wang, Set-Valued Var. Anal. 19 (2011),361–383, DOI10.1007/s11228-010-0169-1, full-domain resolvent theorem credited. Prior own H²×R negative result immutable bfed19a46dcc28aff1a2e8bb929b7393297a64aa, folder Geometry/ChaipunyaPischke-TangentialMinty-Negative-ProperCAT0-AndExplicitHadamardManifold-20261230. No claim that classical monotonicity, Jacobi theory, Schur lemma or trigonometric identity techniques are new.

## 2. Barycentric compatibility and a finite obstruction

For any finite list y_1,...,y_m (repetitions allowed), positive weights t_i with sum 1, let x be their unique barycenter, the minimizer of Σ_i t_i d(x,y_i)^2. Existence and uniqueness follow from the strong convexity of squared distance on a complete CAT(0) space (here also proper and coercive). In a smooth Hadamard manifold the derivative of d(x,y)^2/2 is −log_x y, hence
    Σ_i t_i log_x y_i=0.                         (1)
Conversely that identity characterizes the barycenter by strong convexity. We use the variance inequality
    Σ_i t_i (d(z,y_i)^2−d(x,y_i)^2)≥d(z,x)^2.    (2)
For completeness, apply CAT(0) strong convexity of squared distance on the geodesic from x to z at fraction s∈(0,1): the barycenter inequality at that point gives
    0≤s(F(z)−F(x))−s(1−s)d(x,z)^2
where F is the weighted sum. Divide by s and let s↓0. This proves (2).

The logarithm at a fixed y is 1-Lipschitz as a map M→T_yM in its Hilbert norm. Indeed, CAT(0) angle comparison at y implies
    ⟨log_y z,log_y x⟩≥½(d(y,z)^2+d(y,x)^2−d(z,x)^2),
so the squared norm difference is ≤d(z,x)^2. The inequality also includes a zero vector or coincident points.

Let (y_i,v_i) be a finite monotone list and x its t-barycenter. Define
    S=Σ_i t_i⟨v_i,log_{y_i} x⟩.                 (3)
Suppose that S>0. Put C_v=Σ_i t_i||v_i||>0 and scale all velocities by a common ε>0, preserving monotonicity. For a candidate unit-parameter resolvent at z and target x, monotonic compatibility with pair i is equivalent to
    f_i(z)=⟨log_z x,log_z y_i⟩+ε⟨v_i,log_{y_i} z⟩≤0.
Using comparison at z and (2),
    Σ_i t_i⟨log_z x,log_z y_i⟩
     ≥½(d(z,x)^2+Σ_i t_i(d(z,y_i)^2−d(x,y_i)^2))
     ≥d(z,x)^2.
Using log Lipschitz and Cauchy–Schwarz,
    Σ_i t_i f_i(z)≥d(z,x)^2+ε S−ε C_v d(z,x)
                  ≥ε S−ε² C_v²/4>0             (4)
for every 0<ε<4S/C_v². Thus no compatible resolvent pair exists anywhere in M. The finite scaled graph can be extended maximally by Zorn's lemma: unions of inclusion chains of monotone graphs are monotone, since each two pairs belong to a common chain member. No extension can have the missing resolvent. This is the decisive global obstruction, rather than merely a violation at the barycenter or failure of a KKM argument.

It follows even from property (ii) that every finite monotone list and every positive choice of t obey
    Σ_i t_i⟨v_i,log_{y_i}x⟩≤0.                (B)

In fact (B) is also sufficient for (i) on any finite-dimensional Hadamard manifold. Here is the full criterion, useful independently of the classification. For fixed x_target∈M and λ>0 and pairs (y_i,v_i), put
    f_i(z)=λ^−1⟨log_z x_target,log_z y_i⟩+⟨v_i,log_{y_i}z⟩,
    F_i={z:f_i(z)≤0}.
For t on the closed simplex choose its barycenter b(t), ignoring zero weights. The barycenter is continuous in t including faces: the minimizing weighted sum at y_1 is ≤R² if all y_i lie at distance ≤R from y_1, and any minimizer lies within 2R of y_1 by triangle inequality. The squared-distance sums depend continuously on t uniformly on this compact ball; hence any sequence of weights converging to t has barycenter subsequential limits minimizing at t, uniquely b(t). (If R=0 all are the same point.) At z=b(t), (1) cancels the weighted first term, while (B) on the positive-weight sublist gives Σ_i t_i f_i(z)≤0. Therefore some positive-weight index satisfies f_i(z)≤0. Pull the closed sets F_i back along b(t) to Δ_m. Every face is covered by the sets of its indices. The simplex KKM lemma gives a common point: if the intersection empty, the map whose coordinates are distances to each (nonempty) pulled-back closed set, divided by their sum, would by Brouwer have a fixed point outside every set indexed by its positive coordinates, a contradiction. Thus every finite list has compatible z.

For all graph pairs simultaneously, anchor a nonempty pair (y_0,v_0). Comparison and Cauchy–Schwarz give
    f_0(z)≥(d(z,x_target)^2−d(x_target,y_0)^2−λ²||v_0||²)/(2λ).
This bounds the closed F_0 in a compact hyperbolic-distance (Riemannian metric) ball by finite-dimensional properness. Adjoin the anchor to every finite list and apply the preceding finite intersection result; all F_i∩F_0 have the finite intersection property in compact F_0. Their intersection gives a compatible pair (z,λ^−1 log_z x_target). Maximality places it in the graph. A maximal graph is nonempty since M nonempty, and uniqueness of the resolvent follows from monotonicity and comparison at both candidate points exactly as in the accompanying hyperbolic theorem. Thus (B) is necessary and sufficient.

## 3. Finite Farkas geometry: symmetric barycentric coefficients

For each fixed finite list of base points y_i and positive weights t_i, let x be the barycenter. Regard the tuple of velocities v as an arbitrary element of the finite product Hilbert space H=⊕_i T_{y_i}M (even repeated y_i are separate vector slots). For each distinct index pair i<j the linear functional
    L_ij(v)=⟨v_i,log_{y_i}y_j⟩+⟨v_j,log_{y_j}y_i⟩
has vector representer e_ij with only these two slot components. Such a tuple is a monotone finite list iff all L_ij≤0; constraints for coincident base points vanish, including self-pairs.

Property (B) says the functional S(v) with representer ((t_i log_{y_i}x))_i is ≤0 on the common negative halfspaces L_ij≤0. The finite-dimensional Farkas lemma (the cone generated by finitely many e_ij is closed; its polar is exactly these halfspaces and its bipolar is itself) is equivalent to the existence of symmetric nonnegative coefficients c_ij=c_ji≥0, c_ii=0, such that
    t_i log_{y_i} x=Σ_(j≠i)c_ij log_{y_i} y_j     for every i.       (5)
Conversely (5) multiplied by the tuple v gives S=Σ_{i<j}c_ij L_ij≤0 for every monotone list. In particular for three points, if (5) fails, finite cone separation supplies an actual monotone list with S>0, and (4) gives the three-pair globally incompatible construction. No full-domain or continuity assumption is made on the final maximal field.

We prove in §§4–5 that requiring (5) for every three-point positive weighted list forces constant curvature. Thus for every nonconstant-curvature M a failure already exists for some three-point list, not merely an arbitrarily large witness list.

## 4. Dimensions n≥3: totally geodesic exponential planes

Assume (5) for every positive-weight triple. Fix p∈M and any two-dimensional linear subspace L⊂T_pM. Let y,z∈exp_p L be arbitrary. If p,y,z all lie on a common complete geodesic through p, their segment automatically lies in exp_p L. Otherwise use the triple (p,y,z), with t_1>0 and t_2,t_3>0. Its barycenter b obeys
    t_1 log_p b=c_12 log_p y+c_13 log_p z∈L.
Hence b∈exp_p L. For any s∈(0,1), take weights (δ,(1−δ)(1−s),(1−δ)s) with δ↓0. Barycenter continuity as established in §2 gives b→b_0, the barycenter of y,z with weights (1−s,s), which is precisely the fraction-s point on their unique geodesic segment. This latter fact follows either from the global logarithms along that segment satisfying (1), or from the triangle inequality bound for the weighted squared distances. Since exp_p is a global diffeomorphism, exp_p L is closed, and b_0 lies there. Thus exp_p L is geodesically convex for every two-plane L.

The embedded smooth surface N=exp_p L is then totally geodesic. To justify this directly, at any q∈N take a smooth local curve σ(t) in N with σ(0)=q and σ'(0)=u arbitrary in T_qN. Geodesic convexity implies log_q σ(t)∈T_qN for small t (the segment remains in N, so its initial tangent is tangent to N). In Riemannian normal coordinates based at q the second derivative of log_q σ(t) at zero equals the ambient covariant acceleration of σ, which therefore has zero normal projection. The normal projection is the second fundamental form B_N(u,u); thus B_N=0 by polarization. Consequently tangent planes of N are invariant under the ambient curvature tensor on their vectors (the induced connection is the ambient connection along N). At q=p this says every two-plane L⊂T_pM is curvature invariant.

For any fixed unit u at p, the Jacobi operator v↦R(v,u)u on u^⊥ takes every v to a scalar multiple of v, since span(u,v) is invariant and curvature symmetry makes R(v,u)u orthogonal to u. By linearity the operator is scalar (compare two independent vectors and their sum). Thus all sectional curvatures of 2-planes containing u are equal. For any two unit vectors u,w there exists a unit vector a perpendicular to both when n≥3; their common scalar values equal the scalar value for a by sectional symmetry. Hence all sectional curvatures at p are equal. Schur's classical lemma for smooth connected manifolds of dimension≥3 then gives constant sectional curvature on M. This concludes necessity in n≥3.

## 5. Dimension two: trigonometric Ceva, radial Jacobi fields, and angular momentum

Now M is a smooth Hadamard surface, and assume (5) for every positive weighted triple. The preceding curvature-plane condition is vacuous in dimension two, so we need an additional argument using the **symmetry** of c_ij.

### 5.1. Three-ray sine transitivity

Fix any base point x∈M. Take three distinct rays through x having unit tangent vectors u_1,u_2,u_3 not contained in any closed semicircle, and no two collinear. For any positive radii r_i set y_i=exp_x(r_i u_i). There exist positive weights t_i normalized to sum1 such that Σ t_i r_i u_i=0: 0 is in the interior of the Euclidean triangle of unit directions, so choose positive convex barycentric weights and divide them by r_i before normalizing. Identity (1) then says x is the barycenter. The y_i cannot lie on a single geodesic line, since the barycenter of points on a geodesic belongs to that geodesic: minimizing there gives a point with zero sum of full tangent logarithms by the line's ordinary one-dimensional weighted average, hence a global barycenter by (1). This would make the directions at x collinear. Thus at each vertex y_i the two vectors log_{y_i} y_j and log_{y_i} y_k are linearly independent. Moreover log_{y_i} x is not parallel to either, as collinearity of x,y_i,y_j would force collinearity of the two ray directions at x (exclude both parallel and antiparallel). Therefore (5) has both coefficients c_ij and c_ik strictly positive, not merely nonnegative: a vanishing one would make log_{y_i}x parallel to the other or zero.

At a vertex i take absolute determinant with each of the two independent vectors in (5). Writing α(a,b,c) for the unoriented angle at b between the directions to a and c, with all the sines in question strictly positive, we obtain
    c_ij = t_i r_i sin α(x,y_i,y_k)/
                 (d(y_i,y_j) sin α(y_j,y_i,y_k)).
Thus
    c_ij/c_ik = (d(y_i,y_k)/d(y_i,y_j))
                   sin α(x,y_i,y_k)/sin α(x,y_i,y_j).
Multiply these three ratios c_12/c_13, c_23/c_21, c_31/c_32. Their product equals 1 by symmetry of c; the metric distance factors cancel because d is symmetric. Hence, putting
    R_x(y,z)=sin α(x,y,z)/sin α(x,z,y)
for y,z on noncollinear rays from x,
    R_x(y_1,y_2) R_x(y_2,y_3) R_x(y_3,y_1)=1.     (6)
This is a trigonometric Ceva-type transitivity identity forced by monotone compatibility. We do not assume any preexisting law of sines for variable curvature.

### 5.2. Factorization and endpoint-angle limits

For arbitrary noncollinear unit directions u,w at x, their shorter circular separation lies strictly between 0 and π. Choose a fixed third ray in the direction opposite the *interior* of that shorter arc, for example the normalized negative sum −(u+w)/||u+w||. All three directions strictly surround the origin and no two are collinear. Fix a point Y on that third ray once and for all. For any r,s>0, (6) applies with y=exp_x(ru), z=exp_x(sw), and Y: hence
    R(r,s):=R_x(y,z)=1/(R_x(z,Y)R_x(Y,y))=A(r) B(s)    (7)
for positive functions A,B. This is an exact rank-one separation in the two radii for every such direction pair. 

In polar coordinates about x, by Gauss' lemma the metric is
    dr²+j_x(r,θ)^2 dθ²
where θ is ordinary unit tangent angle, with j_x>0 for r>0 (absence of conjugate points), and the scalar Jacobi equation is
    ∂_r² j_x+K(exp_x(r,θ)) j_x=0, j_x(0,θ)=0, ∂_r j_x(0,θ)=1.
For clarity j_x(r,u) means the same j at the angle corresponding to u. For a geodesic from x to y of length r, the polar angular Jacobi coefficient at x evaluated at y equals the corresponding coefficient at y evaluated at x on the reverse ray. Indeed along the oriented geodesic parameter l∈[0,r] let j solve j(0)=0,j'(0)=1 and k solve k(r)=0,k'(r)=−1, both obeying j''+K j=0. The coefficient for the reverse polar metric is k(0). The Wronskian j'k−jk' is constant, equal to k(0) at l=0 and j(r) at l=r; thus they coincide.

Fix y=exp_x(ru) with r>0, let z(s)=exp_x(sw), s↓0, and denote the angle between u,w at x by β∈(0,π). In polar coordinates centered at y, the curve z(s) starts at x, whose radial coordinate is r. Write its local angle coordinate as θ_y(s); since x≠y the polar chart is smooth near x. Its initial tangent z'(0)=w has absolute transverse component |sin β| relative to the radial unit direction from y (at x this direction is −u). By the polar metric,
    |θ_y'(0)|=sin β / j_y(r, reverse direction).
Consequently the angle at y between x and z(s) is |θ_y(s)−θ_y(0)| for small s, and
    sin α(x,y,z(s)) / s → sin β / j_x(r,u)
by Jacobi reciprocity. At z(s), the unit direction toward x tends to −w (identify the tangent vectors continuously along that ray); the unit direction toward y tends to u by smoothness of log_z y away from y. Thus sin α(x,z(s),y)→sin β>0. Hence
    lim_(s↓0) R(r,s)/s = 1/j_x(r,u).              (8)
By swapping the roles of y and z, using R_x(z,y)=1/R_x(y,z), the counterpart is
    lim_(r↓0) r R(r,s)=j_x(s,w).                 (9)
These formulas use only ordinary endpoint differentiation in smooth polar coordinates, and do not assume constant curvature.

From (7), for any fixed r_0>0 the quotient R(r,s)/R(r_0,s) is independent of s. Taking s↓0 in (8) yields that quotient j_x(r_0,u)/j_x(r,u). Thus R(r,s)=C(s)/j_x(r,u) for some C(s)>0. Let r↓0, using j_x(r,u)/r→1 from the Jacobi initial data; (9) then gives C(s)=j_x(s,w). We have proved the **exact sine law**
    R_x(y,z)=j_x(s,w)/j_x(r,u)                   (10)
for every fixed x and all y,z on noncollinear rays from x, with no restriction on radius.

### 5.3. Angular momentum and curvature rigidity

Fix the polar center x and any point y≠x with coordinates (r,θ). Choose an initial unit tangent at y with nonzero angular component θ'. Follow its unit-speed geodesic γ(l) for a sufficiently short positive interval so that it avoids x, uses one smooth polar chart, and θ' remains nonzero with fixed sign. For every sufficiently short endpoint z=γ(l) the directions of y,z from x are distinct and noncollinear, since their angular coordinates differ strictly and by less than π. Formula (10) applies to these endpoints.

At the start of the segment the sine of the angle between the radial direction toward x and the forward velocity is j_x(r(0),θ(0)) |θ'(0)|, because the velocity is unit and the angular component in the polar orthonormal frame has that magnitude. At the endpoint the sine with the direction toward y is j_x(r(l),θ(l)) |θ'(l)|: the latter direction is the negative of the forward unit tangent, which does not change the absolute sine. Substitution into (10) gives
    j_x(r(0),θ(0))² |θ'(0)|
        = j_x(r(l),θ(l))² |θ'(l)|.
By unchanged sign, j²θ' is locally constant along this geodesic. The energy Lagrangian in polar coordinates is ½(r'^2+j(r,θ)^2 θ'^2). Its Euler–Lagrange equation in θ is
    d/dl (j² θ')=j (∂_θ j) (θ')².
At l=0, the left side is zero. Since j>0 and θ'(0)≠0, this forces ∂_θ j_x(r,θ)=0. The point y and the nonradial initial velocity were arbitrary. Therefore j_x(r,θ) is independent of θ for each r>0 (circle connected). The Jacobi equation now gives that Gaussian curvature K(exp_x(r,θ))=−j_x''(r)/j_x(r) is independent of θ for every positive r. Smoothness of curvature at x implies its directional derivative at x is the same in all unit directions (as the limit along positive r); comparing opposite directions forces that common derivative to vanish. Hence ∇K(x)=0. Since x was arbitrary and M is connected, K is constant on M. This establishes necessity also for surfaces.

Only the three-point symmetric coefficient condition was used throughout dimension two. Therefore if curvature is nonconstant, at least one three-point list fails (5). Finite Farkas separation and the velocity-scaling obstruction (4) supply precisely the claimed three-point counterexample and maximal extension on that manifold.

## 6. Sufficiency for real space forms, also from (B)

On Euclidean space, x=Σ t_i y_i and (5) holds with c_ij=t_i t_j. Thus (B) holds (also classical Minty).

On real hyperbolic space of curvature −1, use the hyperboloid vectors X,Y_i in a Lorentz model, and write c(r)=r/sinh r, c(0)=1. The logarithm identity is
    log_X Y_i=c(d(x,y_i))(Y_i+[X,Y_i]X).
The barycenter condition (1) implies W=Σ_i t_i c(d(x,y_i))Y_i is a positive multiple N X: its tangent projection to X^⊥ is zero, and W is future timelike as a positive combination of future unit timelike vectors. Put s_i=t_i c(d(x,y_i))>0. Since tangent v_i is Lorentz-orthogonal to Y_i, monotone pair inequalities have the symmetric positive factor c(d(y_i,y_j)) and are equivalent to
    [v_i,Y_j]+[v_j,Y_i]≤0.
Then
    S=Σ_i t_i⟨v_i,log_{y_i}x⟩
      =Σ_i s_i[v_i,X]
      =(1/(2N))Σ_{i,j}s_i s_j([v_i,Y_j]+[v_j,Y_i])≤0.
This proves (B), hence full unrestricted-domain resolvents by §2. All distances scale under constant homothety, logarithms as tangent vectors unchanged and pairings multiply by the same constant, so every negative constant curvature scale works. The Cartan–Hadamard space form theorem identifies a complete simply connected constant-curvature manifold with these real-space-form models. This proves all equivalences.

## 7. Attribution and limits

The source local positive cases and explicit earlier counterexample are credited above. We do not claim universal Minty implies constant curvature on an arbitrary singular CAT(0) space (trees can have the property); the smooth finite-dimensional manifold hypothesis is essential to this statement. The surface argument uses Jacobi-field reciprocity and a trigonometric Ceva-type identity, but proves directly the required rigidity rather than assuming a named law of sines characterization. The three-pair witnesses require no smoothness/full domain of the maximal field, only smoothness of M; the classical full-domain theorem remains correct.

Targeted current/historical exact searches “Minty constant curvature Hadamard resolvent characterization”, “maximal monotonicity constant sectional curvature”, “tangential Minty barycenter curvature rigidity”, raw WRS/AIRR same source ID/title (no Chaipunya or 2610.25080 matches; Pischke source hits only other sections), own exact hyperbolic Minty only earlier explicit negative and newly completed positive companion. Adjacent S. Z. Németh 1999 *Monotone vector fields* (Publ. Math. Debrecen 54, 437–449, DOI10.5486/PMD.1999.2057), his thesis geodesic monotonicity and continuous/full-domain Minty discussion, and Li et al. prior above. No matching unrestricted-domain geometry classification surfaced; separate independent cold and prior requested before release.
