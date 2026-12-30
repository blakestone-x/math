# Exact capacity, counting and Gaussian-integer reduction in Lean

The module proves two-state conservation in the actual indexed capacity-two chain (`cap_flow_exact`), the exact unit-flow–BID-world bijection with target occupancy for arbitrary finite arc and vertex types (`constrainedWorldEquiv`), Gaussian evaluation of multivariate polynomial coefficients and balanced-radix decoding (`exact_gaussian_radix`, under the stated coefficient bound), and exact binary path-gadget walk counts (`actual_finite_prefix_count`). The polynomial coefficient-bound estimate, source flow-to-path decomposition and width, planarity and complexity arguments remain in the parent manuscript.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
