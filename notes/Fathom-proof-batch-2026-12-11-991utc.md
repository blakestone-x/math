# Fathom proof batch 991 · The entire eleven-hull case is excluded

**Attribution correction (December 11, 2026).** Lien-Hung Su's [*Congruence Structures and Diagonal Inversion in Formal Generating Functions*](https://doi.org/10.5281/zenodo.23564835), November 18, 2026, already proves the corrected A396804 modulo-three cycle (Theorem 8.2 and Corollary 8.3) and the full modulo-five formula and exclusion (Theorem 8.5). The proofs in this packet are independent alternative derivations, not first solutions. Su's general-prime theorem covers classes 0, 1 and 2; the full-residue finite Hurwitz algebra and period bound for arbitrary primes and composition counts are not stated there. No claim of historical priority is made for that broader theorem.

**Theorem.** Under the pinned 17-point reductions, every 17-point planar set with exactly eleven strict convex-hull vertices has at least two distinct distances each occurring on at most seventeen unordered pairs.

[Batch 990](Fathom-proof-batch-2026-12-11-990utc.md) reduced eleven hull vertices to exactly six diameter pairs. The diameter graph is a forest, and no three-vertex cover is possible. A matching of four therefore requires at least eight endpoints; six edges in a forest with \(f\) nontrivial trees use \(6+f\) vertices. At eleven hull vertices, \(f\) is one of 2, 3, 4, 5. Each case is closed:

1. [Two trees](../Erdos-132-convex-lattice/n17-diameter-cover/h11-m6-f2-complete-991/theorem.md): the forced inactive chord and disjoint exact search cover every one of the 185 types. The last 21 lens types have 14,608 markings; all eight retry rows finish without a rank word.
2. [Three trees](../Erdos-132-convex-lattice/n17-diameter-cover/h11-m6-f3-complete-991/theorem.md): all 160 orbits and 115,451 markings are covered. All 82 exact retries finish without a rank word.
3. [Four trees](../Erdos-132-convex-lattice/n17-diameter-cover/h11-m6-four-trees-978/theorem.md) and [five trees](../Erdos-132-convex-lattice/n17-diameter-cover/h11-m6-five-trees-976/theorem.md) were closed in earlier batches.

## What remains at seventeen points

The pinned [hull-size coverage table](Fathom-erdos132-n17-frontier-991.md) leaves **exactly fifteen strict hull vertices** as the only possible hull size for a 17-point counterexample. At that hull size the open diameter counts are **four through seven**. The finite \(n=17\) theorem and the unrestricted conjecture are **not** claimed here.

## OEIS A396804: independent proofs of two known congruences

The [modulo-three proof](../A396804-hurwitz-periods-991/proof.md) proves Danial Asaria's corrected six-term block \([1,2,0,1,1,0]\) for every index, by identifying the coefficients modulo three with Cayley rooted-tree numbers. The separate [modulo-five theorem](../A396804-hurwitz-periods-991/mod5.md) proves that residue 3 never occurs, with explicit all-index formulas. More generally, every compositional fixed-point family of the form \(F=x\exp(F^{\circ d})\) has coefficients that, modulo any prime \(p\), are periodic from index \(p\) with period dividing \(p(p-1)\). The theorem is for factorial-normalized EGF coefficients. Paul Hanna's definition and conjectures, Asaria's finite verification, the old-cycle refutation, and the distinct prior mod-four proof are credited. Independent exact replays accompany both new results.
