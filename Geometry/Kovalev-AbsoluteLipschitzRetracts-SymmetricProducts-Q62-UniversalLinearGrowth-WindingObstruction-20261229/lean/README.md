# Lean verification: cyclic sampling and winding increment core

Eight declarations compiled and independently imported, with 16 standard-only axiom reports, on Lean 4.30.0-rc1 and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No admissions or added axioms.

The formalized statements establish integer shift congruence and cyclic reindexing for positive cyclic size, cyclic sampled-path matching and its bottleneck bound for a Lipschitz periodic path, commutative product phase periodicity, exact telescoping angle increment, and the cone coordinate estimate. These are the finite algebraic/metric ingredients of the winding argument.

Continuity of the symmetric product angular map, degree invariance/nullhomotopy, Auerbach/Hahn–Banach and the full retract lower bound remain independently audited mathematical prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled packages at the exact pins.
