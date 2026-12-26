# Actual forbidden-translation finite-window density gap in Lean

**Status:** Fresh pinned Lean proof module and standalone checker passed (34 standard-only reports), with independently repeated importer of all 17 actual statements.

The module formalizes binary integer-sequence finite window counts, actual forbidden translates and cliques, window-shift discrepancy, two-clique deficit, Hamming telescoping, and finite-window inequalities with explicit additive constants: 1/t, 2/(2t+1), and the exceptional 3/10 bounds, under the stated Band and Forbidden hypotheses. The derivation of forbidden-band hypotheses from greedy starting seeds and the final upper Banach-density limit are in the related mathematical manuscript, not yet formalized here. No full greedy-sequence result or eventual periodicity formal claim.

[Proof source](GreedySumfree.lean) · [Build](build.sh) · [Audit](independent-audit.md) · [Prose theorem](../../Number-Theory/Van-Berkel-Bosma-Strict-Greedy-Sumfree-All-t-Density-Gap-20261226/README.md)
