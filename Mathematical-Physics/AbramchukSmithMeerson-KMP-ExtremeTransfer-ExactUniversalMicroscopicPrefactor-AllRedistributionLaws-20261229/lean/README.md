# Lean verification: renewal placement, slack and factorial estimates

Verified 13 declarations under pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The proof module and separate importer compiled; all 26 axiom reports contain only standard Lean axioms. No admissions or added axioms.

The checked mathematics includes the generic path-step span and slack bound, factorial growth, the binomial placement ratio, exact marked-slot product identity and uniform finite product-defect inequality. These are key arithmetic lemmas for the microscopic renewal proof.

The stochastic path decomposition, placement bijection, transition law, series estimates and complete asymptotic theorem remain independently audited prose, not a full Lean proof.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and dependency libraries at the exact commits specified by the script.
