# Sharp leading illumination distance and covering-radius error for prescribed discrete lights

Internally audited research manuscript, December 25, 2026. Two independent mathematical reviews passed the original frozen manuscript (21,505 UTF-8 bytes; SHA256 5224e854caa738e501754b7957fe3bd3fb30065181a31390136a1a68bab9418b). This status revision changes no mathematics. We improve the quantitative illumination-distance theorem of L. Fukshansky (2025) for smooth convex bodies by using the covering radius instead of a lattice basis. The resulting leading coefficient is optimal for balls; the additive error for freely translated bodies is O(√n times covering radius), improved to a dimension-independent O(covering radius) once the enclosing radius is moderately large. A second theorem treats fixed rather than freely translated location. Both apply beyond lattices to any closed discrete set of bounded covering radius. No claim about the general illumination conjecture for nonsmooth bodies, no assertion that the additive error is optimal, no external priority claim.

## 1. Source and precise statements

L. Fukshansky, *On lattice illumination of smooth convex bodies*, Arch. Math. 125 (2025), 133–143, DOI10.1007/s00013-025-02128-8, arXiv:2501.10570v2 (March 27, 2025), https://arxiv.org/pdf/2501.10570 . The source defines illumination by an external point and

    d(S,K)=max{|x−y| : x∈S, y∈K}.

