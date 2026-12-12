# Fathom proof batch 1213 (2026-12-12 UTC)

[Sharper circle and sparse-anchor input bounds](../Erdos-132-convex-lattice/effective-anchor104-1213/theorem.md).
Keeping the incidence denominator and using only two target rings gives a no-heavy-circle threshold of max(128K, 2^64 q^8). Grouping the domains of rich isometries by rotation center gives a sparse-anchor threshold of max(128K, 2^864 b^48 q^104) for B<=10b. These are reusable quantitative bounds, not an all-sizes conjecture proof.

Independent review checked the incidence scaling, unordered length count, weighted rotation domains, and threshold arithmetic. The pinned dependencies remain Mehta's classical geometry as formalized at the cited commit; these strengthenings are not themselves formalized. The included rational/integer verifier reproduces the receipt.
