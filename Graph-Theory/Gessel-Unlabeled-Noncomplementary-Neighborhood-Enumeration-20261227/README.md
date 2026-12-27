# Exact enumeration of unlabeled graphs without complementary neighborhoods

**Status:** Two independent internal mathematical/source/code audits passed. Not externally peer reviewed or formally verified; priority is provisional.

The [theorem](paper.md) answers Ira Gessel's explicit unlabeled enumeration question from the [2022 ECA interview](https://ecajournal.haifa.ac.il/Volume2022/ECA2022_S3I8.pdf). It gives a finite signed-partition Möbius/cycle-index formula for the full edge-refined polynomial, and a 2^O(n log n) exact algorithm rather than enumerating all 2^(n choose 2) labeled graphs. It also handles related simultaneous no-equal/no-complementary neighborhood modes.

Unlabeled no-complementary counts for n=0 through 8 are 1, 1, 1, 3, 7, 24, 108, 788, 9930. The source labeled generating function and related earlier ordinary invariant partition methods are explicitly prior. [Audit A](audit-a.md), [Audit B](audit-b.md) independently replayed all 90 fixed edge-count histograms and additional nonfactorized invariant-poset Möbius checks. The precise bibliographic/notation editorial diff was checked; no proof changes. No OEIS submission or first labeled formula claim. Author-site lookup of current full publication list was unavailable, and source/sequence searches are not a comprehensive priority guarantee.

## Subsequent formal signed graph orbit component

The [actual signed-neighborhood fixed-graph orbit count in Lean](Formal-Signed-Orbits/README.md) passed an independent pinned replay of 31 declarations. It verifies the local quotient and cyclic parity count; the weighted Möbius/Burnside enumeration remains mathematical prose.
