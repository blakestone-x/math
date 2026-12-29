# Lean 4 algebraic core of the rational denominator flag theorem

The actual field-split multivariate local degree-loss theorem `FlagDenominator.local_flag_loss_of_factors` proves
`deg(firstCoeff Q) + c0 + c1 ≤ deg Q + 1 + eta`
under stated literal divisibility, linear-factors and nonzero-constant-term hypotheses. This develops actual coefficient fibers over arbitrary integral domains, multiplication by univariate factors, leading-coefficient divisibility with retained products, prime multiplicity and exact parallel-factor degrees. Full finite active-count telescope and flag bound are formalized. No assumption of multiplicative multivariate degree and no missing Mathlib module.

The geometric initial numerator-factor property, face support/multiplicity geometric arguments, positivity along actual face inward normals and identification of flags are separate prose; this is not end-to-end formalization of the polytope conjecture.

Run `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` on the pinned packages with build artifacts. Root independently built and reimported 23 theorems; all 46 axiom reports standard or fewer, no warnings, admissions or native_decide.
