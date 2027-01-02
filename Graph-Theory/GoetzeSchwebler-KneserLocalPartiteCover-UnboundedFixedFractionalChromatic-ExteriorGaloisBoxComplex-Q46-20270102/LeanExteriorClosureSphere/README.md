# Exact finite exterior/closure and sphere-map mechanism
Source: [Q46 manuscript](https://github.com/blakestone-x/math/blob/4b3a09d47f0eb35b00267c728f5952ddf788a7e1/Graph-Theory/GoetzeSchwebler-KneserLocalPartiteCover-UnboundedFixedFractionalChromatic-ExteriorGaloisBoxComplex-Q46-20270102/proof.md).
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the pinned Mathlib cache and dependencies available.

The module proves the skew uniform and bounded set-pair inequality by actual exterior power and Vandermonde pairing, including disjoint fresh padding, then the conflict-word Galois closure height bound, biclique chain bound, and exact graph homomorphism characterization of arbitrary local partite covers. For the raw biclique poset of the conflict-word graph it constructs explicit continuous antipodal maps from its barycentric chain-weight realization to the sup-norm unit sphere and, by radial normalization, the Euclidean unit sphere in dimension 2*choose(r*k,k)+1. The finite closure, rank, and antipodal arguments are all proved, not assumed.

Main declarations: `KneserLocal.skew_bounded`, `KneserLocal.closed_chain_bound_any`, `KneserLocal.biclique_chain_bound`, `KneserLocal.cover_hom_iff`, `KneserLocal.wordEuclideanMap_continuous`, `KneserLocal.wordEuclideanMap_antipodal`.

Scope: the Kneser source sphere construction, geometric subdivision homeomorphism from the polytopal biclique realization, Borsuk–Ulam and the final dimension inequality are not part of this Lean module. The proof checks the entire finite obstruction and an actual continuous equivariant upper map, rather than a numerical example of the set-pair bound.
