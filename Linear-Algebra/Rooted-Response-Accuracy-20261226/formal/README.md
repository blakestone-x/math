# Lean verification boundary

[Transition.lean](Transition.lean) contains ten proved theorems and two definitions. Run `lake build` here with Lean 4.19.0 managed by elan. The manifest pins mathlib to `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The [recorded build](build.txt) reports the standard Lean axioms used by each theorem. No placeholders or additional axioms are used.

| Name in namespace `Transition` | Checked content |
|---|---|
| `minimax` | Existence of a linear fit to the quadratic on any subset of $[0,1]$ containing 1 is equivalent to the pointwise error inequalities in (1). Gives coefficient $1-e$. |
| `excess` | Exact square remainder in the two-load design coefficient after clearing the positive denominator. |
| `center` | Eliminating squared coupling strength from the two cleared cross inequalities with the singleton bound. |
| `aggregate` | Cancellation of the unknown change in total signal mass between the two groups. |
| `starBounds` | Both endpoint inequalities for the scalar sweep lower example under the balancing equation. |
| `triple` | Equation (1) of the supplement from the cleared Schur and increment equations. |
| `secondDiff` | Scalar square identity underlying the central-factor argument in Section 7. |
| `reports` | Intersection of the two relative report intervals is equivalent to the cleared pair tolerance in Section 6. |
| `cubic` | Quotient-rule numerator in the two-sensor example equals $2ws(T-s)$ for all $s$. |
| `orderedPair` | Cleared identity eliminating one endpoint in Section 8. |

These are finite algebraic results over ordered commutative rings or commutative rings, with analytic hypotheses supplied explicitly. The matrix identities giving the hypotheses, probabilistic estimates, Grothendieck multiplier argument, determinant recursion, limits, sharpness and applications have no end-to-end formal proof here. The separate Python checks do not extend the scope of Lean verification.
