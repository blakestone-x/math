# Origin-symmetric lattice reduced and complete bodies in dimensions three and four: explicit octahedron and 24-cell

Internally audited affirmative existence answer to the higher-dimensional nonsimplex question of Giulia Codenotti and Ansgar Freyer, Lattice reduced and complete convex bodies, J. London Math. Soc. 110 (2024), e12982, DOI10.1112/jlms.12982, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12982 §5.3 Question5.3. The source asks specifically whether origin-symmetric bodies simultaneously reduced and complete exist for d≥3, and explicitly asks for any higher-dimensional example other than a simplex. We give examples already in dimensions 3 and 4 (and polar companions in both). This answers existence beyond dimension two and the nonsimplex request; it does not claim construction in every d≥5, or classification of simultaneous bodies.

The shapes/lattices themselves are classical: three-dimensional regular octahedron with a basis of the classical Minkowski octahedron optimal lattice (scaled), credited to Minkowski 1904, also see Torquato–Jiao arXiv0909.0940 and public explicit basis https://problemcorner.missouristate.edu/Sol05_0910.html. Four-dimensional 24-cell is the classical Voronoi cell of D4; source itself Prop3.11 shows Voronoi cells complete, and their polars reduced, neither implying simultaneous in general. The specific simultaneous verification is the content here, using the source Props3.1,3.7 as prior criteria; no claim of new lattice packing, new polytopes, or first criteria. Direct source article §5.3 says only 2D examples or simplices then known. Current targeted indexed searches title, Q5.3, lattice reduced complete + octahedron/24-cell, authors, Hexagon/Luminary Oddities/aiXiv/Diderot terms found source and related work, no exact simultaneous witnesses. Live repo search exact phrase "lattice reduced" and "complete" returned zero. Separate targeted source and indexed prior searches found no matching exact simultaneous examples; priority provisional.

## 1. Source normalization and criteria
Let C compact full-dimensional origin symmetric, Λ full-rank lattice, Λ* dual. Lattice width w=2 min_(y∈Λ* minus {0}) h_C(y); lattice diameter D=2/min_(v∈Λ minus {0}) ||v||_C, since C−C=2C and a lattice segment in direction of primitive v has length its scalar multiple (source Def1.1/1.2/Lemma2.1). Source Prop3.1: polytope reduced iff every vertex uniquely maximizes some width-realizing dual linear functional. Prop3.7: complete iff every facet has endpoint of diameter segment in its relative interior. For a symmetric polytope we need only produce, for every facet, a shortest primal nonzero vector v in gauge with v/||v||_C in that relint; opposite central segment realizes diameter. Any shortest vector is primitive (otherwise proper lattice fraction has smaller gauge). Theorem3.8 polarity and exchange Λ↔Λ* then transfer simultaneous property to C° automatically. Linear invariance permits standard Z^d lattice after invertible coordinate change.

## 2. Exact 3D octahedron certificate
Let C={x∈R³: ||x||_1≤1}, Λ=B Z³, columns of the integer matrix

    B = [[ 2,-1,-3],
         [ 3,-2, 1],
         [ 1, 3,-2]].

Its determinant is −38, cofactor matrix D=[[1,7,11],[-11,-1,-7],[-7,-11,-1]], so B^-T=D/(−38). The lattice basis B/3 has columns (2/3,1,1/3), (−1/3,−2/3,1), (−1,1/3,−2/3), the prior Minkowski packing basis for unit cross-polytope; our scaling B harmless and uses integers. No optimal-packing theorem is needed for the proof.

The lattice minimum of ||v||_1 is 6 and vectors achieving it occur in the interior of every orthant. The dual lattice minimum of h_C(y)=||y||∞ is 10/38=5/19, with exactly one opposite pair of shortest numerator vectors uniquely greatest in absolute value in each coordinate. Here is an exhaustive finite certificate, using only 13 coefficient representatives n∈{−1,0,1}³ up to sign. Column 1 is n, columns 2–3 are Bn and its l1 norm, columns 4–5 are Dn and its l∞ norm.

    (0,0,1)     (−3,1,−2)  6     (11,−7,−1)  11
    (0,1,−1)    (2,−3,5)  10    (−4,6,−10)  10
    (0,1,0)     (−1,−2,3) 6     (7,−1,−11)  11
    (0,1,1)     (−4,−1,1) 6     (18,−8,−12) 18
    (1,−1,−1)  (6,4,0)   10    (−17,−3,5)  17
    (1,−1,0)   (3,5,−2)  10    (−6,−10,4)  10
    (1,−1,1)   (0,6,−4)  10    (5,−17,3)   17
    (1,0,−1)   (5,2,3)   10    (−10,−4,−6) 10
    (1,0,0)     (2,3,1)   6     (1,−11,−7)  11
    (1,0,1)     (−1,4,−1) 6     (12,−18,−8) 18
    (1,1,−1)   (4,0,6)   10    (−3,−5,−17) 17
    (1,1,0)     (1,1,4)   6     (8,−12,−18) 18
    (1,1,1)     (−2,2,2)  6     (19,−19,−19) 19

