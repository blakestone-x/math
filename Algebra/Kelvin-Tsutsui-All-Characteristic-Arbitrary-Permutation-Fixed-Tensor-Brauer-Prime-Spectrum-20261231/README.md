# Prime spectra of permutation-fixed tensor algebras in arbitrary characteristic

**Results.** Starting from Tsutsui's hypotheses on a nearly simple, centrally closed augmented algebra A with torsion-free generator, we classify all ideals of every finite tensor power fixed by an arbitrary permutation group G, in every characteristic.

- The fixed ring is prime; its least nonzero ideal is the full trace of the tensor heart, even in modular characteristic.
- In the nonmodular case ideals are exactly upward families of subset orbits.
- In modular characteristic every prime is an explicit augmentation-restriction kernel after a Brauer quotient. The prime inclusion poset is determined by finite decorated partitions; every ideal is an intersection of these primes, and products equal intersections.
- For the full symmetric group in characteristic p, the prime poset has a closed p-ary partition formula: primes are indexed by finite vectors `k_a >= 0` with `sum k_a p^a <= n`, ordered by reverse cumulative low-weight dominance. The number of primes is the cumulative count of p-ary partitions.
- The fixed algebra is fully prime exactly when the group order is invertible and the permutation group is set-transitive.

**Why it matters.** [Tsutsui, arXiv:2612.47815v1](https://arxiv.org/html/2612.47815v1) classifies the full symmetric invariant lattice when n! is invertible. The result here combines trace hearts, relative traces and normalizer Brauer layers to give every finite permutation group and arbitrary modular characteristic.

**Verification:** independent internal analytical audits, plus exact combinatorial censuses (see VERIFICATION.md and the runnable checkers). No external acceptance or Lean formalization. The assumptions on A are essential to the statement; we do not claim this classification for arbitrary coefficient rings.

[Compiled manuscript (PDF)](paper.pdf)
