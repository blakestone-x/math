# Actual finite IID stopping-event sampling bound in Lean

**Status:** four actual fresh Lean modules against nine pinned built dependencies and standalone importer; independent scope and exact object import. Standard axioms only in checked declarations.

For a finite group of order n≥36, m≥10n iid uniform ordered pairs with replacement and k=ceil(n/10), the exact fraction of query sequences failing the integrated reconstruction's StopConditions is at most 2^−n. Counts the true stopping event including repeated labels, not a surrogate. Does not discharge the separate uniform-hit VC event or establish the full probabilistic reconstruction theorem.

Run `bash build.sh` with Lean 4.30.0-rc1 and the nine pinned built package directories (BIST_SAMPLING_DEPS). Fresh local objects and standalone Check, not Mathlib bootstrap.

[Lean proof](BISTSampling.lean) · [Scope audit](scope-audit.md) · [Build](build.sh) · [Exact independent importer](independent-importer.md)
