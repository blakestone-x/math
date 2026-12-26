# Exact translated regular polygon union formulas, modular shift classification and complete local critical-point classification

Research manuscript, 2026-12-26. Internally audited mathematical proof; no external peer review or priority determination. Answer to Kiss–Vidnyánszky, *Unions of regular polygons with large perimeter-to-area ratio*, arXiv:1402.5452v2, §§2,4: Conjectures 4.1, 4.2 and Question 4.5. Gives a negative answer to Keleti's Question 1.1 for every regular n-gon, with n+1 copies, extending source examples n=3,4. Also produces fewer-copy examples in another translation direction. Does not determine global maximum ratio, exact minimum number of copies, or higher-dimensional case. The proof has passed two independent internal mathematical reviews, including checks of the signed support-line formulas and the rotation-dependent twisted energy. No Lean formalization or external referee review is claimed. Priority remains provisional.

## 1. Statements

Let n≥3, k≥2 be integers with gcd(k,n)=1. A basic setup is the source Definition 2.1: k congruent regular unit-side n-gons centered at the origin, with their nk vertices constituting a regular nk-gon. A shifted setup is exactly source Definition 2.3: choose one vertex of each polygon so the k marked vertices form a regular k-gon centered at the origin, and translate each polygon by ε times its marked vertex vector, ε>0 small enough that the sequential translations preserve the intersection pattern in Definition 2.2. Let P and A denote Euclidean perimeter and area of the union, and f=P/A. Set

    α=π/n, a=1/(2tan α), R=1/(2sin α),
    Δ=2π/(kn), β=2α−Δ, B=kβ=2π(k−1)/n.

Here a is the apothem and R the circumradius. The single-polygon ratio is 2/a.

**Theorem 1.** Every shifted (k,n)-setup has f>2/a if and only if k≡1 mod n. In all other cases k≥2 the shifted setup has strictly smaller ratio. The k=1 case is invariant under translations and yields exactly 2/a. In particular the shifted (n+1,n)-setup always gives a counterexample to the original Keleti question for every n≥3 (Conjectures 4.1 and 4.2).

**Theorem 2.** Parameterize polygons near a basic setup by centers v_i∈R² and angular perturbations ω_i∈R, i=0,...,k−1, labeling them by vertex positions within one angular period 2α. With periodic indices set

    Δ_i=Δ+ω_(i+1)−ω_i,    β_i=2α−Δ_i,

where all Δ_i>0 (so all β_i∈(0,2α)⊂(0,π)) in a sufficiently small neighborhood. Define

    P(ω)=2an[k tan α−∑_i tan(β_i/2)],

    Q_ω(v)=(n/4)∑_i
       [cos β_i (||v_i||²+||v_(i+1)||²)−2 v_i·Rot(β_i)v_(i+1)]/sin β_i.

In the entire sufficiently small neighborhood,

    P(v,ω)=P(ω),   A(v,ω)=aP(ω)/2+Q_ω(v),   f(v,ω)=P(ω)/(aP(ω)/2+Q_ω(v)).       (1)

Thus f is real analytic, all first derivatives at the basic point vanish, and the Hessian is determined by the translation quadratic part

    f(v,ω)=2/a−[4/(a² P(0))] Q_0(v)+O(||v||²(||ω||+||v||²)).                   (2)

The mixed translation/rotation and pure rotation Hessian blocks vanish. In particular, the formula in (1) determines all higher local derivatives too. At the basic point:

- If k≤1+n/2, f has a (non-strict) local **maximum**, not a minimum. In the neighborhood, f≤2/a. For k<1+n/2 equality holds exactly for equal centers; at k=1+n/2 equality is explicitly described below.
- If k>1+n/2, f is a **saddle**: both strict sign regions f>2/a and f<2/a occur in open sets of positive Lebesgue measure in every neighborhood. Consequently the basic point is not a local minimum, and no neighborhood has almost every point of larger ratio, as considered in the source Question 4.5.

For k=1 f is locally constant (indeed globally constant under rigid motion). The proof of Theorem 2 does not require coprimality for the specified evenly staggered construction; coprimality is used to match the source's setup and to classify its marked shifts.

Corollary: for every n≥3 there exists a union of floor(n/2)+2 regular unit n-gons with ratio strictly larger than a single n-gon, by the saddle construction, even if that copy count is not coprime to n (the same evenly staggered vertices still exist). In Question 4.4 the authors also ask whether the minimum number of copies equals n. The upper bound floor(n/2)+2<n for every n≥5 answers that subsidiary question negatively for every n≥5. The actual minimum remains undetermined here; the local maximum theorem only rules out nearby staggered configurations below threshold, not arbitrary configurations.

