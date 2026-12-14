# Exact rank-5/6 examples with short diameter forests and full cosine coverage

The following example isolates a limitation of using just the sparse affine core, rational squared-distance rank, diameter forest, and finite angular energy. It is not a candidate counterexample to Erdős–Pach #132.

Fix p ∈ {11,13}, let b0=(p−1)/2, and write ζ=exp(2πi/p). Choose h ∈ {7,8}. Take outer sites A={ζ^(jb0): 0≤j<h}. Pick any missing root ζ^b. Take m≥3 distinct rational numbers c_i in (0,1/4], and let X={c_i ζ^b: 1≤i≤m}. Our configuration is P=A∪X; in particular n=h+m can be 19 or 21. It has:

1. Actual diameter graph exactly P_h together with m isolated vertices.
2. Squared-distance rational rank ℓ=(p−1)/2, equal to 5 or 6.
3. Short affine core S_k=X for every k≥3.
4. Full angular compatibility with subspace dimension ℓ, and no choice of smaller-dimensional subspace per directed segment gives full angular compatibility.
5. An exact formula for the distinct-distance count, showing these examples are well outside the nine-/ten-slot conditions.

## Geometry

The diameter graph of the regular p-gon is the step-b0 cycle: the largest chord joins exactly roots with offset ±b0. Its length D=2cos(π/(2p)) exceeds 3/2, since π/(2p)<π/6, so D>√3. The chosen outer sites are a proper consecutive block in that cycle; since h≤p−2 it induces exactly the path P_h. Every mixed distance is ≤5/4 and every inner-inner distance is ≤1/4. Thus no added edge changes the diameter graph.

## Distance rank

All points are in K=Q(ζ) and all squared norms of displacements are in its real subfield K⁺=Q(ζ+ζ⁻¹), whose degree is ℓ. For each nonzero offset j mod p, the sets of root exponents for A and for A shifted by j have sizes h>p/2, so they intersect. Thus every regular p-gon chord length occurs on A. With s_j=2−ζ^j−ζ⁻ʲ for 1≤j≤ℓ, consider a rational relation Σ a_j s_j=0. The polynomial evaluated at ζ is of degree at most p−1 and has coefficient 2Σ a_j at exponent 0 and −a_j at both j and p−j. It must be a rational scalar c times Φ_p=1+T+⋯+T^(p−1). Hence each a_j=−c and 2Σ a_j=−2ℓc=c, which forces c=0. The squared-distance rank is therefore ℓ.

## Exact count of squared-distance labels

Write v_j=ζ^j+ζ^(−j) for 1≤j≤ℓ. The only rational relation, up to scalar, among 1,v_1,…,v_ℓ is 1+Σv_j=0: the associated polynomial has degree ≤p−1 and must be a scalar multiple of Φ_p. In particular a relation omitting any one v_j must have all coefficients zero.

Let J be the number of distinct sign classes of a−b mod p as ζ^a ranges over A. These offsets are nonzero because the chosen ray uses a missing root. Hence J≥ceil(|A|/2). Each outer label is 2−v_j, while a mixed label is 1+c_i²−c_i v_j with j in these J classes. For any two such mixed candidates, compare coefficients in 1,v_1,…,v_ℓ. A collision would give a relation involving at most two v_j, so the coefficients vanish individually. This forces the same j, and their coefficients then force the same c_i. A mixed label similarly cannot equal an outer label, since c_i<1, and neither label type is rational by the same omitted-coordinate argument. The inner labels are rational and distinct precisely according to the set of numbers (c_i−c_j)² for i<j. It follows that
    d = ℓ + mJ + |{(c_i−c_j)² : i<j}| ≥ ℓ + m ceil(|A|/2) + m−1.
The last term's lower bound is attained by equally spaced rational radii. In particular d≥19 already for m≥3 and |A|≥7; this is not a nine-/ten-slot example.

## Exact rational affine core

The h outer roots and the one missing root ζ^b are rationally linearly independent. A vanishing linear combination would give a polynomial of degree at most p−1 unsupported at at least one root exponent, which cannot be a nonzero multiple of Φ_p. In any rational affine dependence of P, the vector-coordinate relation is a combination of just these h+1 roots. Therefore the coefficient of every outer site is zero. Every three distinct sites of X form a rational affine circuit, because their ray coordinates are distinct rational numbers and the augmented vectors have rational rank 2. Thus the entire short affine core is exactly X for every k≥3. The outside angular incidence and graph witness of batch 3009 accordingly retain the actual outer diameter path, not an artificial projection.

## Full and exact-width angular coverage

The relative cosine for any equal-length displacement pair v,w is (v·w)/λ. Both its numerator, by polarization, and its denominator λ lie in K⁺, so all relative cosines belong to the Q-space K⁺, dimension ℓ. This yields full coverage even by a single common space.

For exactness, write the forward diameter displacements v_j=ζ^(jb0)(ζ^b0−1), j=0,…,h−2. The row v_0 has actual cosines 1 and cos(2πjb0/p) for j=1,…,ℓ−1, because ℓ−1≤h−2. These are ℓ rationally independent numbers. The nonzero residues jb0 are distinct up to sign for j=1,…,ℓ−1. In a rational relation among 1 and the cosines, after writing cosines as (ζ^a+ζ⁻ᵃ)/2, the polynomial of degree at most p−1 is unsupported at one nonzero opposite pair, so cannot be a nonzero multiple of Φ_p. This proves that any full-coverage per-segment palette has dimension at least ℓ in that row.

## Optional second nontrivial diameter component

The same construction can add a component P2 while retaining the first P_h: include the two additional roots ζ^(jb0) with indices j=h+1,h+2 in the step-cycle index. Leave j=h and j=h+3,…,p−1 unselected; assume h+2≤p−2 to leave at least two gaps. This works for (p,h)=(11,7),(13,7),(13,8). There remain enough unselected roots to choose a ray and have at least one exponent absent even after inserting its root; all independence and rank arguments are unchanged. The first component and its end row are still present, so the effective width is still exactly ℓ. With m≥3 the diameter graph is precisely P_h plus P2 and m isolates.

## Consequence and limitation

Rational squared-distance rank 5 or 6, an actual diameter forest consisting of P7 or P8 and isolates, full angular compatibility even with a common space of the minimal possible width in the above example, and deletion of the entire short affine core do not together force nonexistence. Any exclusion of the corresponding #132 residual configurations has to use further restrictions, such as the cap d≤9 or 10, multiplicity/rarity, or a provably smaller effective common-response span. This does not show that such a cap or another specific restriction suffices.

A complementary direct obstruction explains the rank thresholds. In a noncollinear planar set, choose any two nonparallel actual displacement vectors. Taking their two dot products maps the rational displacement span injectively into V×V for V=span_Q Λ, by polarization. Hence affine displacement rank is at most 2ℓ (and in the collinear case use a single nonzero projection, giving at most ℓ). An actual diameter forest of h_e edges has incidence rank h_e. Its incidence-to-displacement map would therefore have kernel dimension at least max(0,h_e−2ℓ), but this lower bound is zero for P7/P8 at ℓ=5/6. An obstruction below this threshold must exploit more than this generic rank comparison.
