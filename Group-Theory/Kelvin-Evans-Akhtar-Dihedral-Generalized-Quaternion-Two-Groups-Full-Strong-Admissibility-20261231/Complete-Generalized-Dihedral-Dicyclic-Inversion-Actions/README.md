# Complete classifications for finite generalized dihedral and generalized dicyclic groups

Let A be any finite abelian group, and let z have order dividing two. Form the group with index-two subgroup A, with the additional generator acting by inversion and squaring to z.

- **Generalized dihedral (z=0):** strongly admissible exactly when |A| is even and A is not C4.
- **Generalized dicyclic (z≠0):** strongly admissible exactly when the Sylow-two subgroup A2 has order at least four and A is not C4.

These classifications cover all abelian kernel structures, not merely cyclic kernels. They use the [ordinary dihedral](https://github.com/blakestone-x/math/commit/f84d88d33b70b442c8daddde6967b85102fbec5c) and [ordinary dicyclic](https://github.com/blakestone-x/math/commit/4e1dd10c8e8988c919893a52ba2cb1da4a2bf264) classifications, Evans's inversion-action normal lift and abelian criterion, a central-involution doubling lemma (also a twisted version), and two fixed order-72 witnesses.

## Reproduce

- [paper.tex](paper.tex): complete theorem, reductions, both extension lemmata, exact witness tables.
- Exact author checkers: both literal order-72 maps and order-144 untwisted/twisted doubles.
- Independent tuple checker: 864 permutation values and 3,732,480 associativity comparisons.
- Both classifications independently dual-audited PASS. External review and absolute priority remain unconfirmed; no Lean formalization.

Scope: inversion action with the given square; not arbitrary abelian-by-C2 groups or all finite groups.
