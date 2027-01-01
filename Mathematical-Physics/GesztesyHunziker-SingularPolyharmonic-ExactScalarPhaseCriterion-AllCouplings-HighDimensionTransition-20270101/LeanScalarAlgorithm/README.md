# Singular polyharmonic scalar criterion: exact algebraic implementation

[Immutable parent manuscript](https://github.com/blakestone-x/math/blob/cc8266be2a8bc412f5609094911ada0e3b5444ee/Mathematical-Physics/GesztesyHunziker-SingularPolyharmonic-ExactScalarPhaseCriterion-AllCouplings-HighDimensionTransition-20270101/paper.md), especially §§3.4 and 4.

The formal proof establishes the genuinely complex-valued cumulative phase test, not a discretized angle approximation. For any nonempty list of factors with positive imaginary parts the phase sum is at most π iff all proper nonempty prefix-product imaginary parts are strictly positive and the full imaginary part is nonnegative. It proves the actual scaled integer-polynomial recurrence R,I with ℤ[X] coefficients, exact modulus polynomial evaluation, strict monotonicity and existence/uniqueness of the positive modulus root beyond the zero-height radius. Scaling X=4y² connects the exact complex factors to the source's original unscaled indicial formula. All channels have literal integer offsets 4d_j=(n+2ell−2m+4j)²−4m². The actual analytic scalar decision condition and polynomial sign implementation are equivalent at every real coupling (the algebraic endpoint conditions are identical). Finally the nonpositive-coupling intersection of the scalar channel criteria is exactly n≥4m and c≥−D_{m,n}, with the closed product and boundary n=4m verified.

Main declarations: phase_signs_iff, outside_scalar_algorithm, scalar_criteria_equivalent, all_channel_scalar_criteria, scalar_nonpositive_all_dimensions. The seven source modules have 94 named declarations.

The manuscript's argument-lift root-count proof identifying the scalar criterion with essential self-adjointness, the fixed-modulus implicit differential relation, the high-dimensional transition and its asymptotic remain analytical prose, not claims of this formal packet. No differential-operator facts are introduced as axioms.

Build with MATHLIB_ROOT pinned to a090f46da78e9af11fee348cd7ee47bf8dd219d2 and LEAN_BIN Lean 4.30.0-rc1; source compilation plus fresh import of every named declaration.
