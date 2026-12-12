# Math proof batch for review · 2026-12-08, 15 UTC

## An all-size rare-distance theorem for rational coordinates

[The binary norm-filtration proof](../Erdos-132-grid/rare-distance-binary-filtration.md) proves the first Erdős–Pach assertion for **every** rational-coordinate planar set of at least three points, with no convexity condition. At the two deepest occupied levels, the pair graphs give two distinct distance colors occurring at most half the point count and at most the point count, respectively. The proof also covers rational squared-distance spectra with Gram square class represented by squarefree D congruent to 1 or 2 modulo 4. This does not prove the unrestricted problem.

[Previous batch](https://github.com/blakestone-x/math/blob/23870df248f59a8f81463d8197f74a2d94b46956/notes/Fathom-proof-batch-2026-12-08-14utc.md): all repeated-distance collinear cases of the 17-point Erdős–Pach problem, exact odd-exponent effects in binary dyadic Franel rows, and Krizek's first low-exponent exclusions.

## Krizek's second divisor identity

- [Complete low-exponent exclusion](../A245212/low-exponents-10.md): no candidate with two distinct odd prime bases can have smaller-base exponent at most nine or larger-base exponent at most ten, without any bound on the other exponent in the statement.
- [Complete certificate to 512 odd divisors](../A245212/d512-certificate.md), followed by [the complete certificate to 1,024](../A245212/d1024-certificate.md). For exactly two distinct odd prime bases these bounds count divisors of the odd part, not the magnitude of the integer or the largest exponent. The certifier obtains the only possible last prime by exact arithmetic; the accelerated second run screens candidates via a rigorously rounded frozen gap. The full two-prime class has not been exhausted.

## Wiesner's exact block transfer in Lean

[The centered binomial block-transfer identities](../Franel-dyadic-transfer/binomial-block.md) are proved in Lean for all dyadic rows from the Pascal definition and all odd exponents. The alternating identity works for every rational-valued test function on integer coordinates. The infinite 2-adic filtration and contraction bounds are still mathematical proofs, not yet Lean theorems.

## Erdős–Pach: restrictions beyond the symmetric case

- [No small-distance cores](../Erdos-132-grid/rare-distance-core-exclusions.md): a 17-point counterexample cannot contain 14 points with at most seven distances, 13 with at most six, or 12 with at most five. The proof uses the classified cores in the December 6 Amit–Claude preprint and independently checks the relevant exact extensions. Vertex-cover and hull bounds follow; this does not resolve the existence of a counterexample.
- [Six-length configurations must lie on an explicit event curve](../Erdos-132-grid/six-line-off-event.md). The exact projection and clique caps eliminate all isolated possibilities away from the 676 event curves. Remaining isolated points on the curves are not classified.
