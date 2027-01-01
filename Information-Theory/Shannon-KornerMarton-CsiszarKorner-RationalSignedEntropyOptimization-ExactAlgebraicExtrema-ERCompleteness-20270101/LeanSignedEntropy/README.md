# Signed entropy reference identity, exact monomial equations, and algebraic critical values

Companion to the [exact algebraic extrema of signed entropy manuscript](https://github.com/blakestone-x/math/tree/6e9c268e1840e18693b8fdfcb13ca6e660c2e266), immutable parent commit 6e9c268e1840e18693b8fdfcb13ca6e660c2e266.

The package formalizes the central mathematical mechanism of §§2–3 for arbitrary finite signed entropy combinations with literal affine probability vectors and logarithmic affine terms.

- **`objective_derivative`** proves the actual directional derivative (5), including vanishing affine coordinates at support-zero entries and cancellation of the plus-one terms via normalized tangent mass.
- **`stratum_line_eventually`, `stratum_directional_data`, `stratum_critical`** refer to literal affine equality/inequality rows and a finite active set. Tangent lines remain locally in the stratum. Actual nonnegative normalized probability families automatically have zero velocity on zero entries and zero total active mass derivative. Actual constrained extrema force tangent derivative zero by Fermat's theorem.
- **`critical_reference`, `extremum_reference`** prove the decisive reference identity (7) from stationarity on a spanning set. The reference need not be a probability distribution or lie in the stratum: it need only satisfy the active affine equations. Logs are taken exclusively at the current positive coordinates.
- **`stationary_monomial`** proves (6) in both directions using finite integer powers and a positive denominator. **`critical_value_graph`** proves the positive-root value identity (8) in both directions; **`polynomial_monomial_iff`, `polynomial_value_iff`** clear all negative powers without extra zero solutions.
- **`rational_tangent_exponents`, `rational_reference_exponents`** use actual rational arrays of affine coefficients, weights, reference coordinates and tangent vectors. A common integral denominator is proved to exist, rather than posited. **`rational_extremum_value_graph`** derives the exact positive-root graph at an actual constrained extremum, without assuming its coordinates algebraic.
- **`rational_critical_exp_algebraic`** proves actual IsAlgebraic ℚ (Real.exp F) at algebraic critical coordinates with rational affine reference in their tangent span, positive algebraic log constants, and the specified active support. This uses closure of algebraicity under products, integer powers and positive roots.
- **`objective_continuous`, `objective_attains`** prove continuity of the literal Shannon expression even at zero probabilities and attainment of both extrema on nonempty compact sets. **`critical_curve_constant`** proves constancy along any continuous, interior-differentiable critical curve with fixed support and normalized tangent mass; this is the differential step in the connected-component argument.

The pinned Mathlib does not supply semialgebraic real-closed-field quantifier elimination, semialgebraic path-component finiteness/path regularity, or algebraic sampling. The manuscript's global effective optimization algorithm, existence of algebraic optimizers, finite critical-value set, and complexity classification rely on these classical results and remain prose. The formalization proves the central analytic/algebraic identities and actual local extremum conditions, not the entire global algorithm. It assumes a supplied rational affine reference and spanning tangent family when needed (rational Gaussian elimination is not modeled). No claim is made about arbitrary unnormalized entropy expressions or nonlinear entropy constraints.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
Nine separate modules, 54 source and 54 fresh-import axiom reports, standard axioms only.