## 2. Geometry of the boundary and stability

Write u(θ)=(cosθ,sinθ). After a common rotation, vertex directions of polygon i in the centered base are θ_(i,l)=iΔ+2αl, l=0,...,n−1. This partitions the nk equally spaced vertices into the k polygons (coprimality not needed for this partition). For vertex direction θ, its two outward unit side normals are u(θ−α) and u(θ+α), corresponding respectively to the side entering and leaving that vertex under counterclockwise boundary traversal.

For any origin-centered regular n-gon and any radial direction ψ, let d(ψ)∈[0,α] be its circular angular distance to the nearest vertex. The positive radial reach is a/cos(α−d(ψ)), strictly decreasing in d∈[0,α]. This follows by the supporting line of the side between the adjacent vertices along that ray. Thus the union radial reach in the basic configuration comes from the closest of all nk vertex directions. On either side of a vertex up to the midpoint with its neighboring vertex, the boundary follows its two incident sides. At every midpoint the two adjacent polygons have equal reaches, strictly greater than every other polygon if k>2 (for k=2 there is no other one). Their involved sides intersect transversely there. The intersection is in the relative interior of both sides since 0<Δ/2<α, and the neighboring vertex is strictly outside each other polygon, because all polygons lie in the same circumdisk and their circumcircle vertices are distinct. The outer boundary is therefore a simple star-shaped polygonal chain alternating original convex vertices and reentrant intersections. Its signed turns of outer normals are +2α at true vertices, and −β=Δ−2α at the intervening intersections. Both have nonzero sine, as n≥3 and k≥2.

This pattern persists for all sufficiently small changes of centers and angular perturbations. An explicit justification: each body still contains a fixed small disk about the origin, since a−||v_i||>0. Each positive radial function is continuous in the direction and all parameters, uniformly on the angle circle, as the minimum of supporting-line quotients with positive normal dot direction (normals with dot products sufficiently small can be excluded uniformly using the bounded radial reach). At the base, outside mutually disjoint tiny neighborhoods of midpoint rays one polygon strictly dominates uniformly, with finitely many compact closed retained sectors. Near a midpoint, only the two implicated side lines can be active for the two relevant bodies, by strict inequalities against their other lines and other polygons; their radial reaches cross once transversely. Solving equality of the supporting-line radial quotients gives the direction of their line intersection, which moves continuously and remains inside the angular neighborhood. The sign of dominance on either side persists by strictness at its endpoints. Near original vertex rays the same polygon dominates across its two sides, and its moved vertex maintains its radial direction in that neighborhood. This proves the complete stable boundary description, all segment lengths positive, same cyclic order, no additional boundary components (each radial section contains [0,r(ψ)]), and analyticity of intersection coordinates from nonparallel line equations.

For arbitrary small rotations the angular gap between adjacent vertices of the centered geometry is Δ_i=Δ+ω_(i+1)−ω_i, including the wrap from polygon k−1 to polygon 0 in the next period. It repeats n times. The signed turns are again +2α and −β_i=Δ_i−2α. For nonzero centers with these rotations, the directions of the boundary normals, and hence signed turns, do not depend on the centers.

For the source's sequential pattern-preserving shifts beyond this sufficiently small joint neighborhood, the same line-chain formula below continues to apply as long as the source's pattern-preserving condition holds. Indeed each original visible vertex remains the corresponding boundary vertex and no vertex lies on another polygon's side, so it cannot cease to be visible or switch incidence along a continuous path. An exterior intersection of consecutive visible boundary sides remains a transverse intersection of their fixed, nonparallel lines. It cannot leave one of those side segments without meeting an endpoint, forbidden by general position. Nor can an additional boundary segment be inserted or removed without a change in incidence count or a triple intersection on the boundary (which would include an additional polygon at that vertex and violate the preserved incidence pattern). More formally, the boundary chain of the initial 2nk vertices can be followed continuously through each translation segment until a first failure of its incidence description. At a first failure it would have a zero-length edge (two original convex vertices or an original vertex and an intersection coincide, or adjacent intersections coincide; here the chain strictly alternates original vertices and intersections, so only original–intersection edges occur), or a new intersection becomes visible where an existing intersection is shared by three polygons, or an original vertex hits another polygon. Each case contradicts general position or preserved boundary vertex membership/count. As the turns are fixed, all lengths remain positive. This suffices for the intended pattern-preserving shifted setups.

