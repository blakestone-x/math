# Lean finite recurrence verification

Actual pinned Lean checks the six-rank adaptive and two-round capacity recurrence tables for both slot rules, with scaled integer exact arithmetic, enumeration completeness for ordered compositions, strict regret gaps, real interval-cover criterion and strict-width allocation criterion. In particular deterministic 1/3 < 1/2, randomized slot 3/16 < 1/4. Full module and separate importer each report 15 declarations, all standard Lean axioms or fewer.

Run `LEAN_DEPS=/absolute/path/to/packages LEAN_BIN=/absolute/path/to/lean ./build.sh` to compile and check pinned version/dependencies. This is formalized finite recurrence arithmetic and two structural criteria, not a formalization of the full adaptive game semantics, arbitrary-weight algorithm correctness, infinity cases, complexity, or continuity extension.