Here K is a full-dimensional compact convex body with a unique supporting hyperplane at each boundary point (smooth in the source's sense); |·| is Euclidean norm. Hadwiger's classical illumination count n+1 for such bodies is prior. Source Proposition 1.1 bounds unrestricted d(S,K) by sqrt(n(n+1)/2) D(K)+ε, where D is the diameter. This uses a containing ball and regular simplex, explicitly credited below. Source Theorem 1.2 and Corollaries 1.3–1.5 give lattice bounds via dimension-dependent basis defect and det(Λ)/λ_1(Λ)^{n−1}; the general theorem's factors grow exponentially in n². They allow translating K relative to lattice, even though d(S,K) depends on that position. We retain this allowance in one result and remove it in the other.

Let X⊂R^n be a **nonempty closed discrete** point set with finite positive covering radius

    ρ=sup_{z∈R^n} dist(z,X)<∞.

Here "closed discrete" means every point of X isolated and X closed; hence locally finite and countable. In particular this includes every full-rank lattice Λ, lattice translate, periodic or aperiodic Delone set. Let R=R(K)>0 be its minimum enclosing Euclidean ball radius. Define m=n+1 and for n≥2 set

    t_n = sqrt[2 log(4 n(n+1))/(n−1)], 
    A_n = 17+8n t_n.                                       (1)

All statements below are for n≥2. Constants are explicit.

**Theorem 1 (fixed location).** Every smooth convex K⊂R^n in its given position admits an illuminating set S⊂X of exactly n+1 points with

    d(S,K) ≤ (n+1)R+A_n ρ.                                 (2)

There is also the elementary alternative

    d(S,K) ≤ (n+1)(R+ρ)+ε   for every ε>0.                 (3)

Thus the additive term in (2) is O(√(n log n)ρ), and (3) may be preferable in small dimensions. Neither requires translating K. The coefficient n+1 on the enclosing radius is universally sharp for balls.

**Theorem 2 (free translation, substantially sharper at large scale).** There is some translated copy K' of any such K and exactly n+1 illuminating points S⊂X with

    d(S,K') ≤ R+max{nR+3ρ,4√n ρ}+6ρ
            = max{(n+1)R+9ρ, R+(4√n+6)ρ}.                (4)

In particular if R≥4ρ/√n then d(S,K')≤(n+1)R+9ρ. Uniformly in R the additive error is O(√n ρ), with an absolute constant.

All sets constructed below are the vertices of a nondegenerate simplex strictly containing the relevant ball. Jung's classical enclosing-ball bound R≤sqrt[n/(2(n+1))] D(K) converts (2)–(4) into diameter statements; for example (2) has coefficient sqrt[n(n+1)/2] on D(K), exactly the unrestricted bound from source Proposition1.1, plus an additive intrinsic lattice term. In particular, taking R→∞ at fixed lattice, the upper bounds have optimal leading scale for balls, with error bounded independently of R, unlike a multiplicative lattice distortion of the body size. No strict pointwise comparison with every old bound in every dimension is needed or asserted.

## 2. Illumination facts and lower bounds

We begin with source's classical smooth illumination mechanism. At y∈∂K let u be its unique outward unit normal. A point x illuminates y exactly when u·(x−y)>0, since the exterior open half-space of the supporting hyperplane defines the allowable illuminating points for a smooth boundary. This equivalence uses the fact that the interior of the tangent cone at such a point is the negative open supporting half-space. In more detail, the tangent cone is the polar of the normal cone, which by uniqueness of support is the single closed ray R_+u; hence any direction w with u·w<0 lies in the interior tangent cone, and the segment y+tw enters int K for some sufficiently small positive t. Conversely if u·(x−y)≤0, either x lies toward the inner side and the segment to y enters int K or the line is tangent, and cannot satisfy the source's definition. Since every u has a support point y and its normal is u, a finite illuminating set has

    h_conv(S)(u)>h_K(u)  for every unit u,

which by compactness is equivalent to K⊂int conv(S). Conversely this strict inclusion ensures illumination. Thus every smooth K requires at least n+1 points (since a hull of fewer cannot contain interior). In particular, if a simplex strictly contains a ball B_R(c) containing K, its vertices illuminate K; this is exactly the prior geometric mechanism of source Lemmas2.1–2.3. The converse fails for general nonsmooth bodies, which we exclude.

For a ball B_R(c), every set S of n+1 illuminating points spans a simplex containing the ball strictly. Translate c to 0. Let a_i be the unique barycentric coordinates of 0 in the simplex with vertices x_i, so a_i>0 and Σa_i=1. For each facet opposite x_i choose a unit outward normal u_i and supporting level h_i>R (strict containment), with u_i·x_j=h_i for j≠i. Then 0=u_i·Σa_j x_j=(1−a_i)h_i+a_i u_i·x_i, so |x_i|≥(1−a_i)h_i/a_i. Select a_i≤1/(n+1); its vertex has norm>nR. As d(S,B_R)=R+max_i|x_i|, every such set has d>(n+1)R. This applies with arbitrary source positions and translations and establishes the sharp leading coefficient in the upper bounds.

For a lattice Λ, any such simplex has n independent differences x_i−x_0∈Λ, so max_{i,j}|x_i−x_j|≥λ_n(Λ) (the last successive minimum of the Euclidean unit ball). If all vertices have max radius T about any ball center then the pair distances ≤2T, giving

    d(S,B_R(c))≥R+λ_n(Λ)/2.

For a fixed center c that is a deepest hole of Λ, every lattice point has distance at least ρ from c, so d(S,B_R(c))≥R+ρ. Such a deepest hole exists by compactness modulo Λ. These lower bounds identify unavoidable intrinsic lattice contributions, but do not determine the optimal dimension dependence of the additive upper error. For fixed Λ, (2)–(4) and the sharp ball lower imply d^*(B_R,Λ)=(n+1)R+O_{n,Λ}(1) as R→∞, with explicit error as above; no existence of minimizing strictly illuminating sets is required.

## 3. Regular simplex coordinates and nearest-point rounding

Let u_1,...,u_m∈S^{n−1} be the unit vectors of a regular simplex centered at zero, so

    u_i·u_j=−1/n for i≠j,
    Σ_i u_i=0,     Σ_i u_i u_i^T=(m/n) I_n.

These identities follow by taking normalized orthogonal projections of coordinate vectors in R^m onto the hyperplane orthogonal to the all-ones vector. The simplex with vertices L u_i has circumradius L and inradius L/n. A rigid orthogonal rotation preserves these properties. For any target coordinates c+L u_i choose x_i∈X minimizing distance to each target, with

    x_i=c+L u_i+e_i,       |e_i|≤ρ.

A nearest point exists because X closed and nonempty, restricting to a sufficiently large compact ball. Choose the first of a fixed enumeration in case of ties, making e_i a Borel function of the target. Indeed the distance to X is continuous and each event that one indexed point is nearest and earlier points are not is Borel. This matters only for the random rotation in Section4.

For the elementary bound (3), take L=n(R+ρ)+ε' with ε'>0. The support function of the rounded hull differs from that of the original regular simplex by at most ρ (uniformly in direction, since all corresponding vertices move at most ρ). The original hull contains c+(L/n)B, so the rounded hull contains c+(L/n−ρ)B, strictly containing c+RB. It has exactly m distinct affinely independent vertices because it contains a full-dimensional ball and has at most m points. Each source is within L+ρ of c, hence farther endpoint in K at most L+ρ+R ≤(n+1)(R+ρ)+ε'. This already improves the source's dependence on lattice geometry in the fixed-location setting. The subsequent proofs improve the additive dimension factor.

The key normalized augmented matrix is

    W=[u_1 ... u_m; 1/√n ... 1/√n],

an m-by-m matrix with columns comprising u_i and final coordinate 1/√n. Distinct columns are orthogonal and have squared norm m/n. Thus

    W^{-1}=(n/m)W^T.

The rounded version W'=W+E, with E columns [e_i/L;0], satisfies W'=W(I+M), M=W^{-1}E. If I+M invertible then x_i affinely independent. For a point c+x, its barycentric weight vector is

    λ'(x)=(W')^{-1}[x/L;1/√n]=(I+M)^{-1} λ^0(x),
    λ_i^0(x)=[1+n(u_i·x)/L]/m.                            (5)

Indeed the last equation is direct from W^{-1}, and augmented final coordinate enforces Σ λ'=1. We will control either the individual barycentric coordinates for a fixed center or the gradients of the affine coordinates for a freely chosen incenter.

## 4. Fixed position via a random orientation (Theorem 1)

Choose a uniform Haar rotation in O(n) of an initial regular simplex, so its vectors are random u_i. The nearest lattice or discrete-point error e_i depends measurably only on u_i for fixed c,L, not on any other random simplex point. Conditional on u_i, for j≠i,

    u_j=−u_i/n+sqrt(1−1/n²) z,

where z is uniform on the unit sphere in u_i^⊥ of dimension n−1 (ambient sphere dimension n−2), by invariance under the stabilizer of u_i. This includes n=2, where z is one of two antipodal unit vectors. If w is any fixed unit vector in that orthogonal space, the usual spherical coordinate moment bound gives

    Pr(|w·z|≥t)≤2 exp(−(n−1)t²/2).

For clarity, in d=n−1≥1 dimensions, symmetry makes odd moments vanish, and the even moments of one coordinate of the uniform unit sphere are (2k−1)!!/[d(d+2)...(d+2k−2)]≤(2k−1)!!/d^k. This follows by normalizing an isotropic standard Gaussian, or by the elementary beta density of the coordinate, with d=1 the symmetric ±1 case. Comparing the moment series with a Gaussian yields moment-generating bound exp(s²/(2d)), and Chernoff gives the displayed two-sided tail. The bound also holds when t≥1 (at t=1 the formula still covers the d=1 atom). With projection of e_i onto the perpendicular space (of norm≤ρ), we obtain the conditional probability bound

    Pr(|u_j·e_i|> ρ/n+ρ t_n | u_i)≤2 exp(−(n−1)t_n²/2).

The bound is valid also if that perpendicular projection is zero. There are mn ordered off-diagonal pairs. The definition of t_n makes the union bound at most 1/2, so some orientation simultaneously satisfies all

    |u_j·e_i|≤ρ/n+ρ t_n     (i≠j),
    |u_i·e_i|≤ρ.                                         (6)

Fix such an orientation. The first n entries of row j of W^{-1} are (n/m)u_j^T. Hence M_{ji}=(n/(mL)) u_j·e_i. The induced maximum-row-sum norm obeys, by (6),

    ||M||_∞≤[ρ(2+nt_n)]/L.

Set D_0=ρ(2+nt_n), L=nR+8D_0. Then ||M||∞≤D_0/L≤1/8 and I+M is invertible. For all |x|≤R the original weights in (5) satisfy

    8D_0/(mL)≤λ_i^0(x)≤2/m.

For the perturbed weights, the Neumann-series estimate gives

    ||λ'−λ^0||∞ ≤ [||M||∞/(1−||M||∞)] ||λ^0||∞
                 ≤ 16D_0/(7mL) < 8D_0/(mL).

Thus every λ_i'(x)>0 uniformly for every |x|≤R, establishing strict containment of the whole ball centered at c by the rounded simplex. This step controls all modified facets simultaneously; merely testing the original facet normals would not suffice. Finally max_i|x_i−c|≤L+ρ, and K⊂c+RB implies

    d(S,K)≤L+ρ+R=(n+1)R+(17+8nt_n)ρ.

No independence of the e_i is used, and no statistical model for the discrete set is assumed. The probabilistic argument proves deterministic existence of at least one orientation; no claim of a polynomial-time nearest-lattice algorithm, particularly for arbitrary lattices, is made.

## 5. Translation-allowed sharper estimate (Theorem 2)

We can use any orientation in Section3 and find a large enough ball centered at the incenter of the rounded simplex. We provide the full quantitative matrix argument, including the center movement.

Translate coordinate origin to the initially chosen center c (which can be any point). Set

    L=max{nR+3ρ,4√nρ},      q=ρ/L≤1/(4√n),
    V=1^⊥⊂R^m,           P=I_m−11^T/m.

Let U be the n-by-m matrix with columns u_i. Then U1=0 and UU^T=(m/n)I_n. As above, M=(n/(mL))U^T E_raw, where E_raw is n-by-m with columns e_i. The whole range of M is in V. From the orthogonality computation of W and column error bound,

    ||M||op≤||M||F≤√n q≤1/4.                               (7)

Indeed ||W^{-1}||op=√(n/m) and ||E||F≤√m q. Thus I+M invertible, and its restriction to V acts by I_V+M_V, where M_V=M|V maps V into itself. We have ||M_V||F≤||M||F and ||M_V||op≤1/4. Because M has range in V, its trace on V equals the full trace, and the formula for entries gives

    |tr M_V|=|(n/(mL))Σ_i u_i·e_i|≤n q.                   (8)

The affine barycentric coordinates λ_i'(x) from (5) have gradients (row vectors of length n) forming the m-by-n matrix

    A=(I+M)^−1 A_0,      A_0=(n/(mL))U^T.

Each row of A_0 has norm g_0=n/(mL), and

    A_0 A_0^T=(n/(mL²))P,   ||A_0||op=√(n/m)/L.

The first equality follows because U^T U=(m/n)P by the regular-simplex identities. In particular A_0 has range V, so in expressions involving A we can restrict (I+M)^−1 to V.

For the inradius we bound the Frobenius norm of that inverse on the n-dimensional space V. Write

    Z=(I_V+M_V)^−1−I_V
      =−M_V+M_V²(I_V+M_V)^−1.

By (7), ||(I_V+M_V)^−1||op≤4/3. Cyclic trace and Frobenius Cauchy–Schwarz give

    |tr(M_V²(I+M_V)^−1)| ≤ (4/3)||M_V||F².

Indeed take the trace of M_V times M_V(I+M_V)^−1 and bound Frobenius norms; this does not require symmetry or normality of M_V. Moreover ||Z||F≤(4/3)||M_V||F. Consequently

    ||(I+M_V)^−1||F²
      = n+2 tr Z+||Z||F²
      ≤ n+2|tr M_V|+(8/3+16/9)||M_V||F²
      ≤ n(1+2q+5q²).                                    (9)

This use of trace and Frobenius norms is what improves the additive error at large scale: merely bounding the entire inverse by its operator norm would lose an unnecessary √n factor.

Let g_i be the Euclidean norm of row i of A, and S_g=Σg_i. Each λ_i' is nonconstant since the simplex is full-dimensional; so all g_i>0. The plane λ_i'=0 is its opposing facet hyperplane. The signed distance of an interior point x to that hyperplane is λ_i'(x)/g_i. Choosing barycentric weights w_i=g_i/S_g gives a unique interior point c' (in translated coordinates), the convex combination of rounded vertices with weights w_i, whose distance to every facet is 1/S_g. Hence the ball of radius 1/S_g about c' lies inside the simplex. This is the standard incenter formula and follows directly from the facet equations; equality of all distances ensures the radius is maximal too (for any ball of radius r within the simplex, each λ_i' at center≥r g_i, so 1≥rS_g).

Cauchy–Schwarz, A_0 A_0^T=(n/(mL²))P and (9) now yield

    S_g≤√m ||A||F
       =√(n)/L ||(I+M_V)^−1||F
       ≤(n/L) sqrt(1+2q+5q²)
       ≤(n/L)(1+2q).

The final inequality follows by squaring, since q≤1/4 and 4q+4q²≥2q+5q². Thus the rounded simplex has inradius

    1/S_g ≥ L/[n(1+2ρ/L)]
          ≥ (L−2ρ)/n > R                                (10)

by L≥nR+3ρ and ρ>0.

It remains to bound c' so that translating the body does not double the leading coefficient. Put S_0=m g_0=n/L. Since A−A_0=−(I+M)^−1 M A_0, (7) and the operator norm of A_0 give

    ||A−A_0||F ≤(4/3)||M||F ||A_0||op
               ≤(4/3) q n/(√m L)
               =(4/3) q S_0/√m.

Therefore the vector g=(g_i)_i satisfies

    ||g−g_0 1||₂≤(4/3) q S_0/√m,
    |S_g−S_0|≤(4/3) q S_0,
    S_g≥(2/3)S_0

using q≤1/4. For the normalized weights w=g/S_g,

    ||w−1/m||₂
      ≤ ||g−g_0 1||₂/S_g + |S_g−S_0|/(S_g√m)
      ≤4q/√m.                                           (11)

Here 1/m denotes the vector with all components 1/m. The translated incenter is c'=Σ_i w_i(Lu_i+e_i); because U1=0 and ||U||op=√(m/n), equations (11) and positivity of w give

    |c'| ≤ L√(m/n)||w−1/m||₂ + Σ_i w_i |e_i|
          ≤4ρ/√n+ρ ≤5ρ.                                 (12)

Thus each rounded vertex lies within L+6ρ of the new center. By (10), a radius-R ball centered there is in the interior of the simplex. Translate K so its minimum enclosing ball is centered at c' (restoring c to both incenter and vertex coordinates if it was nonzero). Then its new copy K' is illuminated by these m vertices and

    d(S,K')≤R+L+6ρ.

This proves (4) and all translation-allowed assertions. The proof required neither the random orientation of Section4 nor any arithmetic property of X. All inequalities are uniform over the choice of nearest points.

## 6. Lattice parameters and comparison to previous scaling

For a full-rank Euclidean lattice Λ let λ_1≤...≤λ_n be its successive minima and let κ_n be volume of the n-dimensional unit ball. The classical covering radius estimate

    ρ(Λ)≤(√n/2) λ_n(Λ)                                    (13)

can be checked directly: take n independent lattice vectors v_i with |v_i|≤λ_n (or λ_n+ε then limit). Their sublattice is full rank. Express any z in their real basis and independently round each real coefficient up or down with unbiased Bernoulli weights. The rounding error components have mean zero, variance≤1/4, and independence kills cross terms in expected squared Euclidean error. Thus some integer rounding has squared error at most Σ |v_i|²/4≤n λ_n²/4. This is a sublattice point, hence a Λ point. Taking supremum gives (13). This elementary geometry-of-numbers inequality is not a novelty claim.

Minkowski's classical second theorem gives

    κ_n ∏_{i=1}^n λ_i ≤ 2^n det(Λ),
    λ_n≤2^n det(Λ)/(κ_n λ_1^{n−1}).                       (14)

Combining (13)–(14) with (2)–(4) gives explicit determinant and minimum-length bounds if those are the available lattice invariants. In particular the **coefficient on R or D(K) is not multiplied by any lattice-dependent or exponential dimension-dependent factor**. For well-rounded Λ, λ_n=λ_1 so (13) gives ρ≤√n λ_1/2. In the translated setting (4), once R≥2λ_1 (a sufficient condition for R≥4ρ/√n) the bound is (n+1)R+(9/2)√n λ_1. In all size regimes (4) gives (n+1)R+O(n λ_n), while (2) gives the fixed-position variant (n+1)R+O(n√log n λ_n). These comparisons illustrate the improvement, not a claim that each upper bound beats every old bound for every small dimensional special lattice.

All calculations are scale invariant in Euclidean units. The discrete set hypothesis cannot be removed entirely: bounded covering radius is what ensures local availability of points. For general nonsmooth convex bodies our enclosing simplex guarantee is not an illumination theorem. We do not prove the full illumination conjecture, a minimal number for nonsmooth classes, a sharp additive lattice coefficient, complexity of nearest-lattice-point computation, or physical optical/engineering performance.

## 7. Prior and verification scope

Primary source Fukshansky 2501.10570v2, Proposition1.1, Theorem1.2, Corollaries1.3–1.5, and Lemmas2.1–2.3 directly read. Their regular containment simplex and Jung bound are credited; the new quantitative comparison uses covering-radius nearest-point rounding, orientation-based barycentric stability for the fixed center, and trace/Frobenius stability of the incenter for the source's translation convention. Hadwiger n+1 smooth illumination count, Jung, regular-simplex formulas, spherical moments, Neumann perturbation bound and Minkowski second theorem are classical, not new.

Conventional queries exact 2501.10570 with covering radius, rounding simplex illumination distance, Fukshansky lattice illumination improvement, and domain-restricted WRS/Diderot indexed searches returned the original 2025 primary source and neighboring literature, not a matching theorem. Direct Project Diderot Talia author profile of all 86 papers was fetched and text parsed, HTML SHA256 939119ea1a6d9bad781a6c3c4d4795f406e7c3bb6a03842ff6cc2c90b27c59f8, keywords illuminat, Fukshansky, covering radius, rounded simplex and light-source zero. This metadata screen is not exhaustive of other authors or supplementary files. Direct WRS supplemental search found zero matches for exact source ID 2501.10570 and the phrases “lattice illumination covering radius” and “Fukshansky smooth lattice illumination.” All priority remains provisional; no external human review or formal verification is claimed. Independent mathematical audit receipts accompany this manuscript: `Fukshansky-Discrete-Illumination-Covering-Radius-Director-Independent-Cold-Audit-20261225.md` and `Fukshansky-Discrete-Illumination-Covering-Radius-Independent-Recovery4-Cold-Audit-20261225.md`. Both reviewed the original frozen source and passed the mathematical argument, including the exact constants and endpoint cases.
