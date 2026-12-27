# Parity of spatial unit-square surfaces: genus zero, genus one, and all genera with a 2-integral direction frame

**Candidate research note; requires independent review.** This is an exact affirmative parity theorem for two topological cases in the source question, plus a coordinate arithmetic extension. The unrestricted embedded higher-genus problem in real three-dimensional space is not claimed solved.

## 1. Source and scope

Dagstuhl Seminar 26122, report by Abrahamsen, Buchin, Chang, Kisfaludi-Bak, Löffler, de Mesmay, Wenk and Zheng et al., §4.3, physical PDF page 13, asks whether a closed surface embedded edge-to-edge in Euclidean three-space, tiled by unit squares, can have an odd number of squares. The report also explicitly considers immersed, orientable and genus-zero variants. Primary report accessed at:
https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume16/issue03/26122/DagRep.16.3.98/DagRep.16.3.98.pdf
The landing metadata gives DOI 10.4230/DagRep.16.3.98; PDF indexing has an off-by-one page/DOI discrepancy, so use §4.3 and physical page 13 as the stable locators. The report's publication metadata is December 21, 2026.

We use the following intentionally broad model. Let S be a finite connected closed topological 2-manifold cellulated by abstract squares, whose sides are paired by isometries. Every side has two incidences, and the quotient is a surface. Let f:S→R^d be continuous and restrict on every abstract square to a rigid embedding as a genuine unit square. The global map need not be injective: abstractly distinct faces may geometrically overlap. All conclusions therefore include the source's geometrically embedded case and any honest squarewise rigid immersion in this model. Count abstract square faces with multiplicity. This does not include branched/nonmanifold sheets, degenerate quadrilaterals, partial-edge T-junctions, or merely topological maps with flexible square interiors.

## 2. Direction classes and the signed intersection identity

The finite set D of edge directions is unoriented: identify a unit vector with its negative. Choose once and for all one unit representative v for each direction in D. Distinct representatives are nonparallel.

For each v define an integral cellular 1-cochain a_v: on an oriented edge e with coordinate displacement f(head)-f(tail), take a_v(e)=1 if the displacement is v, −1 if it is −v, and zero otherwise. This is a cocycle. Indeed, the four oriented displacements around any face are u,w,−u,−w for perpendicular unit directions u,w, and the v entries cancel separately. Write A_v for its cohomology class.

For distinct directions v,w let N_vw be the number of faces having these two direction classes. In particular N_vw=0 when v·w≠0. If S is oriented, define I_vw=⟨A_v∪A_w,[S]⟩ with the oriented fundamental class. Then

    I_vw ≡ N_vw (mod 2),   and   N_vw=0 ⇒ I_vw=0.          (1)

For arbitrary closed S (including nonorientable), the same equality modulo 2 holds with mod-2 cohomology and fundamental class.

Proof of (1): through each face having direction v draw the segment joining the two midpoints of the v edges. At each such edge midpoint, the adjoining square supplies the continuation, since its edge displacement has the same unoriented direction. The resulting abstract curves on S are disjoint circles for one fixed v, including the possibility of returning through a previously visited square. They do not pass through vertices. On an orientable surface give a circle its transverse orientation from the signed cochain a_v, equivalently so crossing an edge in its oriented direction realizes a_v(e). The two opposite face-side signs are compatible with this orientation across the face, and edge pairing is compatible because the displacement is that of the same abstract edge. The oriented curves represent the Poincaré dual of A_v (their intersection with any cellular 1-cycle realizes the cocycle evaluation, up to the uniform convention for ordering intersection arguments). The curves of distinct colors meet only at face centers, transversely there, exactly once per abstract face with the two colors. Thus their oriented intersection counts equal the cup pairing up to a uniform choice of ordering sign, and every crossing is +1 or −1. Reducing mod 2 gives (1), independently of orientation convention. With mod-2 duality no orientation is required. Geometric overlaps outside the abstract surface are irrelevant.

We also have the exact vector-valued relation

    ∑_{v∈D} v A_v = 0 in H¹(S;R³)                       (2)

in three dimensions, and similarly in any ambient dimension. At cochain level the sum is precisely the coboundary of the vector of vertex coordinates f restricted to the 0-skeleton. This identity uses global, single-valued f and the unit lengths to choose the direction vectors.

Every square has exactly one unordered pair of direction classes, so its total number F is ∑_{v<w} N_vw. We use any total order on D for this notation.

## 3. The sphere theorem

**Theorem 1.** Every closed squarewise rigid surface with abstract topology S² has an even number of squares, in any finite Euclidean ambient dimension. In fact N_vw is even separately for every pair.

