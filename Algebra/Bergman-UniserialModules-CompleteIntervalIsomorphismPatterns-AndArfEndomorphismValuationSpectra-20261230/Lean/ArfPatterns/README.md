# Lean core: finite Arf spectrum classification

This module formalizes the complete **finite combinatorial equivalence** used in the [uniserial-module paper](../../README.md). It proves the bounded path characterization by explicit shortest-walk compression, and that truncated Arf spectra are exactly the endpoint relations of aligned hereditary interval patterns.

Key actual declarations: `BergmanArf.endpoint_path_iff`, `BergmanArf.all_truncated_arf_patterns`. The module-theoretic realization, Hom basis, and passage from modules to interval patterns remain in the mathematical manuscript.

Run with Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a):

```sh
LEAN_BIN=/path/to/lean bash build.sh
```

No Mathlib dependency. The source and separate importer compiled cleanly; 20 declarations and 40 matching axiom reports, with only standard Lean axioms. See [root build log](root-build.log).
