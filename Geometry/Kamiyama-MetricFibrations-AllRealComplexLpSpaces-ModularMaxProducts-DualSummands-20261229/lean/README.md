# Lean verification: scalar fibre metric and approximate-median composition

Fifteen declarations compiled and independently imported on pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 30 axiom reports use only standard Lean axioms; no admissions or added axioms.

The verified statements establish the scalar-fibre lifted distance metric under the norm-defect criterion and its converse, projection/fibre identities, exact associative transport iff additivity and gauge equivalence. For arbitrary dependent metric fibres with invertible isometric transports satisfying the source defect condition, approximate medians force exact triple composition. The three-ball median-radius estimate and Chebyshev/cubic transverse quadratic bound are also formalized.

The original transport construction, products/dense unions, Hessian differentiation, real ℓp classification and dual support-function criterion remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and package libraries at the exact pins.