Since H¹(S²;F₂)=0, every mod-2 cup pairing in (1) vanishes. Summing their parities proves the result. The proof actually needs only a direction label at each edge of the abstract quadrangulation, each opposite pair in a face sharing its label, and the two pairs having distinct labels. Thus it applies to sphere-like surfaces tiled by nondegenerate parallelograms of arbitrary side lengths, independently of immersion or embedding, whenever opposite sides receive their actual unoriented direction.

## 4. The torus theorem in R³

**Theorem 2.** Every closed squarewise rigid surface with abstract topology T² in R³ has an even number of squares. In fact each N_vw is even separately.

Identify H¹(T²;Z) with Z² using an oriented integral basis. Write A_v=(p_v,q_v). The intersection form is the alternating unimodular determinant, up to a common sign. Consequently, whenever A_v and A_w are nonzero and not proportional over Q, I_vw≠0. By (1), or its signed intersection proof, this implies N_vw>0 and hence v⊥w.

Partition the nonzero A_v into proportionality classes G. In a class write A_v=k_v U_G where U_G is a primitive nonzero integer 2-vector and k_v is a nonzero integer. Put W_G=span_R{v:v∈G}⊂R³. For distinct classes G,H, every direction v in G is orthogonal to every direction w in H by the preceding paragraph. Thus W_G and W_H are mutually orthogonal.

Relation (2), in the chosen integral basis extended to R, now reads ∑_G (∑_{v∈G} k_v v)⊗U_G=0. Project its spatial factor orthogonally onto W_G. All other group terms vanish. Since U_G≠0, this yields ∑_{v∈G} k_v v=0. Each k_v is nonzero and distinct directions are nonparallel; in particular W_G cannot be one-dimensional, because in that case it would have only one direction and that term cannot vanish. So dim W_G≥2 for each nonempty class.

Two nonempty classes would give two mutually orthogonal subspaces of R³ each of dimension at least two, impossible. There is at most one class, and every pair A_v,A_w therefore has zero determinant, including those where one vector is zero. Equation (1) forces every N_vw even. Summing proves the theorem.

The argument uses neither flatness of the intrinsic torus nor absence of singular vertices. Genus-one ambient dimension three is essential for the subspace argument; no assertion is made in higher ambient dimensions. The source's embedded genus-zero and genus-one cases are affirmative consequences.

## 5. All closed surfaces with a 2-integral coordinate frame

**Theorem 3.** Let S be any finite connected closed squarewise rigid surface in R^d, orientable or not. Suppose an orthonormal coordinate system exists and a commutative unital subring R⊂R_real contains the coordinates of every chosen unit edge direction, and admits a unital ring homomorphism φ:R→k to some field k of characteristic 2. Then the number of unit squares is even.

Proof. Denote reductions to k by overbars. Let ℓ(v)=∑_i v_i and define in k

    B(v,w)=ℓ(v)ℓ(w)+∑_i v_i w_i
          =∑_{i<j}(v_i w_j+v_j w_i).

The matrix of B is alternating (diagonal zero). For each reduced unit vector \bar v, ℓ(\bar v)^2=∑_i \bar v_i²=1, hence ℓ(\bar v)=1 as k is a field of characteristic 2. Whenever v·w=0 in real coordinates, reduction gives \bar v·\bar w=0 and therefore B(\bar v,\bar w)=1.

Let \bar A_v be the reduction of the integer cocycle class in H¹(S;k). The coordinate cochains β_i=∑_v \bar v_i a_v are exact over k. To see this without assuming the original vertex coordinates belong to R, subtract the coordinate of one base vertex. Every remaining coordinate is a finite sum of signed edge displacements along a path in the connected 1-skeleton, so belongs to R. Their coboundaries give the required cochains and reduction preserves exactness.

Write J_vw for the mod-2 cup pairing in k, namely the natural image of N_vw modulo 2, by (1) and change of coefficients. For a distinct unordered pair, cup products are symmetric in characteristic 2. Terms with repeated v also vanish in the alternating coefficient expansion below even if their individual cup squares are nonzero: to avoid those terms explicitly, observe the repeated coefficient ∑_{i<j}\bar v_i\bar v_j need not be zero. For orientable S, the repeated cup square A_v∪A_v vanishes because the integral pairing is alternating. For nonorientable S it also vanishes here because each A_v is the reduction of an integral 1-class: its integral self-cup is 2-torsion, and the mod-2 evaluation need not vanish from that fact alone, but the actual tracks show that the mod-2 dual curve is two-sided. Indeed a_v supplies a coorientation, globally compatible across each of its segments; push every circle slightly to one side along that coorientation to get a disjoint representative. Thus J_vv=0 for these particular integral classes on every S. (Equivalently Sq¹ in degree one vanishes on reductions of integral classes.) This also follows from the Bockstein identity and requires no orientation.

