# Strong complete mappings: all dihedral/dicyclic orders divisible by 24

**Theorem.** For every positive integer k, both D_(24k) and Dic_(24k) have strong complete mappings.

Combined with the preceding result for orders coprime to three, this gives:

- **Complete dicyclic classification:** strong admissibility exactly for orders divisible by eight, excluding order eight.
- **Dihedral groups:** all orders divisible by eight are strongly admissible except D8. The remaining dihedral orders 4 mod 8 containing higher powers of three are not settled by this result.

The construction uses a fixed twelve-block reflection product-label permutation, a six-endpoint cycle, and three periodic bit families. For k=K+4n, K in {24,25,26,27}, a finite exact affine certificate proves the result for every n>=0. The cases k<24 have explicit finite witnesses. This is not extrapolation from finite examples.

## Reproduction

- `manuscript.tex`: construction, group-law proof and symbolic group-ring certificate, including the four literal base tables.
- Author exact JavaScript checker: fixed data, 24 symbolic identities, direct permutation verification in both group laws through k=300.
- Independent BigInt checker: separate affine endpoint invariants and direct swaps.

Internal independent audits: two PASS. External review and originality confirmation remain pending. No Lean formalization. See VERIFICATION.md for exact scope and evidence.

Prior source: [Evans 2016, Theorems 10–12 and Lemma 1](https://combinatorialpress.com/article/jcmcc/Volume%20098/vol-098-paper%2026.pdf); earlier coprime-three classification in the canonical repository.
