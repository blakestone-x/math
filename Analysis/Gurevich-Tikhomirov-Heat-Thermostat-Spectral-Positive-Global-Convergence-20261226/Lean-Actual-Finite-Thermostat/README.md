# Actual finite signed heat thermostat, all threshold gaps, in Lean

Two independently run pinned local builds passed. The finite projected invariant-box system is formalized with signed sensor expression, positive rate, exact all-gap hit existence and uniqueness, dwell bounds, explicit nonlinear contraction under a>4B₋, unique symmetric fixed point, period root and geometric convergence. The direct finite-difference contraction proof does not assume a differentiable hit map. All 38 distinct reported axiom sets are standard only. The arbitrary-initial infinite-dimensional heat PDE and full phase convergence remain mathematical prose. No public CI build yet.

Run `bash build.sh` with the pinned Lean and package checkouts; set `THERMOSTAT_FINITE_DEPS` if needed.
