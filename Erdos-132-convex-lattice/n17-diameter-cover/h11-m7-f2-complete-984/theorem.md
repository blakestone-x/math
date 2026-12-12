# Eleven hull vertices, seven diameters: entire two-tree case excluded

Under the n=17 Erdős–Pach counterexample hypotheses and the established hull/circle/no-three-cover inputs, no configuration has eleven strict hull sites, exactly seven diameter pairs, and exactly two nontrivial diameter-tree components.

All 420 admissible dihedral diameter orbits are covered, partitioned by raw orbit index modulo eight. The independent unseeded Python census gives 126,701 eligible second-distance hull markings. All 42,314 terminal masks are exhausted: 42,228 direct, and 86 complete retries. Every retry has zero full rank labels, so no residual Gram argument is needed for this sector. Direct terminal visits are 98,661,064; the direct bound 8192 is merely a handoff to exact larger retries, never an exclusion.

The mathematical reduction and geometric propagation rules are exactly those of published batch977's scope.md and engines. Six nonextreme sites each have at most two second-distance neighbors; hence at least six second-distance hull pairs. The proof uses all ten top-rank gap chambers and all otherwise eligible masks; it does not impose an additional cap learned from another hull case.

With the previously published three-tree and four-tree exclusions, any remaining h11,m7 counterexample must have its diameter edges in one connected nontrivial tree. Isolated hull vertices are permitted. The one-tree sector, other hull cases, and the full n=17 conjecture are not asserted solved.

Replay: python3 verify-all.py, or python3 verify-all.py --accelerated. The pure and native paths are supplied; production used native. This is not a claim that every search node has already been independently duplicated. Source and all raw/retry receipts are included, with independent-shard enumeration and exact pending-row equality checks.

Dependency pins and the original partial-sector derivation are retained verbatim in foundation977.md. Its old250-orbit counts describe the historical baseline only, not the present whole-sector denominator.