## 3. Signed support-line calculus for nonconvex chains

For an arbitrary positively oriented simple polygon with successive edges on lines n_r·x=h_r, let t_r be n_r rotated counterclockwise by π/2, so t_r is the positive traversal tangent. Let φ_r be the signed angle from n_r to n_(r+1), chosen in (−π,π) with sinφ_r≠0. For the present chain (including reentrant corners) this sign is defined by the turns above. Writing a point on edge r as h_r n_r+s t_r, its end intersection with next line has parameter

    s_end=(h_(r+1)−h_r cos φ_r)/sin φ_r.

Similarly its start parameter is −(h_(r−1)−h_r cos φ_(r−1))/sin φ_(r−1). Since positive edge lengths ℓ_r=s_end−s_start, we have

    ℓ_r=(h_(r+1)−h_r cos φ_r)/sin φ_r
          +(h_(r−1)−h_r cos φ_(r−1))/sin φ_(r−1).                          (3)

Thus ℓ=Mh for a symmetric cyclic matrix M (off-diagonal entries reciprocal sines, diagonal minus sum of adjacent cotangents; sum repeated neighbor contributions if necessary). Perimeter is

    P=∑_r ℓ_r=∑_r h_r[tan(φ_(r−1)/2)+tan(φ_r/2)],                         (4)

because (1−cosφ)/sinφ=tan(φ/2) even for negative φ. Area A=1/2∑h_r ℓ_r=1/2 h^T M h by the polygon shoelace formula or planar divergence theorem; no convexity required. In particular the corner between consecutive supports contributes

    [2h_r h_(r+1)−cosφ_r(h_r²+h_(r+1)²)]/(2sinφ_r)                          (5)

to A. All signs are essential: the reentrant turns have negative sine.

For our polygon union h_r=a+e_r, where e_r=n_r·v_i for the polygon i owning the edge. At v=0, with arbitrary small rotations ω, all h=a, so A_0=aP_0/2. In (4) each outgoing support of polygon i repeats n times by rotations 2αl and carries the constant coefficient tanα−tan(β_i/2); each incoming support of the same polygon has coefficient tanα−tan(β_(i−1)/2). The sum over l of the corresponding unit normals is zero. Hence the translation contributions to (4) vanish separately for each polygon and side type. The constant contribution counts n true turns for each polygon and n reentrant turns for each gap type, giving exactly P(ω) in §1. It is positive since β_i/2<α<π/2. Since M symmetric and ∑(Me)_r=0, the linear area term in 1/2(a1+e)^TM(a1+e) also vanishes. The exact deviation Q=A−aP/2 is 1/2 e^T M e, the sum of (5) with e replacing h.

## 4. Explicit evaluation of the quadratic

For any vectors p,q∈R² and any angle θ, the identity

    ∑_(l=0)^(n−1) (u(θ+2αl)·p)(u(θ+2αl)·q)=(n/2)p·q                    (6)

holds for n≥3. Indeed the sum of the second harmonics ∑ exp(4πil/n) vanishes, so the matrix ∑u u^T=(n/2)I.

At a true vertex in polygon i, successive incoming and outgoing normals differ by +2α, with both support perturbations from v_i. By (6), summing the numerator in (5) over the n vertices gives n cos(2α)||v_i||²−n cos(2α)||v_i||²=0. Therefore all convex corners cancel exactly, for any centers and rotations within the pattern.

At the reentrant crossing between polygon i and polygon i+1, the successive normals differ by −β_i. Thus if first normal is N, then next is Rot(−β_i)N, and its support perturbation is N·Rot(β_i)v_(i+1). Formula (6) evaluates the sum of the n squared terms as (n/2)(||v_i||²+||v_(i+1)||²) and the paired product sum as (n/2) v_i·Rot(β_i)v_(i+1). Using sin(−β_i)=−sinβ_i and cos(−β_i)=cosβ_i in (5) yields precisely Q_ω in §1. This proves the exact local formulas (1). Their Taylor expansion yields (2) since P(ω)=P(0)+O(||ω||) and Q_ω−Q_0=O(||ω||||v||²); P bounded away from zero. In fact P has zero first angular variation at the base because ∑(β_i−β)=0, but this stronger fact is not needed for (2).

At equal gaps, Q_0 simplifies to

    Q_0(v)= n/(2sinβ) [cosβ ∑_i||v_i||²−∑_i v_i·Rot(β)v_(i+1)].          (7)