Since each β_i is exact,

    0 = ∑_{i<j}⟨[β_i]∪[β_j],[S]_k⟩
      = ∑_{v<w} B(\bar v,\bar w) J_vw
      = F mod 2 in k.

In the last equality nonorthogonal pairs have N_vw=0 and orthogonal pairs have B=1. Because the unital map Z→k has kernel precisely 2Z, the integer F is even. This completes the proof.

**Rational three-dimensional corollary.** Every such surface whose unit edge directions have rational coordinates in some orthonormal frame has even F. Indeed, a rational unit vector in R³ may be written (a,b,c)/m with integers gcd(a,b,c,m)=1, m>0 and a²+b²+c²=m². If m were even, reducing mod 4 shows that the number of odd entries among a,b,c must be 0 modulo 4, hence zero; all four integers would be even, contradiction. Thus the denominator is odd, and the coordinates lie in Z_(2), the ring of rationals with odd denominator, which maps to F₂. This result does not assume a common global cubic lattice. Rational unit vectors in dimensions at least four can have even primitive denominators, so the corollary is specifically three-dimensional; Theorem 3 itself is all-dimensional under its stated ring hypothesis.

For ordinary common orthogonal coordinate directions, the arithmetic theorem recovers the expected lattice parity.

## 6. Further obstruction and limitations

Taking the integral pairing of (2) with A_w over R gives ∑_v I_vw v=0 for every w on any oriented surface. In particular the graph of nonzero signed direction intersections has minimum degree at least three on its nonisolated vertices: one nonzero term cannot cancel, and two nonparallel directions cannot cancel with both coefficients nonzero. In R³ the orthogonality graph of distinct unoriented lines contains no 4-cycle, since two distinct lines have a unique line perpendicular to both. These are necessary constraints, not an all-genus parity proof.

No reduction φ is assumed to exist for arbitrary real unit directions. For example an arbitrary coordinate ring might contain 1/2; then no such characteristic-two residue exists. The higher-genus irrational spatial question remains open here. The source's subsidiary local spherical-link question is also not resolved.

## 7. Prior and novelty limits

The underlying tools, cellular cohomology, Poincaré duality, tracks in quadrangulations, and the mod-2 cup intersection criterion, are classical, not new. The claimed contribution is the concrete application to the exact December 2026 question and the genus-one spatial dimension constraint and all-genus arithmetic criterion.

Relevant exact but different intrinsic flat-surface parity prior: Delecroix, Goujard, Zograf and Zorich, Enumeration of meanders and Masur–Veech volumes, Forum Math. Pi (2020), Lemma A.11, PDF p78, https://webusers.imj-prg.fr/~anton.zorich/Papers/Enumeration_of_meanders_and_Masur_Veech_volumes_Forum_of_Math_Pi_2020.pdf . Their pillowcase/half-translation square-tiled sphere uses a different model, not arbitrary squarewise rigid folding with potentially many spatial directions. Athreya–Eskin–Zorich, right-angled billiards, Appendix B Lemma B.1, similarly concerns an intrinsic pillowcase model. No intrinsic flat-surface parity novelty is claimed. Hoi Ping Luk, A parity phenomenon of spherical tilings, Arch. Math.126 (2026), DOI 10.1007/s00013-026-02233-2, concerns congruent *spherical* polygons covering a round sphere, not Euclidean planar unit squares making a polyhedral surface.

Live repository search before work: exact "Dagstuhl Seminar 26122" and "Abrahamsen Buchin unit square surfaces" in blakestone-x/math yielded no matching files, generic terms only unrelated items. Conventional indexed searches for odd square surface parity, genus zero/torus spatial folded squares, and current Dagstuhl question found no exact proof of these statements. Current search is provisional and not a priority certificate; the very recent source needs independent checks in specialist/AI registries. Do not claim priority or publication until audited.


**Mandatory embedded-case priority clarification.** The source §4.3 itself cites Donoso–O'Rourke, *Nonorthogonal polyhedra built from rectangles*, arXiv:cs/0110059v2, Theorem 14, which proves embedded rectangular polyhedra of genus at most one are orthogonal. Biedl–Chan–Demaine et al., CCCG 2002, Theorem 8, direct https://erikdemaine.org/papers/NonOrthogonal_CCCG2002/paper.pdf (physical p4), extends the embedded orthogonality conclusion through genus two. Hence the embedded unit-square parity conclusions in genera zero and one are already prior-derived, and embedded genus two is also parity-even by that prior orthogonality theorem and Theorem 3 (choose the orthogonal coordinate frame). Our proofs are independent cohomological derivations with an explicit wider abstract squarewise-rigid model allowing overlaps, and the all-genus characteristic-two residue criterion is the distinct extension. No novel resolution of the embedded low-genus cases is claimed. Unrestricted embedded genus at least three and unrestricted immersed genus at least two remain outside this theorem.
