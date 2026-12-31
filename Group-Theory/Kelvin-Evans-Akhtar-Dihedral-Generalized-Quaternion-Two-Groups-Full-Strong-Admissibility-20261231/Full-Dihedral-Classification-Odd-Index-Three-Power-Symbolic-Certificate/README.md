# Complete classification of strongly admissible finite dihedral groups

**Theorem.** For the ordinary dihedral group of order at least four, a strong complete mapping exists exactly if the order is divisible by four and is not eight.

The last previously unresolved family after the preceding work has order 4m, with m odd and divisible by nine. The new construction handles D_(12k) for k ≡ 3 or 9 mod 24. Every positive power of three is in those two classes, and Evans's normal odd cyclic subgroup lift supplies the remaining coprime-six factor. This closes the ordinary dihedral classification.

The construction is explicit: two affine rotation-value swaps, fixed reflection low-coordinate repair paths, and literal two-bit-periodic words. A uniform affine range and cyclic-group-ring certificate proves the permutations for every parameter, not by finite extrapolation.

## Verification and reproduction

- [paper.tex](paper.tex): full proof and literal base high-bit tables.
- Author JavaScript checker: all eight uniform affine multiset identities, six lower cases, and direct literal-word replay through k=2000 (163 parameters).
- Independent BigInt affine-cone / cross-determinant / DSU checker: independently reconstructed symbolic identities and group-law verification.
- Two nonauthor internal audits PASS. External review and priority remain unconfirmed; no Lean formalization.

The earlier [coprime-three classification](https://github.com/blakestone-x/math/commit/e6bb68cf7169ed2a56f42d058d0c604c969e50f4) and [complete dicyclic and divisible-24 companion](https://github.com/blakestone-x/math/commit/4e1dd10c8e8988c919893a52ba2cb1da4a2bf264) are essential predecessor contributions. [Evans 2016](https://combinatorialpress.com/article/jcmcc/Volume%20098/vol-098-paper%2026.pdf), Lemma 1 and Theorems 10–12, is explicitly credited.

Scope: ordinary dihedral groups only, not arbitrary generalized dihedral groups or finite groups in general.
