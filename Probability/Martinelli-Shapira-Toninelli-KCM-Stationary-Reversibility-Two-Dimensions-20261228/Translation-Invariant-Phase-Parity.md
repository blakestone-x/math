# A translation-invariant hard-core phase obstruction in one bootstrap fiber

This strengthens the same counterexample to Martinelli–Shapira–Toninelli arXiv:2510.20461v1 Conjecture 3 (https://arxiv.org/html/2510.20461v1, general classification) and Toninelli ICM2026 survey Conjecture 1.6 DOI 10.1137/25M180425X. These conjectures are not restricted to translation-invariant laws, but the following shows that even translation invariance does not restore a fixed-single-law-per-fiber classification. No new named problem count or claim of novel hard-core coexistence.

**Theorem.** There is a finite-range, translation-covariant monotone KCM on Z², at p=6/7, q=1/7, with two distinct translation-invariant reversible probability measures both supported on the all-vacant bootstrap fiber.

Take the singleton update family U={ {−2e1,2e1,−2e2,2e2} }, so x can flip iff all four step-two neighbors are vacant. Its interaction graph splits into the four disjoint cosets c+2Z² for c∈{0,1}². This is exactly a source update-family KCM; no connectedness assumption appears in the general conjecture. It is not being asserted that this example is irreducible in a stronger graph-connectivity sense. On each coset rescale by x=c+2y. The all-vacant BP fiber is the hard-core independent-set space on the corresponding nearest-neighbor Z² graph, and the KCM on that fiber is the hard-core heat bath with activity λ=p/q=6, as proved in the parent counterexample. Step-two edges give the same direct BP argument on all four components.

Classical square-lattice hard-core coexistence is directly supplied by Blanca–Chen–Galvin–Randall–Tetali, *Phase Coexistence for the Hard-Core Model on Z²*, CPC 2019, DOI 10.1017/S0963548318000238, Theorem 1.1, or their simpler analytic sufficient condition λ>(5+3√5)/2. We require two phases μ+, μ− that are preserved by translations of even parity and interchanged by translations of odd parity. Here is the standard monotone-boundary construction to make this symmetry explicit.

Write ζ_y=η_y when y1+y2 even, and ζ_y=1−η_y otherwise. Under hard-core heat bath the update probability of ζ_y=1 is increasing in all other ζ coordinates: at an even site it is p if all neighbors' ζ equal 1, and 0 otherwise; at an odd site it is 1 if any neighbor's ζ equals 1, and q otherwise. Thus shared uniform refresh coins preserve the coordinatewise ζ order. In finite boxes, all-1 and all-0 ζ exterior boundary conditions correspond to the two legal checkerboard patterns and give the maximal and minimal Gibbs boundary laws. Comparison follows by coupling dynamics with ordered boundaries: each finite hard-core heat bath is irreducible over its admissible interior patterns, since one may remove all particles then insert a target admissible set, and its Gibbs law is its unique stationary law. Therefore every arbitrary admissible boundary law is stochastically between the two extreme-boundary interior laws in ζ order.

Along increasing finite boxes, the maximal laws decrease in stochastic order on each fixed observation region and the minimal ones increase by the same comparison, applied after conditioning on the annulus. Their infinite-volume limits μ+, μ− exist by monotone cylinder probabilities, are Gibbs by passing finite-range conditional identities, and bound every Gibbs law in ζ order. Coexistence implies μ+≠μ− since otherwise all law probabilities (increasing cylinders and their linear combinations) coincide. The extremal upper/lower construction is independent of exhaustion, by comparison between nested boxes. Consequently translations preserving ζ order fix μ+ and μ−, whereas odd translations reverse ζ order and exchange them. This uses only the classical coexistence input and the given monotone heat-bath argument.

For a four-sign vector a=(a_c)_{c∈{0,1}²} with entries ±1, let μ_a be the product over the four cosets of μ_{a_c}, in each coset's integer coordinate y. Since the cosets are dynamically independent and these hard-core Gibbs laws are reversible on their cosets, μ_a is reversible for the full KCM (finite-volume detailed balance, then bounded-rate finite-range graphical limit). All μ_a have BP=all-vacant a.s. Let

    ν_+ = 1/8 sum_{a:prod_c a_c=+1} μ_a,
    ν_- = 1/8 sum_{a:prod_c a_c=−1} μ_a.

Both are reversible on that fiber by convexity.

Check translation invariance exactly. A translation by e1 sends c to c'=(c+e1) mod 2. Under the integer coordinates x=c+2y, the new y is y+(c+e1−c')/2, which is y+e1 when c1=1 and y otherwise. Consequently it permutes the four signs and negates exactly the two signs whose originating cosets have c1=1. Their product is unchanged. This action on sign vectors is a bijection, so each uniform mixture ν_± is invariant under e1. The analogous computation for e2 negates exactly two signs and gives its invariance. These unit translations generate all of Z².

The two laws differ. As signed measures on the four independent coordinate spaces,

    ν_+−ν_-=(1/8) tensor_{c∈{0,1}²}(μ+−μ−).

This is nonzero: choose a finite cylinder event E with μ+(E)≠μ−(E), possible since these laws differ. The product of its four coset copies has signed measure (1/8)(μ+(E)−μ−(E))^4>0. Hence we have distinct fully translation-invariant stationary laws in a single BP fiber. Their BP laws are both the same point mass. No fixed fiber-supported conditional family for the source product law can represent both, even granting arbitrary choice on the null fiber. The standard meaning of conditional family and null-fiber caveat are exactly as in the parent negative proof.

Priority scope: underlying hard-core phase theory and monotone checkerboard boundary comparison are classical. This is a short source-specific strengthening using phase-parity mixtures, not a new phase transition. Parent source gate including WRS source and broad phrase, live Diderot, TruReturing catalog, current ICM source and repo exact-ID search documented in parent; additional search terms for hard-core KCM, hypergraph Gibbs and stationarity found no prior exact phase-parity source answer. No assertion of first historical counterexample; independent cold review remains required.

Two independent mathematical/source audits passed; external review and historical priority remain provisional. [Geometry audit](Audit-Fiber-Classification-Geometry.md) · [Prior audit](Audit-Fiber-Classification-Prior.md).
