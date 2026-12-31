# KMT sign-capacity and exact profile recursion (Lean)

This module formalizes the finite and countable algebraic construction in the submaximal exponential long-discrepancy profile theorem. It is independent of the separate actual F3 polynomial counterexample.

For any natural-number count sequence π(d), a sign assignment is an actual dependent function `∀ d, Fin (π d) → Bool`; Boolean labels stand for ±1. `moment` is the exact degree-n Euler logarithmic derivative expression: n times the sign sum of labels at degree n plus the sum of d times the sign-power sum at each positive proper divisor d of n. The `cap` is the proper-divisor count bound. No unbounded sum is used in any individual moment.

* `arbitrary_sign_sum` constructs any prescribed integer sum between −π(d) and π(d) congruent to π(d) modulo 2.
* `lower_bound` establishes the exact absolute proper-divisor moment bound.
* `recurrence` explicitly states the source's Newton coefficient identity, with the term α_n β_0 separated using β_0=1. `prefix_coeff` proves its coefficient uniqueness; `alpha_delta` proves the exact degree-n difference n(β_n−β'_n) when earlier moments agree.
* `capacity_step` proves the source's integer/parity inference and constructs the next degree's labels, not merely a rational relaxation. `step_preserve` and `history_stable` show that the countably many choices form a coherent sign assignment preserving all earlier degrees. `all_coefficients_realized` proves the actual infinite family of labels realizing every desired coefficient under the explicit recurrence, parity and capacity hypotheses.
* `moments_from_sums` shows all sign-power sums depend only on degree and sign sum. `many_labelings` constructs an actual injection from infinite Boolean streams into sign assignments under an infinite family of mixed-sign degrees. `strict_capacity_mixed` establishes both signs whenever the capacity inequality is strict. `coefficients_and_continuum` proves an injective family of assignments all realizing the same target under eventual strict capacity.

The hypothesis γ supplies the integral coefficient sequence for every assignment, with its explicit Newton recurrence and parity. In the function-field application γ is obtained from the ordinary formal Euler product and the number of monic polynomials of each degree. Those product identities, the finite-field prime-polynomial estimates, and the analytic Cauchy estimates providing eventual capacity from a prescribed submaximal profile are mathematical inputs outside this Lean module. Thus the formal result proves the entire sign-selection/recursion/continuum mechanism under correct source inputs; it does not assert the full analytic profile theorem independently of these inputs.

## Clean reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2.

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build.sh
```

The script compiles the exact pinned source and a fresh independent importer, compares all 30 axiom reports, and rejects warnings, errors and nonstandard axioms.
