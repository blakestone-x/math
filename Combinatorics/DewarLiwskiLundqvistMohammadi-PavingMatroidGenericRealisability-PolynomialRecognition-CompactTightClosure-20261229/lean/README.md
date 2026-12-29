# Lean verification: exact compact tight closure

Sixteen declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 32 axiom reports standard only. No admissions or added axioms.

Verified finite coverage-slack submodularity, tight union/intersection, maximal tight existence and uniqueness, distinct support overlap, insertion violation and exact closure membership, unique compact blocks, and the binomial cardinality formula for the compact closure without duplicate d-sets.

Generic Hall/kernel identification, linear-matroid realization, the actual min-cut algorithm and its complexity, compressed hyperplane stars and weighted incidence criterion remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled packages at the exact pins.
