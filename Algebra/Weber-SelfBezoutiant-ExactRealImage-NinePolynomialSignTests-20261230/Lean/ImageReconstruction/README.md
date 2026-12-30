# Finite self-Bézoutiant reconstruction in Lean

The 31 declarations verify the literal finite coefficient reconstruction criterion for a symmetric supported self-Bézoutiant in exact degree n. This includes the homogeneous gradient lift, rank-two skew/Pfaffian reconstruction, Gram-scaled kernel plane, positive wedge orientation, and combining independent leading-coefficient and positivity witnesses with square-root normalization.

The characteristic-polynomial reduction to nine sign tests, dimension bound for the constraint space, inertia/root-count argument and complete fiber classification remain prose. The theorem `exact_supported_image` uses all-index Pfaffian vanishing.

[Proof](Weber.lean) · [Independent import check](CheckWeber.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 31 source and import axiom reports match with standard Lean axioms only.
