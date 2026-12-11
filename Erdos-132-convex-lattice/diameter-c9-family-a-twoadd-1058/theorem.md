# Continuous C9 families134/293 have at most one added point

**Theorem.** Any planar set with at most eight positive distances containing a strictly convex nine-point core in canonical family134 or293 has at most ten points. Additional points need not be extreme or have diameter contact. No attainability claim is made.

## Inherited complete models and candidates

The ordered C9 classification1007 is pinned at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. The whole-family parametrization and exhaustive point-extension calculations are familyA1013 at9cfbbb087823f2a8e56d383f288c1a25af310dfa, `Erdos-132-convex-lattice/n18-eight-c9-family-a-1013/theorem.md`, and the independently replayed pointwise1048 package at1c9340858527c3d15c9c8a2d1de58de63e747f33, `../n19-nine-h13-m1-complete-1048/theorem.md`. The included `familyA.py` and `wordsA.json` are unchanged1048 sources.

In coordinates(a,b/√3), put E=2−u, d=2−u−u², s=uE. Start from(E,d),(s,0),(E,−d), followed by the120° rotations R(a,b)=(-(a+b)/2,(3a−b)/2) and R². Both canonical words have seven distinct positive squared lengths. The six sites0,2,3,5,6,8 are cocircular. Every actual admissible model has E≠0.

The exact enumeration uses five of these circle anchors. An added point has three old anchor distances, or three equal distances to the single new value, the latter forcing the circle center. All ten noncollinear triples and7³ old assignments are covered. The3430 old-distance trials split into130 known identities,654 initial exclusions,2640 later exclusions, and six residual rows. There are no generic noncenter candidates. The six residuals all require

    g(u)=u⁴+8u³−48u²+32u+16=0.

The source strips only forbidden denominator/old-palette degeneracies or points coinciding with core sites or the origin. Thus away from g only the origin can be added. These completeness assertions are inherited and also available for a fresh full replay below.

## Simultaneous exceptional candidates

The six rows correspond to anchor triples and zero-based old-rank assignments:

    (0,2,5):(4,4,0), (0,2,6):(4,4,0), (0,3,5):(0,4,4),
    (0,5,6):(4,0,0), (2,3,6):(0,0,4), (2,5,6):(4,0,0).

Reconstructing their exact linear solves and reducing modulo the irreducible g gives only three distinct points: (a,0),(-a/2,3a/2),(-a/2,-3a/2), where

    a=−u³/6−u²+2u−4/3.

Each point has precisely one squared core distance outside the seven old values:

    U=44u²−40u−16.

Each mutual squared distance between two of the three points is

    W=−16u³+120u²−96u−32.

Exact polynomial remainder arithmetic verifies U≠W, both nonzero, and neither in the old palette. Thus every pair forces at least nine positive distances and cannot coexist.

The origin is not admissible at a root of g: its core distances introduce exactly two distinct new squared values,

    −2u³+16u²−16u,  −12u³+52u²−32u−16.

Both are verified outside the old palette. Hence no origin-plus-exceptional pair is missed. Away from g at most the origin is possible; on g at most one of the three exceptional points is possible. The ten-point bound follows.

Irreducibility and denominator invertibility are checked exactly. Nonzero field differences stay nonzero under every real embedding, so no numerical root selection is needed. At genuine real configurations nonzero squared lengths are positive. No additional hull or diameter tests are required.

## Replay and limits

`python3 verify.py` reconstructs all six rational candidate solves directly from their anchor/radius assignments, checks their original equations modulo g, and verifies every coordinate coincidence, all three pair obstructions and the origin exclusion. Python3 and SymPy are required; no floating arithmetic is used.

`python3 verify.py --full` additionally reruns all3430 assignments in the unchanged1048 source and compares the complete residual list and quartic to the six rows above. Both commands produce the same short result; their saved receipts are provided. Core-classification and parametrization derivations remain explicit published dependencies.

This population-free saturation theorem is a classical exact proof, not Lean formalization, and does not by itself close any entire n19 hull sector.
