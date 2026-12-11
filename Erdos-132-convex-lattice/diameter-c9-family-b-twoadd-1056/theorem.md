# C9 families343/344 have at most one added point

**Theorem.** A planar set with at most eight positive distances containing a strictly convex nine-point core of either canonical C9 rank family343 or344 has at most ten points. The added point, if any, need not be extreme or have diameter contact. No assertion of attainability of ten is made.

This strengthens the published whole-family upper bound of twelve. It is population-free and includes every exceptional real parameter, not merely generic parameter values.

## Explicit inherited classification and candidate completeness

The C9 classification is pinned at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. The whole-family parametrization, complete rational candidate enumeration, and two independently formulated exact filters are the family-B packet1013 at9cfbbb087823f2a8e56d383f288c1a25af310dfa, `Erdos-132-convex-lattice/n18-eight-c9-family-b-1013/theorem.md` (the local original is headed “Exact global saturation of C9 families343 and344”). These precise intermediate results, rather than that packet's final eighteen-point application, are the population-free dependencies here.

In coordinates(a,b/√3), set u0=1+t−t²/2 and take core points(1,u0),(1,−u0),(−t/2,−3t/2), followed by their rotations R(a,b)=(-(a+b)/2,(3a−b)/2) and R². The seven core squared-length polynomials are the same unordered palette for both words; ranks4/5 are interchanged. Every admissible core has seven distinct positive palette values.

The complete extension generator uses five fixed cocircular anchors. Three old distances determine an added point by exact linear subtraction and an original radius equation; otherwise at least three distances equal the single allowed new value, giving the common circle center. All ten anchor triples and7³ old assignments are covered, retaining consistency polynomials and eliminating only exact duplicate rational formulas with the same constraint. The generator produces2948 rows. Every admissible parameter has nonzero original anchor determinants, so rational cancellation does not lose an allowed point.

The published filters leave no generic rows and exactly six exceptional candidate rows0,115,229,396,1138,2360, on nine pairwise coprime irreducible parameter factors. We include the unchanged generator, rank words, and filtered receipt. The new verifier regenerates all2948 candidate rows. It does not rerun the two polynomial filters; their complete coverage and retained factors are explicit immutable dependencies above.

## Exact parameter incidence and origin

Eight of the nine irreducible factors support row0, the origin. On factor t²−4t−4, row115 is also listed, but reduces to the same origin modulo that factor. On factor t⁴−4t³−36t²+8t+16, row229 likewise reduces to the same origin. Thus all eight factors allow at most one distinct added coordinate, not two or three. Coordinate coincidence is checked exactly after inverting candidate denominators in the corresponding number field.

The ninth factor is

    g(t)=t⁴−16t³+24t²+32t−32.

Only rows396,1138,2360 occur on g. In particular the origin is NOT simultaneously admissible: g is relatively prime to every one of the eight factors supporting row0, so no root can satisfy both. The verifier checks all nine irreducibilities and all36 pairwise gcds, as well as the complete factor-to-row incidence. No origin-plus-noncenter pair is omitted.

## The three simultaneous candidates cannot coexist

Modulo g, put a=t³/12−t²+8/3. The three candidate coordinates are (a,0),(-a/2,3a/2),(-a/2,-3a/2). They are rotational copies. Each candidate individually has exactly one new squared distance to the core:

    U=t³/2−4t²+2t+12.

Every mutual squared distance between distinct candidates is

    W=2t³−6t²+16.

In Q[t]/(g), U and W are nonzero, are different from each other, and neither equals any of the seven old palette elements. All these assertions are verified by exact polynomial remainders. Every one of the three unordered pairs therefore creates at least nine positive distances and is impossible.

Because g is irreducible, equality in the number field is equivalent to equality under any of its real embeddings: a nonzero field difference cannot vanish in an embedding. The checks consequently cover every real root without root-selection or numerical sign filtering. At a genuine real geometric configuration, nonzero squared lengths are positive automatically. The reasoning does not require extra diameter or hull tests, since the palette obstruction is stronger.

At a parameter outside all nine factors no new point is possible. At one of the first eight factors only the origin is possible. At a root of g at most one of the three candidates is possible. This proves the bound of ten.

## Replay and scope

Run `python3 verify.py`, requiring Python3 and SymPy. It regenerates the complete2948 candidates in a temporary directory, checks the exact nine-factor incidence and all denominator inversions, merges coincident coordinates, and verifies all three pair obstructions modulo g. No floating-point arithmetic or finite-field specialization is used. The full core classification and polynomial-filter completeness remain the explicit published dependencies.

This is a reusable population-free component, not a new full Erdős132 result. In an h12 unique-diameter application, deleting an endpoint leaves eleven strict hull sites with at most eight distances; if nine form either B-family core, the theorem excludes the two remaining sites regardless of contact. No additional exact h12 masks are claimed here without resolving every other possible core family. Classical exact proof, not Lean formalization.
