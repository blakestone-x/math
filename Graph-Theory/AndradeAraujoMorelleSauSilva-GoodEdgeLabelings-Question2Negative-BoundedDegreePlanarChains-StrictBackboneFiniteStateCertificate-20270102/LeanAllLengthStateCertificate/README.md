# Good edge-labeling chains: exact all-length normalized state certificate

Immutable parent: https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question2Negative-BoundedDegreePlanarChains-StrictBackboneFiniteStateCertificate-20270102/proof.md.

The nine rows are exactly Table (10), with a compact bit representation (five tags per relative index; fixed slot origin -5). Each chronological bucket shifts indices down one, introduces missing endpoint singletons, rejects intersecting endpoint patterns, adds both endpoints to the union patterns, canonicalizes by ordinary structural insertion, and safely deletes bit slots at relative index at most -4. The explicitly listed source pattern masks in (13) are remapped into this representation.

The literal finite checks are definitional equalities proved by kernel reduction (`rfl`), including 30 active slots and 19 patterns, source prefix, full repeated normalized state, final seam, and all eight short instances. Theorem `GelChain.complete_good` proves `(complete M).isSome=true` for every positive integer M by the source prefix/full-bucket/seam argument; no finite upper bound on M is imposed.

Scope: this package proves all-length collision-free execution of the exact normalized state checker. The graph path equivalence and universal strict port lower bound are separate formalization components, and planarity/pathwidth are not asserted by this package.

Build with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Exact sources rebuilt in a fresh temporary directory, with identical source and fresh-import axiom reports. No native decision axioms.