Identifying R² with C, the complex Fourier modes v_i=ζ exp(2πi j i/k), j=0,...,k−1, diagonalize the quadratic with coefficient per squared norm n/(2sinβ)[cosβ−cos(β+2πj/k)]. This follows by plug-in on modes and orthogonality in the cyclic sum. As a real quadratic each complex mode has two real dimensions. In particular j=0 is common translation, with coefficient zero.

## 5. Shifted regular marked-vertex setups: exact modular sign

Assume gcd(k,n)=1 and k≥2. Every selected regular k-gon of marked vertices has angular indices j_0+m n (mod kn), m=0,...,k−1. Modulo k these indices visit every polygon once. Write t∈{1,...,k−1} for the unique multiplicative inverse of n mod k. The marked directions assigned to consecutive polygon labels differ by γ=2πt/k mod 2π, including cyclic wrap. The translation vectors have equal length d=ε R>0 and satisfy v_(i+1)=Rot(γ)v_i. Substitute in (7):

    Q_0(v)= n k d²/(2sinβ) [cosβ−cos(β+γ)].                              (8)

Since nt=1+lk for an integer l∈{0,...,n−1},

    β+γ=2π/n−2π/(kn)+2πt/k=2π(l+1)/n.

Among the n equally spaced circle angles 2πj/n, j=1,...,n, the sole cosine strictly exceeding cosβ is the angle 2π, because 0<β<2π/n and every nonzero angle mod 2π has circular distance at least 2π/n. No equality possible. Hence Q_0<0 iff l=n−1, i.e. nt=1+(n−1)k, which implies k≡1 mod n. Conversely if k≡1 mod n, the integer t=(1+(n−1)k)/n lies in [1,k−1] (for k≥2 with this congruence, k≥n+1), and is the inverse, so l=n−1. For every other k, Q_0>0. Ratio comparison with 2/a is reversed sign of Q because P,A>0. This proves Theorem 1 and both source conjectures, with no numerical evidence needed. In the case k=n+1, β=2π/(n+1) and γ=−β mod2π, so (8) is visibly strictly negative.

## 6. Exact local maximum/saddle threshold including rotation perturbations

At variable gaps, put s_0=0, s_(i+1)=s_i+β_i and B=s_k. Since ∑Δ_i=2α, B=2α(k−1) independent of the rotations. Identify vectors with complex numbers, let w_i=e^(i s_i)v_i and w_k=e^(iB)w_0 (because v_k=v_0). Then the dot product in Q becomes Re(conj(w_i) w_(i+1)). Every interval length β_i lies in (0,π). Let w(s) on [s_i,s_(i+1)] be the unique solution of w''+w=0 with endpoint values w_i,w_(i+1), namely

    w(s_i+t)=[sin(β_i−t) w_i + sin(t) w_(i+1)]/sinβ_i.

