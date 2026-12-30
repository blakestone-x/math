# Rank-one perturbation core in Lean

The finite-field rank-one pencil construction is verified in 22 declarations, including simultaneous invertibility of the perturbed affine pencils and generation of the full endomorphism algebra under the stated full-degree and dimension hypotheses. Scalar specialization, linearization and the universal-localization bridge are separate arguments in the paper.

[Proof](FoxRankOne.lean) · [Independent import check](CheckFox.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Source and import reports match, with only standard Lean axioms.
