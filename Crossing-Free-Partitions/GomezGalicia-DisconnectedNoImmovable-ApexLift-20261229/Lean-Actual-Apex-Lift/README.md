# Actual crossing-free apex-lift theorem in Lean

98 declarations / 196 reports passed an independent fresh pinned root replay: 182 standard-only, 14 axiom-free; no admissions, additional axioms, warnings or errors. Root SHA256 fd3853185010ff00b4c6733eea3a2812db52581948838fb955c05024b7b17f07.

[Exact theorem](Theorem.lean): given finite injective Euclidean points, k≥4, a legal isolated core partition with every class nonsingleton, and the source three-part graph connectivity theorem, adding k−3 independent-coordinate apices produces an actual Mathlib SimpleGraph of unordered legal partitions with an unreachable pair and every vertex adjacent to some vertex. Uses actual convexHull, relabel-aware graph quotient and moves, residual three-part lifts, separating linear functional and legal hooks. No extra witness assumptions. The prior source three-part connectivity and initial core existence theorems are inputs, not independently formalized in this folder. See [parent source-specific theorem](../manuscript.pdf).

Reproduce: `CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh` fresh pinned dependency sources and new object directory; [root replay](root-replay.log). All eight modules and independent importer included. Internal verification, not external peer review.
