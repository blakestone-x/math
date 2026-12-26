# Actual crosspolytope double-cover and sharp fixed-N bound in Lean

**Status:** Machine-checked for the exact propositions stated here. Author direct build, fresh module compilation and independent standalone importer passed on Lean 4.30.0-rc1 with pinned Mathlib and dependencies. All printed axioms are standard (propext, Classical.choice, Quot.sound); no sorry, admit or new axiom. External priority and peer review not established.

Actual finite closed L1 coordinate planks, full r-coverage, projection width, cost and strict disproof N>r≥2, literal octahedron 3/2. Exact finite-family lower bound from credited Ball one-cover statement, averaging and subfamily cover. All-body geometric classification and d≥N embedding remain prose.

[Actual Lean source](BezdekLitvakCore.lean) · [Independent importer audit](independent-import-audit.md) · [Build output](root-build.txt) · [Build script](build.sh) · [Source problem](https://arxiv.org/abs/1507.05115v2)

Use the exact dependency pins in build.sh. After preparing the official Mathlib cache, set PLANK_DEPS to the pinned package directory and LEAN_BIN to the matching Lean 4.30.0-rc1 executable, then run bash build.sh. It makes a fresh object directory and runs a separate Check.lean importer.