It is a continuous piecewise smooth complex function, hence H¹, with twisted endpoint w(B)=e^(iB)w(0). Integration by parts on each interval, using w''=−w, gives

    ∫_(s_i)^(s_(i+1)) (|w'|²−|w|²)
       = Re(conj(w_(i+1))w'(s_(i+1)^−)−conj(w_i)w'(s_i^+))
       = [cosβ_i (|w_i|²+|w_(i+1)|²)−2Re(conj(w_i)w_(i+1))]/sinβ_i.

Consequently Q_ω(v)=n/4 times the full interval energy E(w)=∫_0^B(|w'|²−|w|²).

Set g(s)=e^(−is)w(s); it is H¹ periodic on the circle of length B (matching endpoint traces sufficient). If its Fourier coefficients are c_j, Parseval for both g and weak derivative gives

    E(w)=B∑_(j∈Z) [(1+2πj/B)²−1]|c_j|².                               (9)

If B<π, every j≠0 has |1+2πj/B|>1, so E≥0 with equality only w(s)=c_0 e^(is), i.e. v_i all equal. If B=π, frequencies with |...|=1 are exactly j=0,−1. Equality requires w(s)=c e^(is)+d e^(−is) with arbitrary complex c,d, equivalently v_i=c+d e^(−2i s_i). Conversely these nodal values give precisely that interpolation (both exponents solve w''+w=0 and interval endpoint solution unique), hence zero Q. This establishes the full local maximum including the equality-border case, since B≤π iff k≤1+n/2.

If B>π, let w_*(s)=exp(i(1−2π/B)s); it satisfies the twisted endpoint, and its energy B[(1−2π/B)²−1]<0. Sample its nodal values w_i=w_*(s_i) and use the above sine interpolation w. On each interval z=w_*−w vanishes at endpoints, and

    E_interval(w_*)=E_interval(w)+E_interval(z)

because cross term vanishes by integration by parts and w''+w=0. Since β_i<π, the elementary Dirichlet Wirtinger inequality ∫|z'|² ≥(π/β_i)²∫|z|² gives E_interval(z)≥0 (valid separately for real and imaginary parts). Thus E(w)≤E(w_*)<0, so the finite-dimensional Q has a negative direction for *every* small angular perturbation. In particular at the base even the explicit equal-gap Fourier mode j=k−1 is negative, since |β−2π/k|<β precisely when 2π/k<2β, equivalent to B>π. 

A positive direction always exists at the base for k≥2: select a grid angle β+2πj/k within π/k of π, yielding cosine at most −cos(π/k). If k≥3 this is ≤−1/2 while cosβ>cos(2π/3)=−1/2; if k=2 the mode j=1 gives cosine −cosβ<cosβ since β=π/n≤π/3. Thus the coefficient in (7) is positive. By continuity this positive direction persists for all angular perturbations sufficiently close to zero. In the B>π case, scaling both strict-sign center directions by arbitrarily small positive numbers produces configurations arbitrarily near the basic point with opposite strict ratio differences. Continuity in all centers and rotations makes each strict sign set open, hence each has positive full-dimensional Lebesgue measure within every neighborhood. In the B≤π case Q≥0 throughout and positive directions at base show not a local minimum. Together with (2) this proves the complete source Question 4.5 classification and local derivative formula.

Finally this saddle argument also gives the stated floor(n/2)+2-copy corollary by taking that k (whether or not coprime) and using evenly staggered vertices indexed as in §2. The negative Fourier direction is a pure translation of the original polygons of equal side lengths, preserving all incidence for small amplitude, so a genuine counterexample exists. This improves the n+1-copy construction quantitatively without claiming a global minimum. Since floor(n/2)+2<n precisely for integers n≥5 in the stated range, the subsidiary proposed equality to n in source Question 4.4 is false for every n≥5. This does not determine the exact minimum even for those n.

## 7. Primary-source and priority scope

- V. Kiss and Z. Vidnyánszky, “Unions of regular polygons with large perimeter-to-area ratio,” arXiv:1402.5452v2, https://arxiv.org/pdf/1402.5452. Exact Definition 2.1 uses coprime k,n and common centered regular kn vertex array. Definitions 2.2–2.3 specify sequential pattern-preserving translations toward marked regular k-gon. Conjectures 4.1 and 4.2 (printed p10, PDF index9) ask exactly the n+1 and modular sign conclusions. Question 4.5 (printed p11, PDF index10) asks for derivatives, local-minimum possibility, or almost-everywhere larger-neighborhood possibility for the basic configuration. Their Theorems 2.4/2.8 already produce examples for n=4,3, and Lemma 2.5 gives centered basic ratio. These are credited, not new. The exact signed support-line energy, all n classification and local critical-point analysis go beyond the statements of the source. The exact minimum in source Q4.4 remains open in this manuscript, although its proposed equality to n is disproved for every n≥5. Q4.6 (optimal ratio and attainment) and Q4.3 (higher dimensions) are not addressed.
- P. Humke, C. Marcott, B. Mellem and C. Stiegler, “Differentiation properties of the perimeter-to-area ratio for finitely many overlapped unit squares,” Involve 8 (2015), DOI and primary full text https://msp.org/involve/2015/8-5/involve-v8-n5-p13-s.pdf, and earlier 2013 presentation https://www.renyi.hu/conferences/erdos100/slides/humke.pdf. Related differentiation theory for squares is prior and must be credited. The above all-n explicit quadratic support-line and twisted cyclic energy derivation is independent; no claim that differentiating P/A is new.
- D. Gyenes, “The ratio of the surface-area and volume of finite union of copies of a fixed set” (as cited by source), and 2011 perimeter-to-area literature are prior for two-square, centered or parallel-square bounds. These are not claimed here.

Conventional indexed searches on exact source ID, title, authors, conjecture numbers, modular shifted setup and derivative properties on 2026-12-26 found original source and related prior papers but no exact all-n theorem. A direct comprehensive proof-archive priority check has not been completed; no assertion of first proof is made. The result is an internally reviewed mathematical manuscript offered for independent expert scrutiny.
