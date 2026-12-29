# Lean verification: finite Möbius moments and first-hit identity

Twelve declarations compiled and independently imported, with 24 standard-only axiom reports, under Lean 4.30.0-rc1 and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No admissions or added axioms.

The checked statements prove the powerset interval complement and signed kernel, exact baseline lower moments, preservation under high-order perturbations, full joint present/absent probability moment identity, finite first-hit tail-sum and odd-order maximum-hit conversion. These are the literal finite algebraic core of the reduction.

Positivity of the constructed law, support-size bounds, optimal permutation and anchor arrangement, and NP-completeness remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled packages at the exact pins.
