# LatinArcUnion — exact finite directed-arc union and cycle excess

This companion extends the previously frozen LatinDifference module and is the finite combinatorial mechanism of the Huh scalar-entry Cayley-table theorem, §§2.4–2.5. It does not formalize stochastic sampling, Poisson limits, homomorphism stability, or the small-support cutoff.

For any finite family F of actual simultaneous label permutations, it defines V as the union of the moved supports, E as the set of distinct actual directed arcs a→σ(a) with σ(a)≠a, and D as the union of the actual finite symmetric differences between a Latin tensor P and each relabeling. With v=|V|, e=|E|, n=|Q|, the kernel verifies the actual bounds:
```
3*(v+e)*n ≤ D.card + 6*v^2 + 6*e*v
D.card ≤ 3*(v+e)*n + 3*(F.card+1)*v^2
```
These prove the manuscript's exact leading coefficient of the difference-union count and explicit O(1) errors for fixed incidence size and list length. The theorem is specialized to actual group multiplication in `group_union_difference_bounds`. No assumption of disjointness of the permutation supports is needed for these inequalities.

The formal argument defines the source fibers by fixing one coordinate and one label, excluding every other support label, proves their n−2v to n bounds from exact rectangle fiber counts, and maps them by the actual coordinatewise transposition for each ordered arc. For any coordinate/ordered-arc pair, image triples are negative in the original Latin tensor. The blocks for distinct coordinates or arcs are pairwise disjoint via exact Latin pair projection injectivity, including different sources that have the same target label. Their union has the exact sum of block cardinalities. All the source's exactly-one positives and all the arc blocks belong to D. Conversely every element of D belongs to these positive/negative classes or to the union of the sets of positive triples with at least two V coordinates in P or some relabeled P. The latter finite sets have size ≤3v² each, and relabeling preserves the actual Latin property. This is a direct finite union covering proof, not an asymptotic proxy.

The module also proves that the source projection E→V is surjective, so e≥v. If the family supports are pairwise disjoint e=v. For two distinct permutations in the family that have intersecting moved supports and each a single nontrivial orbit on its moved support, e≥v+1: equality would force unique outgoing arcs, agreement of iterates from the common moved label, identical moved supports, and equality of the two permutations. The condition `SingleOrbit` is the direct finite orbit-reachability characterization of a nontrivial single-cycle permutation on its support, with the identity case irrelevant under the overlapping-moved-label premise. These results are the exact finite overlap penalty underlying the manuscript's mixed factorial moment proof. The asymptotic Poisson proof itself remains prose, as does the bounded-support union-vs-composition error estimate.

## Reproduction
Use unchanged LatinDifference.lean (16776 bytes; SHA256 85995ab2434c50ced8669576f510f7e17533c2ed78351259a167fd56a31c2432) and the new LatinArcUnion.lean, integrated Check.lean and build.sh. The wrapper checks Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and each exact dependency git pin, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. With compatible prebuilt dependencies:
```sh
LEAN_BIN=lean LATINDIFF_DEPS=/path/to/pinned/.lake/packages bash build.sh
```
Fresh author replay compiled both modules and standalone importer in a new object directory, EXIT0. 69 distinct declarations (25 base +44 companion), 138 axiom reports (62 full standard,5 propext/Quot.sound,2 propext), no warnings/errors/admissions/custom axioms or native_decide. Exact source hashes:
* LatinArcUnion.lean 33033 bytes, SHA256 324a1f4834d95f010dff4a0270d61394d21eb0000b52ef95f4abd655d57c335c.
* Check.lean 6377 bytes, SHA256 d5ae821e3759c5732bf1f8f368764b4159e23aae63ad4eb6181cdc0066eaa920.
* build.sh 1654 bytes, SHA256 bcafada2edbcfbc8c682b7ac6a5f9c638e999d9259afd4ca9eaf6e825340ac0a.
* Author log SHA256 44ffecbf13e92a36ab61b9276c43b45686bbbf92fdb12ee3b90be0e187766349.
Independent director separately compiled exact two proof modules plus importer: 25+44 proof declaration reports and 69 importer reports, total 138 standard/fewer axiom sets, no warnings/errors/admissions, source SHA256 matched. Not public CI certification.