Completeness of enumeration: if ||Bn||_1≤6 then
  ||n||∞=||B^-1 Bn||∞≤(11/38)||Bn||_1≤66/38<2
by maximum absolute adjugate entry. If ||Dn||∞≤10 then D^-1=B^T/(−38) has each row absolute sum6/38, so
  ||n||∞≤(6/38)||Dn||∞≤60/38<2.
The integer n in either candidate range is in the cube enumerated, with n≠0 and first nonzero sign positive. Thus no shorter vectors or missed ties anywhere on the full lattice.

To cover all opposite orthant pairs use the exact four distinct representatives (2,3,1), (−3,1,−2), (−1,−2,3), (−2,2,2) and their negatives. Their orthants +++, −+−, −−+, −++ are distinct modulo total negation and exhaust the four pairs. Each has l1 norm6 and all coordinates nonzero. Each v/6 is in the relative interior of its triangular facet, so diametral segment [−v/6,v/6] reaches that facet. Prop3.7 proves C complete and diameter=2/6=1/3.

The three pairs of dual numerator vectors of infinity norm10, after arbitrary sign selection, are (10,4,6), (6,10,−4), (4,−6,10). Dividing by determinant factor −38 gives actual dual lattice vectors and their negatives. Each has one strictly dominant coordinate, respectively x,y,z, so their linear functionals uniquely expose the corresponding signed coordinate vertex of C. Prop3.1 proves C reduced, width=20/38=10/19. Thus C simultaneously both with this Λ. Its cube polar is simultaneously both with Λ*. The source nonsimplex request is already fully answered at d=3 by this 6-vertex polytope; the symmetric existence question is affirmative at its first requested dimension.

## 3. Exact 4D 24-cell certificate
Let C={x∈R⁴: |x_i|+|x_j|≤1 for all i≠j}, and Λ=D4={x∈Z⁴:Σ_i x_i even}. Its dual is Z⁴ ∪ (Z⁴+(1/2,1/2,1/2,1/2)): each e_i−e_j and 2e_i belongs D4, so dual coordinates differ by integers and each is half-integral; conversely these two cosets pair integrally with even coordinate sum.

The C gauge is max_(i<j)(|x_i|+|x_j|). Every nonzero Λ point has gauge≥2: if at least two nonzero coordinates, each has absolute value≥1, and if only one nonzero coordinate it is an even integer of absolute value≥2. For every signed pair v=±e_i±e_j, equality holds, and v/2 meets relative interior of the facet defined by the corresponding signed inequality, since all other signed pair inequalities strictly slack there (except the same inequality repeated by ordering, excluded). Each signed inequality indeed defines a facet because it has such a strict-slack point in its hyperplane; these inequalities exhaust all facets. Thus Prop3.7 gives completeness, diameter=1.

To verify vertices exactly, C is convex hull of the eight signed coordinate vectors ±e_i and the sixteen half-sign vectors (±1/2)^4. They all belong C. Conversely, if x∈C and max_i|x_i|≤1/2 then x is in the half-cube. Otherwise pick coordinate i attaining a>1/2, sign ε. If a=1, others zero and x=εe_i. For 1/2<a<1, set t=2a−1, y_i=ε/2 and y_j=x_j/[2(1−a)] (j≠i), all |y_j|≤1/2 by the pair inequalities. Then x=t εe_i+(1−t)y, giving the claimed hull. All listed points are exposed by the dual directions below.

For a nonzero integer dual y, h_C(y)≥max_i|y_i|≥1 by coordinate vertices. For dual half-integral y, h_C(y)≥(1/2)Σ_i|y_i|≥1 by half-sign vertices. Therefore minimum=1, attained by each ±e_i and each half-sign y. The former uniquely expose their corresponding coordinate vertices, since attaining signed x_i=1 makes all other coordinates zero. For half-sign y the functional value at matching half-sign vertex is 1; every different half-sign vertex has strictly smaller value and all signed coordinate vertices give ≤1/2. Convex hull representation then ensures unique exposure. Thus every vertex has a width witness, Prop3.1 gives reducedness and width2. This is the regular 24-cell, explicitly both complete and reduced. Its polar is also both for Λ* by source Theorem3.8.

No claim for arbitrary d≥5, a new critical packing, or a classification of dimension 3 or 4. Independent cold mathematical/source audit and a separate coordinating exact integer enumeration and reconstruction passed. External review and priority remain provisional.
